class BookmarkManager {
  static final BookmarkManager _instance = BookmarkManager._internal();
  factory BookmarkManager() => _instance;
  BookmarkManager._internal();

  final List<String> _bookmarks = [];

  List<String> get bookmarks => _bookmarks;

  bool isBookmarked(String item) => _bookmarks.contains(item);

  void addBookmark(String item) {
    if (!_bookmarks.contains(item)) {
      _bookmarks.add(item);
    }
  }

  void removeBookmark(String item) {
    _bookmarks.remove(item);
  }
}
