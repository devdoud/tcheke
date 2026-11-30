<div align="center">

# 🚗🏠 Tchéké

**Application mobile de petites annonces : voitures, maisons, électronique et plus encore.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GetX](https://img.shields.io/badge/GetX-8A2BE2?style=for-the-badge)

</div>

---

## ✨ Fonctionnalités

- 🔎 Recherche d'articles (« Recherchez voiture, maison… »)
- 🗂️ Catégories populaires et carrousel de mise en avant
- 🛒 Fiches produits et boutique
- 🔐 Authentification
- 📶 Détection de la connexion Internet, avec un écran dédié hors ligne
- 🎨 Thème clair / sombre et écran de démarrage natif

## 🧱 Stack technique

| Domaine | Outils |
|---|---|
| Gestion d'état et navigation | `get` (GetX) |
| Réseau | `http`, `connectivity_plus` |
| Interface | `iconsax`, `carousel_slider`, `smooth_page_indicator` |
| Divers | `flutter_native_splash`, `url_launcher`, `logger` |

## 🏗️ Architecture

```
lib/
├── common/     → widgets, styles, icônes et composants produits réutilisables
├── features/   → authentification, boutique
└── utils/      → constantes, thème, helpers, infos appareil
```

## 🚀 Lancer le projet

```bash
flutter pub get
flutter run
```

---

<div align="center">

Réalisé par **[Wadoud Adeyemi BOURAIMA](https://github.com/devdoud)**

</div>
