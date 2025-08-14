import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Recipe {
  final String imageUrl;
  final String title;
  final String description;
  final int id;
  final String category;
  final int cookingTime;
  final String difficulty;

  Recipe({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.id,
    required this.category,
    required this.cookingTime,
    required this.difficulty,
  });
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
  final List<Recipe> recipes = [
    Recipe(
      id: 1001,
      imageUrl: 'assets/pics/mandi.png',
      title: 'Mandi',
      description: 'A classic Full Mandi dish.',
      category: 'Middle Eastern',
      cookingTime: 45,
      difficulty: 'Medium',
    ),
    Recipe(
      id: 1237,
      imageUrl: 'assets/pics/shwarma.png',
      title: 'Shawarma',
      description: 'Delicious chicken shawarma with garlic sauce.',
      category: 'Middle Eastern',
      cookingTime: 20,
      difficulty: 'Easy',
    ),
    Recipe(
      id: 1457,
      imageUrl: 'assets/pics/pizza.png',
      title: 'Pizza',
      description: 'A mouth-watering pizza with fresh toppings.',
      category: 'Italian',
      cookingTime: 30,
      difficulty: 'Medium',
    ),
    Recipe(
      id: 2571,
      imageUrl: 'assets/pics/shawaichicken.png',
      title: 'Shawai Chicken',
      description: 'Juicy grilled chicken with spices.',
      category: 'Grilled',
      cookingTime: 25,
      difficulty: 'Easy',
    ),
    Recipe(
      id: 3001,
      imageUrl: 'assets/pics/karimeen.png',
      title: 'Karimeen Fry',
      description: 'Crispy fried Karimeen fish with spices.',
      category: 'Seafood',
      cookingTime: 35,
      difficulty: 'Hard',
    ),
    Recipe(
      id: 3215,
      imageUrl: 'assets/pics/combo.png',
      title: 'Combo Meal',
      description: 'A perfect combo meal with burger and cola.',
      category: 'Combo',
      cookingTime: 40,
      difficulty: 'Medium',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        child: ListView.separated(
          itemCount: recipes.length,
          separatorBuilder: (context, index) =>
              Divider(color: Colors.grey[300], thickness: 1, height: 1),
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return RecipeTile(
              recipe: recipe,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You selected ${recipe.title}!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              onDoubleTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Double tap: ${recipe.title} added to cart!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              onLongPress: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Recipe Details"),
                    content: Text(
                      "Recipe: ${recipe.title}\n"
                      "Category: ${recipe.category}\n"
                      "Cooking Time: ${recipe.cookingTime} mins\n"
                      "Difficulty: ${recipe.difficulty}\n"
                      "Description: ${recipe.description}",
                    ),
                    actions: [
                      TextButton(
                        child: Text("Close"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class RecipeTile extends StatelessWidget {
  final Recipe recipe;
  final double imageHeight;
  final double imageWidth;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onLongPress;
  final Function(ScaleUpdateDetails)? onScaleUpdate;

  const RecipeTile({
    required this.recipe,
    this.imageHeight = 150.0,
    this.imageWidth = 150.0,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onScaleUpdate,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      onScaleUpdate: onScaleUpdate,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(color: Colors.transparent),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: SizedBox(
                height: imageHeight,
                width: imageWidth,
                child: Image.asset(recipe.imageUrl, fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    recipe.description,
                    style: TextStyle(fontSize: 12.0, color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.0),
                  Row(
                    children: [
                      Icon(Icons.category, size: 12, color: Colors.blue),
                      SizedBox(width: 4),
                      Text(
                        recipe.category,
                        style: TextStyle(fontSize: 10.0, color: Colors.blue),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.timer, size: 12, color: Colors.orange),
                      SizedBox(width: 4),
                      Text(
                        '${recipe.cookingTime}min',
                        style: TextStyle(fontSize: 10.0, color: Colors.orange),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.0),
                  Row(
                    children: [
                      Icon(Icons.star, size: 12, color: Colors.green),
                      SizedBox(width: 4),
                      Text(
                        recipe.difficulty,
                        style: TextStyle(fontSize: 10.0, color: Colors.green),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    'ID: ${recipe.id}',
                    style: TextStyle(fontSize: 10.0, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('❤️ ${recipe.title} added to favorites!'),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.pink,
                      ),
                    );
                  },
                  onDoubleTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '💔 ${recipe.title} removed from favorites!',
                        ),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.grey,
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.grey[400],
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("🛒 Add to Cart"),
                        content: Text("Add ${recipe.title} to your cart?"),
                        actions: [
                          TextButton(
                            child: Text("Cancel"),
                            onPressed: () => Navigator.pop(context),
                          ),
                          TextButton(
                            child: Text("Add"),
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '🛒 ${recipe.title} added to cart!',
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                  onLongPress: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '🚀 ${recipe.title} added to cart instantly!',
                        ),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.add, color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
