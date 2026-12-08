import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

class ReadingPalette {
  final String name;
  final String category;
  final Color background;
  final Color text;
  final Color card;
  final Color accent;

  const ReadingPalette({
    required this.name,
    required this.category,
    required this.background,
    required this.text,
    required this.card,
    required this.accent,
  });
}

class AppearanceSettingsScreen extends StatefulWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  State<AppearanceSettingsScreen> createState() =>
      _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  final Color forest = const Color(0xFF34483A);
  final Color cream = const Color(0xFFF8F5EE);

  final List<ReadingPalette> palettes = const [
    ReadingPalette(
      name: 'Classic White',
      category: 'Light',
      background: Color(0xFFFFFFFF),
      text: Color(0xFF252525),
      card: Color(0xFFF5F5F5),
      accent: Color(0xFF87977A),
    ),
    ReadingPalette(
      name: 'Ivory Cream',
      category: 'Light',
      background: Color(0xFFF8F5EE),
      text: Color(0xFF34483A),
      card: Color(0xFFEAE3D5),
      accent: Color(0xFF87977A),
    ),
    ReadingPalette(
      name: 'Sky Light',
      category: 'Light',
      background: Color(0xFFEFF6FC),
      text: Color(0xFF263B50),
      card: Color(0xFFDDEAF5),
      accent: Color(0xFF6386A5),
    ),
    ReadingPalette(
      name: 'Rose Light',
      category: 'Light',
      background: Color(0xFFFFF1F2),
      text: Color(0xFF55383E),
      card: Color(0xFFF5DDE1),
      accent: Color(0xFFB77B88),
    ),
    ReadingPalette(
      name: 'Sage',
      category: 'Soft',
      background: Color(0xFFE8EFE5),
      text: Color(0xFF34483A),
      card: Color(0xFFD8E3D3),
      accent: Color(0xFF87977A),
    ),
    ReadingPalette(
      name: 'Warm Sand',
      category: 'Soft',
      background: Color(0xFFF0E8D9),
      text: Color(0xFF514536),
      card: Color(0xFFE4D8C4),
      accent: Color(0xFFAC9270),
    ),
    ReadingPalette(
      name: 'Lavender Mist',
      category: 'Soft',
      background: Color(0xFFEEEAF7),
      text: Color(0xFF403854),
      card: Color(0xFFDED7ED),
      accent: Color(0xFF9384B5),
    ),
    ReadingPalette(
      name: 'Peach Calm',
      category: 'Soft',
      background: Color(0xFFF9E9DF),
      text: Color(0xFF594237),
      card: Color(0xFFF0D9CB),
      accent: Color(0xFFC58E70),
    ),
    ReadingPalette(
      name: 'Midnight',
      category: 'Dark',
      background: Color(0xFF17191D),
      text: Color(0xFFF2F0EA),
      card: Color(0xFF25282E),
      accent: Color(0xFF9EADBD),
    ),
    ReadingPalette(
      name: 'Forest Night',
      category: 'Dark',
      background: Color(0xFF1D2B24),
      text: Color(0xFFE5EBDD),
      card: Color(0xFF2A3B31),
      accent: Color(0xFF9BAE91),
    ),
    ReadingPalette(
      name: 'Deep Ocean',
      category: 'Dark',
      background: Color(0xFF172638),
      text: Color(0xFFE4EDF5),
      card: Color(0xFF26394D),
      accent: Color(0xFF8DAFCB),
    ),
    ReadingPalette(
      name: 'Coffee Dark',
      category: 'Dark',
      background: Color(0xFF30251F),
      text: Color(0xFFF1E5D8),
      card: Color(0xFF40332B),
      accent: Color(0xFFC3A58B),
    ),
  ];

  final List<String> fontNames = [
    'Lora',
    'Merriweather',
    'Playfair Display',
    'Roboto',
  ];

  String selectedTheme = 'Ivory Cream';
  String selectedFont = 'Lora';

  double fontSize = 16;
  double fontThickness = 400;
  double paragraphSpacing = 12;

  bool justifyText = false;
  bool settingsLoading = true;

  ReadingPalette get currentPalette =>
      palettes.firstWhere((p) => p.name == selectedTheme);

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      selectedTheme = prefs.getString('appearance_theme') ?? 'Ivory Cream';

      selectedFont = prefs.getString('appearance_font') ?? 'Lora';

      fontSize = prefs.getDouble('appearance_font_size') ?? 16;

      fontThickness = prefs.getDouble('appearance_font_weight') ?? 400;

      paragraphSpacing = prefs.getDouble('appearance_spacing') ?? 12;

      justifyText = prefs.getBool('appearance_justify') ?? false;

      settingsLoading = false;
    });
  }

  FontWeight get selectedFontWeight {
    if (fontThickness <= 300) return FontWeight.w300;
    if (fontThickness <= 400) return FontWeight.w400;
    if (fontThickness <= 500) return FontWeight.w500;
    if (fontThickness <= 600) return FontWeight.w600;
    return FontWeight.w700;
  }

  TextStyle get previewStyle {
    final base = TextStyle(
      fontSize: fontSize,
      fontWeight: selectedFontWeight,
      height: 1.6,
      color: currentPalette.text,
    );

    switch (selectedFont) {
      case 'Lora':
        return GoogleFonts.lora(textStyle: base);
      case 'Merriweather':
        return GoogleFonts.merriweather(textStyle: base);
      case 'Playfair Display':
        return GoogleFonts.playfairDisplay(textStyle: base);
      default:
        return GoogleFonts.roboto(textStyle: base);
    }
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          color: forest,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // SQUARE THEME SELECTOR
  Widget themeRow(String category) {
    final options = palettes.where((p) => p.category == category).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 12),
          child: Text(
            category,
            style: TextStyle(
              color: forest,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Row(
          children: options.map((palette) {
            final selected = selectedTheme == palette.name;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTheme = palette.name;
                  });
                },
                child: Container(
                  height: 53,
                  margin: const EdgeInsets.only(right: 9),
                  decoration: BoxDecoration(
                    color: palette.background,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: selected ? forest : Colors.grey.shade300,
                      width: selected ? 2.5 : 1,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 23,
                        height: 23,
                        decoration: BoxDecoration(
                          color: palette.text,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      if (selected)
                        Icon(
                          Icons.check_circle,
                          color: palette.accent,
                          size: 19,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget fontOption(String font) {
    final selected = selectedFont == font;

    TextStyle style;

    switch (font) {
      case 'Lora':
        style = GoogleFonts.lora();
        break;
      case 'Merriweather':
        style = GoogleFonts.merriweather();
        break;
      case 'Playfair Display':
        style = GoogleFonts.playfairDisplay();
        break;
      default:
        style = GoogleFonts.roboto();
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFont = font;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE8EFE5) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? forest : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                font,
                style: style.copyWith(
                  color: forest,
                  fontSize: 16,
                ),
              ),
            ),
            if (selected) Icon(Icons.check_circle, color: forest),
          ],
        ),
      ),
    );
  }

  Widget previewBox(String heading) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: currentPalette.background,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: TextStyle(
              color: currentPalette.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'For God so loved the world, that he gave his only begotten Son.',
            textAlign: justifyText ? TextAlign.justify : TextAlign.left,
            style: previewStyle,
          ),
        ],
      ),
    );
  }

  // SAVE ALL SETTINGS ONLY WHEN BUTTON IS PRESSED
  Future<void> saveChanges() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('appearance_theme', selectedTheme);
    await prefs.setString('appearance_font', selectedFont);
    await prefs.setDouble('appearance_font_size', fontSize);
    await prefs.setDouble('appearance_font_weight', fontThickness);
    await prefs.setDouble('appearance_spacing', paragraphSpacing);
    await prefs.setBool('appearance_justify', justifyText);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reading appearance saved successfully!'),
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    if (settingsLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        title: Text(
          'Appearance',
          style: TextStyle(
            color: forest,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: forest),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
        children: [
          sectionTitle('Reading Theme'),

          const Text(
            'Choose your comfortable reading atmosphere.',
            style: TextStyle(color: Colors.grey),
          ),

          themeRow('Light'),
          themeRow('Soft'),
          themeRow('Dark'),

          sectionTitle('Font Style'),

          ...fontNames.map(fontOption),

          // FIRST LIVE PREVIEW
          sectionTitle('Font Preview'),
          previewBox('John 3:16'),

          sectionTitle('Font Size'),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Text size'),
              Text('${fontSize.round()} px'),
            ],
          ),

          Slider(
            value: fontSize,
            min: 12,
            max: 30,
            divisions: 18,
            activeColor: forest,
            onChanged: (value) {
              setState(() {
                fontSize = value;
              });
            },
          ),

          sectionTitle('Font Thickness'),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Font weight'),
              Text(fontThickness.round().toString()),
            ],
          ),

          Slider(
            value: fontThickness,
            min: 300,
            max: 700,
            divisions: 4,
            activeColor: forest,
            onChanged: (value) {
              setState(() {
                fontThickness = value;
              });
            },
          ),

          sectionTitle('Text Alignment'),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Justify Bible Text'),
            subtitle: const Text('Align text evenly on both sides.'),
            value: justifyText,
            activeColor: forest,
            onChanged: (value) {
              setState(() {
                justifyText = value;
              });
            },
          ),

          sectionTitle('Paragraph Spacing'),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Verse separation'),
              Text('${paragraphSpacing.round()}'),
            ],
          ),

          Slider(
            value: paragraphSpacing,
            min: 0,
            max: 30,
            divisions: 30,
            activeColor: forest,
            onChanged: (value) {
              setState(() {
                paragraphSpacing = value;
              });
            },
          ),

          sectionTitle('Final Reading Preview'),
          previewBox('John 3:16'),

          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 15),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: saveChanges,
              style: ElevatedButton.styleFrom(
                backgroundColor: forest,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'SAVE CHANGES',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
