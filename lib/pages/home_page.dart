import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> products = [
      {"name":"Nikki Shoes", "price":245.78, "image":"https://static.nike.com/a/images/t_PDP_1280_v1/f_auto,q_auto:eco/87600cfa-b9c3-4901-bec2-7faa0ddffec2/air-max-270-womens-shoes-Pgb94t.png"},
      {"name":"Basket", "price":864.89, "image":"https://tse3.mm.bing.net/th/id/OIP.ehl8E_F9mqgFrt1GncHQBwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"},
      {"name":"Houses", "price":243.76, "image":"https://th.bing.com/th/id/R.e9646fb0d991b7b9809c9518e15362f4?rik=f0duChs%2fBZI9wQ&riu=http%3a%2f%2f3.bp.blogspot.com%2f_ExW047CJ9z0%2fTOvw21au5nI%2fAAAAAAAAAmw%2ftWbEZXxkjGE%2fs1600%2fWallcate.com%252B-%252BReal%252BEstate%252BVilla%252BHouse%252B%2525288%252529.jpg&ehk=KgSfRjSMtL%2bEd8BZORNPi7phMM5Ippk5rn4GnKen04U%3d&risl=&pid=ImgRaw&r=0"},
      {"name":"Computers", "price":903.76, "image":"https://th.bing.com/th/id/R.2d0632f408270fd6fecc5f50dcb73de6?rik=5wOWsN7pojsMUQ&riu=http%3a%2f%2f3.bp.blogspot.com%2f-SDXwYFM9HVM%2fT6EPbb19P3I%2fAAAAAAAAAhA%2fU2vEgzsxeMA%2fs1600%2fAcer%2bDesktop-Computer-prices-saudi-arabia.jpg&ehk=WVwsTjBE0ba7igimpqLKPGuaBJjKJJcmwsDR4fDK%2fcE%3d&risl=&pid=ImgRaw&r=0"},
      {"name":"Laptops", "price":109.89, "image":"https://th.bing.com/th/id/R.f1d38d63cdaeb315d0cd91c9fce8307d?rik=77yW0%2fGz1ADu2w&pid=ImgRaw&r=0"},
      {"name":"Cardamond", "price":432.89, "image":"https://www.thespruceeats.com/thmb/RdM76wj2kIz_1JHd-M78yFMuMQQ=/960x0/filters:no_upscale():max_bytes(150000):strip_icc()/cardamom-2500-56a2101a5f9b58b7d0c62aae.jpg"},
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(8),
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage("https://tse3.mm.bing.net/th/id/OIP.ehl8E_F9mqgFrt1GncHQBwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"), 
                  fit: BoxFit.cover
                )
              ),
              child: Container(
                padding: EdgeInsets.all(16),
                alignment: Alignment.bottomLeft,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [Colors.black, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter
                  )

                ),
                child: Container(
                  child: Text("Big Sale 50% Off!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 12),
              child: Text("Categories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            SizedBox(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index){
                  final product = products[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Image.network(
                            product["image"],
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  );
                }
              )
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 12),
              child: Text("Products",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7
              ),
              itemCount: products.length,
              itemBuilder: (context, index){
                final product = products[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: Offset(0, 3)
                      )
                    ]
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            product["image"],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(product["name"], 
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          ),

                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text("\$${product["price"]}",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          ),

                        ),
                        
                    ],
                  ),

                );
              }
            )
          ],
        ),
      ),
    );
  }
}