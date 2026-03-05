import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryGreen = Color(0xFF10B981); // Modern Emerald Green
  static const Color accentGreen = Color(0xFF059669); 

  // Dark Mode colors
  static const Color darkBackground = Color(0xFF0F172A); 
  static const Color darkSurface = Color(0xFF1E293B);   
  static const Color darkSidebar = Color(0xFF111827);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  // Light Mode colors
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightSidebar = Colors.white;
  static const Color lightTextPrimary = Color(0xFF1E293B);
  static const Color lightTextSecondary = Color(0xFF64748B);

  // Constants that don't change
  static const Color dashboardCard = Color(0xFF1E293B); // Kept for legacy compatibility if needed
  static const Color darkGreen = Color(0xFF111827); // Used for sidebar background in dark mode

  // Utility colors
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
}
