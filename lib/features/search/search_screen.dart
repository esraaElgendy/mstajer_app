import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/data/dummy_data.dart';
import 'search_results_screen.dart';

/// Search screen — البحث
/// Shows recent searches and suggested cities.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedTypeIndex = 0; // Bottom chips
  static const List<String> _bottomTypes = ['شقق', 'فيلل', 'محلات'];
  static const List<IconData> _bottomIcons = [
    Icons.apartment_outlined,
    Icons.villa_outlined,
    Icons.store_outlined,
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _goToResults() {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const SearchResultsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            _buildHeader(),

            // ── Search Bar ──
            _buildSearchBar(),

            const SizedBox(height: 8),

            // ── Scrollable content ──
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Recent searches
                    _buildSectionHeader('عمليات البحث الأخيرة', 'مسح الكل'),
                    ...DummyData.recentSearches.map(_buildRecentItem),

                    const SizedBox(height: 8),

                    // Suggested cities
                    _buildSectionHeader('مواقع مقترحة', null),
                    _buildCitiesGrid(),
                    const SizedBox(height: 80), // Space for bottom chips
                  ],
                ),
              ),
            ),

            // ── Bottom filter chips ──
            _buildBottomChips(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.menu_rounded, color: AppColors.textDark), onPressed: () {}),
          const Spacer(),
          Text('مستأجر', style: AppTextStyles.logoTextSM),
          const Spacer(),
          IconButton(icon: const Icon(Icons.notifications_outlined, color: AppColors.textDark), onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          // Blue filter button
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.tune_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          // Search input
          Expanded(
            child: GestureDetector(
              onTap: _goToResults,
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(Icons.close_rounded,
                          size: 18, color: AppColors.textGrey),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('ابحث عن مدينة، حي، أو معلند',
                          style: AppTextStyles.bodyMD
                              .copyWith(color: AppColors.textGrey),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.search_rounded,
                        size: 20, color: AppColors.textGrey),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String? action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (action != null)
            Text(action, style: AppTextStyles.link.copyWith(fontSize: 13))
          else
            const SizedBox.shrink(),
          Text(title, style: AppTextStyles.headingMD.copyWith(fontSize: 17)),
        ],
      ),
    );
  }

  Widget _buildRecentItem(Map<String, String> item) {
    return GestureDetector(
      onTap: _goToResults,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            // Time icon (RTL: trailing)
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: AppColors.inputFill,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.history_rounded,
                  size: 18, color: AppColors.textGrey),
            ),
            const SizedBox(width: 12),
            // Arrow (RTL: pointing to search = top-start direction)
            const Icon(Icons.north_west_rounded, size: 16, color: AppColors.textGrey),
            const Spacer(),
            // Text (RTL: leading side)
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(item['title']!,
                      style: AppTextStyles.labelMD.copyWith(fontSize: 14),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(item['subtitle']!,
                      style: AppTextStyles.bodySM, maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCitiesGrid() {
    final cities = DummyData.cities;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
        ),
        itemCount: cities.length,
        itemBuilder: (_, i) {
          final city = cities[i];
          return GestureDetector(
            onTap: _goToResults,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient background (placeholder for city images)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          (city['color'] as Color),
                          (city['color'] as Color).withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                  // Dark overlay for text readability
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.5)],
                      ),
                    ),
                  ),
                  // Text
                  Positioned(
                    bottom: 10, right: 12, left: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(city['name'] as String,
                            style: GoogleFonts.cairo(
                                fontSize: 15, fontWeight: FontWeight.w700,
                                color: Colors.white)),
                        Text('${city['count']} عقار متاح',
                            style: GoogleFonts.cairo(
                                fontSize: 11, color: Colors.white70)),
                      ],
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

  Widget _buildBottomChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: const Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        child: Row(
          children: List.generate(_bottomTypes.length, (i) {
            final isActive = i == _selectedTypeIndex;
            return GestureDetector(
              onTap: () => setState(() => _selectedTypeIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(left: 10),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: isActive ? AppColors.primary : AppColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_bottomIcons[i], size: 16,
                        color: isActive ? Colors.white : AppColors.textGrey),
                    const SizedBox(width: 6),
                    Text(_bottomTypes[i],
                        style: GoogleFonts.cairo(
                          fontSize: 13, fontWeight: FontWeight.w600,
                          color: isActive ? Colors.white : AppColors.textDark,
                        )),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
