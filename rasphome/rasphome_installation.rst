
.. toctree::
   :maxdepth: 2
   :caption: Table des matières


V1.7, 2024-04-17: SA \| Debian 12, Mise à jour de la doc sur webmin,
rspamd, pritunl, nextcloud, mealie, borg-backup, vaultwarden V1.6,
2024-03-14: SA \| Passage sur Contabo, Debian 12, Raspberry pi 5, ajout
du Motd, Correction du générateur readthedocs V1.3, 2021-05-19: SA \|
Création du document :authortitle: CTO :reviewer: Stéphane Apiou \| CTO
:approver: Stéphane Apiou \| CTO :access: Public

.. _`_avant_propos`:

Avant propos
============

Ce document est disponible sur le site
`ReadTheDocs <https://serveur-home-raspberry-pi.readthedocs.io>`__

.. figure:: diag-qrcode-md5-ca9d818d3232226fdda46fca34ff0de9.svg
   :alt: Diagram

et sur `Github <https://github.com/stefapi/vps_installation>`__. Sur
Github vous trouverez aussi les versions PDF, EPUB, HTML, Docbook et
Asciidoc de ce document

Cette documentation décrit la méthode que j’ai utilisé pour installer un
serveur linux de gestion du reseau Home (site auto hébergé) avec un
raspberry PI.

Elle est le résultat de très nombreuses heures de travail pour collecter
la documentation nécessaire.

Le coût pour mettre en oeuvre ce type de serveur est relativement
faible:

- Compter 15-18€TTC/an pour un nom de domaine classique (mais il peut y
  avoir des promos)

- Comptez 47€ pour acheter une carte Raspberry PI 4 (1Go de Ram) et 67€
  pour un PI 4 avec 4Go de Ram ou 94€ pour un PI 5 avec 8Go de Ram. A
  cela il faut ajouter un boitier, une alim et une flash de 64 ou 128 Go
  (prenez les cartes SD les plus rapide possible en écriture).

Vous en aurez donc entre 80€ pour une petite Configuration Raspberry PI
4 1Go, flash de 64 Go et 160€ pour une configuration Raspberry PI 5 8 Go
et une flash de 512 Go.

Il existe aussi des kits permettant de mettre en oeuvre des cartes NVME
avec un gros gain de performance disque.

Par rapport à une solution VPS directement dans le cloud, ce budget
correspond à 7-16 mois d’abonnement selon la configuration. Si vous avez
la Fibre chez vous, il est nettement plus rentable d’utiliser un
Raspberry que de prendre un abonnement VPS.

.. _root_login:

Se loguer root sur le serveur
=============================

À de nombreux endroits dans la documentation, il est demandé de se
loguer root sur le serveur. Pour se loguer root, et dans l’hypothèse que
vous avez mis en place un compte sudo:

1. De votre machine locale, loguez vous avec votre compte
   ``<sudo_username>``. Tapez :

   .. code:: bash

      ssh <sudo_username>@<example.com> 

   - Remplacez ici <sudo_username> par votre nom de login et
     <example.com> par votre nom de domaine ou son adresse IP. Au début
     votre nom de domaine acheté n’est pas encore configuré. Il faut
     donc utiliser le nom de machine (par exemple pour un VPS OVH:
     ``vpsxxxxxx.ovh.net``, pour un VPS Contabo:
     ``vmixxxxxx.contaboserver.net`` ou pour un Raspberry Pi:
     ``<hostname>.local``, ``raspberrypi.local`` par défaut) ou votre
     adresse IP.

     ou utilisez PuTTY (ou le client ``ssh`` intégré à Windows 10/11) si
     vous êtes sous Windows.

2. Tapez votre mot de passe s’il est demandé. Si vous avez installé une
   `clé de connexion <#ssh_remotekey>`__ ce ne devrait pas être le cas.

3. Loguez-vous ``root``. Tapez :

   .. code:: bash

      sudo bash

   Un mot de passe vous est demandé. Tapez le mot de passe de votre
   compte ``<sudo_username>`` (pas celui de root).

4. Dans le cas contraire (pas de sudo créé et connexion en root directe
   sur le serveur, ce qui n’est possible qu’avant d’avoir `interdit le
   login direct en root <#ban_root_ssh>`__):

   a. Se loguer root sur le serveur distant. Tapez:

      .. code:: bash

         ssh root@<example.com> 

      - Remplacez ici <example.com> par votre nom de domaine, le nom de
        machine ou l’adresse IP du serveur.

        Tapez ensuite votre mot de passe root.

.. _pass_gen:

Gestion des mots de passe
=========================

À propos des mots de passe: il est conseillé de saisir des mots de passe
d’au moins 12 caractères contenant des
majuscules/minuscules/nombres/caractères spéciaux. Une autre façon de
faire est de saisir de longues phrases. Par exemple: 'J’aime manger de
la mousse au chocolat parfumée à la menthe'. Ce dernier exemple a un
taux de complexité bien meilleur qu’un mot de passe classique. Il est
aussi plus facile à retenir que 'Az3~1ym_a&'.

Cependant, si vous êtes en manque d’inspiration et que vous souhaitez
générer des mots de passe, voici quelques méthodes (à exécuter sur le
serveur ou sur votre machine locale Linux):

1. En se basant sur la date. Tapez:

   .. warning::

      Cette méthode est déconseillée pour des mots de passe sensibles:
      la date étant prévisible, le mot de passe peut être retrouvé.
      Préférez les méthodes suivantes.

   .. code:: bash

      date +%s | sha256sum | base64 | head -c 32 ; echo 

   - remplacez 32 par la valeur qui vous convient pour générer un mot de
     passe d’une taille différente de 32 caractères

2. En se basant sur les nombres aléatoires système. Tapez l’une des deux
   lignes ci-dessous :

   .. code:: bash

      tr -cd '[:graph:]' < /dev/urandom | head -c 32; echo 
      tr -cd A-Za-z0-9 < /dev/urandom | head -c 32; echo 

   - remplacez 32 par la valeur qui vous convient pour générer un mot de
     passe d’une taille différente de 32 caractères

3. En utilisant OpenSSL. Tapez :

   .. code:: bash

      openssl rand -base64 32 | cut -c-32 

   - remplacez 32 par la valeur qui vous convient pour générer un mot de
     passe d’une taille différente de 32 caractères

4. En utilisant gpg. Tapez :

   .. code:: bash

      gpg --gen-random --armor 1 32 | cut -c-32 

   - remplacez 32 par la valeur qui vous convient pour générer un mot de
     passe d’une taille différente de 32 caractères

5. En utilisant pwgen pour générer des mots de passe qui suivent des
   règles de longueur et types de caractères.

   a. Pour installer l’outil, tapez:

      .. code:: bash

         apt install pwgen

   b. Ensuite tapez :

      .. code:: bash

         pwgen -Bcny 32 -1 

      - remplacez 32 par la valeur qui vous convient pour générer un mot
        de passe d’une taille différente de 32 caractères. La commande
        crée un mot de passe non ambigu avec au moins une majuscule, un
        chiffre et un symbole.

6. En utilisant apg pour générer des mots de passe prononçables tels
   que: ``7quiGrikCod+ (SEVEN-qui-Grik-Cod-PLUS_SIGN)``

   a. Pour installer l’outil, tapez:

      .. code:: bash

         apt install apg

   b. Ensuite tapez :

      .. code:: bash

         apg

7. En utilisant xkcdpass pour générer des passphrases comme:
   ``context smashup spiffy cuddly throttle landfall``

   a. Pour installer l’outil, tapez:

      .. code:: bash

         apt install xkcdpass

   b. Ensuite tapez :

      .. code:: bash

         xkcdpass

.. _`_installation_du_linux_sur_votre_raspberry_pi`:

Installation du linux sur votre Raspberry Pi
============================================

C’est la première étape.

Il vous faut bien choisir le type de linux que vous souhaitez installer:

- Raspberry Pi OS 64 bits (basé sur Debian 13 « trixie »): C’est la
  distribution la plus connue et celle qui offre le plus de possibilités
  juste après l’installation (notamment pour faire de la domotique,
  utiliser le GPIO …​) .

- Ubuntu 64: Elle est plus proche d’une Ubuntu standard.

Il vous faudra un lecteur de flash microSD - USB que vous brancherez sur
votre PC.

Il existe un outil nommé `Raspberry Pi
Imager <https://www.raspberrypi.com/software/>`__ disponible pour
Windows, macOS et Linux. C’est le moyen le plus simple de flasher votre
Raspberry Pi.

Pour Windows, très simple, il suffit de lancer le programme téléchargé.
Pour Linux (PC x86_64), appliquez la procédure suivante:

1. Ouvrez un terminal sur votre PC (pas besoin d’être root)

2. Tapez:

   .. code:: bash

      cd ~
      wget https://downloads.raspberrypi.com/imager/imager_latest_amd64.AppImage
      chmod +x imager_latest_amd64.AppImage
      ./imager_latest_amd64.AppImage

3. Le programme se lance. Il vous demandera le mot de passe
   administrateur de votre PC au moment de l’écriture sur la carte SD.

Suivez la procédure ci dessous commune à toutes les plateformes (les
noms des onglets sont ceux de la documentation officielle en anglais;
ils peuvent être traduits dans votre version):

1. Vous avez deux façons d’installer:

   - avec un écran et un clavier qui est la méthode la plus facile

   - en mode Headless qui est plus complexe mais ne nécessite pas
     d’écran ni de clavier. L’installation s’effectue automatiquement.

2. Dans l’onglet ``Device``, choisissez votre modèle de Raspberry puis
   cliquez sur ``Next``

3. Dans l’onglet ``OS``, choisissez ``Raspberry Pi OS (64-bit)`` ou
   ``Other general-purpose OS``\ →`Ubuntu`→`Ubuntu Desktop\` (version 64
   bits) puis cliquez sur ``Next``

4. Dans l’onglet ``Storage``, sélectionnez votre lecteur de carte SD
   (laissez coché ``Exclude system drives``) puis cliquez sur ``Next``

5. L’onglet ``Customisation`` permet de préconfigurer le Raspberry. Il
   est indispensable pour une installation headless; avec écran et
   clavier vous pouvez passer cette étape (un assistant de configuration
   se lancera au premier boot). Cliquez sur ``Next`` après chaque
   sous-onglet:

   - Donnez le nom de votre Raspberry (``hostname``)

   - Dans la localisation, choisissez le fuseau horaire ``Europe/Paris``
     par exemple et le clavier ``fr`` si vous avez un clavier Azerty

   - Donnez votre utilisateur sudo et votre mot de passe. Utilisez un
     `générateur de mot de passe <#pass_gen>`__ pour en obtenir un
     suffisamment complexe

   - Donnez votre SSID Wifi et le mot de passe de votre wifi, avec le
     pays Wi-Fi ``FR``. Vous pouvez l’afficher si vous voulez vérifier
     que la saisie est correcte.

   - Dans l’accès à distance (``Remote access``), activez ``SSH`` avec
     l’authentification par mot de passe

6. Dans l’onglet ``Writing``, vérifiez vos choix et cliquez sur
   ``Write``

7. Confirmez l’effacement de la carte en cliquant sur
   ``I understand, erase and write``

8. Attendez la fin de l’écriture et de la vérification de la flash puis
   cliquez sur ``Finish``.

9. En fonction de la méthode choisie, allez au chapitre suivant ou celui
   encore après.

.. _`_installation_avec_écran_et_clavier`:

Installation avec écran et clavier
----------------------------------

Pour ce type d’installation, il vous faut un clavier+souris et un écran.

1.  Enlevez la carte SD de votre lecteur et insérez la dans votre
    Raspberry Pi.

2.  Branchez un clavier, une souris et un écran (ou utilisez un écran
    3,5" configuré selon la procédure en annexe).

3.  Branchez votre Raspberry sur votre réseau Ethernet filaire (vous
    pouvez aussi utiliser le wifi)

4.  Démarrez votre Raspberry. Attention, les Raspberry Pi 5 ont un
    bouton ``On``

5.  Attendez environ 2 minutes le temps que le premier boot se termine.
    Pendant toute la procédure de boot, la petite led d’accès disque
    doit clignoter. Vous devez assez rapidement arriver sur le bureau

6.  Si vous n’avez pas utilisé l’onglet ``Customisation`` de l’Imager,
    un écran de configuration doit s’afficher automatiquement.

    a. Sélectionnez le pays, la langue et le fuseau horaire (France,
       français, Europe/Paris)

    b. Tapez votre compte utilisateur et votre nouveau mot de passe

    c. Choisissez votre connexion wifi et entrez le mot de passe

    d. Les mises à jour de paquets Debian ainsi que l’installation des
       traductions en français vont s’installer.

    e. Une fois les installations terminées, le Raspberry va rebooter.

7.  Une fois rebooté, sélectionnez dans le menu
    ``Préférences``\ →`Control Centre\`

    - Dans l’onglet ``Interfaces`` activez ``SSH`` et ``VNC``

    - Cliquez sur ``OK``

8.  Le serveur VNC de Raspberry Pi OS (wayvnc) utilise directement le
    compte et le mot de passe de votre utilisateur: il n’y a pas de mot
    de passe VNC spécifique à définir. Voir le chapitre `Configuration
    de VNC <#vnc>`__ pour le fonctionnement sans écran.

9.  Vous pouvez maintenant rebooter votre Raspberry sans écran et sans
    clavier pour continuer la configuration.

10. Vous avez deux options: connexion en mode SSH ou au travers d’une
    connexion VNC

Allez au chapitre `Connexion au travers du
réseau <#_connexion_au_travers_du_réseau>`__.

.. _`_installation_headless`:

Installation Headless
---------------------

Pour ce type d’installation, pas besoin d’écran, de clavier et de
souris. Tout s’effectue à distance.

1. Enlevez la carte SD de votre lecteur et insérez la dans votre
   Raspberry Pi.

2. Branchez votre Raspberry sur votre réseau Ethernet filaire si vous
   n’avez pas configuré le wifi dans l’Imager.

3. Démarrez votre Raspberry. Attention, les Raspberry Pi 5 ont un bouton
   ``On``

4. Attendez environ 2 minutes le temps que le premier boot se termine.
   Pendant toute la procédure de boot, la petite led d’accès disque doit
   clignoter.

.. _`_connexion_au_travers_du_réseau`:

Connexion au travers du réseau
------------------------------

Les commandes ci-dessous sont à taper sur votre PC (Linux).

1. Vous devez maintenant découvrir l’adresse IP de votre Raspberry, pour
   cela tapez la commande suivante:

   .. code:: bash

      ping raspberrypi.local 

   - Attention remplacez raspberrypi par le nom d’hôte que vous avez
     choisi lors de la configuration

2. Si le Raspberry a démarré correctement, cette commande doit montrer
   l’adresse IP du Raspberry et une réponse correcte au ping

   ::

      PING raspberrypi.local (192.168.3.212) 56(84) bytes of data.
      64 bytes from raspberrypi.local (192.168.3.212): icmp_seq=1 ttl=64 time=1.32 ms

3. Vous pouvez aussi utiliser la commande suivante:

   .. code:: bash

      arp -na | grep -Pi "(b8:27:eb)|(dc:a6:32)|(e4:5f:01)|(d8:3a:dd)|(2c:cf:67)|(28:cd:c1)"

4. Elle vous donnera l’adresse IP de tous les Raspberry de votre réseau
   et présents dans le cache ARP de votre PC.

5. Ensuite testez l’adresse ip trouvée

   .. code:: bash

      ping 192.168.0.100 

   - mettez ici l’adresse IP qui a été découverte.

6. Si le Raspberry a démarré correctement, cette commande doit montrer
   l’adresse IP du Raspberry et une réponse correcte au ping

   ::

      PING 192.168.0.100 (192.168.0.100) 56(84) bytes of data.
      64 bytes from 192.168.0.100: icmp_seq=1 ttl=64 time=1.49 ms

7. Si vous n’obtenez aucun résultat essayez la commande ``nmap`` sur le
   subnet de votre réseau local

   - On obtient l’adresse locale du subnet en tapant:

     .. code:: bash

        hostname -I

   - l’adresse IP de votre PC est affichée comme premier mot. Par
     exemple :\`192.168.3.10\`

   - le subnet se déduit de cette adresse en gardant les 3 premiers
     nombres (cas général de la plupart des utilisateurs).

   - Tapez:

     .. code:: bash

        sudo nmap -sn 192.168.3.0/24 

     - Suite à l’exemple d’adresse obtenue à l’étape précédente, nous
       avons remplacé le 10 à la fin de l’adresse IP par 0. Le ``sudo``
       permet à nmap d’afficher aussi les adresses MAC.

   - la commande affiche alors les adresses IP et mac de toutes les
     machines présentes sur le réseau.

   - le Raspberry se reconnait par son nom de machine qui contient le
     terme ``raspberry`` ou par son adresse mac qui est reconnue du type
     ``Raspberry Pi Foundation`` ou ``Raspberry Pi (Trading) Ltd``

8. vous pouvez alors directement vous connecter. Tapez:

   .. code:: bash

      ssh username@adresse_ip 

   - username est le nom d’utilisateur défini lors de la configuration.
     adresse_ip est l’adresse IP du Raspberry Pi découverte précédemment
     ou ``nom_d_hôte.local``

9. Se loguer avec le mot de passe défini pendant la configuration

.. _`_installation_headless_de_ubuntu_64`:

Installation Headless de Ubuntu 64
----------------------------------

Pour ce type d’installation, pas besoin d’écran, de clavier et de
souris. Tout s’effectue à distance.

Dans la suite, je suppose que vous possédez un PC fonctionnant avec un
Linux (la procédure peut être adaptée pour une machine Windows en
utilisant la ligne de commande et putty)

1.  Avant d’enlever votre flash SD du lecteur, appliquez la procédure ci
    après:

    - Sur la flash, 2 partitions ont été créées. Montez la partition
      ``system-boot``

    - sur cette partition, éditez le fichier ``network-config`` avec un
      éditeur de texte (Nano ou vi sous linux ou Notepad sous windows).

    - Cette étape est inutile si vous avez déjà configuré le wifi dans
      l’onglet ``Customisation`` de l’Imager.

    - Mettez y le texte suivant:

      ::

         version: 2
         ethernets:
           eth0:
             dhcp4: true
             optional: true
         wifis:
           wlan0:
             dhcp4: true
             optional: true
             access-points:
               YOURSSID: 
                 password: "YOURPASSWORD" 

      - remplacez ``YOURSSID`` par le nom SSID de votre wifi local

      - remplacez ``YOURPASSWORD`` par le mot de passe de votre wifi
        local

    - sauvez le fichier

    - démontez la partition

    - au boot sur la carte SD, le fichier sera recopié dans votre
      configuration et le réseau wifi sera ainsi accessible

2.  Enlevez la carte SD de votre lecteur et insérez la dans votre
    Raspberry Pi.

3.  Démarrez votre Raspberry.

4.  Attendez environ 2 minutes le temps que le premier boot se termine.
    Pendant toute la procédure de boot, la petite led d’accès disque
    doit clignoter.

5.  Vous devez maintenant découvrir l’adresse IP de votre Raspberry,
    pour cela tapez la commande suivante sur votre PC:

    .. code:: bash

       arp -na | grep -Pi "(b8:27:eb)|(dc:a6:32)|(e4:5f:01)|(d8:3a:dd)|(2c:cf:67)|(28:cd:c1)"

6.  Ensuite testez l’adresse ip trouvée

    .. code:: bash

       ping 192.168.0.100 

    - mettez ici l’adresse IP qui a été découverte.

7.  Si le Raspberry a démarré correctement, cette commande doit montrer
    l’adresse IP du Raspberry et une réponse correcte au ping

    ::

       PING 192.168.0.100 (192.168.0.100) 56(84) bytes of data.
       64 bytes from 192.168.0.100: icmp_seq=1 ttl=64 time=1.49 ms

8.  Si vous n’obtenez aucun résultat essayez la commande ``nmap`` sur le
    subnet de votre réseau local

    - On obtient l’adresse locale du subnet en tapant:

      .. code:: bash

         hostname -I

    - l’adresse IP de votre PC est affichée comme premier mot. Par
      exemple :\`192.168.3.10\`

    - le subnet se déduit de cette adresse en gardant les 3 premiers
      nombres (cas général de la plupart des utilisateurs).

    - Tapez:

      .. code:: bash

         sudo nmap -sn 192.168.3.0/24

    - la commande affiche alors les adresses IP et mac de toutes les
      machines présentes sur le réseau.

    - le Raspberry se reconnait par son nom de machine qui contient le
      terme ``ubuntu`` ou par son adresse mac qui est reconnue du type
      ``Raspberry Pi Foundation`` ou ``Raspberry Pi (Trading) Ltd``

9.  vous pouvez alors directement vous connecter. Tapez:

    .. code:: bash

       ssh ubuntu@adresse_ip 

    - adresse_ip est l’adresse IP du Raspberry Pi découverte
      précédemment. Si vous avez défini un utilisateur dans l’Imager,
      utilisez-le à la place de ``ubuntu``.

10. Se loguer avec le mot de passe ``ubuntu`` (ou celui défini dans
    l’Imager)

11. Un nouveau mot de passe vous sera demandé puis vous serez
    déconnecté.

12. Reconnectez vous.

13. Installez la langue française. Tapez :

    .. code:: bash

       sudo apt install language-pack-fr manpages-fr

14. Installez la locale qui vous plait. Tapez :

    .. code:: bash

       sudo dpkg-reconfigure locales

15. Choisissez votre langue locale. Par exemple: ``fr_FR.UTF-8``

16. Installez la timezone qui vous plait. Tapez :

    .. code:: bash

       sudo dpkg-reconfigure tzdata

17. Choisissez votre Timezone. Par exemple: ``Europe/Paris``

.. _`_configuration_basique`:

Configuration basique
=====================

.. _`_mettre_léditeur_de_votre_choix`:

Mettre l’éditeur de votre choix
-------------------------------

En fonction de vos préférences en termes d’éditeur, choisissez celui qui
vous convient pour les outils utilisant un éditeur de façon automatique
tels que ``crontab``.

Pour les débutants, il est conseillé d’utiliser ``nano``; les
utilisateurs avancés peuvent utiliser ``vim``. Dans la suite de cette
documentation, les fichiers sont édités avec ``vi``: remplacez ``vi``
par ``nano`` si vous préférez cet éditeur.

`Loguez vous comme root sur le serveur <#root_login>`__.

Si vous voulez installer ``vim``, tapez:

.. code:: bash

   apt install vim

Pour sélectionner votre éditeur par défaut, tapez:

.. code:: bash

   update-alternatives --config editor

Choisissez le chiffre correspondant à ``nano`` ou ``vim.basic`` et
validez.

.. _`_installation_dun_repository_pour_etc`:

Installation d’un repository pour ``/etc``
------------------------------------------

Si vous souhaitez gérer en gestion de configuration le contenu de votre
répertoire ``/etc``, installez ``etckeeper``.

Cette installation est optionnelle. Elle permet de garder dans un
repository GIT toutes les modifications qui sont effectuées dans
``/etc`` soit par vous soit au moment de l’installation de paquets.

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Tapez :

    .. code:: bash

       apt update
       apt install etckeeper

3.  Vous pouvez créer un repository privé dans le cloud pour stocker
    votre configuration de serveur (autre serveur privé de confiance ou
    repository privé ``Gitlab`` ou ``Github``). Ce repository doit
    impérativement être privé: ``/etc`` contient des informations
    sensibles.

4.  Ajoutez ce repository distant. Pour ``Gitlab`` et ``Github``, une
    fois le repository créé, demandez l’affichage de la commande git
    pour une communication en ssh. Tapez ensuite sur votre serveur :

    .. code:: bash

       cd /etc
       git remote add origin git@github.com:username/etc_keeper.git 

    - Remplacez l’URL par celle qui correspond au chemin de votre
      repository

5.  Modifiez le fichier de configuration de ``etckeeper``. Tapez:

    .. code:: bash

       vi /etc/etckeeper/etckeeper.conf

6.  Recherchez la ligne contenant ``PUSH_REMOTE`` et ajoutez-y tous les
    repositories distants sur lesquels vous souhaitez pousser les
    modifications. Pour notre configuration, mettez:

    .. code:: bash

       PUSH_REMOTE="origin"

7.  Pour éviter des demandes de mot de passe de la part de ``github`` ou
    ``gitlab``, il est nécessaire de déclarer une clé publique sur leur
    site. Créez une clé sur votre serveur pour l’utilisateur root:

    a. Créez un répertoire ``/root/.ssh`` s’il n’existe pas. Tapez :

       .. code:: bash

          cd /root
          mkdir -p .ssh
          chmod 700 .ssh

    b. Allez dans le répertoire. Tapez :

       .. code:: bash

          cd /root/.ssh

    c. Générez vos clés. Tapez :

       .. code:: bash

          ssh-keygen -t ed25519

    d. Un ensemble de questions apparaît. Si un texte vous explique que
       le fichier existe déjà, arrêtez la procédure. Cela signifie que
       vous avez déjà créé une clé et que vous risquez de perdre la
       connexion à d’autres serveurs si vous en générez une nouvelle.
       Sinon, appuyez sur Entrée à chaque fois pour accepter les valeurs
       par défaut.

    e. Allez sur ``gitlab`` ou ``github`` dans la rubrique "Settings" et
       le menu "SSH keys" ("SSH and GPG keys" sur Github). Ajoutez la
       clé que vous aurez affichée avec la commande suivante:

       .. code:: bash

          cat /root/.ssh/id_ed25519.pub

8.  Effectuez un premier push. Tapez:

    .. code:: bash

       cd /etc
       git push -u origin master 

    - La branche créée par ``etckeeper`` s’appelle ``master`` sauf si
      vous avez configuré ``init.defaultBranch`` dans git. Vérifiez son
      nom avec ``git branch``.

9.  Lors de la première connexion, acceptez l’empreinte du serveur
    ``github.com`` ou ``gitlab.com`` en tapant ``yes``. Aucun mot de
    passe ne doit vous être demandé. Si ce n’est pas le cas, revérifiez
    les étapes précédentes.

10. Lancez ``etckeeper``. Tapez:

    .. code:: bash

       etckeeper commit

11. Saisissez un commentaire. Les modifications de ``/etc`` sont
    commitées puis poussées sur le repository.

12. C’est fait !

.. _`_mise_à_jour_des_sources_de_paquets_debian_ou_ubuntu`:

Mise à jour des sources de paquets Debian ou Ubuntu
---------------------------------------------------

Raspberry Pi OS (basé sur Debian 13 « trixie ») et Ubuntu décrivent
désormais leurs sources APT au format deb822 dans des fichiers
``*.sources`` du répertoire ``/etc/apt/sources.list.d/``. L’ancien
fichier ``/etc/apt/sources.list`` est encore accepté mais ``apt``
affiche un avertissement.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Listez les fichiers de sources existants. Tapez:

   .. code:: bash

      ls /etc/apt/sources.list /etc/apt/sources.list.d/

3. Si le fichier ``/etc/apt/sources.list`` existe et contient des lignes
   commençant par ``deb`` (ou si des fichiers ``*.list`` sont présents
   dans ``/etc/apt/sources.list.d/``), convertissez-les au nouveau
   format. Tapez:

   .. code:: bash

      apt modernize-sources

   Répondez ``Y`` à la question posée. Les anciens fichiers sont
   renommés avec le suffixe ``.bak``.

4. Selon la distribution installée suivez la procédure ci-après ou celle
   suivante.

5. Modifiez la liste standard de paquets Debian (Raspberry Pi OS)

   a. Éditez le fichier ``/etc/apt/sources.list.d/debian.sources``.
      Tapez:

      .. code:: bash

         vi /etc/apt/sources.list.d/debian.sources

      Ne modifiez pas le fichier des dépôts Raspberry Pi
      (``raspi.sources``), qui pointe vers ``archive.raspberrypi.com``.

   b. Sur toutes les lignes ``Components:``, vérifiez la présence de
      ``contrib``, ``non-free`` et ``non-free-firmware`` après ``main``
      et ajoutez-les si nécessaire.

   c. Ajoutez la suite ``trixie-backports`` sur la ligne ``Suites:`` du
      dépôt ``deb.debian.org``.

   d. Le fichier doit ressembler à ceci (gardez la ligne ``Signed-By``
      présente dans votre fichier si elle est différente):

      .. code:: ini

         Types: deb
         URIs: http://deb.debian.org/debian
         Suites: trixie trixie-updates trixie-backports
         Components: main contrib non-free non-free-firmware
         Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

         Types: deb
         URIs: http://security.debian.org/debian-security
         Suites: trixie-security
         Components: main contrib non-free non-free-firmware
         Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

6. Modifiez la liste standard de paquets Ubuntu

   a. Éditez le fichier ``/etc/apt/sources.list.d/ubuntu.sources``.
      Tapez:

      .. code:: bash

         vi /etc/apt/sources.list.d/ubuntu.sources

   b. Vérifiez que les lignes ``Components:`` contiennent
      ``main restricted universe multiverse`` et qu’aucune entrée n’est
      désactivée par ``Enabled: no``.

7. Effectuez une mise à niveau du système

   a. Mettez à jour la liste des paquets. Tapez:

      .. code:: bash

         apt update

      Aucune erreur ni avertissement ne doit s’afficher.

   b. Installez les nouveautés. Tapez:

      .. code:: bash

         apt full-upgrade

8. Effectuez du ménage. Tapez:

   .. code:: bash

      apt autoremove

.. _`_installation_des_paquets_de_base`:

Installation des paquets de base
--------------------------------

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install curl wget ntpsec-ntpdate apt-listchanges apt-file apt-rdepends man-db

   .. note::

      Le paquet ``apt-transport-https`` n’est plus nécessaire: le
      support HTTPS est intégré à ``apt``. Le paquet ``ntpdate`` est
      remplacé dans Debian 13 par ``ntpsec-ntpdate``, qui fournit la
      commande ``ntpdate``.

.. _`_installer_loutil_debfoster`:

Installer l’outil Debfoster
---------------------------

L’outil ``debfoster`` permet de ne conserver que les paquets essentiels.

Cette installation est optionnelle.

Il maintient un fichier ``keepers`` présent dans ``/var/lib/debfoster``.

En répondant aux questions de conservation de paquets, ``debfoster``
maintient la liste des paquets uniques nécessaires au système. Tous les
autres paquets seront supprimés.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Ajoutez le paquet ``debfoster``. Tapez :

   .. code:: bash

      apt install debfoster

3. Lancez ``debfoster``. Tapez :

   .. code:: bash

      debfoster

4. Répondez aux questions pour chaque paquet: ``y`` pour le conserver,
   ``n`` pour le supprimer (ainsi que les dépendances devenues
   inutiles). En cas de doute, répondez ``y``.

5. Acceptez la liste des modifications proposées à la fin. Les paquets
   superflus seront supprimés.

Ci-dessous une petite liste de paquets à conserver sur une installation
basique de Raspberry Pi OS 64 bits (trixie):

+-------------------+-----------------------+-------------------+----------------------+
| 7zip              | apt-file              | apt-listchanges   | apt-rdepends         |
+-------------------+-----------------------+-------------------+----------------------+
| avahi-daemon      | build-essential       | cifs-utils        | console-setup        |
+-------------------+-----------------------+-------------------+----------------------+
| debconf-utils     | debfoster             | dselect           | ethtool              |
+-------------------+-----------------------+-------------------+----------------------+
| fake-hwclock      | fbset                 | firmware-atheros  | firmware-brcm80211   |
+-------------------+-----------------------+-------------------+----------------------+
| firmware-libertas | firmware-misc-nonfree | firmware-realtek  | gdb                  |
+-------------------+-----------------------+-------------------+----------------------+
| htop              | libpam-chksshpwd      | locales           | man-db               |
+-------------------+-----------------------+-------------------+----------------------+
| mkvtoolnix        | ncdu                  | nfs-common        | ntpsec-ntpdate       |
+-------------------+-----------------------+-------------------+----------------------+
| pi-bluetooth      | pkg-config            | python-is-python3 | raspberrypi-net-mods |
+-------------------+-----------------------+-------------------+----------------------+
| raspinfo          | rpi-swap              | rpi-update        | rsync                |
+-------------------+-----------------------+-------------------+----------------------+
| ssh               | ssh-import-id         | strace            | sudo                 |
+-------------------+-----------------------+-------------------+----------------------+
| udisks2           | usb-modeswitch        | userconf-pi       | v4l-utils            |
+-------------------+-----------------------+-------------------+----------------------+
| wireless-tools    | wpasupplicant         | zip               |                      |
+-------------------+-----------------------+-------------------+----------------------+

La même liste pour un Ubuntu pour Raspberry Pi:

+-----------------+-----------------+------------------+-----------------------+
| apt-file        | apt-listchanges | apt-rdepends     | cloud-init            |
+-----------------+-----------------+------------------+-----------------------+
| debfoster       | etckeeper       | language-pack-fr | linux-firmware-raspi2 |
+-----------------+-----------------+------------------+-----------------------+
| linux-raspi     | manpages-fr     | ntpsec-ntpdate   | openssh-server        |
+-----------------+-----------------+------------------+-----------------------+
| u-boot-rpi      | ubuntu-server   | ubuntu-standard  | wpasupplicant         |
+-----------------+-----------------+------------------+-----------------------+

.. _`_création_dun_fichier_keeper_dans_etc`:

Création d’un fichier keeper dans /etc
--------------------------------------

Après l’installation de ``debfoster`` et de ``etckeeper``, vous pourriez
être intéressé par la construction automatique d’un fichier
``/etc/keepers`` qui contient la liste des paquets permettant de
réinstaller le système. Ce fichier est régénéré à chaque commit de
``etckeeper``:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /etc/etckeeper/pre-commit.d/35debfoster

3. Saisissez dans le fichier:

   .. code:: bash

      #!/bin/sh
      set -e

      # Make sure sort always sorts in same order.
      LANG=C
      export LANG

      shellquote() {
              # Single quotes text, escaping existing single quotes.
              sed -e "s/'/'\"'\"'/g" -e "s/^/'/" -e "s/$/'/"
      }


      if [ "$VCS" = git ] || [ "$VCS" = hg ] || [ "$VCS" = bzr ] || [ "$VCS" = darcs ]; then
              # Make sure the file is not readable by others, since it can leak
              # information about contents of non-readable directories in /etc.
              debfoster -q -k /etc/keepers
              chmod 600 /etc/keepers
              sed -i "1i\\# debfoster file" /etc/keepers
              sed -i "1i\\# Generated by etckeeper.  Do not edit."  /etc/keepers

              # stage the file as part of the current commit
              if [ "$VCS" = git ]; then
                      # this will do nothing if the keepers file is unchanged.
                      git add keepers
              fi
              # hg, bzr and darcs add not done, they will automatically
              # include the file in the current commit
      fi

4. Sauvez et tapez:

   .. code:: bash

      chmod 755 /etc/etckeeper/pre-commit.d/35debfoster

5. Exécutez maintenant ``etckeeper``. Tapez:

   .. code:: bash

      etckeeper commit

6. Le fichier ``/etc/keepers`` est créé et sauvegardé automatiquement.
   Il vous servira de référence pour réinstaller les mêmes paquets sur
   une nouvelle machine.

.. _`_installation_des_mises_à_jour_automatiques`:

Installation des mises à jour automatiques
------------------------------------------

Si vous souhaitez installer automatiquement les paquets Debian de
correction de bugs de sécurité, cette installation est pour vous.

Cette installation est optionnelle.

.. warning::

   L’installation automatique de paquets peut conduire dans certains cas
   très rares à des dysfonctionnements du serveur. Il est important de
   regarder périodiquement les logs d’installation.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install unattended-upgrades

3. Activez les mises à jour automatiques. Tapez:

   .. code:: bash

      dpkg-reconfigure unattended-upgrades

   Répondez ``Oui`` à la question demandant si les mises à jour stables
   doivent être téléchargées et installées automatiquement.

4. Vous pouvez vérifier le bon fonctionnement en lançant manuellement
   une mise à jour en mode debug. Tapez:

   .. code:: bash

      unattended-upgrade -d

5. Les logs d’installation se trouvent dans le répertoire
   ``/var/log/unattended-upgrades/``.

.. _domain_config:

Vérification du nom de serveur
------------------------------

Cette partie consiste à vérifier que le serveur a un hostname
correctement configuré.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Vérifiez que le hostname est bien celui attendu (c’est à dire
   configuré par votre hébergeur). Tapez :

   .. code:: bash

      cat /etc/hostname

   Le nom du hostname (sans le domaine) doit s’afficher.

   a. Si ce n’est pas le cas, changez ce nom en éditant le fichier (ou
      avec la commande ``hostnamectl set-hostname <hostname>``). Tapez :

      .. code:: bash

         vi /etc/hostname

      Changez la valeur, sauvegardez et rebootez. Tapez :

      .. code:: bash

         reboot

   b. `Loguez vous comme root sur le serveur <#root_login>`__

3. Vérifiez le fichier ``hosts``. Tapez :

   .. code:: bash

      cat /etc/hosts

   Si le fichier contient plusieurs lignes avec la même adresse de
   loopback en ``127.x.y.z`` pour votre hostname, n’en gardez qu’une
   seule: celle avec le nom de domaine complet suivi du hostname. Par
   exemple:

   .. code:: ini

      127.0.0.1       localhost
      127.0.1.1       mail.example.com mail

   a. Si ce n’est pas le cas, changez les lignes en éditant le fichier.
      Tapez:

      .. code:: bash

         vi /etc/hosts

   b. Changez la ou les lignes, sauvegardez.

      .. note::

         Le FQDN (nom de machine avec le nom de domaine) doit être
         déclaré avant le hostname simple dans le fichier ``hosts``.
         Pour que la configuration de votre serveur de mail soit
         correcte, vous devez utiliser un FQDN correspondant au nom de
         votre serveur de mail comme ``mail.example.com``.

   c. Rebootez. Tapez :

      .. code:: bash

         reboot

   d. `Loguez vous comme root sur le serveur <#root_login>`__

4. Vérifiez que tout est correctement configuré.

   a. Tapez :

      .. code:: bash

         hostname

      La sortie doit afficher le nom de host.

   b. Tapez ensuite :

      .. code:: bash

         hostname -f

      La sortie doit afficher le nom de host avec le nom de domaine.

   c. Reconfigurez les clés du serveur SSH si vous avez changé le
      hostname. Tapez:

      .. code:: bash

         rm -v /etc/ssh/ssh_host_*
         dpkg-reconfigure openssh-server

   d. Les nouvelles clés vont être régénérées.

   e. Déconnectez vous de votre session SSH et reconnectez vous.

   f. Sur votre poste de travail, la clé d’authentification du serveur
      aura changé. Il vous faudra supprimer l’ancienne puis accepter la
      nouvelle à la prochaine connexion.

   g. Sur votre poste de travail, tapez :

      .. code:: bash

         ssh-keygen -f "$HOME/.ssh/known_hosts" -R <hostname> 

      - Remplacez <hostname> par l’adresse IP ou le nom de machine
        utilisé pour vous connecter en SSH. Si vous utilisez les deux,
        lancez la commande pour chacun.

   h. `Reloguez vous comme root sur le serveur <#root_login>`__

.. _ban_root_ssh:

Interdire le login direct en root
---------------------------------

Il est toujours vivement déconseillé d’autoriser la possibilité de se
connecter directement en SSH en tant que root.

Avec les versions récentes de Raspberry Pi OS, il n’est plus nécessaire
de créer le compte sudo: il est créé lors de la procédure d’installation
standard (par Raspberry Pi Imager). Cette procédure est cependant
indispensable pour l’installation d’une distribution Debian standard.

Une remarque tout de même pour le Raspberry Pi: le compte sudo permet de
se loguer root sans aucun mot de passe. C’est considéré comme une faille
de sécurité. Pour corriger cela (si le fichier existe), `loguez vous
comme root sur le serveur <#root_login>`__ et tapez:

.. code:: bash

   rm -f /etc/sudoers.d/010_pi-nopasswd

La procédure suivante s’applique pour la création du compte sudo sur une
Debian standard.

Notre première action sera de désactiver le login direct en root et
d’autoriser le sudo.

Respectez bien les étapes de cette procédure:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez l’outil ``sudo`` s’il n’est pas déjà présent. Tapez:

   .. code:: bash

      apt install sudo

3. Ajoutez un utilisateur standard qui sera nommé par la suite en tant
   que <sudo_username>

   a. Tapez :

      .. code:: bash

         adduser <sudo_username> 

      - remplacer ici <sudo_username> par votre login

   b. Répondez aux questions qui vous sont posées: habituellement le nom
      complet d’utilisateur et le mot de passe.

   c. Donner les attributs sudo à l’utilisateur ``<sudo_username>``.
      Tapez :

      .. code:: bash

         usermod -a -G sudo <sudo_username> 

      - remplacer ici <sudo_username> par votre login

   d. Dans une autre fenêtre (sans fermer la session root en cours),
      connectez-vous sur le serveur avec votre nouveau compte
      ``<sudo_username>``:

      .. code:: bash

         ssh <sudo_username>@<example.com> 

      - remplacer ici <sudo_username> par votre login et <example.com>
        par votre nom de domaine

   e. Une fois logué, tapez:

      .. code:: bash

         sudo bash

      Tapez le mot de passe de votre utilisateur. Vous devez avoir accès
      au compte root. Si ce n’est pas le cas, revérifiez la procédure et
      repassez toutes les étapes.

      .. important::

         Tant que ces premières étapes ne donnent pas satisfaction, ne
         passez pas à la suite sous peine de perdre la possibilité
         d’accéder à votre serveur.

4. Il faut maintenant modifier la configuration de sshd.

   a. Éditez le fichier ``/etc/ssh/sshd_config``. Tapez:

      .. code:: bash

         vi /etc/ssh/sshd_config

      Recherchez la ligne ``PermitRootLogin`` (par exemple
      ``PermitRootLogin yes`` ou ``#PermitRootLogin prohibit-password``)
      et remplacez-la par:

      .. code:: ini

         PermitRootLogin no

   b. Les fichiers du répertoire ``/etc/ssh/sshd_config.d/`` sont lus
      avant ``sshd_config`` et sont prioritaires (c’est la première
      valeur lue qui s’applique). Vérifiez qu’aucun d’eux ne réautorise
      root. Tapez:

      .. code:: bash

         grep -ri permitrootlogin /etc/ssh/sshd_config.d/

      Si une ligne ``PermitRootLogin yes`` apparaît (souvent ajoutée par
      l’hébergeur ou par cloud-init), remplacez-la aussi par
      ``PermitRootLogin no``.

   c. Vérifiez la configuration effective. Tapez:

      .. code:: bash

         sshd -T | grep -i permitrootlogin

      La commande doit afficher ``permitrootlogin no``.

   d. Redémarrez le serveur ssh. Tapez :

      .. code:: bash

         systemctl restart ssh

5. Faites maintenant l’essai de vous reloguer avec le compte root,
   depuis votre machine locale. Tapez :

   .. code:: bash

      ssh root@<example.com> 

   - Remplacez ici <example.com> par votre nom de domaine

6. Ce ne devrait plus être possible: le serveur vous l’indique par un
   message ``Permission denied, please try again.``

.. _ssh_remotekey:

Création d’une clé de connexion ssh locale
------------------------------------------

Pour créer une clé et la déployer:

1. Créez une clé sur votre machine locale (et pas sur le serveur
   distant!):

   a. Ouvrez un terminal

   b. Créez un répertoire ``~/.ssh`` s’il n’existe pas. Tapez :

      .. code:: bash

         mkdir -p $HOME/.ssh
         chmod 700 ~/.ssh

   c. Allez dans le répertoire. Tapez :

      .. code:: bash

         cd ~/.ssh

   d. Générez vos clés. Tapez :

      .. code:: bash

         ssh-keygen -t ed25519

   e. Un ensemble de questions apparaît. Si un texte vous explique que
      le fichier existe déjà, arrêtez la procédure. Cela signifie que
      vous avez déjà créé une clé et que vous risquez de perdre la
      connexion à d’autres serveurs si vous en générez une nouvelle:
      utilisez simplement la clé existante dans la suite. Sinon, appuyez
      sur Entrée à chaque fois pour accepter les valeurs par défaut
      (vous pouvez aussi saisir une phrase de passe pour protéger la
      clé).

      .. note::

         Si vous possédez déjà une ancienne clé RSA
         (``~/.ssh/id_rsa.pub``), elle reste utilisable: remplacez
         ``id_ed25519.pub`` par ``id_rsa.pub`` dans la suite. Les clés
         DSA ne sont plus acceptées par OpenSSH depuis Debian 13.

2. Sur votre PC local, affichez la clé à l’écran. Elle sera
   copiée-collée par la suite:

   .. code:: bash

      cat ~/.ssh/id_ed25519.pub

3. Déployez votre clé. Le plus simple est d’utiliser la commande
   ``ssh-copy-id <sudo_username>@<example.com>`` depuis votre machine
   locale: elle effectue toutes les étapes ci-dessous. Sinon, faites-le
   manuellement:

   a. Loguez vous sur votre serveur distant. Tapez :

      .. code:: bash

         ssh <sudo_username>@<example.com> 

      - Remplacez ici <sudo_username> par votre login et <example.com>
        par votre nom de domaine

        Entrez votre mot de passe

   b. Créez un répertoire ``~/.ssh`` s’il n’existe pas. Tapez :

      .. code:: bash

         mkdir -p $HOME/.ssh

   c. Éditez le fichier ``~/.ssh/authorized_keys``. Tapez:

      .. code:: bash

         vi ~/.ssh/authorized_keys

      Collez dans ce fichier, sur une seule ligne, le texte contenu dans
      votre fichier local ``~/.ssh/id_ed25519.pub``. Remarque: il peut y
      avoir déjà des clés dans le fichier ``authorized_keys``; ajoutez
      la vôtre sur une nouvelle ligne.

   d. Sécurisez votre fichier de clés. Tapez :

      .. code:: bash

         chmod 600 ~/.ssh/authorized_keys

   e. Sécurisez le répertoire SSH. Tapez :

      .. code:: bash

         chmod 700 ~/.ssh

   f. Déconnectez vous de votre session

4. Vérifiez que tout fonctionne en vous connectant depuis votre machine
   locale. Tapez :

   .. code:: bash

      ssh <sudo_username>@<example.com> 

   - Remplacez ici <sudo_username> par votre login et <example.com> par
     votre nom de domaine

     La session doit s’ouvrir sans demander de mot de passe (seule la
     phrase de passe de la clé est demandée si vous en avez saisi une).

.. _`_sudo_sans_mot_de_passe`:

Sudo sans mot de passe
----------------------

Avant tout, il faut bien se rendre compte que cela constitue
potentiellement une faille de sécurité et qu’en conséquence, le compte
possédant cette propriété devra être autant sécurisé qu’un compte root.
L’intérêt étant d’interdire le compte root en connexion ssh tout en
gardant la facilité de se loguer root sur le système au travers d’un
super-compte.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Ajoutez un groupe ``sudonp`` et affectez-y un utilisateur. Tapez :

   .. code:: bash

      addgroup --system sudonp

   a. Ajoutez l’utilisateur. Tapez :

      .. code:: bash

         usermod -a -G sudonp <sudo_username> 

      - Remplacez ici <sudo_username> par votre login

   b. Éventuellement retirez l’utilisateur du groupe ``sudo`` s’il a été
      ajouté auparavant. Tapez :

      .. code:: bash

         gpasswd -d <sudo_username> sudo

   c. Éditez le fichier sudoers avec ``visudo``, qui vérifie la syntaxe
      avant d’enregistrer (une erreur dans ce fichier peut bloquer
      ``sudo``). Tapez :

      .. code:: bash

         visudo -f /etc/sudoers.d/010_sudonp

   d. Ajoutez dans le fichier la ligne suivante:

      .. code:: ini

         %sudonp ALL=(ALL:ALL) NOPASSWD: ALL

      Après s’être déconnecté puis reconnecté (pour que le nouveau
      groupe soit pris en compte), l’utilisateur ``<sudo_username>``
      pourra se loguer root sans mot de passe au travers de la commande
      ``sudo bash``.

.. _`_configuration_du_motd`:

Configuration du Motd
---------------------

Le motd est affiché au moment où l’utilisateur se logue en ssh. Nous
allons configurer l’affichage de plusieurs informations importantes.

.. _`_installation_de_fastfetch`:

Installation de Fastfetch
~~~~~~~~~~~~~~~~~~~~~~~~~

Fastfetch affiche au démarrage de votre système des informations sur le
fonctionnement de celui-ci.

Nous allons créer une configuration système:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le package fastfetch. Tapez :

   .. code:: bash

      apt install fastfetch

3. Éditez ensuite le fichier ``/etc/fastfetch.jsonc``. Tapez:

   .. code:: bash

      vi /etc/fastfetch.jsonc

   .. note::

      Fastfetch utilise un fichier de configuration au format JSONC
      (JSON avec commentaires). Le nom du fichier doit se terminer par
      ``.jsonc``, sinon Fastfetch ajoute lui-même cette extension et ne
      trouve pas le fichier.

4. Mettez ensuite dans le fichier la configuration suivante:

   .. code:: json

      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "logo": {
          "type": "builtin"
        },
        "modules": [
          "title",
          "separator",
          { "type": "os", "key": "OS" },
          { "type": "host", "key": "Host" },
          { "type": "kernel", "key": "Kernel" },
          { "type": "uptime", "key": "Uptime" },
          { "type": "packages", "key": "Packages" },
          { "type": "shell", "key": "Shell" },
          { "type": "cpu", "key": "CPU", "temp": true },
          { "type": "cpuusage", "key": "CPU Usage" },
          {
            "type": "command",
            "key": "CPU Temp",
            "text": "vcgencmd measure_temp | awk -F '=' '{print $2}'"
          }, 
          { "type": "loadavg", "key": "Load" },
          { "type": "memory", "key": "Memory" },
          { "type": "swap", "key": "Swap" },
          { "type": "disk", "key": "Disk" },
          { "type": "localip", "key": "Local IP" },
          { "type": "publicip", "key": "Public IP" }, 
          { "type": "users", "key": "Users" },
          { "type": "locale", "key": "Locale" },
          "break",
          "colors"
        ]
      }

   - Ce bloc est à retirer si vous n’utilisez pas de Raspberry Pi (la
     commande ``vcgencmd`` n’existe que sur Raspberry Pi OS)

   - Ce module interroge un service externe à chaque connexion et peut
     ralentir l’affichage: retirez-le si vous n’en avez pas besoin

5. Testez la configuration. Tapez:

   .. code:: bash

      fastfetch --config /etc/fastfetch.jsonc

   Les informations du système doivent s’afficher sans message d’erreur.

.. _`_configuration_du_motd_avec_fastfetch`:

Configuration du MOTD avec Fastfetch
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Pour afficher les informations au moment du login ssh, vous devez
modifier le fichier Motd:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Éditez le fichier Fastfetch du MOTD. Tapez:

   .. code:: bash

      vi /etc/update-motd.d/20-fastfetch

3. Mettez ensuite dans le fichier la configuration suivante:

   .. code:: bash

      #!/bin/sh
      fastfetch --config /etc/fastfetch.jsonc

4. Changez les permissions du fichier ``20-fastfetch``. Tapez:

   .. code:: bash

      chmod 755 /etc/update-motd.d/20-fastfetch

5. À noter que vous pouvez aussi appeler Fastfetch dans votre fichier
   ``.bash_profile``.

.. _`_mise_à_jour_de_packages`:

Mise à jour de packages
~~~~~~~~~~~~~~~~~~~~~~~

Vous pouvez ajouter le nombre de mises à jour disponibles dans le MOTD:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le package python de gestion APT. Tapez :

   .. code:: bash

      apt install python3-apt

3. Éditez le fichier MOTD. Tapez:

   .. code:: bash

      vi /etc/update-motd.d/30-updates

4. Dans le fichier mettez le contenu suivant:

   .. code:: python

      #!/usr/bin/python3
      import sys
      import platform
      import apt_pkg

      # codename of the distribution (ex: trixie) read from /etc/os-release
      DISTRO = platform.freedesktop_os_release().get("VERSION_CODENAME", "")

      class OpNullProgress(object):
          '''apt progress handler which suppresses any output.'''
          def update(self):
              pass
          def done(self):
              pass

      def is_security_upgrade(pkg):
          '''
          Checks to see if a package comes from a DISTRO-security source.
          '''
          security_package_sources = [("Ubuntu", "%s-security" % DISTRO),
                                     ("Debian", "%s-security" % DISTRO)]

          for (file, index) in pkg.file_list:
              for origin, archive in security_package_sources:
                  # Debian uses Suite "stable-security" and Codename "<DISTRO>-security"
                  if file.origin == origin and archive in (file.archive, file.codename):
                      return True
          return False

      # init apt and config
      apt_pkg.init()

      # open the apt cache
      try:
          cache = apt_pkg.Cache(OpNullProgress())
      except SystemError as e:
          sys.stderr.write("Error: Opening the cache (%s)" % e)
          sys.exit(-1)

      # setup a DepCache instance to interact with the repo
      depcache = apt_pkg.DepCache(cache)

      # take into account apt policies
      depcache.read_pinfile()

      # initialise it
      depcache.init()

      # give up if packages are broken
      if depcache.broken_count > 0:
          sys.stderr.write("Error: Broken packages exist.")
          sys.exit(-1)

      # mark possible packages
      try:
          # run distro-upgrade
          depcache.upgrade(True)
          # reset if packages get marked as deleted -> we don't want to break anything
          if depcache.del_count > 0:
              depcache.init()

          # then a standard upgrade
          depcache.upgrade()
      except SystemError as e:
          sys.stderr.write("Error: Couldn't mark the upgrade (%s)" % e)
          sys.exit(-1)

      # run around the packages
      upgrades = 0
      security_upgrades = 0
      for pkg in cache.packages:
          candidate = depcache.get_candidate_ver(pkg)
          current = pkg.current_ver

          # skip packages not marked as upgraded/installed
          if not (depcache.marked_install(pkg) or depcache.marked_upgrade(pkg)):
              continue

          # increment the upgrade counter
          upgrades += 1

          # keep another count for security upgrades
          if is_security_upgrade(candidate):
              security_upgrades += 1

          # double check for security upgrades masked by another package
          for version in pkg.version_list:
              if (current and apt_pkg.version_compare(version.ver_str, current.ver_str) <= 0):
                  continue
              if is_security_upgrade(version):
                  security_upgrades += 1
                  break

      print("%d updates to install." % upgrades)
      print("%d are security updates." % security_upgrades)
      print("")  # leave a trailing blank line

5. Changez les permissions du fichier ``30-updates``. Tapez:

   .. code:: bash

      chmod 755 /etc/update-motd.d/30-updates

.. _`_installer_loutil_dselect`:

Installer l’outil dselect
-------------------------

L’outil ``dselect`` permet de choisir de façon interactive les paquets
que l’on souhaite installer.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Ajoutez le paquet ``dselect``. Tapez :

   .. code:: bash

      apt install dselect

.. _swap_create:

Ajouter un fichier de swap
--------------------------

Pour un serveur VPS ou Raspberry Pi de 2 Go de RAM, la taille du fichier
de swap sera de 2 Go. Si vous avez beaucoup d’outils et de serveurs à
installer il peut être nécessaire d’avoir 4 Go de RAM au total + 2 Go de
swap.

Enfin pour un Raspberry Pi 3 avec 1 Go de RAM, il faut ajouter 1 Go de
swap.

Vérifiez d’abord le swap déjà présent avec la commande ``swapon --show``
(aucune ligne affichée = pas de swap).

.. _`_cas_de_raspberry_pi_os_trixie`:

Cas de Raspberry Pi OS (trixie)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Depuis la version basée sur Debian 13 « trixie », Raspberry Pi OS gère
le swap avec le paquet ``rpi-swap`` (qui remplace ``dphys-swapfile``).
Par défaut, il crée au démarrage un swap compressé en RAM (zram) de la
taille de la RAM, limité à 2 Go, complété par un fichier ``/var/swap``.
Il n’est donc en général pas nécessaire de créer un fichier de swap à la
main. Pour augmenter la taille du swap:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Créez un fichier de configuration complémentaire. Tapez:

   .. code:: bash

      mkdir -p /etc/rpi/swap.conf.d
      vi /etc/rpi/swap.conf.d/80-swapsize.conf

3. Ajoutez les lignes:

   .. code:: ini

      [Zram]
      MaxSizeMiB=4096 

   - Taille maximale du swap en Mio. Les autres options (par exemple
     ``Mechanism=swapfile`` dans une section ``[Main]`` pour revenir à
     un fichier de swap classique) sont décrites dans ``man swap.conf``.

4. Rebootez: les modifications ne sont prises en compte qu’au démarrage.

.. _`_cas_dune_debian_standard_vps`:

Cas d’une Debian standard (VPS)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Si l’outil ``dphys-swapfile`` est installé et configuré sur la
   machine (anciennes versions de Raspberry Pi OS), commencez par
   désactiver le swap. Tapez:

   .. code:: bash

      dphys-swapfile uninstall

3. Pour installer un swap de 4 Go, tapez:

   .. code:: bash

      cd /
      fallocate -l 4G /swapfile 
      chmod 600 /swapfile
      mkswap /swapfile
      swapon /swapfile

   - Remplacez ``4G`` par la taille de swap souhaitée (par exemple
     ``2G``)

4. Enfin ajoutez une entrée dans le fichier fstab. Tapez :

   .. code:: bash

      vi /etc/fstab

5. Ajoutez la ligne:

   ::

      /swapfile swap swap defaults 0 0

6. Vérifiez que le swap est actif avec la commande ``swapon --show``.

.. _`_limiter_lusage_du_swap`:

Limiter l’usage du swap
~~~~~~~~~~~~~~~~~~~~~~~

Vous pouvez être tenté de limiter le swap (surtout utile sur les
systèmes avec peu de RAM et du SSD ou une carte SD). Depuis Debian 13,
le fichier ``/etc/sysctl.conf`` n’est plus lu: il faut utiliser un
fichier dans ``/etc/sysctl.d/``.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /etc/sysctl.d/99-swappiness.conf

3. Ajoutez la ligne:

   ::

      vm.swappiness = 5

4. Appliquez le paramètre immédiatement. Tapez:

   .. code:: bash

      sysctl --system

   .. note::

      Avec un swap zram (Raspberry Pi OS), une valeur faible de
      ``vm.swappiness`` n’est pas utile: le swap en RAM compressée est
      rapide et n’use pas la carte SD.

.. _`_installation_initiale_des_outils`:

Installation initiale des outils
================================

Les chapitres ci-après décrivent l’installation des outils de base.

.. _`_supprimer_le_sleep_mode`:

Supprimer le sleep mode
-----------------------

Pour éviter que le Raspberry Pi ne s’endorme en raison d’évènements
sleep lancés par des programmes tiers (souvent dus à la gestion
d’économie d’énergie de XFCE), il est nécessaire de désactiver toute
action de sleep.

Suivez la procédure ci-après:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez :

   .. code:: bash

      systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target

3. C’est fait !

.. _xfce:

Configuration de xfce et de l’environnement graphique
-----------------------------------------------------

Ubuntu est installé avec un environnement graphique par défaut qui peut
être considéré comme lourd pour un petit Raspberry Pi. Vous pouvez
installer à la place XFCE.

.. note::

   Sur Raspberry Pi OS, le bureau par défaut (Wayland/labwc) est déjà
   léger: XFCE est optionnel. Avec XFCE (session X11), le serveur VNC
   ``wayvnc`` décrit au chapitre `Configuration de VNC <#vnc>`__ ne
   fonctionne pas.

Il vous faut suivre la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez XFCE.

   a. Pour Ubuntu, tapez :

      .. code:: bash

         apt install xubuntu-desktop
         apt remove --purge ubuntu-desktop
         apt autoremove --purge

   b. Lorsque le système propose un système de login XWindows,
      choisissez Lightdm.

   c. Pour Debian, tapez:

      .. code:: bash

         apt install xfce4 lightdm atril

3. Pour avoir un autologin,

   a. tapez pour Ubuntu :

      .. code:: bash

         vi /etc/lightdm/lightdm.conf.d/99-autologin.conf

   b. tapez pour Debian :

      .. code:: bash

         vi /etc/lightdm/lightdm.conf

4. Dans le fichier ouvert, cherchez la section ``[Seat:*]`` et modifiez
   ou ajoutez:

   ::

      [Seat:*]
      autologin-user=[autologin account] 
      autologin-user-timeout=0
      user-session=xfce 
      autologin-session=xfce 

   - mettez ici votre nom de compte en autologin

   - ces deux lignes ne sont nécessaires que si une autre session est
     configurée par défaut (cas de Raspberry Pi OS)

5. Rebootez le système en n’oubliant pas de connecter un clavier et un
   écran.

6. Le bureau XFCE doit s’ouvrir avec l’utilisateur connecté
   automatiquement

.. _vnc:

Configuration de VNC
--------------------

VNC permet de prendre le contrôle à distance et en mode graphique du
Raspberry Pi.

Depuis Raspberry Pi OS « bookworm », le bureau fonctionne sous Wayland
(compositeur ``labwc``) et le serveur VNC fourni est ``wayvnc`` (et non
plus RealVNC ou x11vnc). Il démarre automatiquement avec la session
graphique de l’utilisateur.

L’installation est simple:

1.  Sur le bureau du Raspberry allez dans le menu
    →`Préférences`→`Control Centre\`

2.  Dans la fenêtre qui s’ouvre allez dans l’onglet ``Interfaces`` et
    activez ``VNC``.

3.  Cliquez sur ``OK``

4.  Sans écran, vous pouvez aussi activer VNC en ligne de commande avec
    ``sudo raspi-config`` → ``Interface Options`` → ``VNC`` → ``Yes``.

5.  Le Raspberry Pi a des problèmes de lenteurs lorsque vous ne branchez
    pas d’écran au moment du boot de votre Raspberry. C’est typiquement
    le cas pour les configurations Headless. Pour corriger cela il faut
    forcer une résolution avec une autodétection de l’écran. Il faut
    modifier la conf de boot.

6.  `Loguez vous comme root sur le serveur <#root_login>`__

7.  Tapez:

    .. code:: bash

       vi /boot/firmware/cmdline.txt

8.  Puis sur la ligne présentée à l’écran (le fichier ne doit contenir
    qu’une seule ligne), ajoutez au bout le texte suivant précédé d’un
    espace. Vous pouvez changer la résolution (1024x768) comme vous
    voulez :

    ::

       video=HDMI-A-1:1024x768@60D

9.  Le driver graphique défini par défaut n’est pas le bon pour un
    Raspberry Pi 4 ou 5. Tapez:

    .. code:: bash

       vi /boot/firmware/config.txt

10. Cherchez la ligne ``dtoverlay=vc4-kms-v3d`` et remplacez la avec :

    ::

       gpu_mem=128
       dtoverlay=vc4-kms-v3d-pi4 
       hdmi_force_hotplug=1

    - pour un Raspberry Pi 5 remplacez -pi4 par -pi5.

11. Si la ligne n’est pas trouvée c’est que la configuration est plus
    récente. Il faut alors rajouter ces lignes directement dans le
    fichier vers la fin.

12. Rebootez

Enfin sur votre machine Hôte:

1. Installez un client VNC. La documentation Raspberry Pi recommande
   `TigerVNC <https://tigervnc.org/>`__ (paquet ``tigervnc-viewer`` sous
   Debian/Ubuntu), compatible avec le chiffrement utilisé par wayvnc

2. Saisissez l’adresse IP (ou ``nom_d_hôte.local``) de votre Raspberry

3. Connectez vous, acceptez les certificats (un avertissement du type
   ``Hostname does not match the server certificate`` est normal)

4. Entrez le login et mot de passe de votre compte sudo du Raspberry.

5. C’est fait

La configuration de wayvnc se trouve dans le répertoire
``/etc/wayvnc/``. Si vous ne souhaitez pas que VNC démarre
automatiquement, désactivez-le de la même manière que vous l’avez activé
(``Control Centre`` ou ``raspi-config``).

.. _hairpinning:

Procédure spécifique pour les serveurs du réseau local
------------------------------------------------------

L’un des problèmes classiques des Routeurs internet est leur gestion du
port forwarding lorsque l’on est sur un réseau local.

En effet la plupart des routeurs ne supportent pas une fonctionnalité
appelée ``NAT loopback`` ou ``Hairpinning``.

Le schéma ci-dessous montre bien la problématique rencontrée sur un
réseau local lorsque l’on utilise l’adresse DNS:

.. figure:: essai.png
   :alt: essai

Si vous avez configuré votre box pour que la machine 192.168.12.10 (sur
votre réseau local) réponde aux requêtes venant d’internet au travers de
la box, vous avez soit fait du port forwarding soit défini cette machine
comme présente dans la DMZ du routeur Internet.

Si vous accédez à votre nom de domaine ``home.example.com`` à partir
d’internet, l’adresse IP qui sera fournie est la 20.10.3.5 dans
l’exemple ci-dessus. La configuration de votre routeur fera que les
paquets IP seront retransmis vers votre Serveur Web qui répondra
correctement aux requêtes.

Sur le réseau local, il en est autrement.

Lorsque depuis votre Home Server, vous demanderez la résolution de
l’adresse ``home.example.com``, c’est toujours l’adresse de 20.10.3.5
qui sera fournie (adresse IP fournie par le serveur DNS). La machine
Home Server (tout comme n’importe quel PC local) tentera de se connecter
au routeur internet qui ne fera pas suivre les paquets vers le Serveur
Web car la requête provient du réseau local interne et non pas
d’internet.

De ce fait, il est impossible de contacter les services de
``home.example.com`` à partir du réseau local.

.. note::

   Certaines boxes plus récentes (ou d’autres très anciennes) ne sont
   pas soumises à ce problème et routent correctement les paquets.
   Faites une recherche ``NAT loopback`` ou ``Hairpinning`` avec le nom
   de votre box sur un moteur de recherche pour voir si votre box n’est
   pas soumise à ce problème.

.. _`_contournement_par_le_fichier_hosts`:

Contournement par le fichier Hosts
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Un moyen de contourner cela est de définir dans le fichier
``/etc/hosts`` une entrée spécifique pour indiquer que
``home.example.com`` n’est pas 20.10.3.5 mais 192.168.12.10.

Appliquez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Editez le fichier hosts. Tapez :

   .. code:: bash

      vi /etc/hosts

3. Allez à la fin du fichier et ajoutez dans le fichier:

   ::

      [Adresse IP locale]     [home.example.com]  
      [adresse IP locale]     [mail.example.com]

   - remplacez [Adresse IP locale] par l’adresse IP du serveur qui
     répond au domaine [home.example.com] dans votre réseau local.
     L’adresse IP doit être une adresse privée du type 192.168.x.y.

   - remplacez [home.example.com] par votre nom de domaine

.. _`_contournement_par_la_mise_en_place_dun_dns_interne`:

Contournement par la mise en place d’un DNS interne
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Une autre manière de faire est de mettre en place un `DNS
interne <#pihole>`__. Il vous faudra au préalable l’installer (voir la
doc du lien ci-dessus).

Suivez la procédure suivante:

1. Loguez vous sur l’interface web de Pi-hole
   (``http://<adresseIP>/admin``).

2. Allez dans ``Settings`` → ``Local DNS Records`` (Pi-hole v6; en v5 le
   menu était ``Local DNS``\ →`DNS Records\`)

3. Dans le champ ``Domain`` ajoutez votre domaine à redéfinir
   [home.example.com]

4. Dans le champ ``IP Address`` mettez l’adresse IP du serveur qui
   répond au domaine dans votre réseau local.

5. Cliquez sur ``Add``

6. Recommencez pour chaque sous-domaine (``mail.example.com`` …​).

Le nom de domaine est maintenant correctement résolu sur le réseau local
pour toutes les machines qui utilisent Pi-hole comme serveur DNS (par
exemple celles qui récupèrent leurs paramètres avec le DHCP de Pi-hole).

.. _`_configuration_de_ssmtp`:

Configuration de ssmtp
----------------------

Les mails locaux de la machine, notamment les mails envoyés sur le
compte root doivent être relayés vers un serveur de messagerie. La
manière la plus simple lorsqu’un serveur n’a pas de nom de domaine
internet est de faire suivre ces comptes mails vers une adresse mail
externe.

.. _`_création_dun_mail_dédié`:

Création d’un mail dédié
~~~~~~~~~~~~~~~~~~~~~~~~

Dans la suite du texte, ``<serveurmail>`` est le nom de domaine géré par
le serveur de messagerie qui relaiera les mails (par exemple
``example.com``, le serveur SMTP étant alors ``mail.example.com``) et
``<mailname>`` le nom de la boîte dédiée (par exemple ``homeserver``).

Pour créer une boite de messagerie dédiée à votre serveur:

1. Connectez-vous sur l’interface ISPConfig de votre serveur de mail qui
   relaiera les mails de votre machine interne

2. Allez dans la rubrique ``Email``. Sélectionnez ensuite le menu
   ``Email Mailbox``

3. Cliquez sur ``Add new Mailbox``

4. Remplissez les champs suivants:

   a. ``Name:`` ← mettez un descriptif de votre serveur

   b. ``Email:`` ← saisir ``<mailname>@<serveurmail>``. Par exemple
      ``homeserver@example.com``

   c. ``Password:`` ← `Saisissez un mot de passe généré <#pass_gen>`__
      ou générez-en un en cliquant sur le bouton

   d. ``Repeat Password`` ← saisissez une deuxième fois votre mot de
      passe

   e. ``Quota (0 for unlimited):`` ← mettez éventuellement un quota ou
      laissez 0 pour illimité.

   f. ``Spamfilter:`` ← Sélectionnez ``Normal``

5. Dans l’onglet Backup:

   a. ``Backup interval:`` Sélectionnez ``Daily``

   b. ``Number of backup copies:`` Sélectionnez 1

6. Cliquez sur ``Save``

.. note::

   Notez que si vous créez une adresse mail nommée
   ``homeserver@example.com``, vous pouvez utiliser toutes les variantes
   (nommées tag) derrière le caractère "+". Ainsi
   ``homeserver+nospam@example.com`` sera bien redirigé vers votre boîte
   et l’extension ``+nospam`` vous permettra de trier automatiquement
   les mails selon leur catégorie.

.. note::

   Il est possible de changer ce caractère spécial en le modifiant dans
   le fichier ``/etc/postfix/main.cf`` sur la machine <serveurmail>.

.. _`_configuration_de_ssmtp_2`:

Configuration de ssmtp
~~~~~~~~~~~~~~~~~~~~~~

.. note::

   Le paquet ``ssmtp`` est toujours disponible dans Debian 13 (trixie)
   mais il n’a plus de mainteneur actif (il est maintenu par le groupe
   QA de Debian). L’alternative maintenue est ``msmtp-mta``, décrite
   `plus bas <#msmtp_conf>`__. N’installez que l’un des deux.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le package ssmtp. Tapez :

   .. code:: bash

      apt install ssmtp

3. Éditez ensuite le fichier ``/etc/ssmtp/ssmtp.conf``. Tapez:

   .. code:: bash

      vi /etc/ssmtp/ssmtp.conf

4. Mettez ensuite dans le fichier la configuration suivante:

   .. code:: ini

      # root is the person who gets all mail for userids < 1000
      root=<mailname>@<serveurmail>  

      # The place where the mail goes. The actual machine name is required no
      # MX records are consulted. Commonly mailhosts are named mail.domain.com
      mailhub=mail.<serveurmail>:465 
      UseTLS=YES
      UseSTARTTLS=No
      AuthUser=<mailname>@<serveurmail>  
      AuthPass=[mot_de_passe] 

      # Where will the mail seem to come from?
      rewriteDomain=<serveurmail> 

      # The full hostname
      hostname=<nom_machine>.local 

   - remplacer ``<mailname>`` par le nom de la boîte créée au chapitre
     précédent

   - remplacer ``<serveurmail>`` par le nom de domaine du relai de mail.

   - remplacez ``[mot_de_passe]`` par le mot de passe généré au chapitre
     précédent.

   - remplacez ``<nom_machine>`` par le nom de votre machine (commande
     ``hostname``).

5. Le fichier contenant un mot de passe, restreignez ses droits. Tapez:

   .. code:: bash

      chown root:mail /etc/ssmtp/ssmtp.conf
      chmod 640 /etc/ssmtp/ssmtp.conf

6. Enfin dernier fichier à éditer, le fichier ``revaliases``. Tapez:

   .. code:: bash

      vi /etc/ssmtp/revaliases

7. Mettez ensuite dans le fichier la configuration suivante:

   .. code:: ini

      root:<mailname>@<serveurmail>:mail.<serveurmail>:465  

   - remplacer ``<mailname>`` par le nom de la boîte créée au chapitre
     précédent

   - remplacer ``<serveurmail>`` par le nom de domaine du relai de mail.

8. Testez l’envoi. Tapez:

   .. code:: bash

      printf "Subject: Test ssmtp\n\nCeci est un test.\n" | sendmail root

9. Le mail doit arriver dans la boîte ``<mailname>@<serveurmail>``. En
   cas d’échec, consultez ``/var/log/mail.log`` ou relancez la commande
   ``sendmail`` avec l’option ``-v``.

.. _msmtp_conf:

Alternative : configuration de msmtp
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Si vous préférez ``msmtp`` (maintenu) à ``ssmtp``, suivez plutôt la
procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le package ``msmtp-mta`` (il fournit la commande
   ``sendmail`` et remplace ``ssmtp`` s’il est installé). Tapez :

   .. code:: bash

      apt install msmtp-mta

3. Éditez le fichier ``/etc/msmtprc``. Tapez:

   .. code:: bash

      vi /etc/msmtprc

4. Mettez dans le fichier la configuration suivante:

   .. code:: ini

      defaults
      auth on
      tls on
      tls_trust_file /etc/ssl/certs/ca-certificates.crt
      syslog LOG_MAIL
      aliases /etc/aliases

      account default
      host mail.<serveurmail> 
      port 465
      tls_starttls off
      from <mailname>@<serveurmail>  
      user <mailname>@<serveurmail>  
      password [mot_de_passe] 

   - remplacer ``<mailname>`` par le nom de la boîte créée au chapitre
     précédent

   - remplacer ``<serveurmail>`` par le nom de domaine du relai de mail.

   - remplacez ``[mot_de_passe]`` par le mot de passe généré au chapitre
     précédent.

5. Restreignez les droits du fichier. Tapez:

   .. code:: bash

      chown root:msmtp /etc/msmtprc
      chmod 640 /etc/msmtprc

6. Faites suivre les mails de ``root`` et des comptes système vers la
   boîte dédiée en ajoutant dans ``/etc/aliases``:

   .. code:: ini

      root: <mailname>@<serveurmail> 
      default: <mailname>@<serveurmail> 

   - remplacer ``<mailname>@<serveurmail>`` par l’adresse de la boîte
     créée au chapitre précédent

7. Testez l’envoi comme indiqué pour ssmtp avec la commande
   ``sendmail root``.

.. _firewall:

Déblocage de port de firewall
-----------------------------

Par défaut, une fois le firewall activé, TOUS les ports sont bloqués en
entrée de votre équipement. Cela veut dire qu’il ne sera pas possible de
connecter une machine externe sur votre équipement sans avoir effectué
une opération de déblocage du port du firewall.

Il existe deux manières de débloquer un port. Elles dépendent de ce que
vous avez installé : utilisez l’interface d’ISPConfig si ISPConfig est
installé, sinon utilisez directement UFW.

.. _`_déblocage_et_suppression_de_règles_de_firewall_avec_ispconfig`:

Déblocage et suppression de règles de Firewall avec ISPconfig
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Appliquez les opérations suivantes pour débloquer un port du firewall:

1. Allez sur le site ISPConfig https://example.com:8080/

2. Loguez-vous et cliquez sur la rubrique ``System`` et le menu
   ``Firewall``. Cliquez sur votre serveur.

3. Dans la rubrique ``Open TCP ports:``, ajoutez le numéro de port xxxx
   que vous souhaitez débloquer (les ports sont séparés par des virgules
   ; une plage s’écrit ``40110:40210``)

4. Cliquez sur ``save``

Appliquez les opérations suivantes pour bloquer à nouveau un port
(enlever une règle de déblocage) du firewall:

1. Allez sur le site ISPConfig https://example.com:8080/

2. Loguez-vous et cliquez sur la rubrique ``System`` et le menu
   ``Firewall``. Cliquez sur votre serveur.

3. Dans la rubrique ``Open TCP ports:``, supprimez le port xxxx

4. Cliquez sur ``save``

Remarque: si vous utilisez VNC, il faut débloquer le port dans le
firewall de ISPConfig. Appliquez la méthode de déblocage pour le port
5900.

Remarque: si vous avez besoin de débloquer un port UDP vous devez aller
dans la rubrique ``Open UDP ports:``.

.. _`_déblocage_de_firewall_ufw`:

Déblocage de Firewall UFW
~~~~~~~~~~~~~~~~~~~~~~~~~

.. important::

   Si vous avez installé ISPconfig vous ne devez pas utiliser cette
   méthode !

Tout d’abord, à la première utilisation, il vous faut appliquer la
procédure suivante:

1. Installez ``ufw``. Tapez:

   .. code:: bash

      apt install ufw

2. Autorisez SSH (sinon vous perdrez votre connexion SSH à l’activation
   du firewall) ainsi que HTTP et HTTPS. Tapez:

   .. code:: bash

      ufw allow 22/tcp
      ufw allow 80/tcp
      ufw allow 443/tcp
      ufw allow 5900/tcp 

   - Cette ligne autorise VNC et n’est utile que si vous utilisez ce
     protocole sur votre système. Il est fortement déconseillé
     d’autoriser ce protocole sur un serveur visible sur internet.

3. Activez le firewall. Tapez:

   .. code:: bash

      ufw enable

4. C’est prêt !

Appliquez les opérations suivantes pour débloquer un port du firewall:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      ufw allow xxxx/tcp 

   - remplacez xxxx par le numéro de port que vous souhaitez débloquer.
     Pour un port UDP, remplacez ``tcp`` par ``udp``.

Appliquez les opérations suivantes pour bloquer à nouveau un port
(enlever une règle de déblocage) du firewall:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      ufw delete allow xxxx/tcp 

   - remplacez xxxx par le numéro de port que vous souhaitez bloquer à
     nouveau. La commande ``ufw status numbered`` liste les règles en
     place.

.. _`_configuration_de_avahi`:

Configuration de Avahi
----------------------

Avahi est une mise en œuvre des protocoles Zeroconf (connexion au réseau
avec zéro configuration) permettant ainsi à des logiciels de publier et
de découvrir des services et des hôtes en cours d’exécution sur un
réseau local TCP/IP sans configuration particulière. Par exemple, un
utilisateur peut brancher son ordinateur sur un réseau et trouver
instantanément des imprimantes pour imprimer, des fichiers à lire et des
personnes à qui parler.

.. important::

   Avahi n’est à utiliser que sur un réseau local sécurisé. L’outil
   expose des informations qui peuvent compromettre des réseaux non
   sécurisés. Il est très fortement déconseillé d’utiliser Avahi sur un
   réseau public ou sur Internet.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le package ``avahi-daemon`` (il est déjà installé sur
   Raspberry Pi OS). Tapez :

   .. code:: bash

      apt install avahi-daemon

3. Configurez Avahi. Editez le fichier ``/etc/avahi/avahi-daemon.conf``.
   Tapez:

   .. code:: bash

      vi /etc/avahi/avahi-daemon.conf

4. Modifiez le fichier pour obtenir les valeurs suivantes (les autres
   lignes peuvent rester commentées):

   .. code:: ini

      [server]
      domain-name=local
      use-ipv4=yes
      use-ipv6=yes
      enable-dbus=yes
      ratelimit-interval-usec=1000000
      ratelimit-burst=1000

      [wide-area]
      enable-wide-area=yes

      [publish]
      add-service-cookie=yes
      publish-addresses=yes
      publish-hinfo=yes
      publish-workstation=yes
      publish-domain=yes
      publish-resolv-conf-dns-servers=yes

      [reflector]
      enable-reflector=yes

      [rlimits]

5. Redémarrez le service Avahi. Tapez:

   .. code:: bash

      systemctl restart avahi-daemon

6. Si ``systemd-resolved`` est installé (cas d’Ubuntu), vérifiez que
   dans ``/etc/systemd/resolved.conf``, le paramètre
   ``MulticastDNS=yes`` n’est pas activé: avahi et systemd-resolved ne
   doivent pas répondre tous les deux au mDNS. Mettez
   ``MulticastDNS=no`` puis tapez
   ``systemctl restart systemd-resolved``.

.. _pihole:

Configuration de Pi-Hole
------------------------

Pi-hole a pour rôle de bloquer l’affichage des publicités sur toutes les
machines connectées au niveau d’un réseau local. Il joue le rôle de
serveur DNS local pour bloquer toutes les requêtes faites vers des
domaines servant à afficher de la pub sur les sites que vous visitez.

Pi-hole fonctionne en se basant sur des listes de domaines malveillants
et/ou connus pour servir à l’affichage de publicités. Concrètement, il
faut configurer ses machines connectées avec l’adresse IP du Raspberry
comme serveur DNS : au cours de notre navigation internet, toutes les
requêtes sont envoyées vers Pi-hole, toutes celles qui pointent vers un
site figurant dans une de ses listes de blocage seront bloquées, toutes
les requêtes légitimes pourront passer et être soumises au serveur DNS
public que vous choisirez d’utiliser dans les paramètres de Pi-hole.

Par conséquent, les sites web visités s’afficheront normalement mais les
publicités éventuelles qu’ils contiennent ne s’afficheront plus.

Pi-hole offre d’autres fonctionnalités comme un serveur DHCP sur votre
réseau local qui configurera les adresses IP de toutes vos machines de
façon statique ou dynamique selon le paramétrage. Pi-hole fournit aussi
la possibilité de résoudre le problème de `hairpinning <#hairpinning>`__
en configurant de façon statique les noms DNS de vos serveurs sur votre
réseau local. Enfin dernier point, en configurant des DNS qui sont
libres de censure et pas ceux de votre ISP, il vous sera possible
d’accéder à des sites web bloqués dans votre pays par décision
politique.

.. _`_mettre_une_ip_statique`:

Mettre une IP statique
~~~~~~~~~~~~~~~~~~~~~~

Un serveur DNS doit avoir une adresse IP fixe. Le plus simple est de
réserver une adresse pour le Raspberry dans le DHCP de votre box. Sinon,
configurez une IP statique sur le Raspberry. Depuis Raspberry Pi OS «
bookworm », le réseau est géré par NetworkManager (``dhcpcd`` n’est plus
utilisé); suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Affichez le nom des connexions réseau. Tapez:

   .. code:: bash

      nmcli connection show

3. Repérez le nom de la connexion correspondant à votre interface
   (``eth0`` en filaire ou ``wlan0`` en wifi), par exemple
   ``Wired connection 1`` ou le nom de votre SSID wifi.

4. Configurez l’adresse statique. Tapez:

   .. code:: bash

      nmcli connection modify "Wired connection 1" ipv4.method manual ipv4.addresses 192.168.3.210/24 ipv4.gateway 192.168.3.254 ipv4.dns 127.0.0.1   
      nmcli connection up "Wired connection 1" 

   - remplacez ``Wired connection 1`` par le nom de la connexion trouvé
     à l’étape précédente

   - Remplacez 192.168.3.210 par l’adresse IP statique de cette machine

   - Remplacez 192.168.3.254 par l’adresse IP de votre routeur internet
     (Box)

5. Si vous êtes connecté en SSH, la connexion sera coupée si l’adresse
   change: reconnectez-vous sur la nouvelle adresse.

6. Si vous préférez un menu interactif, la commande ``nmtui`` permet de
   faire la même configuration.

7. Sur une Debian qui n’utilise pas NetworkManager, configurez l’adresse
   statique dans ``/etc/network/interfaces`` (section
   ``iface <interface> inet static``).

.. _`_installation_de_pi_hole`:

Installation de Pi-Hole
~~~~~~~~~~~~~~~~~~~~~~~

L’installation est très simple, suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Tapez:

    .. code:: bash

       curl -sSL https://install.pi-hole.net | bash

3.  Laissez l’installation se faire, puis:

    a. Cliquez sur ``Ok`` 2 fois de suite

    b. Validez l’avertissement sur l’adresse IP statique

    c. Choisissez ensuite l’interface wlan0 (le wifi si vous êtes en
       wifi) ou eth0 si vous êtes en filaire

    d. Choisissez ensuite votre serveur DNS (Quad9 filtered, ECS, DNSSEC
       par exemple)

    e. Acceptez la liste de filtrage par défaut (StevenBlack)

    f. Activez le log des requêtes

    g. Choisissez "Show everything" pour le "privacy mode FTL"

4.  Depuis Pi-hole v6, le serveur web d’administration est intégré à
    Pi-hole: le serveur web ``lighttpd`` et PHP ne sont plus installés
    ni nécessaires. Attention, il écoute par défaut sur les ports 80 et
    443: si un autre serveur web est déjà présent sur la machine,
    l’installateur bascule l’interface sur le port 8080.

5.  L’installation doit se terminer avec succès. Avant de cliquer sur OK
    notez bien le mot de passe. Vous le changerez ensuite.

6.  Pour changer le mot de passe, Tapez:

    .. code:: bash

       pihole setpassword

7.  Pour pouvoir utiliser les commandes ``pihole`` avec votre compte
    utilisateur sans mot de passe, tapez
    ``usermod -aG pihole [votre_utilisateur]``.

8.  Loguez vous sur votre site pihole en pointant sur
    ``http://<adresseIP>/admin`` (remplacez ``<adresseIP>`` par
    l’adresse IP du Raspberry Pi).

9.  Tapez le mot de passe que vous avez défini et cliquez sur ``Log in``

10. Si vous souhaitez utiliser Pi-hole comme serveur DHCP, désactivez
    d’abord le DHCP de votre box, puis allez dans ``Settings`` →
    ``DHCP``, activez le serveur DHCP et configurez vos baux statiques
    (static leases) en saisissant les adresses MAC, IP et les hostnames
    des machines

11. Allez ensuite dans ``Settings`` → ``Local DNS Records`` pour
    configurer les domaines et les adresses IP associées (voir aussi
    `hairpinning <#hairpinning>`__).

12. Si vous souhaitez bloquer des domaines vous pouvez les ajouter dans
    le menu ``Domains`` comme domaines bloqués (liste ``deny``).

13. La configuration de Pi-hole v6 est stockée dans le fichier
    ``/etc/pihole/pihole.toml``. Les fichiers de ``/etc/dnsmasq.d/`` ne
    sont plus lus par défaut: pour les utiliser, tapez
    ``pihole-FTL --config misc.etc_dnsmasq_d true``.

.. _`_installation_dun_serveur_de_fichier_windows`:

Installation d’un serveur de fichier Windows
--------------------------------------------

Le partage de fichier sous Linux s’appuie sur le logiciel Samba qui
implémente les protocoles de Microsoft de partage des fichiers.

Deux configurations sont proposées dans ce tutoriel :

1. une première avec un partage de fichier simple et peu sécurisé

2. une deuxième avec un serveur Active Directory et un contrôleur de
   domaine.

Tout d’abord, il vous faudra installer Samba:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install samba

3. Une première configuration de base sera installée. Elle sera à
   modifier en fonction de vos besoins.

.. _`_installation_dun_partage_de_fichier_basique`:

Installation d’un partage de fichier basique
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Nous allons configurer un partage Samba à l’aide d’un serveur autonome.
Dans le fichier nous allons configurer un partage du home, et d’un
répertoire de partage public sur le réseau local en lecture écriture
(voir aussi `l’accès Guest <#guest_samba>`__ pour les postes Windows) :

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Editez le fichier ``smb.conf``. Tapez:

   .. code:: bash

      vi /etc/samba/smb.conf

3. Dans le fichier remplacez tout le texte par:

   .. code:: ini

      [global]
      workgroup = HOME
      server string = Samba Server %v
      server role = standalone server
      obey pam restrictions = yes
      unix password sync = yes
      passwd program = /usr/bin/passwd %u
      passwd chat = *Enter\snew\s*\spassword:* %n\n *Retype\snew\s*\spassword:* %n\n *password\supdated\ssuccessfully* .
      pam password change = yes
      map to guest = bad user
      name resolve order = bcast host
      dns proxy = no
      usershare allow guests = yes


      [homes]
         comment = Home Directories
         browseable = no
         read only = no
         create mask = 0700
         directory mask = 0700
         valid users = %S

      [printers]
         comment = All Printers
         browseable = no
         path = /var/spool/samba
         printable = yes
         guest ok = no
         read only = yes
         create mask = 0700

      [Public]
         comment = Public File Share
         path = /srv/samba/share
         browsable = yes
         writable = yes
         guest ok = yes
         read only = no
         create mode = 0777
         directory mode = 0777
         force user = public_user 
         force group = public_group 

   - mettez ici le username de votre Linux qui possédera tous les
     fichiers.

   - mettez ici le groupname de votre linux qui possédera tous les
     fichiers.

4. Créez le répertoire partagé et donnez-le à cet utilisateur. Tapez:

   .. code:: bash

      mkdir -p /srv/samba/share
      chown public_user:public_group /srv/samba/share 

   - remplacez ``public_user`` et ``public_group`` par les valeurs mises
     dans ``smb.conf``

5. Pour accéder au partage ``homes``, chaque utilisateur Linux doit
   avoir un mot de passe Samba. Tapez
   ``smbpasswd -a [nom_utilisateur]``.

6. Vérifiez la configuration avec la commande ``testparm``.

7. Redémarrez Samba. Tapez:

   .. code:: bash

      systemctl restart smbd nmbd

.. _`_installation_dun_serveur_active_directory_domain_controller`:

Installation d’un serveur Active Directory Domain Controller
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Ici nous nous attaquons à une configuration nettement plus complexe qui
consiste à mettre en place un serveur active directory basé sur Kerberos
et un contrôleur de domaine en Active Directory qui sera muni ensuite de
partages de fichiers contrôlés par les droits des utilisateurs du
domaine:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Tout d’abord, il faut déclarer le nom de host du DC. Editez le
    fichier ``/etc/hosts``. Tapez:

    .. code:: bash

       vi /etc/hosts

3.  Dans le fichier ajoutez sur l’adresse IP de votre machine, le nom du
    DC :

    .. code:: ini

       [ip_address] dc1.home.lan dc1 

    - remplacez ``ip_address`` par l’adresse IP de votre machine

4.  Installez Samba DC. Tapez:

    .. code:: bash

       apt install -y acl attr samba samba-ad-dc samba-dsdb-modules samba-vfs-modules smbclient winbind libpam-winbind libnss-winbind libpam-krb5 krb5-config krb5-user

5.  Reconfigurez Samba pour activer la version DC. Tapez:

    .. code:: bash

       systemctl disable --now smbd nmbd winbind
       systemctl unmask samba-ad-dc
       systemctl enable samba-ad-dc
       mv /etc/samba/smb.conf /etc/samba/smb.conf.orig

6.  Provisionnez votre domaine. Tapez:

    .. code:: bash

       samba-tool domain provision

7.  Répondez aux questions suivantes:

    a. ``Realm`` → inscrivez votre réseau en majuscules (``HOME.LAN``
       par exemple). Ne pas choisir ``LOCAL`` qui est déjà utilisé par
       ``Avahi``.

    b. ``Domain`` → acceptez la valeur par défaut

    c. ``Server Role``\ → Laissez la valeur par défaut

    d. ``Dns Backend`` → gardez la valeur par défaut

    e. ``Dns forwarder`` → laissez la valeur par défaut ou 127.0.1.1 si
       vous utilisez ``dnsmasq``

    f. ``Administrator Password`` → tapez votre mot de passe
       administrateur

8.  Editez le fichier ``/etc/samba/smb.conf``. Tapez:

    .. code:: bash

       vi /etc/samba/smb.conf

9.  Dans ce fichier, vérifiez que les informations suivantes sont
    présentes. Ajoutez les sinon :

    .. code:: ini

       # Global parameters
       [global]
               dns forwarder = [IP_DNS] 
               netbios name = DC1 
               realm = HOME.LAN 
               server role = active directory domain controller
               workgroup = HOME 
               interfaces = wlan0 eth0 lo
               bind interfaces only = yes
               template shell = /bin/bash
               template homedir = /home/%U

       [sysvol]
               path = /var/lib/samba/sysvol
               read only = No

       [netlogon]
               path = /var/lib/samba/sysvol/home.lan/scripts
               read only = No

       [homes]
          comment = Home Directories
          browseable = no
          read only = no
          create mask = 0700
          directory mask = 0700
          valid users = %S

       [printers]
          comment = All Printers
          browseable = no
          path = /var/spool/samba
          printable = yes
          guest ok = no
          read only = yes
          create mask = 0700

       [Public]
          comment = Public File Share
          path = /srv/samba/share
          browsable = yes
          writable = yes
          guest ok = yes
          read only = no
          create mode = 0777
          directory mode = 0777
          force user = public_user 
          force group = public_group 

    - remplacez ``IP_DNS`` par 127.0.0.1. Si vous décidez d’utiliser le
      DC de samba conjointement avec ``dnsmasq``, vous devez mettre
      127.0.1.1. voir plus bas pour le reste de la configuration.

    - ici vous retrouvez le Realm configuré plus haut

    - et le domaine configuré plus haut.

    - mettez ici le username de votre Linux qui possédera tous les
      fichiers.

    - mettez ici le groupname de votre linux qui possédera tous les
      fichiers.

    - nom NetBIOS du DC, normalement identique au nom de host déclaré
      dans ``/etc/hosts`` (``dc1``). Gardez la valeur générée par le
      provisionnement.

10. Configurez la synchronisation temporelle (voir `Mise en place d’une
    synchronisation temporelle du
    serveur <#_mise_en_place_dune_synchronisation_temporelle_du_serveur>`__)

11. Tapez:

    .. code:: bash

       mv /etc/krb5.conf /etc/krb5.conf.orig
       cp /var/lib/samba/private/krb5.conf /etc/krb5.conf

12. Démarrez ``Samba``. tapez:

    .. code:: bash

       systemctl restart samba-ad-dc
       systemctl status samba-ad-dc

13. Activez winbind dans le NSS. Tapez:

    .. code:: bash

       vi /etc/nsswitch.conf

14. Puis dans le fichier changez les lignes suivantes:

    .. code:: ini

       passwd: files winbind
       group:  files winbind

15. Vérifiez les résolutions d’hôtes. Tapez:

    .. code:: bash

       host -t A home.lan 
       host -t SRV _kerberos._udp.home.lan 
       host -t SRV _ldap._tcp.home.lan 

    - remplacez home.lan par votre nom de realm configuré plus haut.

16. En résultat les trois commandes host doivent envoyer une résolution
    correcte.

17. Vérifiez que samba est actif et que les partages sysvol et netlogon
    sont corrects. Tapez:

    .. code:: bash

       smbclient -L home.lan -N

18. Vous devez voir au moins les deux partages listés.

19. Créez une zone de recherche inversée. Tapez:

    .. code:: bash

       samba-tool dns zonecreate DC1 1.27.172.in-addr.arpa --username=administrator   

    - DC1 : Nom de votre serveur

    - 1.27.172.in-addr.arpa : Adresse du sous réseau inversée. (Le sous
      réseau était 172.27.1.0. A remplacer par celui de votre réseau
      réel).

    - username : Compte ayant l’autorisation de créer la zone. Un mot de
      passe sera demandé.

20. Maintenant vous devez vous authentifier sur Kerberos avec le login
    ``administrator``. Tapez :

    .. code:: bash

       kinit administrator@HOME.LAN 

    - remplacez HOME.LAN par votre nom de realm configuré plus haut (en
      majuscules).

21. Tapez ensuite votre mot de passe administrateur.

22. Changez l’expiration du mot de passe. Tapez:

    .. code:: bash

       samba-tool user setexpiry administrator --noexpiry

23. Ajoutez des utilisateurs. Tapez:

    .. code:: bash

       samba-tool user create user1 user1_password 
       samba-tool user setexpiry user1 --noexpiry 

    - remplacez ``user1`` par votre nom de nouvel utilisateur et
      ``user1_password`` par son mot de passe.

24. Après avoir ajouté tous vos utilisateurs vous pouvez lister ceux
    configurés. Tapez:

    .. code:: bash

       samba-tool user list

.. _`_mise_en_place_dun_serveur_membre_du_domaine`:

Mise en place d’un serveur membre du domaine
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Cette procédure explique comment ajouter un serveur membre du domaine.
Elle est à appliquer sur le serveur membre (et non sur le DC).

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Normalement, le serveur DHCP s’il est configuré correctement doit
    configurer le serveur DNS du membre de domaine. Si ce n’est pas le
    cas il faudra appliquer la procédure ci après :

    a. éditez le fichier ``/etc/resolv.conf``. Tapez:

       .. code:: bash

          vi /etc/resolv.conf

    b. Dans le fichier, Insérez :

       .. code:: ini

          nameserver [Adresse_ip] 
          search home.lan 

       - remplacez Adresse_ip par l’adresse IP de votre DC

       - indiquez ici le nom de domaine de votre realm (en minuscules)

3.  Installez Samba. Tapez:

    .. code:: bash

       apt install -y acl attr samba samba-dsdb-modules samba-vfs-modules smbclient winbind libpam-winbind libnss-winbind libpam-krb5 krb5-config krb5-user

4.  Configurez Kerberos. Tapez:

    .. code:: bash

       vi /etc/krb5.conf

5.  Dans le fichier insérez les lignes suivantes:

    .. code:: ini

       [libdefaults]
           default_realm = HOME.LAN 
           dns_lookup_realm = false
           dns_lookup_kdc = true

    - remplacez HOME.LAN par le Realm configuré plus haut.

6.  Configurez la synchronisation temporelle (voir `Mise en place d’une
    synchronisation temporelle du
    serveur <#_mise_en_place_dune_synchronisation_temporelle_du_serveur>`__)

7.  Editez le fichier ``/etc/samba/smb.conf``. Tapez:

    .. code:: bash

       vi /etc/samba/smb.conf

8.  Dans ce fichier, vérifiez que les informations suivantes sont
    présentes. Ajoutez les sinon :

    .. code:: ini

       # Global parameters
       [global]
               security = ADS
               realm = HOME.LAN 
               workgroup = HOME 
               interfaces = wlan0 eth0 lo
               bind interfaces only = yes
               username map = /etc/samba/user.map

       [printers]
          comment = All Printers
          browseable = no
          path = /var/spool/samba
          printable = yes
          guest ok = no
          read only = yes
          create mask = 0700

       [Public]
          comment = Public File Share
          path = /srv/samba/share
          browsable = yes
          writable = yes
          guest ok = yes
          read only = no
          create mode = 0777
          directory mode = 0777
          force user = public_user 
          force group = public_group 

    - remplacez HOME.LAN par le Realm configuré plus haut.

    - et le domaine configuré plus haut.

    - mettez ici le username de votre Linux qui possédera tous les
      fichiers.

    - mettez ici le groupname de votre linux qui possédera tous les
      fichiers.

9.  Créez le fichier ``user.map`` afin de mapper l’utilisateur Linux
    Root sur le compte Windows Administrateur. Tapez:

    .. code:: bash

       vi /etc/samba/user.map

10. Insérez dans ce fichier ceci:

    .. code:: ini

       !root = HOME\Administrator 

    - remplacez HOME par le domaine configuré plus haut

11. Joignez le domaine. Tapez:

    .. code:: bash

       samba-tool domain join home.lan MEMBER -U administrator 

    - remplacez home.lan par le Realm configuré plus haut.

12. Après avoir tapé votre mot de passe, ``samba`` indique que vous avez
    joint le domaine.

13. Activez winbind dans le NSS. Tapez:

    .. code:: bash

       vi /etc/nsswitch.conf

14. Puis dans le fichier changez les lignes suivantes:

    .. code:: ini

       passwd: files winbind
       group:  files winbind

15. Redémarrez les services Samba. Tapez:

    .. code:: bash

       systemctl restart smbd nmbd winbind

16. Testez winbindd. Tapez:

    .. code:: bash

       wbinfo --ping-dc

.. _`_mise_en_place_dune_synchronisation_temporelle_du_serveur`:

Mise en place d’une synchronisation temporelle du serveur
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Pour que samba avec un DC fonctionne correctement, il faut que le
serveur soit correctement synchronisé. À noter qu’il est bien d’une
manière générale de synchroniser les serveurs.

Cette procédure est à appliquer sur le DC et sur le membre du domaine :

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez chrony. Tapez:

   .. code:: bash

      apt install chrony

3. Sur le DC uniquement, configurez ``chrony`` pour signer les réponses
   NTP avec Samba. Tapez:

   .. code:: bash

      chown root:_chrony /var/lib/samba/ntp_signd/
      chmod 750 /var/lib/samba/ntp_signd/

4. Editez le fichier ``chrony.conf``. Tapez:

   .. code:: bash

      vi /etc/chrony/chrony.conf

5. Sur le DC, insérez ou modifiez dans le fichier les lignes pour avoir
   (sur un membre du domaine, remplacez-les par une ligne
   ``server [adresse_ip_du_DC] iburst``):

   .. code:: bash

      # bind the chrony service to IP address of the Samba AD
      bindcmdaddress [adresse_ip] 
      # allow clients on the network to connect to the Chrony NTP server
      allow [subnet]/24 

      # specify the ntpsigndsocket directory for the Samba AD
      ntpsigndsocket /var/lib/samba/ntp_signd

   - mettez ici l’adresse IP du DC de votre serveur samba

   - mettez ici l’adresse du sous réseau (par exemple ``192.168.3.0``).

6. Redémarrez ``chrony``. Tapez:

   .. code:: bash

      systemctl restart chrony
      systemctl status chrony

.. _`_configuration_avec_dnsmasq_ou_pi_hole`:

Configuration avec DNSMASQ ou PI-HOLE
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

L’utilisation avec DNSMASQ ou PI-HOLE est tout à fait possible. Le DNS
de Samba répond sur le port 53 et DNSMASQ (ou Pi-hole) est déplacé sur
le port 5353; les requêtes que Samba ne sait pas résoudre sont
transmises à DNSMASQ via l’adresse 127.0.1.1.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Editez le fichier ``smb.conf``. Tapez:

   .. code:: bash

      vi /etc/samba/smb.conf

3. Dans le fichier ajoutez dans la section ``[global]`` la ligne
   suivante:

   .. code:: ini

              dns forwarder = [IP_DNS] 

   - remplacez ``IP_DNS`` par 127.0.1.1.

4. Ajoutez ensuite une règle de forwarding de firewall. Editez le
   fichier ``iptables.up.rules``

5. Tapez:

   .. code:: bash

      vi /etc/iptables.up.rules

6. Insérez dans la section ``*nat`` du fichier (avant son ``COMMIT``) la
   ligne suivante:

   .. code:: bash

      -A OUTPUT -d 127.0.1.1/32 -p udp -m udp --dport 53 -j DNAT --to-destination 127.0.0.1:5353

7. Créez une interface de loopback. Editez le fichier
   ``/etc/network/interfaces.d/lo1`` et insérez:

   .. code:: bash

      # loopback dns
      auto lo:0
         iface lo:0 inet static
         address 127.0.1.1

8. Tapez ensuite:

   .. code:: bash

      ufw allow 53/udp

9. Redémarrez votre serveur. Tapez :

   .. code:: bash

      reboot

.. _`_modification_de_la_configuration_dhcp_dnsmasq`:

Modification de la configuration DHCP DNSMASQ
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Si vous utilisez ``DHCP`` ou ``DNSMASQ``, il est nécessaire de modifier
la configuration du ``DHCP`` pour que les informations sur le serveur de
fichier soient correctement diffusées.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Avec Pi-hole v6, autorisez d’abord la lecture du répertoire
   ``/etc/dnsmasq.d``. Tapez:

   .. code:: bash

      pihole-FTL --config misc.etc_dnsmasq_d true

3. Editez le fichier ``07-dhcp-options.conf``. Tapez:

   .. code:: bash

      vi /etc/dnsmasq.d/07-dhcp-options.conf

4. Dans le fichier, ajoutez les données suivantes:

   .. code:: ini

      dhcp-option=44,[ip_address]     # set netbios-over-TCP/IP nameserver(s) aka WINS server(s) 
      dhcp-option=45,[ip_address]      # netbios datagram distribution server 
      dhcp-option=46,8           # netbios node type
      dhcp-option=47             # netbios TCP Scope on
      port=5353 

   - mettez à la place de ``[ip_address]`` l’adresse IP de votre serveur
     samba.

   - cette ligne est à mettre si vous avez une configuration DNSMASQ
     couplée au DC Samba (voir chapitre précédent). Avec Pi-hole v6, ne
     la mettez pas dans ce fichier mais tapez
     ``pihole-FTL --config dns.port 5353``.

5. Redémarrez le service: ``systemctl restart dnsmasq`` ou
   ``systemctl restart pihole-FTL`` pour Pi-hole.

.. _guest_samba:

Accès "Guest"
~~~~~~~~~~~~~

Sous Windows 10 et 11, l’accès Guest est désactivé par défaut sur les
postes utilisateurs. Il vous faudra autoriser cet accès.

Pour cela:

1. Lancez l’outil regedit.exe

2. Allez dans la clé
   ``HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters``

3. Créez une valeur ``AllowInsecureGuestAuth`` de type
   ``DWORD (32 bits)``.

4. Editez la valeur ``AllowInsecureGuestAuth``, mettez 1 et redémarrez
   le poste.

5. Sous Windows 11 24H2, la signature SMB est en plus exigée par défaut:
   si l’accès invité échoue encore, il faut aussi désactiver la
   stratégie
   ``Microsoft network client: Digitally sign communications (always)``.

.. _`_scan_des_vulnérabilités`:

Scan des vulnérabilités
-----------------------

.. _`_installation_dun_scanner_de_vulnérabilités_lynis`:

Installation d’un scanner de vulnérabilités Lynis
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez Git. Tapez :

   .. code:: bash

      apt install git

3. Installez Lynis (la version du dépôt GitHub est plus récente que le
   paquet ``lynis`` de Debian)

   a. Tapez :

      .. code:: bash

         cd
         git clone https://github.com/CISOfy/lynis

   b. Exécutez :

      .. code:: bash

         cd lynis;./lynis audit system

4. L’outil vous listera dans une forme très synthétique la liste des
   vulnérabilités et des améliorations de sécurité à appliquer. Le
   rapport détaillé est enregistré dans ``/var/log/lynis-report.dat`` et
   le journal dans ``/var/log/lynis.log``.

.. _`_upgrade_de_lynis`:

Upgrade de Lynis
~~~~~~~~~~~~~~~~

Pour effectuer la mise à jour de Lynis appliquez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez :

   .. code:: bash

      cd ~/lynis
      git pull

.. _`_installation_du_système_dadministration_webmin`:

Installation du système d’administration Webmin
===============================================

Webmin est un outil généraliste de configuration de votre serveur. Son
usage peut être assez complexe mais il permet une configuration plus
précise des fonctionnalités.

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Lancez le script de configuration du dépôt Webmin (il ajoute le
    dépôt et sa clé GPG):

    .. code:: bash

       curl -o webmin-setup-repo.sh https://raw.githubusercontent.com/webmin/webmin/master/webmin-setup-repo.sh
       sh webmin-setup-repo.sh
       rm webmin-setup-repo.sh

3.  Mise à jour. Tapez :

    .. code:: bash

       apt update

4.  Installation de Webmin. Tapez :

    .. code:: bash

       apt install webmin --install-recommends

5.  `Débloquez le port 10000 sur votre firewall <#firewall>`__

6.  Changez le nom de l’utilisateur admin. Éditez le fichier
    ``miniserv.users``. Tapez:

    .. code:: bash

       vi /etc/webmin/miniserv.users

7.  Dans le fichier, remplacez le texte ``root`` par le nom de votre
    ``<sudo_username>``.

8.  De la même manière, éditez le fichier ``webmin.acl``. Tapez:

    .. code:: bash

       vi /etc/webmin/webmin.acl

9.  Dans le fichier, remplacez le texte ``root`` par le nom de votre
    ``<sudo_username>``.

10. Tapez :

    .. code:: bash

       systemctl restart webmin

11. Connectez vous avec votre navigateur sur l’url
    ``https://example.com:10000``. Un message indique un problème de
    sécurité. Cela vient du certificat auto-signé. Cliquez sur 'Avancé'
    puis 'Accepter le risque et poursuivre'.

12. Loguez-vous avec ``<sudo_username>`` et son mot de passe Linux. Le
    dashboard s’affiche.

13. Restreignez l’adressage IP

    a. Obtenez votre adresse IP publique en allant par exemple sur le
       site https://www.showmyip.com/

    b. Sur votre URL Webmin où vous êtes logué, allez dans ``Webmin`` →
       ``Webmin Configuration``

    c. Dans l’écran choisissez l’icône ``IP Access Control``.

    d. Choisissez ``Only allow from listed addresses``

    e. Puis dans le champ ``Allowed IP addresses`` tapez votre adresse
       IP récupérée sur showmyip

    f. Cliquez sur ``Save``

    g. Vous devriez avoir une brève déconnexion le temps que le serveur
       Webmin redémarre puis une reconnexion.

14. Si vous n’arrivez pas à vous reconnecter c’est que l’adresse IP
    n’est pas la bonne. Le seul moyen de se reconnecter est de:

    a. `Loguez vous comme root sur le serveur <#root_login>`__

    b. Éditez le fichier ``/etc/webmin/miniserv.conf`` et supprimez la
       ligne ``allow= …​``

    c. Tapez :

       .. code:: bash

          systemctl restart webmin

    d. Connectez vous sur l’url de votre site Webmin. Tout doit
       fonctionner.

15. Compléments de configuration

    a. Pour augmenter la sécurité, vous pouvez désactiver le login
       ``<sudo_username>`` et créer un autre compte admin en allant
       dans: ``Webmin`` → ``Webmin Users`` →
       ``Create a new privileged user``. Pour le user
       ``<sudo_username>``, modifiez le ``Password`` en mettant
       ``No password accepted``.

    b. Allez dans ``Webmin`` → ``Webmin Configuration`` →
       ``SSL Encryption`` → onglet ``Let’s Encrypt`` →
       ``Request Certificate``. Attention cette opération ne fonctionne
       que si le serveur est disponible sur internet.

16. Optionnel : passez en français (pour les personnes non anglophones).
    Les traductions françaises ont eu des problèmes d’encodage de
    caractères, ce n’est donc pas recommandé. La suite de ce tutoriel
    suppose que vous êtes resté en anglais.

    a. Sur votre url Webmin où vous êtes logué, allez dans ``Webmin`` →
       ``Webmin Configuration``

    b. Dans l’écran choisissez l’icône ``Language and Locale``.

    c. Choisissez ``Display Language`` à ``French (FR.UTF-8)``

.. _`_configuration_de_apt_cacher`:

Configuration de Apt-cacher
===========================

L’outil apt-cacher-ng est un système de cache des paquets debian apt.

Si vous avez plusieurs machines utilisant debian ou ubuntu sur votre
réseau, les mises à jour seront considérablement accélérées par
l’utilisation de ce système de cache.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez le package apt-cacher-ng. Tapez :

    .. code:: bash

       apt install apt-cacher-ng

3.  Dans le menu de configuration, choisissez: pas de configuration
    automatique.

4.  À la configuration du serveur mandataire, tapez entrée

5.  À la configuration des adresses locales et des ports tapez entrée.

6.  Enfin autorisez la création de tunnels HTTP (nécessaire pour que les
    dépôts en HTTPS passent au travers du proxy)

7.  Éditez le fichier de configuration :

    .. code:: bash

       vi /etc/apt-cacher-ng/acng.conf

8.  Dans ce fichier, recherchez et décommentez les lignes suivantes:

    ::

       CacheDir: /var/cache/apt-cacher-ng
       LogDir: /var/log/apt-cacher-ng
       ReportPage: acng-report.html
       PidFile: /run/apt-cacher-ng/pid
       ExThreshold: 4

9.  Les dépôts en HTTPS (comme
    ``https://download.docker.com/linux/debian``) traversent le proxy
    sans être mis en cache. Pour les mettre en cache, remplacez sur les
    postes clients, dans le fichier ``.list`` ou ``.sources`` du dépôt,
    ``https://`` par ``http://HTTPS///`` (par exemple
    ``http://HTTPS///download.docker.com/linux/debian``): c’est alors
    apt-cacher-ng qui se connecte en HTTPS au dépôt.

10. Redémarrez le service. Tapez:

    .. code:: bash

       systemctl restart apt-cacher-ng

11. Pointez maintenant votre navigateur sur l’adresse:
    http://homeserver.local:3142/ (remplacez ``homeserver`` par le nom
    de votre serveur)

12. Une page d’explication de la configuration d’apt cacher pour les
    postes clients s’affiche dans le navigateur.

Sur les postes clients linux:

1. `Loguez vous comme root sur le poste client <#root_login>`__

2. Installez le paquet d’autodétection du proxy apt:

   .. code:: bash

      apt install auto-apt-proxy

3. ``auto-apt-proxy`` cherche un proxy sur la machine locale, sur la
   passerelle par défaut, sur le nom DNS ``apt-proxy`` ou via une
   annonce mDNS. Le plus simple est de déclarer le nom ``apt-proxy``
   avec l’adresse IP de votre serveur dans le DNS local (par exemple
   dans les ``Local DNS Records`` de `Pi-hole <#pihole>`__) ou dans le
   fichier ``/etc/hosts`` du poste client.

4. Une autre possibilité est d’indiquer explicitement l’adresse du
   serveur. Dans ce cas, tapez:

   .. code:: bash

      echo 'Acquire::http::Proxy "http://homeserver.local:3142";' > /etc/apt/apt.conf.d/02proxy 

   - remplacez homeserver.local par le nom de votre serveur proxy pour
     les paquets apt. N’utilisez pas en même temps ``auto-apt-proxy`` et
     ce fichier.

.. _`_installation_de_docker_et_des_outils_associés`:

Installation de Docker et des outils associés
=============================================

Le logiciel ``Docker`` est une technologie de conteneurisation qui
permet la création et l’utilisation de conteneurs Linux. En clair,
``Docker`` permet d’installer et de configurer rapidement toute une
appli web complexe dans un environnement isolé et avec tout son
écosystème de bibliothèques logicielles spécifiques.

Il est ainsi possible d’effectuer rapidement des installations, de
suivre des mises à jour et d’isoler ces environnements du système
principal.

.. _`_a_propos_des_raspberry_pi`:

A propos des Raspberry Pi
-------------------------

.. warning::

   Les Raspberry Pi utilisent une architecture ARM, tous les conteneurs
   ne seront pas forcément compatibles "out of the box" (exemple pour
   MySQL). Sur le `Docker Hub <https://hub.docker.com/>`__, il faut
   choisir pour un Raspberry Pi 3, 4 ou 5 sous Raspberry Pi OS 64 bits
   une architecture de type ``arm64``. Docker ne fournit plus de
   nouvelles versions majeures (v29 et suivantes) pour Raspberry Pi OS
   32 bits : installez la version 64 bits de Raspberry Pi OS (basée sur
   trixie), la procédure ci-dessous est alors identique à celle de
   Debian.

.. _`_installation_de_docker`:

Installation de Docker
----------------------

L’installation de Docker est relativement simple.

Il faut suivre les étapes suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Désinstallez les éventuels paquets docker non officiels fournis par
   Debian. Tapez:

   .. code:: bash

      apt remove $(dpkg --get-selections docker.io docker-compose docker-doc docker-buildx podman-docker containerd runc | cut -f1) 

   - seuls les paquets réellement installés sont listés. Si aucun ne
     l’est, apt indique simplement qu’il n’y a rien à faire.

3. Ajoutez la clé GPG et le dépôt officiel de Docker (au format deb822).
   Tapez:

   .. code:: bash

      # Add Docker's official GPG key:
      apt update
      apt install ca-certificates curl
      install -m 0755 -d /etc/apt/keyrings
      curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
      chmod a+r /etc/apt/keyrings/docker.asc

      # Add the repository to Apt sources:
      tee /etc/apt/sources.list.d/docker.sources <<EOF
      Types: deb
      URIs: https://download.docker.com/linux/debian
      Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
      Components: stable
      Architectures: $(dpkg --print-architecture)
      Signed-By: /etc/apt/keyrings/docker.asc
      EOF

4. Si une ancienne installation avait créé le fichier
   ``/etc/apt/sources.list.d/docker.list``, supprimez-le pour ne pas
   déclarer le dépôt deux fois.

5. Mettez à jour la liste des paquets. Tapez:

   .. code:: bash

      apt update

6. Si vous obtenez une erreur c’est que vous avez ajouté un repository
   qui n’est pas supporté par Docker. Vérifiez les fichiers
   ``/etc/apt/sources.list`` et ``/etc/apt/sources.list.d/*``.

7. Une fois mis à jour avec succès, tapez:

   .. code:: bash

      apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

8. Vérifiez que votre installation de ``Docker`` est fonctionnelle.
   Tapez:

   .. code:: bash

      docker run hello-world

9. Cette commande exécute un conteneur simple. Si aucune erreur
   n’apparaît c’est que l’installation est réussie.

.. _`_installation_de_docker_swarm`:

Installation de docker swarm
----------------------------

Docker contient nativement le mode Swarm afin de gérer un ensemble de
Docker Engines. Cette installation est optionnelle puisque l’on peut
faire fonctionner Docker sans cette Option.

Il y a deux types de machines: les **Managers** et les **Workers**.

Les managers : Ce sont les nodes gestionnaires de votre cluster. Ils
distribuent les tâches aux nodes workers et ils effectuent également les
fonctions d’orchestration et de gestion.

Les workers : Ils vont exécuter les tâches confiées par les managers. Un
agent s’exécute sur chaque nœud et rend compte des tâches qui lui sont
affectées. Il informe ainsi les nodes managers de l’état des tâches
affectées.

Il faut suivre les étapes suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      docker swarm init

3. Le résultat de la commande donne la commande ``docker swarm join`` à
   exécuter sur un "worker" pour lui faire rejoindre le "swarm". A noter
   que le "manager" que nous venons de créer est aussi un worker. De ce
   fait, un swarm peut être installé de façon standalone sur un VPS.

4. Vous pouvez maintenant vérifier l’état de votre cluster. Tapez:

   .. code:: bash

      docker node ls

.. _docker_images:

Choix des images docker
-----------------------

Les images docker sont accessibles sur le `Docker
Hub <https://hub.docker.com/>`__.

Mais voilà, c’est un peu la jungle. Un bon moyen de trouver des images à
jour d’un point de vue sécurité et non compromises est de ne
sélectionner que des images "Docker Certified" ou "Verified Publisher"
ou "Official Images".

Du moins on est sûr que ces images ont été à minima vérifiées par les
équipes Docker.

Pour mémoire: **Le nombre de chargement d’une image n’est pas un gage de
qualité !**

Si vous n’utilisez pas une image du type mentionné ci dessus, l’accès
facile au fichier Dockerfile est un gage de qualité et de transparence.
En tout cas, il vous sera facilement possible de regarder comment
l’image est construite et quels sont les package dockers de base et si
ces packages dockers de base sont récents et certifiés.

Pour les plateformes de type Raspberry, il faut bien vérifier que
l’image docker que vous chargez est compatible de votre plateforme. Sur
Docker Hub, vous devez aller sur l’onglet Tag de votre package et
vérifier que le champ OS/ARCH contient bien votre plateforme.

Pour un Raspberry Pi 3, 4 ou 5 sous Raspberry Pi OS 64 bits ce doit
être: ``linux/arm64``

Pour un ancien système 32 bits ce doit être: ``linux/arm/v7``

Par exemple pour les docker de ``Yacht`` et de ``Portainer`` décrits ci
après, on peut voir que les containers sont multiplateforme et
conviennent très bien pour de l’Intel ou de l’ARM.

.. _docker_security:

Considérations de sécurité
--------------------------

A propos de l’export des ports sous docker.

Par défaut lorsque vous lancez un container docker, l’option pour
exporter un port de votre docker vers votre machine est
``-p port_machine:port_container``. Si vous n’indiquez que les ports,
comme par exemple dans ``-p 80:8080`` qui exporte le port 8080 de votre
docker vers le port 80 de votre machine réelle, vous exportez vers le
port 80 de l’adresse IP 0.0.0.0 ce qui en pratique indique que vous
n’utilisez pas les règles du firewall; le port est exporté
automatiquement sur toutes les interfaces.

De ce fait, vous exposez tous les ports internes de votre système docker
à tout internet et le firewall ne bloque rien pour ces ports.

Il est donc indispensable pour une machine directement exposée sur
internet d’indiquer l’adresse du loopback en indiquant systématiquement
l’adresse IP soit ``-p 127.0.0.1:80:8080``. Ainsi les règles du firewall
sont appliquées et vous pourrez par votre configuration d’ISPconfig
n’exposer que les ports et noms de domaines nécessaires.

.. important::

   Dans tout ce qui suit nous omettrons d’utiliser cette adresse en
   127.0.0.1 . Pensez bien donc à ajouter cette adresse systématiquement
   pour un serveur présent sur le web !

.. _watchtower:

Mise à jour automatique des images
----------------------------------

Vos images docker peuvent être mises à jour automatiquement si vous les
avez installées à partir du docker hub ou de n’importe quel autre
repository compatible.

Un outil automatise cette mise à jour c’est
`watchtower <https://github.com/containrrr/watchtower>`__.

.. warning::

   Le projet ``containrrr/watchtower`` a été archivé par ses auteurs en
   décembre 2025 et n’est plus maintenu. Le fork communautaire
   `nicholas-fedor/watchtower <https://github.com/nicholas-fedor/watchtower>`__
   en assure la suite. Avec Docker 29 et suivants, l’image d’origine ne
   démarre qu’avec la variable ``DOCKER_API_VERSION=1.44`` ajoutée
   ci-dessous.

Pour l’installer, rien de plus simple:

1. Tapez:

   .. code:: bash

      docker run -d --name watchtower --restart=always -e DOCKER_API_VERSION=1.44 -v /var/run/docker.sock:/var/run/docker.sock containrrr/watchtower --cleanup --interval 86400

2. l’option cleanup effectue le ménage des images inutiles et interval
   indique en secondes le temps à attendre entre deux vérifications (ici
   24h)

3. si vous voulez vous connecter à un repository avec un login et un mot
   de passe, vous pouvez ajouter au lancement du docker les options
   suivantes:

   .. code:: bash

      -e REPO_USER=username -e REPO_PASS=password

4. Si vous désirez ne mettre à jour que certains containers, vous pouvez
   passer l’option ``--label-enable`` et ensuite désigner les container
   à mettre à jour en leur passant le label
   ``-l com.centurylinklabs.watchtower.enable=true``

5. Enfin dernière option très utile la possibilité de décider de la
   période de mise à jour à l’aide d’une expression de type cron. Comme
   exemple: ``--schedule "0 0 4 * * *"`` mettra à jour tous les jours à
   4h00 (l’expression comporte 6 champs, le premier étant les secondes).
   N’utilisez pas ``--interval`` et ``--schedule`` en même temps.

6. Enfin lorsqu’une mise à jour s’effectue vous pouvez être notifié par
   mail, slack ou d’autres outils tels que shoutrrr. Se référer à la
   `documentation <https://containrrr.dev/watchtower/notifications/>`__

.. _`_surveillance_et_redémarrage_de_container`:

Surveillance et redémarrage de container
----------------------------------------

Il peut arriver que certains container s’arrêtent brusquement suite à un
bug.

Autoheal est un outil qui redémarre ces container automatiquement en se
basant sur l’attribut healthcheck des containers.

La documentation est
`ici <https://github.com/willfarrell/docker-autoheal>`__.

Pour l’installer:

1. tapez:

   .. code:: bash

      docker run -d --name autoheal --restart=always -e AUTOHEAL_CONTAINER_LABEL=all -v /var/run/docker.sock:/var/run/docker.sock willfarrell/autoheal

2. La variable d’environnement AUTOHEAL_CONTAINER_LABEL indique que tous
   les containers seront vérifiés. Si vous souhaitez uniquement indiquer
   les container à vérifier, il vous faut ajouter pour les container
   concernés l’option ``-l autoheal=true`` et lancer autoheal avec
   ``-e AUTOHEAL_CONTAINER_LABEL=autoheal``

.. _`_installation_de_traefik`:

Installation de Traefik
=======================

Le logiciel ``Traefik`` est une technologie de Reverse Proxy qui est un
intermédiaire de communication, entre un réseau public et un réseau
privé, le nôtre par exemple. C’est sur ce réseau privé que l’on trouvera
toutes les applications qui ne sont pas accessibles depuis l’extérieur
pour des raisons de sécurité ou de découpe en microservices.

Traefik permet donc de faire de la “configuration discovery” via
plusieurs fournisseurs de services et load balancer pour HTTP et TCP. Il
offre également d’autres fonctionnalités comme le support de Let’s
Encrypt, des middlewares et la possibilité de monitorer facilement des
services.

.. _`_installation_de_traefik_2`:

Installation de Traefik
-----------------------

L’installation de Traefik est simple.

Il faut suivre les étapes suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Assurez vous tout d’abord qu’un serveur web n’est pas actif sur le
   port 80 de votre Machine. C’est Traefik qui en prendra la place et
   servira les pages nécessaires. Il vous faudra soit désactiver tout
   serveur web local (Apache, lighttpd) soit vérifier qu’il n’utilise
   pas le port 80. Traefik n’est donc pas destiné à un serveur géré par
   ISPConfig, dont Apache occupe déjà ce port.

3. Pour désactiver lighttpd ou apache2. Tapez:

   .. code:: bash

      systemctl disable --now lighttpd
      systemctl disable --now apache2

4. Ensuite installez Traefik. Tapez:

   .. code:: bash

      docker run -d --name traefik --restart=always -v /var/run/docker.sock:/var/run/docker.sock -p 80:80 -p 8080:8080 traefik:v3 --providers.docker=true --providers.docker.exposedByDefault=false --entryPoints.web.address=:80 --api.insecure=true 

   - ``--providers.docker`` permet à Traefik de découvrir les containers
     portant le label ``traefik.enable=true``. ``--api.insecure=true``
     publie le tableau de bord sur le port 8080 : si votre serveur
     Traefik est disponible sur internet, retirez cette option et
     n’exposez pas le port 8080.

.. _`_configuration_de_traefik_pour_une_utilisation_avec_pi_hole`:

Configuration de Traefik pour une utilisation avec Pi-Hole
----------------------------------------------------------

Pi-Hole (version 6) intègre son propre serveur web qui utilise le port
80 de votre machine. Il est possible d’utiliser `Pi-Hole <#pihole>`__ et
Traefik en même temps pour servir plusieurs sites web sur la même
machine.

Appliquer la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Reconfigurez Pi-Hole pour utiliser un autre port que le port 80 sur
    la machine locale. Pour cela éditez le fichier ``pihole.toml``.
    Tapez:

    .. code:: bash

       vi /etc/pihole/pihole.toml

3.  Dans la section ``[webserver]`` du fichier, remplacez la ligne
    ``port = …​`` par:

    .. code:: toml

         port = "3080o,3443os,[::]:3080o,[::]:3443os" ### CHANGED, default = "80o,443os,[::]:80o,[::]:443os"

4.  Sauvegardez et redémarrez pihole. Tapez:

    .. code:: bash

       service pihole-FTL restart

5.  Vérifiez que le frontend d’admin de pihole n’est plus accessible
    dans votre navigateur sur le port 80 mais sur le port 3080.

6.  Si Traefik a déjà été lancé avec la commande ``docker run``
    ci-dessus, supprimez ce container. Tapez: ``docker rm -f traefik``

7.  Nous allons utiliser docker compose pour lancer traefik avec sa
    configuration.

8.  Éditez un fichier de configuration ``compose.yml``. Tapez:

    .. code:: bash

       mkdir /opt/traefik
       vi /opt/traefik/compose.yml

9.  Dans ce fichier, tapez le contenu suivant:

    .. code:: yaml

       services:
         traefik:
           image: "traefik:v3"
           container_name: "traefik"
           restart: unless-stopped
           ports:
             - "80:80"
           #  - "8080:8080"
       # Note: when used in docker-compose.yml all dollar signs in the hash need to be doubled for escaping.
       # To create a user:password pair, the following command can be used:
       # echo $(htpasswd -nb admin password) | sed -e s/\\$/\\$\\$/g
           labels:
             - "traefik.enable=true"
             - "traefik.http.routers.mydashboard.rule=Host(`traefik.example.com`)" 
             - "traefik.http.routers.mydashboard.service=api@internal" 
             - "traefik.http.routers.mydashboard.middlewares=myauth" 
             - "traefik.http.middlewares.myauth.basicauth.users=admin:$$apr1$$k1J8tnlH$$/b4Y7O.gk1OO/sOhIVlrr0" 

           command:
             - --configFile=/etc/traefik/traefik.yaml
           volumes:
             - "./letsencrypt:/letsencrypt"
             - "/var/run/docker.sock:/var/run/docker.sock:ro"
           configs:
             - source: traefik-config
               target: /etc/traefik/traefik.yaml
             - source: dynamic-yml
               target: /etc/traefik/dynamic_conf.yaml
           network_mode: bridge

       configs:
         traefik-config:
           content: |
             log:
               level: ERROR
             api:
               dashboard: true 
               insecure: true 
             entryPoints:
               web:
                 address: ":80"
             providers:
               docker:
                 watch: true
                 exposedByDefault: false
               file:
                 filename: /etc/traefik/dynamic_conf.yaml
                 watch: true
         dynamic-yml:
           content: |
             http:
               routers:
                 apache:
                   rule: "Host(`example.com`)" 
                   service: apache
                   entrypoints:
                     - web

               services:
                 apache:
                   loadBalancer:
                     servers:
                       - url: "http://example.com:3080" 

    - Remplacez example.com par le nom de domaine de votre serveur.

    - Si votre serveur Traefik est directement disponible sur internet,
      il ne faut pas activer ces deux commandes pour garder une bonne
      sécurité de vos services. Le niveau de log se règle dans ce
      fichier (``DEBUG`` ou ``TRACE`` pour un dépannage) : lorsqu’un
      fichier de configuration est utilisé, Traefik ignore les autres
      options de la ligne de commande.

    - Ces trois lignes permettent d’activer une authentification lorsque
      vous accédez au dashboard. Il faudra générer un mot de passe selon
      la commande mise en commentaire (``htpasswd`` est fourni par le
      paquet ``apache2-utils``).

10. Créez une entrée DNS A pour le sous-domaine ``traefik``.

11. Relancez Traefik avec la nouvelle configuration. Tapez:

    .. code:: bash

       cd /opt/traefik
       docker compose up -d

12. Pour superviser vos routes et services Traefik, vous pouvez vous
    connecter sur ``http://traefik.example.com`` pour voir la
    configuration en cours. (example.com est à remplacer par le nom de
    votre machine).

13. Enfin pour tous les services que vous lancez avec docker, vous
    pouvez ajouter sur la ligne de commande de lancement (juste après la
    commande docker) les éléments suivants:

    .. code:: bash

       -l 'traefik.http.routers.<route>.rule=Host(`<route>.rasphome.local`)' -l "traefik.enable=true" -l "traefik.http.routers.<route>.service=<service>" -l "traefik.http.services.<service>.loadbalancer.server.port=<port>" 

    - remplacer ``<route>`` par le nom de votre container lancé (en un
      seul mot), ``<service>`` par le nom de votre service et enfin
      ``<port>`` par le numéro de port dans le container. Remplacez
      aussi ``rasphome.local`` par votre domaine local.

.. _`_upgrade_de_traefik`:

Upgrade de Traefik
------------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Portainer`` <#port_container_updt>`__ ou à l’aide de
```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour le docker de Traefik. Tapez:

   .. code:: bash

      cd /opt/traefik
      docker compose pull
      docker compose up -d

.. _`_outils_web_de_gestion_des_containers`:

Outils web de gestion des containers
====================================

.. _`_installation_de_yacht`:

Installation de Yacht
---------------------

Yacht est un outil d’administration de vos instances docker sous forme
de site web. Yacht est très facile d’utilisation mais manque de
possibilités du moins dans la version actuelle. Si vous souhaitez
administrer de façon plus avancée vos instances docker, il est conseillé
d’utiliser Portainer.

Yacht s’installe comme un conteneur docker pour simplifier son
déploiement.

.. note::

   Yacht n’évolue plus que très peu (dernière version publiée en 2023,
   une réécriture est en cours). Portainer, décrit plus loin, est une
   alternative activement maintenue.

Pour la création du site web, il faut suivre les étapes suivantes:

1.  Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
    ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

    a. Cliquez sur ``A`` et saisissez:

       - ``Hostname:`` ← Tapez ``yacht``

       - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP
         de votre serveur

    b. Cliquez sur ``Save``

2.  Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
    configurateur de sites.

    a. Lui donner le nom ``yacht``.

    b. Le faire pointer vers le web folder ``yacht``.

    c. Sélectionnez ``None`` dans ``Auto-subdomain``

    d. Activer ``let’s encrypt SSL``

    e. Activer ``PHP-FPM`` pour PHP

    f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

    g. Laisser le reste par défaut.

    h. Dans l’onglet Options:

    i. Dans la boite ``Apache Directives:`` saisir le texte suivant:

       .. code:: apache

          <Proxy *>
          Require all granted
          </Proxy>

          ProxyRequests Off
          ProxyPass /stats !
          ProxyPass /.well-known/acme-challenge !

          # yacht httpserver
          #

          SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
          ProxyPreserveHost    On

          ProxyPass / http://localhost:8061/
          ProxyPassReverse / http://localhost:8061/

          RedirectMatch ^/$ https://yacht.example.com 

       - remplacer ``example.com`` par votre nom de domaine

3.  Puis sur votre serveur, `Loguez vous comme root sur le
    serveur <#root_login>`__

4.  Tapez:

    .. code:: bash

       docker volume create yacht_data
       docker run -d -p 8061:8000 --name=yacht -v /var/run/docker.sock:/var/run/docker.sock --restart=always -v yacht_data:/config selfhostedpro/yacht

5.  Ouvrez un navigateur et pointez sur https://yacht.example.com

6.  L’utilisateur par défaut est login: ``admin@yacht.local`` et mot de
    passe: ``pass``.

7.  Une fois loggué, Cliquez sur l’utilisateur en haut à droite puis sur
    ``user``.

8.  Cliquez sur ``change password``

9.  Modifiez votre Email de login et saisissez un nouveau mot de passe.

10. Cliquez ensuite sur ``Templates`` dans la barre verticale de gauche
    puis sur ``New templates``

11. Copiez l’URL de template proposée
    (``https://raw.githubusercontent.com/SelfhostedPro/selfhosted_templates/yacht/Template/template.json``).

12. Saisissez un titre ``Yacht`` dans le champ ``Title`` puis collez
    l’URL du json dans le champ ``URL``

13. Cliquez sur Submit.

14. Allez dans ``Templates`` → ``View Templates``.

15. Cliquez sur ``Yacht``; vous avez maintenant accès à une foule de
    templates.

16. Vous pouvez maintenant administrer vos machines docker. Référez vous
    à la documentation de
    `Yacht <https://dev.yacht.sh/docs/Installation/Getting_Started>`__
    pour installer de nouvelles machines docker

.. _yacht_container_updt:

Upgrade d’un container dans Yacht
---------------------------------

Plutôt que d’effectuer des mises à jour automatiques avec Watchtower,
vous préférerez mettre à jour manuellement avec Yacht.

Appliquez la procédure suivante:

1. Ouvrez un navigateur et pointez sur https://yacht.example.com

2. Logguez vous en tant qu'\`admin\`

3. Allez dans l’onglet ``Applications``

4. Cliquez sur le bouton ``Updates``

.. _`_upgrade_de_yacht`:

Upgrade de Yacht
----------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des `containers à
l’aide de ``Portainer`` <#port_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Mettez à jour le docker de Yacht. Tapez:

   .. code:: bash

      docker pull selfhostedpro/yacht
      docker stop yacht
      docker rm yacht
      docker run -d -p 8061:8000 --name=yacht -v /var/run/docker.sock:/var/run/docker.sock --restart=always -v yacht_data:/config selfhostedpro/yacht

.. _`_installation_de_portainer`:

Installation de Portainer
-------------------------

Portainer est un outil d’administration de vos instances docker sous
forme de site web. Portainer est plus complexe à utiliser que Yacht,
mais offre cependant beaucoup plus de possibilités.

Portainer s’installe comme un conteneur docker pour simplifier son
déploiement. Portainer gère une bonne partie des éléments de docker :
conteneurs, images, volumes, réseaux, utilisateurs.

Pour la création du site web, il faut suivre les étapes suivantes:

1. Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
   ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``portainer``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``portainer``.

   b. Le faire pointer vers le web folder ``portainer``.

   c. Sélectionnez ``None`` dans ``Auto-subdomain``

   d. Activer ``let’s encrypt SSL``

   e. Activer ``PHP-FPM`` pour PHP

   f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

   g. Laisser le reste par défaut.

   h. Dans l’onglet Options:

   i. Dans la boite ``Apache Directives:`` saisir le texte suivant:

      .. code:: apache

         <Proxy *>
         Require all granted
         </Proxy>

         ProxyRequests Off
         ProxyPass /stats !
         ProxyPass /.well-known/acme-challenge !

         # portainer httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:9050/
         ProxyPassReverse / http://localhost:9050/

         RedirectMatch ^/$ https://portainer.example.com 

      - remplacer ``example.com`` par votre nom de domaine

3. Puis sur votre serveur, `Loguez vous comme root sur le
   serveur <#root_login>`__

4. Tapez:

   .. code:: bash

      docker volume create portainer_data
      docker run -d -p 9050:9000 --name=portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts 

   - le port ``9000`` est l’accès HTTP de Portainer, utilisé ici
     derrière le reverse proxy Apache. Le tag ``lts`` désigne la version
     stable à support long recommandée par Portainer.

5. Si vous utilisez traefik, il vous faut lancer docker avec la commande
   suivante:

   .. code:: bash

      docker run -d -p 9050:9000 --name=portainer --restart=always -l 'traefik.http.routers.portainer.rule=Host(`portainer.example.com`)' -l "traefik.enable=true" -l "traefik.http.routers.portainer.service=myportainersvc" -l "traefik.http.services.myportainersvc.loadbalancer.server.port=9000" -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts 

   - remplacez ``example.com`` par votre nom de domaine.

6. Ouvrez un navigateur et pointez sur https://portainer.example.com

7. Créez votre utilisateur ``admin`` avec un `mot de passe
   sécurisé <#pass_gen>`__. Faites-le dans les minutes qui suivent le
   lancement : passé ce délai, Portainer se bloque par sécurité et il
   faut redémarrer le conteneur (``docker restart portainer``).

8. Ajoutez un environnement ``Local`` (Docker)

9. Vous pouvez maintenant administrer vos machines docker. Référez vous
   à la documentation de `portainer <https://docs.portainer.io/>`__ pour
   installer de nouvelles machines docker

Portainer offre la possibilité d’installer des templates par défaut.
Vous pouvez soit garder le repository par défaut ou utiliser un autre
repository comme:
``https://raw.githubusercontent.com/Qballjos/portainer_templates/master/Template/template.json``:

1. Allez sur votre site web portainer.

2. Puis dans le menu ``Settings``

3. Dans la zone ``App Templates`` saisissez le repository de votre choix
   dans le champ ``URL``

4. Cliquez sur ``Save Settings``

5. Retournez dans le menu ``App Templates``; vos nouveaux templates sont
   maintenant affichés.

.. _port_container_updt:

Upgrade d’un container dans Portainer
-------------------------------------

Plutôt que d’effectuer des mises à jour automatiques avec Watchtower,
vous préférerez mettre à jour manuellement avec Portainer.

Appliquez la procédure suivante:

1. Ouvrez un navigateur et pointez sur https://portainer.example.com

2. Logguez vous en tant qu'\`admin\`

3. Allez dans l’onglet ``Containers``

4. Double-cliquez sur le container à mettre à jour

5. Dans le nouvel écran ``Container details`` cliquez sur l’icone
   ``recreate``

6. Sélectionnez ``Pull latest image`` et cliquez ``recreate``

.. _`_upgrade_de_portainer`:

Upgrade de Portainer
--------------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Mettez à jour le docker de Portainer. Tapez:

   .. code:: bash

      docker pull portainer/portainer-ce:lts
      docker stop portainer
      docker rm portainer
      docker run -d -p 9050:9000 --name=portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts

.. _docker_registry:

Configuration d’un repository local Docker
==========================================

L’outil Registry est un système de dépôt local pour Docker.

Si vous avez plusieurs machines utilisant docker sur votre réseau, vous
pourrez y pousser vos propres images et les déployer sur toutes vos
machines sans passer par un registre public. Pour un cache des images du
Docker Hub, utilisez plutôt le `Docker-mirror <#docker_mirror>`__ décrit
ci-après.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Créez un volume et lancez le repository. Tapez:

   .. code:: bash

      docker volume create registry
      docker run -d -p 5000:5000 --restart always --name registry --volume registry:/var/lib/registry registry:3

3. C’est fait !

4. `Loguez vous comme root sur le poste client <#root_login>`__

5. Tapez:

   .. code:: bash

      vi /etc/docker/daemon.json

6. Dans le fichier, ajoutez:

   ::

      {
        "insecure-registries" : ["docker.example.com:5000" ] 
      }

   - remplacer ``docker.example.com`` par le nom ou l’adresse ip de
     votre serveur de registre. Si vous en avez plusieurs vous devez
     tous les lister en les séparant par des virgules. Le numéro de port
     doit correspondre à celui choisi au lancement du container.

7. Sauvegardez le fichier et redémarrez le démon docker. Tapez:

   .. code:: bash

      systemctl restart docker

8. Vous pouvez maintenant pousser une image vers votre registre et la
   récupérer depuis vos autres machines. Tapez par exemple:

   .. code:: bash

      docker tag busybox docker.example.com:5000/busybox:latest
      docker push docker.example.com:5000/busybox:latest
      docker pull docker.example.com:5000/busybox:latest

.. _docker_mirror:

Configuration de Docker-mirror
==============================

L’outil Docker-mirror est un système de cache des images Docker. Il
utilise le même logiciel ``registry`` configuré en mode proxy.

Si vous avez plusieurs machines utilisant docker sur votre réseau, les
déploiements et les mises à jour seront considérablement accélérés par
l’utilisation de ce système de cache. Ce cache évitera aussi d’atteindre
la limite de téléchargements du Docker Hub.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Obtenez une configuration initiale pour le fichier de configuration
   du miroir. Tapez:

   .. code:: bash

      docker run --rm --entrypoint cat registry:3 /etc/distribution/config.yml > /etc/docker-mirror-1.yml

3. Éditez ce fichier. Tapez:

   .. code:: bash

      vi /etc/docker-mirror-1.yml

4. À la fin de ce fichier, ajoutez les lignes suivantes (le mot
   ``proxy`` doit commencer en début de ligne) :

   .. code:: yaml

      proxy:
        remoteurl: https://registry-1.docker.io

5. Démarrez ensuite le miroir. Tapez:

   .. code:: bash

      docker volume create registry-proxy1
      docker run -d --restart=always -p 5001:5000 --name docker-registry-proxy-1 -v registry-proxy1:/var/lib/registry -v /etc/docker-mirror-1.yml:/etc/distribution/config.yml registry:3

6. C’est fait !

Si vous avez plusieurs miroirs à configurer, il faut créer un proxy pour
chacun. Ainsi si vous voulez créer un miroir pour ``ghcr.io`` il vous
faudra créer un autre fichier ``/etc/docker-mirror-2.yml`` (copie du
premier) avec la deuxième adresse remote:

.. code:: yaml

   proxy:
     remoteurl: https://ghcr.io

1. Lancez le tout par:

   .. code:: bash

      docker volume create registry-proxy2
      docker run -d --restart=always -p 5002:5000 --name docker-registry-proxy-2 -v registry-proxy2:/var/lib/registry -v /etc/docker-mirror-2.yml:/etc/distribution/config.yml registry:3

Et ainsi de suite pour chaque proxy que vous voulez mettre en place.

Sur le poste client, soit passez l’option ``--registry-mirror`` lorsque
vous lancez le démon ``dockerd`` ou sinon éditez le fichier
``/etc/docker/daemon.json`` et ajoutez la clé ``registry-mirrors`` pour
rendre le changement persistant:

1. `Loguez vous comme root sur le poste client <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /etc/docker/daemon.json

3. Dans le fichier, ajoutez:

   ::

      {
        "insecure-registries" : ["docker.example.com:5001", "docker.example.com:5002" ], 
        "registry-mirrors": ["http://docker.example.com:5001"] 
      }

   - remplacer ``docker.example.com`` par le nom ou l’adresse ip de
     votre cache docker. Si vous en avez plusieurs vous devez tous les
     lister en les séparant par des virgules comme présenté dans
     l’exemple

   - la clé ``registry-mirrors`` ne s’applique qu’aux images du Docker
     Hub. Les images des autres registres (comme ``ghcr.io``) doivent
     être tirées explicitement via leur miroir, par exemple:
     ``docker pull docker.example.com:5002/mealie-recipes/mealie:latest``

4. Sauvegardez le fichier et redémarrez le démon docker. Tapez:

   .. code:: bash

      systemctl restart docker

.. _`_installation_du_registre_dimages_quay`:

Installation du registre d’images Quay
======================================

Le logiciel ``Quay`` (version open source ``Project Quay``) est un
registre d’images de conteneurs auto-hébergé. Contrairement au simple
`repository local Docker <#docker_registry>`__, il offre une interface
web, la gestion des utilisateurs, organisations et droits, des comptes
robots pour l’intégration continue et un cache des registres publics.

.. _`_prérequis`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

L’image de Quay est disponible pour ``amd64`` et ``arm64`` (voir `le
choix des images docker <#docker_images>`__). Prévoyez au minimum 2 Go
de RAM.

Quay a besoin de deux services complémentaires, lancés chacun dans un
conteneur dédié:

- **PostgreSQL** : obligatoire. Quay ne supporte pas MariaDB, la base
  gérée par ISPConfig ne peut donc pas être utilisée.

- **Redis** : obligatoire également, Quay refusant de démarrer sans lui
  (logs de build, évènements utilisateurs). Il est très léger et n’est
  pas exposé hors du réseau docker de Quay ; il n’a donc pas besoin de
  mot de passe.

.. _`_préparation_de_linstallation`:

Préparation de l’installation
-----------------------------

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. `Générez <#pass_gen>`__ un mot de passe pour la base de données et
   deux clés secrètes (``SECRET_KEY`` et ``DATABASE_SECRET_KEY``).

   .. important::

      Conservez précieusement ``DATABASE_SECRET_KEY`` : elle chiffre
      certains champs de la base. Si elle est perdue, ces données seront
      illisibles.

3. Créez les répertoires de Quay et le script qui ajoutera à la base
   l’extension ``pg_trgm`` requise par Quay. Le conteneur Quay tourne
   avec l’uid ``1001``. Tapez:

   .. code:: bash

      mkdir -p /opt/quay/{config,storage,postgres,initdb}
      chown 1001:0 /opt/quay/config /opt/quay/storage
      echo 'CREATE EXTENSION IF NOT EXISTS pg_trgm;' > /opt/quay/initdb/pg_trgm.sql

4. Éditez le fichier de configuration de Quay. Tapez:

   .. code:: bash

      vi /opt/quay/config/config.yaml

5. Collez le texte suivant:

   .. code:: yaml

      SERVER_HOSTNAME: quay.example.com 
      PREFERRED_URL_SCHEME: https
      EXTERNAL_TLS_TERMINATION: true
      SETUP_COMPLETE: true
      AUTHENTICATION_TYPE: Database
      SUPER_USERS: [admin] 
      FEATURE_USER_CREATION: true 
      CREATE_NAMESPACE_ON_PUSH: true
      FEATURE_PROXY_CACHE: true
      FEATURE_MAILING: false
      TESTING: false 
      SECRET_KEY: cle_secrete_1 
      DATABASE_SECRET_KEY: cle_secrete_2 
      DB_URI: postgresql://quayuser:mot_de_passe_db@quay-postgresql:5432/quay 
      BUILDLOGS_REDIS: {host: quay-redis, port: 6379}
      USER_EVENTS_REDIS: {host: quay-redis, port: 6379}
      DISTRIBUTED_STORAGE_CONFIG: {default: [LocalStorage, {storage_path: /datastorage/registry}]} 
      DISTRIBUTED_STORAGE_DEFAULT_LOCATIONS: []
      DISTRIBUTED_STORAGE_PREFERENCE: [default]

   - remplacer ``example.com`` par votre nom de domaine

   - compte administrateur, à créer à la première connexion

   - passez à ``false`` une fois vos comptes créés pour fermer les
     inscriptions

   - remplacez par les clés et le mot de passe générés

   - toutes les valeurs sont écrites sur une seule ligne (notation
     ``{}`` et ``[]``) : le fichier ne dépend pas de l’indentation, qui
     se perd souvent lors d’un copier-coller depuis le PDF. Si Quay
     affiche au démarrage
     ``DISTRIBUTED_STORAGE_CONFIG must contain at least one storage location``,
     c’est que cette ligne a été coupée ou mal indentée.

   - sans cette ligne, Quay démarre en mode test (message
     ``Detected TESTING: true on startup``) et désactive certaines
     fonctions comme l’envoi de mails

6. Protégez le fichier. Tapez:

   .. code:: bash

      chown 1001:0 /opt/quay/config/config.yaml
      chmod 640 /opt/quay/config/config.yaml

Lancez ensuite Quay au choix avec ``docker`` ou avec ``docker compose``.

.. _`_lancement_de_quay_avec_docker`:

Lancement de Quay avec docker
-----------------------------

1. Créez le réseau dédié et lancez les trois conteneurs. Tapez:

   .. code:: bash

      docker network create quay
      docker run -d --name quay-postgresql --restart=always --network quay \
        -e POSTGRES_USER=quayuser -e POSTGRES_PASSWORD=mot_de_passe_db -e POSTGRES_DB=quay \
        -v /opt/quay/postgres:/var/lib/postgresql/data \
        -v /opt/quay/initdb:/docker-entrypoint-initdb.d:ro \
        postgres:15
      docker run -d --name quay-redis --restart=always --network quay redis:7
      docker run -d --name quay --restart=always --network quay \
        -p 127.0.0.1:8095:8080 \
        -v /opt/quay/config:/conf/stack -v /opt/quay/storage:/datastorage \
        -l com.centurylinklabs.watchtower.enable=false \
        quay.io/projectquay/quay:3.18.3

   Remplacez ``mot_de_passe_db`` par le mot de passe généré. Les autres
   options sont expliquées dans la variante ``docker compose``
   ci-dessous.

.. _`_lancement_de_quay_avec_docker_compose`:

Lancement de Quay avec docker compose
-------------------------------------

1. Créez le fichier ``docker-compose.yml``. Tapez:

   .. code:: bash

      vi /opt/quay/docker-compose.yml

2. Collez le texte suivant:

   .. code:: yaml

      services:
        quay-postgresql:
          image: postgres:15
          container_name: quay-postgresql
          restart: always
          environment:
            - POSTGRES_USER=quayuser
            - POSTGRES_PASSWORD=mot_de_passe_db 
            - POSTGRES_DB=quay
          volumes:
            - ./postgres:/var/lib/postgresql/data
            - ./initdb:/docker-entrypoint-initdb.d:ro 
        quay-redis:
          image: redis:7
          container_name: quay-redis
          restart: always
        quay:
          image: quay.io/projectquay/quay:3.18.3 
          container_name: quay
          restart: always
          depends_on:
            - quay-postgresql
            - quay-redis
          ports:
            - "127.0.0.1:8095:8080" 
          volumes:
            - ./config:/conf/stack
            - ./storage:/datastorage
          labels:
            - com.centurylinklabs.watchtower.enable=false 

   - remplacez par le mot de passe généré

   - le script ``pg_trgm.sql`` est exécuté à la création de la base

   - dernière version de la branche 3.x au moment de l’écriture (la
     version majeure 5.0.0 vient de sortir : lisez ses notes de version
     avant de l’adopter); voir https://github.com/quay/quay/releases.
     Les tags d’image récents n’ont plus de préfixe ``v``. Utilisez une
     version précise plutôt que ``latest``.

   - voir les `considérations de sécurité <#docker_security>`__ sur
     l’export des ports

   - exclut Quay de la `mise à jour automatique <#watchtower>`__ :
     chaque version peut migrer le schéma de la base et doit être mise à
     jour manuellement

3. Lancez Quay. Tapez:

   .. code:: bash

      cd /opt/quay
      docker compose up -d

.. _`_vérification_du_démarrage`:

Vérification du démarrage
-------------------------

Le premier démarrage crée le schéma de la base et prend une à deux
minutes. Suivez-le avec ``docker logs -f quay``, puis vérifiez que
``curl -s http://localhost:8095/health/instance`` renvoie
``"status_code": 200``.

À chaque démarrage, la page d’accueil s’affiche avant que l’application
soit prête : tant que le processus ``gunicorn-web`` n’a pas fini de se
charger (jusqu’à une minute), le site indique
``temporarily unavailable`` et les logs montrent
``connect() to unix:/tmp/gunicorn_web.sock failed``. Attendez que les
logs affichent
``Setting database host to quay-postgresql for worker gunicorn-web``,
puis rechargez la page. Les messages ``setpriority(-10) failed`` de
nginx et ``AssertionError`` de gevent sont sans conséquence.

.. _`_création_du_site_web_de_quay`:

Création du site web de Quay
----------------------------

Avec ISPConfig :

1. Créez l’enregistrement DNS ``A`` ``quay`` dans votre zone.

2. Créez un `sub-domain (vhost) <#subdomain-site>`__ nommé ``quay``, en
   utilisant le modèle de directives Apache pour un site en HTTP avec le
   port ``8095``.

3. Ajoutez ces lignes aux directives Apache pour transmettre le
   protocole à Quay et autoriser le ``push`` d’images volumineuses:

   .. code:: apache

      RequestHeader set X-Forwarded-Proto "https"
      LimitRequestBody 0
      ProxyTimeout 900

Avec Traefik (sans ISPConfig, sur un Raspberry Pi par exemple) :

1. Dans ``config.yaml``, mettez ``PREFERRED_URL_SCHEME: http``,
   ``EXTERNAL_TLS_TERMINATION: false`` et
   ``SERVER_HOSTNAME: quay.rasphome.local``.

2. Exportez le port de Quay sur toutes les interfaces (``8095:8080`` au
   lieu de ``127.0.0.1:8095:8080``) pour que Traefik puisse le joindre,
   puis recréez le conteneur ``quay``.

3. Ajoutez un routeur :literal:`Host(\`quay.rasphome.local\`)` vers
   ``http://<ip_du_serveur>:8095`` dans la configuration dynamique de
   Traefik, comme pour le routeur ``apache`` du chapitre consacré à
   Traefik, et créez l’entrée DNS locale correspondante.

4. Le registre étant en HTTP, déclarez ``quay.rasphome.local`` dans les
   ``insecure-registries`` de chaque poste client, comme décrit pour le
   `Docker-mirror <#docker_mirror>`__.

.. warning::

   En HTTP, les mots de passe circulent en clair : réservez cette
   configuration à un réseau local de confiance.

.. _`_utilisation_de_quay`:

Utilisation de Quay
-------------------

1. Pointez votre navigateur sur votre site ``quay``, cliquez sur
   ``Create Account`` et créez le compte ``admin`` déclaré dans
   ``SUPER_USERS``. Il a accès au ``Super User Admin Panel``.

2. Sur un poste client, connectez-vous et poussez une image. Tapez par
   exemple:

   .. code:: bash

      docker login quay.example.com
      docker tag busybox quay.example.com/admin/busybox:latest
      docker push quay.example.com/admin/busybox:latest

3. Le dépôt est créé automatiquement (privé) au premier ``push``. Pour
   l’intégration continue, utilisez plutôt un ``Robot Account`` de
   l’organisation.

4. Quay peut aussi servir de cache de Docker Hub, en alternative au
   `Docker-mirror <#docker_mirror>`__ : créez une organisation (par
   exemple ``dockerhub``), renseignez ``docker.io`` dans ``Settings`` →
   ``Proxy Cache configuration``, puis utilisez
   ``docker pull quay.example.com/dockerhub/library/nginx:latest``.

.. _`_sauvegarde_de_quay`:

Sauvegarde de Quay
------------------

Sauvegardez le répertoire ``/opt/quay`` avec `BorgBackup <#borg>`__,
après en avoir extrait un dump cohérent de la base. Tapez:

.. code:: bash

   docker exec quay-postgresql pg_dump -U quayuser -d quay -Fc > /opt/quay/quay_db.dump

.. _`_upgrade_de_quay`:

Upgrade de Quay
---------------

Consultez les notes de version sur https://github.com/quay/quay/releases
et faites une sauvegarde. Puis :

- avec docker : tapez
  ``docker pull quay.io/projectquay/quay:<version>``,
  ``docker rm -f quay`` et relancez la commande ``docker run`` du
  conteneur ``quay`` avec la nouvelle version;

- avec docker compose : modifiez la version de l’image ``quay`` dans
  ``/opt/quay/docker-compose.yml`` puis tapez
  ``docker compose pull && docker compose up -d`` dans ``/opt/quay``.

Suivez la migration de la base avec ``docker logs -f quay``.

.. _`_installation_de_statping`:

Installation de Statping
========================

Statping récupérera automatiquement l’état de vos applications web et
générera une belle page d’état avec des tonnes de fonctionnalités pour
vous permettre de construire une page d’état encore plus détaillée.
Statping est muni d’une appli smartphone qui vous permettra de consulter
les statuts de votre site.

Des alertes peuvent être envoyées par mail, SMS ou autre.

.. warning::

   Le projet ``statping/statping`` n’est plus maintenu (dernière version
   en 2020). Son fork
   `Statping-ng <https://github.com/statping-ng/statping-ng>`__ est
   compatible mais peu actif ; `Uptime
   Kuma <https://github.com/louislam/uptime-kuma>`__ est une alternative
   activement maintenue.

.. _`_prérequis_2`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

.. _`_installation_du_serveur_statping`:

Installation du serveur Statping
--------------------------------

Nous allons installer Statping à partir de son container Docker.

Ouvrez un terminal et suivez la procédure:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Créez le docker de Statping. Tapez:

   .. code:: bash

      docker volume create statping_data
      docker run -d --name=statping -p 8035:8080 -v statping_data:/app --restart always statping/statping

.. _`_création_du_site_web_de_statping`:

Création du site web de statping
--------------------------------

Appliquez la procédure suivante:

1. Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
   ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``statping``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``statping``.

   b. Le faire pointer vers le web folder ``statping``.

   c. Sélectionnez ``None`` dans ``Auto-subdomain``

   d. Activer ``let’s encrypt SSL``

   e. Activer ``PHP-FPM`` pour PHP

   f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

   g. Laisser le reste par défaut.

   h. Dans l’onglet Options:

   i. Dans la boite ``Apache Directives:`` saisir le texte suivant:

      .. code:: apache

         <Proxy *>
         Require all granted
         </Proxy>

         ProxyRequests Off
         ProxyPass /stats !
         ProxyPass /.well-known/acme-challenge !

         # statping httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:8035/
         ProxyPassReverse / http://localhost:8035/

         RedirectMatch ^/$ https://statping.example.com 

      - remplacer ``example.com`` par votre nom de domaine

.. _`_configuration_du_site_statping`:

Configuration du site statping
------------------------------

Votre site web ``statping`` est installé et opérationnel.

1. Pointez votre navigateur sur votre site web ``statping``

2. Une page de configuration apparaît. Saisissez:

   a. ``Language`` → ``French``

   b. ``Connexion à la Base`` → ``Sqlite``

   c. ``Nom de la page d’état`` → ``Statut des serveurs``

   d. ``Description`` → ``Monitoring de l’état de tous les serveurs``

   e. ``Domaine`` → ``https://statping.example.com`` mettre le nom de
      votre domaine à la place de example.com

   f. ``Nom d’utilisateur`` → ``admin``

   g. ``mot de passe`` et ``confirmer le`` → Saisissez `un mot de passe
      généré <#pass_gen>`__

   h. ``Email`` → saisissez votre email

   i. Cliquez sur ``enregistrer``. Vous avez alors accès à la page
      principale de ``Statping``

3. Allez sur le ``dashboard`` et logguez vous.

4. Vous pouvez alors configurer statping. Pour la documentation allez
   sur https://github.com/statping/statping/wiki

.. _`_upgrade_de_statping`:

Upgrade de Statping
-------------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Portainer`` <#port_container_updt>`__ ou à l’aide de
```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour le docker de Statping. Tapez:

   .. code:: bash

      docker pull statping/statping:latest
      docker stop statping
      docker rm statping
      docker run -d --name=statping -p 8035:8080 -v statping_data:/app --restart always statping/statping

.. _borg:

Installation du système de backup BorgBackup
============================================

BorgBackup est un système de backup simple mais offrant des
fonctionnalités avancées telles que le backup incrémental, la
déduplication de données, la compression, l’authentification,
l’encryption.

Borg backup est un système de backup offsite. Cela signifie que vous
devez avoir accès à un espace de stockage sur un autre site pour
effectuer cette sauvegarde.

BorgBackup 1.4 (la version fournie par Debian 13) n’utilise pas de
mécanisme de type RClone et il n’est donc pas possible de sauvegarder
sur google drive ou autres espaces partagés.

.. note::

   Debian 13 propose aussi le paquet ``borgbackup2``, qui contient une
   version bêta de BorgBackup 2. Cette version a une syntaxe de
   commandes différente et un format de dépôt incompatible avec la
   version 1.4. Ce chapitre utilise uniquement le paquet ``borgbackup``
   (version 1.4) : installez la même version sur les deux serveurs.

.. _`_introduction`:

Introduction
------------

BorgBackup permet de stocker des backups sur un serveur distant. Nous
nommerons le serveur sur lequel les sauvegardes seront stockées :
serveur de stockage et identifié par <storing_srv>. Nous nommerons le
serveur qu’il faut sauvegarder: serveur sauvegardé et identifié par
<example.com>

.. _`_installation_du_serveur_de_stockage`:

Installation du serveur de stockage
-----------------------------------

Il est préférable pour des questions de sécurité de créer un compte
utilisateur spécifique.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur <storing_srv>. <#root_login>`__

2.  Tapez:

    .. code:: bash

       apt install borgbackup

3.  `Générez un mot de passe long <#pass_gen>`__

    .. important::

       Sauvegardez précieusement ce mot de passe. Il vous sera
       indispensable pour récupérer vos backup après un crash du
       serveur. Sans celui-ci, impossible de récupérer votre
       installation !

4.  Créez un compte utilisateur. Tapez:

    .. code:: bash

       adduser borgbackup

5.  Copiez-collez le mot de passe généré lorsqu’il est demandé

6.  Loguez vous comme ``borgbackup``. Tapez:

    .. code:: bash

       su - borgbackup

7.  Créez un répertoire ``~/.ssh`` s’il n’existe pas. Tapez :

    .. code:: bash

       mkdir -p $HOME/.ssh
       chmod 700 ~/.ssh

8.  Allez dans le répertoire. Tapez :

    .. code:: bash

       cd ~/.ssh

9.  Générez vos clés. Tapez :

    .. code:: bash

       ssh-keygen -t ed25519

10. Un ensemble de questions apparaît. Si un texte vous explique que le
    fichier existe déjà, arrêtez la procédure. Cela signifie que vous
    avez déjà créé une clé et que vous risquez de perdre la connexion à
    d’autres serveurs si vous en générez une nouvelle. Sinon, appuyez
    sur Entrée à chaque fois pour accepter les valeurs par défaut.

11. Créez maintenant le répertoire pour recevoir les sauvegardes

    .. code:: bash

       cd
       mkdir borgbackup
       chmod 700 borgbackup

.. _`_installation_sur_le_serveur_sauvegardé`:

Installation sur le serveur sauvegardé
--------------------------------------

Suivez la procédure suivante:

1.  `Loguez vous comme root sur <example.com>. <#root_login>`__

2.  Tapez:

    .. code:: bash

       apt install borgbackup

3.  Si root n’a pas encore de clé SSH (aucun fichier
    ``~/.ssh/id_*.pub``), générez-en une en tapant
    ``ssh-keygen -t ed25519`` et en appuyant sur Entrée à chaque
    question.

4.  Copiez la clé publique de root sur le <storing_srv>. Tapez:

    .. code:: bash

       ssh-copy-id -i ~/.ssh/id_ed25519.pub borgbackup@<storing_srv> 

    - si votre clé existante est d’un autre type, adaptez le nom du
      fichier (par exemple ``id_rsa.pub``).

5.  Coller le mot de passe généré plus haut lorsqu’il est demandé

6.  Affichez votre adresse IP publique. Tapez:

    .. code:: bash

       wget -qO- http://ipecho.net/plain; echo

7.  Faites un essai de connexion en tapant:

    .. code:: bash

       ssh borgbackup@<storing_srv>

8.  Aucun mot de passe ne doit être demandé et vous devez être connecté
    en tant que borgbackup sur le <storing_srv>

9.  Si vous êtes très attaché à la sécurité, vous pouvez restreindre
    l’accès au seul serveur <example.com>. Tapez sur la ligne de
    commande du <storing_srv> :

    .. code:: bash

       vi ~/.ssh/authorized_keys

10. Ajoutez au début de la ligne contenant la clé de root de
    <example.com> (elle se termine par ``root@<example.com>``) le texte
    suivant :

    ::

       from="SERVERIPADDRESS",command="borg serve --restrict-to-path /home/borgbackup/borgbackup/",no-pty,no-agent-forwarding,no-port-forwarding,no-X11-forwarding,no-user-rc 

    - remplacez SERVERIPADDRESS par l’adresse IP affichée plus tôt.

11. Laissez bien un espace entre ``no-user-rc`` et le type de clé qui
    suit (``ssh-ed25519`` ou ``ssh-rsa``). Le tout doit tenir sur une
    seule ligne.

12. Déconnectez vous en tapant :

    .. code:: bash

       exit

13. De retour sur le serveur <example.com>

14. `Créez un mot de passe pour le dépôt borg backup <#pass_gen>`__.

    .. important::

       Sauvegardez précieusement ce mot de passe. Il vous sera
       indispensable pour récupérer vos backup après un crash du
       serveur. Sans celui-ci, impossible de récupérer votre
       installation !

15. Puis tapez:

    .. code:: bash

       export BORG_PASSPHRASE='mot_passe' 

    - mot_passe doit être remplacé par celui généré plus haut

16. Initialisez le dépôt borg. Tapez:

    .. code:: bash

       borg init -e repokey-blake2 borgbackup@<storing_srv>:/home/borgbackup/borgbackup/

17. Tout est maintenant prêt pour faire un backup

18. Avec le mode ``repokey``, une clé de chiffrement est stockée dans le
    dépôt de backup. Il est conseillé de la sauvegarder. Pour cela,
    tapez:

    .. code:: bash

       borg key export borgbackup@<storing_srv>:/home/borgbackup/borgbackup/

19. Notez bien la clé affichée, qui sert à déchiffrer le dépôt, dans un
    endroit sécurisé (hors des deux serveurs).

.. _`_effectuer_un_backup`:

Effectuer un backup
-------------------

Nous allons créer tout d’abord un script de backup pour sauvegarder tout
le serveur sauf les répertoires système:

1. `Loguez vous comme root sur <example.com>. <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /usr/local/bin/borgbackup.sh

3. Insèrez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      export BORG_PASSPHRASE='mot_passe' 
      cd / && /usr/bin/borg create --stats --progress --compress zstd borgbackup@<storing_srv>:/home/borgbackup/borgbackup/::`hostname`-`date +%Y-%m-%d-%H-%M-%S` ./ --exclude=dev --exclude=proc --exclude=run --exclude=root/.cache/ --exclude=mnt/borgbackup --exclude=sys --exclude=swapfile --exclude=tmp && cd 

   - mot_passe doit être remplacé par celui généré plus haut

   - en fonction de la puissance de votre machine, vous pouvez remplacer
     l’algorithme de compression zstd par un algorithme lz4 (rapide) ou
     lzma (très lent mais performant en taille).

4. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borgbackup.sh

5. vous pouvez maintenant effectuer une première sauvegarde en tapant:

   .. code:: bash

      /usr/local/bin/borgbackup.sh

.. _`_lister_les_backups`:

Lister les backups
------------------

Nous allons créer un script de listage :

1. `Loguez vous comme root sur <example.com>. <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /usr/local/bin/borglist.sh

3. Insèrez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      export BORG_PASSPHRASE='mot_passe' 
      /usr/bin/borg list -v borgbackup@<storing_srv>:/home/borgbackup/borgbackup/

   - mot_passe doit être remplacé par celui généré plus haut.

4. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borglist.sh

5. vous pouvez maintenant lister vos backup en tapant:

   .. code:: bash

      /usr/local/bin/borglist.sh

.. _`_obtenir_les_infos_sur_un_backup`:

Obtenir les infos sur un backup
-------------------------------

Nous allons créer un script d’information :

1. `Loguez vous comme root sur <example.com>. <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /usr/local/bin/borginfo.sh

3. Insèrez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      export BORG_PASSPHRASE='mot_passe' 
      /usr/bin/borg info --progress borgbackup@<storing_srv>:/home/borgbackup/borgbackup/::$1

   - mot_passe doit être remplacé par celui généré plus haut.

4. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borginfo.sh

5. vous pouvez maintenant afficher les informations d’un backup en
   tapant:

   .. code:: bash

      /usr/local/bin/borginfo.sh <nom_de_sauvegarde> 

   - le nom de sauvegarde est récupéré en utilisant la commande
     borglist.sh

.. _`_vérifier_un_backup`:

Vérifier un backup
------------------

Nous allons créer un script de vérification :

1. `Loguez vous comme root sur <example.com>. <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /usr/local/bin/borgcheck.sh

3. Insèrez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      export BORG_PASSPHRASE='mot_passe' 
      /usr/bin/borg check --progress borgbackup@<storing_srv>:/home/borgbackup/borgbackup/::$1

   - mot_passe doit être remplacé par celui généré plus haut.

4. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borgcheck.sh

5. vous pouvez maintenant vérifier un de vos backup en tapant:

   .. code:: bash

      /usr/local/bin/borgcheck.sh <nom_de_sauvegarde> 

   - le nom de sauvegarde est récupéré en utilisant la commande
     borglist.sh

.. _`_restaurer_un_backup`:

Restaurer un backup
-------------------

Nous allons créer un script de montage sous forme de système de fichier
:

1. `Loguez vous comme root sur <example.com>. <#root_login>`__

2. Tapez:

   .. code:: bash

      vi /usr/local/bin/borgmount.sh

3. Insérez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      mkdir -p /mnt/borgbackup
      export BORG_PASSPHRASE='mot_passe' 
      /usr/bin/borg mount borgbackup@<storing_srv>:/home/borgbackup/borgbackup/ /mnt/borgbackup

   - mot_passe doit être remplacé par celui généré plus haut.

4. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borgmount.sh

5. vous pouvez maintenant monter vos backups et effectuer des opérations
   de fichiers. Tapez:

   .. code:: bash

      /usr/local/bin/borgmount.sh

   Chaque sauvegarde apparaît comme un sous-répertoire de
   ``/mnt/borgbackup`` : copiez-en les fichiers à restaurer avec ``cp``
   ou ``rsync``. Le montage nécessite les paquets ``fuse3`` et
   ``python3-pyfuse3``, normalement installés avec ``borgbackup``.

6. Pour créer un script pour démonter les backups. Tapez:

   .. code:: bash

      vi /usr/local/bin/borgumount.sh

7. Insérez dans le fichier le texte suivant:

   .. code:: bash

      #!/bin/sh
      /usr/bin/borg umount /mnt/borgbackup
      rmdir /mnt/borgbackup

8. changez les permissions du script. Tapez:

   .. code:: bash

      chmod 700 /usr/local/bin/borgumount.sh

9. vous pouvez maintenant demonter vos backups. Tapez:

   .. code:: bash

      /usr/local/bin/borgumount.sh

.. _`_supprimer_vos_vieux_backups`:

Supprimer vos vieux backups
---------------------------

Nous allons créer un script de ménage des backups :

1.  `Loguez vous comme root sur <example.com>. <#root_login>`__

2.  Tapez:

    .. code:: bash

       vi /usr/local/bin/borgprune.sh

3.  Insèrez dans le fichier le texte suivant:

    .. code:: bash

       #!/bin/sh

       # Nettoyage des anciens backups
       # On conserve
       # - une archive par jour les 7 derniers jours,
       # - une archive par semaine pour les 4 dernières semaines,
       # - une archive par mois pour les 12 derniers mois.


       export BORG_PASSPHRASE='mot_passe' 
       /usr/bin/borg prune --stats --progress borgbackup@<storing_srv>:/home/borgbackup/borgbackup/ --glob-archives "`hostname`-*" --keep-daily=7 --keep-weekly=4 --keep-monthly=12 

    - mot_passe doit être remplacé par celui généré plus haut.

    - Le nettoyage des sauvegardes va conserver 7 sauvegardes
      journalières, 4 à la semaine et 12 au mois. Seules les archives de
      ce serveur (dont le nom commence par son nom d’hôte) sont
      concernées.

4.  changez les permissions du script. Tapez:

    .. code:: bash

       chmod 700 /usr/local/bin/borgprune.sh

5.  vous pouvez maintenant effectuer du ménage:

    .. code:: bash

       /usr/local/bin/borgprune.sh

6.  Pour récupèrer l’espace libéré par la suppression des sauvegardes
    inutiles, créez le script suivant:

    .. code:: bash

       vi /usr/local/bin/borgcompact.sh

7.  Insèrez dans le fichier le texte suivant:

    .. code:: bash

       #!/bin/sh

       export BORG_PASSPHRASE='mot_passe' 
       /usr/bin/borg compact --progress  borgbackup@<storing_srv>:/home/borgbackup/borgbackup/

    - mot_passe doit être remplacé par celui généré plus haut.

8.  changez les permissions du script. Tapez:

    .. code:: bash

       chmod 700 /usr/local/bin/borgcompact.sh

9.  vous pouvez maintenant effectuer du ménage:

    .. code:: bash

       /usr/local/bin/borgcompact.sh

    === Automatisez votre sauvegarde

10. Pour créer un script automatisé de backup. Tapez:

    .. code:: bash

       mkdir -p /var/log/borg
       vi /usr/local/bin/borgcron.sh

11. Insérez dans le fichier le texte suivant:

    .. code:: bash

       #!/bin/sh
       #
       # Script de sauvegarde.
       #

       set -e

       LOG_PATH=/var/log/borg/cron.log

       /usr/local/bin/borgbackup.sh >> ${LOG_PATH} 2>&1
       /usr/local/bin/borgprune.sh >> ${LOG_PATH} 2>&1
       /usr/local/bin/borgcompact.sh >> ${LOG_PATH} 2>&1

12. changez les permissions du script. Tapez:

    .. code:: bash

       chmod 700 /usr/local/bin/borgcron.sh

13. vous pouvez ensuite planifier votre backup à 1h du matin. Tapez:

    .. code:: bash

       crontab -e

14. Insérez ensuite le texte suivant:

    ::

       # Backup via Borg to backup server
       00 01 * * * /usr/local/bin/borgcron.sh

.. _`_restauration_durgence`:

Restauration d’urgence.
-----------------------

En cas de crash du serveur, l’intérêt du backup offsite est de pouvoir
remonter la dernière sauvegarde sans souci. Pour cela il faut avoir un
moyen de booter le serveur dans un mode rescue (boot du VPS en mode
rescue, utilisation d’un clé USB bootable, boot réseau ou autre moyen).

On suppose dans ce qu’il suit que vous avez booté sur un linux de type
debian ou ubuntu dont la version n’est pas la toute dernière et dans
laquelle borg-backup n’est pas obligatoirement présent du moins dans un
version suffisamment récente.

1.  loguez vous root sur votre serveur. A noter que, comme vous êtes en
    mode rescue, l’accès au mode est indiqué par votre hébergeur ou, si
    vous avez booté sur une clé USB en local, l’accès root s’effectue
    souvent avec une commande ``sudo bash``

2.  Montez votre partition racine. Sur un VPS, la partition est souvent
    déjà montée dans le répertoire /mnt. Sur un PC c’est souvent
    /dev/sda1. Sur un Raspberry Pi avec Raspberry Pi OS cette partition
    est /dev/mmcblk0p2. La commande ``lsblk`` liste les partitions
    disponibles. Tapez la commande:

    .. code:: bash

       mkdir -p /mnt/root
       mount /dev/mmcblk0p2 /mnt/root 

    - remplacez ``/dev/mmcblk0p2`` par le nom de votre partition racine

3.  Installez borgbackup en version 1.4. Si le système de secours est
    une Debian 13 ou plus récente, tapez simplement
    ``apt install borgbackup``. Sinon, le plus simple est de télécharger
    le binaire autonome officiel depuis la `page des versions de
    BorgBackup <https://github.com/borgbackup/borg/releases>`__. Tapez:

    .. code:: bash

       wget -O /usr/local/bin/borg https://github.com/borgbackup/borg/releases/download/1.4.5/borg-linux-glibc231-x86_64 
       chmod 755 /usr/local/bin/borg
       borg --version

    - 1.4.5 est la dernière version stable de la branche 1.4 au moment
      de l’écriture. Ce binaire fonctionne sur un système x86_64 dont la
      glibc est en version 2.31 ou plus. Pour un Raspberry Pi 64 bits,
      choisissez le fichier ``borg-linux-glibc235-arm64-gh`` (glibc 2.35
      minimum).

4.  Munissez vous du mot de passe <mot_passe> des archives borg et
    tapez:

    .. code:: bash

       mkdir -p /mnt/borgbackup
       export BORG_PASSPHRASE='mot_passe' 
       borg list borgbackup@<storing_srv>:/home/borgbackup/borgbackup/

    - remplacez mot_passe par votre mot de passe de borg

5.  tapez le mot de passe du compte borgbackup.

6.  la liste des sauvegardes est affichée à l’écran.

7.  Choisissez l’archive qui vous convient et tapez:

    .. code:: bash

       cd /mnt/root
       borg extract --list borgbackup@<storing_srv>:/home/borgbackup/borgbackup/::<votre_archive>

8.  tapez le mot de passe du compte borgbackup.

9.  la restauration s’effectue et peut prendre des heures ! soyez
    patient.

10. il peut être nécessaire de réinstaller le bootloader (non utile sur
    VPS ou raspberry). Tapez:

    .. code:: bash

       cd /mnt/root
       chroot . bash
       mkdir -p dev proc run sys tmp
       mount -t devtmpfs dev /dev
       mount -t proc proc /proc
       mount -t sysfs sys /sys
       grub-install /dev/sda 
       update-grub
       umount /sys
       umount /proc
       umount /dev
       sync
       exit

    - tapez ici le nom de device de votre disque de boot

11. Créez votre fichier de swap en suivant `la
    procédure <#swap_create>`__. Attention le fichier de swap doit être
    installé dans ``/mnt/root/swapfile``

12. vous pouvez maintenant rebooter votre machine en mode normal.

13. une autre façon de remonter la sauvegarde est d’extraire un fichier
    tar.xz directement du serveur de stockage et de transférer cette
    archive sur la machine en mode rescue puis de la décompresser. La
    commande de génération d’archive, à taper sur une machine ayant
    accès au dépôt et connaissant son mot de passe, est:

    .. code:: bash

       borg export-tar --list borgbackup@<storing_srv>:/home/borgbackup/borgbackup/::<votre_archive> restore.tar.xz

.. _`_installation_de_borgweb`:

Installation de Borgweb
-----------------------

Borgweb existe en version officielle. Cette version n’a pas trop
d’intérêt pour nous étant donné qu’elle n’interroge pas le serveur de
stockage pour obtenir les informations des backups réalisés. Il existe
un clone de repository qui implémente une fonctionnalité qui liste tous
les backups effectués sur le serveur de stockage.

.. warning::

   Borgweb n’est plus maintenu : le dépôt officiel n’a plus évolué
   depuis janvier 2024 et le clone utilisé ici depuis février 2025.
   Cette installation est optionnelle et n’a pas été revalidée sur
   Debian 13.

Suivez la procédure suivante sur le serveur de stockage:

1.  `Loguez vous comme root sur <storing_srv>. <#root_login>`__

2.  Installez l’environnement virtuel python3, git et NPM. Tapez:

    .. code:: bash

       apt install python3-venv git npm

3.  Installer le logiciel dans le répertoire ``/var/lib/borgweb``.
    Tapez:

    .. code:: bash

       mkdir -p /var/lib/borgweb
       cd /var/lib/borgweb
       git clone https://github.com/vche/borgweb.git

4.  Dans la version testée, le fichier ``README.rst`` est utilisé par
    l’installeur mais plus présent dans le repo. Tapez:

    .. code:: bash

       cd borgweb
       touch README.rst

5.  Lancez l’installation. Depuis Debian 12, ``pip`` refuse d’installer
    des paquets dans le python du système : l’installation se fait donc
    dans un environnement virtuel ``/var/lib/borgweb/venv``. Tapez:

    .. code:: bash

       python3 -m venv /var/lib/borgweb/venv
       /var/lib/borgweb/venv/bin/pip install -e .
       cd js
       npm install

6.  Editez la configuration. Comme la variable d’environnement
    ``BORG_CONFIG`` semble n’avoir aucun effet, éditez directement le
    fichier de configuration du repository. Tapez:

    .. code:: bash

       cd /var/lib/borgweb/borgweb/borgweb
       vi config.py

7.  Mettez ce texte dans le fichier édité:

    .. code:: python

       class Config(object):
           """This is the basic configuration class for BorgWeb."""

           #: builtin web server configuration
           HOST = '127.0.0.1'  # use 0.0.0.0 to bind to all interfaces
           PORT = 5000  # ports < 1024 need root
           DEBUG=False

           #: borg / borgweb configuration
           LOG_DIR = '/var/log/borg'
           BORG_PATH="/usr/bin/borg"

           # Repo status cache configuration. TTL in secs
           STATUS_CACHE_TTL=43200
           STATUS_CACHE_PATH="/tmp/borgweb.cache"

           BACKUP_REPOS = {
               # Repo  name
               "example.com": { 
                   # Repo absolute path
                   "repo_path": "/home/borgbackup/borgbackup",

                   # Repo logs absolute path, or relative to the main LOG_DIR
                   "log_path": "/var/log/borg/",

                   # Repo password
                   "repo_pwd": "your_password", 

                   # Command/script to run to manually start a backup.
                   # If left empty or not specified, the backup won't be
                   # manually runnable
                   "script": "script",

                   # Filled with discovered backups in the repo
                   "backups": []
               }
           }

    - Insérez ici le mot de passe du dépôt Borg Backup

    - Mettez ici le nom de votre domaine sauvegardé

8.  Créez un service ``systemd``. Editez le fichier de service. Tapez:

    .. code:: bash

       vi /etc/systemd/system/borgweb.service

9.  Insérez dans le fichier le texte suivant:

    ::

       [Unit]
       Description=Borgweb Daemon
       After=syslog.target network.target

       [Service]
       WorkingDirectory=/var/lib/borgweb
       User=root
       Group=root
       UMask=0002
       Restart=on-failure
       RestartSec=5
       Type=simple
       ExecStart=/var/lib/borgweb/venv/bin/borgweb
       KillSignal=SIGINT
       TimeoutStopSec=20
       SyslogIdentifier=borgweb

       [Install]
       WantedBy=multi-user.target

10. Rechargez la base de systemd. Tapez:

    .. code:: bash

       systemctl daemon-reload

11. Activez et démarrez ``borgweb``. Tapez:

    .. code:: bash

       systemctl enable borgweb.service
       systemctl start borgweb.service

.. _`_création_du_site_web_de_borgweb`:

Création du site web de Borgweb
-------------------------------

Appliquez les opérations suivantes dans ISPConfig de votre serveur de
stockage <storing_srv>:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``borgweb``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``borgweb``.

   b. Le faire pointer vers le web folder ``borgweb``.

   c. Sélectionnez ``None`` dans ``Auto-subdomain``

   d. Activer ``let’s encrypt SSL``

   e. Activer ``PHP-FPM`` pour PHP

   f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

   g. Laisser le reste par défaut.

   h. Dans l’onglet Options:

   i. Dans la boite ``Apache Directives:`` saisir le texte suivant:

      .. code:: apache

         <Proxy *>
         Require all granted
         </Proxy>

         # borgweb httpserver
         #

         <Location />
             AuthUserFile /var/lib/borgweb/borgweb-htpasswd
             AuthName "Borgweb"
             AuthType Basic
             Require valid-user

         </Location>


         ProxyRequests Off
         ProxyPass /stats !
         ProxyPass /.well-known/acme-challenge !

         # borgweb httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On
         ProxyPass / http://localhost:5000/
         ProxyPassReverse / http://localhost:5000/

         RedirectMatch ^/$ https://borgweb.example.com 

      - remplacer ``example.com`` par votre nom de domaine

3. `Loguez vous comme root sur <storing_srv>. <#root_login>`__

4. Créez ensuite le fichier de mot de passe de borgweb dans votre
   <storing_srv>:

   .. code:: bash

      htpasswd -c /var/lib/borgweb/borgweb-htpasswd admin

5. Tapez `votre mot de passe généré <#pass_gen>`__

6. Redémarrez apache. Tapez:

   .. code:: bash

      service apache2 restart

7. Pointez votre navigateur sur https://borgweb.example.com (le domaine
   de votre <storing_srv>), un mot de passe vous est demandé. Tapez
   ``admin`` pour le user et le password saisi. Vous accédez aux
   informations de sauvegarde de votre site.

.. _`_annexe`:

Annexe
======

.. _`_configuration_dun_écran_3_5_inch_rpi_lcd_a`:

Configuration d’un écran 3.5 inch RPI LCD (A)
---------------------------------------------

.. _`_pour_commencer`:

Pour commencer
~~~~~~~~~~~~~~

Le RPi LCD (A) de Waveshare est un écran SPI qui se branche sur le
connecteur GPIO. Sa procédure d’installation dépend de la version de
votre système:

- Raspberry Pi OS « trixie » ou « bookworm » (Raspberry Pi 4 et 5):
  suivez le chapitre `Installation sur Raspberry Pi OS trixie ou
  bookworm <#_installation_sur_raspberry_pi_os_trixie_ou_bookworm>`__.

- Anciennes versions (Raspbian Buster ou Bullseye 32 bits): le script
  ``LCD-show`` décrit au chapitre `Installation sur les anciennes
  versions de
  Raspbian <#_installation_sur_les_anciennes_versions_de_raspbian>`__
  fonctionne.

La procédure officielle et à jour se trouve sur le `wiki de
Waveshare <https://www.waveshare.com/wiki/3.5inch_RPi_LCD_(A)>`__.

.. _`_installation_sur_raspberry_pi_os_trixie_ou_bookworm`:

Installation sur Raspberry Pi OS trixie ou bookworm
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Sur ces versions, l’écran SPI ne fonctionne qu’avec une session X11
démarrée par ``startx`` sur le framebuffer de l’écran (pas avec le
bureau Wayland par défaut). Attention, cette configuration est assez
intrusive: elle remplace le démarrage graphique standard.

1.  `Loguez vous comme root sur le Raspberry <#root_login>`__

2.  Téléchargez et installez l’overlay de l’écran. Tapez:

    .. code:: bash

       apt install unzip cmake
       cd /tmp
       wget https://files.waveshare.com/wiki/common/Waveshare35a.zip
       unzip ./Waveshare35a.zip
       cp waveshare35a.dtbo /boot/overlays/

3.  Editez le fichier ``config.txt``. Tapez:

    .. code:: bash

       vi /boot/firmware/config.txt

4.  Commentez la ligne ``dtoverlay=vc4-kms-v3d`` (et
    ``max_framebuffers=2`` si elle est présente) puis ajoutez à la fin
    du fichier:

    ::

       dtparam=spi=on
       dtoverlay=waveshare35a
       hdmi_force_hotplug=1
       max_usb_current=1
       hdmi_group=2
       hdmi_mode=1
       hdmi_mode=87
       hdmi_cvt 480 320 60 6 0 0 0
       hdmi_drive=2
       display_rotate=0

5.  Avec votre compte utilisateur (pas root), éditez le fichier
    ``~/.bash_profile`` et ajoutez à la fin:

    .. code:: bash

       export FRAMEBUFFER=/dev/fb1
       startx  2> /tmp/xorg_errors

6.  Toujours en root, configurez le démarrage en mode console avec
    autologin et basculez sur X11. Tapez:

    .. code:: bash

       raspi-config nonint do_boot_behaviour B2
       raspi-config nonint do_wayland W1

7.  Installez le pilote tactile et l’outil de calibration. Tapez:

    .. code:: bash

       apt install xserver-xorg-input-evdev xinput-calibrator
       cp -rf /usr/share/X11/xorg.conf.d/10-evdev.conf /usr/share/X11/xorg.conf.d/45-evdev.conf

8.  Créez le fichier de calibration
    ``/etc/X11/xorg.conf.d/99-calibration.conf`` comme décrit au
    chapitre `Calibrage de l’écran
    tactile <#_calibrage_de_lécran_tactile>`__.

9.  Rebootez. Tapez:

    .. code:: bash

       reboot

10. Le démarrage et la connexion SSH seront un peu plus lents avec cette
    configuration. Le wiki de Waveshare indique que l’autologin n’est
    garanti qu’avec l’utilisateur ``pi``.

.. _`_installation_sur_les_anciennes_versions_de_raspbian`:

Installation sur les anciennes versions de Raspbian
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Le RPi LCD peut être piloté de deux manières :

1. installer le pilote sur votre Raspbian OS.

2. utiliser le fichier image prêt à l’emploi où le pilote LCD est
   préinstallé (voir le wiki de Waveshare).

Pour installer le pilote:

1. Téléchargez une image Raspbian Bullseye 32 bits ou plus ancienne et
   écrivez-la sur la carte SD.

2. Connectez l’écran LCD RPI au Raspberry Pi et connectez le Pi au
   réseau.

3. Configurez votre Pi :

   .. code:: bash

      sudo raspi-config

4. configurez ainsi :

   - Sélectionnez "Expand Filesystem".

   - Boot Option → Desktop Autologin (peut différer selon la révision
     Raspbian)

5. Ouvrez le terminal du Raspberry Pi (Vous devrez peut-être connecter
   un clavier et un écran LCD HDMI au Pi pour l’installation du pilote).
   Tapez:

   .. code:: bash

      git clone https://github.com/waveshare/LCD-show.git
      cd LCD-show/

   **Note: Une connexion réseau est nécessaire lors de l’installation du
   pilote sur votre Pi, sinon l’installation ne fonctionnera pas
   correctement.**

   .. code:: bash

      chmod +x LCD35-show
      sudo ./LCD35-show

6. Après le redémarrage du système, le RPI LCD est prêt à l’emploi.

7. Attention: un ``apt upgrade`` peut casser l’affichage. Dans ce cas,
   supprimez la ligne ``dtoverlay=ads7846`` du fichier ``config.txt`` de
   la carte SD.

.. _`_basculer_entre_laffichage_lcd_et_hdmi`:

Basculer entre l’affichage LCD et HDMI
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Ce chapitre et le suivant ne concernent que l’installation avec
``LCD-show`` sur les anciennes versions de Raspbian.

Une fois que l’écran LCD est activé, les paramètres par défaut pour HDMI
sont modifiés. Si vous souhaitez utiliser un autre moniteur HDMI,
veuillez exécuter la commande suivante :

::

   cd LCD-show/
   sudo ./LCD-hdmi

Pour revenir sur l’affichage LCD, tapez :

::

   cd LCD-show/
   sudo ./LCD35-show

.. _`_paramètres_dorientation_de_lécran`:

Paramètres d’orientation de l’écran
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Une fois le pilote tactile installé, l’orientation de l’écran peut être
définie par ces commandes :

- Rotation de 0 degrés

::

   cd LCD-show/
   sudo ./LCD35-show 0

- Rotation de 90 degrés

::

   cd LCD-show/
   sudo ./LCD35-show 90

- Rotation de 180 degrés

::

   cd LCD-show/
   sudo ./LCD35-show 180

- Rotation de 270 degrés

::

   cd LCD-show/
   sudo ./LCD35-show 270

.. _`_calibrage_de_lécran_tactile`:

Calibrage de l’écran tactile
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Cet écran LCD peut être calibré à l’aide d’un programme appelé
``xinput_calibrator`` . Il n’est pas préinstallé sur Raspberry Pi OS.
Vous devez donc installer le programme manuellement.

::

   sudo apt-get install -y xinput-calibrator

Entrez les commandes suivantes pour le calibrage de l’écran tactile :

::

   sudo DISPLAY=:0.0 xinput_calibrator

ou sélectionnez Menu → Preferences → Calibrate Touchscreen.

Après l’exécution de ces commandes, l’écran LCD affiche une invite pour
un calibrage en quatre points. Cliquez sur les points un par un pour
terminer le calibrage tactile. Ensuite, les nouvelles données de
calibrage seront affichées dans le terminal, comme indiqué ci-dessous.
Notez ces données pour une utilisation ultérieure.

::

   Doing dynamic recalibration:
   Setting new calibration data: 3919, 208, 236, 3913

Tapez la commande suivante pour éditer 99-calibration.conf:

::

   sudo nano /etc/X11/xorg.conf.d/99-calibration.conf

Le fichier contient les anciennes données d’étalonnage (créez-le avec ce
contenu s’il n’existe pas) :

::

   Section "InputClass"
   Identifier  "calibration"
   MatchProduct    "ADS7846 Touchscreen"
   Option  "Calibration"   "160 3723 3896 181"
   Option  "SwapAxes"  "1"
   EndSection

Modifiez les données d’étalonnage en fonction des nouvelles données
d’étalonnage affichées plus haut :

::

   Section "InputClass"
   Identifier  "calibration"
   MatchProduct    "ADS7846 Touchscreen"
   Option  "Calibration"   "3919 208 236 3913"
   Option  "SwapAxes"  "1"
   EndSection

Appuyez sur les touches Ctrl+X, et sélectionnez l’option Y (ou O en
français) pour enregistrer la modification.

La modification sera valide après le redémarrage du système. Entrez la
commande suivante pour le redémarrage du système :

::

   sudo reboot

**Note: En cas de toucher imprécis, veuillez procéder à un nouvel
étalonnage de l’écran et redémarrer le système.**

.. _`_installer_un_clavier_virtuel`:

Installer un clavier virtuel
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Cette procédure s’applique au bureau X11 LXDE (``lxpanel``) des
anciennes versions de Raspbian.

1. Installez matchbox-keyboard

   ::

      sudo apt-get update
      sudo apt-get install matchbox-keyboard
      sudo nano /usr/bin/toggle-matchbox-keyboard.sh

2. Copiez les commandes ci-dessous dans toggle-matchbox-keyboard.sh et
   sauvegardez.

   ::

      #!/bin/bash
      #This script toggle the virtual keyboard
      if pidof matchbox-keyboard > /dev/null; then
      killall matchbox-keyboard
      else
      matchbox-keyboard -s 50 extended&
      fi

3. Exécutez les commandes:

   ::

      sudo chmod +x /usr/bin/toggle-matchbox-keyboard.sh
      sudo mkdir -p /usr/local/share/applications
      sudo nano /usr/local/share/applications/toggle-matchbox-keyboard.desktop

4. Copiez les commandes ci-dessous dans toggle-matchbox-keyboard.desktop
   et sauvegardez.

   ::

      [Desktop Entry]
      Name=Toggle Matchbox Keyboard
      Comment=Toggle Matchbox Keyboard
      Exec=toggle-matchbox-keyboard.sh
      Type=Application
      Icon=matchbox-keyboard.png
      Categories=Panel;Utility;MB
      X-MB-INPUT-MECHANSIM=True

5. Exécutez les commandes ci dessous.

   **NOTE: Notez que vous devez utiliser votre compte utilisateur (par
   exemple "pi") au lieu de root pour exécuter cette commande**

   ::

      nano ~/.config/lxpanel/LXDE-pi/panels/panel

6. Trouvez la déclaration qui est similaire à celle ci-dessous : (Elle
   peut être différente dans une autre version)

   ::

      Plugin {
        type = launchbar
        Config {
          Button {
            id=lxde-screenlock.desktop
          }
          Button {
            id=lxde-logout.desktop
          }
        }
      }

7. Ajoutez ces déclarations dans le bloc ``Config`` pour ajouter un
   bouton :

   ::

      Button {
        id=/usr/local/share/applications/toggle-matchbox-keyboard.desktop
      }

8. Redémarrez votre Raspberry Pi. Si le clavier virtuel est correctement
   installé, vous pouvez constater qu’il y a une icône de clavier sur la
   gauche de la barre

   ::

      sudo reboot

.. _`_ressources`:

Ressources
~~~~~~~~~~

.. _`_manuel_utilisateur`:

Manuel utilisateur
^^^^^^^^^^^^^^^^^^

- `RPiLCD User
  Manual <https://www.waveshare.com/w/upload/1/1e/RPi_LCD_User_Manual_EN.pdf>`__

.. _`_images`:

Images
^^^^^^

Si vous avez eu du mal à installer le pilote, essayez une image avec le
pilote préinstallé. Les liens de téléchargement (dont des images
bookworm) sont sur le `wiki de
Waveshare <https://www.waveshare.com/wiki/3.5inch_RPi_LCD_(A)>`__.

.. _`_driver`:

Driver
^^^^^^

Le pilote peut être téléchargé sur github

::

   git clone https://github.com/waveshare/LCD-show.git

.. _`_fichiers_de_configuration_de_référence`:

Fichiers de configuration de référence
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Ces fichiers correspondent à une ancienne installation Raspbian avec
``LCD-show`` (sur les versions récentes, ``cmdline.txt`` et
``config.txt`` sont dans ``/boot/firmware/``). Ils sont donnés à titre
de comparaison.

/boot/cmdline.txt

::

   dwc_otg.lpm_enable=0 console=tty1 console=ttyAMA0,115200 root=/dev/mmcblk0p7 rootfstype=ext4 elevator=deadline rootwait fbcon=map:10 fbcon=font:ProFont6x11 logo.nologo

/boot/config.txt

::

   # For more options and information see
   # http://www.raspberrypi.org/documentation/configuration/config-txt.md
   # Some settings may impact device functionality. See link above for details

   # uncomment if you get no picture on HDMI for a default "safe" mode
   #hdmi_safe=1

   # uncomment this if your display has a black border of unused pixels visible
   # and your display can output without overscan
   #disable_overscan=1

   # uncomment the following to adjust overscan. Use positive numbers if console
   # goes off screen, and negative if there is too much border
   #overscan_left=16
   #overscan_right=16
   #overscan_top=16
   #overscan_bottom=16

   # uncomment to force a console size. By default it will be display's size minus
   # overscan.
   #framebuffer_width=1280
   #framebuffer_height=720

   # uncomment if hdmi display is not detected and composite is being output
   hdmi_force_hotplug=1

   # uncomment to force a specific HDMI mode (this will force VGA)
   #hdmi_group=1
   #hdmi_mode=1

   # uncomment to force a HDMI mode rather than DVI. This can make audio work in
   # DMT (computer monitor) modes
   #hdmi_drive=2

   # uncomment to increase signal to HDMI, if you have interference, blanking, or
   # no display
   #config_hdmi_boost=4

   # uncomment for composite PAL
   #sdtv_mode=2

   #uncomment to overclock the arm. 700 MHz is the default.
   #arm_freq=800

   # Uncomment some or all of these to enable the optional hardware interfaces
   dtparam=i2c_arm=on
   #dtparam=i2s=on
   dtparam=spi=on
   enable_uart=1
   # Uncomment this to enable the lirc-rpi module
   #dtoverlay=lirc-rpi

   # Additional overlays and parameters are documented /boot/overlays/README

   # Enable audio (loads snd_bcm2835)
   dtparam=audio=on
   dtoverlay=tft35a
   #dtoverlay=ads7846,cs=1,penirq=17,penirq_pull=2,speed=1000000,keep_vref_on=1,swapxy=1,pmax=255,xohms=60,xmin=200,xmax=3900,ymin=200,ymax=3900

/etc/inittab (uniquement sur les très anciens systèmes sans systemd)

Ajouter:

::

   #Spawn a getty on Raspberry Pi serial line
   T0:23:respawn:/sbin/getty -L ttyAMA0 115200 vt100

/usr/share/X11/xorg.conf.d/99-fbturbo.conf

::

   Section "Device"
           Identifier      "Allwinner A10/A13/A20 FBDEV"
           Driver          "fbturbo"
           Option          "fbdev" "/dev/fb1"

           Option          "SwapbuffersWait" "true"
   EndSection

/usr/share/X11/xorg.conf.d/40-libinput.conf et
/usr/share/X11/xorg.conf.d/45-evdev.conf

::

   Section "InputClass"
           Identifier "libinput pointer catchall"
           MatchIsPointer "on"
           MatchDevicePath "/dev/input/event*"
           Driver "libinput"
   EndSection

   Section "InputClass"
           Identifier "libinput keyboard catchall"
           MatchIsKeyboard "on"
           MatchDevicePath "/dev/input/event*"
           Driver "libinput"
   EndSection

   Section "InputClass"
           Identifier "libinput touchpad catchall"
           MatchIsTouchpad "on"
           MatchDevicePath "/dev/input/event*"
           Driver "libinput"
   EndSection

   Section "InputClass"
           Identifier "libinput touchscreen catchall"
           MatchIsTouchscreen "on"
           MatchDevicePath "/dev/input/event*"
           Driver "libinput"
   EndSection

   Section "InputClass"
           Identifier "libinput tablet catchall"
           MatchIsTablet "on"
           MatchDevicePath "/dev/input/event*"
           Driver "libinput"
   EndSection

/etc/X11/xorg.conf.d/99-calibration.conf

::

   Section "InputClass"
           Identifier      "calibration"
           MatchProduct    "ADS7846 Touchscreen"
           Option  "Calibration"   "3936 227 268 3880"
           Option  "SwapAxes"      "1"
   EndSection
