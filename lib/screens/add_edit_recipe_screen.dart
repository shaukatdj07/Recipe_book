import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_theme.dart';
import '../data/recipe_storage.dart';
import '../models/recipe.dart';

class AddEditRecipeScreen extends StatefulWidget {
  final Recipe? recipe;

  const AddEditRecipeScreen({super.key, this.recipe});

  @override
  State<AddEditRecipeScreen> createState() => _AddEditRecipeScreenState();
}

class _AddEditRecipeScreenState extends State<AddEditRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _prepCtrl;
  late TextEditingController _cookCtrl;
  late TextEditingController _servingsCtrl;
  late String _category;
  late String _emoji;
  late List<String> _ingredients;
  late List<String> _steps;

  final List<String> _emojiOptions = [
    '🍕', '🍛', '🥑', '🍜', '🥗', '🍰', '🍝', '🥘', '🍲', '🥞',
    '🍣', '🫕', '🥩', '🍗', '🥚', '🥗', '🫙', '🍱', '🥐', '🍮',
  ];

  @override
  void initState() {
    super.initState();
    final r = widget.recipe;
    _titleCtrl = TextEditingController(text: r?.title ?? '');
    _descCtrl = TextEditingController(text: r?.description ?? '');
    _prepCtrl = TextEditingController(text: r?.prepTime.toString() ?? '10');
    _cookCtrl = TextEditingController(text: r?.cookTime.toString() ?? '20');
    _servingsCtrl = TextEditingController(text: r?.servings.toString() ?? '4');
    _category = r?.category ?? 'Other';
    _emoji = r?.emoji ?? '🍽️';
    _ingredients = List.from(r?.ingredients ?? ['']);
    _steps = List.from(r?.steps ?? ['']);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _prepCtrl.dispose();
    _cookCtrl.dispose();
    _servingsCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final cleanIngredients = _ingredients.where((s) => s.trim().isNotEmpty).toList();
    final cleanSteps = _steps.where((s) => s.trim().isNotEmpty).toList();

    if (cleanIngredients.isEmpty || cleanSteps.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please add at least one ingredient and step.',
              style: GoogleFonts.lora(color: AppTheme.warmWhite)),
          backgroundColor: AppTheme.mediumBrown,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    final recipe = Recipe(
      id: widget.recipe?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      category: _category,
      emoji: _emoji,
      prepTime: int.tryParse(_prepCtrl.text) ?? 10,
      cookTime: int.tryParse(_cookCtrl.text) ?? 20,
      servings: int.tryParse(_servingsCtrl.text) ?? 4,
      ingredients: cleanIngredients,
      steps: cleanSteps,
      isFavorite: widget.recipe?.isFavorite ?? false,
    );

    Navigator.pop(context, recipe);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.recipe != null;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Recipe' : 'New Recipe'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.terracotta,
                foregroundColor: AppTheme.warmWhite,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Save', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Emoji selector
            _SectionTitle('Choose an Emoji'),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _emojiOptions.length,
                itemBuilder: (context, i) {
                  final e = _emojiOptions[i];
                  final selected = e == _emoji;
                  return GestureDetector(
                    onTap: () => setState(() => _emoji = e),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.terracotta.withOpacity(0.15) : AppTheme.warmWhite,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? AppTheme.terracotta : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(child: Text(e, style: const TextStyle(fontSize: 26))),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // Basic Info
            _SectionTitle('Basic Info'),
            _Field(controller: _titleCtrl, hint: 'Recipe title', validator: (v) => v!.isEmpty ? 'Required' : null),
            const SizedBox(height: 10),
            _Field(controller: _descCtrl, hint: 'Short description', maxLines: 3),
            const SizedBox(height: 10),
            // Category
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.warmWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _category,
                  isExpanded: true,
                  hint: Text('Category', style: GoogleFonts.lora(color: AppTheme.mediumBrown)),
                  items: RecipeStorage.categories
                      .where((c) => c != 'All')
                      .map((c) => DropdownMenuItem(
                            value: c,
                            child: Text(
                              '${RecipeStorage.categoryEmojis[c] ?? ''} $c',
                              style: GoogleFonts.lora(color: AppTheme.deepBrown),
                            ),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Times & Servings
            _SectionTitle('Time & Servings'),
            Row(
              children: [
                Expanded(child: _NumberField(controller: _prepCtrl, label: 'Prep (min)')),
                const SizedBox(width: 10),
                Expanded(child: _NumberField(controller: _cookCtrl, label: 'Cook (min)')),
                const SizedBox(width: 10),
                Expanded(child: _NumberField(controller: _servingsCtrl, label: 'Servings')),
              ],
            ),
            const SizedBox(height: 20),
            // Ingredients
            _SectionTitle('Ingredients'),
            ..._ingredients.asMap().entries.map((e) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: AppTheme.terracotta.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${e.key + 1}',
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.terracotta),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _InlineField(
                        value: e.value,
                        hint: 'e.g. 2 cups flour',
                        onChanged: (v) => _ingredients[e.key] = v,
                      ),
                    ),
                    if (_ingredients.length > 1)
                      GestureDetector(
                        onTap: () => setState(() => _ingredients.removeAt(e.key)),
                        child: const Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Icon(Icons.remove_circle_outline_rounded, color: AppTheme.mediumBrown, size: 20),
                        ),
                      ),
                  ],
                ),
              );
            }),
            TextButton.icon(
              onPressed: () => setState(() => _ingredients.add('')),
              icon: const Icon(Icons.add_rounded, color: AppTheme.terracotta),
              label: Text('Add Ingredient', style: GoogleFonts.inter(color: AppTheme.terracotta, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 12),
            // Steps
            _SectionTitle('Steps'),
            ..._steps.asMap().entries.map((e) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      margin: const EdgeInsets.only(top: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.terracotta,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${e.key + 1}',
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.warmWhite),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _InlineField(
                        value: e.value,
                        hint: 'Describe this step…',
                        onChanged: (v) => _steps[e.key] = v,
                        maxLines: 3,
                      ),
                    ),
                    if (_steps.length > 1)
                      GestureDetector(
                        onTap: () => setState(() => _steps.removeAt(e.key)),
                        child: const Padding(
                          padding: EdgeInsets.only(left: 8, top: 12),
                          child: Icon(Icons.remove_circle_outline_rounded, color: AppTheme.mediumBrown, size: 20),
                        ),
                      ),
                  ],
                ),
              );
            }),
            TextButton.icon(
              onPressed: () => setState(() => _steps.add('')),
              icon: const Icon(Icons.add_rounded, color: AppTheme.terracotta),
              label: Text('Add Step', style: GoogleFonts.inter(color: AppTheme.terracotta, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: GoogleFonts.playfairDisplay(
          fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.deepBrown,
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final String? Function(String?)? validator;

  const _Field({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: GoogleFonts.lora(fontSize: 14, color: AppTheme.deepBrown),
      decoration: InputDecoration(hintText: hint),
    );
  }
}

class _NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const _NumberField({required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.mediumBrown)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.deepBrown),
          decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _InlineField extends StatelessWidget {
  final String value;
  final String hint;
  final ValueChanged<String> onChanged;
  final int maxLines;

  const _InlineField({
    required this.value,
    required this.hint,
    required this.onChanged,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: value,
      maxLines: maxLines,
      onChanged: onChanged,
      style: GoogleFonts.lora(fontSize: 14, color: AppTheme.deepBrown),
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
    );
  }
}
