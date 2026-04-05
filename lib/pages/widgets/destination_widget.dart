import 'package:flutter/material.dart';

class DestinationTileWidget extends StatelessWidget {
  const DestinationTileWidget({
    super.key,
    required this.title,
    required this.destination,
    this.icon = Icons.question_mark,
    required this.subtitle,
  });
  final String title;
  final String subtitle;
  final String destination;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.arrow_forward),
      onTap: () => Navigator.pushNamed(context, destination),
    );
  }
}
