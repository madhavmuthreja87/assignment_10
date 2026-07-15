import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider4/listprovider.dart';

class MyHomePage2 extends StatefulWidget {
  const MyHomePage2({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage2> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage2> {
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
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: value.items.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(value.items[index]),
                      trailing: GestureDetector(
                        onTap: () {
                          context.read<Listprovider>().removeitems(index);
                        },

                        child: Icon(Icons.delete, color: Colors.red),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
