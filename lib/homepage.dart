import 'package:flutter/material.dart';
import 'package:per8/themesprovider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final temaProvider = Provider.of<Themesprovider>(context);
    final TextEditingController nameController =
        TextEditingController(text: temaProvider.username);

    return Scaffold(
      appBar: AppBar(
        title: Text('Homepage'),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Input Nama Pengguna =====
            const Text(
              "Nama Pengguna:",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 5),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Masukkan nama...",
              ),
              onSubmitted: (value) {
                temaProvider.saveUsername(value);
              },
            ),

            SizedBox(height: 20),

            // ===== Switch Dark Mode =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Dark Mode"),
                Switch(
                  value: temaProvider.isDarkMode,
                  onChanged: (value) {
                    temaProvider.toggleTheme(value);
                  },
                )
              ],
            ),

            SizedBox(height: 20),

            // ===== Menampilkan Nama =====
            Text(
              "Nama Tersimpan: ${temaProvider.username}",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
