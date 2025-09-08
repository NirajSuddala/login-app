#!/bin/bash

# ------------------------------
# SETUP PROJECT STRUCTURE SCRIPT
# ------------------------------
#
# This script creates the base folder structure in the "lib" directory,
# including core folders and files for theme and responsive utilities.
#
# Optionally, if you pass a module name as an argument, it will also scaffold
# the folder structure for that feature/module.
#
# Usage:
#   ./setup_project.sh [ModuleName]
#
# Example:
#   ./setup_project.sh user_profile
#
# ------------------------------

# Create base core directories
echo "📁 Creating core folders..."
mkdir -p lib/core/theme
mkdir -p lib/core/responsive

# Create features folder if it doesn't exist
mkdir -p lib/features

# Create basic theme file with starter content
echo "📝 Creating lib/core/theme/app_theme.dart..."
cat << 'EOF' > lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  /// Returns the light theme configuration.
  static ThemeData lightTheme() {
    return ThemeData(
      primarySwatch: Colors.blue,
      brightness: Brightness.light,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      // Add other light theme configurations (fonts, icon themes, etc.)
    );
  }

  /// Returns the dark theme configuration.
  static ThemeData darkTheme() {
    return ThemeData(
      primarySwatch: Colors.blue,
      brightness: Brightness.dark,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      // Add other dark theme configurations
    );
  }
}
EOF

# Create basic responsive file with starter content
echo "📝 Creating lib/core/responsive/responsive.dart..."
cat << 'EOF' > lib/core/responsive/responsive.dart
import 'package:flutter/material.dart';

class Responsive {
  final BuildContext context;
  Responsive(this.context);

  /// Returns the screen width.
  double get width => MediaQuery.of(context).size.width;

  /// Returns the screen height.
  double get height => MediaQuery.of(context).size.height;

  /// Determines if the device is mobile.
  bool get isMobile => width < 600;

  /// Determines if the device is a tablet.
  bool get isTablet => width >= 600 && width < 1100;

  /// Determines if the device is a desktop.
  bool get isDesktop => width >= 1100;

  /// Returns width as a percentage of the total screen width.
  double wp(double percentage) => width * percentage / 100;

  /// Returns height as a percentage of the total screen height.
  double hp(double percentage) => height * percentage / 100;
}
EOF

# Optional: If a module name is provided, scaffold the module structure.
if [ -n "$1" ]; then
  MODULE_NAME=$1
  echo "📁 Creating module structure for: $MODULE_NAME ..."
  
  # Create the feature base directory
  mkdir -p lib/features/$MODULE_NAME

  # Create Data Layer folders
  mkdir -p lib/features/$MODULE_NAME/data/datasources
  mkdir -p lib/features/$MODULE_NAME/data/models
  mkdir -p lib/features/$MODULE_NAME/data/repositories

  # Create Domain Layer folders
  mkdir -p lib/features/$MODULE_NAME/domain/entities
  mkdir -p lib/features/$MODULE_NAME/domain/repositories
  mkdir -p lib/features/$MODULE_NAME/domain/usecases

  # Create Presentation Layer folders
  mkdir -p lib/features/$MODULE_NAME/presentation/screens
  mkdir -p lib/features/$MODULE_NAME/presentation/widgets
  mkdir -p lib/features/$MODULE_NAME/presentation/bloc
  mkdir -p lib/features/$MODULE_NAME/presentation/provider

  echo "✅ Module '$MODULE_NAME' structure created successfully."
fi

echo "🎉 Project structure created with basic theme and responsive files."