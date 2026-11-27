
.. toctree::
   :maxdepth: 2
   :caption: Table des matières


.. _`_avant_propos`:

Avant propos
============

Ce document est disponible sur le site
`ReadTheDocs <https://raspberry-installation.readthedocs.io>`__

.. figure:: diag-qrcode-md5-b61d02ddbaa610df90fcf284c079d33c.svg
   :alt: Diagram

et sur `Github <https://github.com/stefapi/vps_installation>`__. Sur
Github vous trouverez aussi les versions PDF, EPUB, HTML, Docbook et
Asciidoc de ce document

Cette documentation décrit la méthode que j’ai utilisé pour installer
une homebox (site auto hébergé) avec un raspberry PI.

Elle est le résultat de très nombreuses heures de travail pour collecter
la documentation nécessaire. Sur mon serveur, j’ai installé un Ubuntu
pour Raspberry. Cette documentation décrit aussi l’installation pour une
Raspbian.

Dans ce document, je montre la configuration de nombreux types de sites
web et services dans un domaine en utilisant ISPConfig.

Sont installés:

- un panel `ISPConfig <https://www.ispconfig.org/>`__,

- un configurateur `Webmin <http://www.webmin.com/>`__,

- un serveur apache avec sa configuration let’s encrypt et les plugins
  PHP, Python et Ruby,

- un serveur de mail avec antispam, sécurisation d’envoi des mails et
  autoconfiguration pour Outlook, Thunderbird, Android,

- un webmail `roundcube <https://roundcube.net>`__,

- un serveur de mailing list `mailman <https://www.list.org>`__,

- un serveur ftp et sftp sécurisé,

- un serveur de base de données MariaDB et son interface web
  d’administration `phpmyadmin <https://www.phpmyadmin.net/>`__,

- des outils de sécurisation, de mise à jour automatique et d’audit du
  serveur,

- un outil de Monitoring `Munin <http://munin-monitoring.org/>`__,

- un outil de Monitoring `Monit <http://mmonit.com/monit/>`__,

- l’installation de `Docker <https://hub.docker.com/>`__ et des outils
  `Portainer <https://portainer.io>`__ et `Yacht <https://yacht.sh>`__,

- un sous domaine pointant sur un site auto-hébergé (l’installation du
  site n’est pas décrite ici; Se référer à
  `Yunohost <https://yunohost.org>`__ ) par exemple,

- un site CMS sous `Joomla <https://www.joomla.fr/>`__,

- un site CMS sous `Concrete5 <https://www.concrete5.org/>`__,

- un site WIKI sous `Mediawiki <https://www.mediawiki.org>`__,

- un site de blog `Wordpress <https://wordpress.com>`__,

- un site `Microweber <https://microweber.org/>`__,

- un site Photo sous `Piwigo <https://piwigo.org/>`__,

- un site de partage de recettes de cuisine
  `Mealie <https://hay-kot.github.io/mealie/>`__

- un site Collaboratif sous `Nextcloud <https://nextcloud.com>`__,

- un site `Gitea <https://gitea.io>`__ et son repository GIT,

- un serveur de mots de passe `Bitwarden <https://bitwarden.com/>`__,

- un dashboard pour vos sites web `Heimdall <https://heimdall.site/>`__,

- un serveur et un site de partage de fichiers
  `Seafile <https://www.seafile.com>`__,

- un serveur `Grafana <https://grafana.com/>`__,
  `Prometheus <https://prometheus.io/>`__,
  `Loki <https://github.com/grafana/loki>`__, Promtail pour gérer les
  statistiques et les logs du serveur,

- un serveur de sauvegardes
  `BorgBackup <https://borgbackup.readthedocs.io/>`__,

- un serveur de VPN `Wireguard
  (wg-easy) <https://github.com/wg-easy/wg-easy>`__,

- un serveur de bureau à distance
  `Guacamole <https://guacamole.apache.org>`__

Dans ce document nous configurons un nom de domaine principal. Pour la
clarté du texte, il sera nommé "example.com". Il est à remplacer
évidemment par votre nom de domaine principal.

Je suppose dans ce document que vous savez vous connecter à distance sur
un serveur en mode terminal, que vous savez vous servir de ``ssh`` pour
Linux ou de ``putty`` pour Windows, que vous avez des notions
élémentaires de Shell Unix et que vous savez vous servir de l’éditeur
``vi``. Si ``vi`` est trop compliqué pour vous, je vous suggère
d’utiliser l’éditeur de texte ``nano`` à la place et de remplacer ``vi``
par ``nano`` dans toutes les lignes de commande.

Dans le document, on peut trouver des textes entourés de <texte>. Cela
signifie que vous devez mettre ici votre propre texte selon vos
préférences.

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

.. _`_choix_du_registrar`:

Choix du registrar
==================

Pour rappel, un registrar est une société auprès de laquelle vous
pourrez acheter un nom de domaine sur une durée déterminée. Vous devrez
fournir pour votre enregistrement un ensemble de données personnelles
qui permettront de vous identifier en tant que propriétaire de ce nom de
domaine.

Pour ma part j’ai choisi Gandi car ils ne sont pas très chers et leur
interface d’administration est simple d’usage. Vous pouvez très bien
prendre aussi votre nom de domaine chez OVH ou un autre registrar: les
menus seront différents mais les étapes ci-dessous restent les mêmes.

Une fois votre domaine enregistré et votre compte créé vous pouvez vous
loguer sur la `plateforme de gestion de
Gandi <https://admin.gandi.net/dashboard>`__.

Allez dans "Nom de domaine" et sélectionnez le nom de domaine que vous
voulez administrer. La vue générale vous montre les services actifs. Une
fois la configuration des DNS effectuée, vous devez être dans le mode
suivant:

- Serveurs de noms: Externes

- Emails: Inactif

- DNSSEC: Inactif (cela sera activé dans une seconde étape de ce guide)

Vous ne devez avoir aucune boîte mail active sur ce domaine chez le
registrar (c’est votre serveur qui gérera les mails). Vérifiez-le dans
le menu "Boîtes & redirections Mails".

Ajoutez des Glue records (ils sont indispensables car les serveurs de
noms ``ns1`` et ``ns2`` sont eux-mêmes dans le domaine
``<example.com>``):

- un pour ns1.<example.com> lié à l’adresse <IP> du serveur

- un pour ns2.<example.com> lié à l’adresse <IP> du serveur

Remplacez <example.com> par votre nom de domaine et <IP> par l’adresse
IP publique de votre serveur.

Vous devez reconfigurer les 'Enregistrements DNS' en mode externes. Dans
le menu "Serveurs de noms", vous devez configurer les serveurs de noms
externes. Mettez 3 DNS:

- les deux DNS de votre domaine: ns1.<example.com> et ns2.<example.com>

- puis enfin le nom de votre machine défini par votre hébergeur de VPS
  (par exemple pour Contabo: ``vmixxxxxx.contaboserver.net``)

.. note::

   Il y a la possibilité chez OVH (et chez d’autres hébergeurs)
   d’utiliser un DNS secondaire. Dans ce cas, enregistrez votre nom de
   domaine sur le serveur DNS secondaire de votre hébergeur. Notez
   ensuite le nom de domaine de ce DNS secondaire et ajoutez une entrée
   supplémentaire sur le serveur de votre registrar avec l’adresse DNS
   secondaire.

.. note::

   Avoir un DNS sur au moins deux machines distinctes est la
   configuration recommandée.

Le menu restant est associé à DNSSEC; nous y reviendrons plus tard.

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

.. _vnc:

Configuration de VNC
====================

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

.. _`_configuration_basique`:

Configuration basique
=====================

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

.. _`_passage_de_la_locale_en_fr`:

Passage de la locale en FR
--------------------------

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install locales

3. Tapez ensuite:

   .. code:: bash

      dpkg-reconfigure locales

4. Dans le premier écran qui apparaît, cochez (touche espace)
   ``fr_FR.UTF-8 UTF-8`` puis validez.

5. Dans l’écran suivant, choisissez ``fr_FR.UTF-8`` comme locale par
   défaut du système.

6. Déconnectez-vous puis `reloguez vous comme root sur le
   serveur <#root_login>`__ pour que la nouvelle locale soit prise en
   compte.

7. Tapez ensuite sur la ligne de commande: ``locale``

8. Le texte suivant apparaît:

   .. code:: bash

      LANG=fr_FR.UTF-8
      LANGUAGE=
      LC_CTYPE="fr_FR.UTF-8"
      LC_NUMERIC="fr_FR.UTF-8"
      LC_TIME="fr_FR.UTF-8"
      LC_COLLATE="fr_FR.UTF-8"
      LC_MONETARY="fr_FR.UTF-8"
      LC_MESSAGES="fr_FR.UTF-8"
      LC_PAPER="fr_FR.UTF-8"
      LC_NAME="fr_FR.UTF-8"
      LC_ADDRESS="fr_FR.UTF-8"
      LC_TELEPHONE="fr_FR.UTF-8"
      LC_MEASUREMENT="fr_FR.UTF-8"
      LC_IDENTIFICATION="fr_FR.UTF-8"
      LC_ALL=

9. Tapez ensuite la ligne suivante pour installer l’environnement en
   français:

   .. code:: bash

      apt install task-french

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

La procédure d’installation ci-dessous configure ISPConfig avec les
fonctionnalités suivantes: Postfix, Dovecot, Rspamd, MariaDB, rkHunter,
Apache, PHP, Let’s Encrypt (acme.sh), PureFTPd, Bind, AWFFull
(remplaçant de Webalizer), AWStats, GoAccess, Fail2Ban, UFW Firewall,
phpMyAdmin, Roundcube.

L’installation est simplifiée grâce à l’utilisation de l’autoinstalleur
d’ISPConfig.

Cet installeur fonctionne pour les versions de Debian 11, 12 et 13
(version recommandée) et Ubuntu 22.04, 24.04 et 26.04. Debian 10 et
Ubuntu 20.04 ne sont plus supportés. Sur Raspberry Pi, seule la version
64 bits de Raspberry Pi OS (qui s’identifie comme ``debian``) est
acceptée ; la version 32 bits (``raspbian``) est refusée par
l’installeur.

1. `Loguez vous comme root sur le serveur <#root_login>`__

.. _`_installation_et_configuration_de_ispconfig`:

Installation et configuration de ISPConfig
------------------------------------------

ISPConfig est un système de configuration de sites web totalement
compatible avec Webmin.

Pour installer ISPConfig, vous devez suivre la procédure ci-dessous.
ISPConfig 3 a été utilisé dans ce tutoriel (la version 3.3.1 et
suivantes supportent Debian 13).

1.  Tapez:

    .. code:: bash

       hostname -f

2.  La sortie doit être du type:

    .. code:: bash

       mail.example.com

3.  Si ce n’est pas le cas corrigez le FQDN en vous référant au chapitre
    `Vérification du nom de serveur <#domain_config>`__.

4.  Nous allons maintenant installer
    `ISPConfig <https://www.ispconfig.org/ispconfig/download/>`__ avec
    l’autoinstalleur.

5.  Mettez à jour le système. Tapez:

    .. code:: bash

       apt update && apt dist-upgrade

6.  Exécutez l’autoinstalleur en tapant:

    .. code:: bash

       wget -O - https://get.ispconfig.org | sh -s -- --use-ftp-ports=40110-40210 --unattended-upgrades 

    - ``--use-ftp-ports`` fixe la plage de ports passifs de Pure-FTPd ;
      vous pouvez la remplacer par une autre plage.
      ``--unattended-upgrades`` installe les mises à jour de sécurité
      automatiques. La liste complète des options (par exemple
      ``--use-php=8.4``, ``--no-mail``, ``--monit``, ``--ssh-harden``)
      s’obtient avec
      ``wget -O - https://get.ispconfig.org | sh -s — --help``. Sur
      Debian 13, l’option ``--use-php=system`` est automatiquement
      remplacée par ``8.4`` issue du dépôt sury, car le paquet
      ``php8.4-imap`` n’existe pas dans Debian.

7.  Au bout d’un moment vous verrez s’afficher:

    .. code:: bash

       WARNING! This script will reconfigure your entire server!
       It should be run on a freshly installed server and all current configuration that you have done will most likely be lost!
       Type 'yes' if you really want to continue

8.  Répondez 'yes'. L’installation démarre.

9.  Lorsque l’installation se termine vous verrez:

    .. code:: bash

       [INFO] Your ISPConfig admin password is: 5GvfSSSYsdfdYC
       [INFO] Your MySQL root password is: kkAkft82d!kafMwqxdtYs

10. Notez ces informations, elles vous serviront pour vous connecter au
    panel ISPConfig ou à votre base mysql (phpMyAdmin).

11. Une fois ces mots de passe notés, supprimez les journaux
    d’installation ``/root/ispconfig-install-log/setup-*`` qui les
    contiennent en clair. Tapez:

    .. code:: bash

       rm -f /root/ispconfig-install-log/setup-*

12. L’installation est terminée. Vous accédez au serveur à l’adresse:
    https://example.com:8080/ .

    .. note::

       Lors de votre première connexion, votre domaine n’est pas encore
       configuré. Il faudra alors utiliser le nom DNS donné par votre
       hébergeur pour votre machine. Pour Contabo, elle s’écrit
       ``vmixxxxx.contaboserver.net``.

13. Loguez vous avec le login ``admin`` et le mot de passe que vous avez
    récupéré plus haut.

    .. note::

       Si le message "Possible attack detected. This action has been
       logged." s’affiche, cela signifie que votre navigateur a conservé
       des cookies d’une précédente installation. Effacez les cookies de
       ce site dans votre navigateur.

Vous pouvez passer maintenant à la suite de la configuration.

.. _`_configuration_manuelle_des_outils`:

Configuration Manuelle des outils
=================================

Ce chapitre décrit comment installer et configurer manuellement Postfix,
MariaDB, Apache, AWStats, Fail2ban, Pure-FTPd, phpMyAdmin, Roundcube et
Let’s Encrypt. Les listes de paquets ci-dessous sont celles de Debian 13
« trixie ».

Ce chapitre est à sauter si vous avez installé ISPConfig. Vous devez
poursuivre vers `Suite de l’installation <#After_manual_install>`__.

Commencez l’installation:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez quelques outils de base. Tapez :

    .. code:: bash

       apt install ssh openssh-server nano vim-nox lsb-release ca-certificates wget git gnupg curl cron ntpsec 

    - Sur Debian 13, ``ntp`` est remplacé par ``ntpsec`` et
      ``software-properties-common`` n’existe plus. Sur Debian 12 et
      antérieures, utilisez ``ntp`` à la place de ``ntpsec``.

3.  Installez ensuite:

    .. code:: bash

       apt install dbconfig-common postfix postfix-mysql mariadb-client mariadb-server openssl rkhunter binutils sudo getmail6 rsyslog dovecot-imapd dovecot-pop3d dovecot-mysql dovecot-sieve dovecot-managesieved dovecot-lmtpd

4.  Puis installez:

    .. code:: bash

       apt install update-inetd dnsutils resolvconf clamav clamav-daemon zip unzip bzip2 xz-utils lzip borgbackup arj nomarch lzop cabextract apt-listchanges libnet-ldap-perl libauthen-sasl-perl daemon libio-string-perl libio-socket-ssl-perl libnet-ident-perl libnet-dns-perl libdbd-mysql-perl bind9 rspamd redis-server postgrey p7zip p7zip-full unrar-free lrzip

5.  Installez:

    .. code:: bash

       apt install apache2 apache2-utils libapache2-mod-fcgid apache2-suexec-pristine libapache2-mod-passenger

    .. note::

       ``libapache2-mod-python`` n’existe plus dans Debian 13.

6.  Installez:

    .. code:: bash

       apt install php php-cli php-pear php-memcache php-imagick mcrypt imagemagick libruby memcached php-apcu jailkit

7.  Déterminez votre version de php. Tapez:

    .. code:: bash

       php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION."\n";'

8.  En fonction de la version affichée, installez les paquets PHP :

    .. code:: bash

       for i in php#-gd php#-mysql php#-cli php#-curl php#-intl php#-pspell php#-sqlite3 php#-tidy php#-xsl php#-zip php#-mbstring php#-soap php#-opcache php#-cgi php#-fpm php#-xmlrpc
       do
       echo $i | sed 's/#/version/' 
       done | xargs apt install -y

    - remplacez ici ``version`` par la version affichée plus haut. Par
      exemple ``8.4`` pour Debian 13 (``8.2`` pour Debian 12).

      .. note::

         le module ``php#-imap`` n’est plus fourni par Debian 13
         (extension retirée du cœur de PHP 8.4). Si vous en avez besoin,
         il faut utiliser le dépôt PHP de sury, comme le fait
         l’autoinstalleur ISPConfig.

9.  Installez:

    .. code:: bash

       apt install haveged geoip-database libclass-dbi-mysql-perl libtimedate-perl build-essential autoconf automake libtool flex bison debhelper binutils quota quotatool

10. Installez:

    .. code:: bash

       apt install pure-ftpd-common pure-ftpd-mysql awstats goaccess awffull

.. _`_configuration_manuelle_de_postfix`:

Configuration manuelle de Postfix
---------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Éditez le fichier ``main.cf`` de Postfix. Tapez :

   .. code:: bash

      vi /etc/postfix/main.cf

3. Ajoutez ou modifiez dans le fichier:

   ::

      append_dot_mydomain = yes
      mydestination = mail.example.com, localhost, localhost.localdomain 

   - remplacez ``mail.example.com`` par le FQDN de votre serveur
     (résultat de ``hostname -f``).

4. Éditez le fichier ``master.cf`` de Postfix. Tapez :

   .. code:: bash

      vi /etc/postfix/master.cf

5. Ajoutez dans le fichier (ou décommentez les sections ``submission``
   et ``submissions`` déjà présentes):

   ::

      submission inet n       -       y       -       -       smtpd
       -o syslog_name=postfix/submission
       -o smtpd_tls_security_level=encrypt
       -o smtpd_sasl_auth_enable=yes
       -o smtpd_client_restrictions=permit_sasl_authenticated,reject

      submissions     inet  n       -       y       -       -       smtpd
       -o syslog_name=postfix/submissions
       -o smtpd_tls_wrappermode=yes
       -o smtpd_sasl_auth_enable=yes
       -o smtpd_client_restrictions=permit_sasl_authenticated,reject

6. Sauvegardez et relancez Postfix:

   .. code:: bash

      systemctl restart postfix

7. Si vous avez installé ``amavisd-new`` et ``SpamAssassin`` (au lieu de
   ``rspamd``, installé par défaut), désactivez le service
   ``SpamAssassin`` puisque ``amavisd`` l’utilise en sous-jacent. Tapez
   :

   .. code:: bash

      systemctl disable --now spamd 

   - sur Debian 13, le démon SpamAssassin est fourni par le paquet
     ``spamd`` et le service s’appelle ``spamd`` ; si ce service
     n’existe pas sur votre version, remplacez ``spamd`` par
     ``spamassassin``.

.. note::

   Notez que si vous créez une adresse mail nommée
   ``homeserver@example.com``, vous pouvez utiliser toutes les variantes
   (nommées tag) derrière le caractère "+". Ainsi
   ``homeserver+nospam@example.com`` sera bien redirigé vers votre boite
   et l’extension ``+nospam`` vous permettra de trier automatiquement
   les mails que vous ne voulez pas recevoir.

.. note::

   Il est possible de changer ce caractère spécial en le modifiant dans
   le fichier ``/etc/postfix/main.cf`` sur la ligne commençant par
   ``recipient_delimiter``.

.. _`_configuration_manuelle_de_mariadb`:

Configuration manuelle de MariaDB
---------------------------------

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Sécurisez votre installation MariaDB. Tapez :

    .. code:: bash

       mariadb-secure-installation 

    - sur Debian 13, l’ancien nom ``mysql_secure_installation`` n’est
      disponible que si le paquet ``mariadb-client-compat`` est
      installé.

3.  Répondez aux questions ainsi:

    a. ``Enter current password for root (enter for none)``: ← Tapez
       Entrée

    b. ``Switch to unix_socket authentication [Y/n]``: ← Tapez ``n``

    c. ``Change the root password? [Y/n]``: ← Tapez ``Y``

    d. ``New password:``: ← Tapez votre mot de passe root MariaDB

    e. ``Re-enter New password:``: ← Tapez votre mot de passe root
       MariaDB

    f. ``Remove anonymous users? [Y/n]``: ← Tapez ``Y``

    g. ``Disallow root login remotely? [Y/n]``: ← Tapez ``Y``

    h. ``Remove test database and access to it? [Y/n]``: ← Tapez ``Y``

    i. ``Reload privilege tables now? [Y/n]``: ← Tapez ``Y``

4.  MariaDB doit pouvoir être atteint par toutes les interfaces et pas
    seulement localhost.

5.  Éditez le fichier de configuration :

    .. code:: bash

       vi /etc/mysql/mariadb.conf.d/50-server.cnf

6.  Commentez la ligne ``bind-address``:

    .. code:: bash

       #bind-address           = 127.0.0.1

7.  Uniquement sur Debian 10 et antérieures (MariaDB < 10.4) : modifiez
    la méthode d’accès à la base MariaDB pour utiliser la méthode de
    login native. À partir de Debian 11, sautez cette étape :
    ``mysql.user`` est devenue une vue, la commande échoue, et le mot de
    passe défini plus haut suffit.

    a. Tapez :

       .. code:: bash

          echo "update mysql.user set plugin = 'mysql_native_password' where user='root';" | mysql -u root

8.  Éditez le fichier debian.cnf. Tapez :

    .. code:: bash

       vi /etc/mysql/debian.cnf

    a. Aux deux endroits du fichier où le mot clé ``password`` est
       présent, mettez le mot de passe root de votre base de données.

       .. code:: ini

          password = votre_mot_de_passe

       .. note::

          Dans les versions récentes de Debian et Ubuntu, le mot clé
          password n’est pas présent. Il n’y a rien à faire.

9.  Pour éviter l’erreur ``Error in accept: Too many open files``,
    augmentez la limite du nombre de fichiers ouverts.

    a. Éditez le fichier :

       .. code:: bash

          vi /etc/security/limits.conf

    b. Ajoutez à la fin du fichier les deux lignes:

       .. code:: bash

          mysql soft nofile 65535
          mysql hard nofile 65535

    c. Créez ensuite un nouveau répertoire. Tapez:

       .. code:: bash

          mkdir -p /etc/systemd/system/mysql.service.d/

    d. Éditez le fichier limits.conf :

       .. code:: bash

          vi /etc/systemd/system/mysql.service.d/limits.conf

    e. Ajoutez dans le fichier les lignes suivantes:

       ::

          [Service]
          LimitNOFILE=infinity

10. Redémarrez votre serveur MariaDB. Tapez :

    .. code:: bash

       systemctl daemon-reload
       systemctl restart mariadb

11. Vérifiez maintenant que MariaDB est accessible sur toutes les
    interfaces réseau. Tapez :

    .. code:: bash

       ss -tlnp | grep mariadbd

12. La sortie doit être du type:

    .. code:: bash

       LISTEN 0      80           0.0.0.0:3306       0.0.0.0:*    users:(("mariadbd",pid=1146,fd=21))
       LISTEN 0      80              [::]:3306          [::]:*    users:(("mariadbd",pid=1146,fd=22))

.. _`_configuration_manuelle_dapache`:

Configuration manuelle d’Apache
-------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez les modules Apache nécessaires. Tapez :

   .. code:: bash

      a2enmod suexec rewrite ssl proxy_http actions include dav_fs dav auth_digest cgi headers proxy_fcgi alias speling http2

3. Pour ne pas être confronté aux problèmes de sécurité de type
   `HTTPOXY <https://www.howtoforge.com/tutorial/httpoxy-protect-your-server/>`__,
   il est nécessaire de créer un petit module dans apache.

   a. Éditez le fichier ``httpoxy.conf`` :

      .. code:: bash

         vi /etc/apache2/conf-available/httpoxy.conf

   b. Collez les lignes suivantes:

      .. code:: apache

         <IfModule mod_headers.c>
             RequestHeader unset Proxy early
         </IfModule>

4. Activez cette configuration en tapant :

   .. code:: bash

      a2enconf httpoxy
      systemctl restart apache2

5. Si le paquet ``apache2-doc`` est installé, désactivez la
   documentation Apache en tapant:

   .. code:: bash

      a2disconf apache2-doc
      systemctl restart apache2

.. _`_configuration_manuelle_dawstats`:

Configuration manuelle d’AWStats
--------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Désactivez la tâche cron d’AWStats (ISPConfig génère lui-même les
   statistiques de chaque site). Éditez le fichier :

   .. code:: bash

      vi /etc/cron.d/awstats

3. Et commentez toutes les lignes:

   ::

      #MAILTO=root
      #*/10 * * * * www-data [ -x /usr/share/awstats/tools/update.sh ] && /usr/share/awstats/tools/update.sh
      # Generate static reports:
      #10 03 * * * www-data [ -x /usr/share/awstats/tools/buildstatic.sh ] && /usr/share/awstats/tools/buildstatic.sh

.. _`_configuration_manuelle_de_fail2ban`:

Configuration manuelle de Fail2ban
----------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez Fail2ban si ce n’est pas déjà fait. Tapez:

   .. code:: bash

      apt install fail2ban rsyslog 

   - depuis Debian 12, ``rsyslog`` n’est plus installé par défaut. Il
     est nécessaire ici car les jails ci-dessous lisent
     ``/var/log/syslog`` et ``/var/log/mail.log``. La jail ``sshd`` est,
     elle, déjà activée par Debian avec ``backend = systemd`` (fichier
     ``/etc/fail2ban/jail.d/defaults-debian.conf``).

3. Éditez le fichier jail.local :

   .. code:: bash

      vi /etc/fail2ban/jail.local

4. Ajoutez les lignes suivantes:

   .. code:: ini

      [pure-ftpd]
      enabled = true
      port = ftp
      filter = pure-ftpd
      logpath = /var/log/syslog
      maxretry = 3

      [dovecot]
      enabled = true
      filter = dovecot
      logpath = /var/log/mail.log
      maxretry = 5

      [postfix-sasl]
      enabled = true
      port = smtp
      filter = postfix[mode=auth]
      logpath = /var/log/mail.log
      maxretry = 3

5. Redémarrez Fail2ban :

   .. code:: bash

      systemctl restart fail2ban

6. Vérifiez que les jails sont actives. Tapez:

   .. code:: bash

      fail2ban-client status

.. _`_installation_et_configuration_manuelle_de_pureftpd`:

Installation et configuration manuelle de PureFTPd
--------------------------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install pure-ftpd-common pure-ftpd-mysql

3. Éditez le fichier de conf :

   .. code:: bash

      vi /etc/default/pure-ftpd-common

4. Changez les lignes ainsi:

   .. code:: ini

      STANDALONE_OR_INETD=standalone
      VIRTUALCHROOT=true

5. Autorisez les connexions TLS. Tapez:

   .. code:: bash

      echo 1 > /etc/pure-ftpd/conf/TLS

6. Créez un certificat SSL.

   a. Tapez :

      .. code:: bash

         mkdir -p /etc/ssl/private/

   b. Puis créez le certificat auto signé. Tapez :

      .. code:: bash

         openssl req -x509 -nodes -days 7300 -newkey rsa:2048 -keyout /etc/ssl/private/pure-ftpd.pem -out /etc/ssl/private/pure-ftpd.pem

   c. Répondez aux questions de la manière suivante:

      i.   ``Country Name (2 letter code) [AU]:`` ← Entrez le code pays
           à 2 lettres

      ii.  ``State or Province Name (full name) [Some-State]:`` ← Entrez
           le nom de la région

      iii. ``Locality Name (eg, city) []:`` ← Entrez votre ville

      iv.  ``Organization Name (eg, company) [Internet Widgits Pty Ltd]:``
           ← Entrez votre entreprise ou tapez entrée

      v.   ``Organizational Unit Name (eg, section) []:`` ← Tapez entrée

      vi.  ``Common Name (e.g. server FQDN or YOUR name) []:`` ← Entrez
           le nom d’hôte de votre serveur. Dans notre cas:
           ``mail.example.com``

      vii. ``Email Address []:`` ← Tapez entrée

   d. Puis tapez :

      .. code:: bash

         chmod 600 /etc/ssl/private/pure-ftpd.pem

   e. Redémarrez pure-ftpd en tapant :

      .. code:: bash

         systemctl restart pure-ftpd-mysql

7. En option : activez les quotas si votre noyau le permet.

   - Installez les paquets de gestion des quotas. Tapez:

     .. code:: bash

        apt install quota quotatool

   - Editez ``fstab``. Tapez:

     .. code:: bash

        vi /etc/fstab

   - Insérez le texte ci-dessous dans les options de montage
     (4\ :sup:`e` colonne) de chaque ligne autre que ``/proc`` ou
     ``/swapfile`` :

     ::

        usrjquota=quota.user,grpjquota=quota.group,jqfmt=vfsv0

   - Par exemple pour une ligne de la table contenant:

     ::

        UUID=45576b38-39e8-4994-b8c1-ea4870e2e614 / ext4 errors=remount-ro  0 1

   - Vous obtiendrez:

     ::

        UUID=45576b38-39e8-4994-b8c1-ea4870e2e614 / ext4 errors=remount-ro,usrjquota=quota.user,grpjquota=quota.group,jqfmt=vfsv0 0 1

   - Pour un Raspberry Pi, si ``/dev/root`` n’existe pas
     (``ls -l /dev/root``) :

     - Repérez la partition racine. Tapez:

       .. code:: bash

          findmnt -n -o SOURCE /

     - Créez le lien ``/dev/root`` vers cette partition (remplacez
       ``/dev/mmcblk0p2`` par la partition affichée à l’étape
       précédente). Tapez:

       .. code:: bash

          ln -s /dev/mmcblk0p2 /dev/root

     - Pour recréer ce lien à chaque démarrage, éditez ``/etc/rc.local``
       (créez-le s’il n’existe pas, il doit être exécutable et commencer
       par ``#!/bin/sh``) et ajoutez la même commande ``ln -s`` avant la
       ligne ``exit 0``. Tapez:

       .. code:: bash

          vi /etc/rc.local

   - Pour activer les quotas, tapez:

     .. code:: bash

        mount -o remount /
        quotacheck -avugm
        quotaon -avug

.. _`_installation_et_configuration_manuelle_de_phpmyadmin`:

Installation et configuration manuelle de phpMyAdmin
----------------------------------------------------

.. _`_installation_de_phpmyadmin`:

Installation de phpMyAdmin
~~~~~~~~~~~~~~~~~~~~~~~~~~

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez la dernière version de phpMyAdmin (le numéro de version
    est lu automatiquement sur `le site de
    phpMyAdmin <https://www.phpmyadmin.net/downloads/>`__). Exécutez:

    .. code:: bash

       mkdir /usr/share/phpmyadmin
       mkdir /etc/phpmyadmin
       mkdir -p /var/lib/phpmyadmin/tmp
       chown -R www-data:www-data /var/lib/phpmyadmin
       touch /etc/phpmyadmin/htpasswd.setup
       cd /tmp
       version=`wget -O - https://www.phpmyadmin.net/home_page/version.txt 2> /dev/null | head -n 1`
       echo https://files.phpmyadmin.net/phpMyAdmin/#/phpMyAdmin-#-all-languages.tar.gz | sed 's/#/'$version'/g' | xargs wget -O phpmyadmin.tar.gz
       tar xfz phpmyadmin.tar.gz
       mv phpMyAdmin-$version-all-languages/* /usr/share/phpmyadmin/
       rm phpmyadmin.tar.gz
       rm -rf phpMyAdmin-$version-all-languages
       cp /usr/share/phpmyadmin/config.sample.inc.php  /usr/share/phpmyadmin/config.inc.php

3.  Créez une chaîne aléatoire de 32 caractères. Tapez:

    .. code:: bash

       tr -dc A-Za-z0-9 < /dev/urandom | head -c${1:-32};echo;

4.  Copiez le texte généré.

5.  Éditez le fichier :

    .. code:: bash

       vi /usr/share/phpmyadmin/config.inc.php

    a. Modifiez l’entrée ``blowfish_secret`` en y mettant la chaîne de
       32 caractères générée juste avant.

    b. Ajoutez la ligne suivante pour utiliser le répertoire temporaire
       créé plus haut:

       .. code:: php

          $cfg['TempDir'] = '/var/lib/phpmyadmin/tmp';

6.  Éditez le fichier :

    .. code:: bash

       vi /etc/apache2/conf-available/phpmyadmin.conf

    a. Ajoutez les lignes suivantes:

       .. code:: apache

          # phpMyAdmin default Apache configuration

          Alias /phpmyadmin /usr/share/phpmyadmin

          <Directory /usr/share/phpmyadmin>
                  Options SymLinksIfOwnerMatch
                  DirectoryIndex index.php

                  # limit libapache2-mod-php to files and directories necessary by pma
                  <IfModule mod_php.c>
                          php_admin_value upload_tmp_dir /var/lib/phpmyadmin/tmp
                          php_admin_value open_basedir /usr/share/phpmyadmin/:/etc/phpmyadmin/:/var/lib/phpmyadmin/:/usr/share/php/:/usr/share/javascript/
                  </IfModule>

          </Directory>

          # Authorize for setup
          <Directory /usr/share/phpmyadmin/setup>
                  <IfModule mod_authz_core.c>
                          <IfModule mod_authn_file.c>
                                  AuthType Basic
                                  AuthName "phpMyAdmin Setup"
                                  AuthUserFile /etc/phpmyadmin/htpasswd.setup
                          </IfModule>
                          Require valid-user
                  </IfModule>
          </Directory>

          # Disallow web access to directories that don't need it
          <Directory /usr/share/phpmyadmin/templates>
                  Require all denied
          </Directory>
          <Directory /usr/share/phpmyadmin/libraries>
                  Require all denied
          </Directory>
          <Directory /usr/share/phpmyadmin/setup/lib>
                  Require all denied
          </Directory>

7.  Activez cette configuration et redémarrez Apache. Tapez :

    .. code:: bash

       a2enconf phpmyadmin
       systemctl restart apache2

8.  Créez la base de données phpmyadmin.

    a. Tapez :

       .. code:: bash

          mysql -u root -p

    b. Entrez le mot de passe root de MariaDB.

    c. Créez une base phpmyadmin. Tapez :

       .. code:: sql

          CREATE DATABASE phpmyadmin;

    d. Créez un utilisateur phpmyadmin. Tapez :

       .. code:: sql

          CREATE USER 'pma'@'localhost' IDENTIFIED BY 'mypassword'; 

       - ``mypassword`` doit être remplacé par `un mot de passe
         choisi. <#pass_gen>`__

    e. Accordez des privilèges et sauvez:

       .. code:: sql

          GRANT ALL PRIVILEGES ON phpmyadmin.* TO 'pma'@'localhost';

    f. Rechargez les privilèges:

       .. code:: sql

          FLUSH PRIVILEGES;

    g. Et enfin quittez:

       .. code:: sql

          EXIT;

9.  Chargez les tables sql dans la base phpmyadmin:

    .. code:: bash

       mysql -u root -p phpmyadmin < /usr/share/phpmyadmin/sql/create_tables.sql

10. Enfin ajoutez les mots de passe nécessaires dans le fichier de
    config.

    a. Tapez:

       .. code:: bash

          vi /usr/share/phpmyadmin/config.inc.php

    b. Recherchez le texte contenant ``controlpass``. Ci-dessous, un
       exemple:

       .. code:: php

          /* User used to manipulate with storage */
          $cfg['Servers'][$i]['controlhost'] = 'localhost';
          $cfg['Servers'][$i]['controlport'] = '';
          $cfg['Servers'][$i]['controluser'] = 'pma';
          $cfg['Servers'][$i]['controlpass'] = 'mypassword'; 

       - Remplacez ``mypassword`` par le mot de passe de l’utilisateur
         ``pma`` choisi plus haut. N’oubliez pas de décommenter ces
         lignes ainsi que celles de la section
         ``Storage database and tables`` qui suivent.

.. _`_upgrade_de_phpmyadmin`:

Upgrade de phpMyAdmin
~~~~~~~~~~~~~~~~~~~~~

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour phpMyAdmin avec la dernière version publiée. Exécutez:

   .. code:: bash

      mv /usr/share/phpmyadmin /usr/share/phpmyadmin.old
      mkdir /usr/share/phpmyadmin
      cd /tmp
      version=`wget -O - https://www.phpmyadmin.net/home_page/version.txt 2> /dev/null | head -n 1`
      echo https://files.phpmyadmin.net/phpMyAdmin/#/phpMyAdmin-#-all-languages.tar.gz | sed 's/#/'$version'/g' | xargs wget -O phpmyadmin.tar.gz
      tar xfz phpmyadmin.tar.gz
      mv phpMyAdmin-$version-all-languages/* /usr/share/phpmyadmin/
      rm phpmyadmin.tar.gz
      rm -rf phpMyAdmin-$version-all-languages
      cp /usr/share/phpmyadmin.old/config.inc.php  /usr/share/phpmyadmin/config.inc.php

3. Redémarrez Apache. Tapez :

   .. code:: bash

      systemctl restart apache2

4. Vérifiez que tout fonctionne correctement sur le site phpMyAdmin
   (``https://example.com/phpmyadmin``).

5. Supprimez l’ancien répertoire. Tapez:

   .. code:: bash

      rm -rf /usr/share/phpmyadmin.old

.. _`_installation_manuelle_du_webmail_roundcube`:

Installation manuelle du webmail Roundcube
------------------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install roundcube roundcube-core roundcube-mysql roundcube-plugins

3. Répondez aux questions:

   - ``Utiliser dbconfig_common`` ← Répondre ``Oui``

   - ``Mot de passe Mysql pour db Roundcube`` ← Tapez `un mot de passe
     choisi <#pass_gen>`__

4. Éditez le fichier php de roundcube :

   .. code:: bash

      vi /etc/roundcube/config.inc.php

5. Cherchez les éléments de ``$config`` ci-dessous et remplacez-les par
   les valeurs indiquées (ajoutez-les s’ils sont absents). Depuis
   Roundcube 1.6, ``imap_host`` et ``smtp_host`` remplacent les
   anciennes options ``default_host`` et ``smtp_server`` : supprimez ces
   dernières si elles sont présentes.

   .. code:: php

      $config['imap_host'] = ["localhost:143"];
      $config['smtp_host'] = 'localhost:25';

6. Éditez la configuration Apache de Roundcube :

   .. code:: bash

      vi /etc/apache2/conf-enabled/roundcube.conf

7. Ajoutez au début du fichier les lignes suivantes (ou décommentez-les
   si elles sont présentes):

   .. code:: apache

      Alias /roundcube /var/lib/roundcube/public_html
      Alias /webmail /var/lib/roundcube/public_html

8. Rechargez Apache:

   .. code:: bash

      systemctl reload apache2

9. Le webmail est accessible à l’adresse
   ``https://example.com/webmail``.

.. _`_installation_manuelle_de_lets_encrypt`:

Installation manuelle de Let’s Encrypt
--------------------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez le client Let’s Encrypt ``acme.sh``. Tapez:

   .. code:: bash

      cd /tmp ; wget -O - https://get.acme.sh | sh -s email=my@example.com 

   - remplacez ``my@example.com`` par votre adresse mail ; elle sert à
     l’enregistrement du compte et aux alertes d’expiration.

3. Par défaut, ``acme.sh`` utilise l’autorité ZeroSSL. Pour utiliser
   Let’s Encrypt, tapez:

   .. code:: bash

      ~/.acme.sh/acme.sh --set-default-ca --server letsencrypt

4. Une façon alternative est d’utiliser ``certbot`` (paquet Debian) à la
   place de ``acme.sh``. N’installez pas les deux. Tapez:

   .. code:: bash

      apt install certbot

.. _After_manual_install:

Suite de l’installation
=======================

Les chapitres suivants doivent être suivis que ISPConfig soit installé
ou pas.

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
-----------------------------------------------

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

.. _domain-config:

Configuration d’un domaine
==========================

Cette configuration est réalisée avec le Panel ISPConfig installé dans
le chapitre précédent. L’étape "login initial" n’est à appliquer qu’une
seule fois. Une fois votre premier domaine configuré, vous pourrez vous
loguer à ISPconfig en utilisant ce domaine à l’adresse:
https://example.com:8080/ .

.. _`_login_initial`:

Login initial
-------------

.. note::

   Cette procédure n’est à appliquer que lorsqu’aucun domaine n’est
   encore créé.

Vous devrez tout d’abord vous loguer sur le serveur ISPConfig. Comme
vous n’avez pas encore configuré de nom de domaine, vous devrez vous
loguer de prime abord sur le site
https://vmixxxxx.contaboserver.net:8080/ pour un VPS chez Contabo par
exemple ou sur https://raspberrypi.local:8080/ pour un Raspberry. Le
certificat étant encore auto-signé à ce stade, votre navigateur
affichera un avertissement de sécurité qu’il faut accepter.

Utilisez le login ``admin`` et le mot de passe que vous avez configuré
(ou qui vous a été affiché) lors de l’installation d’ISPConfig.

1. Aller dans la rubrique ``System``

   a. Dans le menu ``Main config``

      i.   Dans l’onglet ``Sites``, configurer:

           A. ``Create subdomains as web site:`` ← Yes

           B. ``Create aliasdomains as web site:`` ← Yes

      ii.  Dans l’onglet ``Mail`` :

           A. ``Administrator’s e-mail :`` ← adresse mail de
              l’administrateur. par exemple admin@example.com

           B. ``Administrator’s name :`` ← nom de l’administrateur

      iii. Cliquez sur ``Save``

   b. Dans le menu ``Firewall``

      i.  Cliquez sur ``Add Firewall Record``

      ii. Acceptez les valeurs par défaut en cliquant sur ``Save``

          .. note::

             Il est possible de basculer le site ISPConfig entièrement
             en Français. J’ai pour ma part gardé la version anglaise du
             site. Vous trouverez donc tous les libellés dans la suite
             de la documentation en anglais.

2. Aller dans la rubrique ``DNS``

   a. Dans le menu ``Templates``

      i.   Cliquez sur ``Add new record``

      ii.  Remplissez les champs comme ci-après:

           - ``Name`` ← Tapez ``Template IPV4 autoNS``

           - ``Fields`` ← Cochez ``Domain``, ``IP Address``, ``Email``,
             ``DKIM``, ``DNSSEC``

           - ``Template`` ← remplissez comme ci-dessous:

             .. code:: bash

                [ZONE]
                origin={DOMAIN}.
                ns=ns1.{DOMAIN}.
                mbox={EMAIL}.
                refresh=7200
                retry=540
                expire=604800
                minimum=3600
                ttl=3600
                xfer=
                also_notify=
                dnssec_wanted=N
                dnssec_algo=ECDSAP256SHA256

                [DNS_RECORDS]
                A|{DOMAIN}.|{IP}|0|3600
                A|www|{IP}|0|3600
                A|mail|{IP}|0|3600
                A|autoconfig|{IP}|0|3600
                A|autodiscover|{IP}|0|3600
                A|webmail|{IP}|0|3600
                A|ns1|{IP}|0|3600
                CNAME|ftp|{DOMAIN}.|0|3600
                CNAME|smtp|mail.{DOMAIN}.|0|3600
                CNAME|pop3|mail.{DOMAIN}.|0|3600
                CNAME|imap|mail.{DOMAIN}.|0|3600
                SRV|_pop3._tcp|0 0 .|0|3600
                SRV|_imap._tcp|0 0 .|0|3600
                SRV|_pop3s._tcp|1 995 mail.{DOMAIN}.|0|3600
                SRV|_imaps._tcp|1 993 mail.{DOMAIN}.|0|3600
                SRV|_submission._tcp|1 465 mail.{DOMAIN}.|0|3600
                SRV|_autodiscover._tcp|1 443 autodiscover.{DOMAIN}.|0|3600
                NS|{DOMAIN}.|ns1.{DOMAIN}.|0|3600
                MX|{DOMAIN}.|mail.{DOMAIN}.|10|3600
                TXT|{DOMAIN}.|v=spf1 mx a ~all|0|3600

      iii. Cliquez sur ``Save``

      iv.  Cliquez sur ``Add new record``

      v.   Remplissez les champs comme ci-après:

           - ``Name`` ← Tapez ``Template IPV6 autoNS``

           - ``Fields`` ← Cochez ``Domain``, ``IP Address``,
             ``IPV6 Address``, ``Email``, ``DKIM``, ``DNSSEC``

           - ``Template`` ← remplissez comme ci-dessous:

             .. code:: bash

                [ZONE]
                origin={DOMAIN}.
                ns=ns1.{DOMAIN}.
                mbox={EMAIL}.
                refresh=7200
                retry=540
                expire=604800
                minimum=3600
                ttl=3600
                xfer=
                also_notify=
                dnssec_wanted=N
                dnssec_algo=ECDSAP256SHA256

                [DNS_RECORDS]
                A|{DOMAIN}.|{IP}|0|3600
                A|www|{IP}|0|3600
                A|mail|{IP}|0|3600
                A|autoconfig|{IP}|0|3600
                A|autodiscover|{IP}|0|3600
                A|webmail|{IP}|0|3600
                A|ns1|{IP}|0|3600
                AAAA|{DOMAIN}.|{IPV6}|0|3600
                AAAA|www|{IPV6}|0|3600
                AAAA|mail|{IPV6}|0|3600
                AAAA|autoconfig|{IPV6}|0|3600
                AAAA|autodiscover|{IPV6}|0|3600
                AAAA|webmail|{IPV6}|0|3600
                AAAA|ns1|{IPV6}|0|3600
                CNAME|ftp|{DOMAIN}.|0|3600
                CNAME|smtp|mail.{DOMAIN}.|0|3600
                CNAME|pop3|mail.{DOMAIN}.|0|3600
                CNAME|imap|mail.{DOMAIN}.|0|3600
                SRV|_pop3._tcp|0 0 .|0|3600
                SRV|_imap._tcp|0 0 .|0|3600
                SRV|_pop3s._tcp|1 995 mail.{DOMAIN}.|0|3600
                SRV|_imaps._tcp|1 993 mail.{DOMAIN}.|0|3600
                SRV|_submission._tcp|1 465 mail.{DOMAIN}.|0|3600
                SRV|_autodiscover._tcp|1 443 autodiscover.{DOMAIN}.|0|3600
                NS|{DOMAIN}.|ns1.{DOMAIN}.|0|3600
                MX|{DOMAIN}.|mail.{DOMAIN}.|10|3600
                TXT|{DOMAIN}.|v=spf1 mx a ~all|0|3600

.. note::

   Dans ces templates, un nom sans point final est relatif au domaine
   (``mail`` devient ``mail.example.com.``). Les cibles des
   enregistrements ``CNAME`` et ``SRV`` doivent donc se terminer par un
   ``.`` pour ne pas devenir ``mail.example.com.example.com.``. Le champ
   ``dnssec_wanted=N`` signifie seulement que la case DNSSEC n’est pas
   cochée par défaut dans l’assistant ; DNSSEC sera activé plus tard
   (voir le chapitre sur l’activation de DNSSEC).

.. _domain_dns:

Création de la zone DNS d’un domaine
------------------------------------

1. Allez dans ``DNS``

   a. Cliquez sur ``Add dns-zone``

   b. Cliquez sur ``Dns zone wizard``

   c. Choisissez le template ``Template IPV4 autoNS`` ou
      ``Template IPV6 autoNS`` créé au chapitre précédent, selon que
      votre serveur dispose d’une adresse IPv4 seule ou IPv4 + IPv6

   d. Remplissez les champs:

      - ``Domain :`` ← tapez le nom de votre domaine ``example.com``

      - ``IP Address:`` ← prendre l’adresse IPV4 du serveur sélectionnée

      - ``IPV6 Address:`` ← prendre l’adresse IPV6 du serveur
        sélectionnée (template IPV6 uniquement)

      - ``Email:`` ← votre Email valide exemple ``admin@example.com``

      - ``DKIM:`` ← Yes

      - ``DNSSEC:`` ← laissez décoché ; DNSSEC est activé au chapitre
        suivant

        .. note::

           Si votre serveur est chez vous, il est probablement installé
           derrière une box internet configurée au préalable avec une
           DMZ (ou des redirections de ports) qui pointe sur ce serveur.
           Dans ce cas, vous ne devrez pas indiquer l’adresse IP locale
           de votre serveur mais l’adresse IP publique de votre box
           telle qu’elle est vue sur internet. On suppose aussi que
           cette adresse IP est statique et non pas allouée
           dynamiquement par l’opérateur.

   e. Cliquez sur ``Create DNS-record``

Attendez quelques minutes le temps que les enregistrements DNS se
propagent et faites un essai de votre nom de domaine sur le site
`ZoneMaster <https://zonemaster.fr/fr/>`__.

Dans le champ Nom de domaine saisissez votre nom de domaine et lancez le
test. Tout doit être OK sauf pour les serveurs de noms ns1 et ns2. Si ce
n’est pas le cas, votre nom de domaine doit être mal configuré chez
votre registrar. Il vous faut vérifier la configuration initiale.

.. note::

   Zonemaster a bien repéré que l’on a essayé de mettre des noms de host
   différents pour les serveurs de DNS. Ils ont cependant tous la même
   adresse IP. Cela apparaît comme une erreur suite au test. De la même
   manière, il indique dans la rubrique connectivité qu’il n’y a pas de
   redondance de serveur DNS. Une manière de corriger ce problème est de
   définir un DNS secondaire chez un prestataire (par exemple le service
   de DNS secondaire d’OVH).

Vous pouvez maintenant essayer les différents Hostname munis de leur nom
de domaine dans votre navigateur. Par exemple:
http://webmail.example.com

Ils doivent afficher une page web basique (Apache2, ou de parking). Si
ce n’est pas le cas revérifiez la configuration du DNS dans ISPConfig.

.. _`_activation_de_dnssec`:

Activation de DNSSEC
--------------------

Vous pouvez maintenant activer DNSSEC afin d’augmenter la sécurité de
résolution de nom de domaine:

1. Allez dans la rubrique ``DNS``

   a. puis dans le menu ``Zones``

   b. choisissez la zone correspondant à votre domaine

   c. dans l’onglet ``Zone settings`` allez tout en bas et activez la
      coche ``Sign Zone (DNSSEC)``. Laissez l’algorithme
      ``ECDSAP256SHA256`` (algorithme 13) proposé par le template

   d. cliquez sur ``Save``

   e. Attendez une à deux minutes que le serveur signe la zone, puis
      retournez dans le même onglet. La boîte
      ``DNSSEC DS-Data for registry:`` contient les informations que
      vous devez coller dans le site web de votre registrar pour
      sécuriser votre zone.

   f. Gardez cette fenêtre ouverte dans votre navigateur et ouvrez un
      autre onglet sur le site de votre registrar.

Si vous êtes chez `Gandi <https://admin.gandi.net/>`__, il vous faut:

1. Sélectionner le menu ``nom de domaine``

2. Choisir votre nom de domaine "example.com"

3. Allez dans l’onglet DNSSEC. Il doit permettre d’ajouter des clés
   puisque vous fonctionnez avec des DNS externes.

4. Effacez éventuellement toutes les clés si vous n’êtes pas sûr de
   celles-ci.

5. puis cliquez sur ``Ajouter une clé externe``

   a. Sélectionnez d’abord le flag ``257 (KSK)``. puis l’algorithme
      ``13 (ECDSAP256SHA256)``

   b. Collez ensuite la clé de la ligne ``DNSKEY 257`` affichée par
      ISPConfig. Elle doit ressembler à cela:

      ::

         example.com. IN DNSKEY 257 3 13 CGI4g4NzPkOXeuRzA1ZdBT7N5/WJ2su5Q6teGDjVeYq2kwnxbFsYJhjq QVcqDqm7gzFqPl6QC/zK1eC0zrPE9g==

   c. Cliquez sur ``Ajouter``

   d. Entrez la deuxième clé. Cliquez sur ``Ajouter une clé externe``

   e. Sélectionnez d’abord le flag ``256 (ZSK)``. puis l’algorithme
      ``13 (ECDSAP256SHA256)``

   f. Collez ensuite la clé de la ligne ``DNSKEY 256`` affichée par
      ISPConfig. Elle doit ressembler à cela:

      ::

         example.com. IN DNSKEY 256 3 13 YFzB4DJmq0I7K6J17ynU4A+dracTW7qkrMnK5ZIbEO/DtjgJyDPaZn9f uvJ/KriFY/sdf89XHb4u8q+MQCm/cg==

   g. Cliquez sur ``Ajouter``

   h. Les deux clés doivent maintenant apparaître dans l’onglet
      ``DNSSEC``

   i. Vous devez attendre quelques minutes (une heure dans certains cas)
      pour que les clés se propagent. Pendant ce temps vous pouvez avoir
      quelques problèmes d’accès à vos sites web.

   j. Allez sur le site `DNSSEC
      Analyzer <https://dnssec-debugger.verisignlabs.com/>`__.

   k. Entrez votre nom de domaine "example.com" et tapez sur "entrée".

Le site doit afficher pour les différentes zones le statut des clés et
signatures. Tout doit être au vert. Si ce n’est pas le cas, réessayez
dans une heure. S’il y a encore des problèmes vérifiez votre
configuration dans ISPConfig, chez votre registrar (rubrique DNSSEC) ou
regardez les logs d’ISPConfig sur votre serveur pour y débusquer une
erreur.

.. tip::

   Une erreur classique est de croiser les clés avec leurs types.
   Vérifiez bien que vous avez associé la clé ``257`` au flag KSK et la
   clé ``256`` au flag ZSK.

.. warning::

   Une fois que vous activez DNSSEC, vous pourriez faire face au
   problème suivant: les nouveaux enregistrements que vous renseignez ne
   sont pas actifs. Une analyse des logs montre que la commande
   ``dnssec-signzone`` retourne l’erreur
   ``fatal: 'example.com': found DS RRset without NS RRset``. Cela
   signifie que vous avez saisi une ou deux entrées DS dans les
   enregistrements de votre propre zone. Les entrées DS de
   ``example.com`` se déclarent uniquement chez le registrar ; il faut
   les supprimer de la zone pour que tout redevienne fonctionnel. Seules
   les entrées DS d’un sous-domaine délégué (voir chapitre suivant sur
   les sous-domaines) ont leur place dans la zone.

.. _`_exemple_de_configuration_de_domaine`:

Exemple de configuration de domaine
-----------------------------------

Une fois la configuration terminée, les différents enregistrements du
domaine ressemblent à l’exemple ci-dessous. Il peut y avoir des
enregistrements supplémentaires pour les configurations DKIM, DMARC,
DNSSEC et Let’s Encrypt. Les entrées ``ns2`` n’existent que si vous avez
déclaré un second serveur de noms.

::

   example.com.         3600 A              1.2.3.4
   www                  3600 A              1.2.3.4
   mail                 3600 A              1.2.3.4
   ns1                  3600 A              1.2.3.4
   ns2                  3600 A              1.2.3.4
   webmail              3600 A              1.2.3.4
   autoconfig           3600 A              1.2.3.4
   autodiscover         3600 A              1.2.3.4
   ftp                  3600 CNAME          example.com.
   smtp                 3600 CNAME          mail.example.com.
   pop3                 3600 CNAME          mail.example.com.
   imap                 3600 CNAME          mail.example.com.
   example.com.         3600 NS             ns1.example.com.
   example.com.         3600 NS             ns2.example.com.
   example.com.         3600 MX    10       mail.example.com.
   _pop3s._tcp          3600 SRV   0 1 995  mail.example.com.
   _imaps._tcp          3600 SRV   0 1 993  mail.example.com.
   _submission._tcp     3600 SRV   0 1 465  mail.example.com.
   _imap._tcp           3600 SRV   0 0 0    .
   _pop3._tcp           3600 SRV   0 0 0    .
   _autodiscover._tcp   3600 SRV   0 1 443  autodiscover.example.com.
   example.com.         3600 TXT            "v=spf1 mx a ~all"

.. _`_création_dun_sous_domaine`:

Création d’un sous domaine
--------------------------

Supposons que vous êtes en train de créer un sous-domaine nommé
``sub.example.com``. Dans ce sous-domaine vous allez créer un ensemble
de sites web par exemple ``mail.sub.example.com`` ou
``blog.sub.example.com`` .

Un cas assez classique est que ce sous domaine est délégué à une machine
tierce.

Par exemple: ``example.com`` est installé sur un VPS quelque part sur
internet et ``sub.example.com`` est hébergé chez vous sur votre
Raspberry.

On suppose que votre domaine a été configuré en suivant la procédure du
chapitre précédent.

Rien de bien sorcier pour votre sous-domaine : vous devez créer sa zone
DNS sur votre Raspberry selon la même procédure mais avec le nom du
sous-domaine (``sub.example.com`` donc).

Vous aurez des actions complémentaires à effectuer sur le serveur qui
héberge la zone de votre domaine principal ``example.com`` :

1. Allez dans ``DNS`` de votre serveur de domaine principal

2. Sélectionnez le menu ``Zones`` puis le domaine ``example.com``

3. Choisissez l’onglet ``Records`` et créez:

   - un enregistrement de type ``NS`` avec une ``Zone`` ←
     ``sub.example.com.`` et un ``nameserver Hostname`` ←
     ``ns1.sub.example.com.``

   - un enregistrement de type ``NS`` avec une ``Zone`` ←
     ``sub.example.com.`` et un ``nameserver Hostname`` ←
     ``ns2.sub.example.com.``

   - un enregistrement de type ``A`` avec une ``IP_Address`` ←
     ``IPV4_NS1`` et un ``Hostname`` ← ``ns1.sub.example.com.``

   - un enregistrement de type ``A`` avec une ``IP_Address`` ←
     ``IPV4_NS2`` et un ``Hostname`` ← ``ns2.sub.example.com.``

     Ces deux derniers enregistrements se nomment des « glue records » :
     ils permettent de trouver l’adresse des serveurs de noms du
     sous-domaine. ``IPV4_NS1`` et ``IPV4_NS2`` sont les adresses IP
     publiques des serveurs DNS de ``sub.example.com`` (la même adresse
     si vous n’avez qu’un serveur).

   - Si vous ne connaissez pas l’adresse IPV4 publique, tapez dans un
     terminal texte de votre serveur ``sub.example.com`` :

     .. code:: bash

        wget -qO- http://ipecho.net/plain; echo

4. Si vous avez activé DNSSEC sur votre serveur DNS de
   ``sub.example.com`` vous devrez récupérer les entrées DS du champ
   ``DNSSEC DS-Data for registry`` de votre zone ``sub.example.com`` et
   créer dans votre zone ``example.com`` l’entrée suivante :

   - un enregistrement de type ``DS`` avec une ``Zone`` ←
     ``sub.example.com.`` et un champ ``data`` contenant
     ``<keytag> 13 2 <votre_digest_récupéré>``

     Recopiez exactement la ligne DS affichée par ISPConfig :
     ``<keytag>`` est le numéro de la clé, ``13`` l’algorithme
     (ECDSAP256SHA256) et ``2`` le type de condensat (SHA-256). Une
     entrée de type ``1`` (SHA-1) est obsolète et n’est plus nécessaire.

5. Allez sur le site `DNSSEC
   Analyzer <https://dnssec-debugger.verisignlabs.com/>`__.

6. Entrez votre nom de domaine ``sub.example.com`` et tapez sur
   "entrée".

Le site doit afficher pour les différentes zones le statut des clés et
signatures. Tout doit être au vert. Si ce n’est pas le cas, réessayez
dans une heure. S’il y a encore des problèmes vérifiez votre
configuration dans ISPConfig de votre domaine et de votre sous-domaine,
chez votre registrar (rubrique DNSSEC) ou regardez les logs d’ISPConfig
sur votre serveur pour y débusquer une erreur.

.. _domain-site:

Création d’un site web
----------------------

Dans la suite le site web sera nommé ``example.com``.

Vous devez avoir avant tout défini le "record" DNS associé au site (voir
`la création de domaine <#domain_dns>`__).

1. Aller dans "Sites"

   a. Aller dans le menu "Website" pour définir un site web

      i.   Cliquez sur "Add new website"

      ii.  Saisissez les informations:

           - ``Client:`` ← laisser vide ou mettre le client que vous
             avez créé.

           - ``IPv4-Address:`` ← mettre ``*``. Si vous mettez votre
             adresse IPV4 vous allez rencontrer quelques
             dysfonctionnements.

           - ``Domain:`` ← mettre ``example.com``

           - ``Auto-subdomain:`` ← sélectionner ``www.`` ou ``*.`` si
             l’on veut un certificat Let’s Encrypt wildcard

           - ``SSL:`` ← yes

           - ``Let’s Encrypt:`` ← yes

           - ``Php:`` ← Sélectionnez ``PHP-FPM``

           - Sélectionnez éventuellement aussi les coches ``Perl``,
             ``Python``, ``Ruby`` en fonction des technologies déployées
             sur votre site. Cela est indiqué dans la procédure
             d’installation du site.

      iii. Dans l’onglet ``redirect`` du même écran

           - ``SEO Redirect:`` ← Sélectionnez
             ``domain.tld ⇒ www.domain.tld``

           - ``Rewrite http to https:`` ← yes

      iv.  Dans l’onglet ``Statistics`` du même écran

           - ``Set Webstatistics password:`` ← `Saisissez un mot de
             passe généré <#pass_gen>`__

           - ``Repeat Password:`` ← ressaisissez le mot de passe

      v.   Dans l’onglet ``Backup`` du même écran

           - ``Backup interval:`` ← saisir ``weekly``

           - ``Number of backup copies:`` ← saisir ``1``

      vi.  Dans l’onglet ``Options``, il peut être utile pour certains
           types de site qui sont des redirections d’autres sites
           (locaux, d’autres machines ou de container docker) de saisir
           dans la zone ``Apache Directives:``

           - Pour un site en HTTP (attention dans ce cas, ce site doit
             être local ou dans un container pour des raisons de
             sécurité) :

             .. code:: apache

                <Proxy *>
                Require all granted
                </Proxy>

                ProxyRequests Off
                ProxyPass /stats !
                ProxyPass /.well-known/acme-challenge !

                # Original httpserver
                #

                SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
                ProxyPreserveHost    On

                # If websocket is in use
                ProxyPassMatch ^/(.+)/websocket ws://localhost[:port_number_if_any]/$1/websocket keepalive=On

                ProxyPass / http://localhost[:port_number_if_any]/[path_if_any]
                ProxyPassReverse / http://localhost[:port_number_if_any]/[path_if_any]

                RedirectMatch ^/$ https://www.example.com 

             - remplacer ``example.com`` par votre nom de domaine

               Remplacez ``[:port_number_if_any]`` et ``[path_if_any]``
               par le port et le chemin du service local vers lequel
               rediriger (par exemple ``:8000``), sans les crochets.

           - Pour un site en HTTPS :

             .. code:: apache

                <Proxy *>
                Require all granted
                </Proxy>

                ProxyRequests Off
                ProxyPass /stats !
                ProxyPass /.well-known/acme-challenge !

                # redirect from server
                #

                SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
                # Comment this out if no https required
                SSLProxyEngine On
                ProxyPreserveHost    On
                SSLProxyVerify none
                SSLProxyCheckPeerCN off
                SSLProxyCheckPeerName off
                SSLProxyCheckPeerExpire off

                ProxyPass / https://localhost[:port_number_if_any]/[path_if_any]
                ProxyPassReverse / https://localhost[:port_number_if_any]/[path_if_any]

                RedirectMatch ^/$ https://www.example.com 

             - remplacer ``example.com`` par votre nom de domaine

2. Vous pouvez maintenant tester la qualité de la connexion de votre
   site en allant sur: `SSL Server
   Test <https://www.ssllabs.com/ssltest>`__. Saisissez votre nom de
   domaine et cliquez sur ``Submit``. Votre site doit au moins être de
   ``Grade A``.

.. _subdomain-site:

Création d’un Site Vhost
------------------------

Dans la suite le sous-domaine sera nommé ``mail.example.com``.

Vous devez avoir avant tout défini le "record" DNS associé au site. Vous
ne pouvez définir un sous-domaine que si vous avez défini le `site web
racine <#domain-site>`__ auparavant.

1. Aller dans "Sites"

   a. Aller dans le menu "Subdomain(vhost)" pour définir un sous-domaine

      i.   Cliquez sur "Add Subdomain" pour un nouveau sous domaine

      ii.  Saisissez les informations:

           - ``Hostname:`` ← saisir ``mail``

           - ``Domain:`` ← mettre ``example.com``

           - ``web folder:`` ← saisir ``mail``

           - ``Auto-subdomain:`` ← sélectionner ``www.`` ou ``*.`` si
             l’on veut un certificat Let’s Encrypt wildcard

           - ``SSL:`` ← yes

           - ``Let’s Encrypt:`` ← yes

           - ``Php:`` ← Sélectionnez ``PHP-FPM``

           - Sélectionnez éventuellement aussi les coches ``Perl``,
             ``Python``, ``Ruby`` en fonction des technologies déployées
             sur votre site. Cela est indiqué dans la procédure
             d’installation du site.

      iii. Dans l’onglet ``redirect`` du même écran

           - ``Rewrite http to https:`` ← yes

      iv.  Dans l’onglet ``Statistics`` du même écran

           - ``Set Webstatistics password:`` ← `Saisissez un mot de
             passe généré <#pass_gen>`__

           - ``Repeat Password:`` ← Ressaisissez le mot de passe

      v.   Dans l’onglet ``Options``, il peut être utile pour certains
           types de site qui sont des redirections d’autres sites
           (locaux, d’autres machines ou de container docker) de saisir
           dans la zone ``Apache Directives:``

           - Pour un site en HTTP (attention dans ce cas, ce site doit
             être local ou dans un container pour des raisons de
             sécurité) :

             .. code:: apache

                <Proxy *>
                Require all granted
                </Proxy>

                ProxyRequests Off
                ProxyPass /stats !
                ProxyPass /.well-known/acme-challenge !

                # Original httpserver
                #

                SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
                ProxyPreserveHost    On

                ProxyPass / http://localhost[:port_number_if_any]/[path_if_any]
                ProxyPassReverse / http://localhost[:port_number_if_any]/[path_if_any]

                RedirectMatch ^/$ https://mail.example.com 

             - remplacer ``mail.example.com`` par le nom complet de
               votre sous-domaine

               Remplacez ``[:port_number_if_any]`` et ``[path_if_any]``
               par le port et le chemin du service local vers lequel
               rediriger (par exemple ``:8000``), sans les crochets.

           - Pour un site en HTTPS :

             .. code:: apache

                <Proxy *>
                Require all granted
                </Proxy>

                ProxyRequests Off
                ProxyPass /stats !
                ProxyPass /.well-known/acme-challenge !

                # redirect from server
                #

                SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
                # Comment this out if no https required
                SSLProxyEngine On
                ProxyPreserveHost    On

                ProxyPass / https://localhost[:port_number_if_any]/[path_if_any]
                ProxyPassReverse / https://localhost[:port_number_if_any]/[path_if_any]

                RedirectMatch ^/$ https://mail.example.com 

             - remplacer ``mail.example.com`` par le nom complet de
               votre sous-domaine

2. Vous pouvez maintenant tester la qualité de la connexion de votre
   site en allant sur: `SSL Server
   Test <https://www.ssllabs.com/ssltest>`__. Saisissez votre nom de
   domaine et cliquez sur ``Submit``. Votre site doit au moins être de
   ``Grade A``.

.. _`_associer_des_certificats_reconnus_à_vos_outils`:

Associer des certificats reconnus à vos outils
==============================================

Cette action est à effectuer une fois que vous avez créé votre domaine
principal et généré vos premiers certificats Let’s Encrypt dans
ISPConfig. Vous pouvez alors affecter ces certificats aux services de
base:

1. Vous devez avoir créé au préalable un site pour les domaines
   example.com et mail.example.com

2. `Loguez vous comme root sur le serveur <#root_login>`__

3. Liez le certificat d’ISPConfig avec celui du domaine créé.

   - Tapez :

     .. code:: bash

        cd /usr/local/ispconfig/interface/ssl/
        mv ispserver.crt ispserver.crt-$(date +"%y%m%d%H%M%S").bak
        mv ispserver.key ispserver.key-$(date +"%y%m%d%H%M%S").bak
        ln -s /var/www/clients/<clientx>/<webx>/ssl/<example.com>-le.crt ispserver.crt 
        ln -s /var/www/clients/<clientx>/<webx>/ssl/<example.com>-le.key ispserver.key 
        cat ispserver.{key,crt} > ispserver.pem
        chmod 600 ispserver.pem
        systemctl restart apache2

     - remplacez ``<example.com>`` par votre nom de domaine,
       ``<clientx>`` par votre numéro de client, ``<webx>`` par votre
       numéro de site web. L’information est facilement retrouvée dans
       l’interface d’ISPConfig en cliquant sur ``Sites`` → ``Website`` →
       ``<example.com>``. Le champ ``Document Root`` donne le début du
       chemin ``/var/www/clients/<clientx>/<webx>/``.

4. Liez le certificat de Postfix et Dovecot avec celui de Let’s Encrypt
   du site ``mail.example.com``

   - Tapez :

     .. code:: bash

        cd /etc/postfix/
        mv smtpd.cert smtpd.cert-$(date +"%y%m%d%H%M%S").bak
        mv smtpd.key smtpd.key-$(date +"%y%m%d%H%M%S").bak
        ln -s /var/www/clients/<clientx>/<weby>/ssl/mail.<example.com>-le.crt smtpd.cert 
        ln -s /var/www/clients/<clientx>/<weby>/ssl/mail.<example.com>-le.key smtpd.key 
        systemctl restart postfix
        systemctl restart dovecot

     - remplacez ``<example.com>`` par votre nom de domaine et
       ``<clientx>``/``<weby>`` par les valeurs du site
       ``mail.example.com``, trouvées comme à l’étape précédente.

5. Liez le certificat pour Pure-FTPd

   - Tapez :

     .. code:: bash

        cd /etc/ssl/private/
        mv pure-ftpd.pem pure-ftpd.pem-$(date +"%y%m%d%H%M%S").bak
        ln -s /usr/local/ispconfig/interface/ssl/ispserver.pem pure-ftpd.pem
        ln -s /usr/local/ispconfig/interface/ssl/dhparam4096.pem pure-ftpd-dhparams.pem
        chmod 600 pure-ftpd.pem
        systemctl restart pure-ftpd-mysql

6. Création d’un script de renouvellement automatique du fichier pem

   a. Installez la tâche cron (exécutée le 1\ :sup:`er` de chaque mois à
      2h00). Tapez :

      .. code:: bash

         crontab -e

   b. Ajoutez la ligne suivante:

      .. code:: bash

         00 02 1 * * /usr/local/bin/certif_update.sh

   c. Créez le fichier d’exécution périodique. Tapez :

      .. code:: bash

         vi /usr/local/bin/certif_update.sh

   d. Collez dans le fichier le code suivant:

      .. code:: bash

         #!/bin/bash

         cd /usr/local/ispconfig/interface/ssl/
         mv ispserver.pem ispserver.pem-$(date +"%y%m%d%H%M%S").bak
         cat ispserver.{key,crt} > ispserver.pem
         chmod 600 ispserver.pem
         chmod 600 /etc/ssl/private/pure-ftpd.pem
         cd /etc/postfix
         cat smtpd.{key,cert} > smtpd.pem
         chmod 600 smtpd.pem
         service pure-ftpd-mysql restart
         service monit restart 
         service postfix restart
         service dovecot restart
         service apache2 restart

      - supprimez cette ligne si vous n’avez pas installé Monit (option
        ``--monit`` de l’autoinstalleur).

   e. Sauvez et quittez. Tapez ensuite:

      .. code:: bash

         chmod +x /usr/local/bin/certif_update.sh

.. _`_surveillance_du_serveur_avec_munin_et_monit`:

Surveillance du serveur avec Munin et Monit
===========================================

.. _`_note_préliminaire`:

Note préliminaire
-----------------

Installez tout d’abord les paquets indispensables pour faire fonctionner
Munin avec Apache puis activez le module fcgid:

.. code:: bash

   apt install apache2 libcgi-fast-perl libapache2-mod-fcgid
   a2enmod fcgid

.. _`_installation_et_configuration_de_munin`:

Installation et configuration de Munin
--------------------------------------

Suivez les étapes ci-après:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez le paquet Munin. Tapez:

    .. code:: bash

       apt install munin munin-node munin-plugins-extra logtail libcache-cache-perl

3.  Votre configuration de Munin va utiliser une base de données
    MariaDB. Vous devez activer quelques plugins. Tapez:

    .. code:: bash

       cd /etc/munin/plugins
       ln -sf /usr/share/munin/plugins/mysql_bytes mysql_bytes
       ln -sf /usr/share/munin/plugins/mysql_innodb mysql_innodb
       ln -sf /usr/share/munin/plugins/mysql_queries mysql_queries
       ln -sf /usr/share/munin/plugins/mysql_slowqueries mysql_slowqueries
       ln -sf /usr/share/munin/plugins/mysql_threads mysql_threads

    Les plugins ``mysql_`` et ``mysql_isam_space_`` sont des plugins «
    joker » (le nom du lien doit se terminer par un suffixe) : ils
    seront configurés automatiquement par la commande
    ``munin-node-configure --shell`` décrite plus bas.

4.  Créez la base de données MariaDB de Munin. Tapez:

    .. code:: bash

       mysql -p

5.  Tapez le mot de passe mysql de root , puis dans mysql tapez:

    .. code:: mysql

       CREATE SCHEMA munin_innodb;
       USE munin_innodb
       CREATE TABLE something (anything int) ENGINE=InnoDB;
       GRANT SELECT ON munin_innodb.* TO 'munin'@'localhost' IDENTIFIED BY 'munin';
       FLUSH PRIVILEGES;
       EXIT;

6.  Editez ensuite le fichier de configuration de Munin. Tapez:

    .. code:: bash

       vi /etc/munin/munin.conf

7.  Décommentez les lignes débutant par: ``dbdir``, ``htmldir``,
    ``logdir``, ``rundir``, et ``tmpldir``. Les valeurs par défaut sont
    correctes.

8.  Munin affichera ce serveur sous le nom ``munin.example.com``.
    Toujours dans le fichier de configuration de munin, remplacez la
    directive ``[localhost.localdomain]`` par ``[munin.example.com]``.

9.  Une fois les commentaires enlevés et la ligne modifiée, le fichier
    de configuration doit ressembler à celui-ci:

    ::

       # Example configuration file for Munin, generated by 'make build'
       # The next three variables specifies where the location of the RRD
       # databases, the HTML output, logs and the lock/pid files. They all
       # must be writable by the user running munin-cron. They are all
       # defaulted to the values you see here.
       #
       dbdir /var/lib/munin
       htmldir /var/cache/munin/www
       logdir /var/log/munin
       rundir /var/run/munin
       # Where to look for the HTML templates
       #
       tmpldir /etc/munin/templates
       # Where to look for the static www files
       #
       #staticdir /etc/munin/static
       # temporary cgi files are here. note that it has to be writable by
       # the cgi user (usually nobody or httpd).
       #
       # cgitmpdir /var/lib/munin/cgi-tmp

       # (Exactly one) directory to include all files from.
       includedir /etc/munin/munin-conf.d
       [...]
       # a simple host tree
       [munin.example.com] 
        address 127.0.0.1
        use_node_name yes
       [...]

    - mettre à la place de ``example.com`` votre nom de domaine

10. Activez Munin dans Apache. Tapez:

    .. code:: bash

       a2enconf munin

11. Editez le fichier munin.conf d’Apache (c’est un lien vers
    ``/etc/munin/apache24.conf``). Tapez:

    .. code:: bash

       vi /etc/apache2/conf-enabled/munin.conf

12. Nous allons maintenant activer le module Munin dans Apache et
    définir une authentification basique.

13. Modifiez le fichier pour qu’il ressemble à celui ci-dessous:

    .. code:: apache

       ScriptAlias /munin-cgi/munin-cgi-graph /usr/lib/munin/cgi/munin-cgi-graph
       Alias /munin/static/ /var/cache/munin/www/static/

       <Directory /var/cache/munin/www>
           Options FollowSymLinks SymLinksIfOwnerMatch
           AuthUserFile /etc/munin/munin-htpasswd
           AuthName "Munin"
           AuthType Basic
           Require valid-user

       </Directory>

       <Directory /usr/lib/munin/cgi>
           AuthUserFile /etc/munin/munin-htpasswd
           AuthName "Munin"
           AuthType Basic
           Require valid-user
           Options FollowSymLinks SymLinksIfOwnerMatch
           <IfModule mod_fcgid.c>
               SetHandler fcgid-script
           </IfModule>
           <IfModule !mod_fcgid.c>
               SetHandler cgi-script
           </IfModule>
       </Directory>

       # ***** SETTINGS FOR CGI/CRON STRATEGIES *****

       # pick _one_ of the following lines depending on your "html_strategy"
       # html_strategy: cron (default)
       Alias /munin /var/cache/munin/www
       # html_strategy: cgi (requires the apache module "cgid" or "fcgid")
       #ScriptAlias /munin /usr/lib/munin/cgi/munin-cgi-html

14. Créez ensuite le fichier de mot de passe de munin:

    .. code:: bash

       htpasswd -c /etc/munin/munin-htpasswd admin

15. Tapez `votre mot de passe généré <#pass_gen>`__

16. Redémarrez apache. Tapez:

    .. code:: bash

       service apache2 restart

17. Vérifiez bien que IPV6 est activé. Si ce n’est pas le cas, le
    redémarrage de Munin peut échouer.

18. Redémarrez Munin. Tapez:

    .. code:: bash

       service munin-node restart

19. Attendez quelques minutes afin que Munin produise ses premiers
    fichiers de sortie, puis allez sur l’URL: http://example.com/munin/.
    Loguez vous avec le login ``admin`` et le mot de passe saisi plus
    haut.

.. _`_activez_les_plugins_de_munin`:

Activez les plugins de Munin
----------------------------

Sous Debian 13, les plugins adaptés aux services présents sont activés
automatiquement lors de l’installation de ``munin-node``. Les plugins
des services installés ensuite ne le sont pas. Pour vérifier:

1. Pour vérifier que la configuration est correcte. Tapez:

   .. code:: bash

      munin-node-configure --suggest

2. Une liste de plugins doit s’afficher à l’écran. La colonne ``used``
   indique que le plugin est activé. La colonne ``Suggestions`` indique
   que le serveur fait fonctionner un service qui peut être monitoré par
   ce module. Il faut créer un lien symbolique du module de
   ``/usr/share/munin/plugins`` dans ``/etc/munin/plugins`` pour
   l’activer.

3. Par exemple pour activer les modules apache\_\*:

   .. code:: bash

      cd /etc/munin/plugins
      ln -s /usr/share/munin/plugins/apache_accesses
      ln -s /usr/share/munin/plugins/apache_processes
      ln -s /usr/share/munin/plugins/apache_volume

4. Une autre manière simple de configurer munin est de taper:

   .. code:: bash

      cd /etc/munin/plugins
      munin-node-configure --shell --families=contrib,auto | sh -x

5. Redémarrez ensuite le service Munin. Tapez:

   .. code:: bash

      service munin-node restart

.. _`_installer_et_configurer_monit`:

Installer et configurer Monit
-----------------------------

Pour installer et configurer Monit, vous devez appliquer la procédure
suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Tapez:

    .. code:: bash

       apt install monit

3.  Maintenant nous devons éditer le fichier ``monitrc`` qui définira
    les services que l’on souhaite monitorer. Il existe de nombreux
    exemples sur le web et vous pourrez trouver de nombreuses
    configurations sur https://mmonit.com/monit/documentation/.

4.  Changez la configuration de Monit. Tapez:

    .. code:: bash

       vi /etc/monit/conf.d/monitrc.local

5.  Ajoutez dans le fichier cette configuration :

    ::

       set daemon 60
       set logfile syslog facility log_daemon
       set mailserver localhost
       set mail-format { from: monit@example.com } 
       set alert nom@example.com 
       set httpd port 2812
        with ssl {
          pemfile: /usr/local/ispconfig/interface/ssl/ispserver.pem 
        }
        allow admin:"my_password" 

    - remplacez my_password par `votre mot de passe
      généré <#pass_gen>`__

    - remplacer example.com par votre domaine et nom@example.com par
      votre email

    - certificat de l’interface ISPConfig, créé lors de l’installation
      d’ISPConfig. Sur une machine sans ISPConfig, indiquez un fichier
      PEM contenant la clé privée et le certificat (lisible uniquement
      par root).

6.  Placez-vous dans le répertoire des configurations actives de Monit.
    Tapez:

    .. code:: bash

       cd /etc/monit/conf-enabled

    .. note::

       Debian fournit aussi des configurations prêtes à l’emploi dans
       ``/etc/monit/conf-available``. N’activez pas celles des services
       décrits ci-dessous, sinon les services seraient définis deux
       fois.

7.  Créez ensuite un fichier pour Mariadb. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/mariadb

8.  Ajoutez dans le fichier cette configuration :

    ::

        check process mysqld with pidfile /var/run/mysqld/mysqld.pid
          group database
          group mysql
          start program = "/etc/init.d/mariadb start"
          stop  program = "/etc/init.d/mariadb stop"
          if failed host localhost port 3306 protocol mysql with timeout 15 seconds for 3 times within 4 cycles then restart
          if failed unixsocket /var/run/mysqld/mysqld.sock protocol mysql for 3 times within 4 cycles then restart
          if 5 restarts within 5 cycles then timeout
          depend mysql_bin
          depend mysql_rc

        check file mysql_bin with path /usr/sbin/mariadbd
          group mysql
          include /etc/monit/templates/rootbin

        check file mysql_rc with path /etc/init.d/mariadb
          group mysql
          include /etc/monit/templates/rootbin

9.  Créez ensuite un fichier pour Pureftpd. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/pureftpd

10. Ajoutez dans le fichier cette configuration :

    ::

       check process pureftpd with pidfile /var/run/pure-ftpd/pure-ftpd.pid
        start program = "/usr/sbin/service pure-ftpd-mysql start"
        stop program = "/usr/sbin/service pure-ftpd-mysql stop"
        if failed port 21 protocol ftp then restart
        if 5 restarts within 5 cycles then timeout

11. Créez ensuite un fichier pour named. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/named

12. Ajoutez dans le fichier cette configuration :

    ::

       check process named with pidfile /var/run/named/named.pid
        start program = "/usr/sbin/service named start"
        stop program = "/usr/sbin/service named stop"
        if failed host 127.0.0.1 port 53 type tcp protocol dns then restart
        if failed host 127.0.0.1 port 53 type udp protocol dns then restart
        if 5 restarts within 5 cycles then timeout

13. Créez ensuite un fichier pour sshd. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/sshd

14. Ajoutez dans le fichier cette configuration :

    ::

        check process sshd with pidfile /var/run/sshd.pid
         start program = "/etc/init.d/ssh start"
         stop program = "/etc/init.d/ssh stop"
         if failed host localhost port 22 with proto ssh then restart
         if 5 restarts within 5 cycles then timeout

15. Créez ensuite un fichier pour apache. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/apache2

16. Ajoutez dans le fichier cette configuration :

    ::

        check process apache with pidfile /var/run/apache2/apache2.pid
          start program = "/etc/init.d/apache2 start"
          stop program  = "/etc/init.d/apache2 stop"
          if 4 restarts within 20 cycles then timeout
          if failed host localhost port 80 with protocol http and request "/monit/token" with timeout 25 seconds for 4 times within 5 cycles then restart

17. Créez ensuite un fichier pour memcached. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/memcached

18. Ajoutez dans le fichier cette configuration :

    ::

        check process memcached with pidfile /var/run/memcached/memcached.pid
          start program = "/etc/init.d/memcached start"
          stop program  = "/etc/init.d/memcached stop"
          if failed host 127.0.0.1 port 11211 and protocol memcache then restart
          if cpu > 60% for 2 cycles then alert
          if cpu > 98% for 5 cycles then restart
          if 5 restarts within 20 cycles then timeout

19. Si vous utilisez un serveur NTP (sous Debian 13, le paquet ``ntp``
    est remplacé par ``ntpsec``), créez ensuite un fichier pour ntpd.
    Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/ntpd

20. Ajoutez dans le fichier cette configuration :

    ::

       check process ntpd with pidfile /run/ntpd.pid
        start program = "/usr/sbin/service ntpsec start"
        stop program = "/usr/sbin/service ntpsec stop"
        if failed host 127.0.0.1 port 123 type udp then restart
        if 5 restarts within 5 cycles then timeout

21. Créez ensuite un fichier pour dovecot. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/dovecot

22. Ajoutez dans le fichier cette configuration :

    ::

       check process dovecot with pidfile /var/run/dovecot/master.pid
        group mail
        start program = "/usr/sbin/service dovecot start"
        stop program = "/usr/sbin/service dovecot stop"
        if failed host localhost port 993 protocol imaps then restart
        if 5 restarts within 5 cycles then timeout

23. Créez ensuite un fichier pour postfix. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/postfix

24. Ajoutez dans le fichier cette configuration :

    ::

        check process postfix with pidfile /var/spool/postfix/pid/master.pid
          start program = "/etc/init.d/postfix start"
          stop  program = "/etc/init.d/postfix stop"
          if failed host localhost port 25 with protocol smtp for 2 times within 3 cycles then restart
          if 5 restarts within 5 cycles then timeout

25. Créez ensuite un fichier pour redis. Tapez:

    .. code:: bash

       vi /etc/monit/conf-enabled/redis

26. Ajoutez dans le fichier cette configuration :

    ::

       check process redis with pidfile /var/run/redis/redis-server.pid
         start program = "/usr/sbin/service redis-server start" with timeout 60 seconds
         stop program  = "/usr/sbin/service redis-server stop" with timeout 60 seconds
         if failed host 127.0.0.1 port 6379 then restart
         if totalmem > 500 Mb then alert
         if cpu > 60% for 2 cycles then alert
         if cpu > 98% for 5 cycles then restart
         if 2 restarts within 2 cycles then alert

27. La configuration est assez claire à lire. Pour obtenir des
    précisions, référez vous à la documentation de monit
    https://mmonit.com/monit/documentation/monit.html.

28. Dans la configuration pour apache, la configuration indique que
    monit doit aller chercher sur le port 80 un fichier dans
    ``/monit/token``. Nous devons donc créer ce fichier. Tapez:

    .. code:: bash

       mkdir /var/www/html/monit
       echo "hello" > /var/www/html/monit/token

29. Vérifiez la syntaxe de la configuration puis redémarrez Monit. Tapez
    :

    .. code:: bash

       monit -t
       service monit restart

30. Pour monitorer le statut des process en ligne de commande, tapez:

    .. code:: bash

       monit status

31. `Debloquez le port 2812 sur votre firewall <#firewall>`__

32. Maintenant naviguez sur le site https://example.com:2812/

33. Rentrez le login ``admin`` et le mot de passe choisi à la place de
    ``my_password``. Monit affiche alors les informations de monitoring
    du serveur.

.. _`_configuration_de_la_messagerie`:

Configuration de la messagerie
==============================

.. _`_configuration_de_lantispam_rspamd`:

Configuration de l’antispam rspamd
----------------------------------

``rspamd`` est réputé de meilleure qualité que ``Amavis`` dans la chasse
aux spams. C’est le filtre installé par défaut par l’autoinstalleur
d’ISPConfig ; si vous avez installé ISPConfig avec l’option
``--use-amavis``, vous pouvez décider de l’installer à la place
d’Amavis. Les étapes ci-dessous complètent la configuration de base
faite par ISPConfig ; elles restent optionnelles.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez les paquets Debian s’ils ne le sont pas déjà. Tapez:

    .. code:: bash

       apt install rspamd redis-server

3.  Loguez vous dans ISPConfig

4.  Activer Rspamd dans ISPConfig

    a. Allez dans la rubrique ``system`` → menu ``Server Config`` →
       Sélectionnez votre serveur → Onglet ``Mail``

    b. Dans le champ ``Content Filter``, sélectionnez ``Rspamd``

    c. Dans le champ ``Rspamd Password``, tapez votre mot de passe

    d. Cliquez sur ``Save``

    e. Revenez dans la rubrique ``system`` → menu ``Server Config`` →
       Sélectionnez votre serveur → Onglet ``Mail``

    f. Vous pouvez voir le mot de passe de connexion au serveur web
       Rspamd.

5.  Activez l’apprentissage automatique. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/classifier-bayes.conf

6.  insérez le texte suivant:

    ::

       backend = "redis";
       servers = "127.0.0.1";
       expire = 8640000;
       autolearn {
         spam_threshold = 6.0; # When to learn spam (score >= threshold and action is reject)
         junk_threshold = 4.0; # When to learn spam (score >= threshold and action is rewrite subject or add header, and has two or more positive results)
         ham_threshold = -0.5; # When to learn ham (score <= threshold and action is no action, and score is negative or has three or more negative results)
         check_balance = true; # Check spam and ham balance
         min_balance = 0.9; # Keep diff for spam/ham learns for at least this value
       }

       per_user = false;
       per_language = true;

7.  Activez Redis dans la configuration de Rspamd. Tapez:

    .. code:: bash

       echo 'write_servers = "127.0.0.1";' > /etc/rspamd/local.d/redis.conf
       echo 'read_servers = "127.0.0.1";' >> /etc/rspamd/local.d/redis.conf

8.  Fixez des seuils d’actions assez élevés pour analyser les spams. Le
    fichier ``metrics.conf`` étant obsolète, les seuils se définissent
    dans ``actions.conf``, sans bloc ``actions {}`` englobant. Tapez:

    .. code:: bash

       echo 'add_header = 5;' > /etc/rspamd/local.d/actions.conf
       echo 'greylist = 25;' >> /etc/rspamd/local.d/actions.conf
       echo 'reject = 50;' >> /etc/rspamd/local.d/actions.conf

    Si ISPConfig a déjà créé ce fichier, éditez-le plutôt que de
    l’écraser.

9.  Augmentez la taille de l’historique de Rspamd, activez la
    compression. Tapez:

    .. code:: bash

       echo "nrows = 2500;" > /etc/rspamd/local.d/history_redis.conf
       echo "compress = true;" >> /etc/rspamd/local.d/history_redis.conf
       echo "subject_privacy = false;" >> /etc/rspamd/local.d/history_redis.conf 

    - à basculer à ``true`` si vous avez des utilisateurs de votre
      serveur de mail souhaitant une compatibilité RGPD.

10. Vérifiez si l’émetteur est bien un serveur de mail. Tapez :

    .. code:: bash

       vi /etc/rspamd/local.d/mx_check.conf

11. Insérez le texte suivant:

    ::

       enabled = true;
       key_prefix = "rmx";
       symbol_bad_mx = "MX_INVALID";
       symbol_no_mx = "MX_MISSING";
       symbol_good_mx = "MX_GOOD";
       expire = 86400;
       expire_novalid = 7200;
       greylist_invalid = false;

12. Activez l’analyse par réseau de neurone. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/neural.conf

13. Insérez le texte suivant:

    ::

       enabled = true;

       rules {
         "LONG" {
           train {
             max_trains = 5000;
             max_usages = 200;
             max_iterations = 25;
             learning_rate = 0.01,
             spam_score = 10;
             ham_score = -2;
           }
           symbol_spam = "NEURAL_SPAM_LONG";
           symbol_ham = "NEURAL_HAM_LONG";
           ann_expire = 100d;
         }
         "SHORT" {
           train {
             max_trains = 100;
             max_usages = 2;
             max_iterations = 25;
             learning_rate = 0.01,
             spam_score = 10;
             ham_score = -2;
           }
           symbol_spam = "NEURAL_SPAM_SHORT";
           symbol_ham = "NEURAL_HAM_SHORT";
           ann_expire = 1d;
         }
       }

14. Créez les groupes associés. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/neural_group.conf

15. Insérez le texte suivant:

    ::

       symbols = {
         "NEURAL_SPAM_LONG" {
           weight = 1.0; # sample weight
           description = "Neural network spam (long)";
         }
         "NEURAL_HAM_LONG" {
           weight = -2.0; # sample weight
           description = "Neural network ham (long)";
         }
         "NEURAL_SPAM_SHORT" {
           weight = 0.5; # sample weight
           description = "Neural network spam (short)";
         }
         "NEURAL_HAM_SHORT" {
           weight = -1.0; # sample weight
           description = "Neural network ham (short)";
         }
       }

16. Enrichissez les headers des mails spams. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/milter_headers.conf

17. Insérez le texte suivant:

    ::

       # local.d/milter_headers.conf:

       # Options

       # Add "extended Rspamd headers" (default false) (enables x-spamd-result, x-rspamd-server & x-rspamd-queue-id routines)
       extended_spam_headers = true;

       # List of headers to be enabled for authenticated users (default empty)
       authenticated_headers = ["authentication-results"];

       # List of headers to be enabled for local IPs (default empty)
       local_headers = ["x-spamd-bar"];

       # Set false to always add headers for local IPs (default true)
       # skip_local = true;

       # Set false to always add headers for authenticated users (default true)
       # skip_authenticated = true;

       # Routines to use- this is the only required setting (may be omitted if using extended_spam_headers)
       use = ["x-spamd-bar", "x-spam-level", "x-spam-status", "authentication-results", "remove-headers"];

       # this is where we may configure our selected routines
       routines {
         remove-headers {
           headers {
             "X-Spam" = 0;
             "X-Spamd-Bar" = 0;
             "X-Spam-Level" = 0;
             "X-Spam-Status" = 0;
             "X-Spam-Flag" = 0;
           }
         }
         # other routines...
       }
       custom {
         # user-defined routines: more on these later
       }

18. Créez une configuration pour le protocole arc. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/arc.conf

19. Insérez le texte suivant:

    ::

       sign_authenticated = false;
       sign_inbound = true;
       sign_local = false;
       use_domain = "header";
       try_fallback = false;
       use_esld = false;
       path_map = "/etc/rspamd/local.d/dkim_domains.map";
       selector_map = "/etc/rspamd/local.d/dkim_selectors.map";

20. Si vous voulez changer le mot de passe de l’interface web sans
    passer par ISPConfig, créez un hash de mot de passe. Tapez:

    .. code:: bash

       rspamadm pw

21. Entrez `votre mot de passe généré <#pass_gen>`__. Une hash phrase
    est générée.

22. Copiez la.

23. Remplacez celle déjà présente dans
    ``/etc/rspamd/local.d/worker-controller.inc``

    .. code:: bash

       vi /etc/rspamd/local.d/worker-controller.inc

24. Remplacez le texte entre guillemets sur la ligne
    ``password = "$2$g95yw…​…​dq3c5byy";`` par le texte copié.

    .. note::

       ce fichier est généré par ISPConfig à partir du champ
       ``Rspamd Password`` : il peut être réécrit lors d’une mise à jour
       d’ISPConfig. Le plus simple est de changer le mot de passe dans
       ISPConfig.

25. Si vous avez installé l’antivirus ClamAV, créez un fichier pour la
    configuration:

    .. code:: bash

       vi /etc/rspamd/local.d/antivirus.conf

26. Insérez le texte suivant :

    ::

       clamav {
           # If set force this action if any virus is found (default unset: no action is forced)
           #action = "reject";
           # Scan mime_parts separately - otherwise the complete mail will be transferred to AV Scanner
           scan_mime_parts = true;
           # Scanning Text is suitable for some av scanner databases (e.g. Sanesecurity)
           scan_text_mime = true;
           scan_image_mime = true;
           # If `max_size` is set, messages > n bytes in size are not scanned
           #max_size = 20000000;
           # symbol to add (add it to metric if you want non-zero weight)
           symbol = "CLAM_VIRUS";
           # type of scanner: "clamav", "fprot", "sophos" or "savapi"
           type = "clamav";
           # For "savapi" you must also specify the following variable
           #product_id = 12345;
           # You can enable logging for clean messages
           #log_clean = true;
           # servers to query (if port is unspecified, scanner-specific default is used)
           # can be specified multiple times to pool servers
           # can be set to a path to a unix socket
           # Enable this in local.d/antivirus.conf
           #servers = "127.0.0.1:3310";
           servers = "/var/run/clamav/clamd.ctl";
           # if `patterns` is specified virus name will be matched against provided regexes and the related
           # symbol will be yielded if a match is found. If no match is found, default symbol is yielded.
           patterns {
             # symbol_name = "pattern";
             JUST_EICAR = "^Eicar-Test-Signature$";
           }
           patterns_fail {
             # symbol_name = "pattern";
             CLAM_PROTOCOL_ERROR = '^unhandled response';
           }
           # `whitelist` points to a map of IP addresses. Mail from these addresses is not scanned.
           whitelist = "/etc/rspamd/antivirus.wl";
       }

27. Définissez des groupes. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/groups.conf

28. Insérez le texte suivant :

    ::

       group "antivirus" {
           .include(try=true; priority=1; duplicate=merge) "$LOCAL_CONFDIR/local.d/antivirus_group.conf"
           .include(try=true; priority=10) "$LOCAL_CONFDIR/override.d/antivirus_group.conf"
       }

29. Définissez les détections de virus. Tapez:

    .. code:: bash

       vi /etc/rspamd/local.d/antivirus_group.conf

30. Insérez le texte suivant :

    ::

       subject = "***SPAM*** %s";
       symbols = {
               "CLAM_VIRUS" {
                       weight = 50;
                       description = "Clamav has found a virus.";
               }
               "JUST_EICAR" {
                       weight = 50;
                       description = "Clamav has found a virus.";
               }
               "R_DUMMY" {
                       weight = 0.0;
                       description = "Dummy symbol";
               }
       }

31. Ajuster les permissions. Tapez:

    .. code:: bash

       chmod 755 /etc/rspamd/local.d/maps.d

32. Vérifiez la configuration puis redémarrez Rspamd. Tapez:

    .. code:: bash

       rspamadm configtest
       systemctl restart rspamd

    ``rspamadm configtest`` doit afficher ``syntax OK``.

33. Rendez l’interface web de Rspamd accessible sur un nom d’hôte dédié
    (``rspamd.example.com``) :

34. Activez les modules proxy dans Apache. Tapez:

    .. code:: bash

       a2enmod proxy proxy_http
       systemctl restart apache2

35. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
    Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

    a. Cliquez sur ``A`` et saisissez:

       - ``Hostname:`` ← Tapez ``rspamd``

       - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP
         de votre serveur

    b. Cliquez sur ``Save``

36. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
    configurateur de ``sites``.

    a. Lui donner le nom ``rspamd``.

    b. Le faire pointer vers le web folder ``rspamd``.

    c. Sélectionnez ``None`` dans ``Auto-subdomain``

    d. Activer ``let’s encrypt SSL``

    e. Activer ``PHP-FPM`` pour PHP

    f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

    g. Laisser le reste par défaut.

    h. Dans l’onglet Options, dans la boîte ``Apache Directives:``
       saisir le texte suivant:

       .. code:: apache

          <Proxy *>
          Require all granted
          </Proxy>

          ProxyRequests Off
          ProxyPass /stats !
          ProxyPass /.well-known/acme-challenge !

          # redirect from server
          #

          SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
          # Comment this out if no https required
          SSLProxyEngine On
          ProxyPreserveHost    On
          SSLProxyVerify none
          SSLProxyCheckPeerCN off
          SSLProxyCheckPeerName off
          SSLProxyCheckPeerExpire off

          ProxyPass /rspamd https://example.com:8081/rspamd/ 
          ProxyPass / https://example.com:8081/rspamd/ 
          ProxyPassReverse / https://example.com:8081/rspamd/ 

          RedirectMatch ^/$ https://rspamd.example.com 

       - remplacer ``example.com`` par votre nom de domaine

37. En pointant sur le site ``rspamd.example.com``, et en utilisant le
    mot de passe saisi plus haut vous pouvez accéder aux fonctions de
    l’outil.

38. Activez l’apprentissage par déplacement

    a. Couplé avec Dovecot, Rspamd nous propose de pouvoir apprendre
       également en fonction des actions des utilisateurs. Si un mail
       est déplacé vers le répertoire Junk, il sera appris comme tel et
       au contraire, s’il est sorti du répertoire Junk vers autre chose
       que la corbeille, il sera appris comme Ham.

    b. Debian 13 (trixie) fournit Dovecot 2.4, dont la syntaxe de
       configuration est incompatible avec celle de Dovecot 2.3 (Debian
       12). La configuration ci-dessous utilise la syntaxe 2.4.
       ISPConfig (3.3.1 et suivants) inclut dans
       ``/etc/dovecot/dovecot.conf`` le fichier
       ``/etc/dovecot/conf.d/99-ispconfig-custom-config.conf`` ;
       vérifiez-le avec ``grep 99-ispconfig /etc/dovecot/dovecot.conf``.
       Éditez ce fichier. Tapez:

       .. code:: bash

          vi /etc/dovecot/conf.d/99-ispconfig-custom-config.conf

       .. note::

          ce fichier est régénéré par ``ispconfig_update.sh`` à partir
          du modèle
          ``/usr/local/ispconfig/server/conf-custom/install/dovecot_custom.conf.master``.
          Mettez-y le même contenu pour ne pas le perdre lors d’une mise
          à jour d’ISPConfig.

    c. Ajoutez le texte suivant :

       ::

          sieve_plugins {
            sieve_imapsieve = yes
            sieve_extprograms = yes
          }

          sieve_global_extensions {
            vnd.dovecot.pipe = yes
            vnd.dovecot.environment = yes
          }

          sieve_pipe_bin_dir = /etc/dovecot/sieve

          # From elsewhere to Junk folder
          mailbox Junk {
            sieve_script report-spam {
              type = before
              cause = copy
              path = /etc/dovecot/sieve/report-spam.sieve
            }
          }

          # From Junk folder to elsewhere
          imapsieve_from Junk {
            sieve_script report-ham {
              type = before
              cause = copy
              path = /etc/dovecot/sieve/report-ham.sieve
            }
          }

          protocol imap {
            mail_plugins {
              imap_sieve = yes
            }
          }

    d. Créez un répertoire sieve et éditez report-ham.sieve. Tapez:

       .. code:: bash

          mkdir -p /etc/dovecot/sieve/
          vi /etc/dovecot/sieve/report-ham.sieve

    e. Insérez le texte suivant:

       ::

          require ["vnd.dovecot.pipe", "copy", "imapsieve", "environment", "variables"];

          if environment :matches "imap.mailbox" "*" {
          set "mailbox" "${1}";
          }

          if string "${mailbox}" "Trash" {
          stop;
          }

          if environment :matches "imap.user" "*" {
          set "username" "${1}";
          }

          pipe :copy "train-ham.sh" [ "${username}" ];

    f. Éditez report-spam.sieve. Tapez:

       .. code:: bash

          vi /etc/dovecot/sieve/report-spam.sieve

    g. Insérez le texte suivant:

       ::

          require ["vnd.dovecot.pipe", "copy", "imapsieve", "environment", "variables"];

          if environment :matches "imap.user" "*" {
          set "username" "${1}";
          }

          pipe :copy "train-spam.sh" [ "${username}" ];

    h. Créez les scripts et rétablissez les droits et permissions.
       Compilez les règles. Tapez:

       .. code:: bash

          echo "exec /usr/bin/rspamc learn_ham" > /etc/dovecot/sieve/train-ham.sh
          echo "exec /usr/bin/rspamc learn_spam" > /etc/dovecot/sieve/train-spam.sh
          sievec /etc/dovecot/sieve/report-ham.sieve
          sievec /etc/dovecot/sieve/report-spam.sieve
          chmod +x /etc/dovecot/sieve/train-*
          chown -R vmail:vmail /etc/dovecot/sieve

    i. On en profite pour ajouter un petit script qui informe
       l’utilisateur de l’atteinte de son quota. Repérez d’abord le nom
       du quota défini par ISPConfig. Tapez:

       .. code:: bash

          doveconf -n | grep '^ *quota '

    j. Ajoutez à la fin du fichier
       ``/etc/dovecot/conf.d/99-ispconfig-custom-config.conf`` le texte
       suivant:

       ::

          quota "User quota" { 
            warning warn-90 {
              quota_storage_percentage = 90
              execute quota-warning {
                args = 90 %{user}
              }
            }
          }

          service quota-warning {
            executable = script /usr/local/bin/quota-warning.sh
            user = vmail
            unix_listener quota-warning {
              user = vmail
            }
          }

       - remplacez ``"User quota"`` par le nom du quota affiché par la
         commande précédente.

    k. Créez le fichier de script :

       .. code:: bash

          vi /usr/local/bin/quota-warning.sh

    l. Insérez le texte suivant:

       .. code:: bash

          #!/usr/bin/env bash

          PERCENT=${1}
          USER=${2}

          cat << EOF | /usr/lib/dovecot/dovecot-lda -d "$USER" -o quota_enforce=no
          From: postmaster@example.com 
          Subject: Votre boite mail est presque pleine

          Votre boite est pleine à plus de ${PERCENT}%. Faut faire du ménage mon ami !
          EOF

       - remplacer example.com par votre nom de domaine.

    m. Changez les permissions :

       .. code:: bash

          chmod +x /usr/local/bin/quota-warning.sh
          chown vmail /usr/local/bin/quota-warning.sh

    n. Vérifiez la configuration puis redémarrez dovecot. Tapez:

       .. code:: bash

          doveconf -n > /dev/null && systemctl restart dovecot

    o. Lorsque vous déplacez un mail du répertoire Inbox vers le
       répertoire Junk ou vice-versa, les fichiers ``/var/log/mail.log``
       et ``/var/log/rspamd/rspamd.log`` doivent montrer les actions de
       recalcul des spams.

39. Enfin, vous pouvez désactiver amavisd si vous le souhaitez et s’il
    est installé sur votre système (vérifiez d’abord que ``Rspamd`` est
    bien sélectionné comme ``Content Filter`` dans ISPConfig, comme
    indiqué plus haut). Tapez:

    .. code:: bash

       systemctl disable --now amavis

.. _mail_server_conf:

Création du serveur de messagerie
---------------------------------

Pour créer un serveur de messagerie:

1.  Assurez-vous d’avoir créé la zone DNS du domaine. Si ce n’est pas le
    cas déroulez tout d’abord la procédure de `création de
    domaines <#domain_dns>`__

2.  Allez dans la rubrique ``Email``. Sélectionnez ensuite le menu
    ``Domain``

3.  Cliquez sur ``Add new Domain``

4.  Saisissez le nom de domaine (``example.com``).

5.  Cliquez sur ``Save``

6.  Attendez quelques secondes la fin de configuration puis rouvrez la
    configuration de votre domaine mail.

7.  Cliquez sur l’onglet ``DomainKeys Identified Mail (DKIM)``

8.  Cliquez sur ``enable DKIM``

9.  Cliquez sur ``Generate DKIM Private-key`` puis sur ``Save``.
    L’enregistrement DNS DKIM (``default._domainkey``) est ajouté
    automatiquement dans la zone si celle-ci est gérée par ISPConfig.

10. Une fois cela fait, allez dans la rubrique ``DNS``, menu ``Zones``,
    sélectionnez ``example.com`` puis l’onglet ``Records`` et cliquez
    sur le bouton ``DMARC``.

11. Gardez le paramétrage par défaut et sauvegardez. La politique DMARC
    pourra être affinée plus tard (voir le chapitre sur la surveillance
    du statut de spammer).

12. Faites de même avec le bouton ``SPF`` mais sélectionnez le mécanisme
    ``softfail``. Si un enregistrement SPF (``TXT v=spf1 …​``) existe
    déjà (créé par le template), éditez-le plutôt que d’en créer un
    second : un domaine ne doit avoir qu’un seul enregistrement SPF.

13. Votre serveur est créé et protégé contre les spams (entrants et
    sortants).

.. _`_finaliser_la_sécurisation_de_votre_serveur_de_mail`:

Finaliser la sécurisation de votre serveur de mail
--------------------------------------------------

Afin de mieux sécuriser votre serveur de mail, appliquez les opérations
suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Éditez le fichier ``main.cf``. Tapez:

   .. code:: bash

      vi /etc/postfix/main.cf

3. Recherchez ``myhostname`` et remplacez la ligne par:

   .. code:: ini

      myhostname = mail.example.com 

   - Remplacer ``example.com`` par votre nom de domaine.

4. Redémarrez Postfix. Tapez:

   .. code:: bash

      systemctl restart postfix

5. Vous pouvez ajouter une signature DKIM. Si vous utilisez ISPConfig,
   cette opération est effectuée automatiquement (voir la création du
   serveur de messagerie) et cette étape est à sauter :

   - DKIM est une méthode d’authentification du courrier électronique
     conçue pour détecter l’usurpation d’adresse électronique. Elle
     permet au serveur de réception de vérifier l’origine d’un courrier
     électronique en y apposant une signature numérique. La vérification
     de la signature est effectuée à l’aide de la clé publique du
     signataire publiée dans le DNS. Elle peut être utilisée pour
     détecter les courriels frauduleux.

   - Créez un nouveau répertoire pour stocker la clé DKIM et générez une
     nouvelle paire de clés DKIM à l’aide de l’utilitaire ``rspamadm``.
     Dans l’exemple suivant, nous utilisons ``default`` comme sélecteur
     DKIM:

     .. code:: bash

        mkdir -p /var/lib/rspamd/dkim/
        rspamadm dkim_keygen -d example.com -s default -b 2048 -k /var/lib/rspamd/dkim/example.com.dkim.key > /var/lib/rspamd/dkim/example.com.dkim.key.pub 
        chown -R _rspamd:_rspamd /var/lib/rspamd/dkim
        chmod 600 /var/lib/rspamd/dkim/example.com.dkim.key 

     - remplacez ``example.com`` par votre nom de domaine.

   - Vous trouverez deux fichiers dans le répertoire :

     - ``example.com.dkim.key`` - Le fichier de clé privée

     - ``example.com.dkim.key.pub`` - L’enregistrement DNS contenant la
       clé publique

   - Éditez le fichier ``/etc/rspamd/local.d/dkim_domains.map`` et
     ajoutez:

     ::

        example.com /var/lib/rspamd/dkim/example.com.dkim.key 

     - remplacez ``example.com`` par votre nom de domaine.

   - Éditez le fichier ``/etc/rspamd/local.d/dkim_selectors.map`` et
     ajoutez:

     ::

        example.com default 

     - remplacez ``example.com`` par votre nom de domaine.

   - Référencez ces deux fichiers dans
     ``/etc/rspamd/local.d/dkim_signing.conf`` et redémarrez Rspamd
     (``systemctl restart rspamd``):

     ::

        path_map = "/etc/rspamd/local.d/dkim_domains.map";
        selector_map = "/etc/rspamd/local.d/dkim_selectors.map";

   - Ajoutez une entrée DNS avec le texte suivant:

     ::

        default._domainkey.example.com. 3600  IN  TXT   "v=DKIM1; t=s; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtBdWvMUlDmlAzZWTMhyheOmcewA4DFx+nMHI+3baOuJWt3/v7CdrX+egisWD5jwRzi/wN18kWR4kG/5rQKpIQLjurQrzqPO9i1Bub9O+VZWw0ldCAVNjKtkoFfgEErePMnKX/9Qjje+rqrH9oHSC+RK0z2Dvj3+WQIDAQAB" 

     - remplacez ``example.com`` par votre nom de domaine et remplacez
       le contenu derrière ``p=`` par le contenu derrière ``p=`` présent
       dans le fichier ``/var/lib/rspamd/dkim/example.com.dkim.key.pub``

   - Ajouter si ce n’est pas le cas une entrée DNS pour le SPF:

     ::

        v=spf1 mx a a:mail.example.com a:mail.other.example.com  include:mail.toto.com -all 

     - remplacez ``example.com`` par votre nom de domaine. Vous pouvez
       rajouter autant d’entrées ``a:`` ou ``include:`` que nécessaire
       si vous avez des serveurs de mail secondaires qui peuvent relayer
       des mails pour ce domaine. La valeur ``-all`` interdira à tout
       autre domaine ou adresse IP d’envoyer des mails pour votre
       domaine. Un domaine ne doit avoir qu’un seul enregistrement SPF.

6. Optionnel : pour recevoir des rapports sur les échecs de chiffrement
   TLS des serveurs qui vous envoient des mails (TLS-RPT, RFC 8460),
   ajoutez dans la zone DNS un enregistrement ``TXT`` nommé
   ``_smtp._tls`` avec le texte suivant:

   ::

      v=TLSRPTv1; rua=mailto:tlsrpt@example.com 

   - remplacez ``example.com`` par votre nom de domaine ; l’adresse
     ``tlsrpt@`` doit exister (boîte ou redirection).

7. Vous pouvez le tester en allant sur le site
   `MxToolbox <https://mxtoolbox.com/diagnostic.aspx>`__.

   - Entrez le nom de host de votre serveur de mail:
     ``mail.example.com`` .

   - cliquez sur ``test Email Server``

   - Tout doit être correct sauf éventuellement le reverse DNS qui doit
     être configuré pour pointer vers ``mail.example.com`` .

8. Testez votre email sur le site `Phishing
   Scorecard <https://dmarcadvisor.com/phishing-scorecard/>`__

   - Entrez votre adresse mail: ``admin@example.com``

   - Entrez votre nom de domaine: ``example.com``

   - Entrez votre clé dkim: ``default``

9. Enfin, vous pouvez tester votre statut de spammer potentiel en allant
   sur le site `Newsletter Spam test <https://www.mail-tester.com/>`__

   - suivez les instructions (envoi d’un email à l’adresse donnée)

   - le site vous donnera des informations intéressantes sur la
     configuration du serveur et des informations complémentaires liées
     au contenu du mail. Pour ces dernières ne pas en tenir compte.

.. _`_surveillance_du_statut_de_spammer`:

Surveillance du statut de Spammer
---------------------------------

Il est nécessaire aujourd’hui de surveiller le statut de votre serveur
de mail et de vérifier notamment si votre configuration SPF, DKIM et
DMARC est correctement comprise par les serveurs de mails les plus
connus comme Gmail, Yahoo, Hotmail …​

Pour cela un peu de configuration est nécessaire.

En premier, il faut créer un compte:

1. Allez sur le site `Dmarcian <https://dmarcian.com>`__

2. Cliquez sur ``Sign up`` et choisissez l’offre gratuite ``Personal``
   (réservée à un usage personnel non commercial ; vérifiez ses
   conditions actuelles sur le site)

3. Choisissez votre région, ``Europe`` par exemple.

4. Enregistrez votre compte (mail, mot de passe) et votre nom de domaine
   ``example.com``

5. Notez bien les deux adresses email qui vont vous être données par
   dmarcian : une de la forme ``xyzabcd@ag.dmarcian.eu`` pour la
   réception des rapports agrégés (``rua``) et une de la forme
   ``xyzabcd@fr.dmarcian.eu`` pour les rapports d’échec détaillés
   (``ruf``, dits « forensic »).

Ensuite, vous devez modifier votre configuration DMARC:

1.  Allez dans ``DNS`` de votre serveur de domaine principal

2.  Sélectionnez le menu ``Zones`` puis le domaine ``example.com``

3.  Choisissez l’onglet ``Records`` et éditez l’entrée ``TXT`` nommée
    ``_dmarc`` (créée lors de la `création du serveur de
    messagerie <#mail_server_conf>`__)

4.  Modifiez le champ ``Text`` avec :
    ``v=DMARC1;p=reject;sp=quarantine;pct=100;rua=mailto:abuse@example.com;ruf=mailto:forensic@example.com``.
    On remplacera bien le domaine ``example.com`` par son propre
    domaine. Si vous n’êtes pas sûr que tous vos mails légitimes sont
    signés DKIM et couverts par le SPF, commencez par ``p=none`` (simple
    surveillance) quelques semaines, puis passez à ``quarantine`` puis
    ``reject`` une fois les rapports propres.

5.  Allez ensuite dans ``Email``

6.  Allez dans le menu ``Email Forward``

7.  Cliquez sur ``Add new Email Forward``

8.  Saisissez dans ``Email`` la valeur ``abuse``

9.  Saisissez dans Destination Email sur 2 lignes l’adresse de votre
    mail de réception interne et l’adresse mail qui vous a été fournie
    par ``dmarcian.com`` pour l’adresse abuse ( de la forme
    ``xyzabcd@ag.dmarcian.eu`` )

10. Cliquez sur ``Save``

11. Cliquez sur ``Add new Email Forward``

12. Saisissez dans ``Email`` la valeur ``forensic``

13. Saisissez dans Destination Email sur 2 lignes l’adresse de votre
    mail de réception interne et l’adresse mail qui vous a été fournie
    par ``dmarcian.com`` pour l’adresse forensic ( de la forme
    ``xyzabcd@fr.dmarcian.eu`` )

14. Cliquez sur ``Save``

15. Le site ``dmarcian.com`` va commencer à recevoir tous les comptes
    rendus de mails refusés par les destinataires de messagerie et
    élaborer des statistiques ainsi que des comptes rendus que vous
    pourrez consulter sur votre compte.

Il est intéressant de vérifier votre statut de spammer en vérifiant les
différentes blacklist qui existent.

Pour cela allez sur le site `Email Blacklist
Check <https://mxtoolbox.com/blacklists.aspx>`__ entrez votre nom de
domaine ``example.com`` et cliquez sur le bouton ``Blacklist Check``.

Tous les sites doivent indiquer que votre domaine n’est pas blacklisté.

.. _`_création_de_lautoconfig_pour_thunderbird_et_android`:

Création de l’autoconfig pour Thunderbird et Android
----------------------------------------------------

Cette procédure est utilisée par Thunderbird et Android pour configurer
automatiquement les paramètres de la messagerie.

Appliquez la procédure suivante:

1.  Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
    configurateur de sites.

    a. Lui donner le nom ``autoconfig``.

    b. Le faire pointer vers le web folder ``autoconfig``.

    c. Sélectionnez ``None`` dans ``Auto-subdomain``

    d. Activer ``let’s encrypt SSL``

    e. Activer ``PHP-FPM`` pour PHP

    f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

    g. Laisser le reste par défaut.

    h. Dans l’onglet Options, dans la boîte ``Apache Directives:``
       saisir le texte suivant:

       .. code:: apache

          <FilesMatch "^.+\.xml$">
                  SetHandler "proxy:unix:/run/php/php8.4-fpm.sock|fcgi://localhost" 
          </FilesMatch>

          <FilesMatch "^.+\.json$">
                  SetHandler "proxy:unix:/run/php/php8.4-fpm.sock|fcgi://localhost" 
          </FilesMatch>

          AddHandler application/x-httpd-php .php .xml .json

          <IfModule mod_speling.c>
              CheckCaseOnly on
              CheckSpelling on
          </IfModule>

       - Mettez bien ici la version de PHP-FPM utilisée par le site.
         Dans l’exemple c’est la 8.4, version par défaut de Debian 13
         (trixie). La liste des sockets disponibles s’obtient avec
         ``ls /run/php/``.

    i. Sauver.

2.  `Loguez vous comme root sur le serveur <#root_login>`__

3.  Éditez le fichier ``/etc/php/8.4/fpm/pool.d/www.conf`` (mettez votre
    version choisie à la place de 8.4).

4.  Dans le fichier, recherchez ``security.limit_extensions``,
    décommentez la ligne si besoin et modifiez-la ainsi:

    .. code:: ini

       security.limit_extensions = .php .php3 .php4 .php5 .php7 .xml .json

5.  Redémarrez PHP-FPM. Tapez:

    .. code:: bash

       systemctl restart php8.4-fpm

6.  Dans le répertoire ``/var/www/autoconfig.<example.com>/autoconfig/``
    créez un répertoire ``mail``. Donnez-lui les permissions 755 et
    affectez-lui les mêmes propriétaires que les autres fichiers du
    répertoire (affichés par ``ls -l``). Tapez:

    .. code:: bash

       cd /var/www/autoconfig.example.com 
       mkdir -p autoconfig/mail
       chmod 755 autoconfig/mail
       chown web1:client0 autoconfig/mail 

    - remplacer web1:client0 par les permissions du répertoire
      ``/var/www/autoconfig.example.com``

    - remplacez ``example.com`` par votre nom de domaine

7.  À l’intérieur de ce répertoire, éditez un fichier
    ``config-v1.1.xml``. Tapez:

    .. code:: bash

       vi autoconfig/mail/config-v1.1.xml

8.  Y coller:

    .. code:: xml

       <?php
       header('Content-Type: application/xml');
       ?>
       <?xml version="1.0" encoding="UTF-8"?>

       <clientConfig version="1.1">
        <emailProvider id="example.com"> 
          <domain>example.com</domain>  
          <displayName>Example Mail</displayName> 
          <displayShortName>Example</displayShortName> 
          <incomingServer type="imap">
            <hostname>mail.example.com</hostname> 
            <port>993</port>
            <socketType>SSL</socketType>
            <authentication>password-cleartext</authentication>
            <username>%EMAILADDRESS%</username>
          </incomingServer>
          <incomingServer type="pop3">
            <hostname>mail.example.com</hostname> 
            <port>995</port>
            <socketType>SSL</socketType>
            <authentication>password-cleartext</authentication>
            <username>%EMAILADDRESS%</username>
          </incomingServer>
          <outgoingServer type="smtp">
            <hostname>mail.example.com</hostname> 
            <port>465</port>
            <socketType>SSL</socketType>
            <authentication>password-cleartext</authentication>
            <username>%EMAILADDRESS%</username>
          </outgoingServer>
          <outgoingServer type="smtp">
            <hostname>mail.example.com</hostname> 
            <port>587</port>
            <socketType>STARTTLS</socketType>
            <authentication>password-cleartext</authentication>
            <username>%EMAILADDRESS%</username>
          </outgoingServer>
        </emailProvider>
       </clientConfig>

    - mettre à la place de ``example.com`` votre nom de domaine

    - mettre ici votre libellé long pour votre nom de messagerie

    - mettre ici un libellé court pour votre nom de messagerie

9.  Donnez la permission en lecture seule et affectez les propriétaires.
    Tapez:

    .. code:: bash

       chmod 644 autoconfig/mail/config-v1.1.xml
       chown web1:client0 autoconfig/mail/config-v1.1.xml 

    - remplacer web1:client0 par les permissions du répertoire
      ``/var/www/autoconfig.example.com``

10. Pointez votre navigateur sur
    https://autoconfig.example.com/mail/config-v1.1.xml : le contenu XML
    doit s’afficher (remplacez ``example.com`` par votre nom de
    domaine).

.. _`_création_dautodiscover_pour_outlook`:

Création d’autodiscover pour Outlook
------------------------------------

Outlook utilise un autre mécanisme pour se configurer automatiquement.
Il est basé sur l’utilisation du nom de sous-domaine ``autodiscover``.
Cette méthode ne fonctionne pas avec le nouvel Outlook (versions
récentes basées sur le web).

Appliquez la procédure suivante:

1.  Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
    configurateur de sites.

    a. Lui donner le nom ``autodiscover``.

    b. Le faire pointer vers le web folder ``autoconfig``.

    c. Sélectionnez ``None`` dans ``Auto-subdomain``

    d. Activer ``let’s encrypt SSL``

    e. Activer ``PHP-FPM`` pour PHP

    f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

    g. Laisser le reste par défaut.

    h. Dans l’onglet Options, dans la boîte ``Apache Directives:``
       saisir le texte suivant:

       .. code:: apache

          <FilesMatch "^.+\.xml$">
                  SetHandler "proxy:unix:/run/php/php8.4-fpm.sock|fcgi://localhost" 
          </FilesMatch>

          <FilesMatch "^.+\.json$">
                  SetHandler "proxy:unix:/run/php/php8.4-fpm.sock|fcgi://localhost" 
          </FilesMatch>

          AddHandler application/x-httpd-php .php .xml .json

          <IfModule mod_speling.c>
              CheckCaseOnly on
              CheckSpelling on
          </IfModule>

       - Mettez bien ici la version de PHP-FPM utilisée par le site.
         Dans l’exemple c’est la 8.4, version par défaut de Debian 13
         (trixie). La liste des sockets disponibles s’obtient avec
         ``ls /run/php/``.

    i. Sauver.

2.  `Loguez vous comme root sur le serveur <#root_login>`__

3.  Éditez le fichier ``/etc/php/8.4/fpm/pool.d/www.conf`` (mettez votre
    version choisie à la place de 8.4).

4.  Dans le fichier, recherchez ``security.limit_extensions``,
    décommentez la ligne si besoin et modifiez-la ainsi:

    .. code:: ini

       security.limit_extensions = .php .php3 .php4 .php5 .php7 .xml .json

5.  Redémarrez PHP-FPM. Tapez:

    .. code:: bash

       systemctl restart php8.4-fpm

6.  Dans le répertoire
    ``/var/www/autoconfig.<example.com>/autoconfig/``, créez un
    répertoire ``Autodiscover``. Donnez-lui les permissions 755 et
    affectez-lui les mêmes propriétaires que les autres fichiers du
    répertoire (affichés par ``ls -l``). Tapez:

    .. code:: bash

       cd /var/www/autoconfig.example.com 
       mkdir -p autoconfig/Autodiscover/
       chmod 755 autoconfig/Autodiscover/
       chown web1:client0 autoconfig/Autodiscover/ 

    - remplacer web1:client0 par les permissions du répertoire
      ``/var/www/autoconfig.example.com``

    - remplacez ``example.com`` par votre nom de domaine

7.  À l’intérieur de ce répertoire, éditez un fichier
    ``Autodiscover.xml``. Tapez:

    .. code:: bash

       vi autoconfig/Autodiscover/Autodiscover.xml

8.  Y coller:

    .. code:: xml

       <?php
       $postData = file_get_contents('php://input'); //Autodiscover requests are HTTP posts with XML content
       $xml = simplexml_load_string($postData);
       $user = $xml->Request->EMailAddress; //copy the email address from the request into a variable

       //set Content-Type
       header("Content-Type: application/xml");
       ?>
       <?php echo '<?xml version="1.0" encoding="utf-8" ?>'; ?>
       <Autodiscover xmlns="http://schemas.microsoft.com/exchange/autodiscover/responseschema/2006">
           <Response xmlns="http://schemas.microsoft.com/exchange/autodiscover/outlook/responseschema/2006a">
               <Account>
                   <AccountType>email</AccountType>
                   <Action>settings</Action>
                   <Protocol>
                       <Type>POP3</Type>
                       <Server>mail.example.com</Server> 
                       <Port>995</Port>
                       <LoginName><?php echo $user; ?></LoginName>
                       <SPA>off</SPA>
                       <SSL>on</SSL>
                       <AuthRequired>on</AuthRequired>
                       <DomainRequired>on</DomainRequired>
                   </Protocol>
                   <Protocol>
                       <Type>IMAP</Type>
                       <Server>mail.example.com</Server> 
                       <Port>993</Port>
                       <DomainRequired>on</DomainRequired>
                       <LoginName><?php echo $user; ?></LoginName>
                       <SPA>off</SPA>
                       <SSL>on</SSL>
                       <Encryption>Auto</Encryption>
                       <AuthRequired>on</AuthRequired>
                   </Protocol>
                   <Protocol>
                       <Type>SMTP</Type>
                       <Server>mail.example.com</Server> 
                       <Port>465</Port>
                       <DomainRequired>on</DomainRequired>
                       <LoginName><?php echo $user; ?></LoginName>
                       <SPA>off</SPA>
                       <Encryption>Auto</Encryption>
                       <!-- if your server requires encryption other than SSL -->
                       <AuthRequired>on</AuthRequired>
                       <UsePOPAuth>on</UsePOPAuth>
                       <SMTPLast>off</SMTPLast>
                   </Protocol>
               </Account>
           </Response>
       </Autodiscover>

    - mettre à la place de ``example.com`` votre nom de domaine

9.  Changez les permissions comme pour le répertoire

    .. code:: bash

       chmod 644 autoconfig/Autodiscover/Autodiscover.xml
       chown web1:client0 autoconfig/Autodiscover/Autodiscover.xml 

    - remplacer web1:client0 par les permissions du répertoire
      ``/var/www/autoconfig.example.com``

10. Pointez votre navigateur sur le site
    https://autodiscover.example.com/Autodiscover/Autodiscover.xml.

11. Le contenu du fichier XML doit s’afficher (sans adresse mail,
    puisque la requête n’est pas un POST d’Outlook)

12. Dans le répertoire
    ``/var/www/autoconfig.<example.com>/autoconfig/Autodiscover/``,
    éditez un fichier ``autodiscover.json``. Tapez:

    .. code:: bash

       vi autoconfig/Autodiscover/autodiscover.json

13. Y coller:

    .. code:: php

       <?php
       header('Content-type: application/json');
       echo '{"Protocol":"AutodiscoverV1","Url":"https://autodiscover.example.com/Autodiscover/Autodiscover.xml"}'; 
       ?>

    - mettre à la place de ``example.com`` votre nom de domaine

14. Changez les permissions comme pour le répertoire

    .. code:: bash

       chmod 644 autoconfig/Autodiscover/autodiscover.json
       chown web1:client0 autoconfig/Autodiscover/autodiscover.json 
       cp -pr autoconfig/Autodiscover autoconfig/autodiscover 

    - remplacer web1:client0 par les permissions du répertoire
      ``/var/www/autoconfig.example.com``

    - copie du répertoire en minuscules, certains clients demandant
      ``/autodiscover/autodiscover.json``

15. Pointez votre navigateur sur le site
    https://autodiscover.example.com/autodiscover/autodiscover.json

16. Le contenu du fichier JSON doit s’afficher

17. Vous pouvez faire aussi un test sur le `Testeur de connectivité
    Microsoft <https://testconnectivity.microsoft.com>`__.

    a. choisissez: ``Découverte automatique Outlook``

    b. cliquez sur ``suivant``

    c. Entrez votre adresse de courrier: ``user@example.com``, un
       domaine: ``example\user``, un mot de passe tiré au hasard, cochez
       les deux cases en dessous.

    d. Cliquez sur ``effectuer un test``

    e. Le résultat doit être: ``Test de connectivité réussi``

.. _mail_mailbox:

Création d’une boîte mail
-------------------------

Pour créer une boite de messagerie:

1. Allez dans la rubrique ``Email``. Sélectionnez ensuite le menu
   ``Email Mailbox``

2. Cliquez sur ``Add new Mailbox``

3. Remplissez les champs suivants:

   a. ``Name:`` ← mettez votre prénom et votre nom

   b. ``Email:`` ← saisir ``mail_name`` et choisir le domaine
      ``example.com``

   c. ``Password:`` ← `Saisissez un mot de passe généré <#pass_gen>`__
      ou générez-en un en cliquant sur le bouton

   d. ``Repeat Password`` ← saisissez une deuxième fois votre mot de
      passe

   e. ``Quota (0 for unlimited):`` ← mettez éventuellement un quota ou
      laissez 0 pour illimité.

   f. ``Spamfilter:`` ← Sélectionnez ``Normal``

4. Dans l’onglet Backup:

   a. ``Backup interval:`` Sélectionnez ``Daily``

   b. ``Number of backup copies:`` Sélectionnez 1

5. Cliquez sur ``Save``

.. note::

   Notez que si vous créez une adresse mail nommée
   ``mail_name@example.com``, vous pouvez utiliser toutes les variantes
   (nommées tag) derrière le caractère "+". Ainsi
   ``mail_name+nospam@example.com`` sera bien redirigé vers votre boîte
   et l’extension ``+nospam`` vous permettra de trier automatiquement
   les mails que vous ne voulez pas recevoir.

.. note::

   Il est possible de changer ce caractère spécial en le modifiant dans
   le fichier ``/etc/postfix/main.cf`` sur la ligne commençant par
   ``recipient_delimiter``.

.. _`_configuration_de_votre_client_de_messagerie`:

Configuration de votre client de messagerie
-------------------------------------------

Saisir votre adresse mail et votre mot de passe doit suffire pour
configurer automatiquement votre client de messagerie.

Si vous avez besoin de configurer votre client manuellement, voici les
informations à saisir:

+-----------------------------------+-----------------------------------+
| Paramètre                         | Valeur                            |
+===================================+===================================+
| Type de serveur                   | IMAP                              |
+-----------------------------------+-----------------------------------+
| Nom de serveur IMAP               | mail.example.com                  |
+-----------------------------------+-----------------------------------+
| Nom d’utilisateur IMAP            | user@example.com                  |
+-----------------------------------+-----------------------------------+
| Port IMAP                         | 993                               |
+-----------------------------------+-----------------------------------+
| Sécurité IMAP                     | SSL/TLS                           |
+-----------------------------------+-----------------------------------+
| Authentification IMAP             | Normal Password                   |
+-----------------------------------+-----------------------------------+
| Nom de serveur SMTP               | mail.example.com                  |
+-----------------------------------+-----------------------------------+
| Nom d’utilisateur SMTP            | user@example.com                  |
+-----------------------------------+-----------------------------------+
| Port SMTP                         | 465                               |
+-----------------------------------+-----------------------------------+
| Sécurité SMTP                     | SSL/TLS                           |
+-----------------------------------+-----------------------------------+
| Authentification SMTP             | Normal Password                   |
+-----------------------------------+-----------------------------------+

.. _`_mise_en_œuvre_du_site_web_de_webmail`:

Mise en œuvre du site web de webmail
------------------------------------

On suppose que vous avez installé Roundcube lors de la procédure
d’installation initiale (l’autoinstalleur d’ISPConfig le rend accessible
sur https://example.com:8080/webmail) et que vous avez déjà créé
l’enregistrement DNS ``mail.example.com``.

Il vous reste à appliquer la procédure suivante:

1. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``mail``.

   b. Le faire pointer vers le web folder ``mail``.

   c. Sélectionnez ``None`` dans ``Auto-subdomain``

   d. Activer ``let’s encrypt SSL``

   e. Activer ``PHP-FPM`` pour PHP

   f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

   g. Laisser le reste par défaut.

   h. Dans l’onglet Options, dans la boîte ``Apache Directives:`` saisir
      le texte suivant:

      .. code:: apache

         <Proxy *>
         Require all granted
         </Proxy>

         ProxyRequests Off
         ProxyPass /stats !
         ProxyPass /.well-known/acme-challenge !

         # redirect from server
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         # Comment this out if no https required
         SSLProxyEngine On
         ProxyPreserveHost    On
         SSLProxyVerify none
         SSLProxyCheckPeerCN off
         SSLProxyCheckPeerName off
         SSLProxyCheckPeerExpire off

         ProxyPass /webmail https://localhost:8080/webmail/
         ProxyPass / https://localhost:8080/webmail/
         ProxyPassReverse / https://localhost:8080/webmail/

         RedirectMatch ^/$ https://mail.example.com 

      - remplacer ``example.com`` par votre nom de domaine

2. C’est fait, vous pouvez accéder à Roundcube directement sur
   https://mail.example.com

.. _`_transfert_de_vos_boites_mails_imap`:

Transfert de vos boites mails IMAP
----------------------------------

Si vous faites une migration d’un ancien serveur vers un nouveau serveur
vous souhaiterez probablement migrer aussi vos boîtes mail.

La procédure ci-dessous est à appliquer pour chaque compte mail IMAP.
Elle peut facilement être scriptée. La boîte de destination doit avoir
été `créée au préalable <#mail_mailbox>`__ sur le nouveau serveur.

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Téléchargez imapsync (il n’est pas packagé dans Debian) depuis son
   dépôt officiel. Tapez:

   .. code:: bash

      wget https://raw.githubusercontent.com/imapsync/imapsync/master/imapsync
      chmod 755 imapsync

3. Installez les modules Perl nécessaires (liste issue de la
   `documentation d’installation Debian
   d’imapsync <https://imapsync.lamiral.info/INSTALL.d/INSTALL.Debian.txt>`__).
   Tapez:

   .. code:: bash

      apt install libauthen-ntlm-perl libcgi-pm-perl libcrypt-openssl-rsa-perl libdata-uniqid-perl libencode-imaputf7-perl libfile-copy-recursive-perl libfile-tail-perl libhttp-daemon-perl libhttp-daemon-ssl-perl libhttp-message-perl libio-socket-inet6-perl libio-socket-ssl-perl libio-tee-perl libhtml-parser-perl libjson-webtoken-perl libmail-imapclient-perl libmodule-scandeps-perl libnet-server-perl libnet-dns-perl libparse-recdescent-perl libproc-processtable-perl libreadonly-perl libregexp-common-perl libsys-meminfo-perl libterm-readkey-perl libtest-mockobject-perl libunicode-string-perl liburi-perl libwww-perl

4. Vérifiez que toutes les dépendances sont présentes. Tapez:

   .. code:: bash

      ./imapsync --version

5. Créez deux fichiers temporaires qui contiennent les mots de passe du
   1er et du 2ème serveur. Tapez:

   .. code:: bash

      echo "passwdsrc" > secretsrc 
      echo "passwddst" > secretdst 
      chmod 600 secretsrc
      chmod 600 secretdst

   - passwdsrc est à remplacer par le mot de passe du compte sur le
     serveur source

   - passwddst est à remplacer par le mot de passe du compte sur le
     serveur destination

6. Nous pouvons maintenant lancer la commande (vous pouvez d’abord
   ajouter l’option ``--dry`` pour simuler la copie sans rien écrire).
   Tapez:

   .. code:: bash

      ./imapsync --host1 imap.examplesrc.com --user1 usersrc@examplesrc.com --passfile1 secretsrc --host2 imap.exampledst.com --user2 userdst@exampledst.com --passfile2 secretdst --addheader 

   - remplacez ``imap.examplesrc.com``, ``usersrc@examplesrc.com`` par
     le serveur IMAP et le compte source, ``imap.exampledst.com`` et
     ``userdst@exampledst.com`` par le serveur et le compte de
     destination (par exemple ``mail.example.com``).

7. Une fois la synchronisation effectuée, vous pouvez supprimer les
   fichiers des mots de passe. Tapez:

   .. code:: bash

      rm secretsrc
      rm secretdst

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

.. _`_installation_du_cms_joomla`:

Installation du CMS Joomla
==========================

Joomla est un CMS très connu écrit en PHP. Il est fréquemment mis à jour
et inclut une foule de plugins.

.. _`_création_du_site_web_de_joomla`:

Création du site web de Joomla
------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``joomla``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``joomla``.

   b. Le faire pointer vers le web folder ``joomla``.

   c. Pour ``Auto-Subdomain`` sélectionnez ``None``

   d. Activer let’s encrypt ssl

   e. Activer ``PHP-FPM`` pour PHP

   f. Laisser le reste par défaut.

.. _`_création_des_bases_de_données`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``joomla`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``joomla``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxjoomla``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxjoomla`` (habituellement ``c0joomla``).

.. _`_création_de_lapplication_joomla`:

Création de l’application Joomla
--------------------------------

La procédure d’installation officielle de Joomla se trouve
`ici <https://docs.joomla.org/J4.x:Installing_Joomla>`__. Joomla 6
nécessite au minimum PHP 8.3 (Debian trixie fournit PHP 8.4) et les
extensions PHP ``json``, ``simplexml``, ``dom``, ``zlib``, ``gd``,
``mysqlnd`` et, de préférence, ``mbstring``.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  allez sur le site de `Joomla <https://downloads.joomla.org/>`__ et
    copiez l’adresse du lien vers la dernière version de l’outil
    (``Full Package``) en format ``tar.gz``.

3.  Installez Joomla. Exécutez:

    .. code:: bash

       cd /tmp
       wget -O joomla.tar.gz "https://downloads.joomla.org/cms/joomla6/6-2-1/Joomla_6-2-1-Stable-Full_Package.tar.gz?format=gz" 
       cd /var/www/joomla.example.com/joomla/ 
       tar -xvzf /tmp/joomla.tar.gz
       rm /tmp/joomla.tar.gz
       chown -R web[x]:client[y] /var/www/joomla.example.com/joomla  

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de joomla.example.com et le
      répertoire d’installation à la place de joomla

    - coller ici l’adresse de téléchargement récupérée sur le site de
      Joomla (ici la version 6.2.1). Gardez les guillemets: l’URL
      contient un ``?``.

4.  Pointez votre navigateur sur https://joomla.example.com.

5.  Dans le premier écran :

    a. Choisissez votre langue ``Français``.

    b. ``Nom du site`` ← mettez le nom de votre site web

6.  Cliquez sur le bouton de l’étape suivante (identifiants de
    connexion)

    a. ``Nom réel`` du super utilisateur ← mettez votre nom

    b. Saisissez l'\`identifiant\` du compte administrateur

    c. Saisissez `un mot de passe généré <#pass_gen>`__ dans
       ``mot de passe``

    d. ``Email`` ← indiquez votre email d’admin

7.  Cliquez sur le bouton de l’étape suivante (connexion à la base de
    données)

    a. Choisissez une base ``MySQLi``

    b. mettez ``localhost`` comme ``Nom du serveur``

    c. Dans le ``nom d’utilisateur`` mettez ``cxjoomla`` comme créé plus
       haut

    d. Dans le ``mot de passe`` saisissez le mot de passe créé pour la
       base.

    e. Dans le ``nom de la base de données`` mettez ``cxjoomla`` comme
       créé plus haut

    f. Vous pouvez laisser le préfixe des tables ou mettre à vide si
       votre base est dédiée.

8.  Cliquez sur le bouton d’installation de Joomla

9.  L’installation s’effectue. Une fois terminée avec succès, vous
    pouvez décider d’installer des langues supplémentaires.

10. Le répertoire ``installation`` est normalement supprimé
    automatiquement. Si Joomla vous propose de le supprimer, cliquez sur
    le bouton correspondant.

11. Cliquez ensuite sur le bouton d’accès à l’administration pour
    continuer à configurer votre site ou sur celui d’accès au site pour
    voir votre installation par défaut

.. _`_update_de_joomla`:

Update de Joomla
----------------

La mise à jour de Joomla s’effectue au travers du portail
d’administration. Joomla vous prévient d’une mise à jour du moteur et
vous propose de le mettre à jour. Cliquez sur le lien qui vous est
présenté dans l’interface.

.. note::

   Le passage d’une version majeure à l’autre (par exemple de Joomla 5 à
   Joomla 6) nécessite une version de PHP compatible et des extensions
   compatibles. Vérifiez-le avec le contrôle de pré-mise à jour proposé
   par le composant de mise à jour de Joomla avant de la lancer.

.. _`_installation_du_cms_concrete_cms_ex_concrete5`:

Installation du CMS Concrete CMS (ex Concrete5)
===============================================

Concrete CMS (anciennement Concrete5) est un CMS très connu écrit en
PHP. Il est fréquemment mis à jour et permet une configuration wysiwyg.

.. _`_création_du_site_web_de_concrete_cms`:

Création du site web de Concrete CMS
------------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``concrete5``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``concrete5``.

   b. Le faire pointer vers le web folder ``concrete5``.

   c. Pour ``Auto-Subdomain`` sélectionnez ``None``

   d. Activer let’s encrypt ssl

   e. Activer ``PHP-FPM`` pour PHP

   f. Laisser le reste par défaut.

.. _`_création_des_bases_de_données_2`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``concrete5`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``concrete5``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxconcrete5``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxconcrete5`` (habituellement ``c0concrete5``).

.. _`_création_de_lapplication_concrete_cms`:

Création de l’application Concrete CMS
--------------------------------------

La procédure d’installation officielle de Concrete CMS se trouve
`ici <https://documentation.concretecms.org/developers/introduction/installing-concrete-cms>`__.
Concrete CMS 9.4 ou supérieur est nécessaire pour fonctionner avec PHP
8.4 (version de Debian trixie). Les extensions PHP ``mysql`` (PDO),
``dom``, ``simplexml``, ``iconv``, ``gd``, ``fileinfo``, ``mbstring``,
``curl`` et ``zip`` doivent être installées.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  allez sur le site de `Concrete
    CMS <https://www.concretecms.org/download>`__ et copiez l’adresse du
    lien de téléchargement de la dernière version de l’outil (format
    zip). Vous pouvez aussi télécharger le fichier sur votre PC et le
    déposer dans le répertoire ``/tmp`` du serveur au moyen de
    filezilla.

3.  Installez Concrete CMS. Exécutez:

    .. code:: bash

       cd /tmp
       wget -O concrete.zip "https://www.concretecms.org/download_file/..." 
       unzip concrete.zip -d concrete_tmp
       cp -a concrete_tmp/*/. /var/www/concrete5.example.com/concrete5/ 
       rm -rf concrete_tmp concrete.zip
       chown -R web[x]:client[y] /var/www/concrete5.example.com/concrete5  

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de concrete5.example.com et
      le répertoire d’installation à la place de concrete5

    - coller ici l’adresse de téléchargement récupérée sur le site de
      Concrete CMS. Si vous avez déposé le fichier avec filezilla,
      sautez cette ligne et renommez votre fichier en ``concrete.zip``.

4.  Pointez votre navigateur sur https://concrete5.example.com.

5.  Choisissez votre langue ``français``.

6.  Le système vérifie que la configuration est correcte.

7.  Cliquez sur ``continuer l’installation``

8.  ``Nom`` ← saisissez le nom de votre site

9.  ``Adresse de courriel administrateur`` ← indiquez votre email
    d’admin

10. Saisissez 2 fois `un mot de passe généré <#pass_gen>`__ dans
    ``Mot de passe administrateur``

11. Choisissez le ``point de départ``

12. mettez ``localhost`` comme ``Serveur``

13. Dans le ``Utilisateur MySQL`` mettez ``cxconcrete5`` comme créé plus
    haut

14. Dans le ``Mot de passe MySQL`` saisissez le mot de passe créé pour
    la base.

15. Dans le ``nom de la base de données`` mettez ``cxconcrete5`` comme
    créé plus haut

16. Cliquez sur la case à cocher de la ``politique de confidentialité``

17. Cliquez sur le bouton d’installation de Concrete CMS

18. L’installation s’effectue. Une fois terminée avec succès, Cliquez
    sur ``Modifier votre site``

.. _`_update_de_concrete_cms`:

Update de Concrete CMS
----------------------

La mise à jour de Concrete CMS s’effectue au travers du portail
d’administration. Concrete CMS vous prévient d’une mise à jour du moteur
et vous propose de le mettre à jour. Cliquez sur le lien qui vous est
présenté dans l’interface.

.. _`_installation_du_portail_wiki_mediawiki`:

Installation du portail wiki Mediawiki
======================================

Mediawiki est le portail wiki mondialement connu et utilisé notamment
pour le site wikipedia.

.. _`_création_du_site_web_de_mediawiki`:

Création du site web de Mediawiki
---------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``mediawiki``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``mediawiki``.

   b. Le faire pointer vers le web folder ``mediawiki``.

   c. Pour ``Auto-Subdomain`` sélectionnez ``None``

   d. Activer let’s encrypt ssl

   e. Activer ``PHP-FPM`` pour PHP

   f. Laisser le reste par défaut.

.. _`_création_des_bases_de_données_3`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``mediawiki`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``mediawiki``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxmediawiki``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxmediawiki`` (habituellement ``c0mediawiki``).

.. _`_création_de_lapplication_mediawiki`:

Création de l’application Mediawiki
-----------------------------------

La procédure d’installation officielle de Mediawiki se trouve
`ici <https://www.mediawiki.org/wiki/Manual:Installation_guide>`__

Nous installons ici la version LTS (support long terme) de Mediawiki,
1.43 au moment de l’écriture. Elle fonctionne avec PHP 8.4 fourni par
Debian trixie.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Installez les extensions PHP nécessaires à Mediawiki (la plupart
    sont normalement déjà présentes). Tapez:

    .. code:: bash

       apt install php-intl php-mbstring php-xml php-curl php-apcu
       systemctl restart php8.4-fpm

3.  allez sur le site de
    `Mediawiki <https://www.mediawiki.org/wiki/Download>`__ et copiez
    l’adresse du lien vers la dernière version LTS de l’outil en format
    tarball.

4.  Installez Mediawiki. Exécutez:

    .. code:: bash

       cd /tmp
       wget -O mediawiki.tar.gz https://releases.wikimedia.org/mediawiki/1.43/mediawiki-1.43.12.tar.gz 
       tar -xzf mediawiki.tar.gz --strip-components=1 -C /var/www/mediawiki.example.com/mediawiki/ 
       rm mediawiki.tar.gz
       chown -R web[x]:client[y] /var/www/mediawiki.example.com/mediawiki  

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de mediawiki.example.com et
      le répertoire d’installation à la place de mediawiki

    - coller ici l’adresse de téléchargement récupérée sur le site de
      Mediawiki.

5.  Pointez votre navigateur sur https://mediawiki.example.com.

6.  Cliquez sur ``set up the wiki``. La procédure d’installation se
    déclenche :

7.  Choisissez votre langue ``fr``. Cliquez sur ``continuer``

    a. L’environnement est vérifié. Assurez vous que le texte
       ``L’environnement a été vérifié. Vous pouvez installer MediaWiki.``
       s’affiche.

    b. Choisissez une base ``MariaDB``

    c. mettez ``localhost`` comme nom d’hôte de la base

    d. Dans le ``nom de la base de données`` mettez ``cxmediawiki``
       comme créé plus haut

    e. Dans le ``nom d’utilisateur de la base de données`` mettez
       ``cxmediawiki`` comme créé plus haut

    f. Dans le ``mot de passe`` saisissez le mot de passe créé pour la
       base.

8.  Cliquez sur ``continuer``

    a. Dans l’écran suivant, cliquez ``continuer`` sans rien changer

    b. Saisissez le ``nom du wiki``

    c. Saisissez le ``nom d’utilisateur`` du compte administrateur

    d. Saisissez 2 fois `un mot de passe généré <#pass_gen>`__

    e. Saisissez ``Adresse de courriel`` ← votre Email.

9.  Cliquez sur ``continuer``

    a. Répondez en fonction de vos besoins aux questions suivantes.

10. Cliquez sur ``continuer``

11. Lisez le texte et cliquez sur ``continuer``

12. L’installation s’effectue et se termine avec succès. Cliquez sur
    ``continuer``

13. le fichier ``LocalSettings.php`` vous est proposé au téléchargement.
    Enregistrez-le sur votre PC et ouvrez-le dans un éditeur. Copiez
    tout le contenu du fichier dans le presse-papier

14. `Loguez vous comme root sur le serveur <#root_login>`__

15. Créez le fichier LocalSettings.php. Tapez:

    .. code:: bash

       vi /var/www/mediawiki.example.com/mediawiki/LocalSettings.php 

    - mettre ici votre site web à la place de mediawiki.example.com et
      le répertoire d’installation à la place de mediawiki

16. Collez tout le texte dans le fichier édité. Sauvegardez et quittez.

17. Tapez:

    .. code:: bash

       chown web[x]:client[y] /var/www/mediawiki.example.com/mediawiki/LocalSettings.php  
       chmod 644 /var/www/mediawiki.example.com/mediawiki/LocalSettings.php 

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de mediawiki.example.com et
      le répertoire d’installation à la place de mediawiki

18. Dans votre navigateur cliquez sur ``accéder à votre wiki``

19. C’est fait

.. _`_update_du_serveur_mediawiki`:

Update du serveur Mediawiki
---------------------------

La procédure de mise à jour officielle de Mediawiki se trouve
`ici <https://www.mediawiki.org/wiki/Manual:Upgrading>`__

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Sauvegardez votre base de données ``cxmediawiki`` (par exemple avec
    phpMyAdmin ou ``mysqldump``) avant toute mise à jour.

3.  allez sur le site de
    `Mediawiki <https://www.mediawiki.org/wiki/Download>`__ et copiez
    l’adresse du lien vers la dernière version de l’outil en format
    tarball.

4.  Mettez à jour Mediawiki. Exécutez:

    .. code:: bash

       mkdir /tmp/mediawiki.old
       mv /var/www/mediawiki.example.com/mediawiki/* /tmp/mediawiki.old 
       cd /tmp
       wget -O mediawiki.tar.gz https://releases.wikimedia.org/mediawiki/1.43/mediawiki-1.43.12.tar.gz 
       tar -xzf mediawiki.tar.gz --strip-components=1 -C /var/www/mediawiki.example.com/mediawiki/ 
       rm mediawiki.tar.gz
       cp /tmp/mediawiki.old/LocalSettings.php  /var/www/mediawiki.example.com/mediawiki/LocalSettings.php 
       cp -r /tmp/mediawiki.old/images/*  /var/www/mediawiki.example.com/mediawiki/images/ 
       chown -R web[x]:client[y] /var/www/mediawiki.example.com/mediawiki  

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de mediawiki.example.com et
      le répertoire d’installation à la place de mediawiki

    - coller ici l’adresse de téléchargement récupérée sur le site de
      Mediawiki.

5.  vous pouvez aussi copier vos logos du répertoire resources/assets de
    l’ancien mediawiki.

6.  Mettez à jour vos extensions avec les dernières versions
    compatibles.

7.  Suivez les recommandations de mise à jour de Mediawiki pour le
    fichier ``LocalSettings.php``

8.  exécutez le script de mise à jour avec l’utilisateur du site web.
    Tapez:

    .. code:: bash

       cd /var/www/mediawiki.example.com/mediawiki 
       sudo -u web[x] php maintenance/run.php update 

    - mettre ici votre site web à la place de mediawiki.example.com et
      le répertoire d’installation à la place de mediawiki

    - Remplacez [x] par le numéro de site web (champ Linux User de
      l’onglet ``Options`` du Web Domain dans ISPConfig).

9.  Vérifiez que tout s’est bien passé. Se référer à la documentation de
    Mediawiki pour résoudre les problèmes.

10. Redémarrez PHP-FPM. Tapez :

    .. code:: bash

       systemctl restart php8.4-fpm

11. Vérifiez que tout fonctionne correctement sur votre site
    https://mediawiki.example.com

12. Supprimez l’ancien répertoire

    .. code:: bash

       rm -rf /tmp/mediawiki.old

.. _`_installation_dun_gestionnaire_de_blog_wordpress`:

Installation d’un gestionnaire de Blog Wordpress
================================================

Wordpress est un CMS très connu écrit en PHP. Il est fréquemment mis à
jour.

.. _`_création_du_site_web_de_wordpress`:

Création du site web de Wordpress
---------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``wordpress``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``wordpress``.

   b. Le faire pointer vers le web folder ``wordpress``.

   c. Pour ``Auto-Subdomain`` sélectionnez ``None``

   d. Activer let’s encrypt ssl

   e. Activer ``PHP-FPM`` pour PHP

   f. Laisser le reste par défaut.

.. _`_création_des_bases_de_données_4`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``wordpress`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``wordpress``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxwordpress``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxwordpress`` (habituellement ``c0wordpress``).

.. _`_création_de_lapplication_wordpress`:

Création de l’application Wordpress
-----------------------------------

La procédure d’installation officielle de Wordpress se trouve
`ici <https://fr.wordpress.org/support/article/how-to-install-wordpress/>`__.
WordPress recommande PHP 8.3 ou supérieur et MariaDB 10.11 ou supérieur:
les versions de Debian trixie (PHP 8.4, MariaDB 11.8) conviennent.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Le lien ci-dessous télécharge toujours la dernière version française
    de WordPress (voir le site
    `Wordpress <https://fr.wordpress.org/download/>`__).

3.  Installez Wordpress. Exécutez:

    .. code:: bash

       cd /tmp
       wget -O wordpress.tar.gz https://fr.wordpress.org/latest-fr_FR.tar.gz
       tar -xzf wordpress.tar.gz --strip-components=1 -C /var/www/wordpress.example.com/wordpress/ 
       rm wordpress.tar.gz
       chown -R web[x]:client[y] /var/www/wordpress.example.com/wordpress  

    - Remplacez [x] et [y] par les numéros de site web et de client. Ces
      informations sont consultables dans ISPConfig en consultant les
      informations du Web Domain→onglet ``Options``\ →champs Linux User
      et Linux Group.

    - mettre ici votre site web à la place de wordpress.example.com et
      le répertoire d’installation à la place de wordpress

4.  Pointez votre navigateur sur https://wordpress.example.com.

5.  Choisissez votre langue ``français``. Cliquez sur ``continuer``.

6.  Lisez le texte et cliquez sur ``C’est parti !``

7.  Dans le ``nom de la base de données`` mettez ``cxwordpress`` comme
    créé plus haut

8.  Dans l'\`Identifiant\` mettez ``cxwordpress`` comme créé plus haut

9.  Dans le ``Mot de passe`` saisissez le mot de passe créé pour la
    base.

10. mettez ``localhost`` comme ``Adresse de la base de données``

11. Vous pouvez laisser le ``préfixe des tables`` ou mettre à vide si
    votre base est dédiée.

12. Cliquez sur ``Envoyer``.

13. Cliquez ensuite sur ``Lancer l’installation``

14. ``Titre du site`` ← mettez le nom de votre site web

15. Saisissez l'\`identifiant\` du compte administrateur

16. Saisissez `un mot de passe généré <#pass_gen>`__ dans
    ``mot de passe``

17. ``Votre e-mail`` ← indiquez votre email d’admin

18. Cliquez ``Installer Wordpress``

19. C’est fini.

20. Vous pouvez ensuite cliquer sur ``Se connecter`` pour administrer
    votre site

.. _`_update_de_wordpress`:

Update de wordpress
-------------------

La mise à jour de WordPress s’effectue directement dans le site web en
allant dans le ``Tableau de bord`` puis dans l’item ``Mises à jour``. Il
n’y a rien d’autre à faire.

.. _`_installation_du_cms_microweber`:

Installation du CMS Microweber
==============================

Microweber est un système de gestion de contenu et un constructeur de
sites web Open Source. Il est basé sur le langage de programmation PHP
et le framework web Laravel. Il utilise le glisser-déposer et permettant
aux utilisateurs de créer rapidement du contenu, tout en programmant et
en gérant plusieurs affichages. Il dispose d’une fonction d’édition en
direct qui permet aux utilisateurs de visualiser leurs modifications
telles qu’elles apparaîtront.

Microweber 2 nécessite PHP 8.4 ou supérieur: c’est la version fournie
par Debian trixie.

.. _`_création_du_site_web_de_microweber`:

Création du site web de Microweber
----------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``microweber``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``microweber``.

   b. Le faire pointer vers le web folder ``microweber``.

   c. Activer let’s encrypt ssl

   d. Activer ``PHP-FPM`` pour PHP

   e. Laisser le reste par défaut.

   f. Cliquez sur ``Save``

.. _`_création_des_bases_de_données_5`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``microweber`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``microweber``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxmicroweber``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxmicroweber`` (habituellement
   ``c0microweber``).

.. _`_installation_de_microweber`:

Installation de Microweber
--------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      cd /var/www/microweber.example.com/microweber 
      wget https://raw.githubusercontent.com/microweber-dev/webinstall/master/webinstall.php
      chown web[x]:client[y] webinstall.php 

   - mettre à la place de ``example.com`` votre nom de domaine

   - Remplacez [x] et [y] par les numéros de site web et de client. Ces
     informations sont consultables dans ISPConfig en consultant les
     informations du Web Domain→onglet ``Options``\ →champs Linux User
     et Linux Group.

3. Une fois téléchargé, faites pointer votre navigateur vers
   https://microweber.example.com/webinstall.php

4. Le script télécharge la dernière version de Microweber dans le
   répertoire courant puis vous redirige vers la page d’installation.
   Rechargez la page si besoin.

5. Répondez aux questions suivantes:

   - ``Database Engine`` ← ``MySQL``

   - ``Hostname`` ← Laissez ``localhost``

   - ``Username`` ← entrez ``cxmicroweber``. x est le numéro de client;
     habituellement c’est 0

   - ``Password`` ← Tapez votre mot de passe

   - ``Database`` ← entrez ``cxmicroweber``. x est le numéro de client;
     habituellement c’est 0

   - ``Préfixe des noms de tables`` ← Laissez le champ vide

   - ``Website Default Language`` ← ``French``

   - ``Admin username`` ← tapez ``admin``

   - ``Admin password`` ← Tapez votre mot de passe

   - ``Repeat password`` ← Tapez votre mot de passe

   - ``Admin email`` ← Tapez votre adresse mail d’administrateur

6. Cliquez sur ``Install``

7. Vous êtes redirigé sur le site Microweber où vous pourrez vous loguer
   et commencer à utiliser l’outil

.. _`_update_de_microweber`:

Update de Microweber
--------------------

La mise à jour de Microweber s’effectue directement dans le site web en
allant sur ``Dashboard`` et l’item ``updates``. Il n’y a rien d’autre à
faire.

.. _`_installation_de_mealie`:

Installation de Mealie
======================

Le logiciel ``Mealie`` est un gestionnaire de recettes et un
planificateur de repas auto-hébergés avec un backend RestAPI et une
application frontale responsive construite en Vue pour une expérience
utilisateur agréable pour toute la famille.

.. _`_prérequis`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

.. _`_installation_du_serveur_mealie`:

Installation du serveur Mealie
------------------------------

Nous allons installer Mealie à partir de son container Docker.

Ouvrez un terminal et suivez la procédure:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Créez le docker de Mealie. Tapez:

   .. code:: bash

      docker volume create mealie_data
      docker run -d -p 1282:9000 --name=mealie --restart=always -v mealie_data:/app/data/ -e PGID=1000 -e PUID=1000 -e TZ=Europe/Paris -e ALLOW_SIGNUP=false -e BASE_URL=https://mealie.example.com ghcr.io/mealie-recipes/mealie:latest 

   - remplacer ``example.com`` par votre nom de domaine.
     ``ALLOW_SIGNUP=false`` empêche la création de comptes par des
     inconnus : c’est l’administrateur qui invite les utilisateurs.

.. _`_création_du_site_web_de_mealie`:

Création du site web de mealie
------------------------------

Appliquez la procédure suivante:

1. Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
   ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``mealie``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``mealie``.

   b. Le faire pointer vers le web folder ``mealie``.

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

         # mealie httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:1282/
         ProxyPassReverse / http://localhost:1282/

         RedirectMatch ^/$ https://mealie.example.com 

      - remplacer ``example.com`` par votre nom de domaine

.. _`_configuration_du_site_mealie`:

Configuration du site mealie
----------------------------

Votre site web ``mealie`` est installé et opérationnel.

1. Pointez votre navigateur sur votre site web ``mealie``

2. Loggez vous avec le mail ``changeme@example.com`` et le mot de passe
   ``MyPassword``

3. Un assistant de première configuration s’ouvre. Changez immédiatement
   ce mail et ce mot de passe par défaut (identiques sur toutes les
   installations de Mealie) par votre adresse et un `mot de passe
   généré <#pass_gen>`__

4. Vous pouvez maintenant ajouter des utilisateurs et des recettes de
   cuisine.

5. C’est prêt !

.. _`_upgrade_de_mealie`:

Upgrade de Mealie
-----------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Portainer`` <#port_container_updt>`__ ou à l’aide de
```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Mettez à jour le docker de Mealie. Tapez:

   .. code:: bash

      docker pull ghcr.io/mealie-recipes/mealie:latest
      docker stop mealie
      docker rm mealie
      docker run -d -p 1282:9000 --name=mealie --restart=always -v mealie_data:/app/data/ -e PGID=1000 -e PUID=1000 -e TZ=Europe/Paris -e ALLOW_SIGNUP=false -e BASE_URL=https://mealie.example.com ghcr.io/mealie-recipes/mealie:latest

.. _`_installation_du_gestionnaire_de_photos_piwigo`:

Installation du gestionnaire de photos Piwigo
=============================================

Piwigo est une application web pour gérer votre collection de photos, et
autres médias. Dotée de puissantes fonctionnalités, elle gère des
galeries partout dans le monde. Elle est écrite en PHP (8.2 minimum,
Debian trixie fournit PHP 8.4) et nécessite une base de données
MySQL/MariaDB.

Piwigo était auparavant connu sous le nom PhpWebGallery.

.. _`_création_du_site_web_de_piwigo`:

Création du site web de Piwigo
------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``piwigo``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``piwigo``.

   b. Le faire pointer vers le web folder ``piwigo``.

   c. Activer let’s encrypt ssl

   d. Activer ``PHP-FPM`` pour PHP

   e. Laisser le reste par défaut.

   f. Cliquez sur ``Save``

.. _`_création_des_bases_de_données_6`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``piwigo`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``piwigo``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxpiwigo``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxpiwigo`` (habituellement ``c0piwigo``).

.. _`_installation_de_piwigo`:

Installation de Piwigo
----------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez la commande suivante:

   .. code:: bash

      cd /var/www/piwigo.example.com/piwigo 
      wget "https://piwigo.org/download/dlcounter.php?code=netinstall" -O piwigo-netinstall.php
      chown web[x]:client[y] piwigo-netinstall.php 

   - mettre à la place de ``example.com`` votre nom de domaine

   - Remplacez [x] et [y] par les numéros de site web et de client. Ces
     informations sont consultables dans ISPConfig en consultant les
     informations du Web Domain→onglet ``Options``\ →champs Linux User
     et Linux Group.

3. Une fois téléchargé, faites pointer votre navigateur vers
   https://piwigo.example.com/piwigo-netinstall.php

4. Choisissez votre ``Langue`` à ``Français``

5. Indiquez ``.`` comme répertoire d’installation et cliquez sur
   ``Télécharger et décompresser Piwigo``

6. Une fois le téléchargement terminé cliquez sur ``Installer Piwigo``.
   Rechargez la page si besoin.

7. Répondez aux questions suivantes:

   - ``Langue par défaut de la galerie`` ← ``Français``

   - ``Hôte`` ← Laissez ``localhost``

   - ``Utilisateur`` ← entrez ``cxpiwigo``. x est le numéro de client;
     habituellement c’est 0

   - ``Mot de passe`` ← Tapez votre mot de passe

   - ``Nom de la Base de données`` ← entrez ``cxpiwigo``. x est le
     numéro de client; habituellement c’est 0

   - ``Préfixe des noms de tables`` ← Laissez le champ vide

   - ``Nom d’Utilisateur`` ← tapez ``admin``

   - ``Mot de passe`` ← Tapez `votre mot de passe généré <#pass_gen>`__

   - ``Mot de passe [confirmer]`` ← Retapez votre mot de passe

   - ``Adresse e-mail`` ← Tapez votre adresse mail d’administrateur

8. Cliquez sur ``Démarrer l’installation``

9. Vous êtes redirigé sur le site piwigo où vous pourrez vous loguer et
   commencer à utiliser l’outil

.. _`_update_de_piwigo`:

Update de Piwigo
----------------

La mise à jour de Piwigo s’effectue directement dans le site web en
allant sur ``Dashboard Admin`` et l’item ``Mises à jour``. Il n’y a rien
d’autre à faire.

.. _`_installation_du_système_collaboratif_nextcloud`:

Installation du système collaboratif Nextcloud
==============================================

NextCloud est un serveur d’hébergement et de partage de fichiers gratuit
et open source, fork du projet ownCloud. Il est très similaire aux
autres systèmes de partage de fichiers des services comme Google Drive,
Dropbox et iCloud ou Seafile. NextCloud vous permet de stocker des
fichiers, des documents, des photos, des films et des vidéos dans un
emplacement centralisé. Avec NextCloud, vous pouvez partager des
fichiers, des contacts et tout autre média avec vos amis et vos clients.
NextCloud s’intègre avec le courrier, le calendrier, les contacts et
d’autres fonctionnalités qui aideront vos équipes à travailler plus
rapidement et plus facilement. Vous pouvez installer le client NextCloud
sur un ou plusieurs PC pour synchroniser les fichiers avec votre serveur
Nextcloud. Des clients sont disponibles pour la plupart des systèmes
d’exploitation, y compris Windows, macOS, FreeBSD, et Linux.

.. _`_installation_initiale`:

Installation initiale
---------------------

NextCloud est écrit en PHP et utilise une base de données MariaDB pour
stocker ses données. La version PHP 8.4 et la version MariaDB 11.8 de
Debian trixie sont supportées.

Pour installer, suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez les modules PHP nécessaires ou recommandés par Nextcloud
   (certains sont probablement déjà installés). Tapez:

   .. code:: bash

      apt install php-curl php-gd php-mbstring php-intl php-xml php-zip php-mysql php-bcmath php-gmp php-imagick php-apcu

3. Une fois installé, éditez le fichier php.ini pour changer quelques
   limitations. Tapez:

   .. code:: bash

      vi /etc/php/8.4/fpm/php.ini 

   - remplacer 8.4 par votre version de php (8.4 sur Debian trixie)

4. Cherchez les champs ci dessous et changez les valeurs comme suit:

   .. code:: ini

      memory_limit = 512M
      upload_max_filesize = 500M
      post_max_size = 500M
      max_execution_time = 300

5. Sauvez et redémarrez PHP-FPM. Tapez:

   .. code:: bash

      systemctl restart php8.4-fpm

.. _`_création_du_site_web_de_nextcloud`:

Création du site web de Nextcloud
---------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``nextcloud``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``nextcloud``.

   b. Le faire pointer vers le web folder ``nextcloud``.

   c. Sélectionnez ``None`` dans ``Auto-subdomain``

   d. Activer ``let’s encrypt SSL``

   e. Activer ``PHP-FPM`` pour PHP

   f. Dans l’onglet Redirect Cochez la case ``Rewrite HTTP to HTTPS``

   g. Aller dans l’onglet ``Statistics`` pour ``Webstatistics program``
      sélectionnez ``None``

   h. Laisser le reste par défaut.

   i. Cliquez sur ``Save``

.. _`_création_des_bases_de_données_7`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``nextcloud`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``nextcloud``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxnextcloud``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxnextcloud`` (habituellement ``c0nextcloud``).

.. _`_installation_de_nextcloud`:

Installation de Nextcloud
-------------------------

Suivez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez la commande suivante:

   .. code:: bash

      cd /var/www/nextcloud.example.com/nextcloud 
      wget https://download.nextcloud.com/server/installer/setup-nextcloud.php
      chown web[x]:client[y] setup-nextcloud.php 

   - mettre à la place de ``example.com`` votre nom de domaine

   - Remplacez [x] et [y] par les numéros de site web et de client. Ces
     informations sont consultables dans ISPConfig en consultant les
     informations du Web Domain→onglet ``Options``\ →champs Linux User
     et Linux Group.

3. Une fois téléchargé, faites pointer votre navigateur vers
   https://nextcloud.example.com/setup-nextcloud.php

4. Indiquez ``.`` comme répertoire d’installation et cliquez sur
   ``Next``

5. Une fois le téléchargement terminé cliquez sur ``Next``. Rechargez la
   page si besoin.

6. Répondez aux questions suivantes:

   - ``Login Admin`` ← tapez ``admin``

   - ``Password Admin`` ← Tapez `un mot de passe généré <#pass_gen>`__

   - ouvrez ``Stockage et base de données``

   - ``Configurer la base de données`` ← cliquez sur ``MariaDB``

   - ``Utilisateur de la Base de données`` ← entrez ``cxnextcloud``. x
     est le numéro de client; habituellement c’est 0

   - ``Password de la Base de données`` ← Tapez le mot de passe de
     l’utilisateur de la base

   - ``Nom de la Base de données`` ← entrez ``cxnextcloud``. x est le
     numéro de client; habituellement c’est 0

   - ``nom du serveur`` ← Laissez ``localhost``

7. Cliquez sur ``Next``

8. Vous êtes redirigé sur le site nextcloud où vous pourrez vous loguer
   et commencer à utiliser l’outil

.. _`_upgrade_de_nextcloud`:

Upgrade de Nextcloud
--------------------

La mise à jour de nextcloud se fait directement dans nextcloud avec
l’outil de mise à jour intégré à l’interface. Il faut se connecter avec
le compte administrateur et aller dans ``Paramètres d’administration`` →
``Vue d’ensemble``.

.. note::

   Une montée de version majeure de Nextcloud ne peut se faire que d’une
   version majeure à la suivante (par exemple 34 → 35). Vérifiez aussi
   que la nouvelle version supporte votre version de PHP.

.. _`_installation_du_gestionnaire_de_projet_gitea`:

Installation du gestionnaire de projet Gitea
============================================

Gitea est un système simple d’hébergement de code basé sur Git. C’est un
fork de Gogs. Il offre des fonctionnalités similaires à gitlab ou github
tout en gardant un code plus simple.

.. _`_création_du_site_web_de_gitea`:

Création du site web de Gitea
-----------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``gitea``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``gitea``.

   b. Le faire pointer vers le web folder ``gitea``.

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

         # gitea httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:3000/
         ProxyPassReverse / http://localhost:3000/

         RedirectMatch ^/$ https://gitea.example.com 

      - remplacer ``example.com`` par votre nom de domaine

   j. Cliquez sur ``Save``

3. `Loguez vous comme root sur le serveur <#root_login>`__

4. Installez ``git``, nécessaire à Gitea. Tapez:

   .. code:: bash

      apt install git

5. Créez un utilisateur ``gitea``. Tapez:

   .. code:: bash

      adduser --system --disabled-password --group --shell /bin/bash --home /home/gitea gitea

6. Créez la structure de répertoire de ``Gitea``. Tapez:

   .. code:: bash

      mkdir -p /var/lib/gitea/{data,log} /etc/gitea /run/gitea

7. Donnez les bonnes permissions aux répertoires. Tapez:

   .. code:: bash

      chown -R gitea:gitea /var/lib/gitea
      chown -R gitea:gitea /run/gitea
      chown -R root:gitea /etc/gitea
      chmod -R 750 /var/lib/gitea
      chmod 770 /etc/gitea

.. _`_création_des_bases_de_données_8`:

Création des bases de données
-----------------------------

Appliquez les opérations suivantes dans ISPConfig :

1. Allez dans la rubrique ``Sites``

   a. Allez dans le menu ``Database users`` pour définir un utilisateur
      MariaDB

      i.   Cliquez sur ``Add new User`` pour créer un nouvel utilisateur

      ii.  Saisissez les informations:

           - ``Database user:`` ← saisir votre nom d’utilisateur
             ``gitea`` par exemple

           - ``Database password:`` ← saisir `un mot de passe
             généré <#pass_gen>`__ ou en générer un en cliquant sur le
             bouton

           - ``Repeat Password:`` ← saisir de nouveau le mot de passe

      iii. Cliquez sur ``save``

   b. Allez dans le menu ``Databases`` pour créer la base de données

      i.   Cliquez sur ``Add new Database`` pour créer une nouvelle base
           de données

      ii.  Saisissez les informations:

           - ``Site:`` ← sélectionner le site ``example.com``

           - ``Database name:`` ← Saisissez le nom de la base de données
             ``gitea``

           - ``Database user:`` ← Sélectionnez ici l’utilisateur créé:
             ``cxgitea``. x: est le numéro de client.

      iii. Cliquez sur ``save``

.. note::

   ISPConfig préfixe automatiquement les noms de base de données et
   d’utilisateur par ``c`` suivi du numéro de client. La base et
   l’utilisateur à utiliser dans la suite de ce chapitre s’appellent
   donc tous les deux ``cxgitea`` (habituellement ``c0gitea``).

.. _`_téléchargez_et_installez_gitea`:

Téléchargez et installez Gitea
------------------------------

Appliquez les opérations suivantes:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Téléchargez la dernière version stable de gitea depuis le `site de
    téléchargement <https://dl.gitea.com/gitea/>`__ (la version est
    aussi indiquée sur
    `GitHub <https://github.com/go-gitea/gitea/releases>`__). Tapez pour
    un système 64 bits:

    .. code:: bash

       wget https://dl.gitea.com/gitea/28.4.0/gitea-28.4.0-linux-amd64 -O /usr/local/bin/gitea 
       chmod 755 /usr/local/bin/gitea

    - remplacez ``28.4.0`` par la dernière version stable. Sur un
      Raspberry Pi 64 bits, remplacez ``linux-amd64`` par
      ``linux-arm64``. N’utilisez pas le répertoire ``main`` qui
      contient la version de développement.

3.  Créez maintenant une entrée pour le launcher systemd. Tapez:

    .. code:: bash

       vi /etc/systemd/system/gitea.service

4.  Collez-y le texte suivant:

    .. code:: ini

       [Unit]
       Description=Gitea (Git with a cup of tea)
       After=network.target
       Wants=mariadb.service
       After=mariadb.service
       [Service]
       Type=simple
       User=gitea
       Group=gitea
       WorkingDirectory=/var/lib/gitea/
       RuntimeDirectory=gitea
       ExecStart=/usr/local/bin/gitea web -c /etc/gitea/app.ini
       Restart=always
       Environment=USER=gitea HOME=/home/gitea GITEA_WORK_DIR=/var/lib/gitea
       [Install]
       WantedBy=multi-user.target

5.  Rechargez la configuration de systemd. Tapez:

    .. code:: bash

       systemctl daemon-reload

6.  Activez et démarrez ``Gitea``. Tapez:

    .. code:: bash

       systemctl enable gitea.service
       systemctl start gitea.service

7.  Ouvrez votre navigateur sur l’url: https://gitea.example.com/install
    et remplissez les paramètres comme ci-après :

    - ``Type de base de données:`` ← Sélectionnez ``MySQL``

    - ``Hôte:`` ← Laissez ``127.0.0.1:3306`` (en cas d’erreur de
      connexion, essayez le socket ``/run/mysqld/mysqld.sock``)

    - ``Nom d’utilisateur:`` ← Tapez ``cxgitea`` (habituellement
      ``c0gitea``)

    - ``Mot de passe:`` ← Tapez le mot de passe saisi lors de la
      création de la base

    - ``Nom de base de données:`` ← Tapez ``cxgitea`` (habituellement
      ``c0gitea``)

    - ``Titre du site:`` ← mettez un titre de votre choix

    - ``Emplacement racine des dépôts:`` ← saisissez
      ``/home/gitea/gitea-repositories``

    - ``Répertoire racine Git LFS:`` ← Tapez ``/var/lib/gitea/data/lfs``

    - ``Exécuter avec le compte d’un autre utilisateur :`` ← Tapez
      ``gitea``

    - ``Domaine du serveur SSH:`` ← Tapez votre domaine. exemple :
      ``gitea.example.com``

    - ``Port du serveur SSH:`` ← Tapez 22 (ou le port choisi plus bas si
      vous activez une `connexion SSH dédiée <#gitea_ssh>`__)

    - ``Port d’écoute HTTP de Gitea:`` ← Tapez 3000

    - ``URL de base de Gitea:`` ← Tapez l’URL de votre domaine. Exemple:
      ``https://gitea.example.com``

    - ``Chemin des fichiers log:`` ← Tapez ``/var/lib/gitea/log``

    - ``Hôte SMTP:`` ← Tapez ``localhost``

    - ``Envoyer les e-mails en tant que:`` ← Tapez
      ``gitea@gitea.example.com``

    - ``Exiger la confirmation de l’e-mail lors de l’inscription:`` ←
      cochez la case

    - ``Activez les notifications par e-mail:`` ← cochez la case

    - ``Désactiver le formulaire d’inscription:`` ← cochez la case

    - ``Masquer les adresses e-mail par défaut:`` ← cochez la case

8.  Laissez le reste et cliquez sur ``Install Gitea``.

9.  Restreignez les permissions sur le fichier de configuration de
    gitea. Tapez:

    .. code:: bash

       chmod 750 /etc/gitea
       chown root:gitea /etc/gitea/app.ini
       chmod 640 /etc/gitea/app.ini

10. Redémarrez ``gitea``. Tapez:

    .. code:: bash

       systemctl restart gitea.service

.. _gitea_ssh:

Activer une connexion SSH dédiée
--------------------------------

En option, vous pouvez avoir envie de dédier une connexion SSH pour
Gitea:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Éditez le fichier de configuration. Tapez:

   .. code:: bash

      vi /etc/gitea/app.ini

3. Dans la section ``[server]``, trouvez les lignes suivantes et
   remplacez-les (ajoutez-les si elles n’existent pas):

   .. code:: ini

      START_SSH_SERVER = true
      SSH_PORT = 2222 

   - mettez ici le numéro de port que vous souhaitez

4. `Débloquez le port 2222 sur votre firewall <#firewall>`__

5. Redémarrez ``gitea``. Tapez:

   .. code:: bash

      systemctl restart gitea.service

6. Enjoy !

.. _`_update_de_gitea`:

Update de Gitea
---------------

Appliquez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Consultez les notes de version sur
   `GitHub <https://github.com/go-gitea/gitea/releases>`__ (certaines
   versions demandent des opérations particulières) et sauvegardez
   ``/var/lib/gitea``, ``/home/gitea/gitea-repositories``,
   ``/etc/gitea`` et la base de données.

3. Téléchargez la nouvelle version de gitea depuis le `site de
   téléchargement <https://dl.gitea.com/gitea/>`__. Tapez pour un
   système 64 bits:

   .. code:: bash

      systemctl stop gitea
      wget https://dl.gitea.com/gitea/28.4.0/gitea-28.4.0-linux-amd64 -O /usr/local/bin/gitea 
      chmod 755 /usr/local/bin/gitea
      systemctl start gitea

   - remplacez ``28.4.0`` par la dernière version stable. Sur un
     Raspberry Pi 64 bits, remplacez ``linux-amd64`` par
     ``linux-arm64``.

.. _`_installation_de_vaultwarden`:

Installation de vaultwarden
===========================

Le logiciel ``vaultwarden`` est un gestionnaire de mots de passe
relativement complet et gratuit. C’est une implémentation libre du
serveur ``Bitwarden``, compatible avec les applications et extensions
officielles de Bitwarden. Il peut être installé sur votre serveur VPS de
manière indépendante de l’éditeur Bitwarden.

.. _`_prérequis_2`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

.. _`_installation_du_serveur_vaultwarden`:

Installation du serveur vaultwarden
-----------------------------------

Nous allons installer Vaultwarden qui est la version libre de Bitwarden
et compatible avec ses APIs. Cette version consomme beaucoup moins de
ressources que le serveur officiel de Bitwarden.

Ouvrez un terminal et suivez la procédure:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Installez ``argon2``. Tapez:

   .. code:: bash

      apt install argon2

4. Créez un `mot de passe <#pass_gen>`__

5. Créez un code de hashage valide à partir de celui-ci et notez-le.
   Tapez:

   .. code:: bash

      echo -n "MySecretPassword" | argon2 "$(openssl rand -base64 32)" -e -id -k 19456 -t 2 -p 1 

   - remplacez ``MySecretPassword`` par le mot de passe créé. C’est ce
     mot de passe (et non le code de hashage) que vous saisirez pour
     accéder à la page d’administration.

6. Créez le docker de Vaultwarden. Tapez:

   .. code:: bash

      docker volume create vaultwarden_data
      docker run -d -p 1280:80 --name=vaultwarden --restart=always -v vaultwarden_data:/data:rw -e SMTP_HOST=mail.example.com -e SMTP_FROM=mailname@example.com -e SMTP_PORT=587 -e SMTP_SECURITY=starttls -e SMTP_USERNAME=mailname@example.com -e SMTP_PASSWORD=mailpassword -e ADMIN_TOKEN='Hashcode' -e SIGNUPS_ALLOWED=false -e DOMAIN=https://vaultwarden.example.com vaultwarden/server:latest 

   - ici il faut remplacer ``example.com`` par votre nom de domaine. Il
     faut aussi remplacer ``mailname@example.com`` par une boite mail
     valide sur le serveur et ``mailpassword`` par le mot de passe de
     cette boite mail valide. ``Hashcode`` doit être remplacé par le
     code de hashage généré (commençant par ``$argon2id$``), en gardant
     les apostrophes qui empêchent le shell d’interpréter les caractères
     ``$``. Ce code protège l’accès ``admin`` de vaultwarden.

.. _`_création_du_site_web_de_vaultwarden`:

Création du site web de vaultwarden
-----------------------------------

Appliquez la procédure suivante:

1. Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
   ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``vaultwarden``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``vaultwarden``.

   b. Le faire pointer vers le web folder ``vaultwarden``.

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

         # vaultwarden httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:1280/
         ProxyPassReverse / http://localhost:1280/

         RedirectMatch ^/$ https://vaultwarden.example.com 

      - remplacer ``example.com`` par votre nom de domaine

.. _`_configuration_du_site_vaultwarden`:

Configuration du site vaultwarden
---------------------------------

Votre site web ``vaultwarden`` est installé et opérationnel.

1. Pointez votre navigateur sur votre site web ``vaultwarden``

2. Le container ayant été lancé avec ``SIGNUPS_ALLOWED=false``, créez
   d’abord votre compte en envoyant une invitation depuis la page
   d’administration (voir ci-dessous), ou lancez temporairement le
   container avec ``SIGNUPS_ALLOWED=true``.

3. Loggez vous sur le site; vous pouvez maintenant créer des droits
   d’accès ou importer ceux d’un autre outil tel que ``lastpass`` ou
   ``1password``.

4. Vous pouvez aussi vous connecter en tant qu’admin en allant sur l’url
   https://vaultwarden.example.com/admin

5. Une fenêtre apparaît vous demandant le mot de passe d’administration.
   Saisissez le mot de passe à partir duquel vous avez généré le code de
   hachage.

6. Vous pouvez maintenant configurer des options dans vaultwarden.

7. Une option qu’il est important de configurer est la désactivation de
   la création de compte. Pour cela:

   - Allez dans ``General Settings``

   - Désactivez ``Allow new signups``. Cliquez sur ``Save`` (en bas à
     gauche).

8. Les utilisateurs non invités ne pourront plus créer de compte sur
   votre serveur.

9. C’est aussi l’effet de l’option ``-e SIGNUPS_ALLOWED=false`` utilisée
   au lancement du container. Attention, un réglage enregistré dans la
   page d’administration est prioritaire sur les variables
   d’environnement.

Sur votre smartphone ou dans votre navigateur, installez l’application
ou l’extension Bitwarden et configurez-la (option ``Auto-hébergé`` /
``Self-hosted``) pour pointer vers votre serveur en y configurant l’URL:
``https://vaultwarden.example.com`` Logguez vous.

Tout est prêt!

.. _`_upgrade_de_vaultwarden`:

Upgrade de vaultwarden
----------------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Portainer`` <#port_container_updt>`__ ou à l’aide de
```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour le docker de Vaultwarden. Tapez:

   .. code:: bash

      docker pull vaultwarden/server:latest
      docker stop vaultwarden
      docker rm vaultwarden
      docker run -d -p 1280:80 --name=vaultwarden --restart=always -v vaultwarden_data:/data:rw -e SMTP_HOST=mail.example.com -e SMTP_FROM=mailname@example.com -e SMTP_PORT=587 -e SMTP_SECURITY=starttls -e SMTP_USERNAME=mailname@example.com -e SMTP_PASSWORD=mailpassword -e ADMIN_TOKEN='Hashcode' -e SIGNUPS_ALLOWED=false -e DOMAIN=https://vaultwarden.example.com vaultwarden/server:latest 

   - ici il faut remplacer ``example.com`` par votre nom de domaine. Il
     faut aussi remplacer ``mailname@example.com`` par une boite mail
     valide sur le serveur et ``mailpassword`` par le mot de passe de
     cette boite mail valide. ``Hashcode`` doit être remplacé par le
     code de hashage généré (commençant par ``$argon2id$``), en gardant
     les apostrophes qui empêchent le shell d’interpréter les caractères
     ``$``. Ce code protège l’accès ``admin`` de vaultwarden.

.. _`_installation_de_heimdall`:

Installation de Heimdall
========================

Le logiciel ``Heimdall`` est un logiciel de portail offrant de
nombreuses possibilités de configuration.

.. _`_prérequis_3`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

.. _`_installation_du_serveur_heimdall`:

Installation du serveur Heimdall
--------------------------------

Nous allons installer Heimdall à partir de son container Docker.

Ouvrez un terminal et suivez la procédure:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Créez le docker de heimdall. Tapez:

   .. code:: bash

      docker volume create heimdall_data
      docker run -d -p 1281:443 --name=heimdall --restart=always -v heimdall_data:/config:rw -e PGID=1000 -e PUID=1000 linuxserver/heimdall

.. _`_création_du_site_web_de_heimdall`:

Création du site web de heimdall
--------------------------------

Appliquez la procédure suivante:

1. Allez dans ISPConfig dans la rubrique ``DNS``, sélectionnez le menu
   ``Zones``, Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``heimdall``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``heimdall``.

   b. Le faire pointer vers le web folder ``heimdall``.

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

         # redirect from server
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         # Supprimez la ligne suivante si le site cible n'est pas en https
         SSLProxyEngine On
         ProxyPreserveHost    On
         SSLProxyVerify none
         SSLProxyCheckPeerCN off
         SSLProxyCheckPeerName off
         SSLProxyCheckPeerExpire off

         ProxyPass / https://localhost:1281/
         ProxyPassReverse / https://localhost:1281/

         RedirectMatch ^/$ https://heimdall.example.com 

      - remplacer ``example.com`` par votre nom de domaine

.. _`_configuration_du_site_heimdall`:

Configuration du site heimdall
------------------------------

Votre site web ``heimdall`` est installé et opérationnel.

1. Pointez votre navigateur sur votre site web ``heimdall``

2. Créez un compte avec votre login et choisissez un mot de passe.

3. Sélectionnez l’icone User (3ème icône en forme de portrait à droite).

4. Sélectionnez Admin et cliquez sur l’icône modifier

5. Tapez un mot de passe et confirmez-le. Sélectionnez "Allow logging in
   from a specific URL". Cliquez sur "Enregistrer"

6. Une URL est maintenant disponible; vous pouvez la mettre comme page
   d’accueil de votre navigateur

Tout est prêt!

.. _`_upgrade_de_heimdall`:

Upgrade de Heimdall
-------------------

Rien à faire pour la mise à jour si vous utilisez ``Watchtower`` Vous
pouvez aussi appliquer la procédure de mise à jour des containers à
l’aide de ```Portainer`` <#port_container_updt>`__ ou à l’aide de
```Yacht`` <#yacht_container_updt>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Allez dans le répertoire de root

3. Mettez à jour le docker de heimdall. Tapez:

   .. code:: bash

      docker pull linuxserver/heimdall
      docker stop heimdall
      docker rm heimdall
      docker run -d -p 1281:443 --name=heimdall --restart=always -v heimdall_data:/config:rw -e PGID=1000 -e PUID=1000 linuxserver/heimdall

.. _`_installation_du_système_de_partage_de_fichiers_seafile`:

Installation du système de partage de fichiers Seafile
======================================================

Seafile est un système de partage de fichier simple et efficace. Il
existe des clients de connexion pour Windows, Linux, macOS, Android,
IOS.

Cette installation est optionnelle.

Depuis la version 12, Seafile est distribué et documenté en priorité
sous forme de containers docker. Nous installons ici Seafile Community
Edition 13 avec ``docker compose``: le container Seafile est livré avec
ses propres containers MariaDB et Redis, il n’est donc pas nécessaire de
créer de base de données dans ISPConfig. Le site web ISPConfig sert
uniquement de proxy inverse et gère le certificat Let’s Encrypt.

.. _`_prérequis_4`:

Prérequis
---------

Il vous faudra tout d’abord installer ``docker`` et le plugin
``docker compose`` en vous référant au chapitre qui y est consacré.

.. _`_création_du_site_web_de_seafile`:

Création du site web de Seafile
-------------------------------

Appliquez la procédure suivante dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``seafile``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``seafile``.

   b. Le faire pointer vers le web folder ``seafile``.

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

         # seafile : seahub et seafhttp sont servis par le container sur le port 8090
         #
         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On
         ProxyTimeout 36000
         ProxyPass / http://127.0.0.1:8090/
         ProxyPassReverse / http://127.0.0.1:8090/

   j. Cliquez sur ``Save``

.. _`_téléchargez_et_installez_seafile`:

Téléchargez et installez Seafile
--------------------------------

La procédure d’installation officielle de Seafile sous docker se trouve
`ici <https://manual.seafile.com/latest/setup/setup_ce_by_docker/>`__.
La configuration avec un proxy inverse autre que Caddy est décrite
`ici <https://manual.seafile.com/latest/setup/use_other_reverse_proxy/>`__.

Appliquez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Créez le répertoire de Seafile et téléchargez les fichiers de
    configuration de docker compose. Tapez:

    .. code:: bash

       mkdir /opt/seafile
       cd /opt/seafile
       wget -O .env https://manual.seafile.com/13.0/repo/docker/ce/env 
       wget https://manual.seafile.com/13.0/repo/docker/ce/seafile-server.yml 

    - ``13.0`` est la version majeure de Seafile au moment de
      l’écriture. Vérifiez la dernière version dans la `documentation
      officielle <https://manual.seafile.com/latest/setup/setup_ce_by_docker/>`__.

3.  Générez une clé d’au moins 32 caractères pour ``JWT_PRIVATE_KEY`` et
    deux `mots de passe <#pass_gen>`__ (un pour l’utilisateur root de
    MariaDB et un pour l’utilisateur seafile de la base). Pour la clé,
    vous pouvez taper:

    .. code:: bash

       openssl rand -hex 32

4.  Éditez le fichier ``.env``. Tapez:

    .. code:: bash

       vi /opt/seafile/.env

5.  Modifiez les lignes suivantes:

    .. code:: ini

       COMPOSE_FILE='seafile-server.yml' 
       SEAFILE_SERVER_HOSTNAME=seafile.example.com 
       SEAFILE_SERVER_PROTOCOL=https
       TIME_ZONE=Europe/Paris
       JWT_PRIVATE_KEY=cle_generee 
       SEAFILE_MYSQL_DB_PASSWORD=mot_de_passe_seafile 
       INIT_SEAFILE_MYSQL_ROOT_PASSWORD=mot_de_passe_root 
       INIT_SEAFILE_ADMIN_EMAIL=admin@example.com 
       INIT_SEAFILE_ADMIN_PASSWORD=mot_de_passe_admin 
       ENABLE_SEADOC=false 

    - on retire ``caddy.yml`` (Apache/ISPConfig sert de proxy inverse)
      et ``seadoc.yml`` (éditeur de documents en ligne optionnel)

    - mettre à la place de ``example.com`` votre nom de domaine

    - coller ici la clé générée à l’étape précédente

    - mettre ici les mots de passe générés à l’étape précédente

    - l’adresse mail et le mot de passe du compte administrateur de
      Seafile. Ces deux valeurs ne sont utilisées qu’au premier
      lancement.

    - SeaDoc n’est pas installé. Si vous souhaitez l’utiliser, référez
      vous à la documentation officielle (il faut ajouter des règles de
      proxy pour ``/sdoc-server/`` et ``/socket.io``).

6.  Éditez le fichier ``seafile-server.yml``. Tapez:

    .. code:: bash

       vi /opt/seafile/seafile-server.yml

7.  Dans le service ``seafile``, remplacez les lignes de ``ports``
    commentées et supprimez les lignes ``labels`` utilisées par Caddy.
    Remplacez:

    .. code:: yaml

           # ports:
           #   - "80:80"
           labels:
             caddy: ${SEAFILE_SERVER_PROTOCOL:-http}://${SEAFILE_SERVER_HOSTNAME:?Variable is not set or empty}
             caddy.reverse_proxy: "{{upstreams 80}}"

    par:

    .. code:: yaml

           ports:
             - "127.0.0.1:8090:80" 

    - le port 80 du container est publié sur le port 8090 du serveur,
      uniquement en local: il n’est donc pas accessible de l’extérieur
      et il n’y a pas de port à ouvrir sur le firewall (voir `les
      considérations de sécurité de docker <#docker_security>`__).

8.  Démarrez Seafile. Tapez:

    .. code:: bash

       cd /opt/seafile
       docker compose up -d
       docker logs -f seafile

9.  Attendez que le log indique que ``Seahub`` est démarré puis tapez
    ``CTRL-C`` pour quitter l’affichage du log. Le premier lancement
    crée les bases de données et le compte administrateur et peut
    prendre quelques minutes.

10. Faites pointer votre navigateur sur https://seafile.example.com

11. La page de login de Seafile doit s’afficher. Connectez-vous avec
    l’adresse mail et le mot de passe administrateur indiqués dans le
    fichier ``.env``.

12. Changez si besoin le mot de passe administrateur dans le profil de
    l’utilisateur: modifier ``INIT_SEAFILE_ADMIN_PASSWORD`` après le
    premier lancement n’a aucun effet.

Les containers sont configurés avec ``restart: unless-stopped``: Seafile
redémarre donc automatiquement avec le serveur, il n’est pas nécessaire
de créer un script de lancement.

Les données de Seafile se trouvent dans ``/opt/seafile-data`` et la base
de données dans ``/opt/seafile-mysql``. Pensez à les inclure dans vos
sauvegardes (voir le chapitre sur `borg <#borg>`__).

.. _`_upgrade_de_seafile`:

Upgrade de Seafile
------------------

La procédure de mise à jour officielle de Seafile sous docker se trouve
`ici <https://manual.seafile.com/latest/upgrade/upgrade_docker/>`__

Pour une mise à jour mineure (par exemple 13.0.x vers 13.0.y), suivez la
procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour les images et relancez les containers. Tapez:

   .. code:: bash

      cd /opt/seafile
      docker compose pull
      docker compose up -d

3. Vérifiez que vous savez accéder à Seafile tant sur le site web
   qu’avec vos applis PC et smartphone

Pour une mise à jour majeure (par exemple 13.0 vers 14.0), lisez les
notes de mise à jour de la documentation officielle: il faut en général
télécharger le nouveau fichier ``seafile-server.yml`` (et y refaire la
modification des ``ports`` décrite plus haut), changer le tag des images
dans le fichier ``.env`` puis relancer ``docker compose up -d``.

.. note::

   Si vous aviez une ancienne installation de Seafile hors docker
   (répertoire ``/var/lib/seafile``), la migration vers docker est
   décrite dans la documentation officielle. Sauvegardez vos données et
   vos bases ``ccnetdb``, ``seafiledb`` et ``seahubdb`` avant toute
   opération.

.. _`_installation_du_système_de_monitoring_grafana`:

Installation du système de monitoring Grafana
=============================================

Grafana est un logiciel de visualisation et d’analyse à code source
ouvert. Il vous permet d’interroger, de visualiser, d’alerter et
d’explorer vos mesures, quel que soit l’endroit où elles sont stockées.
En clair, il vous fournit des outils pour transformer vos données de
base de données de séries chronologiques (TSDB) en de magnifiques
graphiques et visualisations. Grafana s’appuie sur Prometheus afin
d’obtenir des métriques. Loki est aussi installé pour réaliser une
analyse précise des fichiers de logs.

Cette installation est optionnelle puisque Munin est déjà installé sur
votre système.

.. _`_création_du_site_web_de_grafana`:

Création du site web de Grafana
-------------------------------

Appliquez la procédure suivante:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``grafana``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``grafana``.

   b. Le faire pointer vers le web folder ``grafana``.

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

         # grafana httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:3000/ 
         ProxyPassReverse / http://localhost:3000/

         RedirectMatch ^/$ https://grafana.example.com 

      - remplacer ``example.com`` par votre nom de domaine

      - Grafana écoute par défaut sur le port 3000. Le port 3100 est
        celui de Loki (voir plus bas).

.. _`_installation_de_grafana`:

Installation de Grafana
-----------------------

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Ajoutez le dépôt APT de Grafana et sa clé. Tapez:

    .. code:: bash

       apt install wget gnupg
       mkdir -p /etc/apt/keyrings
       wget -O /etc/apt/keyrings/grafana.asc https://apt.grafana.com/gpg-full.key
       chmod 644 /etc/apt/keyrings/grafana.asc
       echo "deb [signed-by=/etc/apt/keyrings/grafana.asc] https://apt.grafana.com stable main" > /etc/apt/sources.list.d/grafana.list

3.  Installez les paquets. Tapez:

    .. code:: bash

       apt update
       apt install grafana prometheus prometheus-node-exporter prometheus-mysqld-exporter prometheus-apache-exporter prometheus-bind-exporter prometheus-process-exporter

4.  Editez la configuration de Prometheus. Tapez:

    .. code:: bash

       vi /etc/prometheus/prometheus.yml

5.  Dans la section ``scrape_configs:``, remplacez les jobs
    ``prometheus`` et ``node`` déjà présents par les lignes suivantes:

    .. code:: yaml

         - job_name: 'prometheus'

           # Override the global default and scrape targets from this job every 5 seconds.
           scrape_interval: 5s
           scrape_timeout: 5s

           # metrics_path defaults to '/metrics'
           # scheme defaults to 'http'.

           static_configs:
             - targets: ['localhost:9090']

         - job_name: node
           # If prometheus-node-exporter is installed, grab stats about the local
           # machine by default.
           static_configs:
             - targets: ['localhost:9100']

         - job_name: dns-master
           static_configs:
             - targets: ['localhost:9119']
               labels:
                 alias: dns-master

         - job_name: apache
           static_configs:
             - targets: ['localhost:9117']

         - job_name: process
           static_configs:
             - targets: ['localhost:9256']

         - job_name: mysql
           static_configs:
             - targets: ['localhost:9104']

6.  Editez la configuration de ``prometheus-process-exporter``. Tapez:

    .. code:: bash

       vi /etc/default/prometheus-process-exporter

7.  Remplacez la ligne ``ARGS=""`` par:

    ::

       ARGS="-procnames postgres,dovecot,apache2,sshd,php-fpm8.4,rspamd,named,mariadbd" 

    - ``php-fpm8.4`` correspond à la version de PHP de Debian 13 trixie.
      Si vous avez installé d’autres versions de PHP, ajoutez les noms
      de processus correspondants (par exemple ``php-fpm8.3``). La
      commande ``ps -e | grep php-fpm`` affiche les noms utilisés sur
      votre serveur.

8.  Créez dans MariaDB un utilisateur ``prometheus`` qui se connecte par
    la socket Unix, sans mot de passe. Tapez:

    .. code:: bash

       mysql -p

9.  Tapez votre mot de passe root pour MariaDB, puis tapez:

    .. code:: mysql

       CREATE USER IF NOT EXISTS 'prometheus'@'localhost' IDENTIFIED VIA unix_socket WITH MAX_USER_CONNECTIONS 3;
       GRANT PROCESS, REPLICATION CLIENT, SELECT ON *.* TO 'prometheus'@'localhost';
       FLUSH PRIVILEGES;
       EXIT;

10. Créez le fichier de connexion de ``prometheus-mysqld-exporter``.
    Tapez:

    .. code:: bash

       vi /etc/prometheus/mysqld-exporter.cnf

11. Ajoutez les lignes suivantes:

    ::

       [client]
       user=prometheus
       socket=/run/mysqld/mysqld.sock

12. Editez la configuration de ``prometheus-mysqld-exporter``. Tapez:

    .. code:: bash

       vi /etc/default/prometheus-mysqld-exporter

13. Remplacez la ligne ``ARGS=""`` par:

    ::

       ARGS='--config.my-cnf /etc/prometheus/mysqld-exporter.cnf --collect.info_schema.tables.databases="*" --collect.auto_increment.columns --collect.perf_schema.file_instances.filter=".*" --collect.info_schema.tablestats'

    Il n’est plus nécessaire de rendre ``/etc/mysql/debian.cnf`` lisible
    par tous : l’exporter tourne sous l’utilisateur système
    ``prometheus`` et s’authentifie par la socket Unix.

14. Ajustez la configuration de bind pour servir des statistiques.
    Tapez:

    .. code:: bash

       vi /etc/bind/named.conf

15. Ajoutez dans le fichier:

    ::

       statistics-channels {
         inet 127.0.0.1 port 8053 allow { 127.0.0.1; };
       };

16. Activez dans MariaDB quelques statistiques. Tapez:

    .. code:: bash

       mysql -p

17. Tapez votre mot de passe root pour MariaDB, puis tapez:

    .. code:: mysql

       INSTALL PLUGIN QUERY_RESPONSE_TIME_AUDIT SONAME 'query_response_time.so';
       INSTALL PLUGIN QUERY_RESPONSE_TIME SONAME 'query_response_time.so';
       INSTALL PLUGIN QUERY_RESPONSE_TIME_READ SONAME 'query_response_time.so';
       INSTALL PLUGIN QUERY_RESPONSE_TIME_WRITE SONAME 'query_response_time.so';
       SET GLOBAL query_response_time_stats=ON;
       SET GLOBAL userstat=ON;

18. Les commandes ``SET GLOBAL`` sont perdues au redémarrage de MariaDB.
    Pour les rendre permanentes, éditez le fichier
    ``/etc/mysql/mariadb.conf.d/90-stats.cnf``. Tapez:

    .. code:: bash

       vi /etc/mysql/mariadb.conf.d/90-stats.cnf

19. Ajoutez les lignes suivantes:

    ::

       [mariadb]
       query_response_time_stats=ON
       userstat=ON

20. Redémarrez les services. Tapez:

    .. code:: bash

       systemctl restart named
       systemctl restart prometheus
       systemctl restart prometheus-mysqld-exporter
       systemctl restart prometheus-process-exporter

21. Vérifiez que toutes les cibles de Prometheus sont dans l’état
    ``up``. Tapez:

    .. code:: bash

       curl -s http://localhost:9090/api/v1/targets | grep -o '"health":"[a-z]*"'

22. Activez et démarrez Grafana (le paquet ne le démarre pas
    automatiquement). Tapez:

    .. code:: bash

       systemctl daemon-reload
       systemctl enable --now grafana-server

23. Allez sur votre site https://grafana.example.com. Loguez vous avec
    le login ``admin`` et le mot de passe ``admin``. Grafana vous
    demande immédiatement de changer ce mot de passe : saisissez `votre
    mot de passe généré <#pass_gen>`__.

24. Dans le menu ``Connections`` → ``Data sources``, ajoutez une source
    de données de type ``Prometheus`` avec l’URL
    ``http://localhost:9090``, puis cliquez sur ``Save & test``.

25. Vous pouvez ensuite importer des tableaux de bord prêts à l’emploi
    depuis https://grafana.com/grafana/dashboards/ (menu ``Dashboards``
    → ``New`` → ``Import``), par exemple ``Node Exporter Full`` (ID
    1860).

.. _`_installation_et_configuration_de_loki`:

Installation et configuration de Loki
-------------------------------------

Loki est fourni sous forme de paquet dans le dépôt APT de Grafana ajouté
ci-dessus. Le paquet installe le binaire ``/usr/bin/loki``, la
configuration ``/etc/loki/config.yml`` et le service ``loki``.

Pour installer Loki, appliquez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install loki

3. La configuration fournie stocke les données dans ``/tmp/loki``. Sur
   Debian 13, ``/tmp`` est vidé à chaque redémarrage : déplacez le
   stockage dans ``/var/lib/loki``, réduisez le niveau de log et
   désactivez l’envoi de statistiques à Grafana Labs. Tapez:

   .. code:: bash

      mkdir -p /var/lib/loki
      chown loki /var/lib/loki
      sed -i 's#/tmp/loki#/var/lib/loki#g; s/log_level: debug/log_level: warn/' /etc/loki/config.yml
      printf 'analytics:\n  reporting_enabled: false\n' >> /etc/loki/config.yml

4. Redémarrez Loki et vérifiez que le service est actif. Tapez:

   .. code:: bash

      systemctl enable loki
      systemctl restart loki
      systemctl status loki

5. Testez Loki. Tapez:

   .. code:: bash

      curl http://127.0.0.1:3100/ready

6. La commande doit afficher ``ready`` (attendez une quinzaine de
   secondes après le démarrage si ce n’est pas le cas). Loki écoute sur
   les ports 3100 et 9096 : laissez ces ports bloqués sur votre
   `firewall <#firewall>`__, seuls Grafana et Promtail, qui tournent sur
   le même serveur, y accèdent.

.. _`_installation_et_configuration_de_promtail`:

Installation et configuration de Promtail
-----------------------------------------

.. warning::

   Promtail est en fin de vie depuis le 2 mars 2026 et ne reçoit plus de
   mises à jour. Grafana Labs recommande de migrer vers `Grafana
   Alloy <https://grafana.com/docs/alloy/latest/>`__ (paquet ``alloy``
   du même dépôt APT). La procédure ci-dessous installe la dernière
   version publiée de Promtail (3.6.x).

Installez maintenant Promtail:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt install promtail
      usermod -a -G adm promtail
      mkdir -p /var/lib/promtail
      chown promtail /var/lib/promtail

   L’ajout de l’utilisateur ``promtail`` au groupe ``adm`` lui permet de
   lire les fichiers de ``/var/log``.

3. Editez la configuration de Promtail. Tapez:

   .. code:: bash

      vi /etc/promtail/config.yml

4. Remplacez son contenu par le texte suivant puis sauvez:

   .. code:: yaml

      server:
        http_listen_port: 9080
        grpc_listen_port: 0

      positions:
        filename: /var/lib/promtail/positions.yaml

      clients:
        - url: http://127.0.0.1:3100/loki/api/v1/push

      scrape_configs:
      - job_name: system
        static_configs:
        - targets:
            - localhost
          labels:
            job: varlogs
            __path__: /var/log/{*.log,*/*.log}

5. Redémarrez Promtail et vérifiez que tout est fonctionnel. Tapez:

   .. code:: bash

      systemctl enable promtail
      systemctl restart promtail
      systemctl status promtail
      curl http://127.0.0.1:9080/ready

6. La dernière commande doit indiquer que Promtail est prêt (``Ready``).

7. Allez sur votre site Grafana https://grafana.example.com et ajoutez
   une source de données de type ``Loki`` (menu ``Connections`` →
   ``Data sources``).

8. Mettez l’URL suivante: http://127.0.0.1:3100 . Laissez tout le reste
   tel quel et cliquez sur ``Save & test``.

9. Vous pouvez maintenant explorer vos logs en utilisant le menu
   ``Explore`` sur la gauche. Sélectionnez la source ``Loki``, passez en
   mode ``Code`` et essayez cette requête:

   ::

      {job="varlogs"}

.. _`_upgrade_de_grafana`:

Upgrade de Grafana
------------------

Grafana, Loki et Promtail sont installés à partir du dépôt APT de
Grafana, Prometheus et ses exporters à partir des paquets Debian. La
mise à jour s’effectue donc avec le reste du système.

Appliquez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Tapez:

   .. code:: bash

      apt update
      apt upgrade

3. Allez sur votre site Grafana https://grafana.example.com

4. Vérifiez que tout fonctionne

.. note::

   Promtail ne sera plus mis à jour au-delà de la version 3.6.x (voir
   l’avertissement plus haut).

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

.. _`_installation_dun_serveur_de_vpn_wireguard`:

Installation d’un serveur de VPN Wireguard
==========================================

WireGuard est un VPN simple et rapide. Nous allons l’installer avec
``wg-easy`` qui fournit en plus une interface web de gestion des
clients.

.. _`_création_du_site_web_de_wireguard`:

Création du site web de Wireguard
---------------------------------

Appliquez la procédure suivante dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``wireguard``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``wireguard``.

   b. Le faire pointer vers le web folder ``wireguard``.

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

         # wireguard httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass / http://localhost:51821/
         ProxyPassReverse / http://localhost:51821/

         RedirectMatch ^/$ https://wireguard.example.com 

      - remplacer ``example.com`` par votre nom de domaine

.. _`_installation_de_wireguard`:

Installation de Wireguard
-------------------------

Nous allons installer wg-easy qui est un container qui implémente
wireguard dans un docker. Il vous faudra tout d’abord installer
``docker`` en vous référant au chapitre qui y est consacré.

.. note::

   Depuis la version 15, wg-easy ne se configure plus par les variables
   ``WG_HOST``, ``PASSWORD``, ``WG_PORT`` ou ``LANG``: le compte
   administrateur, le nom d’hôte et le port sont saisis dans un
   assistant au premier lancement, puis dans le menu d’administration.
   Si vous mettez à jour une version 14, téléchargez d’abord la
   sauvegarde ``wg0.json`` depuis l’interface web (bouton ``Backup``) ou
   copiez le fichier ``/etc/wg-easy/wg0.json``: vous pourrez l’importer
   dans l’assistant.

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Installez Wireguard. Tapez:

   .. code:: bash

      docker run -d \
        --name=wg-easy \
        -e DISABLE_IPV6=true \ 
        -v /etc/wg-easy:/etc/wireguard \
        -v /lib/modules:/lib/modules:ro \
        -p 51820:51820/udp \
        -p 127.0.0.1:51821:51821/tcp \ 
        --cap-add=NET_ADMIN \
        --cap-add=SYS_MODULE \
        --sysctl="net.ipv4.conf.all.src_valid_mark=1" \
        --sysctl="net.ipv4.ip_forward=1" \
        --restart unless-stopped \
        ghcr.io/wg-easy/wg-easy:15 

   - désactive l’IPv6 dans le VPN. Si vous souhaitez l’IPv6, suivez
     l’exemple de la `documentation de
     wg-easy <https://wg-easy.github.io/wg-easy/latest/examples/tutorials/docker-run/>`__
     qui crée un réseau docker dédié.

   - l’interface web n’est accessible qu’au travers du proxy Apache
     configuré plus haut

   - le tag ``15`` suit automatiquement les mises à jour mineures de la
     version 15

3. Configurez votre `firewall <#firewall>`__ pour ouvrir le port 51820
   en mode UDP

4. Pointez votre navigateur sur ``https://wireguard.example.com``
   (remplacez ``example.com`` par votre nom de domaine). L’assistant de
   configuration s’affiche:

   a. Créez le compte administrateur avec un nom d’utilisateur et un
      `mot de passe généré <#pass_gen>`__

   b. Indiquez si vous avez une configuration existante (fichier
      ``wg0.json`` d’une version 14) à importer

   c. Dans ``Host``, saisissez le nom DNS de votre serveur (par exemple
      ``wireguard.example.com``) ou son adresse IP publique, et laissez
      le port ``51820``

5. Vous pouvez ensuite créer vos clients VPN et récupérer leur
   configuration ou leur QR code depuis l’interface web.

.. _`_update_de_wireguard`:

Update de Wireguard
-------------------

Rien à faire pour la mise à jour si vous utilisez
`Watchtower <#watchtower>`__

Sinon, effectuez les opérations suivantes:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Mettez à jour le docker de wg-easy. Tapez:

   .. code:: bash

      docker pull ghcr.io/wg-easy/wg-easy:15
      docker stop wg-easy
      docker rm wg-easy
      docker run -d \
        --name=wg-easy \
        -e DISABLE_IPV6=true \ 
        -v /etc/wg-easy:/etc/wireguard \
        -v /lib/modules:/lib/modules:ro \
        -p 51820:51820/udp \
        -p 127.0.0.1:51821:51821/tcp \ 
        --cap-add=NET_ADMIN \
        --cap-add=SYS_MODULE \
        --sysctl="net.ipv4.conf.all.src_valid_mark=1" \
        --sysctl="net.ipv4.ip_forward=1" \
        --restart unless-stopped \
        ghcr.io/wg-easy/wg-easy:15 

   - désactive l’IPv6 dans le VPN. Si vous souhaitez l’IPv6, suivez
     l’exemple de la `documentation de
     wg-easy <https://wg-easy.github.io/wg-easy/latest/examples/tutorials/docker-run/>`__
     qui crée un réseau docker dédié.

   - l’interface web n’est accessible qu’au travers du proxy Apache
     configuré plus haut

   - le tag ``15`` suit automatiquement les mises à jour mineures de la
     version 15

3. Lors d’un changement de version majeure (version 14 vers 15 par
   exemple), consultez le guide de migration de la `documentation de
   wg-easy <https://wg-easy.github.io/wg-easy/latest/>`__ et changez le
   tag de l’image.

.. _`_installation_dun_serveur_de_bureau_à_distance_guacamole`:

Installation d’un serveur de bureau à distance Guacamole
========================================================

Apache Guacamole est un logiciel opensource et une application web de
bureau à distance qui vous permet d’accéder à vos machines de bureau par
le biais d’un navigateur web. Il s’agit d’une appli web html5 qui prend
en charge des protocoles standard comme VNC, RDP et SSH. Vous n’avez pas
besoin d’installer de logiciels ou de plugins sur les machines clientes:
un navigateur suffit. Avec Guacamole, vous pouvez facilement passer d’un
bureau d’une machine à l’autre avec le même navigateur.

Guacamole est assez ancien et d’un point de vue protocole, il ne saura
pas se connecter avec des serveurs VNC utilisant les piles
cryptographiques récentes (comme celle de ``wayvnc``). Il faut
configurer le serveur VNC en mode compatible avec le protocole RFB 3.8
et une authentification par mot de passe VNC classique.

.. _`_création_du_site_web_de_guacamole`:

Création du site web de Guacamole
---------------------------------

Appliquez les opérations suivantes dans ISPConfig:

1. Allez dans la rubrique ``DNS``, sélectionnez le menu ``Zones``,
   Sélectionnez votre Zone, Allez dans l’onglet ``Records``.

   a. Cliquez sur ``A`` et saisissez:

      - ``Hostname:`` ← Tapez ``guacamole``

      - ``IP-Address:`` ← Double cliquez et sélectionnez l’adresse IP de
        votre serveur

   b. Cliquez sur ``Save``

2. Créer un `sub-domain (vhost) <#subdomain-site>`__ dans le
   configurateur de sites.

   a. Lui donner le nom ``guacamole``.

   b. Le faire pointer vers le web folder ``guacamole``.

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

         # guacamole httpserver
         #

         SetEnvIf Authorization "(.*)" HTTP_AUTHORIZATION=$1
         ProxyPreserveHost    On

         ProxyPass /guacamole http://localhost:8085/guacamole
         ProxyPassReverse /guacamole http://localhost:8085/guacamole

         RedirectMatch ^/$ https://guacamole.example.com 

      - remplacer ``example.com`` par votre nom de domaine

   j. Cliquez sur ``Save``

.. _`_installation_du_guacamole`:

Installation du Guacamole
-------------------------

L’application web de Guacamole (version 1.6.0 actuellement) est prévue
pour Tomcat 9 (API servlet ``javax``). Or Debian 13 « trixie » ne
fournit plus que Tomcat 10 (API ``jakarta``) et n’a plus le paquet
``freerdp2-dev``; l’ancienne méthode qui consistait à installer Tomcat 9
depuis le dépôt de Debian 11 « bullseye » n’est plus recommandée (dépôt
en fin de vie). Nous allons donc installer Guacamole à partir des images
Docker officielles ``guacamole/guacd`` et ``guacamole/guacamole``, avec
une base de données MariaDB dans un container dédié.

Il vous faudra tout d’abord installer ``docker`` en vous référant au
chapitre qui y est consacré.

Suivez la procédure suivante:

1.  `Loguez vous comme root sur le serveur <#root_login>`__

2.  Créez les répertoires de Guacamole. Tapez:

    .. code:: bash

       mkdir -p /opt/guacamole/init /opt/guacamole/db
       cd /opt/guacamole

3.  Générez le script de création des tables de la base de données.
    Tapez:

    .. code:: bash

       docker run --rm guacamole/guacamole:1.6.0 /opt/guacamole/bin/initdb.sh --mysql > init/initdb.sql

4.  Créez le fichier ``docker-compose.yml``. Tapez:

    .. code:: bash

       vi /opt/guacamole/docker-compose.yml

5.  Insérez dans le fichier:

    .. code:: yaml

       services:
         guacd:
           image: guacamole/guacd:1.6.0 
           container_name: guacd
           restart: unless-stopped
           extra_hosts:
             - "host.docker.internal:host-gateway" 

         guacamole-db:
           image: mariadb:11.8
           container_name: guacamole-db
           restart: unless-stopped
           environment:
             MARIADB_ROOT_PASSWORD: mot_de_passe_root 
             MARIADB_DATABASE: guacamole_db
             MARIADB_USER: guacamole_user
             MARIADB_PASSWORD: mot_de_passe_db 
           volumes:
             - ./db:/var/lib/mysql
             - ./init:/docker-entrypoint-initdb.d:ro 

         guacamole:
           image: guacamole/guacamole:1.6.0 
           container_name: guacamole
           restart: unless-stopped
           depends_on:
             - guacd
             - guacamole-db
           environment:
             GUACD_HOSTNAME: guacd
             MYSQL_ENABLED: "true"
             MYSQL_HOSTNAME: guacamole-db
             MYSQL_DATABASE: guacamole_db
             MYSQL_USERNAME: guacamole_user
             MYSQL_PASSWORD: mot_de_passe_db 
           ports:
             - "127.0.0.1:8085:8080" 

    - vérifiez la dernière version sur la `page des
      releases <https://guacamole.apache.org/releases/>`__. Les deux
      images doivent avoir la même version.

    - permet aux connexions Guacamole d’atteindre la machine hôte sous
      le nom ``host.docker.internal``

    - remplacez ``mot_de_passe_root`` et ``mot_de_passe_db`` par deux
      `mots de passe générés <#pass_gen>`__. ``mot_de_passe_db`` doit
      être identique dans les deux services.

    - le script ``initdb.sql`` n’est exécuté qu’à la première création
      de la base (répertoire ``db`` vide)

    - Guacamole n’est accessible que depuis le serveur lui-même, sur le
      port 8085 utilisé par le proxy Apache configuré plus haut (le port
      8080 est déjà utilisé par ISPConfig)

6.  Lancez Guacamole. Tapez:

    .. code:: bash

       docker compose up -d

7.  Vérifiez au bout d’une minute que tout s’est bien lancé avec
    ``docker compose logs guacamole``.

8.  Allez sur le site de ``guacamole.example.com/guacamole``

9.  Loguez vous avec le compte: ``guacadmin`` et password: ``guacadmin``

10. Commencez par cliquer sur ``guacadmin`` → ``paramètres`` →
    ``utilisateurs``\ → ``Nouvel Utilisateur``

    - ``Identifiant`` ← Tapez ``admin``

    - ``Mot de passe`` ← Tapez votre `mot de passe généré <#pass_gen>`__

    - ``Répétez mot de passe`` ← Retapez votre mot de passe

    - ``Permissions`` ← activer toutes les options

11. Déconnectez vous et reconnectez vous avec le login ``admin``

12. Cliquez sur ``admin`` → ``paramètres`` → ``utilisateurs`` →
    ``guacadmin``

13. Supprimez ce compte utilisateur

14. Les connexions vers la machine hôte se font avec le nom d’hôte
    ``host.docker.internal`` (et non ``localhost`` qui désigne le
    container lui-même). Vérifiez que votre `firewall <#firewall>`__
    autorise les connexions venant des réseaux docker (172.16.0.0/12)
    vers les ports 22 et 5900 de l’hôte.

15. Si vous avez activé VNC. Cliquez sur ``Admin`` → ``Paramètres`` →
    ``Connexions`` → ``Nouvelle Connexion``

    - ``Nom`` ← Tapez ``Local server VNC``

    - ``Protocole`` ← Sélectionnez ``VNC``

    - ``Paramètres`` → ``Nom d’hôte`` ← Tapez ``host.docker.internal``

    - ``Paramètres`` → ``port`` ← Tapez ``5900``

    - ``Paramètres`` → ``Mot de passe`` ← Tapez votre mot de passe VNC
      de votre machine locale.

    - Cochez ``SFTP`` → ``Activer SFTP``

    - ``SFTP`` → ``Nom d’hôte`` ← Tapez ``host.docker.internal``

    - ``SFTP`` → ``Identifiant`` ← Tapez un login sur votre Hôte

    - ``SFTP`` → ``Mot de passe`` ← Tapez le mot de passe de ce login

16. Cliquez sur ``Admin`` → ``Paramètres`` → ``Connexions`` →
    ``Nouvelle Connexion``

    - ``Nom`` ← Tapez ``Local server SSH``

    - ``Protocole`` ← Sélectionnez ``SSH``

    - ``Paramètres`` → ``Nom d’hôte`` ← Tapez ``host.docker.internal``

    - ``Paramètres`` → ``port`` ← Tapez ``22``

    - ``Paramètres`` → ``Identifiant`` ← Tapez un login sur votre Hôte

    - ``Paramètres`` → ``Mot de passe`` ← Tapez votre mot de passe de
      compte

    - Cochez ``SFTP`` → ``Activer SFTP``

    - ``SFTP`` → ``File browser root directory`` ← Tapez ``/``

17. Vous pouvez maintenant vérifier vos connexions en vous loguant avec
    l’un des deux profils.

18. L’appui simultané sur ``SHIFT`` ``CTRL`` ``ALT`` fait apparaître un
    menu pour effectuer des chargements de fichiers ou contrôler votre
    connexion

.. _`_upgrade_de_guacamole`:

Upgrade de Guacamole
--------------------

Appliquez la procédure suivante:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Consultez les notes de version sur la `page des
   releases <https://guacamole.apache.org/releases/>`__. Certaines
   versions nécessitent une mise à jour du schéma de la base de données
   avec un script ``upgrade-pre-<version>.sql`` fourni dans l’archive
   ``guacamole-auth-jdbc-<version>.tar.gz`` (répertoire
   ``mysql/schema/upgrade``).

3. Si c’est le cas, appliquez le script sur la base. Tapez:

   .. code:: bash

      cd /opt/guacamole
      docker compose exec -T guacamole-db mariadb -u guacamole_user -p'mot_de_passe_db' guacamole_db < upgrade-pre-1.6.0.sql 

   - remplacez ``mot_de_passe_db`` par le mot de passe de la base et
     ``upgrade-pre-1.6.0.sql`` par le script de la version cible

4. Editez le fichier ``/opt/guacamole/docker-compose.yml`` et remplacez
   la version des images ``guacamole/guacd`` et ``guacamole/guacamole``
   par la nouvelle version.

5. Mettez à jour les containers. Tapez:

   .. code:: bash

      cd /opt/guacamole
      docker compose pull
      docker compose up -d

6. Allez sur le site de ``guacamole.example.com/guacamole``

7. Vérifiez que tout fonctionne

.. _`_annexe`:

Annexe
======

.. _`_installation_de_hestia`:

Installation de Hestia
----------------------

``Hestia`` est basé sur VestaCP. C’est une alternative opensource et
plus moderne de cet outil. La documentation est proposée ici:
https://hestiacp.com/docs/

``Hestia`` supporte Debian 12 et 13 ainsi qu’Ubuntu 22.04, 24.04 et
26.04 LTS, en amd64 et arm64. Il doit être installé sur un serveur
fraîchement installé, sans ISPConfig.

Attention, ``Hestia`` n’est pas compatible avec ``Webmin`` dans le sens
que ``Webmin`` est incapable de lire et d’interpréter les fichiers créés
par ``Hestia``.

De même, ``Hestia`` est principalement compatible avec PHP. Si vous
utilisez des systèmes web basés sur des applicatifs écrits en Python ou
en Ruby, la configuration sera à faire à la main avec tous les problèmes
de compatibilité que cela impose.

Pour installer:

1. `Loguez vous comme root sur le serveur <#root_login>`__

2. Téléchargez le package et lancez l’installeur

   a. Tapez :

      .. code:: bash

         wget https://raw.githubusercontent.com/hestiacp/hestiacp/release/install/hst-install.sh

   b. Lancez l’installeur. Tapez :

      .. code:: bash

         bash hst-install.sh -g yes -o yes 

      - ``-g yes`` installe PostgreSQL et ``-o yes`` active le MultiPHP
        (plusieurs versions de PHP). La liste complète des options
        s’obtient avec ``bash hst-install.sh -h``.

   c. Si le système n’est pas compatible, HestiaCP vous le dira. Sinon,
      il vous informe de la configuration qui sera installée. Tapez
      ``Y`` pour continuer.

   d. Entrez votre adresse mail standard et indépendante du futur
      serveur qui sera installé. Ce peut être une adresse gmail.com par
      exemple.

3. ``Hestia`` est installé. Il est important de bien noter le mot de
   passe du compte admin de ``Hestia`` ainsi que le numéro de port de
   l’interface web (8083 par défaut).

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
