import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/data/dummy_data.dart';
import '../../core/models/property_model.dart';
import '../../shared/widgets/property_card.dart';
import '../property/property_detail_screen.dart';

/// Search Results screen — نتائج البحث
/// Shows filterable property listings with a map button.
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  int _selectedFilter = 0;
  static const List<String> _filters = ['الكل', 'شقق', 'فيلات', 'استوديو'];

  List<PropertyModel> get _filteredProperties {
    if (_selectedFilter == 0) return DummyData.properties;
    final typeMap = {1: 'شقة', 2: 'فيلا', 3: 'استوديو'};
    final type = typeMap[_selectedFilter];
    return DummyData.properties.where((p) => p.propertyType == type).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredProperties;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // ── Filter chips ──
          _buildFilterChips(),

          // ── Result count ──
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${results.length > 10 ? '1,240' : results.length} عقار صالح للإيجار',
                style: AppTextStyles.bodyMD.copyWith(color: AppColors.textGrey),
              ),
            ),
          ),

          // ── Property list ──
          Expanded(
            child: results.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(top: 4, bottom: 100),
                    itemCount: results.length,
                    itemBuilder: (_, i) => PropertyCard(
                      property: results[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PropertyDetailScreen(property: results[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
      // ── Floating action buttons ──
      floatingActionButton: _buildFABRow(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_forward_ios_rounded,
            size: 18, color: AppColors.textDark),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text('نتائج البحث',
          style: AppTextStyles.headingMD.copyWith(fontSize: 18)),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.tune_rounded,
                size: 20, color: AppColors.textDark),
          ),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        reverse: true, // RTL scroll direction
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        itemBuilder: (_, i) {
          final isActive = i == _selectedFilter;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(left: 8, top: 8, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: isActive ? AppColors.primary : AppColors.border),
              ),
              child: Center(
                child: Text(
                  _filters[i],
                  style: GoogleFonts.cairo(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.white : AppColors.textDark,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off_rounded, size: 56, color: AppColors.border),
          const SizedBox(height: 12),
          Text('لا توجد نتائج', style: AppTextStyles.headingMD),
          Text('جرب تغيير الفلتر', style: AppTextStyles.bodyMD),
        ],
      ),
    );
  }

  Widget _buildFABRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Latest filter button
          _FabChip(
            icon: Icons.filter_list_rounded,
            label: 'الأحدث',
            onTap: () {},
          ),
          // Map button
          _FabChip(
            icon: Icons.map_outlined,
            label: 'الخريطة',
            onTap: () {},
            isPrimary: true,
          ),
        ],
      ),
    );
  }
}

class _FabChip extends StatelessWidget {
  const _FabChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18,
                color: isPrimary ? Colors.white : AppColors.textDark),
            const SizedBox(width: 6),
            Text(label,
                style: GoogleFonts.cairo(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isPrimary ? Colors.white : AppColors.textDark,
                )),
          ],
        ),
      ),
    );
  }
}
