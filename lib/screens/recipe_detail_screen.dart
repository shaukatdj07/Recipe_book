import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_theme.dart';
import '../models/recipe.dart';
import 'add_edit_recipe_screen.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen>
    with SingleTickerProviderStateMixin {
  late Recipe _recipe;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _recipe = widget.recipe;
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: CustomScrollView(
        slivers: [
          // Collapsible app bar with emoji hero
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppTheme.lightBrown,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context, _recipe),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.warmWhite.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_rounded, color: AppTheme.deepBrown),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  setState(() => _recipe = _recipe.copyWith(isFavorite: !_recipe.isFavorite));
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.warmWhite.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _recipe.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: _recipe.isFavorite ? AppTheme.terracotta : AppTheme.deepBrown,
                    size: 20,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push<Recipe>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddEditRecipeScreen(recipe: _recipe),
                    ),
                  );
                  if (result != null) setState(() => _recipe = result);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.warmWhite.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit_rounded, color: AppTheme.deepBrown, size: 18),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppTheme.lightBrown,
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -30,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          color: AppTheme.terracotta.withOpacity(0.08),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      left: -10,
                      bottom: -20,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppTheme.terracotta.withOpacity(0.06),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Text(_recipe.emoji, style: const TextStyle(fontSize: 80)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chip
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.terracotta,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _recipe.category,
                      style: GoogleFonts.inter(
                        fontSize: 12, fontWeight: FontWeight.w600,
                        color: AppTheme.warmWhite, letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _recipe.title,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28, fontWeight: FontWeight.w700, color: AppTheme.deepBrown,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _recipe.description,
                    style: GoogleFonts.lora(
                      fontSize: 15, color: AppTheme.mediumBrown, height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Stats row
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.warmWhite,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.cardShadow,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _StatItem(label: 'Prep', value: '${_recipe.prepTime}m', icon: Icons.cut_rounded),
                        _Divider(),
                        _StatItem(label: 'Cook', value: '${_recipe.cookTime}m', icon: Icons.local_fire_department_rounded),
                        _Divider(),
                        _StatItem(label: 'Total', value: '${_recipe.totalTime}m', icon: Icons.schedule_rounded),
                        _Divider(),
                        _StatItem(label: 'Serves', value: '${_recipe.servings}', icon: Icons.people_outline_rounded),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Tab bar
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.lightBrown,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        color: AppTheme.terracotta,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      labelColor: AppTheme.warmWhite,
                      unselectedLabelColor: AppTheme.mediumBrown,
                      labelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                      tabs: const [
                        Tab(text: 'Ingredients'),
                        Tab(text: 'Steps'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Tab content
          SliverToBoxAdapter(
            child: SizedBox(
              height: 600,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _IngredientsTab(ingredients: _recipe.ingredients),
                  _StepsTab(steps: _recipe.steps),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppTheme.terracotta, size: 20),
          const SizedBox(height: 4),
          Text(value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.deepBrown,
            )),
          Text(label,
            style: GoogleFonts.inter(
              fontSize: 11, color: AppTheme.mediumBrown, fontWeight: FontWeight.w500,
            )),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: AppTheme.lightBrown);
  }
}

class _IngredientsTab extends StatefulWidget {
  final List<String> ingredients;
  const _IngredientsTab({required this.ingredients});

  @override
  State<_IngredientsTab> createState() => _IngredientsTabState();
}

class _IngredientsTabState extends State<_IngredientsTab> {
  final Set<int> _checked = {};

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      itemCount: widget.ingredients.length,
      itemBuilder: (context, i) {
        final checked = _checked.contains(i);
        return GestureDetector(
          onTap: () => setState(() {
            if (checked) _checked.remove(i); else _checked.add(i);
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: checked ? AppTheme.terracotta.withOpacity(0.08) : AppTheme.warmWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: checked ? AppTheme.terracotta.withOpacity(0.3) : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: checked ? AppTheme.terracotta : AppTheme.lightBrown,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: checked
                      ? const Icon(Icons.check_rounded, color: AppTheme.warmWhite, size: 14)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.ingredients[i],
                    style: GoogleFonts.lora(
                      fontSize: 14,
                      color: checked ? AppTheme.mediumBrown : AppTheme.deepBrown,
                      decoration: checked ? TextDecoration.lineThrough : null,
                      decorationColor: AppTheme.mediumBrown,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StepsTab extends StatefulWidget {
  final List<String> steps;
  const _StepsTab({required this.steps});

  @override
  State<_StepsTab> createState() => _StepsTabState();
}

class _StepsTabState extends State<_StepsTab> {
  int _activeStep = 0;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      itemCount: widget.steps.length,
      itemBuilder: (context, i) {
        final isActive = i == _activeStep;
        final isDone = i < _activeStep;
        return GestureDetector(
          onTap: () => setState(() => _activeStep = i),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isDone
                          ? AppTheme.sage
                          : isActive
                              ? AppTheme.terracotta
                              : AppTheme.lightBrown,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: isDone
                          ? const Icon(Icons.check_rounded, color: AppTheme.warmWhite, size: 16)
                          : Text(
                              '${i + 1}',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: isActive ? AppTheme.warmWhite : AppTheme.mediumBrown,
                              ),
                            ),
                    ),
                  ),
                  if (i < widget.steps.length - 1)
                    Container(
                      width: 2,
                      height: 60,
                      color: isDone ? AppTheme.sage.withOpacity(0.4) : AppTheme.lightBrown,
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isActive ? AppTheme.warmWhite : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: isActive
                          ? [BoxShadow(color: AppTheme.cardShadow, blurRadius: 10)]
                          : [],
                    ),
                    child: Text(
                      widget.steps[i],
                      style: GoogleFonts.lora(
                        fontSize: 14,
                        color: isActive ? AppTheme.deepBrown : AppTheme.mediumBrown,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
