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

Note : GitHub Pages gratuit exige un dépôt public sur un compte gratuit. Le code est public, pas tes données (elles sont dans ton navigateur).
