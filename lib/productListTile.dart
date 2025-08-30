
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:todo_api/todoHomeScreen.dart';
import 'package:todo_api/updateproductScreen.dart';

import 'model/product.dart';
class ProductListTile extends StatefulWidget {
  final VoidCallback refresh;
  const ProductListTile({
    super.key, required this.product, required this.refresh
  });
  final Product product;

  @override
  State<ProductListTile> createState() => _ProductListTileState();
}

class _ProductListTileState extends State<ProductListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(widget.product.image),
      ),
      title: Text('${widget.product.Pname}'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Code: ${widget.product.code}'),
          Row(
            spacing: 16,
            children: [
              Text('Quantity: ${widget.product.quantity}'),
              Text('Unit Price: ${widget.product.unitPrice}'),
            ],
          ),
        ],
      ),
      trailing: PopupMenuButton<OptionButton>(
        onSelected: (OptionButton selectedOption){
          if(selectedOption==OptionButton.update){
            Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProductScreen(product: widget.product,),));
          }
          else if(selectedOption==OptionButton.delete){
            deleteFromList(widget.product.id);
          }
        },
        itemBuilder: (context) {
          return [
            PopupMenuItem(
                value: OptionButton.update, child: Text('Update')),
            PopupMenuItem(
                value: OptionButton.delete, child: Text('Delete'))
          ];
        },
      ),
    );
  }

Future<void> deleteFromList(String id) async{


    Uri uri=Uri.parse('http://35.73.30.144:2008/api/v1/DeleteProduct/$id');
    Response response=await get(uri);
    if(response.statusCode==200){
      widget.refresh();
    }
    print(response);
}
}
enum OptionButton { update, delete }