#!/bin/bash
# 📋 COMMANDES À COPIER-COLLER
# Suivez les étapes dans l'ordre

echo "
╔════════════════════════════════════════════════════════════════════════════╗
║                   🚀 DÉPLOIEMENT - FILE D'ATTENTE OPHTALMO                 ║
║                           Suivez les étapes ci-dessous                     ║
╚════════════════════════════════════════════════════════════════════════════╝
"

# ========== ÉTAPE 1 ==========
echo "
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ ÉTAPE 1: Créer un repository GitHub
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Aller sur: https://github.com/new
2. Remplir:
   - Repository name: file-attente-ophtalmo
   - Description: Application de gestion de file d'attente pour cabinet ophtalmologique
   - Public ou Private: À votre choix
3. Cliquer 'Create repository'

⏱️ Temps: 1 minute
"

# ========== ÉTAPE 2 ==========
echo "
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ ÉTAPE 2: Copier l'URL et exécuter ces commandes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Remplacer VOTRE_USERNAME par votre nom d'utilisateur GitHub!
"

read -p "Entrez votre nom d'utilisateur GitHub: " USERNAME

if [ -z "$USERNAME" ]; then
    echo "❌ Nom d'utilisateur vide, abandonment..."
    exit 1
fi

REPO_URL="https://github.com/$USERNAME/file-attente-ophtalmo.git"

echo "
📍 Repository: $REPO_URL

Exécuter ces commandes:
─────────────────────────────────────────────────────────────────"

cat << EOF
cd /Users/air/Downloads/file-attente-ophtalmo

git init
git add .
git commit -m "Initial commit - application file d'attente ophtalmo"
git remote add origin $REPO_URL
git branch -M main
git push -u origin main
─────────────────────────────────────────────────────────────────
EOF

echo ""
read -p "Appuyez sur Entrée pour continuer... (vous allez exécuter les commandes)"

cd /Users/air/Downloads/file-attente-ophtalmo

echo "Initialisation Git..."
git init
echo "✅ Git initialisé"

echo ""
echo "Ajout des fichiers..."
git add .
echo "✅ Fichiers ajoutés"

echo ""
echo "Premier commit..."
git commit -m "Initial commit - application file d'attente ophtalmo"
echo "✅ Commit créé"

echo ""
echo "Ajout du repository distant..."
git remote add origin "$REPO_URL"
echo "✅ Repository distant ajouté"

echo ""
echo "Renommage de la branche..."
git branch -M main
echo "✅ Branche renommée en 'main'"

echo ""
echo "⏳ Push en cours... (demandra possible authentification GitHub)"
git push -u origin main

if [ $? -eq 0 ]; then
    echo "✅ Code pushé avec succès!"
else
    echo "❌ Erreur lors du push. Vérifier:"
    echo "   1. Que vous êtes connecté à GitHub"
    echo "   2. Que le repository existe"
    echo "   3. Que votre token est valide"
    exit 1
fi

# ========== ÉTAPE 3 ==========
echo "
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ ÉTAPE 3: Déployer sur Vercel
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Aller sur: https://vercel.com
2. Cliquer 'New Project'
3. Cliquer 'GitHub' et connecter votre compte
4. Chercher et sélectionner: file-attente-ophtalmo
5. Ajouter les variables d'environnement:
"

echo "
   VARIABLE           │ VALEUR
   ──────────────────┼────────────────────────────────────────
   DATABASE_URL      │ (copier de votre .env)
   DIRECT_URL        │ (copier de votre .env)
   NEXTAUTH_SECRET   │ (générer avec: openssl rand -base64 32)
   NEXTAUTH_URL      │ https://file-attente-ophtalmo.vercel.app
"

echo "6. Cliquer 'Deploy'"
echo "7. Attendre 2-3 minutes"
echo ""
echo "⏱️ Temps: 2 minutes"

# ========== ÉTAPE 4 ==========
echo "
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ ÉTAPE 4: Tester l'application
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Une fois Vercel terminé:
1. Cliquer le lien de votre app (ex: https://file-attente-ophtalmo.vercel.app)
2. Vérifier que la page d'accueil s'affiche
3. Aller sur /login et se connecter
4. Créer un ticket test
5. Vérifier que tout fonctionne

⏱️ Temps: 1 minute
"

# ========== FINALISATION ==========
echo "
╔════════════════════════════════════════════════════════════════════════════╗
║                              🎉 C'EST FAIT!                                ║
║                                                                            ║
║  Votre application est maintenant accessible en ligne!                     ║
║  URL: https://file-attente-ophtalmo.vercel.app                            ║
║                                                                            ║
║  📚 Documentation: Voir les fichiers .md pour plus d'infos                ║
║  🆘 Problèmes? Consultez SECURITY.md ou DEPLOYMENT.md                    ║
║                                                                            ║
╚════════════════════════════════════════════════════════════════════════════╝
"
