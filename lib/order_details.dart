import 'package:flutter/material.dart';
import 'package:mad_project/homepage.dart';
import 'cart_products.dart';


class DetailPage extends StatefulWidget {
  final List<cartProduct> orderProducts;
  const DetailPage({super.key, required this.orderProducts});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  double totalPrice(){
    double total = 0;
    for (var item in widget.orderProducts){
      total += item.productPrice * item.quantity;
    }
    return total;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Color.fromARGB(255, 213, 128, 156),
        title: Text('Order Details Page'),
      ),
      body: widget.orderProducts.isEmpty
      ? const Center(
        child: Text(
          "Your cart is empty", 
          style: TextStyle(fontSize: 16),
        ),
      )
      : Column(
        children:[
          Expanded(child: ListView.builder(
            itemCount: widget.orderProducts.length,
            itemBuilder:(context, index) {
              final item = widget.orderProducts[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 4),
                  child: ListTile(
                    leading: Image.asset(
                      item.productImage,
                      width: 40,
                    ),
                    title: Text(item.productName),

                    subtitle: Text(
                      "\$${item.productPrice.toStringAsFixed(2)}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children:[
                        IconButton(icon: const Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if(item.quantity > 1){
                              item.quantity--;
                            }
                            else{
                              widget.orderProducts.removeAt(index);
                            }
                          }
                          );
                        },
                        ),
                        Text(
                          item.quantity.toString(),
                          style: const TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              item.quantity++;
                            });
                          },
                          
                        ),
                      ],
                    ),
                  ),
              );
            },
            ),
            ),
            Padding(
                    padding: const EdgeInsets.all(8),
                    child: 
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 180, 100, 126),
                      ),
                      child: const Text("Confirm Order"),
                      

                      ),
                  ),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 255, 218, 234),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Amount:",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\$${totalPrice().toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      );
  }
}