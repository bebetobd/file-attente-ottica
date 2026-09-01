#!/bin/bash
# Script pour aider au push sur GitHub

echo "🚀 ASSISTANT GITHUB"
echo "==================="
echo ""

# Vérifier Git
if ! command -v git &> /dev/null; then
    echo "❌ Git n'est pas installé. Installer Git d'abord."
    exit 1
fi

echo "1️⃣  Status du repository:"
git status --short | head -10
echo ""

# Demander si on veut initialiser
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "2️⃣  Repository Git non trouvé!"
    read -p "Initialiser un nouveau repository? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git init
        git add .
        git commit -m "Initial commit - application file d'attente ophtalmo"
        echo "✅ Repository initialisé"
    fi
fi

echo ""
echo "3️⃣  Ajouter un remote:"
echo "   Créer un repository sur GitHub puis exécuter:"
echo ""
echo "   git remote add origin https://github.com/VOTRE_USERNAME/file-attente-ophtalmo.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4️⃣  Ou si déjà configuré, juste pusher:"
echo "   git push"
echo ""
echo "✨ Après le push, connecter à Vercel: https://vercel.com"
