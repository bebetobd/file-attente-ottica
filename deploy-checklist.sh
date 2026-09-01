#!/bin/bash
# Script de préparation au déploiement
# Exécutez: chmod +x deploy-checklist.sh && ./deploy-checklist.sh

echo "📋 CHECKLIST PRÉ-DÉPLOIEMENT"
echo "=============================="
echo ""

# 1. Vérifier que le build fonctionne
echo "1️⃣  Test du build..."
npm run build > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "   ✅ Build réussi"
else
    echo "   ❌ Le build a échoué. Corriger les erreurs avant de continuer."
    exit 1
fi

# 2. Vérifier la configuration
echo ""
echo "2️⃣  Vérification de la configuration..."
if [ -f ".env" ] || [ -f ".env.local" ]; then
    echo "   ✅ Variables d'environnement configurées"
else
    echo "   ⚠️  Pas de fichier .env détecté. Assurez-vous de le créer en production."
fi

# 3. Vérifier Git
echo ""
echo "3️⃣  Vérification Git..."
if [ -d ".git" ]; then
    echo "   ✅ Repository Git configuré"
    echo "   Repository distant:"
    git remote -v | grep -E "fetch|push" | head -2
else
    echo "   ⚠️  Repository Git non trouvé. Initialisez avec: git init"
fi

# 4. Afficher la structure du projet
echo ""
echo "4️⃣  Structure du projet:"
find . -maxdepth 2 -type f -name "*.json" -o -name ".env*" -o -name "*.md" | grep -v node_modules | sort

# 5. Étapes finales
echo ""
echo "5️⃣  PROCHAINES ÉTAPES:"
echo "   ☐ Créer un repository sur GitHub"
echo "   ☐ Exécuter:"
echo "      git add ."
echo "      git commit -m 'Initial commit'"
echo "      git branch -M main"
echo "      git push -u origin main"
echo "   ☐ Aller sur https://vercel.com"
echo "   ☐ Connecter le repository"
echo "   ☐ Ajouter les variables d'environnement"
echo "   ☐ Déployer!"
echo ""
echo "📚 Voir DEPLOYMENT.md pour des détails complets"
echo ""
