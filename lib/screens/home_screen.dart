import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> words = const [
    'Angkor Wat', 'Car', 'Book', 'Computer', 'Phone', 'House', 'School',
    'Teacher', 'Student', 'Food', 'Water', 'Road', 'City', 'Market',
    'Hospital', 'Friend', 'Family', 'Money', 'Time', 'Sun', 'Moon', 'Star',
    'Tree', 'River', 'Mountain', 'Bird', 'Fish', 'Dog', 'Cat', 'Chair', 'Table',
  ];

  List<String> filteredWords = [];

  @override
  void initState() {
    super.initState();
    filteredWords = words;
  }

  void _startSearch() {
    showSearch(
      context: context,
      delegate: WordSearchDelegate(words),
    ).then((result) {
      if (result != null && result.isNotEmpty) {
        Navigator.pushNamed(context, '/detail', arguments: result);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: ElevatedButton.icon(
            icon: const Icon(Icons.search),
            label: const Text('Search'),
            onPressed: _startSearch,
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filteredWords.length,
            itemBuilder: (context, index) {
              final word = filteredWords[index];
              return ListTile(
                title: Text(word),
                subtitle: const Text('noun'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.pushNamed(context, '/detail', arguments: word);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class WordSearchDelegate extends SearchDelegate<String> {
  final List<String> words;

  WordSearchDelegate(this.words);

  @override
  String get searchFieldLabel => 'Search words';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = words
        .where((word) => word.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (results.isEmpty) {
      return Center(child: Text('No results found for "$query"'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (_, index) {
        final word = results[index];
        return ListTile(
          title: Text(word),
          onTap: () => close(context, word),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty
        ? words
        : words
            .where((word) => word.toLowerCase().startsWith(query.toLowerCase()))
            .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (_, index) {
        final word = suggestions[index];
        return ListTile(
          title: Text(word),
          onTap: () {
            query = word;
            showResults(context);
          },
        );
      },
    );
  }
}
