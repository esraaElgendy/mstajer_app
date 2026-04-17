import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/data/dummy_data.dart';
import '../../core/models/property_model.dart';
import '../../core/models/agent_model.dart';
import '../property/property_detail_screen.dart';

/// Home screen — الرئيسية
/// Shows featured properties, recommendations, and top agents.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Selected property type filter index
  int _selectedType = 2; // شقة by default
  static const List<String> _types = ['مكتب', 'فيلا', 'شقة'];
  static const List<IconData> _typeIcons = [
    Icons.business_outlined,
    Icons.villa_outlined,
    Icons.apartment_outlined,
  ];

  List<PropertyModel> get _featuredProperties =>
      DummyData.properties.where((p) => p.isFeatured).toList();

  List<PropertyModel> get _suggestedProperties =>
      DummyData.properties.where((p) => p.isNearby).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── Header ──
            SliverToBoxAdapter(child: _buildHeader()),
            // ── Search bar ──
            SliverToBoxAdapter(child: _buildSearchBar()),
            // ── Category chips ──
            SliverToBoxAdapter(child: _buildCategoryChips()),
            // ── Featured section ──
            SliverToBoxAdapter(child: _buildSectionHeader('عقارات مميزة', 'عرض الكل')),
            SliverToBoxAdapter(child: _buildFeaturedCard()),
            // ── Suggestions ──
            SliverToBoxAdapter(child: _buildSectionHeader('مقترح لك', null, showFilter: true)),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => _buildPropertyListItem(_suggestedProperties[i]),
                childCount: _suggestedProperties.length,
              ),
            ),
            // ── Top agents ──
            SliverToBoxAdapter(child: _buildSectionHeader('أفضل الوكلاء', 'رؤية الجميع')),
            SliverToBoxAdapter(child: _buildAgentsList()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  // ── Widgets ────────────────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          // Menu icon (RTL: trailing end)
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: AppColors.textDark),
            onPressed: () {},
          ),
          const Spacer(),
          // Logo
          Text('مستأجر', style: AppTextStyles.logoTextSM),
          const Spacer(),
          // Bell
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.textDark),
            onPressed: () {},
          ),
          // Avatar
          Container(
            width: 36, height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF7B5EA7),
            ),
            child: Center(
              child: Text('سع', style: GoogleFonts.cairo(
                fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          // Filter button
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.tune_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          // Search field
          Expanded(
            child: GestureDetector(
              onTap: () {},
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
                    const Icon(Icons.search_rounded, color: AppColors.textGrey, size: 20),
                    const SizedBox(width: 8),
                    Text('ابحث عن مدينة، حي...',
                        style: AppTextStyles.bodyMD.copyWith(color: AppColors.textGrey)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true, // RTL scroll
        child: Row(
          children: List.generate(_types.length, (i) {
            final isActive = i == _selectedType;
            return GestureDetector(
              onTap: () => setState(() => _selectedType = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(left: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isActive ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_typeIcons[i],
                        size: 16,
                        color: isActive ? Colors.white : AppColors.textGrey),
                    const SizedBox(width: 6),
                    Text(_types[i],
                        style: GoogleFonts.cairo(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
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

  Widget _buildSectionHeader(String title, String? actionLabel, {bool showFilter = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Action (left side — RTL trailing)
          if (actionLabel != null)
            Text(actionLabel,
                style: AppTextStyles.link.copyWith(fontSize: 13))
          else if (showFilter)
            const Icon(Icons.tune_rounded, size: 20, color: AppColors.textGrey)
          else
            const SizedBox.shrink(),
          // Title (right side — RTL leading)
          Text(title, style: AppTextStyles.headingMD.copyWith(fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard() {
    final property = _featuredProperties.first;
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => PropertyDetailScreen(property: property))),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: AppColors.shadowBlue, blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(property.imagePath, fit: BoxFit.cover,
                        errorBuilder: (ctx, err, st) =>
                            Container(color: AppColors.inputFill)),
                  ),
                  // Favorite
                  const Positioned(top: 12, left: 12, child: _FavBtn()),
                  // "مميز" badge
                  Positioned(
                    top: 12, right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8A020),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, size: 12, color: Colors.white),
                          const SizedBox(width: 4),
                          Text('مميز', style: GoogleFonts.cairo(
                              fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('سنوي', style: AppTextStyles.bodySM),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${property.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} ر.س',
                        style: AppTextStyles.headingMD.copyWith(color: AppColors.primary, fontSize: 22),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(property.title,
                      style: AppTextStyles.labelMD.copyWith(fontSize: 16)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _SpecChip(Icons.bed_outlined, '${property.bedrooms}'),
                      const SizedBox(width: 12),
                      _SpecChip(Icons.bathtub_outlined, '${property.bathrooms}'),
                      const SizedBox(width: 12),
                      _SpecChip(Icons.straighten_rounded, '${property.area.toInt()}م²'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyListItem(PropertyModel p) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => PropertyDetailScreen(property: p))),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            // Details (RTL: left side)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${p.price.toInt()} ر.س',
                        style: AppTextStyles.labelMD
                            .copyWith(color: AppColors.primary, fontSize: 16),
                      ),
                      const SizedBox(width: 6),
                      Text('/${p.priceUnit}',
                          style: AppTextStyles.bodySM.copyWith(fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(p.title,
                      style: AppTextStyles.labelMD.copyWith(fontSize: 13),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.location_on_outlined, size: 12, color: AppColors.textGrey),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(p.fullAddress,
                          style: AppTextStyles.bodySM.copyWith(fontSize: 11),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    _MiniSpec(Icons.bed_outlined, '${p.bedrooms} غ'),
                    const SizedBox(width: 8),
                    _MiniSpec(Icons.straighten_rounded, '${p.area.toInt()}م²'),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Image (RTL: right side)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 100, height: 90,
                child: Image.asset(p.imagePath, fit: BoxFit.cover,
                    errorBuilder: (ctx, err, st) =>
                        Container(color: AppColors.inputFill)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAgentsList() {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        reverse: true, // RTL scroll
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: DummyData.agents.length,
        itemBuilder: (_, i) => _buildAgentItem(DummyData.agents[i]),
      ),
    );
  }

  Widget _buildAgentItem(AgentModel agent) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(agent.avatarColor ?? 0xFF1A56DB),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
            ),
            child: Center(
              child: Text(agent.initials,
                  style: GoogleFonts.cairo(
                      fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ),
          const SizedBox(height: 6),
          Text(agent.name.split(' ').last,
              style: AppTextStyles.bodySM.copyWith(
                  fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDark)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star_rounded, size: 11, color: Color(0xFFE8A020)),
              const SizedBox(width: 2),
              Text('${agent.rating}',
                  style: AppTextStyles.bodySM.copyWith(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: AppColors.teal,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
    );
  }
}

// ── Private helper widgets ──────────────────────────────────

class _FavBtn extends StatefulWidget {
  const _FavBtn();

  @override
  State<_FavBtn> createState() => _FavBtnState();
}

class _FavBtnState extends State<_FavBtn> {
  bool _fav = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _fav = !_fav),
      child: Container(
        width: 34, height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6)],
        ),
        child: Icon(
          _fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: _fav ? Colors.redAccent : AppColors.textGrey,
          size: 18,
        ),
      ),
    );
  }
}

class _SpecChip extends StatelessWidget {
  const _SpecChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.textGrey),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.bodySM.copyWith(fontSize: 12)),
      ],
    );
  }
}

class _MiniSpec extends StatelessWidget {
  const _MiniSpec(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textGrey),
        const SizedBox(width: 3),
        Text(label, style: AppTextStyles.bodySM.copyWith(fontSize: 11)),
      ],
    );
  }
}
