import 'package:flutter/material.dart';

List<String> images = [
  "assets/w4-s2/bird.jpg",
  "assets/w4-s2/bird2.jpg",
  "assets/w4-s2/insect.jpg",
  "assets/w4-s2/girl.jpg",
  "assets/w4-s2/man.jpg",
];

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ? // it is used to hide the debug banner in the app
      home: const ImageGallery(),
    ));

class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key});

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  int currentIndex = 0;

  void goToPrevious() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        // Wrap around to the last image
        currentIndex = images.length - 1;
      }
    });
  }

  void goToNext() {
    setState(() {
      if (currentIndex < images.length - 1) {
        currentIndex++;
      } else {
        // Wrap around to the first image
        currentIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: goToPrevious,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: goToNext,
            ),
          ),
        ],
      ),
      body: SizedBox.expand(
        child: Image.asset(
          images[currentIndex],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
