import 'package:flutter/material.dart';
import 'package:mad_project/cart_products.dart';
import 'package:mad_project/shoppingcart.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<cartProduct> cartProducts = [];
  String searchText = "";

  void AddToCart(String name, String image, double price){
    setState(() {
      final index = cartProducts.indexWhere((product) => product.productName == name);

      if(index >= 0){
        cartProducts[index].quantity++;
      }
      else{
        cartProducts.add(
          cartProduct(
            productName: name,
            productImage: image,
            productPrice: price,
          ),
        );
      }
    }
    );
     Navigator.push(context, MaterialPageRoute(
      builder: (context) => ShoppingCart(cartItems: cartProducts)
      ),
      );
  }



  void Checkout(){
    if (cartProducts.isEmpty) return;

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 218, 234),
   
      body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            onChanged: (value) {
              setState(() {
                searchText = value.toLowerCase();
              });
            },
             decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              hintText: "Search for perfumes",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
                ),
            ),
          )
          
          ),


    Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12) ,
        child: GridView.count(
                        padding: const EdgeInsets.all(8),
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        crossAxisCount: 2,
                        children: [
                          // Calling your defined Widget Class
                          if("Crystal Rose".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume1.jpg', iText: "Crystal Rose", iPrice: 40, onAddToCart: AddToCart),
                          if("Chliercen".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume2.jpg', iText: "Chliercen", iPrice: 56, onAddToCart: AddToCart),
                          if("Ffern".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume3.jpg', iText: "Ffern", iPrice: 52, onAddToCart: AddToCart),
                          if("Royalty".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume4.jpg', iText: "Royalty", iPrice: 65, onAddToCart: AddToCart),
                          if("Querlain".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume5.jpg', iText: "Querlain", iPrice: 44, onAddToCart: AddToCart),
                          if("Breeze".toLowerCase().contains(searchText))
                           GridCell(iName: 'images/perfume6.jpg', iText: "Breeze", iPrice:49, onAddToCart: AddToCart),
                        ]
                    ),
                  ),
              ),
          ],
          ),
        );
      }
    }


// gridcell class widget
class GridCell extends StatelessWidget {
  // final IconData iName;
  final String iName;
  final String iText;
  final double iPrice;
  final Function(String, String, double) onAddToCart;

  const GridCell({super.key, required this.iName, required this.iText,
   required this.iPrice, required this.onAddToCart,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const[
          BoxShadow(
            color: Colors.black,
            blurRadius: 4,
            offset: Offset(0,2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(iName,
            fit: BoxFit.contain,
            ),
            ),
            const SizedBox(height: 8),
            Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[
                    Text(
                  iText,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color.fromARGB(255, 98, 98, 98),
                  ),
                ),
                Text(
                  "\$${iPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color.fromARGB(255, 144, 143, 143),
                  ),
                ),
                ],
                ),
                 IconButton(
                  icon: const Icon(Icons.shopping_basket, size: 28),
                  onPressed: () {
                    onAddToCart(
                      iText,iName,iPrice,
                      );
                  },
                 ),

               ],
            )


        ],
        )
    );
  } //build
}//GridCell Widget Class

