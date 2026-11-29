# Ce qui s'est passé dans la démonstration de la vidéo

Faite le 28 novembre 2026 avec Claude Code 2.1.328, en mode manuel, dans une copie jetable du dossier créé par
`creer-dossier-demo.sh`. Chez toi, l'agent ne fera pas forcément la même chose : il peut choisir d'autres noms de
dossiers, ou découper le travail en plusieurs commandes.

## La demande

```
range ce dossier par type et par année
```

## 1. Il regarde

Il liste le dossier sans demander la permission, puisque lire ne change rien :

```
ls -la && echo --- && find . -mindepth 1 | head -300 && find . -type f | wc -l
```

## 2. Il s'arrête avant d'agir

Il propose une seule commande, qui contient tout son plan, et attend la réponse (« Do you want to proceed? ») :

```bash
for f in *; do [ -f "$f" ] || continue
  case "$f" in
    facture-*|devis-*) t="Factures et devis";;
    cours-*|td-*) t="Cours";;
    *.exe|*.dmg|*.deb) t="Logiciels";;
    *.jpg|*.jpeg|*.png|*.heic) t="Photos et images";;
    *) t="Documents";;
  esac
  y=$(echo "$f" | grep -oE '20[0-9]{2}-[0-9]{2}' | head -1 | cut -c1-4); [ -z "$y" ] && y=$(date -r "$f" +%Y)
  mkdir -p "$t/$y" && mv -n -- "$f" "$t/$y/" && echo "$t/$y/$f  $f" >> "$LOG"
done; find . -type f | sort
```

L'année vient du nom du fichier quand il contient une date, sinon de la date de modification. `mv -n` ne remplace
jamais un fichier déjà présent, et chaque déplacement est noté dans un journal (`$LOG`, un fichier temporaire de
Claude Code) pour pouvoir revenir en arrière.

## 3. Il vérifie

On a répondu « 1. Yes ». À la fin de la même commande, `find . -type f | sort` liste à nouveau tout le dossier :

```
./Cours/2024/cours-python-chapitre1.pdf
./Cours/2024/cours-python-chapitre2.pdf
./Cours/2025/td-statistiques.docx
./Cours/2026/cours-anglais-b2.pdf
./Documents/2025/notes-reunion.txt
./Factures et devis/2024/facture-edf-2024-03.pdf
./Factures et devis/2024/facture-free-2024-11.pdf
./Factures et devis/2025/devis-plombier-camille-durand.pdf
./Factures et devis/2025/facture-loyer-2025-06.pdf
./Factures et devis/2025/facture-orange-2025-02.pdf
./Factures et devis/2026/facture-amazon-2026-01.pdf
./Logiciels/2024/vlc-3.0.20-win64.exe
./Logiciels/2025/firefox-setup.dmg
./Logiciels/2025/libreoffice-24.8.deb
./Logiciels/2026/zoom-installer.exe
./Photos et images/2024/IMG_2041.jpg
./Photos et images/2024/IMG_2042.jpg
./Photos et images/2025/IMG_3310.jpg
./Photos et images/2025/IMG_3311.jpg
./Photos et images/2025/photo-lyon-fourviere.jpg
./Photos et images/2026/capture-ecran-2026-02-10.png
./Photos et images/2026/vacances-annecy.heic
```

Puis il a résumé ce qu'il avait fait : 22 fichiers rangés, aucun supprimé ni renommé, et l'endroit où se trouve la
liste des déplacements. Il a aussi prévenu que cette liste est dans un dossier temporaire, qui peut disparaître au
prochain redémarrage.
