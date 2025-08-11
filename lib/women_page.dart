import 'package:flutter/material.dart';

import 'karzinka.dart';

class WomenPage extends StatefulWidget {
  const WomenPage({super.key});

  @override
  State<WomenPage> createState() => _WomenPageState();
}

class _WomenPageState extends State<WomenPage> {
  final List<Map<String, String>> cartItems = []; 
  final List<Map<String, String>> womenProducts = const [
    {
      "name": "Elegant Dress",
      "price": "\$90",
      "image": "https://avatars.mds.yandex.net/i?id=d16fd658a21505015088ea65c6916a8a108739a01cb2a147-5298709-images-thumbs&n=13",
    },
    {
      "name": "Summer Top",
      "price": "\$50",
      "image": "https://avatars.mds.yandex.net/i?id=2c8d19c3292adb02bb77b76d8d858fe0-5231941-images-thumbs&n=13",
    },
    {
      "name": "Casual Skirt",
      "price": "\$60",
      "image": "https://avatars.mds.yandex.net/i?id=3812957365eac3c335797a302a7f1b21c33c4895-8322579-images-thumbs&n=13",
    },
    {
      "name": "Fashion Jacket",
      "price": "\$120",
      "image": "https://avatars.mds.yandex.net/i?id=98bacb5398fea3cf27a693e29fc1e9e4115c200b-10893744-images-thumbs&n=13",
    },
    {
      "name": "Skirt",
      "price": "\$35",
      "image": "https://avatars.mds.yandex.net/i?id=484a936092e9d0231dbbbf8f7eeebecbbd6f2846-4034366-images-thumbs&n=13",
    },
    {
      "name": "Blouse",
      "price": "\$63",
      "image": "https://avatars.mds.yandex.net/i?id=2a00000179fdb58b7529fa5cd78f30ce44cb-2938391-images-thumbs&n=13",
    },
    {
      "name": "Leggings",
      "price": "\$50",
      "image": "https://avatars.mds.yandex.net/i?id=686298fef3568052317bf6a3d3b0e300234642c0-8986614-images-thumbs&n=13",
    },
    {
      "name": "Handbag",
      "price": "\$120",
      "image": "https://sc04.alicdn.com/kf/H4f136219bdeb415a83e52b02ea1b0606T/Sac-A-Main-Femme-3-Pieces-PU-Leather-Tote-Bag-For-Women-Luxury-Tassel-Hand-Bag-Set.jpg",
    },
    {
      "name": "Scarf",
      "price": "\$42",
      "image": "https://avatars.mds.yandex.net/i?id=0d67184f20b3fcdc2c9fbea16dd8f67fb625f6b5-5278015-images-thumbs&n=13",
    },
  ];
  
 
  
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: const Text('Women Products'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: womenProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 10, 
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final product = womenProducts[index];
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
