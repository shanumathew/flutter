import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Catalog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Recipe Catalog App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: <Widget>[
            RecipeTile(
              imageUrl: 'assets/pics/mandi.png',
              title: 'Mandi',
              description: 'A classic Full Mandi dish.',
              isAsset: true,
            ),
            RecipeTile(
              imageUrl: 'assets/pics/shwarma.png',
              title: 'Shawarma',
              description: 'Delicious chicken shawarma with garlic sauce.',
              isAsset: true,
            ),
            RecipeTile(
              imageUrl: 'assets/pics/pizza.png',
              title: 'pIzza',
              description: 'A mouth-watering pizza with fresh toppings.',
              isAsset: true,
            ),
            RecipeTile(
              imageUrl: 'assets/pics/shawaichicken.png',
              title: 'shawai Chicken',
              description: 'Juicy grilled chicken with spices.',
              isAsset: true,
            ),
            RecipeTile(
              imageUrl: 'assets/pics/karimeen.png',
              title: 'Karimeen Fry',
              description: 'Crispy fried Karimeen fish with spices.',
              isAsset: true,
            ),
            RecipeTile(
              imageUrl: 'assets/pics/combo.png',
              title: 'Combo Meal',
              description: 'A perfect combo meal with rice and curry.',
              isAsset: true,
            ),
          ],
        ),
      ),
    );
  }
}

class RecipeTile extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final double imageHeight;
  final double imageWidth;
  final bool isAsset;

  const RecipeTile({
    required this.imageUrl,
    required this.title,
    required this.description,
    this.imageHeight = 150.0,
    this.imageWidth = 150.0,
    this.isAsset = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: SizedBox(
              height: imageHeight,
              width: imageWidth,
              child: isAsset
                  ? Image.asset(imageUrl, fit: BoxFit.cover)
                  : Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4.0),
                Text(
                  description,
                  style: TextStyle(fontSize: 12.0, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.0),
                Text(
                  '\$5.55',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.favorite_border,
                  color: Colors.grey[400],
                  size: 20,
                ),
              ),
              SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
