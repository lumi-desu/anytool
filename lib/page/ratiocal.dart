import 'package:flutter/material.dart';
import 'dart:async';

class RatioCalPage extends StatefulWidget {

  final bool invertText;
  final String title;

  const RatioCalPage({
    super.key,
    required this.invertText,
    required this.title
    });

  @override
  State<RatioCalPage> createState() => _RatioCalPageState();
}

class _RatioCalPageState extends State<RatioCalPage> {
  double inserthere = 0;
  late final TextEditingController _textR1 = TextEditingController();
  late final TextEditingController _textR2 = TextEditingController();
  late final TextEditingController _textW = TextEditingController();
  late final TextEditingController _textH = TextEditingController();

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 1), (timer) {
      _calTimer();
    });
  }

  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   _textr1.dispose();
  //   _textr2.dispose();
  //   _textw.dispose();
  //   super.dispose();
  // }

  void _calTimer() {
    int? numR1 = int.tryParse(_textR1.text);
    int? numR2 = int.tryParse(_textR2.text);
    int? numW = int.tryParse(_textW.text);
    // bool _isBGVisible;

    if (numW != null && numR1 != null && numR1 != 0) {
      double result = numW / numR1;

      if (numR2 != null) {
        setState(() {
          _textH.text = (result * numR2).toString();
        });
      }
    } else {
      setState(() {
        _textH.text = "Yaaaaaaah";
      });
    }
  }

  void _addClick() {
    setState(() {
      inserthere++;
    });
  }

  void _saveClick() {
    setState(() {
      // save.add(count);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.directional(start: 200, end: 200),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(controller: _textR1, decoration: const InputDecoration(labelText: "Ratio 1")),
                  TextField(controller: _textW, decoration: const InputDecoration(labelText: "Width"),),
                ]
              ),
            ),
            Expanded(
              flex: 1,
              // child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Text('$inserthere', style: TextStyle(color: widget.invertText ? Colors.black : Colors.white)),
                  // SizedBox(height: 8),
                  // ElevatedButton(onPressed: _addClick, child: Text("+1")),
                  // SizedBox(height: 64),
                  TextField(controller: _textR2, decoration: const InputDecoration(labelText: "Ratio 2")),
                  TextField(controller: _textH, decoration: const InputDecoration(labelText: "Height"), readOnly: true,),
                  const Text("Coming Soon: add ratio and size preview + IRL object ref"),
                ],
              ),
            )
          ],
        ),
      )
    );
  }
}