#!/usr/bin/env bash
# Crée un faux dossier Téléchargements pour essayer un agent sans rien risquer.
# 22 fichiers vides aux noms inventés, datés de 2024 à 2026, comme dans la vidéo.
# Usage : bash creer-dossier-demo.sh [dossier]   (par défaut : ./Telechargements-demo)
# Marche sur Linux, macOS et Windows avec WSL ou Git Bash.
set -euo pipefail
D=${1:-Telechargements-demo}
if [ -e "$D" ]; then
  echo "« $D » existe déjà. Supprime-le d'abord, ou donne un autre nom : bash $0 autre-dossier"
  exit 1
fi
mkdir -p "$D"
# nom du fichier, puis date de modification (AAAAMMJJhhmm)
while read -r nom date; do
  printf 'fichier de démonstration\n' > "$D/$nom"
  touch -t "$date" "$D/$nom"
done <<'LISTE'
IMG_2041.jpg 202407141200
IMG_2042.jpg 202407141200
IMG_3310.jpg 202508031200
IMG_3311.jpg 202508031200
capture-ecran-2026-02-10.png 202602101200
cours-anglais-b2.pdf 202603111200
cours-python-chapitre1.pdf 202410021200
cours-python-chapitre2.pdf 202410091200
devis-plombier-camille-durand.pdf 202509221200
facture-amazon-2026-01.pdf 202601141200
facture-edf-2024-03.pdf 202403121200
facture-free-2024-11.pdf 202411051200
facture-loyer-2025-06.pdf 202506011200
facture-orange-2025-02.pdf 202502081200
firefox-setup.dmg 202503021200
libreoffice-24.8.deb 202510121200
notes-reunion.txt 202511031200
photo-lyon-fourviere.jpg 202504191200
td-statistiques.docx 202501151200
vacances-annecy.heic 202607211200
vlc-3.0.20-win64.exe 202405201200
zoom-installer.exe 202604071200
LISTE
echo "Dossier prêt : $D ($(ls "$D" | wc -l | tr -d ' ') fichiers)."
echo "Ensuite : cd \"$D\" && claude --permission-mode default"
