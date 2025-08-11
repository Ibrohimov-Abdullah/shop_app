import 'package:flutter/material.dart';

import 'karzinka.dart';


class ChildrenPage extends StatefulWidget {
  const ChildrenPage({super.key});

  @override
  State<ChildrenPage> createState() => _ChildrenPageState();
}

class _ChildrenPageState extends State<ChildrenPage> {
  final List<Map<String, String>> cartItems = [];

  final List<Map<String, String>> childrenProducts = const [
    {
      "name": "Kids T-Shirt",
      "price": "\$25",
      "image": "https://avatars.mds.yandex.net/i?id=16bea57bfff5bbb69d7a910f19c4c12e1c6d770f-4551895-images-thumbs&n=13",
    },
    {
      "name": "Kids Shorts",
      "price": "\$20",
      "image": "https://avatars.mds.yandex.net/i?id=0f5023637d35b7bb6dd62a30062f4a681c6282d4-10507506-images-thumbs&n=13",
    },
    {
      "name": "Kids Jacket",
      "price": "\$35",
      "image": "https://avatars.mds.yandex.net/i?id=1af0a3e2dd2140bc669ee7767a982f46046b4556-7068603-images-thumbs&n=13",
    },
    {
      "name": "Kids Dress",
      "price": "\$30",
      "image": "https://avatars.mds.yandex.net/i?id=27894318dac9b8cf721923a7f9997b2b04c9a96d-5603287-images-thumbs&n=13",
    },
    {
      "name": "Onesie",
      "price": "\$60",
      "image": "https://avatars.mds.yandex.net/i?id=120caac341f7e1c43940935ecfabda9a751bc35e-3995454-images-thumbs&n=13",
    },
    {
      "name": "Overalls",
      "price": "\$65",
      "image": "https://avatars.mds.yandex.net/i?id=b92503e9919a1cbf0afd7d0f0600274bf557b16b-4055204-images-thumbs&n=13",
    },
    {
      "name": "Cap",
      "price": "\$15",
      "image": "https://avatars.mds.yandex.net/i?id=1a037c0c53630c953b54dca86bf88fa0-5865444-images-thumbs&n=13",
    },
    {
      "name": "Mittens",
      "price": "\$10",
      "image": "https://avatars.mds.yandex.net/i?id=4eb8250620f5b3af58570840dd2afa3d81531578-5330491-images-thumbs&n=13",
    },
    {
      "name": "Pajamas",
      "price": "\$45",
      "image": "https://avatars.mds.yandex.net/i?id=e4bddbc0891d887e79f68d621a215fd61835617a-4518794-images-thumbs&n=13",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: const Text('Children Products'),
        backgroundColor: Colors.orange, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: childrenProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final product = childrenProducts[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      product['image']!,
                      height: 450,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      product['name']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      product['price']!,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            cartItems.add(product);
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CartPage(cartItems: cartItems),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text("Sotib olish"),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
