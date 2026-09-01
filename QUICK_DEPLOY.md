# 🚀 GUIDE RAPIDE DÉPLOIEMENT (5 min)

## ✅ Ce qui a été fait

Votre application a été améliorée avec:
- ✅ Validation des données (Zod)
- ✅ Gestion des erreurs robuste
- ✅ Routes API complètes (GET, POST, PATCH, DELETE)
- ✅ Composants d'alerte réutilisables
- ✅ Tests de build réussis

## 🎯 Étape 1: Créer un repository GitHub (2 min)

```bash
# 1. Créer un NEW repository sur https://github.com/new
#    Nom: file-attente-ophtalmo
#    Ne cochez RIEN d'autre (README, gitignore, license)

# 2. Dans le terminal, depuis la racine du projet:
git init
git add .
git commit -m "Initial commit - application file d'attente"
git branch -M main
git remote add origin https://github.com/VOTRE_USERNAME/file-attente-ophtalmo.git
git push -u origin main
```

## 🌐 Étape 2: Déployer sur Vercel (2 min)

1. Aller sur https://vercel.com
2. Cliquez "Continue with GitHub"
3. Cliquez "New Project"
4. Sélectionnez `file-attente-ophtalmo` 
5. **Important:** Ajouter les variables d'environnement:

```
DATABASE_URL = (copier de .env)
DIRECT_URL = (copier de .env)
NEXTAUTH_SECRET = (générer: openssl rand -base64 32)
NEXTAUTH_URL = https://file-attente-ophtalmo.vercel.app
```

6. Cliquez "Deploy" et attendez 1-2 minutes

## ✨ Étape 3: Tester (1 min)

1. Une fois déployé, cliquez le lien (ex: https://file-attente-ophtalmo.vercel.app)
2. La page d'accueil s'affiche
3. Cliquez sur `/login` et connectez-vous
4. Testez la création de tickets

## 🎉 C'est fait!

Votre application est maintenant en ligne!

---

## 📝 Notes importantes

- **Domaine gratuit:** `xxx.vercel.app` (automatique)
- **Domaine perso:** Ajouter après dans les paramètres Vercel
- **Updates:** Pusher le code → Vercel redéploie auto
- **Problèmes?** Vérifier les logs Vercel (onglet Logs)

## 🆘 Troubleshooting

| Problème | Solution |
|----------|----------|
| Erreur lors du push | Assurez-vous d'avoir Git installé et configuré |
| Vercel ne trouve pas le repo | Donner l'accès à Vercel via GitHub settings |
| Variables d'env non reconnues | Redéployer après les avoir ajoutées |
| Erreur 500 sur l'app | Vérifier les logs Vercel |

---

**Besoin d'aide?** Consultez [DEPLOYMENT.md](./DEPLOYMENT.md) pour le guide complet.
