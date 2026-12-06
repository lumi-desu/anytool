import 'package:anytool/main.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool useRounded;
  final bool invertText;
  final Brightness invertUI;
  final ValueChanged<bool> onUseRoundedChanged;
  final ValueChanged<bool> onInvertTextChanged;
  final ValueChanged<Color> onColorChanged;
  final ValueChanged<Brightness> onInvertUIChanged;

  const SettingsPage({
    super.key,
    required this.useRounded,
    required this.invertText,
    required this.invertUI,
    required this.onUseRoundedChanged,
    required this.onInvertTextChanged,
    required this.onColorChanged,
    required this.onInvertUIChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _styborder;
  late bool _inverttext;
  late Brightness _invertUI;

  late final TextEditingController _colorText = TextEditingController();
  late FocusNode _colorTextFocus;

  @override
  void initState() {
    super.initState();
    _styborder = widget.useRounded;
    _inverttext = widget.invertText;
    _invertUI = widget.invertUI;

    _colorTextFocus = FocusNode();
    _colorTextFocus.addListener(() {
      if (!_colorTextFocus.hasFocus) {
        // int color = int.parse(_colorText.text);
        String color = _colorText.text;
        setState(() {
          colorTheme = Color(int.parse((color.length == 6 ? 'ff$color' : color), radix: 16));
          widget.onColorChanged(colorTheme);
        });
      }
    });
  }

  @override
  void dispose() {
    _colorText.dispose();
    _colorTextFocus.dispose;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: colorTheme,
        foregroundColor: widget.invertText ? Colors.black : Colors.white,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Use rounded corner'),
            value: _styborder,
            onChanged: (v) {
              setState(() => _styborder = v);
              widget.onUseRoundedChanged(v);
            },
          ),
          SwitchListTile(
            title: const Text('Invert text color'),
            value: _inverttext,
            onChanged: (v) {
              setState(() => _inverttext = v);
              _invertUI = _inverttext ? Brightness.dark : Brightness.light;
              widget.onInvertTextChanged(v);
              widget.onInvertUIChanged(_invertUI);
            },
          ),
          // SwitchListTile(
          //   title: const Text('Invert UI color'),
          //   value: _invertUI,
          //   onChanged: (Brightness) {
          //     setState(() => _invertUI = v);
          //     widget.onInvertUIChanged(_invertUI ? Brightness.light : Brightness.dark;);
          //     _invertUI ? Brightness.light : Brightness.dark;
          //   },
          // ),
          TextField(controller: _colorText, focusNode: _colorTextFocus, decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(0))),
            hintText: 'input custom accent color', iconColor: colorTheme, fillColor: colorTheme)
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            subtitle: const Text('AnyTool — AIO utilities app'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
