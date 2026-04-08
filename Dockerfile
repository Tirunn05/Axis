# On utilise une base Debian plus complète pour éviter les paquets manquants
FROM python:3.10-bullseye

# Éviter les questions interactives lors de l'install
ENV DEBIAN_FRONTEND=noninteractive

# Installation des dépendances système
RUN apt-get update && apt-get install -y \
    pkg-config \
    libfftw3-dev \
    libtag1-dev \
    libsamplerate0-dev \
    libavcodec-dev \
    libavformat-dev \
    libavutil-dev \
    libswresample-dev \
    python3-numpy \
    wget \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Installation d'Essentia et des outils Data Science
# On installe essentia via pip (qui inclut désormais souvent les roues binaires)
RUN pip install --no-cache-dir \
    numpy \
    matplotlib \
    essentia \
    jupyter \
    ipykernel

WORKDIR /work