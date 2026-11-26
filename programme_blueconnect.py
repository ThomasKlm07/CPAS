# =====================================================================
#  programme_blueconnect.py : programme du Raspberry Pi (boîtier BlueConnect)
#
#  Ce que fait le programme, en résumé :
#    1. il lit les capteurs toutes les 2 secondes et affiche les valeurs à l'écran ;
#    2. l'utilisateur règle le "contexte" (salle, nombre de personnes, fenêtre ouverte ou non...)
#       en touchant les boutons de l'écran.
#       La salle se choisit en 3 questions successives (pop-ups tactiles) :
#       bâtiment (A, B, C ou Autre) -> étage (0, 1, 2) -> numéro (00 à 19) ;
#    3. bouton ENREGISTRER  -> la mesure + le contexte sont ajoutés dans un FICHIER (mesures.jsonl).
#       Cela se fait aussi tout seul toutes les X minutes (voir INTERVALLE_MINUTES) ;
#    4. bouton SE CONNECTER AU WI-FI -> le Raspberry se connecte au Wi-Fi
#       (grâce au programme connexion_wifi.py) ;
#       bouton SE DÉCONNECTER DU WI-FI -> le Raspberry se déconnecte du Wi-Fi (même programme) ;
#    5. bouton ENVOYER -> toutes les mesures du fichier sont envoyées à la BASE DE DONNÉES
#       (il faut être connecté au Wi-Fi). Les mesures bien envoyées sont retirées du fichier.
#
#  Rien n'est donc envoyé à la base sans que l'utilisateur appuie sur ENVOYER.
#
#  Le fichier "mesures.jsonl" contient UNE mesure par ligne, écrite en JSON, par exemple :
#    {"co2": 650, "aqi": 2, "temperature": 21.5, "humidite": 45.3, "luminosite": 300,
#     "salle": "A203", "nb_personnes": 24, "actionneurs": {"Fenêtre": "Fermée"}, "date_mesure": "2026-11-12 09:30:00"}
# =====================================================================
 
# ---------- Les "bibliothèques" : des programmes déjà écrits que l'on réutilise ----------
import smbus            # parler aux capteurs branchés sur le Raspberry (bus I2C)
import time             # connaître l'heure, attendre
import json             # écrire / lire des données au format JSON
import os               # savoir si un fichier existe
import queue            # "boîte aux lettres" pour échanger des messages entre deux parties du programme
import threading        # faire tourner une tâche longue en arrière-plan (sans bloquer l'écran)
import requests         # envoyer des données sur le réseau vers le serveur
import Adafruit_DHT     # lire le capteur de température / humidité DHT22
from tkinter import *   # fabriquer la fenêtre avec ses boutons (interface graphique)
 
# ====================== 1) RÉGLAGES À ADAPTER ======================
URL_SERVEUR    = "http://192.168.119.125/blueconnect/api_insert.php"  # adresse IP du PC où tourne XAMPP
API_KEY        = "MaCleSecrete123"   # clé secrète : doit être IDENTIQUE à API_KEY dans config.php
FICHIER_MESURES = "mesures.jsonl"    # fichier où sont gardées les mesures en attente d'envoi
 
INTERVALLE_MINUTES = 5       # enregistrement automatique dans le fichier toutes les X minutes
 
# Choix de la salle : bâtiment -> étage -> numéro. La salle envoyée s'écrit
# bâtiment + étage + numéro, par exemple A + 2 + 03 = "A203".
# Ces noms doivent exister dans la table eco3_zone de la base de données.
SALLE_PAR_DEFAUT = "A203"            # salle affichée au démarrage
BATIMENTS = ["A", "B", "C"]          # bâtiments proposés (en plus du bouton "Autre")
ETAGES = [0, 1, 2]                   # étages proposés
NB_NUMEROS = 20                      # numéros de salle de 00 à 19
NOM_AUTRE = "Autre"                  # valeur envoyée à la base quand on choisit "Autre"
 
# Équipements de la salle. Pour chacun :
#   nom affiché à l'écran : (début du nom dans la base, liste des états possibles)
# Les états doivent être écrits comme dans la table eco3_etat_actionneur
# (attention : "Eteint" sans accent sur le E, comme dans la base).
# Un appui sur le bouton d'un équipement passe à l'état suivant de la liste.
ACTIONNEURS = {
    "Fenêtre":         ("Fenêtre",   ["Fermée", "Ouverte"]),
    "Porte":           ("Porte",     ["Fermée", "Ouverte"]),
    "Volet":           ("Volet",     ["Ouvert", "Fermé"]),
    "Radiateur":       ("Radiateur", ["Fermé", "Ouvert"]),
    "Éclairage":       ("Eclairage", ["Eteint", "Allumé"]),
    "Vidéoprojecteur": ("Vidéoproj", ["Eteint", "Allumé"]),
}
 
# Le programme qui connecte au Wi-Fi est dans le fichier connexion_wifi.py (même dossier).
# "try / except" = on essaie, et si le fichier est introuvable on prévoit un plan B
# (une fonction qui renvoie simplement un message d'erreur) au lieu de planter.
try:
    from connexion_wifi import connecter_wifi, deconnecter_wifi
except ImportError:
    def connecter_wifi():
        return False, "fichier connexion_wifi.py introuvable (il doit être dans le même dossier)"
    def deconnecter_wifi():
        return False, "fichier connexion_wifi.py introuvable (il doit être dans le même dossier)"
 
# Le "verrou" évite que deux parties du programme modifient le fichier exactement en même temps
# (ce qui pourrait le mélanger ou l'abîmer).
verrou_fichier = threading.Lock()
 
# La "boîte aux lettres" : les tâches en arrière-plan y déposent leurs messages,
# et l'écran vient les lire. (On ne modifie pas l'écran depuis l'arrière-plan : tkinter n'aime pas ça.)
messages = queue.Queue()
 
# Moment du prochain enregistrement automatique, en secondes (time.time() = l'heure actuelle en secondes).
# Au démarrage : dans X minutes.
prochain_enregistrement = time.time() + INTERVALLE_MINUTES * 60
 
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
 
# ====================== 3) FICHIER DE MESURES ET ENVOI À LA BASE ======================
def est_nombre(x):
    """Vrai si x est un nombre (et pas un message d'erreur comme 'Capteur en chauffe')."""
    return isinstance(x, (int, float))
 
def _lire_lignes():
    """Lit les mesures du fichier : une ligne = une mesure.
    (Le _ au début du nom rappelle qu'on l'utilise seulement avec le verrou, voir plus bas.)"""
    if not os.path.exists(FICHIER_MESURES):      # pas de fichier = aucune mesure en attente
        return []
    with open(FICHIER_MESURES) as f:
        return [l for l in f if l.strip()]       # on garde seulement les lignes non vides
 
def compter_mesures():
    """Renvoie le nombre de mesures en attente dans le fichier."""
    with verrou_fichier:                         # "with verrou" : on réserve le fichier le temps de la lecture
        return len(_lire_lignes())
 
def ajouter_mesure(payload):
    """Ajoute une mesure à la fin du fichier. 'payload' est un dictionnaire (les données de la mesure)."""
    with verrou_fichier:
        with open(FICHIER_MESURES, "a") as f:    # "a" = ajouter à la fin sans effacer le reste
            f.write(json.dumps(payload) + "\n")  # json.dumps transforme le dictionnaire en texte JSON
 
def retirer_premieres(k):
    """Retire du fichier les k premières mesures (celles qui viennent d'être envoyées)."""
    with verrou_fichier:
        restantes = _lire_lignes()[k:]           # [k:] = toutes les lignes SAUF les k premières
        with open(FICHIER_MESURES, "w") as f:    # "w" = on réécrit le fichier avec ce qui reste
            f.writelines(restantes)
 
def poster(payload):
    """Envoie UNE mesure au serveur (api_insert.php). Renvoie le code de réponse : 200 = bien enregistrée."""
    r = requests.post(URL_SERVEUR, json=payload,
                      headers={"X-API-KEY": API_KEY},   # la clé secrète, vérifiée par le serveur
                      timeout=5)                        # on abandonne après 5 secondes sans réponse
    return r.status_code
 
def envoyer_fichier():
    """Envoie au serveur toutes les mesures du fichier, une par une, dans l'ordre.
    Renvoie 3 choses : (nombre envoyées, nombre restantes, texte du problème s'il y en a un)."""
    with verrou_fichier:
        lignes = _lire_lignes()          # on prend une "photo" du fichier au départ
    # (pendant l'envoi, de nouvelles mesures peuvent être ajoutées au fichier : elles ne sont pas perdues,
    #  car on retire seulement les premières lignes de la photo)
    envoyees = 0
    probleme = ""
    for ligne in lignes:
        try:
            code = poster(json.loads(ligne))      # json.loads retransforme le texte JSON en dictionnaire
        except requests.RequestException:         # pas de réponse (pas de Wi-Fi...) : on s'arrête, on garde la suite
            probleme = "serveur injoignable, connectez le Wi-Fi"
            break
        if code != 200:                           # le serveur refuse cette mesure : on s'arrête
            probleme = f"mesure refusée par le serveur (code {code})"
            break
        envoyees += 1
    if envoyees:
        retirer_premieres(envoyees)               # on retire du fichier seulement ce qui est bien parti
    return envoyees, len(lignes) - envoyees, probleme
 
def tache_wifi():
    """Tâche exécutée en arrière-plan quand on appuie sur SE CONNECTER AU WI-FI.
    (En arrière-plan pour que l'écran ne se fige pas pendant les 30 secondes que peut durer la connexion.)"""
    try:
        messages.put(("info", "Connexion au Wi-Fi en cours..."))
        reussi, texte = connecter_wifi()                  # programme du fichier connexion_wifi.py
        if reussi:
            messages.put(("ok", texte))
        else:
            print(texte)                                  # le message complet reste visible dans le terminal
            if len(texte) > 40:                           # à l'écran, on le raccourcit pour qu'il tienne dans la brique "État"
                texte = texte[:40] + "..."
            messages.put(("erreur", "Wi-Fi non connecté : " + texte))
    finally:
        messages.put(("fin_wifi", ""))   # "finally" : exécuté dans tous les cas, pour réactiver le bouton
 
def tache_deconnexion():
    """Tâche exécutée en arrière-plan quand on appuie sur SE DÉCONNECTER DU WI-FI (même principe que tache_wifi)."""
    try:
        messages.put(("info", "Déconnexion du Wi-Fi en cours..."))
        reussi, texte = deconnecter_wifi()                # programme du fichier connexion_wifi.py
        if reussi:
            messages.put(("ok", texte))
        else:
            print(texte)
            if len(texte) > 40:
                texte = texte[:40] + "..."
            messages.put(("erreur", "Wi-Fi non déconnecté : " + texte))
    finally:
        messages.put(("fin_wifi", ""))   # réactive les boutons Wi-Fi

def tache_envoi():
    """Tâche exécutée en arrière-plan quand on appuie sur ENVOYER : envoie le fichier à la base."""
    try:
        messages.put(("info", "Envoi des mesures à la base de données..."))
        envoyees, restantes, probleme = envoyer_fichier()
        if probleme:
            messages.put(("erreur", f"{envoyees} envoyée(s), {restantes} gardée(s) : {probleme}"))
        elif envoyees == 0:
            messages.put(("ok", "Aucune mesure à envoyer."))
        else:
            messages.put(("ok", f"{envoyees} mesure(s) envoyée(s) à {time.strftime('%H:%M:%S')}"))
    finally:
        messages.put(("fin_envoi", ""))  # réactive le bouton ENVOYER
 
# ====================== 4) ÉCRAN TACTILE ======================
# Couleurs et polices (modifiez-les ici, elles changent partout)
FOND   = '#F653A6'    # fond rose de la fenêtre
BLANC  = '#FFFFFF'    # fond des briques
BORD   = '#C73A85'    # bord des briques
TEXTE  = '#1f2933'    # texte
GRIS   = '#6b7785'    # titres des briques
BOUTON = '#EEF0F3'    # fond des boutons
VERT   = '#2e9e5b'    # bouton ENREGISTRER (fichier)
BLEU   = '#2f7fb5'    # bouton SE CONNECTER AU WI-FI
ROUGE  = '#c0392b'    # bouton SE DÉCONNECTER DU WI-FI
TEXTE_CONNEXION    = "SE CONNECTER\nAU WI-FI"        # textes des boutons Wi-Fi (sur 2 lignes)
TEXTE_DECONNEXION  = "SE DÉCONNECTER\nDU WI-FI"
VIOLET = '#6a3fa0'    # bouton ENVOYER (base de données)
POLICE = ('David', 14, 'bold')
GROS   = ('David', 18, 'bold')
 
fenetre = Tk()                     # la fenêtre principale
fenetre.geometry("800x430")        # taille de l'écran du boîtier
fenetre.resizable(False, False)    # on ne peut pas l'agrandir
fenetre.title("Blue Connect")
fenetre.configure(bg=FOND)         # bg = couleur de fond
# fenetre.attributes('-fullscreen', True)   # à activer pour l'écran tactile du boîtier
 
def brique(parent, titre):
    """Fabrique une 'brique' : un cadre blanc avec un bord et un titre, qui contient un groupe d'informations.
    Renvoie le cadre complet et la zone intérieure où l'on place ensuite les éléments."""
    cadre = Frame(parent, bg=BLANC, highlightbackground=BORD, highlightthickness=2)
    Label(cadre, text=titre.upper(), font=('David', 11, 'bold'), bg=BLANC, fg=GRIS).pack(anchor="w", padx=10, pady=(6, 0))
    interieur = Frame(cadre, bg=BLANC)
    interieur.pack(fill=BOTH, expand=True, padx=10, pady=(2, 8))
    return cadre, interieur
 
def bouton(parent, **options):
    """Fabrique un bouton gris à l'aspect uniforme (les options : texte, police, action...)."""
    return Button(parent, bg=BOUTON, activebackground='#dde1e6', fg=TEXTE, relief=FLAT, bd=0, **options)
 
derniere_mesure = {}      # dernières valeurs lues sur les capteurs, utilisées pour l'enregistrement
 
# Les "StringVar" sont des textes que l'on peut modifier : l'écran se met à jour tout seul quand on change leur valeur.
var_statut = StringVar(value=f"Une mesure est enregistrée toutes les {INTERVALLE_MINUTES} min")
var_minuteur = StringVar(value="")
var_attente = StringVar(value="")
 
# La fenêtre est découpée en une grille : 2 colonnes (la gauche plus étroite : 2 contre 3)
# et 2 lignes (les briques en haut, la barre de boutons en bas, haute de 86 pixels).
fenetre.grid_columnconfigure(0, weight=2, uniform="col")
fenetre.grid_columnconfigure(1, weight=3, uniform="col")
fenetre.grid_rowconfigure(0, weight=1)
fenetre.grid_rowconfigure(1, minsize=86)
 
# ----- Brique 1 (gauche) : les mesures + le bouton Wi-Fi -----
carte_mesures, zone_mesures = brique(fenetre, "Mesures")
carte_mesures.grid(row=0, column=0, sticky="nsew", padx=(10, 5), pady=(10, 5))   # sticky="nsew" : remplit toute la case
 
def appui_wifi():
    """Appui sur SE CONNECTER AU WI-FI."""
    # on bloque les DEUX boutons Wi-Fi le temps de l'opération (on ne connecte pas et déconnecte pas en même temps)
    bouton_wifi.configure(state=DISABLED, text="Connexion\nen cours...")
    bouton_deconnexion.configure(state=DISABLED)
    threading.Thread(target=tache_wifi, daemon=True).start()              # on lance la tâche en arrière-plan

def appui_deconnexion():
    """Appui sur SE DÉCONNECTER DU WI-FI."""
    bouton_deconnexion.configure(state=DISABLED, text="Déconnexion\nen cours...")
    bouton_wifi.configure(state=DISABLED)
    threading.Thread(target=tache_deconnexion, daemon=True).start()

# Les éléments du bas sont placés en premier (side=BOTTOM), les mesures prennent la place restante.
# Les deux boutons Wi-Fi sont côte à côte dans une même barre. Sa hauteur est FIXE (60 pixels) :
# le texte est sur 2 lignes, et on garde ainsi de la place pour les mesures au-dessus.
barre_wifi = Frame(zone_mesures, bg=BLANC, height=60)
barre_wifi.pack_propagate(False)
barre_wifi.pack(side=BOTTOM, fill=X)
barre_wifi.grid_columnconfigure((0, 1), weight=1, uniform="wifi")    # 2 colonnes de même largeur
barre_wifi.grid_rowconfigure(0, weight=1)
bouton_wifi = Button(barre_wifi, text=TEXTE_CONNEXION, font=('David', 11, 'bold'),
                     bg=BLEU, fg=BLANC, activebackground='#25658f', relief=FLAT, bd=0, command=appui_wifi)
bouton_wifi.grid(row=0, column=0, sticky="nsew", padx=(0, 2))
bouton_deconnexion = Button(barre_wifi, text=TEXTE_DECONNEXION, font=('David', 11, 'bold'),
                            bg=ROUGE, fg=BLANC, activebackground='#962d22', relief=FLAT, bd=0,
                            command=appui_deconnexion)
bouton_deconnexion.grid(row=0, column=1, sticky="nsew", padx=(2, 0))
Label(zone_mesures, textvariable=var_attente, font=('David', 11), bg=BLANC, fg=GRIS,
      anchor="w").pack(side=BOTTOM, fill=X, pady=(0, 4))                    # "Mesures en attente d'envoi : N"
label_tous = Label(zone_mesures, text='En attente des données...', font=('David', 17),
                   bg=BLANC, fg=TEXTE, justify=LEFT, anchor="nw", wraplength=290)
label_tous.pack(fill=BOTH, expand=True)                                     # les valeurs des capteurs
 
# ----- Brique 2 (droite) : le contexte (salle, personnes, équipements) -----
carte_contexte, zone_contexte = brique(fenetre, "Contexte")
carte_contexte.grid(row=0, column=1, sticky="nsew", padx=(5, 10), pady=(10, 5))
 
var_salle = StringVar(value=SALLE_PAR_DEFAUT)           # salle choisie
var_nb = IntVar(value=0)                                # nombre de personnes
etats = {nom: IntVar(value=0) for nom in ACTIONNEURS}   # numéro de l'état choisi pour chaque équipement (0 = le premier)
boutons_actionneurs = {}                                # les boutons des équipements, retrouvés par leur nom
 
def changer_nb(delta):
    """Ajoute delta au nombre de personnes (delta peut être négatif), entre 0 et 300."""
    var_nb.set(max(0, min(300, var_nb.get() + delta)))
 
def etat_suivant(nom):
    """Un appui sur un équipement passe à l'état suivant (ex : Fermée -> Ouverte -> Fermée...)."""
    etats[nom].set((etats[nom].get() + 1) % len(ACTIONNEURS[nom][1]))      # le % fait revenir au début de la liste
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
    popup = Toplevel(fenetre)                          # Toplevel = une 2e fenêtre par-dessus la première
    popup.title("Choisir la salle")
    popup.configure(bg=FOND)
    popup.geometry("640x400+80+15")    # largeur x hauteur + position (centrée sur l'écran 800x430)
    popup.transient(fenetre)           # reste devant la fenêtre principale
    popup.grab_set()                   # bloque le reste de l'écran tant qu'elle est ouverte
 
    zone = Frame(popup, bg=FOND)       # zone qu'on vide et qu'on remplit à chaque question
    zone.pack(fill=BOTH, expand=True)
 
    def terminer(salle):
        """Dernière étape : on enregistre la salle choisie et on ferme le pop-up."""
        var_salle.set(salle)
        bouton_salle.configure(text=texte_bouton_salle(salle))
        popup.destroy()
 
    def afficher_question(titre, options, commande, colonnes, precedent=None):
        """Efface le pop-up et affiche une question avec ses boutons de réponse.
        options    : liste de (texte du bouton, valeur transmise à 'commande')
        commande   : fonction appelée avec la valeur du bouton touché
        colonnes   : nombre de boutons par ligne
        precedent  : fonction appelée par le bouton Retour (None = pas de bouton Retour)"""
        for w in zone.winfo_children():                # on efface la question précédente
            w.destroy()
        Label(zone, text=titre, font=GROS, bg=FOND).pack(pady=(14, 6))
        grille = Frame(zone, bg=FOND)
        grille.pack(fill=BOTH, expand=True, padx=15)
        grille.grid_columnconfigure(tuple(range(colonnes)), weight=1, uniform="rep")
        for i, (texte, valeur) in enumerate(options):  # un bouton par réponse possible
            Button(grille, text=texte, font=GROS, relief=FLAT, bd=0, bg=BLANC, fg=TEXTE,
                   activebackground='#dde1e6',
                   command=lambda v=valeur: commande(v)          # lambda : retient la valeur de CE bouton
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
        options = [(f"{n:02d}", n) for n in range(NB_NUMEROS)]       # :02d = toujours 2 chiffres (03, 12...)
        afficher_question(f"Salle {batiment}{etage}__ : quel numéro ?", options,
                          lambda n: terminer(f"{batiment}{etage}{n:02d}"),
                          colonnes=5, precedent=lambda: question_etage(batiment))
 
    question_batiment()                    # on commence par la première question
 
# Bouton qui ouvre la fenêtre de choix de la salle
bouton_salle = bouton(zone_contexte, text=texte_bouton_salle(SALLE_PAR_DEFAUT), font=GROS, command=ouvrir_popup_salle)
bouton_salle.pack(fill=X, pady=(0, 4), ipady=2)
 
# Nombre de personnes : -5  -  [valeur]  +  +5   (sur une seule ligne, en 5 colonnes égales)
ligne_nb = Frame(zone_contexte, bg=BLANC)
ligne_nb.pack(fill=X, pady=(0, 2))
ligne_nb.grid_columnconfigure((0, 1, 2, 3, 4), weight=1, uniform="nb")
bouton(ligne_nb, text="−5", font=POLICE, command=lambda: changer_nb(-5)).grid(row=0, column=0, sticky="nsew", padx=2, ipady=2)
bouton(ligne_nb, text="−",  font=GROS,   command=lambda: changer_nb(-1)).grid(row=0, column=1, sticky="nsew", padx=2)
Label(ligne_nb, textvariable=var_nb, font=GROS, bg=BLANC, fg=TEXTE).grid(row=0, column=2, sticky="nsew")
bouton(ligne_nb, text="+",  font=GROS,   command=lambda: changer_nb(1)).grid(row=0, column=3, sticky="nsew", padx=2)
bouton(ligne_nb, text="+5", font=POLICE, command=lambda: changer_nb(5)).grid(row=0, column=4, sticky="nsew", padx=2, ipady=2)
Label(zone_contexte, text="personne(s) présente(s)", font=('David', 11), bg=BLANC, fg=GRIS).pack(anchor="center")
 
# Équipements : 2 colonnes x 3 lignes, nom + état écrits sur deux lignes dans chaque bouton
grille_equip = Frame(zone_contexte, bg=BLANC)
grille_equip.pack(fill=BOTH, expand=True, pady=(2, 0))
grille_equip.grid_columnconfigure((0, 1), weight=1, uniform="equip")
for i, nom in enumerate(ACTIONNEURS):                    # enumerate donne le numéro i de chaque équipement (0, 1, 2...)
    boutons_actionneurs[nom] = bouton(grille_equip, text=f"{nom}\n{ACTIONNEURS[nom][1][0]}", font=('David', 12, 'bold'),
                                      command=lambda n=nom: etat_suivant(n))
    boutons_actionneurs[nom].grid(row=i // 2, column=i % 2, sticky="nsew", padx=3, pady=2)   # // = ligne, % = colonne
    grille_equip.grid_rowconfigure(i // 2, weight=1)
 
# ----- Barre du bas : boutons ENREGISTRER et ENVOYER, brique "État", bouton QUITTER -----
def lire_contexte():
    """Rassemble ce qui est réglé à l'écran : salle, nombre de personnes, état des équipements."""
    return {
        "salle": var_salle.get(),
        "nb_personnes": var_nb.get(),
        # exemple : {"Fenêtre": "Fermée", "Porte": "Ouverte", "Eclairage": "Allumé", ...}
        "actionneurs": {ACTIONNEURS[nom][0]: ACTIONNEURS[nom][1][etats[nom].get()]
                        for nom in ACTIONNEURS},
    }
 
def mettre_a_jour_compteur():
    """Affiche combien de mesures attendent dans le fichier."""
    var_attente.set(f"Mesures en attente d'envoi : {compter_mesures()}")
 
def enregistrer_mesure(automatique):
    """Enregistre dans le FICHIER les dernières mesures + le contexte réglé à l'écran.
    automatique = True quand c'est le minuteur qui déclenche, False quand c'est le bouton."""
    global prochain_enregistrement          # "global" : on modifie la variable définie tout en haut du programme
    m = derniere_mesure
    # Si un capteur n'est pas prêt (il affiche un message au lieu d'un nombre), on n'enregistre pas
    if not m or not all(est_nombre(v) for v in m.values()):
        if automatique:
            prochain_enregistrement = time.time() + 30    # capteurs pas prêts : on réessaie dans 30 secondes
            var_statut.set("Capteurs pas prêts : nouvel essai dans 30 s")
        else:
            var_statut.set("Capteurs pas prêts (chauffe en cours) : réessayez dans un instant")
        return
    # La mesure est enregistrée : le minuteur repart de zéro (prochain enregistrement dans X minutes)
    prochain_enregistrement = time.time() + INTERVALLE_MINUTES * 60
    # On regroupe dans un seul dictionnaire : les mesures, le contexte et la date (** = "déballer" un dictionnaire)
    payload = {**m, **lire_contexte(), "date_mesure": time.strftime("%Y-%m-%d %H:%M:%S")}
    ajouter_mesure(payload)
    mettre_a_jour_compteur()
    var_statut.set(("Enregistrement automatique" if automatique else "Mesure enregistrée")
                   + " à " + time.strftime("%H:%M:%S"))
 
def appui_enregistrer():
    """Appui sur ENREGISTRER : on enregistre une mesure dans le fichier tout de suite."""
    enregistrer_mesure(automatique=False)
 
def appui_envoyer():
    """Appui sur ENVOYER : on envoie le fichier à la base de données."""
    bouton_envoyer.configure(state=DISABLED, text="Envoi en cours...")    # on bloque le bouton le temps de l'envoi
    threading.Thread(target=tache_envoi, daemon=True).start()             # envoi en arrière-plan
 
# Le bouton du bas à gauche est coupé en DEUX : à gauche ENREGISTRER (fichier), à droite ENVOYER (base de données)
bas_gauche = Frame(fenetre, bg=FOND, height=86)
bas_gauche.grid_propagate(False)       # hauteur FIXE : la barre du bas ne grandit jamais, quel que soit le texte affiché
bas_gauche.grid(row=1, column=0, sticky="nsew", padx=(10, 5), pady=(5, 10))
bas_gauche.grid_columnconfigure((0, 1), weight=1, uniform="bas")     # 2 colonnes de même largeur
bas_gauche.grid_rowconfigure(0, weight=1)
Button(bas_gauche, text="ENREGISTRER\n(fichier)", font=('David', 14, 'bold'), bg=VERT, fg=BLANC,
       activebackground='#25804a', relief=FLAT, bd=0, command=appui_enregistrer
       ).grid(row=0, column=0, sticky="nsew", padx=(0, 3))
bouton_envoyer = Button(bas_gauche, text="ENVOYER\n(à la base)", font=('David', 14, 'bold'), bg=VIOLET, fg=BLANC,
                        activebackground='#52307d', relief=FLAT, bd=0, command=appui_envoyer)
bouton_envoyer.grid(row=0, column=1, sticky="nsew", padx=(3, 0))
 
# Bas à droite : la brique "État" (messages + minuteur) et le bouton QUITTER
bas_droite = Frame(fenetre, bg=FOND, height=86)
bas_droite.grid_propagate(False)       # même chose : hauteur fixe
bas_droite.grid(row=1, column=1, sticky="nsew", padx=(5, 10), pady=(5, 10))
bas_droite.grid_columnconfigure(0, weight=1)
bas_droite.grid_rowconfigure(0, weight=1)
 
# La brique "État" est faite à la main : la 1re ligne contient le titre "ÉTAT" à gauche et le compte à rebours
# à droite, ce qui laisse la place à 2 lignes complètes pour le message en dessous.
carte_etat = Frame(bas_droite, bg=BLANC, highlightbackground=BORD, highlightthickness=2)
carte_etat.grid(row=0, column=0, sticky="nsew")
entete = Frame(carte_etat, bg=BLANC)
entete.pack(fill=X, padx=10, pady=(4, 0))
Label(entete, text="ÉTAT", font=('David', 11, 'bold'), bg=BLANC, fg=GRIS).pack(side=LEFT)
Label(entete, textvariable=var_minuteur, font=('David', 11), bg=BLANC, fg=GRIS).pack(side=RIGHT)
Label(carte_etat, textvariable=var_statut, font=('David', 12), bg=BLANC, fg=TEXTE,
      wraplength=330, justify=LEFT, anchor="nw", height=2          # height=2 : on réserve 2 lignes de texte
      ).pack(fill=X, padx=10)                                       # wraplength : retour à la ligne automatique
 
bouton(bas_droite, text="QUITTER", font=('David', 11, 'bold'),
       command=fenetre.destroy).grid(row=0, column=1, sticky="ns", padx=(8, 0))
 
# ----- Les "boucles" : des fonctions qui se relancent toutes seules grâce à fenetre.after(durée en ms, fonction) -----
def afficher_messages():
    """Toutes les 0,3 s : lit la boîte aux lettres et affiche à l'écran les messages
    envoyés par les tâches d'arrière-plan (Wi-Fi et envoi)."""
    try:
        while True:
            genre, texte = messages.get_nowait()          # prend un message (lève queue.Empty s'il n'y en a plus)
            if genre == "fin_wifi":                       # connexion ou déconnexion terminée : on réactive les 2 boutons
                bouton_wifi.configure(state=NORMAL, text=TEXTE_CONNEXION)
                bouton_deconnexion.configure(state=NORMAL, text=TEXTE_DECONNEXION)
            elif genre == "fin_envoi":                    # l'envoi est terminé : on réactive son bouton
                bouton_envoyer.configure(state=NORMAL, text="ENVOYER\n(à la base)")
            else:
                var_statut.set(texte)                     # sinon c'est un message à afficher
            mettre_a_jour_compteur()
    except queue.Empty:                                   # plus de message : on passe à la suite
        pass
    fenetre.after(300, afficher_messages)                 # on se relance dans 300 ms
 
def boucle_minuteur():
    """Chaque seconde : affiche le temps restant et enregistre automatiquement quand il est écoulé."""
    reste = int(prochain_enregistrement - time.time())    # secondes restantes avant le prochain enregistrement
    if reste <= 0:
        enregistrer_mesure(automatique=True)
        reste = max(0, int(prochain_enregistrement - time.time()))
    # reste // 60 = les minutes, reste % 60 = les secondes (:02d = toujours 2 chiffres, ex : 04:05)
    var_minuteur.set(f"Enregistrement auto dans {reste // 60:02d}:{reste % 60:02d}")
    fenetre.after(1000, boucle_minuteur)
 
def valeur_ou_tirets(v):
    """Affiche la valeur si c'est un nombre, sinon '--' (capteur pas prêt)."""
    return v if est_nombre(v) else "--"
 
def boucle_tous():
    """Toutes les 2 secondes : lit les capteurs et met l'affichage à jour (chaque capteur est lu UNE fois par tour)."""
    temp, hum = read_DHT22()
    eco2, aqi = read_ENS160()
    lux = read_BH1750()
    texte = (f"CO2 : {valeur_ou_tirets(eco2)} ppm\n"
             f"Qualité de l'air : {valeur_ou_tirets(aqi)}/5\n"
             f"Température : {valeur_ou_tirets(temp)} °C\n"
             f"Humidité : {valeur_ou_tirets(hum)} %\n"
             f"Luminosité : {valeur_ou_tirets(lux)} lux")
    if not all(est_nombre(v) for v in (eco2, aqi, temp, hum, lux)):
        texte += "\nCapteur(s) en préparation..."
    label_tous.configure(text=texte)                      # on change le texte affiché dans la brique "Mesures"
 
    # On garde ces valeurs : c'est elles qui seront enregistrées dans le fichier
    derniere_mesure.clear()
    derniere_mesure.update({"co2": eco2, "aqi": aqi, "temperature": temp,
                            "humidite": hum, "luminosite": lux})
    label_tous.after(2000, boucle_tous)   # le DHT22 ne supporte pas < 2 s entre deux lectures
 
# ====================== 5) DÉMARRAGE ======================
mettre_a_jour_compteur()     # affiche le nombre de mesures déjà dans le fichier
afficher_messages()          # lance les 3 boucles ci-dessus
boucle_minuteur()
boucle_tous()
fenetre.mainloop()           # affiche la fenêtre et attend les appuis sur les boutons (jusqu'à QUITTER)
