// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/gaitod.dart';
// import 'package:recepie_app/kanomkrok.dart';
// import 'package:recepie_app/kanomkrok2.dart';
// import 'package:recepie_app/khao.dart';
// import 'package:recepie_app/khaopad2.dart';
// import 'package:recepie_app/laokhao.dart';
// import 'package:recepie_app/mama.dart';
// import 'package:recepie_app/mekhong2.dart';
// import 'package:recepie_app/padthai.dart';
// import 'package:recepie_app/padthai2.dart';
// import 'package:recepie_app/pohthai.dart';
// import 'package:recepie_app/stickyrice.dart';
// import 'package:recepie_app/thai2.dart';
// import 'package:recepie_app/thaibeer.dart';
// import 'package:recepie_app/wafers.dart';
// import 'package:recepie_app/yadong.dart';
//
// class thaialcohol extends StatefulWidget {
//   const thaialcohol({super.key});
//
//   @override
//   State<thaialcohol> createState() => _thaialcoholState();
// }
//
// class _thaialcoholState extends State<thaialcohol> {
//   Future<void> addHighGIthai() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('thai_alcohol');
//
//       await ref.doc('beer').set({
//         "image": "assets20/images20/img_6.png",
//         "name": "Beer",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('lao khao').set({
//         "image": "assets20/images20/lao.jpeg",
//         "name": "Lao Khao",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('ya dong').set({
//         "image": "assets20/images20/ya.jpeg",
//         "name": "Ya Dong",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('mekhong').set({
//         "image": "assets20/images20/mekhong.jpeg",
//         "name": "Mekhong",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       print("All cuisines added successfully");
//     } catch (e) {
//       print("Error adding cuisine: $e");
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//         appBar: AppBar(
//           title: Text('Alcohol', style: TextStyle(
//               fontSize: 32,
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
//                   padding: EdgeInsets.all(20),
//
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//
//                     child: Text('Drinks To Avoid', style: TextStyle(
//                         fontSize: 20, color: Colors.green.shade800),),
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
//                                   builder: (context) =>beer3()));
//                             },
//    // h = data?['ima child: StreamBuilder<QuerySnapshot>(
//    //  stream: FirebaseFirestore.instance.collection('thai_alcohol').doc('beer').snapshots(),
//    //  builder: (context, snapshot) {
//    //  final data = snapshot.data?.data() as Map<String, dynamic>?;
//    //  final imagePatge'] ?? 'assets20/images20/img_6.png';
//
//       child:  Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10)
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.asset(
//             'assets20/images20/img_6.png', height: 200,
//             width: 150,
//             fit: BoxFit.cover,),
//         ),
//       )
//
//     ),
//
//                           Text('Beer',style: TextStyle(fontSize: 16,color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>laokhao3()));
//                             },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_alcohol').doc('lao khao').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets20/images20/lao.jpeg';
//
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10)
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.asset(
//             'assets20/images20/lao.jpeg', height: 200,
//             width: 150,
//             fit: BoxFit.cover,),
//         ),
//       );
//     }
//     )
//                           ),
//                           Text('Lao Khao',style: TextStyle(fontSize: 16,color: Colors.green.shade800)),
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
//                                   builder: (context) => yadong3()));
//                             },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_alcohol').doc('ya dong').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets20/images20/ya.jpeg';
//
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10)
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.asset(
//             'assets20/images20/ya.jpeg', height: 200,
//             width: 150,
//             fit: BoxFit.cover,),
//         ),
//       );
//     }
//     )
//                           ),
//                           Text('Ya Dong',style: TextStyle(fontSize: 16,color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => mekhong3()));
//                             },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_alcohol').doc('mekhong').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets20/images20/mekhong.jpeg';
//
//       child:
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10)
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.asset(
//             'assets20/images20/mekhong.jpeg', height: 200,
//             width: 150,
//             fit: BoxFit.cover,),
//         ),
//       );
//     }
//     )
//                           ),
//                           Text('Mekhong',style: TextStyle(fontSize: 16,color: Colors.green.shade800)),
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
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/carbs%20second.dart';
import 'package:recepie_app/carbs.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/dairypcos.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/deepfriedthai.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgi.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgiindia.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/highgithai.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/laokhao.dart';
import 'package:recepie_app/mekhong2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/yadong.dart';

class thaialcohol extends StatefulWidget {
  const thaialcohol({super.key});

  @override
  State<thaialcohol> createState() => _thaialcoholState();
}

class _thaialcoholState extends State<thaialcohol> {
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
            'Alcohol',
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
                    child: Text('Drinks To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('thaigutalcohol').snapshots(),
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

                              if (route == 'Beer') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => beer3()),
                                );
                              } else if (route == 'Lao Khao') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => laokhao3()),
                                );
                              } else if (route == 'Ya Dong') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => yadong3()),
                                );
                              } else if (route == 'Mekhong') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => mekong3()),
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




