import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/models/property_model.dart';

/// Full-width property card used in Search Results.
/// Shows hero image, badges, price, specs, and location.
class PropertyCard extends StatefulWidget {
  const PropertyCard({super.key, required this.property, this.onTap});
  final PropertyModel property;
  final VoidCallback? onTap;

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.property;
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Hero image with badges ---
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(p.imagePath, fit: BoxFit.cover,
                      errorBuilder: (ctx, err, st) => _PlaceholderImage()),
                  ),
                  // Heart button — top left (visual)
                  Positioned(
                    top: 10, left: 10,
                    child: _FavoriteButton(
                      isFavorite: _isFavorite,
                      onTap: () => setState(() => _isFavorite = !_isFavorite),
                    ),
                  ),
                  // Badges — top right (visual)
                  Positioned(
                    top: 10, right: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _Badge(label: p.listingType, color: AppColors.teal),
                        if (p.isPremium) ...[
                          const SizedBox(height: 6),
                          _Badge(label: 'مميز', color: const Color(0xFFE8A020)),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // --- Details ---
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${p.price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} ',
                        style: AppTextStyles.headingMD.copyWith(color: AppColors.primary, fontSize: 20),
                      ),
                      Text('ريال/${p.priceUnit}',
                          style: AppTextStyles.bodySM.copyWith(color: AppColors.textGrey)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(p.title,
                      style: AppTextStyles.labelMD.copyWith(fontSize: 15, color: AppColors.textDark),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  // Location
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded, size: 14, color: AppColors.textGrey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(p.fullAddress,
                            style: AppTextStyles.bodySM, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(height: 1, color: AppColors.divider),
                  const SizedBox(height: 10),
                  // Specs row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _SpecItem(icon: Icons.straighten_rounded, label: '${p.area.toInt()} م²'),
                      const SizedBox(width: 16),
                      _SpecItem(icon: Icons.bathtub_outlined, label: '${p.bathrooms} حمام'),
                      const SizedBox(width: 16),
                      _SpecItem(icon: Icons.bed_outlined, label: '${p.bedrooms} غرف'),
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
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.isFavorite, required this.onTap});
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34, height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6)],
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFavorite ? Colors.redAccent : AppColors.textGrey,
          size: 18,
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: GoogleFonts.cairo(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
    );
  }
}

class _SpecItem extends StatelessWidget {
  const _SpecItem({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.textGrey),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.bodySM.copyWith(fontSize: 11)),
      ],
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.inputFill,
      child: const Center(
        child: Icon(Icons.home_work_outlined, size: 48, color: AppColors.border),
      ),
    );
  }
}
