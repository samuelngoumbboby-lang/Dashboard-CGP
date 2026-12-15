# Dashboard-CGP


Dashboard perso de suivi d'épargne. Fichiers statiques, aucune installation.

## Tester en local
    cd Dashboard-CGP
    python3 -m http.server 8080
Puis ouvrir http://localhost:8080 (le service worker exige http, pas file://).

## Publier sur GitHub Pages
1. Créer un dépôt GitHub (privé ou public) et y pousser ces fichiers à la racine.
2. Settings > Pages > Source : "Deploy from a branch" > main / (root).
3. L'appli est en ligne sur https://<ton-pseudo>.github.io/<depot>/
4. Sur téléphone : ouvrir l'URL, puis "Ajouter à l'écran d'accueil".

Note : GitHub Pages gratuit exige un dépôt public sur un compte gratuit. Le code est public, pas tes données.

## Synchro Mac ↔ iPhone (Supabase, gratuit)
1. Sur supabase.com : New project (offre Free, région Paris ou Frankfurt).
2. SQL Editor : coller `supabase/schema.sql`, puis Run. Crée la table et la sécurité par ligne (RLS).
3. Authentication > Users > Add user > Create new user : ton e-mail, un mot de passe, "Auto Confirm User" coché.
4. Authentication > Sign In / Providers : désactiver "Allow new users to sign up".
5. Project Settings > API Keys : copier l'URL du projet et la clé publishable (ou anon) dans `config.js`.
   Jamais la clé secret / service_role.
6. Dans l'appli, se connecter une fois sur chaque appareil : les données se synchronisent.

Sans `config.js` rempli, l'appli reste en mode local (données dans le navigateur).
