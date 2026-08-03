// import 'package:flutter/material.dart';
// import 'package:recepie_app/can.dart';
// import 'package:recepie_app/dump.dart';
// import 'package:recepie_app/instant2.dart';
// import 'package:recepie_app/msg.dart';
// import 'package:recepie_app/cheese2.dart';
// import 'package:recepie_app/chinacurd.dart';
// import 'package:recepie_app/milk2.dart';
// import 'package:recepie_app/milkpowder.dart';
//
// class Chinadairy extends StatefulWidget {
//   const Chinadairy({super.key});
//
//   @override
//   State<Chinadairy> createState() => _ChinadairyState();
// }
//
// class _ChinadairyState extends State<Chinadairy> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Dairy',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: screenWidth * 0.08,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(left: screenWidth * 0.05, top: screenHeight * 0.02),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Foods to Avoid',
//                   style: TextStyle(
//                     fontSize: screenWidth * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(
//                             builder: (context) => CheeseImpact()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/cheese.jpg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text('Cheese', style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                       color: Colors.green.shade800,
//                     )),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(
//                             builder: (context) => YogurtImpact()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/yoga.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text('Yogurt', style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                       color: Colors.green.shade800,
//                     )),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             // Repeat the next row for Milk Powder and Milk
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(
//                             builder: (context) => MilkPowderImpact()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/milkpowder.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text('Milk Powder', style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                       color: Colors.green.shade800,
//                     )),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(
//                             builder: (context) => MilkImpact()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/mu.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text('Milk', style: TextStyle(
//                       fontSize: screenWidth * 0.035,
//                       color: Colors.green.shade800,
//                     )),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.02),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/cheese2.dart';
import 'package:recepie_app/chinacurd.dart';
import 'package:recepie_app/milk2.dart';
import 'package:recepie_app/milkpowder.dart';
import 'package:recepie_app/oo.dart';

class chinagluten extends StatefulWidget {
  const chinagluten({super.key});

  @override
  State<chinagluten> createState() => _chinaglutenState();
}

class _chinaglutenState extends State<chinagluten> {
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
            'Dairy',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: titleFontSize,
              color: Colors.green.shade800,
            ),
          ),
        ),
        body: SingleChildScrollView(
            child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: screenWidth * 0.05,
                      top: screenHeight * 0.015,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Food To Avoid',
                        style: TextStyle(
                          fontSize: subtitleFontSize,
                          color: Colors.green.shade800,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),

                  StreamBuilder<QuerySnapshot>(
                      stream:FirebaseFirestore.instance.collection('chinagutgluten').snapshots(),
                      builder:(context,snapshot){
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

                                    if (route == 'Cheese') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => CheeseImpact()),
                                      );
                                    } else if (route == 'Yogurt') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>YogurtImpact()),
                                      );
                                    } else if (route == 'Milk Powder') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => MilkPowderImpact()),
                                      );
                                    } else if (route == 'Milk') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => MilkImpact()),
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
                      }
                  )
                ]
            )
        )
    );
  }
}

