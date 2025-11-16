import 'package:flutter/material.dart';

class Productpage extends StatelessWidget {
  const Productpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(163, 206, 199, 199),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.keyboard_arrow_left),
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Text(
            'Detail Product',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.shopping_bag),
          )],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: Container(
              color: const Color.fromARGB(163, 206, 199, 199),
              child: Row(
                children: [
                  Image.asset('assets/green.png', height: 250, width: 350),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Levis',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                Icon(Icons.favorite_outline),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Plain Cotton T-Shirt',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                ),
                SizedBox(height: 3),
                Text(
                  'Rs 630',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                ),
                SizedBox(height: 10),
                Text(
                  'It is a style of fabric shirt named after the T shape of its body and sleeves. Traditionally, it has short sleeves and a round neckline, known as a crew neck, which lacks a collar.',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '  Color',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          
                          CircleAvatar(
                            backgroundColor: const Color.fromARGB(255, 16, 42, 64),
                            radius: 15,
                          ),
                          SizedBox(width: 10),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: const Color.fromARGB(
                                  225,
                                  7,
                                  81,
                                  9,
                                ),
                                radius: 15,
                              ),
                                  
                              Icon(Icons.done, color: Colors.white, size: 25),
                            ],
                          ),
                          SizedBox(width: 10),
                          CircleAvatar(
                            backgroundColor: const Color.fromARGB(
                              84,
                              158,
                              158,
                              158,
                            ),
                            radius: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '  Size',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15, 
                                backgroundColor: Colors.black, 
                                child: CircleAvatar(
                                  radius: 14, 
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              Text('S'),
                            ],
                          ),
                          SizedBox(width: 10,),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15, 
                                backgroundColor: Colors.black, 
                                child: CircleAvatar(
                                  radius: 14, 
                                  backgroundColor: Colors.black,
                                ),
                              ),
                              Text('M',style: TextStyle(color: Colors.white),),
                            ],
                          ),
                          SizedBox(width: 10,),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15, 
                                backgroundColor: Colors.black, 
                                child: CircleAvatar(
                                  radius: 14, 
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              Text('L'),
                            ],
                          ),
                         SizedBox(width: 10,),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15, 
                                backgroundColor: Colors.black, 
                                child: CircleAvatar(
                                  radius: 14, 
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              Text('XL'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20,),
           Padding(
             padding: const EdgeInsets.all(10.0),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(onPressed: ()  { }, child: Row(
                  children: [
                    Icon(Icons.shopping_bag,color: Colors.black,),
                    Text('  ADD TO CART',style: TextStyle(color: Colors.black),),
                  ],
                )),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 50,vertical: 10),
                    
                  ),
                  
                  
                  onPressed: ( ){}, child: Text('BUY NOW',style: TextStyle(color: Colors.white),))
              ],
             ),
           )

        ],
      ),
    );
  }
}
