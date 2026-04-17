import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../models/agent_model.dart';

/// In-memory dummy data for UI development.
/// Replace with real API calls in production.
class DummyData {
  // --- Agents ---
  static const List<AgentModel> agents = [
    AgentModel(
      id: 'a1', name: 'سارة العلي', title: 'وسيطة معتمدة',
      rating: 4.9, reviewCount: 120, avatarColor: 0xFF7B5EA7, initials: 'سع',
    ),
    AgentModel(
      id: 'a2', name: 'محمد القحطاني', title: 'وسيط معتمد',
      rating: 4.8, reviewCount: 98, avatarColor: 0xFF1A56DB, initials: 'مق',
    ),
    AgentModel(
      id: 'a3', name: 'نورة الشمري', title: 'وسيطة معتمدة',
      rating: 4.7, reviewCount: 85, avatarColor: 0xFFE8753A, initials: 'نش',
    ),
    AgentModel(
      id: 'a4', name: 'أحمد القحطاني', title: 'وسيط معتمد',
      rating: 4.9, reviewCount: 120, avatarColor: 0xFF2ECC71, initials: 'أق',
    ),
  ];

  // --- Properties ---
  static final List<PropertyModel> properties = [
    PropertyModel(
      id: 'p1',
      title: 'فيلا مودرن في حي النرجس',
      city: 'الرياض', neighborhood: 'النرجس',
      price: 45000, priceUnit: 'سنوياً', listingType: 'إيجار',
      propertyType: 'فيلا', bedrooms: 4, bathrooms: 3, area: 320,
      imagePath: 'assets/Onbording1.jpg',
      agentId: 'a4', isFeatured: true, isPremium: true, isNearby: false,
      description:
          'فيلا سكنية فاخرة تجمع بين المساحات الرحبة وتصاميم عصرية وبساتين طبيعية خلابة.'
          ' تتميز الفيلا بطابق علوي وسفلي يضمان أرقى أنواع التشطيبات والأخشاب الطبيعية.'
          ' تشمل الطابق الخارجي البلاط العالي وملعب خاص وأنظمة أمنية حديثة.',
      amenities: ['مسبح', 'موقف خاص', 'نظام أمني', 'نادي رياضي', 'تكييف مركزي', 'حديقة خلفية'],
    ),
    PropertyModel(
      id: 'p2',
      title: 'شقة فاخرة بإطلالة بانورامية',
      city: 'جدة', neighborhood: 'السلامة',
      price: 45000, priceUnit: 'سنوياً', listingType: 'إيجار',
      propertyType: 'شقة', bedrooms: 2, bathrooms: 2, area: 160,
      imagePath: 'assets/onboarding _2.webp',
      agentId: 'a1', isFeatured: false, isPremium: false,
      description: 'شقة فاخرة بإطلالة بانورامية على البحر في قلب جدة.',
      amenities: ['موقف خاص', 'تكييف مركزي', 'حراسة أمنية'],
    ),
    PropertyModel(
      id: 'p3',
      title: 'بنتهاوس ملكي - برج الجوهرة',
      city: 'الدرر', neighborhood: 'الواجهة البحرية',
      price: 280000, priceUnit: 'سنوياً', listingType: 'إيجار',
      propertyType: 'شقة', bedrooms: 5, bathrooms: 4, area: 520,
      imagePath: 'assets/Onbording1.jpg',
      agentId: 'a2', isFeatured: true, isPremium: true,
      description: 'بنتهاوس فاخر على الواجهة البحرية بإطلالة 360 درجة.',
      amenities: ['مسبح', 'موقف خاص', 'نظام أمني', 'تكييف مركزي'],
    ),
    PropertyModel(
      id: 'p4',
      title: 'فيلا مودرن في حي الياسمين',
      city: 'الرياض', neighborhood: 'الياسمين',
      price: 120000, priceUnit: 'سنوياً', listingType: 'إيجار',
      propertyType: 'فيلا', bedrooms: 4, bathrooms: 3, area: 350,
      imagePath: 'assets/Onbording1.jpg',
      agentId: 'a3', isFeatured: false, isPremium: true,
      description: 'فيلا عائلية واسعة في حي الياسمين الراقي.',
      amenities: ['حديقة خلفية', 'موقف خاص', 'نظام أمني'],
    ),
    PropertyModel(
      id: 'p5',
      title: 'ستوديو مؤثث بالكامل',
      city: 'الرياض', neighborhood: 'الملقا',
      price: 1200, priceUnit: 'شهرياً', listingType: 'إيجار',
      propertyType: 'استوديو', bedrooms: 1, bathrooms: 1, area: 45,
      imagePath: 'assets/onboarding _2.webp',
      agentId: 'a2', isFeatured: false, isPremium: false, isNearby: true,
      description: 'ستوديو مؤثث بالكامل قريب من المترو والمرافق.',
      amenities: ['تكييف مركزي', 'واي فاي مجاني'],
    ),
    PropertyModel(
      id: 'p6',
      title: 'دور أرضي بمدخل خاص',
      city: 'الرياض', neighborhood: 'حطين',
      price: 3500, priceUnit: 'شهرياً', listingType: 'إيجار',
      propertyType: 'دور', bedrooms: 3, bathrooms: 2, area: 210,
      imagePath: 'assets/Onbording1.jpg',
      agentId: 'a1', isFeatured: false, isPremium: false, isNearby: true,
      description: 'دور أرضي رحب بمدخل خاص وحديقة أمامية.',
      amenities: ['حديقة', 'موقف سيارة', 'مدخل مستقل'],
    ),
  ];

  // --- Recent searches ---
  static const List<Map<String, String>> recentSearches = [
    {'title': 'شقق للإيجار في حي الياسمين', 'subtitle': 'الرياض • غرفتين • 45,000 ريال'},
    {'title': 'فلل عائلية بحديقة', 'subtitle': 'جدة • أنحاء الشمالية'},
    {'title': 'ستوديو مؤثث قريب من المترو', 'subtitle': 'الرياض • العليا'},
  ];

  // --- Suggested cities ---
  static const List<Map<String, dynamic>> cities = [
    {'name': 'الرياض', 'count': '2.4k', 'color': Color(0xFF1A4B8C)},
    {'name': 'جدة', 'count': '1.8k', 'color': Color(0xFF0F9688)},
    {'name': 'الخبر', 'count': '920', 'color': Color(0xFF7B5EA7)},
    {'name': 'أبها', 'count': '450', 'color': Color(0xFF2ECC71)},
  ];
}
