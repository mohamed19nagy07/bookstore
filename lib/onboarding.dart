import 'package:flutter/material.dart';

class dataModel {
  String imageUrl;
  String title;
  String description;
  dataModel({
    required this.imageUrl,
    required this.title,
    required this.description,
  });
}

class onBoarding extends StatefulWidget {
  const onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

class _onBoardingState extends State<onBoarding> {
  List<dataModel> data = [
    dataModel(
      imageUrl: 'assets/images/pageview1.png',
      title: 'Now reading books will be easier',
      description:
          'Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.',
    ),
    dataModel(
      imageUrl: 'assets/images/pageview2.png',
      title: 'Your Bookish Soulmate Awaits',
      description:
          'Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.',
    ),
    dataModel(
      imageUrl: 'assets/images/pageview3.png',
      title: 'Start Your Adventure',
      description:
          "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
    ),
  ];

  final PageController _controller = PageController();
  int _currindx = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, "login"),
                  child: const Text("Skip"),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (value) {
                    setState(() {
                      _currindx = value;
                    });
                  },
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(item.imageUrl, height: 300),
                        const SizedBox(height: 20),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            item.description,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  Icon(
                    Icons.circle,
                    size: (_currindx == 0) ? 12 : 10,
                    color: (_currindx == 0) ? Color(0xff54408C) : Colors.grey,
                  ),
                  Icon(
                    Icons.circle,
                    size: (_currindx == 1) ? 12 : 10,
                    color: (_currindx == 1) ? Color(0xff54408C) : Colors.grey,
                  ),
                  Icon(
                    Icons.circle,
                    size: (_currindx == 2) ? 12 : 10,
                    color: (_currindx == 2) ? Color(0xff54408C) : Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff54408C),
                  minimumSize: Size(double.infinity, 50),
                
                ),
                onPressed: () {
                  if (_currindx == 2) {
                    Navigator.pushReplacementNamed(context, "login");
                  } else {
                    _controller.nextPage(
                      duration: Duration(milliseconds: 100),
                      curve: Curves.easeIn,
                    );
                  }
                },
              child:Text((_currindx == 2) ? "Get Started" : "Continue",style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 60)
            ],
          ),
        ),
      ),
    );
  }
}
