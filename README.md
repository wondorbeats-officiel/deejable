# DeeJable 0.3 — Projet modifiable

Lis d’abord **DEMARRER.txt**. Le dossier contient les sources privées de l’application web et de la version Windows. Cette copie est indépendante du site en ligne. Le projet est marqué privé dans npm. Aucune licence publique de redistribution du code DeeJable n’a été ajoutée. Les licences des composants tiers restent applicables.

## Où intervenir

| Pour modifier | Ouvre |
| --- | --- |
| Titre de l’accueil, couleurs, formats par défaut et quotas | `app/reglages.js` |
| Structure de la page, logo et navigation | `app/index.html` et `app/icons.js` |
| Thèmes et bibliothèque | `app/style.css` |
| Recherche, résultats, boutons, cartes et mise en page sur mobile | `app/discovery.js` et `app/addon.css` |
| Illustration d’accueil et icônes | `app/art/0.webp`, `app/mark.svg` et `app/icon-*.png` |
| Catalogue de métadonnées et identification des liens | `app/catalog.js` |
| Lecteur, imports, crédits, conditions, commandes et stockage local | `app/studio.js` |
| Calcul du tempo, tonalité et filtre stéréo | `app/engine.js` |
| Noms des fichiers, tags ID3, WAV, ZIP et Camelot | `app/formats.js` |
| Conversion PCM et MP3 | `app/encode.js` |
| Modèle et adaptation IA | `moteur/isolate.mjs`, `moteur/ai-worker.mjs`, `moteur/ai-node.cjs` et `moteur/interface.mjs` |
| Fichiers déposés dans le DAW et fenêtre Windows | `desktop/desktop-main.cjs` et `desktop/desktop-preload.cjs` |
| Version, icône et métadonnées de l’EXE | `package.json` et `scripts/brand.mjs` |

Dans `app/studio.js`, cherche les fonctions `importer`, `runJobs`, `daw`, `plansBox` ou `edit`. Les textes des conditions sont dans `termsHTML`. Pour changer l’ordre des champs dans les noms d’export, cherche `filename` dans `app/formats.js`.

Le thème et le format déjà choisis dans un profil ont priorité sur les valeurs initiales. Les couleurs et le titre prennent effet après actualisation. Pour ajouter un pays, garde les listes de `app/discovery.js`, `app/catalog.js` et `desktop/desktop-main.cjs` cohérentes.

## Commandes

Dans le dossier du projet, avec Node.js 24 et npm, lance les commandes utiles à ton travail.

| Commande | Résultat |
| --- | --- |
| `npm start` | Lance l’aperçu sur ton ordinateur et ouvre le navigateur. |
| `npm run dev` | Lance le même serveur sans ouvrir de fenêtre. |
| `npm test` | Vérifie les réglages, la syntaxe, les ressources, les tags, le tempo et les 24 tonalités. |
| `npm run web` | Produit un dossier statique et un ZIP avec `index.html` à la racine. |
| `npm run retour` | Crée le ZIP des sources à renvoyer, même si l’application est en panne. |

Ces cinq commandes fonctionnent sans installer les dépendances du projet. Le serveur écoute uniquement sur la boucle locale. L’adresse habituelle est http://127.0.0.1:4397/ et la fenêtre indique le port retenu. Les navigateurs isolent les bibliothèques selon cette adresse. Garde tes originaux et tes exports.

## Reconstruire le moteur ou l’application Windows

Le modèle SCNet, le moteur de navigateur précompilé, les polices et l’encodeur MP3 sont inclus pour permettre un premier essai hors connexion. Pour travailler sur le moteur ou créer l’EXE, prépare les dépendances du projet avec une connexion Internet.

```sh
npm ci --ignore-scripts --no-fund --no-audit
npm run moteur
npm test
npm run win
```

La commande `npm ci` réinstalle les dépendances dans `node_modules` à partir du fichier de verrouillage. Windows utilise Electron pour x64. Sa distribution officielle est récupérée à la première compilation. La procédure n’installe rien dans le système et ne signe pas l’EXE. Le dossier produit pèse environ 400 Mo. Prévois une marge pour le cache, les dépendances et les builds successifs.

- Après une modification de `moteur/`, exécute `npm run moteur` avant de recharger l’aperçu ou de relancer `npm run web`. La commande Windows le fait automatiquement.
- Le moteur génère `app/ai/worker.mjs` et recopie les fichiers ONNX Runtime et LAME. Modifie les sources du dossier `moteur` pour conserver tes changements lors de la reconstruction.
- Pour un essai dans ton DAW, ferme toute autre instance de DeeJable, ouvre le nouvel EXE et utilise une courte piste autorisée. Vérifie la lecture, l’export, le dépôt, l’enregistrement et la réouverture du projet.
- Le dossier `sorties` contient des versions datées. Supprime uniquement celles dont tu n’as plus besoin.

## Site web, données et accès

Le contenu du dossier web se déploie sur un hébergement statique HTTPS avec les types MIME JavaScript pour `.mjs` et WebAssembly pour `.wasm`. Les fichiers web restent lisibles côté navigateur. Si tu veux réserver l’accès à certaines personnes, configure l’authentification sur l’hébergeur. Ne place jamais de secret dans `app/`.

Le site existant et ses paramètres d’accès restent indépendants de ce kit. Aucune donnée de compte, aucun mécanisme de déploiement authentifié et aucune piste de ta bibliothèque n’y sont inclus. Les abonnements sont simulés en local. Les recherches de catalogue et de vidéos utilisent des services externes. Les fichiers audio choisis restent locaux.

## Renvoyer les modifications

Le script `02-Preparer-retour.cmd` ou `npm run retour` produit un ZIP dans `sorties`. Relis les notes et le contenu de l’archive avant de la joindre à la conversation. L’archive comprend les fichiers applicatifs reconnus dans `app`, le code de `scripts`, `moteur`, `desktop`, `tests` et les fichiers de projet principaux. Si tu ajoutes des extensions ou des dossiers différents, adapte `scripts/retour.cjs` et `scripts/projet.cjs`, ou ajoute-les manuellement au ZIP. Aucun transfert n’est déclenché.

Les licences et attributions sont regroupées dans `app/legal` et `app/font`. Conserve ces mentions. Les données du modèle et les bibliothèques précompilées sont des dépendances. Le projet comprend le code d’intégration du modèle, pas les données qui ont servi à son entraînement.

