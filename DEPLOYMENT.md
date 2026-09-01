# 📋 Guide de Déploiement - File d'Attente Ophtalmologie

## 🚀 Déploiement sur Vercel (Recommandé)

### Étape 1: Préparation locale
```bash
# 1. Installer les dépendances
npm install

# 2. Créer un fichier .env.local pour tester
cp .env.example .env.local

# 3. Tester le build
npm run build

# 4. Vérifier que tout fonctionne
npm run dev
```

### Étape 2: Repository GitHub
```bash
# 1. Créer un nouveau repository sur GitHub
# 2. Pousser votre code
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/file-attente-ophtalmo.git
git branch -M main
git push -u origin main
```

### Étape 3: Déploiement sur Vercel
1. Aller sur https://vercel.com
2. Connectez-vous avec votre compte GitHub
3. Cliquez sur "New Project"
4. Sélectionnez votre repository `file-attente-ophtalmo`
5. **Variables d'environnement** - Ajouter ces variables:
   - `DATABASE_URL`: Votre URL de base de données PostgreSQL (Neon)
   - `DIRECT_URL`: Votre URL de connexion directe Neon
   - `NEXTAUTH_SECRET`: Générez avec `openssl rand -base64 32`
   - `NEXTAUTH_URL`: Votre URL Vercel (ex: https://votre-app.vercel.app)

6. Cliquez sur "Deploy"

### Étape 4: Configuration du domaine personnalisé (optionnel)
- Dans les paramètres Vercel, allez à "Domains"
- Ajoutez votre domaine personnalisé
- Suivez les instructions pour configurer les DNS

---

## 🗂️ Checklist pré-déploiement

- [ ] Tester `npm run build` en local
- [ ] Vérifier que `npm run dev` fonctionne
- [ ] Préparer les données: exécuter `npx prisma db seed`
- [ ] Avoir des utilisateurs de test créés dans la base de données
- [ ] Tester la connexion avec vos identifiants
- [ ] Vérifier que tous les postes (DOCTEUR1, DOCTEUR2, etc.) fonctionnent
- [ ] Tester la création et mise à jour de tickets

---

## 📦 Variables d'environnement requises

**Pour le développement** (`.env.local`):
- `DATABASE_URL`
- `DIRECT_URL`
- `NEXTAUTH_SECRET`
- `NEXTAUTH_URL` (généralement `http://localhost:3000`)

**Pour la production** (Vercel):
- Même variables que le développement
- `NEXTAUTH_URL`: Votre URL de production

---

## ✅ Après le déploiement

1. Accédez à votre app: `https://votre-app.vercel.app`
2. Connectez-vous avec vos identifiants
3. Testez la création de tickets
4. Vérifiez que les notifications fonctionnent
5. Consultez les logs Vercel en cas d'erreur

---

## 🛠️ Maintenance

**Mise à jour du code**:
```bash
git add .
git commit -m "Description du changement"
git push origin main
```
Vercel redéploiera automatiquement!

**Migration de base de données**:
```bash
npx prisma migrate deploy
```

