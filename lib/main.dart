import 'package:anytool/page/counter.dart';
import 'package:anytool/page/ratiocal.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'page/setting.dart';

const Color colorBGDark = Color(0xFF444444);
const Color colorBGLight = Color(0xFFF5F5F5);
Color colorTheme = Color.fromARGB(255, 239, 69, 69);
const Color colorFGLight = Colors.black;
const Color colorFGDark = Colors.white;


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AnyTool',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: colorTheme, brightness: Brightness.light),
        scaffoldBackgroundColor: colorBGLight,
        appBarTheme: AppBarTheme(backgroundColor: colorTheme,),
        floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: colorTheme),
        textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: colorTheme, brightness: Brightness.dark),
        scaffoldBackgroundColor: colorBGDark,
        appBarTheme: AppBarTheme(backgroundColor: colorTheme),
        primaryColor: colorTheme,
        floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: colorTheme, foregroundColor: Colors.white),
        textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
      ),
      themeMode: ThemeMode.system,
      home: const MyHomePage(title: 'Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {  
  bool _styborder = false;
  bool _inverttext = false;
  Brightness _invertUI = Brightness.dark;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        shape: _styborder
            ? const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(topRight: Radius.circular(16), bottomRight: Radius.circular(16)),
              )
            : const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(topRight: Radius.circular(0), bottomRight: Radius.circular(0)),
              ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                curve: Easing.standard,
                decoration: BoxDecoration(color: colorTheme),
                child: Text('AnyTool', style: TextStyle(fontSize: 24)),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SettingsPage(
                        useRounded: _styborder,
                        invertText: _inverttext,
                        invertUI: _invertUI,
                        onUseRoundedChanged: (v) => setState(() => _styborder = v),
                        onInvertTextChanged: (v) => setState(() => _inverttext = v),
                        onColorChanged: (v) => setState(() => colorTheme = v),
                        onInvertUIChanged: (brightness) => setState(() => _invertUI = brightness),
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.format_paint),
                title: const Text('Placeholder'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Tool3(title: 'fav tools list maybe?', invertText: _inverttext)));
                },
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        //backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(widget.title),
        backgroundColor: colorTheme,
      ),
      body: Padding(
        padding: const EdgeInsetsGeometry.all(8),
        child: GridView.count(
          //mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSpacing: 8,
          crossAxisCount: 8,
          crossAxisSpacing: 16,
          //children: <Widget>[
            //(
              children: [
                //SizedBox(width: 10, height: 10, child:
                RawMaterialButton(child: const Icon(Icons.numbers), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Tool1(title: 'Yes or No', invertText: _inverttext)),);
                }),//),
                //SizedBox(width: 10, height: 10, child:
                RawMaterialButton(child: const Icon(Icons.numbers), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Tool2(title: 'Random Number Gen', invertText: _inverttext)));
                }),//),
                //SizedBox(width: 10, height: 10, child:
                RawMaterialButton(child: const Icon(Icons.rectangle_outlined), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Tool3(title: 'Whiteboard', invertText: _inverttext)));
                }),
                //)
                RawMaterialButton(child: const Icon(Icons.data_usage), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => RatioCalPage(title: 'RatioCal', invertText: _inverttext)));
                }),
                RawMaterialButton(child: const Icon(Icons.format_list_numbered), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CounterPage(title: 'Counter', invertText: _inverttext)));
                }),
                // RawMaterialButton(child: const Icon(Icons.navigate_next), onPressed: () {
                // Navigator.push(context, MaterialPageRoute(builder: (context) => MapPage()));
                // }),
              ],
            //),
          //],
        ),
      ),
      
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

class Tool1 extends StatefulWidget {
  const Tool1({super.key, required this.title, required this.invertText});

  final String title;
  final bool invertText;

  @override
  State<Tool1> createState() => _Tool1();
}

class _Tool1 extends State<Tool1> with TickerProviderStateMixin {
  int _randomn = 0;
  final Random random = Random();
  double feedback = 0;
  Color textanim = Colors.black;

  late final AnimationController _controller = AnimationController(duration: const Duration(milliseconds: 100), vsync: this);
  late final Animation<double> _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void generateRamdomNumber() async {
    setState(() {
      _randomn = random.nextInt(2);

      feedback = 20;
      textanim = Colors.red;
    });

    await _controller.forward();
    await _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorTheme,
        foregroundColor: widget.invertText ? Colors.black : Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Your chioce is:', style: TextStyle(color: widget.invertText ? Colors.black : Colors.white)),
            ScaleTransition(scale: Tween<double>(begin: 1.0, end: 1.7).animate(_animation), child: Text('$_randomn', style: TextStyle(color: widget.invertText ? textanim : Colors.white, fontSize: 50)),),
            ElevatedButton(onPressed: generateRamdomNumber , child:  const Text('Get choice')),
          ],
        ),
      ),
      
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

class Tool2 extends StatefulWidget {
  const Tool2({super.key, required this.title, required this.invertText});

  final String title;
  final bool invertText;

  @override
  State<Tool2> createState() => _Tool2();
}

class _Tool2 extends State<Tool2> with TickerProviderStateMixin {
  int _randomn = 0;
  final Random random = Random();
  double feedback = 0;
  Color textanim = Colors.black;

  late final AnimationController _controller = AnimationController(duration: const Duration(milliseconds: 100), vsync: this);
  late final Animation<double> _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void generateRamdomNumber() async {
    setState(() {
      _randomn = random.nextInt(100);

      feedback = 20;
      textanim = Colors.red;
    });

    await _controller.forward();
    await _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorTheme,
        foregroundColor: widget.invertText ? Colors.black : Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Your random number is:', style: TextStyle(color: widget.invertText ? Colors.black : Colors.white)),
            ScaleTransition(scale: Tween<double>(begin: 1.0, end: 1.7).animate(_animation), child: Text('$_randomn', style: TextStyle(color: widget.invertText ? textanim : Colors.white, fontSize: 50)),),
            ElevatedButton(onPressed: generateRamdomNumber, child:  const Text('Get random number')),
          ],
        ),
      ),
      
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

class Tool3 extends StatefulWidget {
  const Tool3({super.key, required this.title, required this.invertText});

  final String title;
  final bool invertText;

  @override
  State<Tool3> createState() => _Tool3();
}

class _Tool3 extends State<Tool3> {

  // store position with its paint properties; null offset marks stroke break
  final List<DrawPoint> points = [];
  bool showTools = false;
  Color selectedColor = Colors.white;
  double strokeWidth = 4.0;
  String mode = 'line'; // 'line' or 'dot'
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorTheme,
        foregroundColor: widget.invertText ? Colors.black : Colors.white,
      ),
      body: Stack(
        children: [
          // drawing area
          Positioned.fill(
            child: GestureDetector(
              onPanStart: (details) {
                setState(() {
                  points.add(DrawPoint(details.localPosition, selectedColor, strokeWidth));
                });
              },
              onPanUpdate: (details) {
                setState(() {
                  points.add(DrawPoint(details.localPosition, selectedColor, strokeWidth));
                });
              },
              onPanEnd: (details) {
                setState(() {
                  points.add(DrawPoint(null, selectedColor, strokeWidth)); // stroke break
                });
              },
              child: CustomPaint(
                painter: DrawingPainter(points, mode),
                size: Size.infinite,
              ),
            ),
          ),

          // toolbox FAB (bottom-right)
          Positioned(
            right: 16,
            bottom: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showTools) ...[
                  // color buttons
                  FloatingActionButton.small(
                    heroTag: 'color_red',
                    // foregroundColor: theme,
                    backgroundColor: Colors.red,
                    onPressed: () => setState(() => selectedColor = Colors.red),
                  ),
                  const SizedBox(height: 8),
                  FloatingActionButton.small(
                    heroTag: 'color_white',
                    backgroundColor: Colors.white,
                    onPressed: () => setState(() => selectedColor = Colors.white),
                  ),
                  const SizedBox(height: 8),
                  // toggle shape/mode
                  FloatingActionButton.small(
                    heroTag: 'mode',
                    onPressed: () => setState(() => mode = (mode == 'line') ? 'dot' : 'line'),
                    //backgroundColor: Colors.grey[200],
                    child: Icon(mode == 'line' ? Icons.brush : Icons.circle),
                  ),
                  const SizedBox(height: 8),
                  // clear
                  FloatingActionButton.small(
                    heroTag: 'clear',
                    onPressed: () => setState(() => points.clear()),
                    child: const Icon(Icons.clear),
                  ),
                  const SizedBox(height: 8),

                  FloatingActionButton.small(
                    heroTag: 'undo',
                    onPressed: () => setState(() => points.removeAt(points.length)),
                    child: const Icon(Icons.undo),
                  ),
                  const SizedBox(height: 8),
                ],
                FloatingActionButton(
                  heroTag: 'toolbox',
                  child: const Icon(Icons.build),
                  onPressed: () => setState(() => showTools = !showTools),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// small helper class to keep per-point paint info and stroke separators
class DrawPoint {
  final Offset? offset;
  final Color color;
  final double strokeWidth;
  DrawPoint(this.offset, this.color, this.strokeWidth);
}

class DrawingPainter extends CustomPainter {
  final List<DrawPoint> points;
  final String mode; // 'line' or 'dot'
  DrawingPainter(this.points, this.mode);
  
  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < points.length; i++) {
      final p = points[i];
      if (p.offset == null) continue;

      final paint = Paint()
        ..color = p.color
        ..strokeCap = StrokeCap.round
        ..strokeWidth = p.strokeWidth
        ..style = PaintingStyle.stroke;

      if (mode == 'line') {
        // draw continuous lines between non-null neighbors
        if (i < points.length - 1 && points[i + 1].offset != null) {
          canvas.drawLine(p.offset!, points[i + 1].offset!, paint);
        } else {
          // isolated point: draw a small dot
          canvas.drawCircle(p.offset!, p.strokeWidth / 2, paint..style = PaintingStyle.fill);
        }
      } else {
        // 'dot' mode: stamp circles at each point
        final fillPaint = Paint()..color = p.color;
        canvas.drawCircle(p.offset!, p.strokeWidth, fillPaint);
      }
    }
  }

  @override
  bool shouldRepaint(DrawingPainter oldDelegate) => true;
}
