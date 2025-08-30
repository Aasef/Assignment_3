import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _pNameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Product'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: _pNameController,
                  decoration: InputDecoration(
                      hintText: 'Poduct Name', labelText: 'Product Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  controller: _codeController,
                  decoration:
                      InputDecoration(hintText: 'Code', labelText: 'Code'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  controller: _quantityController,
                  decoration: InputDecoration(
                      hintText: 'Quantity', labelText: 'Quantity'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration:
                      InputDecoration(hintText: 'Price', labelText: 'Price'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _imageController,
                  decoration:
                      InputDecoration(hintText: 'Image', labelText: 'Image'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                FilledButton(
                    onPressed: _addProductPostRequest,
                    child: Text('Add Product'))
              ],
            ),
          ),
        ),
      ),
    );
  }
// Add New Product to API
  Future<void> _addProductPostRequest() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }
    Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1/CreateProduct');
    int totalPrice =
        int.parse(_quantityController.text) * int.parse(_priceController.text);
    Map<String, dynamic> resquestBody = {
      "ProductName": _pNameController.text,
      "ProductCode": int.parse(_codeController.text),
      "Img": _imageController.text,
      "Qty": int.parse(_quantityController.text),
      "UnitPrice": int.parse(_priceController.text),
      "TotalPrice": totalPrice
    };
    Response response = await post(uri,
        headers: {'Content-type': 'application/json'},
        body: jsonEncode(resquestBody));
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      final jsondecode = jsonDecode(response.body);
      if (jsondecode['status'] == "success") {
        _clearAddProductDataIfApiSuccess();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Success')));
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(jsondecode['data'])));
      }
    }
  }

  void _clearAddProductDataIfApiSuccess() {
    _pNameController.clear();
    _codeController.clear();
    _quantityController.clear();
    _priceController.clear();
    _imageController.clear();
  }

  @override
  void dispose() {
    _pNameController.dispose();
    _codeController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
}
