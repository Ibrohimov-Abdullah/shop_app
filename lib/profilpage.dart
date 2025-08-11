import 'package:flutter/material.dart';

import 'edidprofilpage.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String username = "Islomjon Eshonqulov";
  String email = "islomjon@example.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Profil",
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 50,
            backgroundImage: const NetworkImage(
              "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
            ),
            child: Container(), // Agar zarur bo'lsa, rang yoki overlay qo'yishingiz mumkin
          ),
          const SizedBox(height: 12),
          Text(
            username,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: ListView(
              children: [
                _buildProfileOption(
                  icon: Icons.settings,
                  title: "Profilni o'zgartirish",
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfilePage(
                          currentName: username,
                          currentEmail: email,
                        ),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        username = result['name'];
                        email = result['email'];
                      });
                    }
                  },
                ),
                _buildProfileOption(
                  icon: Icons.shopping_bag,
                  title: "Buyurtmalarim",
                  onTap: () {
                    // Buyurtmalar sahifasiga o'tish uchun kod
                  },
                ),
                _buildProfileOption(
                  icon: Icons.logout,
                  title: "Chiqish",
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Chiqish"),
                        content: const Text("Siz rostdan ham chiqmoqchimisiz?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Bekor qilish"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Tizimdan chiqdingiz"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            },
                            child: const Text("Chiqish"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.purpleAccent),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
      onTap: onTap,
    );
  }
}
