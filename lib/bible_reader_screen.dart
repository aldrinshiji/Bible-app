import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'appearance_settings_screen.dart';

class BibleReaderScreen extends StatefulWidget {
  const BibleReaderScreen({super.key});

  @override
  State<BibleReaderScreen> createState() => _BibleReaderScreenState();
}

class _BibleReaderScreenState extends State<BibleReaderScreen> {
  final Color forest = const Color(0xFF34483A);
  final Color cream = const Color(0xFFF8F5EE);
  final Color sage = const Color(0xFF87977A);
  final Color beige = const Color(0xFFEAE3D5);
  final Color brown = const Color(0xFF92765B);

  String selectedTestament = 'Old Testament';
  String selectedBook = 'Genesis';
  int selectedChapter = 1;

  bool showChapters = false;
  bool showReader = false;

  Set<String> bookmarkedVerses = {};
  Set<String> highlightedVerses = {};
  String selectedTranslation = 'English';
  Map<String, String> verseNotes = {};
  Map<String, dynamic> bibleData = {};
  bool bibleLoading = true;

  final Map<String, String> bookIds = {
    'Genesis': 'GEN',
    'Exodus': 'EXO',
    'Leviticus': 'LEV',
    'Numbers': 'NUM',
    'Deuteronomy': 'DEU',
    'Joshua': 'JOS',
    'Judges': 'JDG',
    'Ruth': 'RUT',
    '1 Samuel': '1SA',
    '2 Samuel': '2SA',
    '1 Kings': '1KI',
    '2 Kings': '2KI',
    '1 Chronicles': '1CH',
    '2 Chronicles': '2CH',
    'Ezra': 'EZR',
    'Nehemiah': 'NEH',
    'Esther': 'EST',
    'Job': 'JOB',
    'Psalms': 'PSA',
    'Proverbs': 'PRO',
    'Ecclesiastes': 'ECC',
    'Song of Solomon': 'SNG',
    'Isaiah': 'ISA',
    'Jeremiah': 'JER',
    'Lamentations': 'LAM',
    'Ezekiel': 'EZK',
    'Daniel': 'DAN',
    'Hosea': 'HOS',
    'Joel': 'JOL',
    'Amos': 'AMO',
    'Obadiah': 'OBA',
    'Jonah': 'JON',
    'Micah': 'MIC',
    'Nahum': 'NAM',
    'Habakkuk': 'HAB',
    'Zephaniah': 'ZEP',
    'Haggai': 'HAG',
    'Zechariah': 'ZEC',
    'Malachi': 'MAL',
    'Matthew': 'MAT',
    'Mark': 'MRK',
    'Luke': 'LUK',
    'John': 'JHN',
    'Acts': 'ACT',
    'Romans': 'ROM',
    '1 Corinthians': '1CO',
    '2 Corinthians': '2CO',
    'Galatians': 'GAL',
    'Ephesians': 'EPH',
    'Philippians': 'PHP',
    'Colossians': 'COL',
    '1 Thessalonians': '1TH',
    '2 Thessalonians': '2TH',
    '1 Timothy': '1TI',
    '2 Timothy': '2TI',
    'Titus': 'TIT',
    'Philemon': 'PHM',
    'Hebrews': 'HEB',
    'James': 'JAS',
    '1 Peter': '1PE',
    '2 Peter': '2PE',
    '1 John': '1JN',
    '2 John': '2JN',
    '3 John': '3JN',
    'Jude': 'JUD',
    'Revelation': 'REV',
  };
  Future<void> loadBibleData() async {
    try {
      final jsonString = await rootBundle.loadString('assets/bible/kjv.json');

      final decodedData = jsonDecode(jsonString);

      if (!mounted) return;

      setState(() {
        bibleData = Map<String, dynamic>.from(decodedData);
        bibleLoading = false;
      });

      debugPrint('KJV Bible loaded: ${bibleData.length} books');
    } catch (e) {
      debugPrint('Error loading KJV Bible: $e');

      if (!mounted) return;

      setState(() {
        bibleLoading = false;
      });
    }
  }

  Future<void> openAppearanceSettings() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AppearanceSettingsScreen(),
      ),
    );

    if (!mounted) return;

    await loadAppearanceSettings();
  }

  String appearanceTheme = 'Ivory Cream';
  String appearanceFont = 'Lora';

  double appearanceFontSize = 16;
  double appearanceFontWeight = 400;
  double appearanceSpacing = 12;

  bool appearanceJustify = false;
  String? selectedVerseReference;
  String? selectedVerseText;

  Color get readerBackground {
    return appearancePalette.background;
  }

  Color get readerText {
    return appearancePalette.text;
  }

  Color get readerCard {
    return appearancePalette.card;
  }

  Color get readerAccent {
    return appearancePalette.accent;
  }

  ReadingPalette get appearancePalette {
    const palettes = [
      // LIGHT
      ReadingPalette(
        name: 'Classic White',
        category: 'Light',
        background: Color(0xFFFFF8F6),
        text: Color(0xFF493B3B),
        card: Color(0xFFF7E9E8),
        accent: Color(0xFFC98E9C),
      ),
      ReadingPalette(
        name: 'Ivory Cream',
        category: 'Light',
        background: Color(0xFFFFF9F2),
        text: Color(0xFF493B32),
        card: Color(0xFFF0E1D8),
        accent: Color(0xFF9B7965),
      ),
      ReadingPalette(
        name: 'Sky Light',
        category: 'Light',
        background: Color(0xFFF5F8FA),
        text: Color(0xFF354653),
        card: Color(0xFFE2EBF0),
        accent: Color(0xFF7899AD),
      ),
      ReadingPalette(
        name: 'Rose Light',
        category: 'Light',
        background: Color(0xFFFFF3F4),
        text: Color(0xFF563C42),
        card: Color(0xFFF2DDE1),
        accent: Color(0xFFB77B8A),
      ),

      // SOFT
      ReadingPalette(
        name: 'Sage',
        category: 'Soft',
        background: Color(0xFFF0E8E2),
        text: Color(0xFF493C35),
        card: Color(0xFFE3D5CC),
        accent: Color(0xFF9B8273),
      ),
      ReadingPalette(
        name: 'Warm Sand',
        category: 'Soft',
        background: Color(0xFFEEDFD4),
        text: Color(0xFF4D3B32),
        card: Color(0xFFDFCCBE),
        accent: Color(0xFF9C7862),
      ),
      ReadingPalette(
        name: 'Lavender Mist',
        category: 'Soft',
        background: Color(0xFFF0E9EF),
        text: Color(0xFF493C49),
        card: Color(0xFFE2D6E2),
        accent: Color(0xFF99829B),
      ),
      ReadingPalette(
        name: 'Peach Calm',
        category: 'Soft',
        background: Color(0xFFF2E1D8),
        text: Color(0xFF4D3B32),
        card: Color(0xFFE6CEC1),
        accent: Color(0xFFB8876D),
      ),

      // DARK
      ReadingPalette(
        name: 'Midnight',
        category: 'Dark',
        background: Color(0xFF17110F),
        text: Color(0xFFF3E8E1),
        card: Color(0xFF30231F),
        accent: Color(0xFFC69A8A),
      ),
      ReadingPalette(
        name: 'Forest Night',
        category: 'Dark',
        background: Color(0xFF1D211D),
        text: Color(0xFFE9E9DF),
        card: Color(0xFF30382F),
        accent: Color(0xFFA5B39A),
      ),
      ReadingPalette(
        name: 'Deep Ocean',
        category: 'Dark',
        background: Color(0xFF17212A),
        text: Color(0xFFE6EDF2),
        card: Color(0xFF283744),
        accent: Color(0xFF91B0C5),
      ),
      ReadingPalette(
        name: 'Coffee Dark',
        category: 'Dark',
        background: Color(0xFF241914),
        text: Color(0xFFF1E4D9),
        card: Color(0xFF392820),
        accent: Color(0xFFC49B7E),
      ),
    ];

    return palettes.firstWhere(
      (p) => p.name == appearanceTheme,
      orElse: () => palettes[1],
    );
  }

  FontWeight get readerFontWeight {
    if (appearanceFontWeight <= 300) return FontWeight.w300;
    if (appearanceFontWeight <= 400) return FontWeight.w400;
    if (appearanceFontWeight <= 500) return FontWeight.w500;
    if (appearanceFontWeight <= 600) return FontWeight.w600;
    return FontWeight.w700;
  }

  TextStyle get readerVerseStyle {
    final base = TextStyle(
      color: readerText,
      fontSize: appearanceFontSize,
      fontWeight: readerFontWeight,
      height: 1.6,
    );

    switch (appearanceFont) {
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

  Future<void> loadAppearanceSettings() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      appearanceTheme = prefs.getString('appearance_theme') ?? 'Ivory Cream';

      appearanceFont = prefs.getString('appearance_font') ?? 'Lora';

      appearanceFontSize = prefs.getDouble('appearance_font_size') ?? 16;

      appearanceFontWeight = prefs.getDouble('appearance_font_weight') ?? 400;

      appearanceSpacing = prefs.getDouble('appearance_spacing') ?? 12;

      appearanceJustify = prefs.getBool('appearance_justify') ?? false;
    });
  }

  final ScrollController _readerScrollController = ScrollController();

  double _readerCollapseProgress = 0.0;

  void _handleReaderScroll() {
    if (!_readerScrollController.hasClients) return;

    final progress = (_readerScrollController.offset / 150).clamp(0.0, 1.0);

    if ((_readerCollapseProgress - progress).abs() > 0.01) {
      setState(() {
        _readerCollapseProgress = progress;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    loadBookmarks();
    loadBibleData();
    loadAppearanceSettings();

    _readerScrollController.addListener(_handleReaderScroll);
  }

  @override
  void dispose() {
    _readerScrollController.removeListener(_handleReaderScroll);
    _readerScrollController.dispose();
    super.dispose();
  }

  // SAVE PERSONAL NOTE
  Future<void> saveNote(String reference, String note) async {
    final prefs = await SharedPreferences.getInstance();
    final updatedNotes = Map<String, String>.from(verseNotes);

    if (note.trim().isEmpty) {
      updatedNotes.remove(reference);
    } else {
      updatedNotes[reference] = note.trim();
    }

    await prefs.setString('verseNotes', jsonEncode(updatedNotes));

    if (!mounted) return;

    setState(() {
      verseNotes = updatedNotes;
    });
  }

  // Load saved bookmarks
  Future<void> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      bookmarkedVerses =
          (prefs.getStringList('bookmarkedVerses') ?? []).toSet();

      highlightedVerses =
          (prefs.getStringList('highlightedVerses') ?? []).toSet();
      final savedNotes = prefs.getString('verseNotes');

      if (savedNotes != null) {
        verseNotes = Map<String, String>.from(
          jsonDecode(savedNotes),
        );
      }
    });
  }

  // Add or remove bookmark
  Future<void> toggleBookmark(String reference) async {
    final prefs = await SharedPreferences.getInstance();

    final updatedBookmarks = Set<String>.from(bookmarkedVerses);

    if (updatedBookmarks.contains(reference)) {
      updatedBookmarks.remove(reference);
    } else {
      updatedBookmarks.add(reference);
    }

    await prefs.setStringList(
      'bookmarkedVerses',
      updatedBookmarks.toList(),
    );

    if (!mounted) return;

    setState(() {
      bookmarkedVerses = updatedBookmarks;
    });
  }

  Future<void> toggleHighlight(String reference) async {
    final prefs = await SharedPreferences.getInstance();

    final updatedHighlights = Set<String>.from(highlightedVerses);

    if (updatedHighlights.contains(reference)) {
      updatedHighlights.remove(reference);
    } else {
      updatedHighlights.add(reference);
    }

    await prefs.setStringList(
      'highlightedVerses',
      updatedHighlights.toList(),
    );

    if (!mounted) return;

    setState(() {
      highlightedVerses = updatedHighlights;
    });
  }

  // Old Testament books
  final List<String> oldTestament = [
    'Genesis',
    'Exodus',
    'Leviticus',
    'Numbers',
    'Deuteronomy',
    'Joshua',
    'Judges',
    'Ruth',
    '1 Samuel',
    '2 Samuel',
    '1 Kings',
    '2 Kings',
    '1 Chronicles',
    '2 Chronicles',
    'Ezra',
    'Nehemiah',
    'Esther',
    'Job',
    'Psalms',
    'Proverbs',
    'Ecclesiastes',
    'Song of Solomon',
    'Isaiah',
    'Jeremiah',
    'Lamentations',
    'Ezekiel',
    'Daniel',
    'Hosea',
    'Joel',
    'Amos',
    'Obadiah',
    'Jonah',
    'Micah',
    'Nahum',
    'Habakkuk',
    'Zephaniah',
    'Haggai',
    'Zechariah',
    'Malachi'
  ];

  // New Testament books
  final List<String> newTestament = [
    'Matthew',
    'Mark',
    'Luke',
    'John',
    'Acts',
    'Romans',
    '1 Corinthians',
    '2 Corinthians',
    'Galatians',
    'Ephesians',
    'Philippians',
    'Colossians',
    '1 Thessalonians',
    '2 Thessalonians',
    '1 Timothy',
    '2 Timothy',
    'Titus',
    'Philemon',
    'Hebrews',
    'James',
    '1 Peter',
    '2 Peter',
    '1 John',
    '2 John',
    '3 John',
    'Jude',
    'Revelation'
  ];

  // Chapter counts
  final Map<String, int> chapterCounts = {
    'Genesis': 50,
    'Exodus': 40,
    'Leviticus': 27,
    'Numbers': 36,
    'Deuteronomy': 34,
    'Joshua': 24,
    'Judges': 21,
    'Ruth': 4,
    '1 Samuel': 31,
    '2 Samuel': 24,
    '1 Kings': 22,
    '2 Kings': 25,
    '1 Chronicles': 29,
    '2 Chronicles': 36,
    'Ezra': 10,
    'Nehemiah': 13,
    'Esther': 10,
    'Job': 42,
    'Psalms': 150,
    'Proverbs': 31,
    'Ecclesiastes': 12,
    'Song of Solomon': 8,
    'Isaiah': 66,
    'Jeremiah': 52,
    'Lamentations': 5,
    'Ezekiel': 48,
    'Daniel': 12,
    'Hosea': 14,
    'Joel': 3,
    'Amos': 9,
    'Obadiah': 1,
    'Jonah': 4,
    'Micah': 7,
    'Nahum': 3,
    'Habakkuk': 3,
    'Zephaniah': 3,
    'Haggai': 2,
    'Zechariah': 14,
    'Malachi': 4,
    'Matthew': 28,
    'Mark': 16,
    'Luke': 24,
    'John': 21,
    'Acts': 28,
    'Romans': 16,
    '1 Corinthians': 16,
    '2 Corinthians': 13,
    'Galatians': 6,
    'Ephesians': 6,
    'Philippians': 4,
    'Colossians': 4,
    '1 Thessalonians': 5,
    '2 Thessalonians': 3,
    '1 Timothy': 6,
    '2 Timothy': 4,
    'Titus': 3,
    'Philemon': 1,
    'Hebrews': 13,
    'James': 5,
    '1 Peter': 5,
    '2 Peter': 3,
    '1 John': 5,
    '2 John': 1,
    '3 John': 1,
    'Jude': 1,
    'Revelation': 22,
  };

  List<String> get currentBooks =>
      selectedTestament == 'Old Testament' ? oldTestament : newTestament;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: readerBackground,

      // NO APP BAR WHILE READING
      appBar: showReader
          ? null
          : AppBar(
              backgroundColor: readerBackground,
              elevation: 0,
              leading: showChapters
                  ? IconButton(
                      icon: Icon(Icons.arrow_back, color: forest),
                      onPressed: () {
                        setState(() {
                          showChapters = false;
                        });
                      },
                    )
                  : null,
              title: Text(
                showChapters ? selectedBook : 'Holy Bible',
                style: TextStyle(
                  color: forest,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  icon: Icon(Icons.tune, color: forest),
                  tooltip: 'Appearance Settings',
                  onPressed: openAppearanceSettings,
                ),
                if (!showChapters)
                  IconButton(
                    icon: Icon(Icons.bookmarks_outlined, color: forest),
                    tooltip: 'Saved bookmarks',
                    onPressed: showSavedBookmarks,
                  ),
              ],
            ),

      body: showReader
          ? readerView()
          : showChapters
              ? chapterView()
              : bookView(),
    );
  }

  // BOOK SELECTION SCREEN
  Widget bookView() {
    return Column(
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              testamentButton('Old Testament'),
              const SizedBox(width: 10),
              testamentButton('New Testament'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: currentBooks.length,
            itemBuilder: (context, index) {
              final book = currentBooks[index];
              final isHighlighted = highlightedVerses.any(
                (reference) => reference.startsWith('$book '),
              );

              return Card(
                color: isHighlighted ? const Color(0xFFFFF0B3) : Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: beige,
                    child: Icon(Icons.menu_book, color: forest),
                  ),
                  title: Text(
                    book,
                    style: TextStyle(
                      color: readerText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    '${chapterCounts[book]} Chapters',
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: sage,
                  ),
                  onTap: () {
                    setState(() {
                      selectedBook = book;
                      selectedChapter = 1;
                      showChapters = true;
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // TESTAMENT SELECTION BUTTON
  Widget testamentButton(String name) {
    final selected = selectedTestament == name;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTestament = name;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? forest : Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              name,
              style: TextStyle(
                color: selected ? Colors.white : forest,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // CHAPTER SELECTION SCREEN
  Widget chapterView() {
    final count = chapterCounts[selectedBook] ?? 1;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Chapter',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: forest,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              itemCount: count,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final chapter = index + 1;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedChapter = chapter;
                      showReader = true;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Center(
                      child: Text(
                        '$chapter',
                        style: TextStyle(
                          color: forest,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

// SELECTED VERSE ACTION BAR
  Widget selectedVerseActions() {
    final reference = selectedVerseReference;

    if (reference == null) {
      return const SizedBox.shrink();
    }

    Widget actionButton(
      IconData icon,
      String label,
      VoidCallback onPressed,
    ) {
      return Padding(
        padding: const EdgeInsets.only(right: 9),
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 19),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            foregroundColor: readerText,
            side: BorderSide(
              color: readerAccent.withOpacity(0.5),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      color: readerBackground,
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // PERSONAL NOTE
            actionButton(
              Icons.edit_note,
              'Note',
              () {
                showNoteEditor(reference);
              },
            ),

            // BOOKMARK
            actionButton(
              bookmarkedVerses.contains(reference)
                  ? Icons.bookmark
                  : Icons.bookmark_border,
              bookmarkedVerses.contains(reference) ? 'Saved' : 'Bookmark',
              () async {
                await toggleBookmark(reference);
              },
            ),

            // HIGHLIGHT
            actionButton(
              highlightedVerses.contains(reference)
                  ? Icons.highlight
                  : Icons.highlight_outlined,
              highlightedVerses.contains(reference)
                  ? 'Highlighted'
                  : 'Highlight',
              () async {
                await toggleHighlight(reference);
              },
            ),
            // SHARE
            actionButton(
              Icons.share_outlined,
              'Share',
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Share feature coming soon!'),
                  ),
                );
              },
            ),

            // COPY
            actionButton(
              Icons.copy_outlined,
              'Copy',
              () async {
                await Clipboard.setData(
                  ClipboardData(
                    text: '$reference\n$selectedVerseText',
                  ),
                );

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Verse copied successfully!'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

// SMOOTH COLLAPSING BIBLE READER
  Widget readerView() {
    if (bibleLoading) {
      return Center(
        child: CircularProgressIndicator(color: readerAccent),
      );
    }

    final bookId = bookIds[selectedBook];

    if (bookId == null || !bibleData.containsKey(bookId)) {
      return const Center(
        child: Text('Bible book not found.'),
      );
    }

    final bookData = bibleData[bookId];
    final chapterData = bookData[selectedChapter.toString()];

    if (chapterData == null) {
      return const Center(
        child: Text('Chapter not found.'),
      );
    }

    final verseEntries = (chapterData as Map).entries.toList();

    verseEntries.sort(
      (a, b) => int.parse(a.key).compareTo(int.parse(b.key)),
    );

    return Stack(
      children: [
        // SCROLLABLE BIBLE READER
        CustomScrollView(
          controller: _readerScrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            // LARGE CHAPTER HEADING
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 65, 20, 28),
                child: Column(
                  children: [
                    Text(
                      '$selectedBook $selectedChapter',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.playfairDisplay(
                        color: readerText,
                        fontSize: 42,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'CHAPTER $selectedChapter',
                      style: TextStyle(
                        color: readerAccent,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // TRANSLATION SELECTOR
                    GestureDetector(
                      onTap: showTranslationOptions,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: readerCard,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.language,
                              color: readerText,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              selectedTranslation,
                              style: TextStyle(
                                color: readerText,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // VERSE ACTIONS
            SliverToBoxAdapter(
              child: selectedVerseActions(),
            ),

            // BIBLE VERSES
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final verseNumber = int.parse(verseEntries[index].key);

                    final verseText = verseEntries[index].value.toString();

                    final reference =
                        '$selectedBook $selectedChapter:$verseNumber';

                    final isBookmarked = bookmarkedVerses.contains(reference);

                    final isHighlighted = highlightedVerses.contains(reference);

                    final isSelected = selectedVerseReference == reference;

                    return GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selectedVerseReference = null;
                            selectedVerseText = null;
                          } else {
                            selectedVerseReference = reference;
                            selectedVerseText = verseText;
                          }
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: double.infinity,
                        margin: EdgeInsets.only(
                          bottom: appearanceSpacing,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isHighlighted
                              ? readerAccent.withOpacity(0.22)
                              : isSelected
                                  ? readerAccent.withOpacity(0.12)
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // VERSE NUMBER
                            SizedBox(
                              width: 30,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '$verseNumber',
                                  style: TextStyle(
                                    color: readerAccent,
                                    fontSize: appearanceFontSize * 0.85,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            // VERSE TEXT
                            Expanded(
                              child: Text(
                                verseText,
                                textAlign: appearanceJustify
                                    ? TextAlign.justify
                                    : TextAlign.left,
                                style: readerVerseStyle,
                              ),
                            ),

                            // BOOKMARK INDICATOR
                            if (isBookmarked)
                              Padding(
                                padding: const EdgeInsets.only(left: 5),
                                child: Icon(
                                  Icons.bookmark,
                                  size: 17,
                                  color: readerAccent,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: verseEntries.length,
                ),
              ),
            ),
          ],
        ),
        // FLOATING BACK BUTTON
        Positioned(
          top: 5,
          left: 15,
          child: Material(
            color: readerCard,
            borderRadius: BorderRadius.circular(30),
            elevation: 1,
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  showReader = false;
                  selectedVerseReference = null;
                  selectedVerseText = null;
                  _readerCollapseProgress = 0;
                });

                if (_readerScrollController.hasClients) {
                  _readerScrollController.jumpTo(0);
                }
              },
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.arrow_back,
                  color: readerText,
                  size: 23,
                ),
              ),
            ),
          ),
        ),

// FLOATING COLLAPSING CHAPTER TITLE
        Positioned(
          top: 8,
          left: 65,
          right: 65,
          child: IgnorePointer(
            child: AnimatedSlide(
              offset: _readerCollapseProgress > 0.05
                  ? Offset.zero
                  : const Offset(0, -0.4),
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: _readerCollapseProgress,
                duration: const Duration(milliseconds: 180),
                child: Container(
                  height: 40,
                  alignment: Alignment.center,
                  child: Text(
                    '$selectedBook $selectedChapter',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      color: readerText,
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

// FLOATING SETTINGS BUTTON
        Positioned(
          top: 5,
          right: 15,
          child: Material(
            color: readerCard,
            borderRadius: BorderRadius.circular(30),
            elevation: 1,
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: openAppearanceSettings,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.tune,
                  color: readerText,
                  size: 23,
                ),
              ),
            ),
          ),
        ),

        // FLOATING PREVIOUS / NEXT BUTTONS
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // PREVIOUS
                  ElevatedButton.icon(
                    onPressed: selectedChapter > 1
                        ? () {
                            setState(() {
                              selectedChapter--;
                              selectedVerseReference = null;
                              selectedVerseText = null;
                              _readerCollapseProgress = 0;
                            });

                            _readerScrollController.jumpTo(0);
                          }
                        : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Previous'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: readerCard,
                      foregroundColor: readerText,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  // NEXT
                  ElevatedButton.icon(
                    onPressed:
                        selectedChapter < (chapterCounts[selectedBook] ?? 1)
                            ? () {
                                setState(() {
                                  selectedChapter++;
                                  selectedVerseReference = null;
                                  selectedVerseText = null;
                                  _readerCollapseProgress = 0;
                                });

                                _readerScrollController.jumpTo(0);
                              }
                            : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: readerCard,
                      foregroundColor: readerText,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // PERSONAL NOTE EDITOR
  Future<void> showNoteEditor(String reference) async {
    final controller = TextEditingController(
      text: verseNotes[reference] ?? '',
    );

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cream,
          title: Text(
            verseNotes.containsKey(reference)
                ? 'Edit Personal Note'
                : 'Add Personal Note',
            style: TextStyle(
              color: forest,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: 'Write your thoughts or reflection...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                await saveNote(reference, controller.text);

                if (!mounted || !dialogContext.mounted) return;

                Navigator.of(dialogContext).pop();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Personal note saved successfully!'),
                  ),
                );
              },
              child: const Text('Save Note'),
            ),
          ],
        );
      },
    );
  }

// VERSE OPTIONS
  Future<void> showVerseOptions(int verseNumber) async {
    final reference = '$selectedBook $selectedChapter:$verseNumber';

    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: cream,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reference,
                  style: TextStyle(
                    color: forest,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.bookmark_border),
                  title: const Text('Bookmark verse'),
                  onTap: () {
                    Navigator.pop(sheetContext, 'bookmark');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.highlight),
                  title: Text(
                    highlightedVerses.contains(reference)
                        ? 'Remove highlight'
                        : 'Highlight verse',
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext, 'highlight');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.edit_note),
                  title: Text(
                    verseNotes.containsKey(reference)
                        ? 'Edit Personal Note'
                        : 'Add Personal Note',
                  ),
                  subtitle: Text(
                    verseNotes.containsKey(reference)
                        ? 'Your note is saved'
                        : 'Write your reflection',
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext, 'note');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.share_outlined),
                  title: const Text('Share verse'),
                  onTap: () {
                    Navigator.pop(sheetContext, 'share');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    // The bottom sheet has now completely closed.
    if (!mounted) return;

    if (action == 'note') {
      await showNoteEditor(reference);
    } else if (action == 'bookmark') {
      await toggleBookmark(reference);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$reference bookmark updated')),
      );
    } else if (action == 'highlight') {
      await toggleHighlight(reference);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            highlightedVerses.contains(reference)
                ? '$reference highlighted!'
                : '$reference highlight removed!',
          ),
        ),
      );
    } else if (action == 'share') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Share feature coming soon!'),
        ),
      );
    }
  }

  // TRANSLATION OPTIONS
  void showTranslationOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: cream,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bible Translation',
                  style: TextStyle(
                    color: forest,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: Icon(
                    Icons.language,
                    color: forest,
                  ),
                  title: const Text('English'),
                  subtitle: const Text('English Bible'),
                  trailing: selectedTranslation == 'English'
                      ? Icon(Icons.check_circle, color: forest)
                      : null,
                  onTap: () {
                    setState(() {
                      selectedTranslation = 'English';
                    });

                    Navigator.pop(sheetContext);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.language,
                    color: sage,
                  ),
                  title: const Text('Tamil – BSI Old Version'),
                  subtitle: const Text('Available after licensing'),
                  trailing: const Icon(
                    Icons.lock_outline,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Tamil Bible text will be enabled after licensing.',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // SAVED BOOKMARKS SCREEN
  void showSavedBookmarks() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: cream,
      builder: (sheetContext) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Bookmarks',
                    style: TextStyle(
                      color: forest,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: bookmarkedVerses.isEmpty
                        ? Center(
                            child: Text(
                              'No bookmarks saved yet.',
                              style: TextStyle(color: brown),
                            ),
                          )
                        : ListView(
                            children: bookmarkedVerses.map((reference) {
                              return Card(
                                color: Colors.white,
                                elevation: 0,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.bookmark,
                                    color: sage,
                                  ),
                                  title: Text(
                                    reference,
                                    style: TextStyle(
                                      color: forest,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.redAccent,
                                    ),
                                    onPressed: () async {
                                      Navigator.pop(sheetContext);

                                      await toggleBookmark(reference);

                                      if (!mounted) return;

                                      showSavedBookmarks();
                                    },
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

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
