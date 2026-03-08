import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/business.dart';
import 'business_details_screen.dart';

class BusinessSearchScreen extends StatefulWidget {
  const BusinessSearchScreen({super.key});

  @override
  State<BusinessSearchScreen> createState() => _BusinessSearchScreenState();
}

class _BusinessSearchScreenState extends State<BusinessSearchScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _sortBy = 'Rating';
  List<Business> _filteredBusinesses = [];

  final List<String> _categories = ['All', 'Food', 'Retail', 'Auto Repair', 'Health Care', 'Services'];
  final List<String> _sortOptions = ['Rating', 'Reviews'];

  @override
  void initState() {
    super.initState();
    _filteredBusinesses = MockData.businesses;
  }

  void _filterBusinesses() {
    setState(() {
      _filteredBusinesses = MockData.businesses.where((b) {
        final matchesSearch = b.name.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchesCategory = _selectedCategory == 'All' || b.category == _selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();

      if (_sortBy == 'Rating') {
        _filteredBusinesses.sort((a, b) => b.rating.compareTo(a.rating));
      } else {
        _filteredBusinesses.sort((a, b) => b.reviews.compareTo(a.reviews));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Search Local Gems', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : AppColors.lightTextPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.verified_user_rounded, color: AppColors.primaryGreen),
            onPressed: () => _showVerificationDialog(context, isDark),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildSearchAndFilters(isDark),
            const SizedBox(height: 24),
            Expanded(
              child: _filteredBusinesses.isEmpty
                  ? _buildEmptyState(isDark)
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        int crossAxisCount = constraints.maxWidth < 600 ? 1 : (constraints.maxWidth < 1100 ? 2 : 4);
                        return GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            childAspectRatio: constraints.maxWidth < 600 ? 1.4 : 0.85,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                          itemCount: _filteredBusinesses.length,
                          itemBuilder: (context, index) {
                            return _buildBusinessCard(_filteredBusinesses[index], isDark);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilters(bool isDark) {
    return Column(
      children: [
        TextField(
          onChanged: (value) {
            _searchQuery = value;
            _filterBusinesses();
          },
          decoration: InputDecoration(
            hintText: 'Search for businesses...',
            prefixIcon: const Icon(Icons.search_rounded),
            filled: true,
            fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDropdown(
                label: 'Category',
                value: _selectedCategory,
                items: _categories,
                onChanged: (val) {
                  setState(() => _selectedCategory = val!);
                  _filterBusinesses();
                },
                isDark: isDark,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDropdown(
                label: 'Sort By',
                value: _sortBy,
                items: _sortOptions,
                onChanged: (val) {
                  setState(() => _sortBy = val!);
                  _filterBusinesses();
                },
                isDark: isDark,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdown({required String label, required String value, required List<String> items, required Function(String?) onChanged, required bool isDark}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: GoogleFonts.poppins(fontSize: 14)))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildBusinessCard(Business business, bool isDark) {
    return InkWell(
      onTap: () => _showVerificationDialog(context, isDark, onVerified: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BusinessDetailsScreen(business: business),
          ),
        );
      }),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.network(
                      business.imageUrl, 
                      width: double.infinity, 
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey.withOpacity(0.1),
                        child: const Icon(Icons.business_rounded, color: Colors.grey),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          final index = MockData.businesses.indexOf(business);
                          MockData.businesses[index] = business.copyWith(isFavorite: !business.isFavorite);
                          _filterBusinesses();
                        });
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.8),
                        radius: 14,
                        child: Icon(business.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: Colors.redAccent, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(business.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(business.category, style: GoogleFonts.poppins(fontSize: 11, color: isDark ? Colors.white38 : AppColors.lightTextSecondary)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: Colors.orange, size: 16),
                          const SizedBox(width: 4),
                          Text(business.rating.toString(), style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Text('${business.reviews} reviews', style: GoogleFonts.poppins(fontSize: 10, color: isDark ? Colors.white38 : AppColors.lightTextSecondary)),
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

  void _showVerificationDialog(BuildContext context, bool isDark, {VoidCallback? onVerified}) {
    final TextEditingController controller = TextEditingController();
    final int a = 5;
    final int b = 3;
    final int result = a + b;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Bot Verification', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Please solve this simple math problem to prove you are human:', style: GoogleFonts.poppins(fontSize: 14)),
            const SizedBox(height: 20),
            Text('$a + $b = ?', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Your answer',
                filled: true,
                fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.redAccent))),
          ElevatedButton(
            onPressed: () {
              if (controller.text == result.toString()) {
                Navigator.pop(context);
                if (onVerified != null) onVerified();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verification Successful!')));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Incorrect answer. Please try again.')));
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text('Verify', style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 60, color: isDark ? Colors.white24 : Colors.black12),
          const SizedBox(height: 16),
          Text('No businesses found', style: GoogleFonts.poppins(color: isDark ? Colors.white38 : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }
}
