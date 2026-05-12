import 'package:flutter/material.dart';

class BookProvider extends ChangeNotifier {
  String titleScreen = "Gallery Screen";
  
  // Controller untuk input field
  TextEditingController titleController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController publisherController = TextEditingController();

  // State data buku
  String _bookName = "Maulana Abdullah";
  String _author = "Unknown";
  String _year = "2024";
  String _publisher = "Mikroskil Press";
  bool _isLoading = false;

  // Getters
  String get bookName => _bookName;
  String get author => _author;
  String get year => _year;
  String get publisher => _publisher;
  bool get isLoading => _isLoading;

  // Task Exercise 3: State isLoading selama 3 detik 
  Future<void> updateBookDetails() async {
    // Task Exercise 2: Validasi input kosong 
    if (titleController.text.isEmpty || 
        authorController.text.isEmpty || 
        yearController.text.isEmpty || 
        publisherController.text.isEmpty) {
      return;
    }

    _isLoading = true;
    notifyListeners();

    // Delay 3 detik
    await Future.delayed(const Duration(seconds: 3));

    _bookName = titleController.text;
    _author = authorController.text;
    _year = yearController.text;
    _publisher = publisherController.text;

    _isLoading = false;
    notifyListeners(); // Memberitahu widget untuk rebuild [cite: 219]
  }
}