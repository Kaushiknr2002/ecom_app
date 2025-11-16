import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  List<Map<String, dynamic>> locationdata = [
    {'avatar': 'assets/men.jpg','type' :'Men'},
    {'avatar' : 'assets/women.jpg','type':'Women'},
    {'avatar' : 'assets/kid.jpg','type':'Kids'},
    {'avatar' :'assets/footwear.jpg','type':'Footwear',},
    {'avatar':'assets/t2.jpg','type':'Tshirt'},
    
  ];

  List<Map<String, dynamic>> productData = [
  {'image': 'assets/t1.jpg','category':'Printed T Shirt','price':'Rs.799','offer':'(20%off)'},
  {'image': 'assets/t2.jpg','category':'Cotton T Shirt','price':'Rs.699','offer':'(30%off)'},
  {'image': 'assets/t3.jpg','category':'Printed T Shirt','price':'Rs.799','offer':'(20%off)'},
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/SR.png', width: 10, height: 10),
        ),
        title: Expanded(
          child: Text(
            'Siri',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.notifications),
                SizedBox(width: 15),
                Icon(Icons.shopping_bag),
              ],
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            Image.asset('assets/banner.jpg'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shop By Category',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text('See all'),
              ],
            ),
            SizedBox(
              height: 124,
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: locationdata.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  final val = locationdata[index];
                  
                    return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage(val["avatar"]),
                          radius: 30,
                        ),
                        const SizedBox(height: 5),
                         Text(
                          val['type'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text('Featured Product',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                )
              ],
            ),
            SizedBox(height: 5,),
        
            SizedBox( height: 300,
              child: ListView.builder(
                
                scrollDirection: Axis.horizontal,
                itemCount: productData.length,
                itemBuilder: (BuildContext context, int index) { 
                final val = productData[index]; 
                return Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Container(
                          child: Stack(
                            alignment: Alignment(0.8,-0.9),
                            children: [
                              
                              Image.asset(val["image"],height: 200,width: 150,fit: BoxFit.cover,),
                              Icon(Icons.favorite_outline,color: const Color.fromARGB(191, 158, 158, 158),)
                            ],
                                
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 40,top: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Levis'),
                              Text(val['category']),
                              Text(
                                val['price'],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                val['offer'],
                                style: TextStyle(color: Colors.red),
                              ),
                          ],
                        ),
                      ),
                      
                      
                    ],
                  ),
                );
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}
