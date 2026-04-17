import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/data/dummy_data.dart';
import '../../core/models/property_model.dart';
import '../../core/models/agent_model.dart';

/// Property detail screen — عرض العقار
/// Full-screen detail view with hero image, specs, description,
/// amenities, map placeholder, agent info, and action buttons.
class PropertyDetailScreen extends StatefulWidget {
  const PropertyDetailScreen({super.key, required this.property});
  final PropertyModel property;

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  bool _isFavorite = false;
  bool _isDescriptionExpanded = false;

  PropertyModel get _p => widget.property;

  AgentModel get _agent => DummyData.agents.firstWhere(
        (a) => a.id == _p.agentId,
        orElse: () => DummyData.agents.first,
      );

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ── Scrollable content ──
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildHeroSliver(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _buildPriceRow(),
                      const SizedBox(height: 8),
                      _buildTitleAndLocation(),
                      const SizedBox(height: 16),
                      _buildSpecsRow(),
                      const _Divider(),
                      _buildDescriptionSection(),
                      const _Divider(),
                      _buildAmenitiesSection(),
                      const _Divider(),
                      _buildLocationSection(),
                      const _Divider(),
                      _buildAgentSection(),
                      // Extra space for bottom bar
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // ── Bottom action bar ──
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _buildBottomBar(context),
          ),
        ],
      ),
    );
  }

  // ── Hero image with overlay controls ──────────────────────

  SliverAppBar _buildHeroSliver(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Property image
            Image.asset(
              _p.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, st) =>
                  Container(color: AppColors.inputFill),
            ),
            // Dark gradient overlay
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x88000000), Colors.transparent, Colors.transparent],
                  stops: [0, 0.4, 1],
                ),
              ),
            ),
            // Overlay buttons
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Share + Heart (RTL: right trailing = left visual)
                    Row(
                      children: [
                        _OverlayIconBtn(
                          icon: _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          iconColor: _isFavorite ? Colors.redAccent : Colors.white,
                          onTap: () => setState(() => _isFavorite = !_isFavorite),
                        ),
                        const SizedBox(width: 8),
                        _OverlayIconBtn(
                          icon: Icons.share_outlined,
                          onTap: () {},
                        ),
                      ],
                    ),
                    // Back button (RTL: left leading = right visual)
                    _OverlayIconBtn(
                      icon: Icons.arrow_forward_ios_rounded,
                      onTap: () {
                        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Price badge overlay
            Positioned(
              bottom: 16, right: 16,
              child: _PriceBadge(price: _p.price, unit: _p.priceUnit),
            ),
          ],
        ),
      ),
    );
  }

  // ── Content sections ───────────────────────────────────────

  Widget _buildPriceRow() {
    return Row(
      children: [
        // Nearby badge
        if (_p.isNearby) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text('قريب',
                style: GoogleFonts.cairo(
                  fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary)),
          ),
          const SizedBox(width: 8),
        ],
        // PREMIUM badge
        if (_p.isPremium)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE8A020),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text('PREMIUM',
                style: GoogleFonts.roboto(
                  fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white,
                  letterSpacing: 0.5)),
          ),
      ],
    );
  }

  Widget _buildTitleAndLocation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_p.title, style: AppTextStyles.headingMD.copyWith(fontSize: 20)),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.location_on_rounded, size: 15, color: AppColors.textGrey),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '${_p.city}، حي ${_p.neighborhood}، شارع العلي',
                style: AppTextStyles.bodyMD,
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSpecsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _SpecBox(
          icon: Icons.straighten_rounded,
          value: '${_p.area.toInt()}',
          unit: 'متر مربع',
          label: 'إجمالي المساحة',
        ),
        _VerticalDivider(),
        _SpecBox(
          icon: Icons.bathtub_outlined,
          value: '${_p.bathrooms}',
          unit: '',
          label: 'غرف الحمام',
        ),
        _VerticalDivider(),
        _SpecBox(
          icon: Icons.bed_outlined,
          value: '${_p.bedrooms}',
          unit: '',
          label: 'غرف النوم',
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    const maxLines = 4;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('الوصف'),
        const SizedBox(height: 10),
        AnimatedCrossFade(
          firstChild: Text(
            _p.description,
            style: AppTextStyles.bodyMD.copyWith(height: 1.7),
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
          secondChild: Text(
            _p.description,
            style: AppTextStyles.bodyMD.copyWith(height: 1.7),
          ),
          crossFadeState: _isDescriptionExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () =>
              setState(() => _isDescriptionExpanded = !_isDescriptionExpanded),
          child: Text(
            _isDescriptionExpanded ? 'إظهار أقل' : 'اقرأ المزيد ›',
            style: AppTextStyles.link.copyWith(fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _buildAmenitiesSection() {
    if (_p.amenities.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('المميزات'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _p.amenities.map((a) => _AmenityChip(label: a)).toList(),
        ),
      ],
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {},
              child: Text('عرض على الخريطة',
                  style: AppTextStyles.link.copyWith(fontSize: 13)),
            ),
            _SectionTitle('الموقع'),
          ],
        ),
        const SizedBox(height: 12),
        // Map placeholder
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 160,
            color: const Color(0xFFE8EEF4),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Grid lines background
                CustomPaint(painter: _MapGridPainter(), child: const SizedBox.expand()),
                // Map pin
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44, height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.location_on_rounded,
                          color: Colors.white, size: 24),
                    ),
                    Container(
                      width: 8, height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAgentSection() {
    final agent = _agent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('المعلن'),
        const SizedBox(height: 12),
        Row(
          children: [
            // Action buttons (RTL: left/trailing side)
            Row(
              children: [
                _AgentActionBtn(
                    icon: Icons.chat_bubble_outline_rounded, onTap: () {}),
                const SizedBox(width: 10),
                _AgentActionBtn(icon: Icons.phone_outlined, onTap: () {}),
              ],
            ),
            const Spacer(),
            // Agent info (RTL: right/leading side)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(agent.name,
                    style: AppTextStyles.labelMD.copyWith(fontSize: 15)),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('(${agent.reviewCount})',
                        style: AppTextStyles.bodySM.copyWith(fontSize: 11)),
                    const SizedBox(width: 4),
                    Text('${agent.rating}',
                        style: AppTextStyles.bodySM.copyWith(
                            fontSize: 11, fontWeight: FontWeight.w600)),
                    const Icon(Icons.star_rounded,
                        size: 12, color: Color(0xFFE8A020)),
                    const SizedBox(width: 4),
                    Text('وسيط معتمد •',
                        style: AppTextStyles.bodySM.copyWith(fontSize: 11)),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 12),
            // Avatar
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(agent.avatarColor ?? 0xFF1A56DB),
              ),
              child: Center(
                child: Text(agent.initials,
                    style: GoogleFonts.cairo(
                        fontSize: 14, fontWeight: FontWeight.w700,
                        color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: [
          // WhatsApp button (RTL: trailing/left)
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.chat_rounded, size: 18),
              label: Text('واتساب',
                  style: GoogleFonts.cairo(
                      fontSize: 15, fontWeight: FontWeight.w700)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Schedule visit button (RTL: leading/right)
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_month_outlined, size: 18),
              label: Text('جدولة زيارة',
                  style: GoogleFonts.cairo(
                      fontSize: 15, fontWeight: FontWeight.w700)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Private reusable widgets ────────────────────────────────

class _PriceBadge extends StatelessWidget {
  const _PriceBadge({required this.price, required this.unit});
  final double price;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final formatted = price.toInt().toString()
        .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text('/$unit',
              style: GoogleFonts.cairo(fontSize: 11, color: AppColors.textGrey)),
          const SizedBox(width: 4),
          Text('$formatted ر.س',
              style: GoogleFonts.cairo(
                  fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.primary)),
        ],
      ),
    );
  }
}

class _OverlayIconBtn extends StatelessWidget {
  const _OverlayIconBtn({required this.icon, required this.onTap, this.iconColor});
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38, height: 38,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor ?? Colors.white, size: 18),
      ),
    );
  }
}

class _SpecBox extends StatelessWidget {
  const _SpecBox({required this.icon, required this.value, required this.unit, required this.label});
  final IconData icon;
  final String value;
  final String unit;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: AppColors.inputFill,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        const SizedBox(height: 6),
        Text('$value${unit.isNotEmpty ? ' $unit' : ''}',
            style: AppTextStyles.labelMD.copyWith(fontSize: 14)),
        Text(label, style: AppTextStyles.bodySM.copyWith(fontSize: 10)),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) =>
      Text(title, style: AppTextStyles.headingMD.copyWith(fontSize: 17));
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Divider(height: 1, color: AppColors.divider),
      );
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        height: 50, width: 1, color: AppColors.divider);
}

class _AmenityChip extends StatelessWidget {
  const _AmenityChip({required this.label});
  final String label;

  static const Map<String, IconData> _icons = {
    'مسبح': Icons.pool_rounded,
    'موقف خاص': Icons.local_parking_rounded,
    'نظام أمني': Icons.security_rounded,
    'نادي رياضي': Icons.fitness_center_rounded,
    'تكييف مركزي': Icons.ac_unit_rounded,
    'حديقة خلفية': Icons.park_outlined,
    'حديقة': Icons.park_outlined,
    'واي فاي مجاني': Icons.wifi_rounded,
    'مدخل مستقل': Icons.door_front_door_outlined,
    'حراسة أمنية': Icons.security_rounded,
    'موقف سيارة': Icons.local_parking_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final icon = _icons[label] ?? Icons.check_circle_outline_rounded;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.bodySM.copyWith(
              fontSize: 12, color: AppColors.textDark, fontWeight: FontWeight.w600)),
          const SizedBox(width: 6),
          Icon(icon, size: 16, color: AppColors.primary),
        ],
      ),
    );
  }
}

class _AgentActionBtn extends StatelessWidget {
  const _AgentActionBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44, height: 44,
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    );
  }
}

/// Simple grid painter for the map placeholder background.
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCDD5E0)
      ..strokeWidth = 0.8;
    const step = 30.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
