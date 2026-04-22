import 'package:e_commerce_app/screens/home/item_category.dart';
import 'package:e_commerce_app/screens/home/item_product.dart';
import 'package:e_commerce_app/screens/home/widgets/item_banner.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> banners = ["banner1.jpg", "banner2.jpg"];
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.all(10),
          child: Image.asset("assets/images/logo.png"),
        ),
        title: Text("E-commerce Platform"),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Badge(
              label: Text("3"),
              child: Icon(Icons.notifications_outlined, size: 28),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Card(
            margin: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search",
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.filter_list),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                // SearchBox
                SizedBox(
                  height: 150,
                  width: 300,
                  child: PageView(
                    onPageChanged: (value) {
                      setState(() {
                        currentPage = value;
                      });
                    },
                    children: [
                      for (String banner in banners) ItemBanner(image: banner),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 7,
                    children: [
                      for (int index = 0; index < banners.length; index++)
                        AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: currentPage == index ? 12 : 8,
                          width: currentPage == index ? 12 : 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentPage == index
                                ? Colors.grey
                                : Colors.grey.shade400,
                          ),
                        ),
                    ],
                  ),
                ),

                // Categories
                ListTile(
                  title: Text("Categories"),
                  trailing: Text(
                    "SHOW ALL",
                    style: TextStyle(color: Colors.indigo),
                  ),
                ),
                SizedBox(
                  height: 100,
                  child: ListView(
                    padding: EdgeInsets.only(left: 5, right: 5),
                    scrollDirection: Axis.horizontal,
                    children: [
                      ItemCategory(
                        image: "beauty.png",
                        label: "Beauty",
                        color: Colors.orange,
                      ),
                      ItemCategory(
                        image: "body.png",
                        label: "Body",
                        color: Colors.indigo,
                      ),
                      ItemCategory(
                        image: "electronics.png",
                        label: "Electronics",
                        color: Colors.green,
                      ),
                      ItemCategory(
                        image: "kitchen.png",
                        label: "Kitchen",
                        color: Colors.blueAccent,
                      ),
                      ItemCategory(
                        image: "medical.png",
                        label: "Medical",
                        color: Colors.deepOrange,
                      ),
                      ItemCategory(
                        image: "sports.png",
                        label: "Sports",
                        color: Colors.lightBlue,
                      ),
                      ItemCategory(
                        image: "fashion.png",
                        label: "Fashion.png",
                        color: Colors.amber,
                      ),
                    ],
                  ),
                ),

                ListTile(
                  title: Text("Products"),
                  trailing: Text(
                    "SHOW ALL",
                    style: TextStyle(color: Colors.indigo),
                  ),
                ),

                GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  children: [
                    ItemProduct(
                      image: "camera.jpg",
                      title:
                          "Professional DSLR Camera for Photography and Videography",
                      price: "30,000",
                    ),
                    ItemProduct(
                      image: "laptop.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "laptop2.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "camera.jpg",
                      title:
                          "Professional DSLR Camera for Photography and Videography",
                      price: "30,000",
                    ),
                    ItemProduct(
                      image: "laptop.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "laptop2.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "camera.jpg",
                      title:
                          "Professional DSLR Camera for Photography and Videography",
                      price: "30,000",
                    ),
                    ItemProduct(
                      image: "laptop.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "laptop2.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "camera.jpg",
                      title:
                          "Professional DSLR Camera for Photography and Videography",
                      price: "30,000",
                    ),
                    ItemProduct(
                      image: "laptop.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                    ItemProduct(
                      image: "laptop2.jpg",
                      title: "HP Gaming Laptop i9 16GB RAM 2.4GH Processor",
                      price: "2,00,000",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
