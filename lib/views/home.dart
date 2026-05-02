import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_contact_page.dart';
import 'update_contact.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomePageState();
}

class _HomePageState extends State<Home> {
  List<Map<String, String>> contacts = [
    {"name": "teo1", "phone": "1111"},
    {"name": "teo2", "phone": "3333333333"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(height: 50),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red)),
              onTap: () {
                // 1. Đóng drawer trước khi chuyển trang
                Navigator.pop(context);

                // 2. Chuyển về trang Login và xóa hết lịch sử các trang trước đó
                Navigator.pushReplacementNamed(context, "/login");
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: const Text("Contacts")),
      body: Column(
        children: [
          // 2. Thêm thanh Search
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          // 3. Danh sách hiển thị
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                String name = contacts[index]["name"]!;
                return ListTile(
                  onTap: () {
                    // Chuyển sang trang cập nhật khi nhấn vào dòng
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            UpdateContactPage(contact: contacts[index]),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange.shade100,
                    child: Text(
                      name[0].toLowerCase(),
                      style: const TextStyle(color: Colors.brown),
                    ),
                  ),
                  title: Text(
                    name,
                    style: GoogleFonts.sora(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    contacts[index]["phone"]!,
                    style: GoogleFonts.sora(fontSize: 12),
                  ),
                  trailing: const Icon(
                    Icons.phone_outlined,
                    color: Colors.black,
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddContactPage()),
          );
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
