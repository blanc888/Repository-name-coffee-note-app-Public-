
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/coffee_bean.dart';

class BeansPage extends StatelessWidget {
  const BeansPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<CoffeeBean>('beans');

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => box.add(CoffeeBean(name: "新豆子", stock: 200)),
        child: Icon(Icons.add),
      ),
      body: ListView(
        children: box.values.map((b) =>
          ListTile(title: Text(b.name), subtitle: Text('${b.stock}g'))
        ).toList(),
      ),
    );
  }
}
