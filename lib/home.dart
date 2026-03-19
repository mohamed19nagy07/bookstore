import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  int selindx = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const CategoryScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[selindx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selindx,
        onTap: (val) {
          setState(() {
            selindx = val;
          });
        },

        selectedItemColor: Color(0xff54408C),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_sharp),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_rounded),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class dataModel {
  String imageUrl;
  String discount;
  dataModel({required this.imageUrl, required this.discount});
}

class hometop {
  String imageUrl;
  String title;
  String price;
  hometop({required this.imageUrl, required this.title, required this.price});
}

class authors {
  String imageUrl;
  String name;
  String title;
  authors({required this.imageUrl, required this.name, required this.title});
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<dataModel> data = [
      dataModel(
        imageUrl: 'assets/images/thetrials.png',
        discount: 'Discout 25%',
      ),
      dataModel(
        imageUrl: 'assets/images/thesubtleart.png',
        discount: 'Discout 5%',
      ),
    ];
    List<hometop> hometopdata = [
      hometop(
        imageUrl: 'assets/images/thekiterunner.png',
        title: 'The Kit runner',
        price: "\$14.99",
      ),
      hometop(
        imageUrl: 'assets/images/thesubtleart.png',
        title: 'The Subtle Art',
        price: "\$20.99",
      ),
      hometop(
        imageUrl: 'assets/images/theartofwarr.png',
        title: 'The Art of War',
        price: "\$14.99",
      ),
      hometop(
        imageUrl: 'assets/images/thekiterunner.png',
        title: 'The Kit runner',
        price: "\$14.99",
      ),
      hometop(
        imageUrl: 'assets/images/thesubtleart.png',
        title: 'The Subtle Art',
        price: "\$20.99",
      ),
      hometop(
        imageUrl: 'assets/images/theartofwarr.png',
        title: 'The Art of War',
        price: "\$14.99",
      ),
    ];
    List<String> vendors = [
      'assets/images/WS.png',
      'assets/images/kuromi.png',
      'assets/images/gooday.png',
      'assets/images/crane&co.png',
      'assets/images/WS.png',
      'assets/images/kuromi.png',
      'assets/images/gooday.png',
      'assets/images/crane&co.png',
    ];
    List<authors> auth = [
      authors(
        imageUrl: 'assets/images/john.png',
        name: "John Freeman",
        title: "Writer",
      ),
      authors(
        imageUrl: 'assets/images/richard.png',
        name: "Richard Perston",
        title: "Writer",
      ),
      authors(
        imageUrl: 'assets/images/abraham.png',
        name: "Abraham verghese",
        title: "Novelist",
      ),
      authors(
        imageUrl: 'assets/images/john.png',
        name: "John Freeman",
        title: "Writer",
      ),
      authors(
        imageUrl: 'assets/images/richard.png',
        name: "Richard Perston",
        title: "Writer",
      ),
      authors(
        imageUrl: 'assets/images/abraham.png',
        name: "Abraham verghese",
        title: "Novelist",
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Icon(Icons.search),
            Text(
              "Home",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed("notification");
              },
              icon: Icon(Icons.notifications_none),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  child: Column(
                    children: [
                      CarouselSlider(
                        options: CarouselOptions(
                          height: 160,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16 / 9,
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enableInfiniteScroll: true,
                          autoPlayAnimationDuration: Duration(
                            milliseconds: 800,
                          ),
                          viewportFraction: 0.8,
                        ),
                        items: data.map((i) {
                          return Builder(
                            builder: (BuildContext context) {
                              return Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(122, 74, 68, 89),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: EdgeInsets.all(10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Special Offer",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                              ),
                                            ),
                                            Text(
                                              i.discount,
                                              style: TextStyle(fontSize: 15),
                                            ),
                                            SizedBox(height: 10),
                                            ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Color(
                                                  0xff54408c,
                                                ),
                                                foregroundColor: Colors.white,
                                              ),
                                              child: Text("Order Now"),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 5),
                                        child: Image.asset(
                                          i.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Top of Week",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See all",
                              style: TextStyle(
                                fontSize: 15,
                                color: Color(0xff54408C),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 180,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: hometopdata.length,
                          itemBuilder: (context, index) {
                            return Container(
                              width: 120,
                              child: InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.white,
                                    context: context,
                                    builder: (context) {
                                      return Container(
                                        height: 600,
                                        child: Column(
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: Image.asset(
                                                hometopdata[index].imageUrl,
                                              ),
                                            ),
                                            Expanded(
                                              flex: 3,
                                              child: Padding(
                                                padding: EdgeInsets.all(15),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          hometopdata[index]
                                                              .title,
                                                          style: TextStyle(
                                                            fontSize: 20,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        Icon(
                                                          Icons.heart_broken,
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 5),
                                                    Image.asset(
                                                      'assets/images/gooday.png',
                                                    ),
                                                    SizedBox(height: 5),
                                                    Text(
                                                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                                                      style: TextStyle(
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    Text(
                                                      "Review",
                                                      style: TextStyle(
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Icons.star,
                                                          color: Colors.amber,
                                                        ),
                                                        Icon(
                                                          Icons.star,
                                                          color: Colors.amber,
                                                        ),
                                                        Icon(
                                                          Icons.star,
                                                          color: Colors.amber,
                                                        ),
                                                        Icon(
                                                          Icons.star,
                                                          color: Colors.amber,
                                                        ),
                                                        Icon(
                                                          Icons.star,
                                                          color: Colors.black,
                                                        ),
                                                        Text("(4.0)"),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10),
                                                    Row(
                                                      spacing: 10,
                                                      children: [
                                                        CircleAvatar(
                                                          radius: 15,
                                                          backgroundColor:
                                                              const Color(
                                                                0xffE8E8E8,
                                                              ),
                                                          child: Text("-"),
                                                        ),
                                                        Text("1"),
                                                        CircleAvatar(
                                                          radius: 15,
                                                          backgroundColor:
                                                              Color(0xff54408C),
                                                          child: Text(
                                                            "+",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          hometopdata[index]
                                                              .price,
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xff54408C,
                                                            ),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10),
                                                    Row(
                                                      spacing: 10,
                                                      children: [
                                                        Expanded(
                                                          flex: 2,
                                                          child: MaterialButton(
                                                            onPressed: () {},
                                                            color: Color(
                                                              0xff54408C,
                                                            ),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    20,
                                                                  ),
                                                            ),
                                                            child: Text(
                                                              "Continue shopping",
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: MaterialButton(
                                                            onPressed: () {},
                                                            color: Color(
                                                              0xffFAF9FD,
                                                            ),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    20,
                                                                  ),
                                                            ),
                                                            child: Text(
                                                              "View cart",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xff54408C,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Column(
                                  children: [
                                    Image.asset(
                                      hometopdata[index].imageUrl,
                                      height: 120,
                                      width: 100,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(hometopdata[index].title),
                                    Text(hometopdata[index].price),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Best Vendors",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See all",
                              style: TextStyle(
                                fontSize: 15,
                                color: Color(0xff54408C),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: vendors.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(left: 10, right: 10),
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color.fromARGB(255, 236, 235, 235),
                              ),

                              child: Center(
                                child: Image.asset(
                                  vendors[index],
                                  width: 80,
                                  height: 80,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Authors",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See all",
                              style: TextStyle(
                                fontSize: 15,
                                color: Color(0xff54408C),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 200,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: vendors.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    auth[index].imageUrl,
                                    width: 150,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        auth[index].name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        auth[index].title,
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class catsdata {
  String imageUrl;
  String title;
  String price;
  catsdata({required this.imageUrl, required this.title, required this.price});
}

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> categories = [
      "All",
      "Novels",
      "Self Love",
      "Science",
      "Romantic",
    ];
    List<catsdata> catdata = [
      catsdata(
        imageUrl: 'assets/images/thedavinciB.png',
        title: "The Da vinci Code",
        price: "\$19.99",
      ),
      catsdata(
        imageUrl: 'assets/images/carriefisherB.png',
        title: "Carrie Fisher",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/thegoodsister.png',
        title: "The Good Sister",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/thewaitingB.png',
        title: "The Waiting",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/whereareyouB.png',
        title: "Where Are You",
        price: "\$27.99",
      ),
      catsdata(
        imageUrl: 'assets/images/brightyoungB.png',
        title: "Bright Young Women",
        price: "\$12.99",
      ),
      catsdata(
        imageUrl: 'assets/images/thedavinciB.png',
        title: "The Da vinci Code",
        price: "\$19.99",
      ),
      catsdata(
        imageUrl: 'assets/images/carriefisherB.png',
        title: "Carrie Fisher",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/thegoodsister.png',
        title: "The Good Sister",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/thewaitingB.png',
        title: "The Waiting",
        price: "\$27.12",
      ),
      catsdata(
        imageUrl: 'assets/images/whereareyouB.png',
        title: "Where Are You",
        price: "\$27.99",
      ),
      catsdata(
        imageUrl: 'assets/images/brightyoungB.png',
        title: "Bright Young Women",
        price: "\$12.99",
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Icon(Icons.search),
            Text(
              "Category",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed("notification");
              },
              icon: Icon(Icons.notifications_none),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.center,
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          fontWeight: (index == 0)
                              ? FontWeight.bold
                              : FontWeight.w300,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                childAspectRatio: 0.8
              ),
              itemCount: catdata.length,
              itemBuilder:(context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(catdata[index].imageUrl, height: 150,),
                      Text(catdata[index].title , style: TextStyle(fontWeight: FontWeight.bold),),
                      Text(catdata[index].price , style: TextStyle(color: Color(0xff54408C)))

                    ],
                  )
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class PorfileData {
  String title;
  IconData icon;
  PorfileData({required this.title, required this.icon});
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<PorfileData> pdata = [
      PorfileData(title: "My Accont", icon: Icons.person),
      PorfileData(title: "Address", icon: Icons.location_on),
      PorfileData(title: "Offers & Promos", icon: Icons.fireplace),
      PorfileData(title: "Your Favorites", icon: Icons.heart_broken),
      PorfileData(title: "Order History", icon: Icons.list_alt),
      PorfileData(title: "Help Center", icon: Icons.chat_sharp),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              "Profile",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Divider(),
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,

                  children: [
                    CircleAvatar(child: Icon(Icons.person)),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "John Doe",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "(+1) 234 567 890",
                          style: TextStyle(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil("login", (route) => false);
                  },
                  child: Text("Logout", style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: pdata.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: const Color.fromARGB(
                              255,
                              246,
                              241,
                              255,
                            ),
                            child: Icon(pdata[index].icon),
                          ),
                          SizedBox(width: 20),
                          Text(
                            pdata[index].title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Icon(Icons.arrow_forward_ios, color: Colors.grey),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CartData {
  String imageUrl;
  String title;
  double price;
  int count;
  CartData({
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.count,
  });
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartState();
}

class _CartState extends State<CartScreen> {
  List<CartData> cData = [
    CartData(
      imageUrl: "assets/images/brightyoung.png",
      title: "Regular Fit Slogan",
      price: 20.99,
      count: 2,
    ),
    CartData(
      imageUrl: "assets/images/whereareyou.png",
      title: "where are you",
      price: 27.12,
      count: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 120,
              children: [
                Text(
                  "My Cart",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed("notification");
                  },
                  icon: Icon(Icons.notifications_none),
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cData.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(cData[index].imageUrl, height: 70),
                            SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cData[index].title,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 30),
                                Text(
                                  "\$ ${cData[index].price}",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Icon(Icons.delete, color: Colors.red, size: 15),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                    minimumSize: Size(20, 20),
                                    side: BorderSide(
                                      width: 1,
                                      color: Color(0xff5f33E1),
                                    ),
                                    shape: RoundedRectangleBorder(),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      cData[index].count++;
                                    });
                                  },
                                  child: Text(
                                    "+",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                Text("${cData[index].count}"),
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                    side: BorderSide(
                                      width: 1,
                                      color: Color(0xff5f33E1),
                                    ),
                                    shape: RoundedRectangleBorder(),
                                    minimumSize: Size(20, 20),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (cData[index].count != 0)
                                        cData[index].count--;
                                    });
                                  },
                                  child: Text(
                                    "-",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Sub-total", style: TextStyle(color: Colors.grey)),
                      Text(
                        "\$ ${(cData[0].count * cData[0].price) + (cData[1].count * cData[1].price)}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("VAT (%)", style: TextStyle(color: Colors.grey)),
                      Text(
                        "\$ 0.00",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Shipping fee",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        "\$ 30",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Divider(),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "\$ ${(cData[0].count * cData[0].price) + (cData[1].count * cData[1].price) + 30}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: EdgeInsets.all(10),
                      minimumSize: Size(double.infinity, 55),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Text(
                          "Go To Chechout",
                          style: TextStyle(color: Colors.white),
                        ),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
