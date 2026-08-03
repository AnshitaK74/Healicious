// import 'package:flutter/material.dart';
//
// class KungPaoChicken extends StatefulWidget {
//   const KungPaoChicken({super.key});
//
//   @override
//   State<KungPaoChicken> createState() => _KungPaoChickenState();
// }
//
// class _KungPaoChickenState extends State<KungPaoChicken> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High sodium: Often made with soy sauce and chili sauces, contributing to 800–1200 mg sodium per serving.",
//     "Hidden sugar: Commercial recipes may include added sugar in sauces, worsening insulin resistance.",
//     "High calorie density: Fried chicken pieces and oil-heavy sauces increase calorie load.",
//     "Spices and sauces: May irritate sensitive guts or cause acidity, gas, or cramps.",
//     "Low fiber: Despite including vegetables like bell peppers, it lacks whole grains or fiber-rich additions."
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery values for responsiveness
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Kung Pao Chicken',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: screenWidth * 0.07, // responsive font
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: EdgeInsets.all(screenWidth * 0.04),
//           child: Column(
//             children: [
//               Card(
//                 elevation: 6,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(screenWidth * 0.03),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(screenWidth * 0.03),
//                   child: Image.asset(
//                     'assets16/images16/41.jpeg',
//                     height: screenHeight * 0.25,
//                     width: screenWidth * 0.5,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.04),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Nutrients per serving ',
//                     style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: screenWidth * 0.05,
//                       color: Colors.green.shade800,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//               Container(
//                 margin: EdgeInsets.only(top: screenHeight * 0.015),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius: BorderRadius.circular(screenWidth * 0.02),
//                 ),
//                 child: DataTable(
//                   columnSpacing: screenWidth * 0.1,
//                   columns: [
//                     DataColumn(
//                         label: Text(
//                           'Nutrients',
//                           style: TextStyle(fontSize: screenWidth * 0.04),
//                         )),
//                     DataColumn(
//                         label: Text(
//                           'Values',
//                           style: TextStyle(fontSize: screenWidth * 0.04),
//                         )),
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text('Calories',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('350–450 kcal',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Carbohydrates',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('15–22 g',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Protein',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('20–25 g',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fat',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('20–28 g',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sodium',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('900–1200 mg',
//                           style: TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.04),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Effect of Kung Pao Chicken',
//                     style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: screenWidth * 0.05,
//                       color: Colors.green.shade800,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.015),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: screenHeight * 0.015),
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: screenWidth * 0.04),
//                       ),
//                     ),
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class KungPaoChicken extends StatefulWidget {
  const KungPaoChicken({super.key});

  @override
  State<KungPaoChicken> createState() => _KungPaoChickenState();
}

class _KungPaoChickenState extends State<KungPaoChicken> {


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kung Pao Chicken",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.075,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        // Change this to match your document path
        stream: FirebaseFirestore.instance
            .collection('kungpaochicken') .doc('V1GLklofdMWSOfyq7Cjg')// Make sure to specify the doc ID
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("No data found"));
          }

          final item = snapshot.data!.data() as Map<String, dynamic>;

          // Parsing your arrays from Firestore
          final List<Map<String, dynamic>> nutrients =
          List<Map<String, dynamic>>.from(item['nutrients'] ?? []);
          final List<String> impacts =
          List<String>.from(item['effects'] ?? []);

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: height * 0.025),
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width * 0.025),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.025),
                    child: Image.asset(
                      item['image'], // Fetches from Firestore
                      height: height * 0.28,
                      width: width * 0.4,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: width * 0.05, top: height * 0.015),
                    child: Text(
                      'Nutrients per 1 plate',
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),

                // Dynamic Table
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(width * 0.015),
                  ),
                  child: DataTable(
                    columnSpacing: width * 0.04,
                    columns: const [
                      DataColumn(label: Text('Nutrient')),
                      DataColumn(label: Text('Amount')),
                    ],
                    rows: nutrients.map((e) =>
                        DataRow(cells: [
                          DataCell(Text(e['name'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                          DataCell(Text(e['value'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                        ])).toList(),
                  ),
                ),

                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: height * 0.02, left: width * 0.05),
                    child: Text(
                      'Effects of Kung Pao Chicken',
                      style: TextStyle(
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                // Dynamic Impacts List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(width * 0.03),
                  itemCount: impacts.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: height * 0.015),
                      child: ListTile(
                        title: Text(
                          impacts[index],
                          style: TextStyle(fontSize: width * 0.04),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}















