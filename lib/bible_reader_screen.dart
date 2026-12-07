import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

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
  Map<String, String> verseNotes = {};

  @override
  void initState() {
    super.initState();
    loadBookmarks();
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
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        leading: showReader || showChapters
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: forest),
                onPressed: () {
                  setState(() {
                    if (showReader) {
                      showReader = false;
                    } else {
                      showChapters = false;
                    }
                  });
                },
              )
            : null,
        title: Text(
          showReader
              ? '$selectedBook $selectedChapter'
              : showChapters
                  ? selectedBook
                  : 'Holy Bible',
          style: TextStyle(
            color: forest,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (!showReader && !showChapters)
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
                      color: forest,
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

  // VERSE READER SCREEN
  Widget readerView() {
    final List<String> demoVerses = [
      'This is a demonstration of the first verse.',
      'This is a demonstration of the second verse.',
      'This is a demonstration of the third verse.',
      'This is a demonstration of the fourth verse.',
      'This is a demonstration of the fifth verse.',
    ];

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(18),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: beige,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$selectedBook $selectedChapter',
                style: TextStyle(
                  color: forest,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
              IconButton(
                icon: Icon(Icons.language, color: forest),
                onPressed: showTranslationOptions,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            itemCount: demoVerses.length,
            itemBuilder: (context, index) {
              final verseNumber = index + 1;

              final reference = '$selectedBook $selectedChapter:$verseNumber';

              final isBookmarked = bookmarkedVerses.contains(reference);
              final isHighlighted = highlightedVerses.contains(reference);

              return Card(
                color: isHighlighted ? const Color(0xFFFFF0B3) : Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: beige,
                    child: Text(
                      '$verseNumber',
                      style: TextStyle(
                        color: forest,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    demoVerses[index],
                    style: TextStyle(
                      color: forest,
                      height: 1.5,
                      fontSize: 16,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: sage,
                    ),
                    onPressed: () async {
                      await toggleBookmark(reference);

                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            bookmarkedVerses.contains(reference)
                                ? '$reference saved!'
                                : '$reference removed!',
                          ),
                        ),
                      );
                    },
                  ),
                  onTap: () {
                    showVerseOptions(verseNumber);
                  },
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: selectedChapter > 1
                    ? () {
                        setState(() {
                          selectedChapter--;
                        });
                      }
                    : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Previous'),
              ),
              ElevatedButton.icon(
                onPressed: selectedChapter < (chapterCounts[selectedBook] ?? 1)
                    ? () {
                        setState(() {
                          selectedChapter++;
                        });
                      }
                    : null,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Next'),
              ),
            ],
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
                const ListTile(
                  leading: Icon(Icons.language),
                  title: Text('English'),
                  subtitle: Text('Integration pending'),
                ),
                const ListTile(
                  leading: Icon(Icons.language),
                  title: Text('Tamil – BSI Old Version'),
                  subtitle: Text('Licence and integration pending'),
                ),
                const ListTile(
                  leading: Icon(Icons.language),
                  title: Text('Malayalam'),
                  subtitle: Text('Integration pending'),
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
