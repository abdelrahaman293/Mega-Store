import 'package:flutter/material.dart';

class AccountItemModel {
  final String title;
  final IconData leadingIcon;
  final VoidCallback onTap;

  const AccountItemModel({
    required this.title,
    required this.leadingIcon,
    required this.onTap,
  });
}