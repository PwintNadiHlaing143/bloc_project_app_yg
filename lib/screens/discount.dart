import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Carousel extends StatelessWidget {
  Carousel({super.key});
  final List<String> promoImages = [
    'https://images.unsplash.com/photo-1695634504224-e0fee59f6595?ixlib=rb-4.1.0&auto=format&fit=crop&q=60&w=500',
    'https://media.istockphoto.com/id/1458639401/photo/red-lipstick-close-up-on-pink-background.webp?a=1&b=1&s=612x612&w=0&k=20&c=eem65oPoDCW2mr9WN2cQ-bR3qJu8OfDy2kn9fXrr5Es=',
    'https://media.istockphoto.com/id/1410657733/photo/3d-illustration-cosmetic-lipstick-mockup-of-various-styles.webp?a=1&b=1&s=612x612&w=0&k=20&c=XWHo7r4cndmc3r1gv9U9FfykaHhuUeYsbZhmA3Nx5_U=',
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 200,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 2),
        autoPlayAnimationDuration: Duration(milliseconds: 500),
        enlargeCenterPage: true,
        viewportFraction: 0.95,
        pauseAutoPlayOnTouch: true,
      ),
      items: promoImages.map((imageUrl) {
        return Builder(
          builder: (BuildContext context) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  Image.network(
                    imageUrl,
                    width: double.infinity, // full width
                    height: 200,
                    fit: BoxFit.cover,
                  ),

                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      width: 70,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      child: Text(
                        'Up to 50% Off',
                        style: TextStyle(
                          color: Color.fromARGB(255, 160, 34, 76),
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                        minimumSize: Size(120, 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        'Shop now',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
