import 'package:bloc_eg/model/product_model.dart';
import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/screens/discount.dart';
import 'package:bloc_eg/util/share_data.dart';
import 'package:bloc_eg/viewmodel/favorite_provider.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_bloc.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_state.dart';
import 'package:bloc_eg/widgets/category_filter.dart';
import 'package:bloc_eg/widgets/product_grid.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  static Color _primaryPink = Color(0xFFE91E63);
  ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';
  String selectedCategory = 'All';
  List<ProductModel> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text;
      });
    });
  }

  void _loadProducts() async {
    products = await ApiService().getAllProducts();
    setState(() {});
  }

  void _onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        leading: Icon(Icons.menu, size: 30, color: Color(0xFF424242)),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=60'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi ${ShareData.username}",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 5),
            Text(
              'Choose your favourite shoe',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  prefixIcon: Icon(Icons.search),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      width: 1,
                      color: Color.fromARGB(222, 255, 255, 255),
                    ),
                  ),
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: CategoryFilterList(
                      onCategorySelected: _onCategorySelected,
                      selectedCategory: selectedCategory,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            SizedBox(width: double.infinity, child: Carousel()),
            Expanded(
              child: BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is ProductLoaded) {
                    var filteredProducts = state.productList.toList();

                    if (selectedCategory != 'All') {
                      filteredProducts = filteredProducts
                          .where((p) => (p.category ?? '') == selectedCategory)
                          .toList();
                    }

                    if (searchQuery.isNotEmpty) {
                      filteredProducts = filteredProducts
                          .where(
                            (p) => (p.title ?? '').toLowerCase().contains(
                              searchQuery.toLowerCase(),
                            ),
                          )
                          .toList();
                    }
                    if (filteredProducts.isEmpty) {
                      return Center(
                        child: Text(
                          "No products found.",
                          style: TextStyle(fontSize: 16),
                        ),
                      );
                    }
                    return ProductGrid(products: filteredProducts);
                  } else if (state is ProductError) {
                    return Center(child: Text('Error: ${state.error}'));
                  }
                  return SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
