// import 'package:flutter/material.dart';
//
// class ChaYena extends StatefulWidget {
//   const ChaYena({super.key});
//
//   @override
//   State<ChaYena> createState() => _ChaYenaState();
// }
//
// class _ChaYenaState extends State<ChaYena> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High Glycemic Index: Contains sweetened condensed milk and sugar syrup, causing rapid blood sugar spikes.",
//     "Liquid Calories: Easy to consume large quantities quickly, leading to excess sugar intake.",
//     "Low Nutrient Value: High in sugar and fat, but offers little nutritional benefit for diabetics.",
//     "Weight Gain Risk: Frequent consumption adds extra calories, contributing to insulin resistance.",
//     "Poor Blood Sugar Control: Regular intake makes glucose management harder for diabetic individuals.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery values for responsiveness
//     final size = MediaQuery.of(context).size;
//     final height = size.height;
//     final width = size.width;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Cha Yen',
//           style: TextStyle(
//             fontSize: height * 0.03, // Responsive font size
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: EdgeInsets.all(width * 0.04),
//           child: Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(top: height * 0.015),
//                 child: Card(
//                   elevation: 6,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(width * 0.04),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(width * 0.04),
//                     child: Image.asset(
//                       'assets6/images6/yen.jpeg',
//                       height: height * 0.3,
//                       width: width * 0.6,// Responsive image width
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Nutrients per glass (~250 ml)',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: height * 0.025,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius: BorderRadius.circular(width * 0.02),
//                 ),
//                 child: DataTable(
//                   columnSpacing: width * 0.1,
//                   columns: [
//                     DataColumn(
//                       label: Text(
//                         'Nutrients',
//                         style: TextStyle(fontSize: height * 0.022),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         'Values',
//                         style: TextStyle(fontSize: height * 0.022),
//                       ),
//                     ),
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text('Calories', style: TextStyle(fontSize: height * 0.02))),
//                       DataCell(Text('250–350 kcal', style: TextStyle(fontSize: height * 0.02))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sugar', style: TextStyle(fontSize: height * 0.02))),
//                       DataCell(Text('20–35 g', style: TextStyle(fontSize: height * 0.02))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fat', style: TextStyle(fontSize: height * 0.02))),
//                       DataCell(Text('8–12 g', style: TextStyle(fontSize: height * 0.02))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Saturated Fat', style: TextStyle(fontSize: height * 0.02))),
//                       DataCell(Text('5–8 g', style: TextStyle(fontSize: height * 0.02))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Protein', style: TextStyle(fontSize: height * 0.02))),
//                       DataCell(Text('3–5 g', style: TextStyle(fontSize: height * 0.02))),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: height * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Why It’s Harmful for Diabetes',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: height * 0.025,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.015),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: height * 0.015),
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: height * 0.02),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChaYena extends StatefulWidget {
  const ChaYena({super.key});

  @override
  State<ChaYena> createState() => _ChaYenaState();
}

class _ChaYenaState extends State<ChaYena> {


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
          "ChaYen",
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
            .collection('yen') .doc('TdBqE5zrOkxWlnxac0oJ')// Make sure to specify the doc ID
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
                      'Effects of ChaYen',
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




