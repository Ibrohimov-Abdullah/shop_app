import 'package:flutter/material.dart';
import 'package:student_app_shop/profilpage.dart';
import 'package:student_app_shop/women_page.dart';

import 'childrenpage.dart';
import 'karzinka.dart';
import 'men_page.dart';

class ClothingStoreHome extends StatefulWidget {
  const ClothingStoreHome({super.key});

  @override
  State<ClothingStoreHome> createState() => _ClothingStoreHomeState();
}

class _ClothingStoreHomeState extends State<ClothingStoreHome> {
    final List<Map<String, String>> cartItems = []; 
  final List<Map<String, String>> categories = const [
    {
      "name": "Men",
      "count": "120 Items",
      "image": "https://cdn-icons-png.flaticon.com/512/456/456212.png"
    },
    {
      "name": "Women",
      "count": "150 Items",
      "image": "https://cdn-icons-png.flaticon.com/512/1946/1946429.png"
    },
    {
      "name": "Kids",
      "count": "150 Items",
      "image": "https://thumbs.dreamstime.com/b/kids-icons-boys-girls-children-symbols-vector-illustration-creative-children-online-learning-logo-designs-vector-kids-dream-148107401.jpg"
    },
  ];

  final List<Map<String, String>> products = const [
    {
      "name": "Blue Jacket",
      "price": "\$80",
      "image":
          "https://avatars.mds.yandex.net/i?id=2cd2cf379265c124d6de2126ca55cc1e-4884602-images-thumbs&n=13",
    },
    {
      "name": "Red Dress",
      "price": "\$120",
      "image":
          "https://avatars.mds.yandex.net/i?id=2a808ca35d07426df7981e06b8fe919c97b504fe-12992035-images-thumbs&n=13",
    },
    {
      "name": "Casual Shirt",
      "price": "\$60",
      "image":
          "https://avatars.mds.yandex.net/i?id=06514cc3ba1d867fac04d4b657f4fb066b538306-4580574-images-thumbs&n=13",
    },
    {
      "name": "Shorts",
      "price": "\$40",
      "image":
          "https://avatars.mds.yandex.net/i?id=7e5928aaaf4eb32c301509ee2ac941b95e039d4b-7755864-images-thumbs&n=13",
    },
        {
      "name": "jeans",
      "price": "\$35",
      "image":
          "https://avatars.mds.yandex.net/i?id=73df71b2761ec758e66fb898ff56d196d0d0124a-5905899-images-thumbs&n=13",
    },
        {
      "name": "complect for baby",
      "price": "\$20",
      "image":
          "https://avatars.mds.yandex.net/i?id=2dff750a1f8b938ea25a31a6598df67aa435b148-6974550-images-thumbs&n=13",
    },
        {
      "name": "Shirt",
      "price": "\$70",
      "image":
          "https://avatars.mds.yandex.net/i?id=18020f2227605892682b35e1abe9838fbeeff1bb-5334041-images-thumbs&n=13",
    },
     {
      "name": "Trousers",
      "price": "\$90",
      "image":
          "https://avatars.mds.yandex.net/i?id=d92ba85a672a1b1b1ca3bde541a470be3537ff09-4614031-images-thumbs&n=13",
    },
         {
      "name": "Coat",
      "price": "\$180",
      "image":
          "https://avatars.mds.yandex.net/i?id=a7e6cb7a80fe53bcc4f6c95c1544d2882c6b8760-10521836-images-thumbs&n=13",
    },{
      "name": "Sweater for kids",
      "price": "\$50",
      "image":
          "https://avatars.mds.yandex.net/i?id=b25fd9b78bbd94b443dc23494908f5bdb5a516b1-5866283-images-thumbs&n=13",
    },
  ];
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
appBar: AppBar(
  backgroundColor: Colors.black,
  elevation: 0,
  title: const Text("Clothing Store", style: TextStyle(color: Colors.white)),
  actions: [
    
    IconButton(
      icon: const Icon(Icons.shopping_cart, color: Colors.white),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CartPage(cartItems: cartItems),
          ),
        );
      },
    ),

    
    IconButton(
      icon: const Icon(Icons.person, color: Colors.white),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        );
      },
    ),
  ],
),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Search for a product",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(height: 10),
              const TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search for a product.",
                  hintStyle: TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.transparent,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    borderSide: BorderSide(color: Colors.purpleAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    borderSide: BorderSide(color: Colors.purpleAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Categories",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 10),
              Row(
                children: categories.map((cat) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (cat['name'] == 'Men') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const MenPage()),
                          );
                        } else if (cat['name'] == 'Women') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const WomenPage()),
                          );
                        }else if (cat['name'] == 'Kids') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ChildrenPage()),
                          );
                        }
                      },
                      child: Container(
                        height: 120,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
gradient: LinearGradient(
  colors: cat['name'] == 'Men'
      ? [Colors.blue, Colors.lightBlue]
      : cat['name'] == 'Women'
          ? [Colors.pink, Colors.pinkAccent]
          : [Colors.orange, Colors.deepOrangeAccent], 
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
),

                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Image.network(
                                  cat['image']!,
                                  height: 90,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 16,
                              bottom: 20,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat['name']!,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    cat['count']!,
                                    style:
                                        const TextStyle(color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const Text(
                "Most searched",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 6,
                    mainAxisSpacing: 6,
                    childAspectRatio: 0.70,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.network(
                              product['image']!,
                              height: 500,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Text(
                              product['name']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 6.0),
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
            ],
          ),
        ),
      ),
    );
  }
}
