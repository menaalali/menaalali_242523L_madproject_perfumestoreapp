import 'package:flutter/material.dart';
import 'package:mad_project/order_details.dart';
import 'cart_products.dart';

class ShoppingCart extends StatefulWidget {
  final List<cartProduct> cartItems;

  const ShoppingCart({super.key, required this.cartItems});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {

  double totalPrice(){
    double total = 0;
    for (var item in widget.cartItems){
      total += item.productPrice * item.quantity;
    }
    return total;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Color.fromARGB(255, 213, 128, 156),
        title: const Text("Shopping Cart"),
      ),
      body: widget.cartItems.isEmpty
      ? const Center(
        child: Text(
          "Your cart is empty", 
          style: TextStyle(fontSize: 16),
        ),
      )
      : Column(
        children:[
          Expanded(child: ListView.builder(
            itemCount: widget.cartItems.length,
            itemBuilder:(context, index) {
              final item = widget.cartItems[index];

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
                              widget.cartItems.removeAt(index);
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

                        if(widget.cartItems.isEmpty) return;
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => DetailPage(orderProducts: widget.cartItems)));
                                
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 180, 100, 126),
                      ),
                      child: const Text("Checkout"),
                      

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