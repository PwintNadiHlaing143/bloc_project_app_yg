import 'package:bloc_eg/model/product_model.dart';
import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/viewmodel/favorite_provider.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_bloc.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_event.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_state.dart';
import 'package:bloc_eg/widgets/product_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  static Color _primaryPink = Color(0xFFE91E63);

  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              backgroundColor: Colors.transparent,
              elevation: 0,
              automaticallyImplyLeading: false,
              leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back),
              ),
              title: Center(child: Text('Search')),
            ),

            SizedBox(height: 10),

            // --- Search Bar ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey, width: 2),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Icons.tune, size: 24, color: Colors.black87),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            Expanded(
              child: BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is ProductLoaded) {
                    var filteredProducts = state.productList.toList();

                    if (searchQuery.isNotEmpty) {
                      filteredProducts = filteredProducts
                          .where(
                            (p) => (p.title ?? '').toLowerCase().contains(
                              searchQuery,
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

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.0,
                            vertical: 10,
                          ),
                          child: Text(
                            'Found ${filteredProducts.length} Items',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Expanded(
                          child: ProductGrid(products: filteredProducts),
                        ),
                      ],
                    );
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
