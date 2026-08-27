# Axis — Système de Recommandation Musicale

Projet académique réalisé dans le cadre du cours **PPH** à **INSA Lyon** (4A, S2).

Axis explore et implémente plusieurs stratégies de recommandation musicale pour comprendre comment des plateformes comme Spotify suggèrent des morceaux aux utilisateurs.

## Approches Implémentées

Le notebook principal `AxisRecommanderV2.ipynb` propose trois méthodes de recommandation ainsi qu'un système hybride :

- **Content-Based Filtering** — Recommandation basée sur les caractéristiques audio intrinsèques (danceability, energy, tempo, loudness, etc.) via similarité cosinus sur un dataset de 114 000 morceaux.
- **Collaborative Filtering** — Simulation de profils utilisateurs avec des goûts distincts, calcul de similarité inter-utilisateurs, et suggestion de morceaux écoutés par des utilisateurs similaires.
- **Recommandation NLP** — Vectorisation TF-IDF sur les métadonnées textuelles (artiste, genre, album, titre) pour capturer la similarité sémantique.
- **Système Hybride** — Combinaison pondérée des trois approches (70% similarité — dont 70% audio + 30% NLP — et 30% popularité).

## Visualisations

- Projection UMAP 2D du feature space (Plotly interactif)
- Radar chart du profil audio d'un morceau
- Histogrammes des distributions de features
- Heatmap de similarité inter-utilisateurs

## Dataset

`AxisData/dataset.csv` — Dataset Kaggle contenant **114 000 morceaux** répartis dans 114 genres, avec 20 colonnes : artistes, album, titre, popularité, durée, explicit, danceability, energy, key, loudness, mode, speechiness, acousticness, instrumentalness, liveness, valence, tempo, time_signature, genre.

## Installation

### Prérequis

- Python 3.10+
- Docker (optionnel, pour l'environnement conteneurisé)

### Option 1 — DevContainer VS Code (recommandé)

1. Ouvrir le dossier dans VS Code avec l'extension **Dev Containers**.
2. Attendre que VS Code détecte `.devcontainer/devcontainer.json` et propose de reconstruire le conteneur.
3. Exécuter les notebooks une fois le conteneur prêt.

### Option 2 — Docker manuellement

```bash
docker build -t axis-env .
docker run -it -p 8888:8888 -v $(pwd):/work axis-env jupyter notebook --ip=0.0.0.0
```

### Option 3 — Installation locale

```bash
pip install numpy matplotlib essentia jupyter ipykernel spotipy scikit-learn python-dotenv umap-learn plotly requests pandas
```

Puis remplir le fichier `.env` avec vos identifiants API Spotify (`CLIENT_ID`, `CLIENT_KEY`) et RapidAPI (`RAPIDAPI_KEY`).

## Structure du Projet

```
Axis/
├── .devcontainer/          # Configuration DevContainer
├── AxisData/
│   ├── dataset.csv         # Dataset Kaggle (114K morceaux)
│   ├── tracks_data.csv     # Données secondaires
│   └── *.json              # Features audio AcousticBrainz (~982 fichiers)
├── data_musicbrainz/       # Dump brut MusicBrainz
├── music/                  # Fichiers audio pour analyse Essentia
├── AxisRecommander.ipynb   # V1 : collecte de données, prototypes API
├── AxisRecommanderV2.ipynb # V2 : moteur de recommandation complet
├── Dockerfile              # Image Docker (Python 3.10, Essentia, Jupyter)
└── .env                    # Clés API (non versionné)
```

## Notebooks

| Notebook | Description | Dépendances API |
|---|---|---|
| `AxisRecommander.ipynb` | Collecte de données via Spotify API, RapidAPI, AcousticBrainz ; extraction de features audio avec Essentia | Oui (Spotify, RapidAPI, AcousticBrainz) |
| `AxisRecommanderV2.ipynb` | Moteur de recommandation complet (content-based, collaboratif, NLP, hybride) | Non — entièrement autonome |
