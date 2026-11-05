# =====================================================================
#  programme_blueconnect.py : programme du Raspberry Pi
#
#  Ce que fait le programme :
#    1. il lit les capteurs toutes les 2 secondes et affiche les valeurs à l'écran ;
#    2. on règle le "contexte" (salle, nombre de personnes, fenêtre ouverte ou non...) avec les boutons ;
#       la salle se choisit en 3 questions successives (pop-ups tactiles) :
#       bâtiment (A, B, C ou Autre) -> étage (0, 1, 2) -> numéro (00 à 19) ;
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
 
# Choix de la salle : bâtiment -> étage -> numéro. La salle envoyée s'écrit
# bâtiment + étage + numéro, par exemple A + 2 + 03 = "A203".
# Ces noms doivent exister dans la table eco3_zone de la base.
SALLE_PAR_DEFAUT = "A203"            # salle affichée au démarrage
BATIMENTS = ["A", "B", "C"]          # bâtiments proposés (en plus du bouton "Autre")
ETAGES = [0, 1, 2]                   # étages proposés
NB_NUMEROS = 20                      # numéros de salle de 00 à 19
NOM_AUTRE = "Autre"                  # valeur envoyée à la base quand on choisit "Autre"
 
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
 
# ====================== 4) ÉCRAN TACTILE ======================
# Couleurs et polices (modifiez-les ici, elles changent partout)
FOND   = '#F653A6'    # fond rose de la fenêtre
BLANC  = '#FFFFFF'    # fond des briques
BORD   = '#C73A85'    # bord des briques
TEXTE  = '#1f2933'    # texte
GRIS   = '#6b7785'    # titres des briques
BOUTON = '#EEF0F3'    # fond des boutons
VERT   = '#2e9e5b'    # bouton ENVOYER
POLICE = ('David', 14, 'bold')
GROS   = ('David', 18, 'bold')
 
fenetre = Tk()
fenetre.geometry("800x480")        # taille de l'écran du boîtier
fenetre.resizable(False, False)
fenetre.title("Blue Connect")
fenetre.configure(bg=FOND)
# fenetre.attributes('-fullscreen', True)   # à activer pour l'écran tactile du boîtier
 
def brique(parent, titre):
    """Fabrique une 'brique' : un cadre blanc avec un bord et un titre, qui contient un groupe d'informations.
    Renvoie la zone intérieure où l'on place ensuite les éléments."""
    cadre = Frame(parent, bg=BLANC, highlightbackground=BORD, highlightthickness=2)
    Label(cadre, text=titre.upper(), font=('David', 11, 'bold'), bg=BLANC, fg=GRIS).pack(anchor="w", padx=10, pady=(6, 0))
    interieur = Frame(cadre, bg=BLANC)
    interieur.pack(fill=BOTH, expand=True, padx=10, pady=(2, 8))
    return cadre, interieur
 
def bouton(parent, **options):
    """Fabrique un bouton à l'aspect uniforme."""
    return Button(parent, bg=BOUTON, activebackground='#dde1e6', fg=TEXTE, relief=FLAT, bd=0, **options)
 
derniere_mesure = {}      # dernières valeurs lues, utilisées pour l'envoi
 
# La fenêtre est découpée en 2 colonnes (gauche plus étroite) et 2 lignes (briques en haut, barre en bas)
fenetre.grid_columnconfigure(0, weight=2, uniform="col")
fenetre.grid_columnconfigure(1, weight=3, uniform="col")
fenetre.grid_rowconfigure(0, weight=1)
fenetre.grid_rowconfigure(1, minsize=90)
 
# ----- Brique 1 (gauche) : les mesures -----
carte_mesures, zone_mesures = brique(fenetre, "Mesures")
carte_mesures.grid(row=0, column=0, sticky="nsew", padx=(10, 5), pady=(10, 5))
label_tous = Label(zone_mesures, text='En attente des données...', font=('David', 17),
                   bg=BLANC, fg=TEXTE, justify=LEFT, anchor="nw", wraplength=290)
label_tous.pack(fill=BOTH, expand=True)
 
# ----- Brique 2 (droite) : le contexte (salle, personnes, équipements) -----
carte_contexte, zone_contexte = brique(fenetre, "Contexte")
carte_contexte.grid(row=0, column=1, sticky="nsew", padx=(5, 10), pady=(10, 5))
 
var_salle = StringVar(value=SALLE_PAR_DEFAUT)
var_nb = IntVar(value=0)
etats = {nom: IntVar(value=0) for nom in ACTIONNEURS}   # numéro de l'état choisi pour chaque équipement
boutons_actionneurs = {}
 
def changer_nb(delta):
    var_nb.set(max(0, min(300, var_nb.get() + delta)))
 
def etat_suivant(nom):
    """Un appui sur un équipement passe à l'état suivant (ex : Fermée -> Ouverte)."""
    etats[nom].set((etats[nom].get() + 1) % len(ACTIONNEURS[nom][1]))
    boutons_actionneurs[nom].configure(text=f"{nom}\n{ACTIONNEURS[nom][1][etats[nom].get()]}")
 
def texte_bouton_salle(salle):
    """Texte écrit sur le bouton de salle (ex : 'Salle A203   ▼' ou 'Autre salle   ▼')."""
    if salle == NOM_AUTRE:
        return f"{NOM_AUTRE} salle   ▼"
    return f"Salle {salle}   ▼"
 
def ouvrir_popup_salle():
    """Ouvre la fenêtre de choix de la salle, en 3 questions à la suite :
       1) le bâtiment (A, B, C ou Autre)
       2) l'étage (0, 1 ou 2)           -> seulement si le bâtiment est A, B ou C
       3) le numéro (00 à 19)
    Un seul pop-up est utilisé : son contenu change à chaque question."""
    popup = Toplevel(fenetre)
    popup.title("Choisir la salle")
    popup.configure(bg=FOND)
    popup.geometry("640x400+80+40")    # largeur x hauteur + position (centrée sur l'écran 800x480)
    popup.transient(fenetre)           # reste devant la fenêtre principale
    popup.grab_set()                   # bloque le reste de l'écran tant qu'elle est ouverte
 
    zone = Frame(popup, bg=FOND)
    zone.pack(fill=BOTH, expand=True)
 
    def terminer(salle):
        """Dernière étape : on enregistre la salle choisie et on ferme le pop-up."""
        var_salle.set(salle)
        bouton_salle.configure(text=texte_bouton_salle(salle))
        popup.destroy()
 
    def afficher_question(titre, options, commande, colonnes, precedent=None):
        """Efface le pop-up et affiche une question avec ses boutons de réponse.
        options    : liste de (texte du bouton, valeur transmise à 'commande')
        precedent  : fonction appelée par le bouton Retour (None = pas de bouton Retour)"""
        for w in zone.winfo_children():
            w.destroy()
        Label(zone, text=titre, font=GROS, bg=FOND).pack(pady=(14, 6))
        grille = Frame(zone, bg=FOND)
        grille.pack(fill=BOTH, expand=True, padx=15)
        grille.grid_columnconfigure(tuple(range(colonnes)), weight=1, uniform="rep")
        for i, (texte, valeur) in enumerate(options):
            Button(grille, text=texte, font=GROS, relief=FLAT, bd=0, bg=BLANC, fg=TEXTE,
                   activebackground='#dde1e6',
                   command=lambda v=valeur: commande(v)
                   ).grid(row=i // colonnes, column=i % colonnes, sticky="nsew", padx=5, pady=5)
            grille.grid_rowconfigure(i // colonnes, weight=1)
        barre = Frame(zone, bg=FOND)
        barre.pack(pady=10)
        if precedent:
            bouton(barre, text="Retour", font=POLICE, command=precedent).pack(side=LEFT, padx=8, ipadx=20)
        bouton(barre, text="Annuler", font=POLICE, command=popup.destroy).pack(side=LEFT, padx=8, ipadx=20)
 
    # --- Question 1 : le bâtiment ---
    def question_batiment():
        options = [(b, b) for b in BATIMENTS] + [(NOM_AUTRE, NOM_AUTRE)]
        afficher_question("Quel bâtiment ?", options, apres_batiment, colonnes=len(options))
 
    def apres_batiment(batiment):
        if batiment == NOM_AUTRE:
            terminer(NOM_AUTRE)            # "Autre" : pas d'étage ni de numéro à demander
        else:
            question_etage(batiment)
 
    # --- Question 2 : l'étage (seulement pour A, B ou C) ---
    def question_etage(batiment):
        options = [(str(e), e) for e in ETAGES]
        afficher_question(f"Bâtiment {batiment} : quel étage ?", options,
                          lambda e: question_numero(batiment, e),
                          colonnes=len(options), precedent=question_batiment)
 
    # --- Question 3 : le numéro de salle (00 à 19) ---
    def question_numero(batiment, etage):
        options = [(f"{n:02d}", n) for n in range(NB_NUMEROS)]
        afficher_question(f"Salle {batiment}{etage}__ : quel numéro ?", options,
                          lambda n: terminer(f"{batiment}{etage}{n:02d}"),
                          colonnes=5, precedent=lambda: question_etage(batiment))
 
    question_batiment()
 
# Bouton qui ouvre la fenêtre de choix de la salle
bouton_salle = bouton(zone_contexte, text=texte_bouton_salle(SALLE_PAR_DEFAUT), font=GROS, command=ouvrir_popup_salle)
bouton_salle.pack(fill=X, pady=(0, 6), ipady=4)
 
# Nombre de personnes : -5  -  [valeur]  +  +5   (sur une seule ligne)
ligne_nb = Frame(zone_contexte, bg=BLANC)
ligne_nb.pack(fill=X, pady=(0, 6))
ligne_nb.grid_columnconfigure((0, 1, 2, 3, 4), weight=1, uniform="nb")
bouton(ligne_nb, text="−5", font=POLICE, command=lambda: changer_nb(-5)).grid(row=0, column=0, sticky="nsew", padx=2, ipady=4)
bouton(ligne_nb, text="−",  font=GROS,   command=lambda: changer_nb(-1)).grid(row=0, column=1, sticky="nsew", padx=2, ipady=2)
Label(ligne_nb, textvariable=var_nb, font=GROS, bg=BLANC, fg=TEXTE).grid(row=0, column=2, sticky="nsew")
bouton(ligne_nb, text="+",  font=GROS,   command=lambda: changer_nb(1)).grid(row=0, column=3, sticky="nsew", padx=2, ipady=2)
bouton(ligne_nb, text="+5", font=POLICE, command=lambda: changer_nb(5)).grid(row=0, column=4, sticky="nsew", padx=2, ipady=4)
Label(zone_contexte, text="personne(s) présente(s)", font=('David', 11), bg=BLANC, fg=GRIS).pack(anchor="center")
 
# Équipements : 2 colonnes x 3 lignes, nom + état écrits sur deux lignes dans chaque bouton
grille_equip = Frame(zone_contexte, bg=BLANC)
grille_equip.pack(fill=BOTH, expand=True, pady=(4, 0))
grille_equip.grid_columnconfigure((0, 1), weight=1, uniform="equip")
for i, nom in enumerate(ACTIONNEURS):
    boutons_actionneurs[nom] = bouton(grille_equip, text=f"{nom}\n{ACTIONNEURS[nom][1][0]}", font=('David', 12, 'bold'),
                                      command=lambda n=nom: etat_suivant(n))
    boutons_actionneurs[nom].grid(row=i // 2, column=i % 2, sticky="nsew", padx=3, pady=3)
    grille_equip.grid_rowconfigure(i // 2, weight=1)
 
# ----- Barre du bas : bouton ENVOYER, brique "État", bouton QUITTER -----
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
 
Button(fenetre, text="ENVOYER", font=('David', 22, 'bold'), bg=VERT, fg=BLANC, activebackground='#25804a',
       relief=FLAT, bd=0, command=appui_envoyer).grid(row=1, column=0, sticky="nsew", padx=(10, 5), pady=(5, 10))
 
bas_droite = Frame(fenetre, bg=FOND)
bas_droite.grid(row=1, column=1, sticky="nsew", padx=(5, 10), pady=(5, 10))
bas_droite.grid_columnconfigure(0, weight=1)
bas_droite.grid_rowconfigure(0, weight=1)
 
carte_etat, zone_etat = brique(bas_droite, "État")
carte_etat.grid(row=0, column=0, sticky="nsew")
Label(zone_etat, textvariable=var_statut, font=('David', 12), bg=BLANC, fg=TEXTE,
      wraplength=330, justify=LEFT, anchor="w").pack(fill=X)
Label(zone_etat, textvariable=var_minuteur, font=('David', 11), bg=BLANC, fg=GRIS, anchor="w").pack(fill=X)
 
bouton(bas_droite, text="QUITTER", font=('David', 11, 'bold'),
       command=fenetre.destroy).grid(row=0, column=1, sticky="ns", padx=(8, 0))
 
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
 
def valeur_ou_tirets(v):
    """Affiche la valeur si c'est un nombre, sinon '--' (capteur pas prêt)."""
    return v if est_nombre(v) else "--"
 
def boucle_tous():
    """Lit les capteurs et met l'affichage à jour (chaque capteur est lu UNE fois par tour)."""
    temp, hum = read_DHT22()
    eco2, aqi = read_ENS160()
    lux = read_BH1750()
    texte = (f"CO2 : {valeur_ou_tirets(eco2)} ppm\n"
             f"Qualité de l'air : {valeur_ou_tirets(aqi)}/5\n"
             f"Température : {valeur_ou_tirets(temp)} °C\n"
             f"Humidité : {valeur_ou_tirets(hum)} %\n"
             f"Luminosité : {valeur_ou_tirets(lux)} lux")
    if not all(est_nombre(v) for v in (eco2, aqi, temp, hum, lux)):
        texte += "\n\nCapteur(s) en préparation..."
    label_tous.configure(text=texte)
 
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
 
afficher_messages()
boucle_minuteur()
boucle_tous()
fenetre.mainloop()
