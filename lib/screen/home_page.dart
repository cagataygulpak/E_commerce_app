import 'dart:convert';
import 'dart:async';
import 'package:e_commerce_app/widgets/home_appbar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../components/app_drawer.dart';
import '../model/product_model.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_category_filters.dart';
import '../widgets/home_banner.dart';
import '../widgets/home_product_grid.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Products> products = [];
  List<String> categories = ['All'];
  String selectedCategory = 'All';
  String searchQuery = '';

  bool isLoading = true;
  bool isFetchingMore = false;
  bool isCategoriesLoading = true;

  int skip = 0;
  final int limit = 10;
  bool hasMore = true;

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    fetchCategories();
    fetchProducts(isRefresh: true);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (hasMore && !isLoading && !isFetchingMore) {
          fetchProducts(isRefresh: false);
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> fetchCategories() async {
    const url = 'https://dummyjson.com/products/categories';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          categories = ['All'];
          for (var item in data) {
            if (item is Map) {
              categories.add(item['slug'].toString());
            } else {
              categories.add(item.toString());
            }
          }
          isCategoriesLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching categories: $e');
      setState(() => isCategoriesLoading = false);
    }
  }

  Future<void> fetchProducts({required bool isRefresh}) async {
    if (isRefresh) {
      setState(() {
        skip = 0;
        isLoading = true;
        hasMore = true;
        products.clear();
      });
    } else {
      setState(() => isFetchingMore = true);
    }

    String url = '';
    if (searchQuery.isNotEmpty) {
      url = 'https://dummyjson.com/products/search?q=$searchQuery&limit=$limit&skip=$skip';
    } else if (selectedCategory != 'All') {
      url = 'https://dummyjson.com/products/category/$selectedCategory?limit=$limit&skip=$skip';
    } else {
      url = 'https://dummyjson.com/products?limit=$limit&skip=$skip';
    }

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final productModel = ProductModel.fromJson(jsonData);

        setState(() {
          if (isRefresh) {
            products = productModel.products ?? [];
          } else {
            products.addAll(productModel.products ?? []);
          }
          skip += limit;
          hasMore = products.length < (productModel.total ?? 0);
          isLoading = false;
          isFetchingMore = false;
        });
      } else {
        setState(() {
          isLoading = false;
          isFetchingMore = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        isFetchingMore = false;
      });
    }
  }

  void onCategorySelected(String category) {
    if (selectedCategory == category) return;
    setState(() {
      selectedCategory = category;
      searchQuery = '';
      _searchController.clear();
    });
    fetchProducts(isRefresh: true);
  }

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        searchQuery = query;
        selectedCategory = 'All';
      });
      fetchProducts(isRefresh: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      drawer: const AppDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeSearchBar(
            controller: _searchController,
            searchQuery: searchQuery,
            onChanged: onSearchChanged,
            onClear: () {
              _searchController.clear();
              onSearchChanged('');
              FocusScope.of(context).unfocus();
            },
          ),
          HomeCategoryFilters(
            categories: categories,
            selectedCategory: selectedCategory,
            isLoading: isCategoriesLoading,
            onCategorySelected: onCategorySelected,
          ),
          const HomeBanner(),
          Expanded(
            child: HomeProductGrid(products: products, isLoading: isLoading, scrollController: _scrollController),
          ),
          if (isFetchingMore)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
