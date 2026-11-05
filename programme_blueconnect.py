# =====================================================================
#  programme_blueconnect.py : programme du Raspberry Pi
#
#  Ce que fait le programme :
#    1. il lit les capteurs toutes les 2 secondes et affiche les valeurs à l'écran ;
#    2. on règle le "contexte" (salle, nombre de personnes, fenêtre ouverte ou non...) avec les boutons ;
#    3. les mesures + le contexte partent vers le serveur (api_insert.php), qui les range
#       dans la base de données :
#          - automatiquement toutes les X minutes (voir INTERVALLE_MINUTES) ;
#          - ou tout de suite quand on appuie sur ENVOYER (le minuteur repart alors de zéro) ;
#    4. si le serveur est injoignable (pas de Wi-Fi...), la mesure est gardée dans un fichier
#       (tampon.jsonl). Dès que la connexion revient, le programme les renvoie TOUT SEUL.
# =====================================================================
import smbus
import time
import json
import os
import queue
import threading
import requests
import Adafruit_DHT
from tkinter import *
 
# ====================== 1) RÉGLAGES À ADAPTER ======================
URL_SERVEUR    = "http://192.168.119.125/blueconnect/api_insert.php"  # adresse IP du PC où tourne XAMPP
API_KEY        = "MaCleSecrete123"   # doit être IDENTIQUE à API_KEY dans config.php
FICHIER_TAMPON = "tampon.jsonl"      # fichier où sont gardées les mesures non envoyées
 
INTERVALLE_MINUTES = 5       # envoi automatique toutes les X minutes (changez ce nombre)
VERIF_TAMPON_SECONDES = 10   # toutes les X secondes, on vérifie si on peut renvoyer le fichier tampon
 
# Salles proposées à l'écran (un appui sur le bouton passe à la suivante).
# Ces noms doivent exister dans la table eco3_zone de la base.
SALLES = ["A203", "C108", "C203", "C119"]
 
# Équipements de la salle.
#   nom affiché à l'écran : (début du nom dans la base, états possibles)
# Les états doivent être écrits comme dans la table eco3_etat_actionneur
# (attention : "Eteint" sans accent sur le E, comme dans la base).
ACTIONNEURS = {
    "Fenêtre":         ("Fenêtre",   ["Fermée", "Ouverte"]),
    "Porte":           ("Porte",     ["Fermée", "Ouverte"]),
    "Volet":           ("Volet",     ["Ouvert", "Fermé"]),
    "Radiateur":       ("Radiateur", ["Fermé", "Ouvert"]),
    "Éclairage":       ("Eclairage", ["Eteint", "Allumé"]),
    "Vidéoprojecteur": ("Vidéoproj", ["Eteint", "Allumé"]),
}
 
verrou_fichier = threading.Lock()   # évite que deux parties du programme écrivent le fichier en même temps
messages = queue.Queue()            # messages de l'envoi vers l'écran
 
# Moment du prochain envoi automatique (en secondes). Au démarrage : dans X minutes.
prochain_envoi = time.time() + INTERVALLE_MINUTES * 60
 
# ====================== 2) CAPTEURS (code inchangé) ======================
### Initialisation du capteur BH1750 (luminosité en lux)
BH1750_ADDR = 0x23                      # définition de l'adresse i2c
BH1750_CONTINUOUS_HIGH_RES_MODE = 0x10  # Commande pour mesurer en mode haute résolution
BH1750_bus = smbus.SMBus(5)             # Créer une instance du module smbus pour communiquer avec l'i2c
 
### Initialisation du capteur DHT22 (température en °C et humidité en %)
DHT22_sensor = Adafruit_DHT.DHT22       # Définition du type de capteur
DHT22_pin = 14                          # Définition du branchement gpio -->IDEM DHT22_pin
 
### Initialisation du capteur ENS160 (qualité de l'air : quantité de particules en ppb et équivalent de co2 en ppm)
ENS160_ADDR = 0x53                      # Adresse I2C du capteur ENS160
# Registres utiles (adresses des données)
ENS160_PART_ID = 0x00                   # ID du capteur
ENS160_OPMODE = 0x10                    # Mode de fonctionnement
ENS160_DATA_AQI = 0x21                  # AQI (Air Quality Index)
ENS160_DATA_TVOC = 0x22                 # TVOC (Total Volatile Organic Compounds)
ENS160_DATA_ECO2 = 0x24                 # eCO2 (Equivalent CO2)
ENS160_OPMODE_STANDARD = 0x02           # Mise en mode standard (pouyr prise de mesure)
ENS160_bus = smbus.SMBus(6)             # Ouvre le bus I2C
 
# Mode standard : une seule fois à l'initialisation
ENS160_bus.write_byte_data(ENS160_ADDR, ENS160_OPMODE, ENS160_OPMODE_STANDARD)
 
###Fonction pour lire les données du capteur BH1750 (luminosité)
def read_BH1750(addr=BH1750_ADDR):
    data = BH1750_bus.read_i2c_block_data(BH1750_ADDR, BH1750_CONTINUOUS_HIGH_RES_MODE)  # Lis 2 bits de données du capteur
    result = (data[0] << 8) + data[1]   #convertir en lux
    return round(result * 2, 2)         #*2 pour adapter les valeurs au luxmetre
 
###Fonction pour lire les données du capteur DHT22 (humidité et temp)
def read_DHT22():
    humidity, temperature = Adafruit_DHT.read_retry(DHT22_sensor, DHT22_pin)    # Lis les données du capteurs
    if humidity is not None and temperature is not None:                        # Renvoie les données
        return round(temperature, 2), round(humidity, 2)
    return "Aucune donnée valide reçue", "Aucune donnée valide reçue"
 
###Fonctions pour lire les données du capteur ENS160 (qualité de l'air)
def ENS160_read_reg16(reg):
    data = ENS160_bus.read_i2c_block_data(ENS160_ADDR, reg, 2)    # Fonction pour lire 2 octets de valeurs
    return data[0] | (data[1] << 8)
 
#Fonction pour lire les valeurs
def read_ENS160():
    aqi = ENS160_bus.read_byte_data(ENS160_ADDR, ENS160_DATA_AQI)
    tvoc = ENS160_read_reg16(ENS160_DATA_TVOC)
    eco2 = ENS160_read_reg16(ENS160_DATA_ECO2)
    if tvoc <= 20 or eco2 <= 400 or aqi == 0:
        return ["Capteur en chauffe ou pas prêt.", "Capteur en chauffe ou pas prêt."]
    return [eco2, aqi]
 
# ====================== 3) ENVOI VERS LE SERVEUR ======================
def est_nombre(x):
    """Vrai si x est un nombre (et pas un message d'erreur comme 'Capteur en chauffe')."""
    return isinstance(x, (int, float))
 
def poster(payload):
    """Envoie une mesure au serveur. Renvoie True si le serveur l'a bien enregistrée."""
    r = requests.post(URL_SERVEUR, json=payload,
                      headers={"X-API-KEY": API_KEY}, timeout=5)
    return r.status_code == 200
 
def mettre_en_tampon(payload):
    """Garde la mesure dans un fichier quand le serveur n'est pas joignable."""
    with verrou_fichier:
        with open(FICHIER_TAMPON, "a") as f:
            f.write(json.dumps(payload) + "\n")
 
def vider_tampon():
    """Renvoie les mesures stockées pendant une coupure.
    Renvoie deux nombres : (combien ont été envoyées, combien restent dans le fichier)."""
    with verrou_fichier:
        if not os.path.exists(FICHIER_TAMPON):
            return 0, 0
        with open(FICHIER_TAMPON) as f:
            lignes = [l for l in f if l.strip()]
        restantes = []
        for i, l in enumerate(lignes):
            try:
                if not poster(json.loads(l)):
                    restantes = lignes[i:]
                    break
            except requests.RequestException:     # pas de connexion : on s'arrête et on garde la suite
                restantes = lignes[i:]
                break
        with open(FICHIER_TAMPON, "w") as f:
            f.writelines(restantes)
        return len(lignes) - len(restantes), len(restantes)
 
def envoyer(payload):
    """Exécuté en arrière-plan pour ne pas bloquer l'écran."""
    try:
        if poster(payload):
            envoyees, reste = vider_tampon()    # connexion OK : on envoie aussi les mesures en retard
            messages.put(("ok", "Données envoyées à " + time.strftime("%H:%M:%S")
                          + (f" (+ {envoyees} mesure(s) en retard)" if envoyees else "")
                          + (f" ({reste} en attente)" if reste else "")))
        else:
            mettre_en_tampon(payload)
            messages.put(("erreur", "Refusé par le serveur : mesure gardée en mémoire"))
    except requests.RequestException:
        mettre_en_tampon(payload)
        messages.put(("erreur", "Serveur injoignable : mesure gardée en mémoire"))
 
def surveiller_tampon():
    """Tourne en arrière-plan sans arrêt : dès que le fichier tampon contient des mesures
    et que le serveur répond de nouveau (Wi-Fi revenu), il les renvoie tout seul."""
    while True:
        time.sleep(VERIF_TAMPON_SECONDES)
        if os.path.exists(FICHIER_TAMPON) and os.path.getsize(FICHIER_TAMPON) > 0:
            envoyees, reste = vider_tampon()
            if envoyees:
                messages.put(("ok", f"Connexion retrouvée : {envoyees} mesure(s) renvoyée(s)"
                              + (f", {reste} en attente" if reste else "")))
 
# ====================== 4) ÉCRAN TACTILE (s'adapte à la taille de l'écran) ======================
FOND = '#F653A6'
LARGEUR_REF, HAUTEUR_REF = 800, 480     # taille de référence pour laquelle les tailles de police sont définies

fenetre = Tk()
fenetre.geometry(f"{LARGEUR_REF}x{HAUTEUR_REF}")
fenetre.minsize(480, 320)
fenetre.title("Blue Connect")
fenetre.configure(bg=FOND)
if PLEIN_ECRAN:
    fenetre.attributes('-fullscreen', True)
    fenetre.bind('<Escape>', lambda e: fenetre.attributes('-fullscreen', False))

# Polices "vivantes" : on change leur taille plus bas, et tous les widgets qui les utilisent suivent.
TAILLES_REF = {"mesures": 18, "petit": 12, "statut": 13, "normal": 16, "gros": 20, "envoyer": 24}
polices = {nom: tkfont.Font(family='David', size=t,
                            weight='bold' if nom in ("gros", "envoyer") else 'normal')
           for nom, t in TAILLES_REF.items()}

derniere_mesure = {}      # dernières valeurs lues, utilisées pour l'envoi

# --- Grille principale : tout s'étire avec la fenêtre ---
fenetre.grid_columnconfigure(0, weight=1, uniform="col")
fenetre.grid_columnconfigure(1, weight=1, uniform="col")
fenetre.grid_rowconfigure(0, weight=6)    # mesures + contexte
fenetre.grid_rowconfigure(1, weight=1)    # bouton ENVOYER
fenetre.grid_rowconfigure(2, weight=0)    # message d'état
fenetre.grid_rowconfigure(3, weight=0)    # minuteur + quitter

# --- Colonne gauche : affichage des mesures ---
label_tous = Label(fenetre, text='En attente des données...',
                   font=polices["mesures"], bg=FOND, justify=LEFT, anchor="nw")
label_tous.grid(row=0, column=0, padx=10, pady=5, sticky="nsew")

# --- Colonne droite : le contexte (gros boutons, pour l'écran tactile) ---
cadre = Frame(fenetre, bg=FOND)
cadre.grid(row=0, column=1, padx=10, pady=5, sticky="nsew")
for c in range(3):
    cadre.grid_columnconfigure(c, weight=1, uniform="c")
for r in range(3 + len(ACTIONNEURS)):
    cadre.grid_rowconfigure(r, weight=1)

indice_salle = [0]
var_salle = StringVar(value=SALLES[0])
var_nb = IntVar(value=0)
etats = {nom: IntVar(value=0) for nom in ACTIONNEURS}   # numéro de l'état choisi pour chaque équipement
textes_actionneurs = {}

def salle_suivante():
    indice_salle[0] = (indice_salle[0] + 1) % len(SALLES)
    var_salle.set(SALLES[indice_salle[0]])

def changer_nb(delta):
    var_nb.set(max(0, min(300, var_nb.get() + delta)))

def etat_suivant(nom):
    etats[nom].set((etats[nom].get() + 1) % len(ACTIONNEURS[nom][1]))
    textes_actionneurs[nom].set(f"{nom} : {ACTIONNEURS[nom][1][etats[nom].get()]}")

# Bouton salle (un appui = salle suivante)
Button(cadre, textvariable=var_salle, font=polices["gros"],
       command=salle_suivante).grid(row=0, column=0, columnspan=3, pady=2, sticky="nsew")

# Nombre de personnes : −5 / − / +  puis  [nombre] [personne(s)] [+5]
Button(cadre, text="−5", font=polices["normal"], command=lambda: changer_nb(-5)).grid(row=1, column=0, padx=1, pady=2, sticky="nsew")
Button(cadre, text="−", font=polices["gros"], command=lambda: changer_nb(-1)).grid(row=1, column=1, padx=1, pady=2, sticky="nsew")
Button(cadre, text="+", font=polices["gros"], command=lambda: changer_nb(1)).grid(row=1, column=2, padx=1, pady=2, sticky="nsew")
Label(cadre, textvariable=var_nb, font=polices["gros"], bg=FOND).grid(row=2, column=0, sticky="nsew")
Label(cadre, text="personne(s)", font=polices["normal"], bg=FOND).grid(row=2, column=1, sticky="nsew")
Button(cadre, text="+5", font=polices["normal"], command=lambda: changer_nb(5)).grid(row=2, column=2, padx=1, pady=2, sticky="nsew")

# Un bouton par équipement : chaque appui passe à l'état suivant
for i, nom in enumerate(ACTIONNEURS):
    textes_actionneurs[nom] = StringVar(value=f"{nom} : {ACTIONNEURS[nom][1][0]}")
    Button(cadre, textvariable=textes_actionneurs[nom], font=polices["normal"],
           command=lambda n=nom: etat_suivant(n)).grid(row=3 + i, column=0, columnspan=3, pady=1, sticky="nsew")

# --- Bas de l'écran : bouton ENVOYER, message d'état, minuteur, quitter ---
var_statut = StringVar(value="Réglez le contexte puis appuyez sur ENVOYER")
var_minuteur = StringVar(value="")

def lire_contexte():
    """Rassemble ce qui est réglé à l'écran : salle, nombre de personnes, état des équipements."""
    return {
        "salle": var_salle.get(),
        "nb_personnes": var_nb.get(),
        # exemple : {"Fenêtre": "Fermée", "Porte": "Ouverte", "Eclairage": "Allumé", ...}
        "actionneurs": {ACTIONNEURS[nom][0]: ACTIONNEURS[nom][1][etats[nom].get()]
                        for nom in ACTIONNEURS},
    }

def envoyer_mesure(automatique):
    """Prépare et envoie les dernières mesures + le contexte réglé à l'écran.
    automatique = True quand c'est le minuteur qui déclenche l'envoi, False quand c'est le bouton."""
    global prochain_envoi
    m = derniere_mesure
    if not m or not all(est_nombre(v) for v in m.values()):
        if automatique:
            prochain_envoi = time.time() + 30    # capteurs pas prêts : on réessaie dans 30 secondes
            var_statut.set("Capteurs pas prêts : nouvel essai dans 30 s")
        else:
            var_statut.set("Capteurs pas prêts (chauffe en cours) : réessayez dans un instant")
        return
    # L'envoi a lieu : le minuteur repart de zéro (prochain envoi dans X minutes)
    prochain_envoi = time.time() + INTERVALLE_MINUTES * 60
    payload = {**m, **lire_contexte(), "date_mesure": time.strftime("%Y-%m-%d %H:%M:%S")}
    var_statut.set("Envoi automatique en cours..." if automatique else "Envoi en cours...")
    threading.Thread(target=envoyer, args=(payload,), daemon=True).start()

def appui_envoyer():
    envoyer_mesure(automatique=False)

Button(fenetre, text="ENVOYER", font=polices["envoyer"], bg='#2e9e5b', fg='white',
       command=appui_envoyer).grid(row=1, column=0, columnspan=2, padx=10, pady=5, sticky="nsew")
label_statut = Label(fenetre, textvariable=var_statut, font=polices["statut"], bg=FOND, wraplength=760)
label_statut.grid(row=2, column=0, columnspan=2, sticky="ew")
Label(fenetre, textvariable=var_minuteur, font=polices["petit"], bg=FOND).grid(row=3, column=0, pady=3)
Button(fenetre, text='QUITTER', font=polices["petit"], command=fenetre.destroy).grid(row=3, column=1, pady=3)

# --- Adaptation à la taille de l'écran ---
def ajuster_taille(event):
    """Appelée à chaque changement de taille de la fenêtre : recalcule les polices et les retours à la ligne."""
    if event.widget is not fenetre:
        return
    facteur = min(event.width / LARGEUR_REF, event.height / HAUTEUR_REF)
    for nom, taille in TAILLES_REF.items():
        polices[nom].configure(size=max(7, round(taille * facteur)))
    label_statut.configure(wraplength=event.width - 40)
    label_tous.configure(wraplength=event.width // 2 - 20)

fenetre.bind("<Configure>", ajuster_taille)

def afficher_messages():
    """Affiche à l'écran les messages envoyés par les programmes d'arrière-plan."""
    try:
        while True:
            _, texte = messages.get_nowait()
            var_statut.set(texte)
    except queue.Empty:
        pass
    fenetre.after(300, afficher_messages)

def boucle_minuteur():
    """Chaque seconde : affiche le temps restant et déclenche l'envoi automatique quand il est écoulé."""
    reste = int(prochain_envoi - time.time())
    if reste <= 0:
        envoyer_mesure(automatique=True)
        reste = max(0, int(prochain_envoi - time.time()))
    var_minuteur.set(f"Prochain envoi auto dans {reste // 60:02d}:{reste % 60:02d}")
    fenetre.after(1000, boucle_minuteur)

def boucle_tous():
    """Lit les capteurs et met l'affichage à jour (chaque capteur est lu UNE fois par tour)."""
    temp, hum = read_DHT22()
    eco2, aqi = read_ENS160()
    lux = read_BH1750()
    label_tous.configure(text=(
        f"CO2 : {eco2} ppm\n"
        f"Qualité de l'air : {aqi}/5\n"
        f"Température : {temp} °C\n"
        f"Humidité : {hum} %\n"
        f"Luminosité : {lux} lux"))

    derniere_mesure.clear()
    derniere_mesure.update({"co2": eco2, "aqi": aqi, "temperature": temp,
                            "humidite": hum, "luminosite": lux})
    label_tous.after(2000, boucle_tous)   # le DHT22 ne supporte pas < 2 s

# ====================== 5) DÉMARRAGE ======================
threading.Thread(target=surveiller_tampon, daemon=True).start()   # renvoi automatique du fichier tampon
afficher_messages()
boucle_minuteur()
boucle_tous()
fenetre.mainloop()
 
# ====================== 5) DÉMARRAGE ======================
threading.Thread(target=surveiller_tampon, daemon=True).start()   # renvoi automatique du fichier tampon
afficher_messages()
boucle_minuteur()
boucle_tous()
fenetre.mainloop()
