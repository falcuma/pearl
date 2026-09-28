#!/bin/bash
# Configuration du répertoire de persistance sur Vast.ai
cd /workspace/
mkdir -p /workspace/miner && cd /workspace/miner

# Téléchargement de l'archive via votre lien complet
wget -q https://github.com/doktor83/SRBMiner-Multi/releases/download/3.6.9/SRBMiner-Multi-3-6-9-Linux.tar.gz

# Extraction propre dans le dossier courant
tar -xzvf SRBMiner-Multi-3-6-9-Linux.tar.gz

# Déplacement dans le dossier extrait
cd SRBMiner-Multi-3-6-9/

# Lancement du minage en arrière-plan avec vos paramètres exacts
nohup ./SRBMiner-MULTI --algorithm-gpu pearlhash --pool prl-eu.kryptex.network:7048 --wallet prl1pevttsawwamzzwe03fev05n0p7g3v4w0nreayc65a807m797keansyee78a --worker falcvast > /workspace/miner/mining.log 2>&1 &
