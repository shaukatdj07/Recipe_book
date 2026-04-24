import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';

class RecipeStorage {
  static const _key = 'recipes_v1';
  static const _seedKey = 'seeded_v1';

  static final List<Recipe> _sampleRecipes = [
    Recipe(
      id: '1',
      title: 'Classic Margherita Pizza',
      description: 'A timeless Italian pizza with San Marzano tomatoes, fresh mozzarella, and fragrant basil.',
      category: 'Italian',
      emoji: '🍕',
      prepTime: 20,
      cookTime: 15,
      servings: 4,
      ingredients: [
        '1 pizza dough ball (store-bought or homemade)',
        '½ cup San Marzano tomato sauce',
        '200g fresh mozzarella, torn',
        'Fresh basil leaves',
        '2 tbsp extra-virgin olive oil',
        'Salt & black pepper to taste',
        'Pinch of red pepper flakes (optional)',
      ],
      steps: [
        'Preheat oven to its highest setting (250°C/480°F) with a pizza stone or baking sheet inside for at least 30 minutes.',
        'On a floured surface, stretch the dough into a thin 12-inch round.',
        'Spread tomato sauce evenly, leaving a 1-inch border for the crust.',
        'Scatter the torn mozzarella over the sauce.',
        'Slide pizza onto the hot stone/sheet and bake 12–15 minutes until crust is charred and cheese is bubbly.',
        'Remove from oven. Immediately top with fresh basil and a drizzle of olive oil.',
        'Season with salt, pepper, and red pepper flakes. Slice and serve at once.',
      ],
    ),
    Recipe(
      id: '2',
      title: 'Creamy Chicken Tikka Masala',
      description: 'Tender chicken in a rich, spiced tomato-cream sauce. A British-Indian classic loved worldwide.',
      category: 'Indian',
      emoji: '🍛',
      prepTime: 30,
      cookTime: 40,
      servings: 4,
      ingredients: [
        '700g boneless chicken thighs, cubed',
        '1 cup plain yogurt',
        '2 tbsp tikka masala spice blend',
        '2 tbsp vegetable oil',
        '1 large onion, finely diced',
        '4 garlic cloves, minced',
        '1 tbsp fresh ginger, grated',
        '400g crushed tomatoes',
        '200ml heavy cream',
        '1 tsp garam masala',
        'Fresh cilantro to garnish',
        'Basmati rice to serve',
      ],
      steps: [
        'Mix yogurt and 1 tbsp tikka masala. Coat chicken, cover and marinate for at least 2 hours (overnight is better).',
        'Grill or broil chicken on high heat 8–10 minutes until charred at edges. Set aside.',
        'Heat oil in a large pan. Sauté onion 8 minutes until golden. Add garlic and ginger; cook 2 minutes.',
        'Add remaining tikka masala, stir 1 minute until fragrant.',
        'Pour in crushed tomatoes, season with salt. Simmer 15 minutes, stirring occasionally.',
        'Stir in heavy cream and the grilled chicken. Simmer 10 minutes until sauce thickens.',
        'Finish with garam masala. Serve over basmati rice, garnished with cilantro.',
      ],
    ),
    Recipe(
      id: '3',
      title: 'Avocado Toast with Poached Eggs',
      description: 'Creamy smashed avocado on sourdough topped with perfectly poached eggs and microgreens.',
      category: 'Breakfast',
      emoji: '🥑',
      prepTime: 10,
      cookTime: 5,
      servings: 2,
      ingredients: [
        '2 thick slices sourdough bread',
        '2 ripe avocados',
        'Juice of 1 lemon',
        '2 large eggs',
        '1 tbsp white wine vinegar',
        'Pinch of chili flakes',
        'Flaky sea salt & black pepper',
        'Microgreens or arugula to top',
        '½ tsp everything bagel seasoning (optional)',
      ],
      steps: [
        'Toast sourdough slices until deeply golden and crisp.',
        'Halve and pit avocados. Scoop flesh into a bowl; add lemon juice, salt, and pepper. Mash with a fork, leaving some texture.',
        'Bring a saucepan of water to a gentle simmer. Add white wine vinegar.',
        'Crack each egg into a small cup. Create a gentle whirlpool in the water and slide eggs in. Poach 3–3.5 minutes for runny yolks.',
        'Spread smashed avocado generously over each toast.',
        'Lift poached eggs out with a slotted spoon and dab dry on a paper towel. Place on top of avocado.',
        'Finish with chili flakes, flaky salt, everything bagel seasoning, and a handful of microgreens.',
      ],
    ),
    Recipe(
      id: '4',
      title: 'Dark Chocolate Lava Cakes',
      description: 'Decadent individual cakes with a molten bittersweet chocolate center. Impressive yet simple.',
      category: 'Dessert',
      emoji: '🍫',
      prepTime: 15,
      cookTime: 12,
      servings: 4,
      ingredients: [
        '170g dark chocolate (70%), chopped',
        '115g unsalted butter, plus more for greasing',
        '2 large eggs',
        '2 egg yolks',
        '60g powdered sugar',
        '2 tbsp all-purpose flour',
        'Pinch of sea salt',
        '1 tsp vanilla extract',
        'Vanilla ice cream or whipped cream to serve',
      ],
      steps: [
        'Preheat oven to 220°C (425°F). Butter 4 ramekins generously and dust with cocoa powder.',
        'Melt chocolate and butter together in a double boiler or microwave in 30-second bursts, stirring until smooth. Let cool slightly.',
        'Whisk eggs, yolks, powdered sugar, and vanilla in a bowl until pale and slightly thickened, about 2 minutes.',
        'Fold the chocolate mixture into the egg mixture until just combined.',
        'Sift flour and salt over the batter; fold gently until no streaks remain.',
        'Divide batter among the ramekins. (Can be refrigerated up to 24 hours at this point.)',
        'Bake 10–12 minutes — edges should be set but center should jiggle. Immediately invert onto plates and serve with ice cream.',
      ],
    ),
    Recipe(
      id: '5',
      title: 'Vietnamese Pho',
      description: 'A deeply aromatic broth with rice noodles, tender beef, and a mosaic of fresh herbs.',
      category: 'Asian',
      emoji: '🍜',
      prepTime: 30,
      cookTime: 180,
      servings: 6,
      ingredients: [
        '1.5kg beef bones (marrow + knuckle)',
        '500g beef brisket',
        '1 large onion, halved',
        '4-inch piece ginger, halved lengthwise',
        '3 star anise',
        '3 whole cloves',
        '1 cinnamon stick',
        '1 tbsp coriander seeds',
        '2 tbsp fish sauce',
        '1 tbsp sugar',
        '400g flat rice noodles',
        'Bean sprouts, Thai basil, lime wedges, sliced chili to serve',
        '200g beef sirloin, very thinly sliced (for raw topping)',
      ],
      steps: [
        'Char onion and ginger halves directly over a gas flame or under the broiler until blackened. This adds deep smokiness to the broth.',
        'Blanch beef bones in boiling water for 10 minutes; drain and rinse. This removes impurities for a clear broth.',
        'Toast star anise, cloves, cinnamon, and coriander seeds in a dry pan 1–2 minutes until fragrant. Place in a spice bag.',
        'Combine bones, brisket, charred onion, ginger, spice bag, fish sauce, and sugar in a large pot. Cover with 3.5L cold water.',
        'Bring to a boil, then reduce to the lowest simmer. Cook 3 hours, skimming foam occasionally. Remove brisket after 1.5 hours; slice thinly.',
        'Strain broth through a fine mesh sieve. Taste and adjust seasoning.',
        'Soak then cook noodles per package instructions. Divide among bowls, top with brisket and raw sirloin. Ladle very hot broth over to cook the raw beef. Serve with fresh herbs and condiments.',
      ],
    ),
    Recipe(
      id: '6',
      title: 'Classic Caesar Salad',
      description: 'Crisp romaine with a bold anchovy-Parmesan dressing, golden croutons, and shaved cheese.',
      category: 'Salad',
      emoji: '🥗',
      prepTime: 20,
      cookTime: 10,
      servings: 4,
      ingredients: [
        '2 heads romaine lettuce, leaves separated',
        '3 garlic cloves',
        '4 anchovy fillets (or 1 tsp anchovy paste)',
        '2 egg yolks',
        '2 tbsp fresh lemon juice',
        '1 tsp Dijon mustard',
        '½ cup extra-virgin olive oil',
        '50g Parmesan, freshly grated + extra for serving',
        'Salt & freshly ground black pepper',
        '2 thick slices sourdough, cubed (for croutons)',
        '2 tbsp olive oil (for croutons)',
      ],
      steps: [
        'Make croutons: toss bread cubes in olive oil with a pinch of salt. Bake at 190°C (375°F) for 10–12 minutes until golden. Set aside.',
        'Mince garlic and anchovies together on a cutting board until they form a paste. Alternatively, use a mortar and pestle.',
        'Whisk together the paste, egg yolks, lemon juice, and Dijon in a bowl.',
        'Slowly drizzle in olive oil while whisking constantly to emulsify the dressing. It should become thick and creamy.',
        'Stir in grated Parmesan. Season generously with black pepper and adjust salt (anchovies are salty already).',
        'Tear romaine into a large bowl. Add dressing and toss until every leaf is coated.',
        'Scatter croutons over and finish with shaved Parmesan and extra black pepper. Serve immediately.',
      ],
    ),
  ];

  /// Load all recipes from SharedPreferences, seeding defaults on first launch
  static Future<List<Recipe>> loadRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final seeded = prefs.getBool(_seedKey) ?? false;

    if (!seeded) {
      await _seedDefaults(prefs);
    }

    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((s) => Recipe.fromJsonString(s)).toList();
  }

  static Future<void> _seedDefaults(SharedPreferences prefs) async {
    final encoded = _sampleRecipes.map((r) => r.toJsonString()).toList();
    await prefs.setStringList(_key, encoded);
    await prefs.setBool(_seedKey, true);
  }

  // Persist the full list
  static Future<void> saveRecipes(List<Recipe> recipes) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = recipes.map((r) => r.toJsonString()).toList();
    await prefs.setStringList(_key, encoded);
  }

  // Add a new recipe
  static Future<List<Recipe>> addRecipe(List<Recipe> current, Recipe recipe) async {
    final updated = [...current, recipe];
    await saveRecipes(updated);
    return updated;
  }

  // Update an existing recipe
  static Future<List<Recipe>> updateRecipe(List<Recipe> current, Recipe recipe) async {
    final updated = current.map((r) => r.id == recipe.id ? recipe : r).toList();
    await saveRecipes(updated);
    return updated;
  }

  // Delete a recipe
  static Future<List<Recipe>> deleteRecipe(List<Recipe> current, String id) async {
    final updated = current.where((r) => r.id != id).toList();
    await saveRecipes(updated);
    return updated;
  }

  static const List<String> categories = [
    'All', 'Breakfast', 'Italian', 'Asian', 'Pakistani', 'Salad', 'Dessert', 'Other',
  ];

  static const Map<String, String> categoryEmojis = {
    'All': '📖',
    'Breakfast': '🌅',
    'Italian': '🇮🇹',
    'Asian': '🥢',
    'Pakistani': '🌶️',
    'Salad': '🥗',
    'Dessert': '🍰',
    'Other': '🍽️',
  };
}
