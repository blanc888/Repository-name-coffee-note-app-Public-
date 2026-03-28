
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/brew_record.dart';

class RecordPage extends StatelessWidget {
  const RecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<BrewRecord>('records');
    final list = box.values.toList();

    return ListView(
      children: list.map((r) => ListTile(
        title: Text(r.beanName),
        subtitle: Text('${r.coffeeAmount}g ${r.waterTemp}℃'),
        trailing: Text('${r.score}'),
      )).toList(),
    );
  }
}
