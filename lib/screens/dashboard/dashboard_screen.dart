import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/app_colors.dart';
import '../../main.dart'; // To access themeNotifier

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
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primaryGreen,
            child: Icon(Icons.person, color: Colors.white, size: 18),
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
      color: isDark ? AppColors.darkSidebar : AppColors.lightSidebar,
      child: Column(
        children: [
          const SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: showFull ? 24 : 16),
            child: Row(
              mainAxisAlignment: showFull ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.account_balance_wallet_rounded, color: AppColors.primaryGreen, size: 24),
                ),
                if (showFull) ...[
                  const SizedBox(width: 12),
                  Text(
                    'Nexus',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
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
                _buildSidebarItem(Icons.account_balance_wallet_outlined, 'Accounts', showFull: showFull, isDark: isDark),
                _buildSidebarItem(Icons.swap_horiz_rounded, 'Transactions', showFull: showFull, isDark: isDark),
                _buildSidebarItem(Icons.pie_chart_outline_rounded, 'Budgets', showFull: showFull, isDark: isDark),
                _buildSidebarItem(Icons.trending_up_rounded, 'Investments', showFull: showFull, isDark: isDark),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Divider(color: isDark ? Colors.white10 : Colors.black12, height: 1),
                ),
                const SizedBox(height: 20),
                _buildSidebarItem(Icons.settings_outlined, 'Settings', showFull: showFull, isDark: isDark),
                _buildSidebarItem(Icons.help_outline_rounded, 'Support', showFull: showFull, isDark: isDark),
              ],
            ),
          ),
          _buildSidebarFooter(showFull, isDark),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String label, {bool isActive = false, required bool showFull, required bool isDark}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryGreen.withOpacity(0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: showFull ? MainAxisAlignment.start : MainAxisAlignment.center,
            children: [
              Icon(
                icon, 
                color: isActive ? AppColors.primaryGreen : (isDark ? Colors.white54 : AppColors.lightTextSecondary), 
                size: 22
              ),
              if (showFull) ...[
                const SizedBox(width: 14),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive ? AppColors.primaryGreen : (isDark ? Colors.white70 : AppColors.lightTextPrimary),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebarFooter(bool showFull, bool isDark) {
    if (!showFull) return const SizedBox(height: 20);
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.03),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium_rounded, color: Colors.amber, size: 20),
              const SizedBox(width: 8),
              Text('Go Premium', style: GoogleFonts.poppins(color: isDark ? Colors.white : AppColors.lightTextPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Text('Unlock analytics & AI', style: GoogleFonts.poppins(color: isDark ? Colors.white38 : AppColors.lightTextSecondary, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildGreeting(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hey Alex,',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
          ),
        ),
        Text(
          "Let's check your financial performance.",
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
          childAspectRatio: 2.2,
          children: [
            _buildStatCard('Total Balance', '\$48,250', Icons.account_balance_wallet_rounded, Colors.blue, '+2.5%', isDark),
            _buildStatCard('Monthly Savings', '\$1,120', Icons.savings_rounded, Colors.purple, '+8.2%', isDark),
            _buildStatCard('Investments', '\$12,400', Icons.trending_up_rounded, AppColors.primaryGreen, '+12%', isDark),
            _buildStatCard('Pending Bills', '\$420', Icons.receipt_long_rounded, Colors.orange, '-5%', isDark),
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
              _buildModernCard('Weekly Spending', _buildSpendingChart(isDark), isDark),
              const SizedBox(height: 20),
              _buildModernCard('Recent Activity', _buildTransactionList(isDark), isDark),
              const SizedBox(height: 20),
              _buildModernCard('My Card', _buildCardPreview(isDark), isDark),
            ],
          );
        } else {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    _buildModernCard('Weekly Spending', _buildSpendingChart(isDark), isDark),
                    const SizedBox(height: 20),
                    _buildModernCard('Recent Activity', _buildTransactionList(isDark), isDark),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _buildModernCard('My Card', _buildCardPreview(isDark), isDark),
                    const SizedBox(height: 20),
                    _buildModernCard('Quick Transfer', _buildQuickTransfers(isDark), isDark),
                  ],
                ),
              ),
            ],
          );
        }
      },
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

  Widget _buildSpendingChart(bool isDark) {
    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(7, (index) {
          final heights = [0.4, 0.7, 0.5, 0.9, 0.6, 0.8, 0.3];
          return Expanded(
            child: Column(
              children: [
                Expanded(
                  child: FractionallySizedBox(
                    heightFactor: heights[index],
                    widthFactor: 0.5,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: index == 3 
                              ? [AppColors.primaryGreen, AppColors.accentGreen] 
                              : [isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05), isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(['M', 'T', 'W', 'T', 'F', 'S', 'S'][index], style: GoogleFonts.poppins(color: isDark ? Colors.white38 : AppColors.lightTextSecondary, fontSize: 11)),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTransactionList(bool isDark) {
    final activity = [
      {'name': 'Adobe Inc.', 'date': 'Today', 'amount': '-\$24.99', 'icon': Icons.design_services_rounded, 'color': Colors.redAccent},
      {'name': 'Salary', 'date': '24 Feb', 'amount': '+\$3,500', 'icon': Icons.payments_rounded, 'color': AppColors.primaryGreen},
      {'name': 'Starbucks', 'date': '23 Feb', 'amount': '-\$8.50', 'icon': Icons.local_cafe_rounded, 'color': Colors.brown},
    ];

    return Column(
      children: activity.map((act) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: (act['color'] as Color).withOpacity(0.1),
              child: Icon(act['icon'] as IconData, color: act['color'] as Color, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(act['name'] as String, style: GoogleFonts.poppins(color: isDark ? Colors.white : AppColors.lightTextPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(act['date'] as String, style: GoogleFonts.poppins(color: isDark ? Colors.white38 : AppColors.lightTextSecondary, fontSize: 11)),
                ],
              ),
            ),
            Text(act['amount'] as String, style: GoogleFonts.poppins(color: (act['amount'] as String).startsWith('+') ? AppColors.primaryGreen : (isDark ? Colors.white : AppColors.lightTextPrimary), fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildCardPreview(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF334155)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.wifi_rounded, color: Colors.white, size: 20),
              Text('Nexus', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 30),
          Text('**** **** **** 8820', style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, letterSpacing: 2)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('ALEX R.', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
              Text('12/26', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickTransfers(bool isDark) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(3, (i) => CircleAvatar(radius: 18, backgroundColor: isDark ? Colors.white10 : Colors.black.withOpacity(0.05), child: Icon(Icons.person, size: 18, color: isDark ? Colors.white54 : AppColors.lightTextSecondary))),
        ),
        const SizedBox(height: 16),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(child: TextField(decoration: InputDecoration(hintText: 'Amount', border: InputBorder.none, hintStyle: GoogleFonts.poppins(fontSize: 13, color: isDark ? Colors.white24 : AppColors.lightTextSecondary.withOpacity(0.5))))),
              Icon(Icons.send_rounded, color: AppColors.primaryGreen, size: 18),
            ],
          ),
        ),
      ],
    );
  }
}
