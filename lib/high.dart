// import 'package:flutter/material.dart';
// import 'package:recepie_app/Youtiao.dart';
// import 'package:recepie_app/bubbletea.dart';
// import 'package:recepie_app/char%20sieu.dart';
// import 'package:recepie_app/cookies.dart';
// import 'package:recepie_app/creamy.dart';
// import 'package:recepie_app/dim%20sum.dart';
// import 'package:recepie_app/dim.dart';
// import 'package:recepie_app/hotpot.dart';
// import 'package:recepie_app/lo%20mein.dart';
// import 'package:recepie_app/longan.dart';
// import 'package:recepie_app/lychee.dart';
// import 'package:recepie_app/nashi.dart';
// import 'package:recepie_app/naughtyamerica.dart';
// import 'package:recepie_app/pazzta.dart';
// import 'package:recepie_app/pitaya.dart';
// import 'package:recepie_app/potatoes.dart';
// import 'package:recepie_app/pudding.dart';
// import 'package:recepie_app/red.dart';
// import 'package:recepie_app/rice.dart';
// import 'package:recepie_app/rule.dart';
// import 'package:recepie_app/spring.dart';
// import 'package:recepie_app/sweet.dart';
// import 'package:recepie_app/tarts.dart';
// import 'package:recepie_app/wontonsoup.dart';
// class chinahigh extends StatefulWidget {
//   const chinahigh({super.key});
//
//   @override
//   State<chinahigh> createState() => _chinahighState();
// }
//
// class _chinahighState extends State<chinahigh> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//         appBar: AppBar(
//           title: Text('High Sugar Fruits',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.green.shade800),),
//         ),
//         body: SingleChildScrollView(
//
//             child: Column(
//
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(left: 20,top: 15),
//
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//
//                     child: Text('Fruits  To Avoid', style: TextStyle(
//                         fontSize: 20, color: Colors.green.shade800),),
//                   ),
//                 ),
//                 SizedBox(height: 22,),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>Pitaya()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets16/images16/121.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Pitaya',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>NashiPear()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets16/images16/pear.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Nashi Pear',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20,),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => Longan()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets16/images16/qq.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Longan',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>Lychee()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets16/images16/lychee.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Lychee ',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//
//
//               ],
//             )
//         )
//
//
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/longan.dart';
import 'package:recepie_app/lychee.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/nashi.dart';
import 'package:recepie_app/pitaya.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class chinahigh extends StatefulWidget {
  const chinahigh({super.key});

  @override
  State<chinahigh> createState() => _chinahighState();
}

class _chinahighState extends State<chinahigh> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive values (same style as ChinaDiabetes)
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final cardRadius = screenWidth * 0.025;

    final horizontalPadding = screenWidth * 0.06;
    final verticalPadding = screenHeight * 0.015;

    final titleFontSize = screenWidth * 0.07;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'High Sugar Fruits',
            style: TextStyle(
                fontSize: titleFontSize,
                color: Colors.green.shade800,
                fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
            child: Column(children: [
              SizedBox(height: verticalPadding),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: horizontalPadding),
                    child: Text('Food categories To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('chinadiabetesfruits').snapshots(),
                builder:(context,snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No data found"));
                  }

                  final data = snapshot.data!.docs;

                  return GridView.builder(
                    shrinkWrap: true,
                    // 🔥 important inside scroll
                    physics: NeverScrollableScrollPhysics(),
                    // 🔥 disable inner scroll
                    padding: EdgeInsets.all(horizontalPadding),

                    itemCount: data.length,

                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),

                    itemBuilder: (context, index) {
                      final item = data[index];

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final route = item['route'];

                              if (route == 'Pitaya') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => pitaya()),
                                );
                              } else if (route == 'Nashi Pear') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => NashiPear()),
                                );
                              } else if (route == 'Longan') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => Longan()),
                                );
                              } else if (route == 'Lychee') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => Lychee()),
                                );
                              }
                            },

                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                                child: Image.asset(
                                  item['image'],
                                  height: imageHeight,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.01),

                          Text(
                            item['name'],
                            style: TextStyle(
                              fontSize: textFontSize, // 🔥 fixed
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),


            ]
            )
        )
    );
  }
}




