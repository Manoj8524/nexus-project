import '../models/business.dart';
import '../models/deal.dart';

class MockData {
  static List<Business> businesses = [
    Business(
      id: '1',
      name: "Joe's Pizza",
      category: 'Food',
      rating: 4.8,
      reviews: 124,
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&q=80&w=500',
      description: 'Authentic New York style pizza in the heart of the city.',
      isFavorite: true,
    ),
    Business(
      id: '2',
      name: 'Firestone Tires',
      category: 'Auto Repair',
      rating: 4.5,
      reviews: 89,
      imageUrl: 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&q=80&w=500',
      description: 'Quality auto repair and tire services for over 20 years.',
    ),
    Business(
      id: '3',
      name: 'Green Leaf Spa',
      category: 'Health Care',
      rating: 4.9,
      reviews: 56,
      imageUrl: 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?auto=format&fit=crop&q=80&w=500',
      description: 'Relax and rejuvenate with our premium spa treatments.',
    ),
    Business(
      id: '4',
      name: 'The Book Nook',
      category: 'Retail',
      rating: 4.7,
      reviews: 210,
      imageUrl: 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&q=80&w=500',
      description: 'Your local independent bookstore with a curated selection.',
    ),
    Business(
      id: '5',
      name: 'Tech Haven',
      category: 'Services',
      rating: 4.6,
      reviews: 75,
      imageUrl: 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?auto=format&fit=crop&q=80&w=500',
      description: 'Expert tech support and gadget repairs.',
    ),
  ];

  static List<Deal> deals = [
    Deal(
      id: '1',
      businessId: '1',
      businessName: "Joe's Pizza",
      title: 'Buy 1 Get 1 Free',
      description: 'Buy any large pizza and get a medium pizza free!',
      discount: 'BOGO',
      expiryDate: DateTime.now().add(const Duration(days: 7)),
    ),
    Deal(
      id: '2',
      businessId: '2',
      businessName: "Jim's Hardware",
      title: '50% Off Tools',
      description: 'Get 50% off on all specialized power tools.',
      discount: '50% OFF',
      expiryDate: DateTime.now().add(const Duration(days: 3)),
    ),
    Deal(
      id: '3',
      businessId: '3',
      businessName: 'Green Leaf Spa',
      title: 'Summer Glow Package',
      description: '20% off on complete facial and massage packages.',
      discount: '20% OFF',
      expiryDate: DateTime.now().add(const Duration(days: 10)),
    ),
  ];
}
