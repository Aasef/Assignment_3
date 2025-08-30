class Product {
  late String id;
  late String Pname;
  late int code;
  late int quantity;
  late int unitPrice;
  late int totalPrice;
  late String image;

  Product.fromJson(Map<String, dynamic> productfromapi) {
    id = productfromapi['_id'];
    Pname = productfromapi['ProductName'];
    code = productfromapi['ProductCode'];
    quantity = productfromapi['Qty'];
    unitPrice = productfromapi['UnitPrice'];
    totalPrice = productfromapi['TotalPrice'];
    image = productfromapi['Img'];
  }
}
