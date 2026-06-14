import 'dart:ui';

class ProfileItemSection {
  final String iconUrl;
  final String title;
  final VoidCallback actionTap;

  ProfileItemSection({required this.iconUrl, required this.title, required this.actionTap});
}
