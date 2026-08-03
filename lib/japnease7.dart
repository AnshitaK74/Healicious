import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/chinagutavoid.dart';
import 'package:recepie_app/italiandiabetes.dart';
import 'package:recepie_app/italyavoid.dart';

import 'package:recepie_app/italyobesity.dart';

class japnease6 extends StatefulWidget {
  const japnease6({super.key});

  @override
  State<japnease6> createState() => _japnease6State();
}

class _japnease6State extends State<japnease6> {

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;

    final padding = screenWidth * 0.025;
    final borderRadius = screenWidth * 0.025;
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final titleFontSize = screenWidth * 0.08;
    final labelFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'DISEASES',
            style: TextStyle(
              fontSize: titleFontSize,
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body:

//     SingleChildScrollView(
//         child: Column(
//           children: [
//             // Row 1
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(padding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   // PCOS Card
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => italyavoid()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets/images/img_27.png',
//                               fit: BoxFit.cover,
//                               height: imageHeight,
//                               width: imageWidth,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'PCOS',
//                         style: TextStyle(
//                           fontSize: labelFontSize,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   ),
//                   // Obesity Card
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => ObesityDietAvoidi()));
//                         },
//                         child: Card(
//                           color: Colors.white,
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets/images/img_29.png',
//                               fit: BoxFit.cover,
//                               height: imageHeight,
//                               width: imageWidth,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Obesity',
//                         style: TextStyle(
//                           fontSize: labelFontSize,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             // Row 2
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(padding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   // Diabetes Card
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => italydiabeteas()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets/images/img_31.png',
//                               fit: BoxFit.cover,
//                               height: imageHeight,
//                               width: imageWidth,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Diabetes',
//                         style: TextStyle(
//                           fontSize: labelFontSize,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   ),
//                   // Gut Problem Card
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => chinagutavaoidd()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets/images/img_33.png',
//                               fit: BoxFit.cover,
//                               height: imageHeight,
//                               width: imageWidth,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Gut problem',
//                         style: TextStyle(
//                           fontSize: labelFontSize,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('italydiasease')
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
                childAspectRatio: 0.75,
              ),

              itemBuilder: (context, index) {
                final item = data[index];

                return Column(
                  children: [

                    // 🔥 CARD
                    GestureDetector(
                      onTap: () {
                        final route = item['route'];

                        if (route == 'pcos') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => italyavoid()));
                        } else if (route == 'obesity') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => ObesityDietAvoidi()));
                        } else if (route == 'diabetes') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => italydiabeteas()));
                        } else if (route == 'gut') {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => chinagutavaoidd()));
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
        )
    );
  }
}
