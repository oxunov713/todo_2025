import 'package:flutter/material.dart';
import '../styles/app_colors.dart';

Color getFolderColor(String colorName) {
  switch (colorName.toLowerCase()) {
    case 'red':
      return Colors.red;
    case 'green':
      return Colors.green;
    case 'blue':
      return Colors.blue;
    case 'orange':
      return Colors.orange;
    case 'purple':
      return Colors.purple;
    default:
      return AppColors.folderColors.first;
  }
}