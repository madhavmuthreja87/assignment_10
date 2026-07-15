import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider4/listprovider.dart';
import 'package:provider4/screen2.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController taskController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer<Listprovider>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,

          title: Text(widget.title),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18),
            child: Column(
              children: [
                TextField(controller: taskController),
                Expanded(
                  child: ListView.builder(
                    itemCount: value.items.length,
                    itemBuilder: (context, index) {
                      return ListTile(title: Text(value.items[index]));
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () {
                context.read<Listprovider>().additems(
                  taskController.text.toString(),
                );
                taskController.text = "";
              },
              tooltip: 'Add task',
              child: const Icon(Icons.add),
            ),
            SizedBox(width: 10),
            FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyHomePage2(title: 'screen2'),
                  ),
                );
              },
              tooltip: 'To screen 2',
              child: const Icon(Icons.arrow_forward_ios_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
