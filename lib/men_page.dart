import 'package:flutter/material.dart';

import 'karzinka.dart';

class MenPage extends StatefulWidget {
  const MenPage({super.key});

  @override
  State<MenPage> createState() => _MenPageState();
}

class _MenPageState extends State<MenPage> {
  final List<Map<String, String>> cartItems = []; 

  final List<Map<String, String>> menProducts = const [
    {
      "name": "kostyum",
      "price": "\$80",
      "image": "https://avatars.mds.yandex.net/i?id=9f7491ce454915e3efef3115f7a13374a8e8fc1c-9182224-images-thumbs&n=13",
    },
    {
      "name": "polo",
      "price": "\$60",
      "image": "https://avatars.mds.yandex.net/i?id=d9536b9f6e41439f95deb1e5097205d71689c5d0-9181440-images-thumbs&n=13",
    },
    {
      "name": "Black T-Shirt",
      "price": "\$40",
      "image": "https://avatars.mds.yandex.net/i?id=9e2f662623c1422d2f39cad7b2dddeb9f99180c0-6454405-images-thumbs&n=13",
    },
    {
      "name": "Sport Shorts",
      "price": "\$30",
      "image": "https://avatars.mds.yandex.net/i?id=5eab1862e26d0199b07fbee490b7e413b1866696-7213677-images-thumbs&n=13",
    },
     {
      "name": "tie",
      "price": "\$29",
      "image": "https://avatars.mds.yandex.net/i?id=73687cf3f7f257037000284fca968d98850f66e8b60fb157-9848644-images-thumbs&n=13",
    },
     {
      "name": "Hoodie",
      "price": "\$40",
      "image": "https://avatars.mds.yandex.net/i?id=338e84d2398b34517f1c5d89e7fbead28214e3ae-5236515-images-thumbs&n=13",
    },
     {
      "name": "Belt",
      "price": "\$15",
      "image": "https://avatars.mds.yandex.net/i?id=e0fe05de1dfb00c9b35f3df974134ef328da9c45-4972495-images-thumbs&n=13",
    },
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: const Text('Men Products'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: menProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final product = menProducts[index];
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
                                  Navigator.push(context,
                                  MaterialPageRoute(
                                    builder:  (_) => CartPage(cartItems: cartItems), )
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
