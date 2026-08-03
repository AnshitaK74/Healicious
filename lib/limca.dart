// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class LimcaInfo extends StatefulWidget {
//   const LimcaInfo({super.key});
//
//   @override
//   State<LimcaInfo> createState() => _LimcaInfoState();
// }
//
// class _LimcaInfoState extends State<LimcaInfo> {
//
//
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High Sugar Load: Limca contains large amounts of added sugar, which quickly raises blood glucose levels.",
//     "Obesity Risk: Regular intake adds empty calories, contributing to weight gain—a major risk factor for Type 2 Diabetes.",
//     "Metabolic Disruption: Sugar-sweetened beverages like Limca are linked to poor insulin sensitivity and metabolic syndrome.",
//     "No Satiety: Limca offers no fiber or protein, so it doesn’t satisfy hunger, leading to overeating and further glucose spikes."
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Limca',
//           style: TextStyle(
//             fontSize: screenWidth * 0.08,
//             fontWeight: FontWeight.bold,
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
//               Padding(
//                 padding: EdgeInsets.only(top: screenHeight * 0.02),
//                 child: Card(
//                   elevation: 6,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.asset(
//                       'assets20/images20/limca.jpeg',
//                       height: screenHeight * 0.3,
//                       width: screenWidth * 0.5,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.03),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Nutrients per 300ml Bottle',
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
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//                 child: DataTable(
//                   columnSpacing: screenWidth * 0.1,
//                   columns: [
//                     DataColumn(
//                         label: Text('Nutrients',
//                             style:
//                             TextStyle(fontSize: screenWidth * 0.045))),
//                     DataColumn(
//                         label: Text('Values',
//                             style:
//                             TextStyle(fontSize: screenWidth * 0.045))),
//                   ],
//                   rows: const [
//                     DataRow(cells: [
//                       DataCell(Text('Calories')),
//                       DataCell(Text('132 kcal')),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sugar')),
//                       DataCell(Text('32g')),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sodium')),
//                       DataCell(Text('12mg')),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fat')),
//                       DataCell(Text('0g')),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.03),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Effect of Limca ',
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
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: screenHeight * 0.015),
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: screenWidth * 0.041),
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

class LimcaInfo extends StatefulWidget {
  const LimcaInfo({super.key});

  @override
  State<LimcaInfo> createState() => _LimcaInfoState();
}

class _LimcaInfoState extends State<LimcaInfo> {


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
          "Limca",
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
            .collection('indianlimca') .doc('goUZkT52e7CvMSnl7ZGL')// Make sure to specify the doc ID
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
                      'Effects of Limca',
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






