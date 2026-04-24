import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_theme.dart';
import '../data/recipe_storage.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';
import 'add_edit_recipe_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> _allRecipes = [];
  List<Recipe> _filtered = [];
  String _search = '';
  String _selectedCategory = 'All';
  bool _showFavoritesOnly = false;
  bool _loading = true;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadRecipes();
  }

  Future<void> _loadRecipes() async {
    final recipes = await RecipeStorage.loadRecipes();
    setState(() {
      _allRecipes = recipes;
      _loading = false;
      _applyFilters();
    });
  }

  void _applyFilters() {
    setState(() {
      _filtered = _allRecipes.where((r) {
        final matchSearch = _search.isEmpty ||
            r.title.toLowerCase().contains(_search.toLowerCase()) ||
            r.description.toLowerCase().contains(_search.toLowerCase()) ||
            r.category.toLowerCase().contains(_search.toLowerCase());
        final matchCategory = _selectedCategory == 'All' || r.category == _selectedCategory;
        final matchFav = !_showFavoritesOnly || r.isFavorite;
        return matchSearch && matchCategory && matchFav;
      }).toList();
    });
  }

  Future<void> _toggleFavorite(Recipe recipe) async {
    final updated = recipe.copyWith(isFavorite: !recipe.isFavorite);
    _allRecipes = await RecipeStorage.updateRecipe(_allRecipes, updated);
    _applyFilters();
  }

  Future<void> _deleteRecipe(String id) async {
    _allRecipes = await RecipeStorage.deleteRecipe(_allRecipes, id);
    _applyFilters();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Recipe deleted', style: GoogleFonts.lora(color: AppTheme.warmWhite)),
          backgroundColor: AppTheme.mediumBrown,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator(color: AppTheme.terracotta))
            : CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(child: _buildHeader()),
                  // Search bar
                  SliverToBoxAdapter(child: _buildSearchBar()),
                  // Category chips
                  SliverToBoxAdapter(child: _buildCategoryRow()),
                  // Results count
                  SliverToBoxAdapter(child: _buildResultsCount()),
                  // Recipe list
                  _filtered.isEmpty
                      ? SliverFillRemaining(child: _buildEmpty())
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, i) => AnimationConfiguration.staggeredList(
                              position: i,
                              duration: const Duration(milliseconds: 400),
                              child: SlideAnimation(
                                verticalOffset: 40,
                                child: FadeInAnimation(
                                  child: _buildDismissible(_filtered[i]),
                                ),
                              ),
                            ),
                            childCount: _filtered.length,
                          ),
                        ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push<Recipe>(
            context,
            MaterialPageRoute(builder: (_) => const AddEditRecipeScreen()),
          );
          if (result != null) {
            _allRecipes = await RecipeStorage.addRecipe(_allRecipes, result);
            _applyFilters();
          }
        },
        icon: const Icon(Icons.add_rounded),
        label: Text('Add Recipe', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        backgroundColor: AppTheme.terracotta,
        foregroundColor: AppTheme.warmWhite,
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Recipe Book',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28, fontWeight: FontWeight.w700, color: AppTheme.deepBrown,
                ),
              ),
              Text(
                '${_allRecipes.length} recipes collected',
                style: GoogleFonts.lora(fontSize: 13, color: AppTheme.mediumBrown),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              setState(() => _showFavoritesOnly = !_showFavoritesOnly);
              _applyFilters();
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _showFavoritesOnly ? AppTheme.terracotta : AppTheme.lightBrown,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.favorite_rounded,
                color: _showFavoritesOnly ? AppTheme.warmWhite : AppTheme.mediumBrown,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        controller: _searchController,
        onChanged: (v) {
          _search = v;
          _applyFilters();
        },
        decoration: InputDecoration(
          hintText: 'Search recipes…',
          prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.mediumBrown, size: 20),
          suffixIcon: _search.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    _search = '';
                    _applyFilters();
                  },
                  child: const Icon(Icons.close_rounded, color: AppTheme.mediumBrown, size: 18),
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildCategoryRow() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: RecipeStorage.categories.length,
        itemBuilder: (context, i) {
          final cat = RecipeStorage.categories[i];
          final selected = cat == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedCategory = cat);
              _applyFilters();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: selected ? AppTheme.terracotta : AppTheme.warmWhite,
                borderRadius: BorderRadius.circular(20),
                boxShadow: selected
                    ? [BoxShadow(color: AppTheme.terracotta.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 2))]
                    : [],
              ),
              child: Row(
                children: [
                  Text(
                    RecipeStorage.categoryEmojis[cat] ?? '🍽️',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    cat,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? AppTheme.warmWhite : AppTheme.mediumBrown,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultsCount() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Text(
        _filtered.isEmpty
            ? 'No recipes found'
            : '${_filtered.length} recipe${_filtered.length == 1 ? '' : 's'}',
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppTheme.mediumBrown,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildDismissible(Recipe recipe) {
    return Dismissible(
      key: Key(recipe.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white, size: 28),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: AppTheme.warmWhite,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text('Delete Recipe?', style: GoogleFonts.playfairDisplay(color: AppTheme.deepBrown)),
            content: Text('This cannot be undone.', style: GoogleFonts.lora(color: AppTheme.mediumBrown)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: GoogleFonts.inter(color: AppTheme.mediumBrown)),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text('Delete', style: GoogleFonts.inter(color: Colors.white)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => _deleteRecipe(recipe.id),
      child: RecipeCard(
        recipe: recipe,
        onFavorite: () => _toggleFavorite(recipe),
        onTap: () async {
          final result = await Navigator.push<Recipe>(
            context,
            MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
          );
          if (result != null) {
            _allRecipes = await RecipeStorage.updateRecipe(_allRecipes, result);
            _applyFilters();
          }
        },
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🍽️', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text(
            _search.isNotEmpty ? 'No recipes match\nyour search' : 'No recipes yet',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 22, fontWeight: FontWeight.w600, color: AppTheme.deepBrown,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to add your first recipe',
            style: GoogleFonts.lora(color: AppTheme.mediumBrown),
          ),
        ],
      ),
    );
  }
}
