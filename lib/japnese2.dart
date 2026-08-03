import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:recepie_app/chinaavoid.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinagutavoid.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinaobeseavoid.dart';
import 'package:recepie_app/diabetesavoid.dart';
import 'package:recepie_app/gutjapan.dart';
import 'package:recepie_app/obeseavoidjapan.dart';
import 'package:recepie_app/pcos%20avoid.dart';
import 'package:recepie_app/pcosavoid2.dart';

class japnease2 extends StatefulWidget {
  const japnease2({super.key});

  @override
  State<japnease2> createState() => _japnease2State();
}

class _japnease2State extends State<japnease2> {
  @override
  Widget build(BuildContext context) {
    // Responsive MediaQuery values
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final padding = screenWidth * 0.025;
    final borderRadius = screenWidth * 0.025;
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final titleFontSize = screenWidth * 0.08;
    final labelFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Diseases',
            style: TextStyle(
              fontSize: titleFontSize,
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           // First row: PCOS & Obesity
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(padding),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 // PCOS
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => chinavaoid()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets/images/img_27.png',
//                             fit: BoxFit.cover,
//                             height: imageHeight,
//                             width: imageWidth,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'PCOS',
//                       style: TextStyle(
//                         fontSize: labelFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Obesity
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => chinaobeseavoidd()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets/images/img_29.png',
//                             fit: BoxFit.cover,
//                             height: imageHeight,
//                             width: imageWidth,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Obesity',
//                       style: TextStyle(
//                         fontSize: labelFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           // Second row: Diabetes & Gut problem
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(padding),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 // Diabetes
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => ChinaDiabetes()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets/images/img_31.png',
//                             fit: BoxFit.cover,
//                             height: imageHeight,
//                             width: imageWidth,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Diabetes',
//                       style: TextStyle(
//                         fontSize: labelFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Gut problem
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => chinagutavaoidd()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets/images/img_33.png',
//                             fit: BoxFit.cover,
//                             height: imageHeight,
//                             width: imageWidth,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Gut problem',
//                       style: TextStyle(
//                         fontSize: labelFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ]),
//       ),
//     );
//   }
// }
//     body: StreamBuilder<QuerySnapshot>(
//     stream: FirebaseFirestore.instance.collection('chineasediseases').snapshots(),
//     builder: (context,snapshot) {
//       if (snapshot.connectionState == ConnectionState.waiting) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//         return const Center(child: Text("No data found"));
//       }
//
//       final data = snapshot.data!.docs;
//
//       return GridView.builder(
//         padding: EdgeInsets.all(padding),
//         itemCount: data.length,
//
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 🔥 same UI as your design
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 20,
//           childAspectRatio: 0.75,
//         ),
//
//         itemBuilder: (context, index) {
//           final item = data[index];
//
//           return Column(
//             children: [
//
//               // 🔥 CARD
//               GestureDetector(
//                 onTap: () {
//                   final route = item['route'];
//
//                   if (route == 'pcos') {
//                     Navigator.push(context,
//                         MaterialPageRoute(builder: (_) => chinavaoid()));
//                   } else if (route == 'obesity') {
//                     Navigator.push(context,
//                         MaterialPageRoute(
//                             builder: (_) => chinaobeseavoidd()));
//                   } else if (route == 'diabetes') {
//                     Navigator.push(context,
//                         MaterialPageRoute(
        //                          builder: (_) => ChinaDiabetes()));
//                   } else if (route == 'gut') {
//                     Navigator.push(context,
//                         MaterialPageRoute(
//                             builder: (_) => chinagutavaoidd()));
//                   }
//                 },
//
//                 child: Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     child: Image.asset(
//                       item['image'], // 🔥 from Firestore
//                       fit: BoxFit.cover,
//                       height: imageHeight,
//                       width: imageWidth,
//                     ),
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: screenHeight * 0.01),
//
//               // 🔥 TEXT
//               Text(
//                 item['name'],
//                 style: TextStyle(
//                   fontSize: labelFontSize,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ],
//           );
//         },
//       );
//     },
//     )
//     );
//   }
// }
//
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('japneasediseases')
          // .orderBy('order')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No data found"));
            }

            final data = snapshot.data!.docs;

            return GridView.builder(
              padding: EdgeInsets.all(padding),
              itemCount: data.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 🔥 same UI as your design
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65,
              ),

              itemBuilder: (context, index) {
                final item = data[index];

                return Column(
                  children: [

                    // 🔥 CARD
                    GestureDetector(
                      onTap: () {
                        final route = item['route'];

                        if (route == 'PCOS') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => pcosavoid2()));
                        } else if (route == 'Obesity') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => obeseavoidjapan()));
                        } else if (route == 'Diabetes') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) =>diabetesavoid()));
                        } else if (route == 'Gut Problem') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => gutjapan()));
                        }
                      },

                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(borderRadius),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(borderRadius),
                          child: Image.asset(
                            item['image'], // 🔥 from Firestore
                            fit: BoxFit.cover,
                            height: imageHeight,
                            width: imageWidth,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    // 🔥 TEXT
                    Text(
                      item['name'],
                      style: TextStyle(
                        fontSize: labelFontSize,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),



    );
  }
}


