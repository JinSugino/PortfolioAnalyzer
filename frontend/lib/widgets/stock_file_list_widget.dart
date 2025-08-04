import 'package:flutter/material.dart';

class StockFileListWidget extends StatelessWidget {
  /// Map<ファイル名, 銘柄名>
  final Map<String, String> filesWithNames;
  final String? selectedFile;
  final void Function(String) onFileSelected;

  const StockFileListWidget({
    Key? key,
    required this.filesWithNames,
    required this.selectedFile,
    required this.onFileSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fileNames = filesWithNames.keys.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('銘柄リスト:', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: fileNames.length,
            itemBuilder: (context, index) {
              final filename = fileNames[index];
              final displayName = filesWithNames[filename] ?? filename.replaceAll('.csv', '');
              final isSelected = filename == selectedFile;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? Colors.blueAccent : Colors.grey[200],
                    foregroundColor: isSelected ? Colors.white : Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    onFileSelected(filename);
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      displayName,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
