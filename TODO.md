# 🎯 CHECKLIST DÉPLOIEMENT - Interactive

## Phase 1: Préparation (5 min) ✅ FAIT

- [x] Code amélioré avec validation et erreurs
- [x] Build testé et fonctionnel  
- [x] Dépendances à jour
- [x] Documentation créée

**Statut**: ✅ PRÊT

---

## Phase 2: Repository GitHub (5 min) - À FAIRE

- [ ] Créer un compte GitHub (si pas déjà)
- [ ] Créer un **nouveau repository** nommé `file-attente-ophtalmo`
- [ ] Laisser vide (ne pas cocher README/gitignore)
- [ ] Copier l'URL du repository

**Commandes à exécuter** (remplacer VOTRE_USERNAME):
```bash
cd /Users/air/Downloads/file-attente-ophtalmo
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/VOTRE_USERNAME/file-attente-ophtalmo.git
git branch -M main
git push -u origin main
```

**Statut**: ⏳ À faire

---

## Phase 3: Déploiement Vercel (2 min) - À FAIRE

**Préparation:**
- [ ] Avoir les valeurs de `.env`:
  - DATABASE_URL
  - DIRECT_URL
- [ ] Générer NEXTAUTH_SECRET: 
  ```bash
  openssl rand -base64 32
  ```

**Sur Vercel:**
1. [ ] Aller sur https://vercel.com
2. [ ] Cliquer "New Project"
3. [ ] Connecter GitHub (si pas déjà fait)
4. [ ] Sélectionner le repository `file-attente-ophtalmo`
5. [ ] Dans "Environment Variables", ajouter:
   - [ ] `DATABASE_URL` = (coller de .env)
   - [ ] `DIRECT_URL` = (coller de .env)
   - [ ] `NEXTAUTH_SECRET` = (généré)
   - [ ] `NEXTAUTH_URL` = `https://file-attente-ophtalmo.vercel.app`
6. [ ] Cliquer "Deploy"
7. [ ] Attendre 2-3 minutes

**Statut**: ⏳ À faire

---

## Phase 4: Test (2 min) - À FAIRE

Une fois déployé:
- [ ] Visiter https://file-attente-ophtalmo.vercel.app
- [ ] Vérifier que la page d'accueil s'affiche
- [ ] Cliquer `/login`
- [ ] Se connecter avec un utilisateur de test
- [ ] Créer un ticket
- [ ] Vérifier que ça fonctionne

**Statut**: ⏳ À faire

---

## 🎉 Résultat final

Votre application sera **accessible depuis n'importe quel appareil**:
- PC: https://file-attente-ophtalmo.vercel.app
- Mobile: Même URL
- Écran salle d'attente: `/ecran`
- Dashboard DG: `/dg`

---

## 📞 Besoin d'aide?

| Problème | Solution |
|----------|----------|
| Git pas trouvé | [Installer Git](https://git-scm.com) |
| Repository existe déjà | `rm -rf .git` puis recommencer |
| Erreur Vercel | Vérifier les logs → onglet Logs |
| Pas accès GitHub | Créer compte gratuit |
| Erreur DB | Vérifier DATABASE_URL + DIRECT_URL |

**Documentation complète**: [DEPLOYMENT.md](./DEPLOYMENT.md)
