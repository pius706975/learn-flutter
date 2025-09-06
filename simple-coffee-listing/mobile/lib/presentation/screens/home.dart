import 'package:flutter/material.dart';
import '../components/card.dart';
import '../../models/post.dart';
import '../../presentation/components/button.dart';
import '../../services/api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Post> posts = [];
  bool isLoading = true;
  String selectedFilter = "all";

  @override
  void initState() {
    super.initState();
    loadCoffees();
  }

  Future<void> loadCoffees() async {
    try {
      final coffees = await ApiService.fetchCoffees();
      setState(() {
        posts = coffees;
        isLoading = false;
      });
      print("Data fetched successfully: ${coffees.length} items");
    } catch (e) {
      print(e);
      setState(() => isLoading = false);
    }
  }

  List<Post> get filteredPosts {
    if (selectedFilter == 'available') {
      return posts.where((post) => post.available == true).toList();
    }

    return posts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Coffee Listing App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : posts.isEmpty
            ? const Center(child: Text("No coffees available"))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Our Coffees",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Introducing our Coffee Collection, a selection of unique coffees from different roast types and origins.",
                    style: TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      CoffeeFilterButton(
                        label: "All Products",
                        isSelected: selectedFilter == "all",
                        onPressed: () => setState(() => selectedFilter = "all"),
                      ),
                      const SizedBox(width: 8),
                      CoffeeFilterButton(
                        label: "Available Now",
                        isSelected: selectedFilter == "available",
                        onPressed: () =>
                            setState(() => selectedFilter = "available"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.9,
                          ),
                      itemCount: filteredPosts.length,
                      itemBuilder: (context, index) {
                        return CardCoffee(post: filteredPosts[index]);
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
