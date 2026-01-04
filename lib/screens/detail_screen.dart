import 'package:flutter/material.dart';
import 'bookmark_manager.dart';
import 'bookmark_screen.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late String item;
  final BookmarkManager bookmarkManager = BookmarkManager();
  late bool _isBookmarked;
  bool _isInitialized = false; 

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      item = ModalRoute.of(context)!.settings.arguments as String;
      _isBookmarked = bookmarkManager.isBookmarked(item);
      _isInitialized = true;
    }
  }

  void _toggleBookmark() {
    setState(() {
      if (_isBookmarked) {
        bookmarkManager.removeBookmark(item);
      } else {
        bookmarkManager.addBookmark(item);
      }
      _isBookmarked = !_isBookmarked;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Added to bookmarks' : 'Removed from bookmarks',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _goToBookmarks() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BookmarkScreen()),
    );
    setState(() {
      _isBookmarked = bookmarkManager.isBookmarked(item);
    });
  }

  String getMeaning() {
    switch (item) {
      case 'Angkor Wat':
        return 'Angkor Wat (noun)\n\n'
            'ប្រាសាទអង្គរវត្ត\n'
            'ជាប្រាសាទបុរាណដ៏ល្បីល្បាញនៅក្នុងប្រទេសកម្ពុជា '
            'ដែលត្រូវបានកសាងឡើងក្នុងសតវត្សទី១២។';
      case 'Car':
        return 'Car (noun)\n\n'
            'រថយន្ត\n'
            'យានយន្តដែលប្រើសម្រាប់ធ្វើដំណើរ '
            'ដោយមានកង់ ៤ និងដំណើរការដោយម៉ាស៊ីន '
            'សម្រាប់ដឹកជញ្ជូនមនុស្ស ឬទំនិញ។';
      case 'Book':
        return 'Book (noun)\n\nសៀវភៅ\nវត្ថុសម្រាប់អាន។';
      case 'Computer':
        return 'Computer (noun)\n\nកុំព្យូទ័រ\nឧបករណ៍អេឡិចត្រូនិក។';
      case 'Phone':
        return 'Phone (noun)\n\nទូរស័ព្ទ\nឧបករណ៍សម្រាប់ទំនាក់ទំនង។';
      case 'House':
        return 'House (noun)\n\nផ្ទះ\nកន្លែងសម្រាប់រស់នៅ។';
      case 'School':
        return 'School (noun)\n\nសាលារៀន\nកន្លែងសិក្សា។';
      case 'Teacher':
        return 'Teacher (noun)\n\nគ្រូ\nអ្នកបង្រៀន។';
      case 'Student':
        return 'Student (noun)\n\nសិស្ស\nអ្នកកំពុងរៀន។';
      case 'Food':
        return 'Food (noun)\n\nអាហារ\nអ្វីដែលយើងញ៉ាំ។';
      case 'Water':
        return 'Water (noun)\n\nទឹក\nសម្រាប់ផឹក។';
      case 'Road':
        return 'Road (noun)\n\nផ្លូវ\nសម្រាប់ធ្វើដំណើរ។';
      case 'City':
        return 'City (noun)\n\nទីក្រុង\nតំបន់មានមនុស្សច្រើន។';
      case 'Market':
        return 'Market (noun)\n\nផ្សារ\nកន្លែងទិញលក់។';
      case 'Hospital':
        return 'Hospital (noun)\n\nមន្ទីរពេទ្យ\nកន្លែងព្យាបាល។';
      case 'Friend':
        return 'Friend (noun)\n\nមិត្ត\nមនុស្សស្និទ្ធ។';
      case 'Family':
        return 'Family (noun)\n\nគ្រួសារ\nសមាជិករស់នៅជាមួយគ្នា។';
      case 'Money':
        return 'Money (noun)\n\nលុយ\nប្រើសម្រាប់ទិញ។';
      case 'Time':
        return 'Time (noun)\n\nពេលវេលា\nវាស់ដោយនាឡិកា។';
      case 'Sun':
        return 'Sun (noun)\n\nព្រះអាទិត្យ\nផ្តល់ពន្លឺ។';
      case 'Moon':
        return 'Moon (noun)\n\nព្រះច័ន្ទ\nផ្កាយពេលយប់។';
      case 'Star':
        return 'Star (noun)\n\nផ្កាយ\nនៅលើមេឃ។';
      case 'Tree':
        return 'Tree (noun)\n\nដើមឈើ\nរុក្ខជាតិធំ។';
      case 'River':
        return 'River (noun)\n\nទន្លេ\nទឹកហូរ។';
      case 'Mountain':
        return 'Mountain (noun)\n\nភ្នំ\nដីខ្ពស់។';
      case 'Bird':
        return 'Bird (noun)\n\nបក្សី\nសត្វហោះបាន។';
      case 'Fish':
        return 'Fish (noun)\n\nត្រី\nរស់ក្នុងទឹក។';
      case 'Dog':
        return 'Dog (noun)\n\nឆ្កែ\nសត្វចិញ្ចឹម។';
      case 'Cat':
        return 'Cat (noun)\n\nឆ្មា\nសត្វចិញ្ចឹម។';
      case 'Chair':
        return 'Chair (noun)\n\nកៅអី\nសម្រាប់អង្គុយ។';
      case 'Table':
        return 'Table (noun)\n\nតុ\nសម្រាប់ដាក់អ្វីៗ។';
      default:
        return 'No detail available';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item),
        actions: [
          IconButton(
            icon: Icon(
              _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: _goToBookmarks,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          getMeaning(),
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
