// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/cracker.dart';
// import 'package:recepie_app/ramen.dart';
// import 'package:recepie_app/sauce.dart';
// import 'package:recepie_app/tempura.dart';
//
// class highgijapan extends StatefulWidget {
//   const highgijapan({super.key});
//
//   @override
//   State<highgijapan> createState() => _highgijapanState();
// }
//
// class _highgijapanState extends State<highgijapan> {
//
//
//   Future<void> addHighGI() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('japan_high gi avoid');
//
//       await ref.doc('dish').set({
//         "image": "assets/images/sushi.jpeg",
//         "name": "Sauce",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('ramen').set({
//         "image": "assets/images/img_6.png",
//         "name": "Ramen",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('rice').set({
//         "image": "assets/images/img_8.png",
//         "name": "Rice cracker",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('tempura').set({
//         "image": "assets/images/img_9.png",
//         "name": "Tempura",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       print("All cuisines added successfully");
//     } catch (e) {
//       print("Error adding cuisine: $e");
//     }
//   }
//
//   void initState() {
//     super.initState();
//     Future.microtask(() => addHighGI());
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text('High Gi', style: TextStyle(
//               fontSize: screenWidth * 0.08,
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800
//           ),),
//         ),
//
//         body: SingleChildScrollView(
//
//             child: Column(
//
//               children: [
//                 Padding(
//                   padding: EdgeInsets.all(screenWidth * 0.05),
//
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//
//                     child: Text('Food To Avoid', style: TextStyle(
//                         fontSize: screenWidth * 0.05, color: Colors.green.shade800),),
//                   ),
//                 ),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => sauce()));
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
//                                   'assets5/images5/japan.jpg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text('Teriyaki Sauce Dish',
//                               style: TextStyle(color: Colors.green.shade800, fontSize: screenWidth * 0.035)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => ramen()));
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
//                                   'assets5/images5/noodles.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text('Ramen',
//                               style: TextStyle(color: Colors.green.shade800, fontSize: screenWidth * 0.035)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: screenHeight * 0.02),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => cracker()));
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
//                                   'assets5/images5/rice.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text('Rice Cracker',
//                               style: TextStyle(color: Colors.green.shade800, fontSize: screenWidth * 0.035)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => tempura()));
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
//                                   'assets5/images5/tempura.jpg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text('Tempura',
//                               style: TextStyle(color: Colors.green.shade800, fontSize: screenWidth * 0.035)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             )
//         )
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
import 'package:recepie_app/chinarice.dart';
import 'package:recepie_app/cracker.dart';
import 'package:recepie_app/crispy%20duck.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/frywon.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/young.dart';

class highgijapan extends StatefulWidget {
  const highgijapan({super.key});

  @override
  State<highgijapan> createState() => _highgijapanState();
}

class _highgijapanState extends State<highgijapan> {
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
            'High GI',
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
                    child: Text('Food To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japanpcoshighgi').snapshots(),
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

                              if (route == 'Teriyaki Sauce Dish') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => sauce()),
                                );
                              } else if (route == 'Ramen') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ramen()),
                                );
                              } else if (route == 'Rice Crackers') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => cracker()),
                                );
                              } else if (route == 'Tempura') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => tempura()),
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






