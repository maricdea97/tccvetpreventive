import 'package:flutter/material.dart';
import '../../models/sanitary_alert.dart';

class AlertCard extends StatelessWidget {
  final SanitaryAlert alert;

  const AlertCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.red.shade50,
      child: ListTile(
        leading: const Icon(Icons.warning, color: Colors.red),
        title: Text(alert.title),
        subtitle: Text('${alert.region} • ${alert.issuer}'),
      ),
    );
  }
}
