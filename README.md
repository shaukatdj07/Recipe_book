# 📖 Recipe Book — Flutter App

A beautifully designed recipe book app with a warm, editorial aesthetic built in Flutter.

---

## ✨ Features

- **Recipe List** — Browse all recipes with emoji cards, category chips, and time info
- **Smart Search** — Real-time search across title, description, and category
- **Category Filter** — Filter by Breakfast, Italian, Asian, Indian, Salad, Dessert, and more
- **Favorites** — Heart any recipe; filter to show only favorites
- **Recipe Details** — Full details with an interactive ingredient checklist and step-by-step cooking mode
- **Add / Edit Recipes** — Full CRUD with emoji picker, ingredient list, and steps editor
- **Swipe to Delete** — Dismiss a recipe card with a swipe (with confirmation)
- **Local Storage** — All recipes persist across launches using `shared_preferences`
- **6 Sample Recipes** — Pre-loaded on first launch

---

## 🛠 Setup

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0

### Steps

```bash
# 1. Copy the recipe_book/ folder into your workspace

# 2. Get dependencies
flutter pub get

# 3. Run on a connected device or simulator
flutter run
```

### Supported Platforms
Works on **iOS**, **Android**, and **Web** (desktop browser).

---

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point
├── data/
│   ├── app_theme.dart            # Colors, typography, MaterialTheme
│   └── recipe_storage.dart       # SharedPreferences storage + sample data
├── models/
│   └── recipe.dart               # Recipe data model
├── screens/
│   ├── home_screen.dart          # Recipe list with search & filter
│   ├── recipe_detail_screen.dart # Detail view with tabs
│   └── add_edit_recipe_screen.dart # Create / update form
└── widgets/
    └── recipe_card.dart          # Reusable card widget
```

---

## 📦 Dependencies

| Package | Use |
|---|---|
| `shared_preferences` | Local key-value storage for recipes |
| `google_fonts` | Playfair Display + Lora + Inter typography |
| `flutter_staggered_animations` | Staggered list entry animations |

---

## 🎨 Design

Warm editorial palette — deep browns, terracotta, cream, and sage — with Playfair Display headlines and Lora body text. Designed to feel like a premium cookbook.


## 📝 Note on Sample Recipes

The sample recipes included in this app were generated with the assistance of AI solely to expedite development and provide realistic placeholder content. They are intended for demonstration purposes only and have not been manually verified for culinary accuracy.