import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> items = [];
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      items = prefs.getStringList('items') ?? [];
    });
  }

  void saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('items', items);
  }

  void addItem() {
    setState(() {
      items.add(controller.text);
      controller.clear();
      saveData();
    });
  }

  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
      saveData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('CRUD Local Storage')),
      body: Column(
        children: [
          TextField(controller: controller),
          ElevatedButton(onPressed: addItem, child: Text('Tambah')),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(items[index]),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => deleteItem(index),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
