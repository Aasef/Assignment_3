import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:todo_api/addProductScreen.dart';
import 'package:todo_api/productListTile.dart';
import 'package:todo_api/updateproductScreen.dart';

import 'model/product.dart';

//import 'listViewSubtitle.dart';

class Todohomescreen extends StatefulWidget {
  const Todohomescreen({super.key});

  @override
  State<Todohomescreen> createState() => _TodohomescreenState();
}

class _TodohomescreenState extends State<Todohomescreen> {
  List<Product> _productList = [];
  bool _loadingWhenRefresh = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //Refreshing Fetching Data At The Beginning of the App
    _getProductList();
  }

// Fetch Data from API
  Future<void> _getProductList() async {
    _productList.clear();
    _loadingWhenRefresh = true;
    setState(() {});
    Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1/ReadProduct');
    Response response = await get(uri);
    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      final decodeJson = jsonDecode(response.body);

      for (Map<String, dynamic> productfromapi in decodeJson['data']) {
        Product product = Product.fromJson(productfromapi);

        _productList.add(product);
      }
    }
    _loadingWhenRefresh = false;
    setState(() {});
  }

// End Fetching Data From API
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo Api'),
        actions: [
          IconButton(
              onPressed: () {
                _getProductList();
              },
              icon: Icon(Icons.refresh))
        ],
      ),
      body: Visibility(
        visible: _loadingWhenRefresh == false,
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
        child: ListView.separated(
          separatorBuilder: (context, index) {
            return Divider(
              indent: 70,
            );
          },
          itemCount: _productList.length,
          itemBuilder: (context, index) {
            return ProductListTile(
              product: _productList[index],
              refresh: () {
                _getProductList();

              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddProductScreen(),
              ));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
