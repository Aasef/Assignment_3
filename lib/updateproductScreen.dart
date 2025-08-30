import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import 'model/product.dart';

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key, required this.product});
  //final VoidCallback refresh;
  final Product product;

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pNameController.text = widget.product.Pname;
    _codeController.text = widget.product.code.toString();
    _quantityController.text = widget.product.quantity.toString();
    _priceController.text = widget.product.unitPrice.toString();
    _imageController.text = widget.product.image;
  }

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
        title: Text('Update Product'),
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
                      return 'Please Enter value';
                    } else {
                      return null;
                    }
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
                    onPressed: _updateProductfromApi,


                    child: Text('Add Product'))
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _updateProductfromApi() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }
    Uri uri = Uri.parse(
        'http://35.73.30.144:2008/api/v1/UpdateProduct/${widget.product.id}');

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
        //_clearAddProductDataIfApiSuccess();

        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Update Success')));


      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(jsondecode['data'])));
      }
    }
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
