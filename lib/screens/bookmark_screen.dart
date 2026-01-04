import 'package:flutter/material.dart';
import 'bookmark_manager.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  final BookmarkManager bookmarkManager = BookmarkManager();

  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    setState(() {});
  }

  void _removeBookmark(String item) {
    bookmarkManager.removeBookmark(item);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Removed "$item" from bookmarks')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookmarks = bookmarkManager.bookmarks;

    return Scaffold(
      drawer: Drawer(
          child: ListView(
            children: const [
              DrawerHeader(
                child: Text('Drawer Header'),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
              ),
              ListTile(
                leading: Icon(Icons.info),
                title: Text('About'),
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
              ),
            ],
          ),
        ),
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: bookmarks.isEmpty
          ? const Center(child: Text('No bookmarks yet'))
          : ListView.builder(
              itemCount: bookmarks.length,
              itemBuilder: (context, index) {
                final item = bookmarks[index];
                return ListTile(
                  title: Text(item),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    tooltip: 'Remove Bookmark',
                    onPressed: () => _removeBookmark(item),
                  ),
                );
              },
            ),
    );
  }
}
