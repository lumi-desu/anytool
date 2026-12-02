import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {

  final bool invertText;
  final String title;

  const CounterPage({
    super.key,
    required this.invertText,
    required this.title
    });

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;
  List<int> save = [];

  void _addClick() {
    setState(() {
      count++;
    });
  }

  void _saveClick() {
    setState(() {
      save.add(count);
    });
  }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Row(
        children: [Expanded(
          flex: 1,
          child: ColoredBox(
            color: Colors.grey[700]!,
            child: ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: save.length,
              separatorBuilder: (context, index) => const SizedBox(height: 6),
              itemBuilder: (context, index) {
                return SizedBox(
                  height: 20,
                  child: Center(child: Text('${save[index]}')),
                );
              },
            ),
          ),
        ),
            Expanded(
              flex: 22,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text('$count times', style: TextStyle(color: widget.invertText ? Colors.black : Colors.white)),
                    SizedBox(height: 8),
                    ElevatedButton(onPressed: _addClick, child: Text("+1")),
                    SizedBox(height: 64),
                    ElevatedButton(onPressed: _saveClick, child: Text("save")),
                  ],
                ),
              )
            )
          ],
        ),
    );
  }
}