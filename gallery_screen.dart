import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'book_provider.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan read untuk data statis, watch untuk data yang berubah [cite: 186, 226]
    final bookProvider = context.read<BookProvider>();
    final watchProvider = context.watch<BookProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(bookProvider.titleScreen)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Menampilkan Detail Buku
              if (watchProvider.isLoading)
                const CircularProgressIndicator() // Task Exercise 3 
              else ...[
                Text(watchProvider.bookName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("Author: ${watchProvider.author}"),
                Text("Year: ${watchProvider.year}"),
                Text("Publisher: ${watchProvider.publisher}"),
              ],
              
              const SizedBox(height: 20),
              
              // Input Fields (Task Exercise 1) 
              _buildTextField(watchProvider.titleController, "Book Title"),
              _buildTextField(watchProvider.authorController, "Author"),
              _buildTextField(watchProvider.yearController, "Year"),
              _buildTextField(watchProvider.publisherController, "Publisher"),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: watchProvider.isLoading 
                    ? null 
                    : () => bookProvider.updateBookDetails(),
                child: const Text("Change Book Name"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(), // [cite: 255]
        ),
      ),
    );
  }
}