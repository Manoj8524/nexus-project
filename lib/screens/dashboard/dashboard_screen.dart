import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_colors.dart';
import '../../main.dart';
import '../../data/mock_data.dart';
import '../../models/business.dart';
import '../business/business_search_screen.dart';
import '../business/favorites_screen.dart';
import '../deals/hot_deals_screen.dart';
import '../auth/signin_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isSidebarOpen = true;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1000;

    if (isMobile && _isSidebarOpen) {
      _isSidebarOpen = false;
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: isMobile ? Drawer(elevation: 0, child: _buildSidebar(context, forceShow: true)) : null,
      body: Row(
        children: [
          if (!isMobile)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: _isSidebarOpen ? 260 : 80,
              child: _buildSidebar(context),
            ),
          Expanded(
            child: Column(
              children: [
                _buildHeader(context, isMobile, isDark),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildGreeting(isDark),
                        const SizedBox(height: 24),
                        _buildStatsGrid(isMobile, isDark),
                        const SizedBox(height: 24),
                        _buildMainContentGrid(isMobile, isDark),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile, bool isDark) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(bottom: BorderSide(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05))),
      ),
      child: Row(
        children: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu_rounded, color: isDark ? Colors.white : AppColors.lightTextPrimary),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            )
          else
            IconButton(
              icon: Icon(_isSidebarOpen ? Icons.notes_rounded : Icons.menu_rounded, color: isDark ? Colors.white : AppColors.lightTextPrimary),
              onPressed: () => setState(() => _isSidebarOpen = !_isSidebarOpen),
            ),
          const SizedBox(width: 12),
          Text(
            'Overview',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppColors.lightTextPrimary,
            ),
          ),
          const Spacer(),
          // Theme Toggle
          _buildActionIcon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            onTap: () {
              themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
            color: isDark ? Colors.orangeAccent : Colors.indigoAccent,
            isDark: isDark,
          ),
          const SizedBox(width: 12),
          _buildActionIcon(Icons.notifications_none_rounded, isDark: isDark),
          const SizedBox(width: 16),
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            onSelected: (value) {
              if (value == 'logout') {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SignInScreen()));
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Manoj Kumar', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : AppColors.lightTextPrimary)),
                    Text('manoj@example.com', style: GoogleFonts.poppins(fontSize: 12, color: isDark ? Colors.white54 : AppColors.lightTextSecondary)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    const Icon(Icons.logout_rounded, size: 18, color: Colors.redAccent),
                    const SizedBox(width: 12),
                    Text('Logout', style: GoogleFonts.poppins(fontSize: 14, color: Colors.redAccent)),
                  ],
                ),
              ),
            ],
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.primaryGreen,
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, {VoidCallback? onTap, Color? color, required bool isDark}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? (isDark ? Colors.white70 : AppColors.lightTextSecondary), size: 20),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, {bool forceShow = false}) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final showFull = _isSidebarOpen || forceShow;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: forceShow ? null : const BorderRadius.horizontal(right: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(5, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: showFull ? 24 : 16),
            child: Row(
              mainAxisAlignment: showFull ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryGreen, AppColors.accentGreen],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.diamond_rounded, color: Colors.white, size: 22),
                ),
                if (showFull) ...[
                  const SizedBox(width: 12),
                  Text(
                    'Local Gems',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                _buildSidebarItem(Icons.grid_view_rounded, 'Dashboard', isActive: true, showFull: showFull, isDark: isDark),
                _buildSidebarItem(Icons.search_rounded, 'Search', showFull: showFull, isDark: isDark, onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const BusinessSearchScreen()));
                }),
                _buildSidebarItem(Icons.local_offer_rounded, 'Hot Deals', showFull: showFull, isDark: isDark, onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HotDealsScreen()));
                }),
                _buildSidebarItem(Icons.favorite_rounded, 'Favorites', showFull: showFull, isDark: isDark, onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen()));
                }),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Divider(color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05), height: 1),
                ),
                const SizedBox(height: 20),
                _buildSidebarItem(Icons.settings_rounded, 'Settings', showFull: showFull, isDark: isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String label, {bool isActive = false, required bool showFull, required bool isDark, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
          decoration: BoxDecoration(
            color: isActive 
                ? (isDark ? Colors.white.withOpacity(0.12) : AppColors.primaryGreen.withOpacity(0.12))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: showFull ? MainAxisAlignment.start : MainAxisAlignment.center,
            children: [
              Icon(
                icon, 
                color: isActive 
                    ? (isDark ? Colors.white : AppColors.primaryGreen) 
                    : (isDark ? Colors.white54 : AppColors.lightTextSecondary), 
                size: 22
              ),
              if (showFull) ...[
                const SizedBox(width: 14),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive 
                        ? (isDark ? Colors.white : AppColors.primaryGreen) 
                        : (isDark ? Colors.white70 : AppColors.lightTextPrimary),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreeting(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back,',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
          ),
        ),
        Text(
          "Supporting local businesses fuels our community.",
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: isDark ? Colors.white54 : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(bool isMobile, bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 4;
        if (constraints.maxWidth < 600) crossAxisCount = 1;
        else if (constraints.maxWidth < 1100) crossAxisCount = 2;
        
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: constraints.maxWidth < 400 ? 1.8 : 2.2,
          children: [
            _buildStatCard('Active Deals', '18', Icons.local_offer_rounded, Colors.purple, '+3', isDark),
            _buildStatCard('Avg Rating', '4.8', Icons.star_rounded, Colors.orange, '+0.2', isDark),
            _buildStatCard('New Reviews', '24', Icons.rate_review_rounded, AppColors.primaryGreen, '+8', isDark),
          ],
        );
      },
    );
  }


  Widget _buildStatCard(String title, String amount, IconData icon, Color color, String trend, bool isDark) {
    final bool isPositive = trend.startsWith('+');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.04) : Colors.black12.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: color.withOpacity(0.1),
                child: Icon(icon, color: color, size: 16),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: (isPositive ? Colors.green : Colors.red).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(trend, style: GoogleFonts.poppins(color: isPositive ? Colors.green : Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const Spacer(),
          Text(amount, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.lightTextPrimary)),
          Text(title, style: GoogleFonts.poppins(fontSize: 12, color: isDark ? Colors.white38 : AppColors.lightTextSecondary)),
        ],
      ),
    );
  }

  Widget _buildMainContentGrid(bool isMobile, bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 1000) {
          return Column(
            children: [
              _buildModernCard('Category Distribution', _buildDonutChart(isDark), isDark),
              const SizedBox(height: 20),
              _buildModernCard('Monthly Reviews', _buildBarChart(isDark), isDark),
              const SizedBox(height: 20),
              _buildModernCard('Favorite Business', _buildFavoriteBusiness(isDark), isDark),
              const SizedBox(height: 20),
              _buildModernCard('Recent Reviews', _buildPastReviews(isDark), isDark),
            ],
          );
        } else {
          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildModernCard('Category Distribution', _buildDonutChart(isDark), isDark),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildModernCard('Monthly Reviews', _buildBarChart(isDark), isDark),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildModernCard('Favorite Business', _buildFavoriteBusiness(isDark), isDark),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildModernCard('Recent Reviews', _buildPastReviews(isDark), isDark),
                  ),
                ],
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildDonutChart(bool isDark) {
    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sectionsSpace: 0,
          centerSpaceRadius: 40,
          sections: [
            PieChartSectionData(color: Colors.blue, value: 40, title: 'Retail', radius: 50, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            PieChartSectionData(color: AppColors.primaryGreen, value: 30, title: 'Food', radius: 55, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            PieChartSectionData(color: Colors.orange, value: 20, title: 'Service', radius: 45, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
            PieChartSectionData(color: Colors.purple, value: 10, title: 'Other', radius: 40, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart(bool isDark) {
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 20,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = ['Jan', 'Feb', 'Mar', 'Apr'];
                  if (value.toInt() >= 0 && value.toInt() < months.length) {
                    return Text(months[value.toInt()], style: TextStyle(color: isDark ? Colors.white38 : Colors.black38, fontSize: 10));
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue, width: 12, borderRadius: BorderRadius.circular(4))]),
            BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: AppColors.primaryGreen, width: 12, borderRadius: BorderRadius.circular(4))]),
            BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: Colors.orange, width: 12, borderRadius: BorderRadius.circular(4))]),
            BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.purple, width: 12, borderRadius: BorderRadius.circular(4))]),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteBusiness(bool isDark) {
    final business = MockData.businesses.firstWhere((b) => b.isFavorite, orElse: () => MockData.businesses.first);
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            business.imageUrl, 
            height: 120, 
            width: double.infinity, 
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 120,
              width: double.infinity,
              color: Colors.grey.withOpacity(0.1),
              child: const Icon(Icons.business_rounded, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(business.name, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.lightTextPrimary)),
                Text(business.category, style: GoogleFonts.poppins(fontSize: 12, color: isDark ? Colors.white38 : AppColors.lightTextSecondary)),
              ],
            ),
            const Icon(Icons.favorite_rounded, color: Colors.redAccent),
          ],
        ),
      ],
    );
  }

  Widget _buildPastReviews(bool isDark) {
    return Column(
      children: [
        _buildReviewItem("Joe's Pizza", "Great service!", 5, isDark),
        const Divider(height: 24),
        _buildReviewItem("Tech Haven", "Fixed my phone fast.", 4, isDark),
        const Divider(height: 24),
        _buildReviewItem("Firestone", "Prices are a bit high.", 3, isDark),
      ],
    );
  }

  Widget _buildReviewItem(String name, String comment, int rating, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : AppColors.lightTextPrimary)),
            Row(children: List.generate(5, (i) => Icon(Icons.star_rounded, size: 14, color: i < rating ? Colors.orange : Colors.grey.withOpacity(0.3)))),
          ],
        ),
        const SizedBox(height: 4),
        Text(comment, style: GoogleFonts.poppins(fontSize: 12, color: isDark ? Colors.white54 : AppColors.lightTextSecondary)),
      ],
    );
  }

  Widget _buildModernCard(String title, Widget content, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.04) : Colors.black12.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.lightTextPrimary)),
              Icon(Icons.more_horiz_rounded, color: isDark ? Colors.white24 : AppColors.lightTextSecondary),
            ],
          ),
          const SizedBox(height: 20),
          content,
        ],
      ),
    );
  }
}
