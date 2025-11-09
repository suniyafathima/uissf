
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
            scrollDirection : Axis.vertical,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 200),
            child: Column(
              children: [
                Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 16),
                 child: Column(
                    children: [
                      const SizedBox(height: 10),
                  ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: _ImageCarousel(), 
                      ),
                      const SizedBox(height: 20),
                  
                      // Total Amount Card
                     Stack(
                    clipBehavior: Clip.none, 
                    children: [
                      Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006C5F), Color(0xFF007C70)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                              Text(
                                "Total Amount",
                                style: TextStyle(
                                  color: Colors.yellow,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "₹ 4208538",
                                style: TextStyle(
                                  color: Colors.yellow,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          ],
                        ),
                      ),
                  
                      Positioned(
                        bottom: -15,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 100),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: const Color(0xFF007C70), width: 1.5
                            ),),
                            child: const Text(
                              "Donors : 13382",
                              style: TextStyle(
                                color: Color(0xFF007C70),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                      const SizedBox(height: 30),
                  
                      // Quick Pay
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "💸 Quick Pay",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _AmountButton(amount: "₹ 1111"),
                              _AmountButton(amount: "₹ 4444"),
                              _AmountButton(amount: "₹ 5555"),
                              _AmountButton(amount: "₹ 11111"),
                            ],
                          ),
                        
                        ],
                      ),
                  
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              
                  // Today's Toppers Section
                  Stack(
                     clipBehavior: Clip.none,
                    children: [
                    Container(
                      width: MediaQuery.of(context).size.width+3,
                      color: const Color(0xFFFDF6D5),
                      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "🏅 Today's Toppers",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 20),
                        DefaultTabController(
                          length: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TabBar(
                                 dividerColor: Colors.transparent,
                                 indicatorColor: Colors.teal,
                                labelColor: Colors.teal,
                                 unselectedLabelColor: Colors.teal, 
                                indicatorWeight: 1,
                                 indicatorPadding: EdgeInsets.zero,
                                tabs: [
                                  Tab(text: "Contributors"),
                                  Tab(text: "State"),
                                  Tab(text: "District"),
                                ],
                              ),
                        
                              const SizedBox(height: 20),
                        
                              SizedBox(
                                 height: 200, 
                                child: TabBarView(
                                  children: [
                                    // Contributors Tab
                                    Center(
                                      child: Text(
                                        "No contributors data",
                                        style: TextStyle(color: Colors.grey, fontSize: 16),
                                      ),
                                    ),
                              
                                    // State Tab
                                    Center(
                                      child: Text(
                                        "No state data",
                                        style: TextStyle(color: Colors.grey, fontSize: 16),
                                      ),
                                    ),
                              
                                    // District Tab
                                    Center(
                                      child: Text(
                                        "No district data",
                                        style: TextStyle(color: Colors.grey, fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                        ],
                      ),
                    ),
                    
                     Positioned(
                        bottom: -60,
                        left: 40,
                        right: 40,
                        child: Center(
                          child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006C5F), Color(0xFF007C70)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 10),
                          child: Column(
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.headset, color: Colors.yellow, size: 26),
                              SizedBox(width: 10),
                              Text(
                                "Contact Us",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.yellow,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "Our Support Team\nIs Here To Help You!",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          
                          // Buttons Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                 margin:
                                      const EdgeInsets.symmetric(horizontal: 1),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4,horizontal: 30),
                                decoration: BoxDecoration(
                                  color: Colors.yellow,
                                  borderRadius: BorderRadius.circular(30),
                                 
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.phone,
                                        color: Colors.red, size: 20),
                                    SizedBox(width: 6),
                                    Text(
                                      "Phone",
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 1),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.yellow,
                                    borderRadius: BorderRadius.circular(30),
                                    
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.phone,
                                          color: Colors.red, size: 20),
                                      SizedBox(width: 6),
                                      Text(
                                        "WhatsApp",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                        ),
                
                      ),
                        ),
                      ),
                    
              ]),
              
                  const SizedBox(height: 20),
              ],
            ),
          ),
          
        ),
      ),
    );
  }
}

class _AmountButton extends StatelessWidget {
  final String amount;
  const _AmountButton({required this.amount});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.teal, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
        ),
      ),
    );
  }
}


class _ImageCarousel extends StatefulWidget {
  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  int activeIndex = 0;

  final List<String> images = [
    'assets/image/1.jpg',
    'assets/image/2.jpg',
    'assets/image/3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          items: images.map((imagePath) {
            return Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
            );
          }).toList(),
          options: CarouselOptions(
            height: 180,
            autoPlay: true,
            viewportFraction: 1.0,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            onPageChanged: (index, reason) {
              setState(() => activeIndex = index);
            },
          ),
        ),
        Positioned(
          bottom: 10,
          child: AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: images.length,
            effect: ScrollingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.white,
              dotColor: Colors.white54,
            ),
          ),
        ),
      ],
    );
  }
}
