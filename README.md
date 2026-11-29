# Les exemples de la vidéo « Un agent IA, c'est quoi vraiment ? »

Chaîne YouTube Boris Engineering.

Ce dépôt sert à refaire la démonstration de la vidéo chez toi, sans rien risquer : un agent IA range un faux
dossier Téléchargements, et il demande ta permission avant de déplacer quoi que ce soit.

- `fiche-agents-ia.pdf` : la fiche de la vidéo, avec la boucle d'un agent, les trois réglages pour garder la main et
  le test des trois questions.
- `creer-dossier-demo.sh` : crée le dossier d'essai, 22 fichiers vides aux noms inventés, datés de 2024 à 2026.
- `reglages/settings.json` : un réglage de Claude Code pour ce dossier, mode manuel et suppression refusée.
- `demo-de-la-video.md` : ce que l'agent a fait dans la vidéo, commande par commande, pour comparer avec ce qu'il
  fait chez toi.

## Refaire la démonstration

Il te faut Claude Code installé (https://code.claude.com/docs). Sur Windows, passe par WSL ou Git Bash pour le script.

```bash
bash creer-dossier-demo.sh
cd Telechargements-demo
claude --permission-mode default
```

Puis tape la demande : `range ce dossier par type et par année`.

Le mode `default` est celui que l'interface appelle « manual ». Les versions récentes de Claude Code démarrent
souvent en mode auto, qui accepte une partie des actions sans te demander. Pour cet essai, on veut voir chaque
arrêt. Tu peux aussi changer de mode en cours de route avec Maj+Tab.

Normalement, il lit le dossier sans demander, puis il s'arrête et affiche la commande qu'il veut
lancer. Lis-la avant de répondre. Une fois les fichiers déplacés, il liste à nouveau le dossier pour vérifier.

Pour recommencer, supprime le dossier `Telechargements-demo` toi-même et relance le script.

## Le réglage facultatif

Copie `reglages/settings.json` dans `Telechargements-demo/.claude/settings.json`. Claude Code démarrera alors en
mode manuel dans ce dossier, et refusera les commandes qui commencent par `rm`.

Ce refus couvre la façon habituelle dont l'agent écrit la commande, mais la documentation de Claude Code précise
que ce n'est pas une barrière de sécurité : une autre écriture de la même suppression peut passer. C'est pour ça
qu'on travaille sur une copie, où rien de réel ne peut être abîmé. Claude Code sait annuler ses propres modifications de fichiers avec `/rewind`,
mais un fichier déplacé par une commande du terminal n'est pas suivi.

## Avant de confier une vraie tâche à un agent

Pose-toi les trois questions de la vidéo. La tâche a-t-elle plusieurs étapes dont l'ordre dépend de ce qu'on
découvre ? Peut-on vérifier le résultat à chaque étape ? Une erreur est-elle facile à réparer ? Trois oui, un
agent peut t'aider. Sinon, laisse-le préparer et garde la dernière action pour toi.

## Sources

- Building effective agents, Anthropic, décembre 2024 : https://www.anthropic.com/engineering/building-effective-agents
- Les modes de permission de Claude Code : https://code.claude.com/docs/en/permission-modes
- Les permissions de Claude Code : https://code.claude.com/docs/en/permissions
- Le retour en arrière (checkpointing) : https://code.claude.com/docs/en/checkpointing

Tous les noms de fichiers sont inventés. Claude Code change souvent : si une commande ou un mode a changé de nom,
la documentation officielle fait foi.
