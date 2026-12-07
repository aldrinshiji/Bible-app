import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyLibraryScreen extends StatefulWidget {
  const MyLibraryScreen({super.key});

  @override
  State<MyLibraryScreen> createState() => _MyLibraryScreenState();
}

class _MyLibraryScreenState extends State<MyLibraryScreen> {
  final Color forest = const Color(0xFF34483A);
  final Color cream = const Color(0xFFF8F5EE);
  final Color sage = const Color(0xFF87977A);

  List<String> bookmarks = [];
  List<String> highlights = [];

  Map<String, String> notes = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadLibrary();
  }

  Future<void> loadLibrary() async {
    final prefs = await SharedPreferences.getInstance();

    final savedNotes = prefs.getString('verseNotes');

    if (!mounted) return;

    setState(() {
      bookmarks = prefs.getStringList('bookmarkedVerses') ?? [];

      highlights = prefs.getStringList('highlightedVerses') ?? [];

      if (savedNotes != null) {
        notes = Map<String, String>.from(
          jsonDecode(savedNotes),
        );
      }

      isLoading = false;
    });
  }

  Future<void> removeItem(String reference, bool isBookmark) async {
    final prefs = await SharedPreferences.getInstance();

    if (isBookmark) {
      bookmarks.remove(reference);

      await prefs.setStringList(
        'bookmarkedVerses',
        bookmarks,
      );
    } else {
      highlights.remove(reference);

      await prefs.setStringList(
        'highlightedVerses',
        highlights,
      );
    }

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$reference removed'),
      ),
    );
  }

  Future<void> deleteNote(String reference) async {
    final prefs = await SharedPreferences.getInstance();

    notes.remove(reference);

    await prefs.setString(
      'verseNotes',
      jsonEncode(notes),
    );

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Note deleted'),
      ),
    );
  }

  Widget buildVerseList(List<String> verses, bool isBookmark) {
    if (verses.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isBookmark ? Icons.bookmark_border : Icons.highlight_off,
              size: 55,
              color: sage,
            ),
            const SizedBox(height: 15),
            Text(
              isBookmark
                  ? 'No bookmarks saved yet'
                  : 'No highlighted verses yet',
              style: TextStyle(
                color: forest,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    final sortedVerses = [...verses]..sort();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedVerses.length,
      itemBuilder: (context, index) {
        final reference = sortedVerses[index];

        return Card(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(
              isBookmark ? Icons.bookmark : Icons.highlight,
              color: sage,
            ),
            title: Text(
              reference,
              style: TextStyle(
                color: forest,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              isBookmark ? 'Bookmarked verse' : 'Highlighted verse',
            ),
            trailing: IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.redAccent,
              ),
              onPressed: () {
                removeItem(reference, isBookmark);
              },
            ),
          ),
        );
      },
    );
  }

  Widget buildNotesList() {
    if (notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.edit_note,
              size: 60,
              color: sage,
            ),
            const SizedBox(height: 15),
            Text(
              'No personal notes yet',
              style: TextStyle(
                color: forest,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Your Bible reflections will appear here.',
              style: TextStyle(color: sage),
            ),
          ],
        ),
      );
    }

    final sortedReferences = notes.keys.toList()..sort();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedReferences.length,
      itemBuilder: (context, index) {
        final reference = sortedReferences[index];
        final note = notes[reference] ?? '';

        return Card(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.edit_note,
                      color: sage,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        reference,
                        style: TextStyle(
                          color: forest,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        deleteNote(reference);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  note,
                  style: TextStyle(
                    color: forest,
                    height: 1.5,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: cream,
        appBar: AppBar(
          backgroundColor: cream,
          elevation: 0,
          iconTheme: IconThemeData(color: forest),
          title: Text(
            'My Library',
            style: TextStyle(
              color: forest,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: TabBar(
            labelColor: forest,
            unselectedLabelColor: sage,
            indicatorColor: forest,
            tabs: const [
              Tab(
                icon: Icon(Icons.bookmark),
                text: 'Bookmarks',
              ),
              Tab(
                icon: Icon(Icons.highlight),
                text: 'Highlights',
              ),
              Tab(
                icon: Icon(Icons.edit_note),
                text: 'Notes',
              ),
            ],
          ),
        ),
        body: isLoading
            ? Center(
                child: CircularProgressIndicator(color: forest),
              )
            : TabBarView(
                children: [
                  buildVerseList(bookmarks, true),
                  buildVerseList(highlights, false),
                  buildNotesList(),
                ],
              ),
      ),
    );
  }
}
