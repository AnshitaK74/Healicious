// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class poha extends StatefulWidget {
//   const poha({super.key});
//
//   @override
//   State<poha> createState() => _pohaState();
// }
//
// class _pohaState extends State<poha> {
//
//     final ScrollController _scrollController = ScrollController();
//
//     final List<String> impacts = [
//       "Moderate Glycemic Index: Poha can cause a moderate rise in blood sugar if portion size is not controlled.",
//       "Low Fiber: Traditional white poha lacks fiber, which slows glucose absorption.",
//       "Processed Carb: Flattened rice is still a refined carbohydrate that can impact glucose levels if consumed frequently.",
//     ];
//
//     @override
//     Widget build(BuildContext context) {
//       final w = MediaQuery
//           .of(context)
//           .size
//           .width;
//       final h = MediaQuery
//           .of(context)
//           .size
//           .height;
//
//       return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Poha',
//             style: TextStyle(
//               fontSize: w * 0.07,
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800,
//             ),
//           ),
//         ),
//         body: SingleChildScrollView(
//           controller: _scrollController,
//           child: Padding(
//             padding: EdgeInsets.all(w * 0.04),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(top: h * 0.02),
//                   child: Card(
//                     elevation: h * 0.01,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(w * 0.025),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(w * 0.025),
//                       child: Image.asset(
//                         'assets20/images20/poha.jpeg',
//                         // Replace with poha image
//                         height: h * 0.3,
//                         width: w * 0.6,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: h * 0.04),
//                 Padding(
//                   padding: EdgeInsets.only(left: w * 0.03),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Nutrients per 1 bowl',
//                       style: TextStyle(
//                         fontWeight: FontWeight.normal,
//                         fontSize: w * 0.05,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: h * 0.03),
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.black, width: w * 0.003),
//                     borderRadius: BorderRadius.circular(w * 0.02),
//                   ),
//                   child: DataTable(
//                     columnSpacing: w * 0.04,
//                     dataRowMinHeight: h * 0.045,
//                     columns: [
//                       DataColumn(label: Text('Nutrients', style: TextStyle(
//                           fontSize: w * 0.04))),
//                       DataColumn(label: Text('Values', style: TextStyle(
//                           fontSize: w * 0.04))),
//                     ],
//                     rows: [
//                       DataRow(cells: [
//                         DataCell(Text(
//                             'Calories', style: TextStyle(fontSize: w * 0.038))),
//                         DataCell(Text('180–220 kcal',
//                             style: TextStyle(fontSize: w * 0.038))),
//                       ]),
//                       DataRow(cells: [
//                         DataCell(Text('Carbohydrates',
//                             style: TextStyle(fontSize: w * 0.038))),
//                         DataCell(Text(
//                             '30–35 g', style: TextStyle(fontSize: w * 0.038))),
//                       ]),
//                       DataRow(cells: [
//                         DataCell(Text(
//                             'Sugar', style: TextStyle(fontSize: w * 0.038))),
//                         DataCell(Text(
//                             '1–2 g', style: TextStyle(fontSize: w * 0.038))),
//                       ]),
//                       DataRow(cells: [
//                         DataCell(Text('Cholestrol',
//                             style: TextStyle(fontSize: w * 0.038))),
//                         DataCell(Text(
//                             '0 mg', style: TextStyle(fontSize: w * 0.038))),
//                       ]),
//                       DataRow(cells: [
//                         DataCell(Text('Total Fat',
//                             style: TextStyle(fontSize: w * 0.038))),
//                         DataCell(Text(
//                             '5–7 g', style: TextStyle(fontSize: w * 0.038))),
//                       ]),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: h * 0.03),
//                 Padding(
//                   padding: EdgeInsets.only(left: w * 0.03),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Effect of Poha',
//                       style: TextStyle(
//                         fontWeight: FontWeight.normal,
//                         fontSize: w * 0.05,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: h * 0.01),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: impacts.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: EdgeInsets.only(bottom: h * 0.015),
//                       child: ListTile(
//                         title: Text(
//                           impacts[index],
//                           style: TextStyle(fontSize: w * 0.04),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }
//   }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class poha extends StatefulWidget {
  const poha({super.key});

  @override
  State<poha> createState() => _pohaState();
}

class _pohaState extends State<poha> {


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
          "Poha",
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
            .collection('indiandiabeteshighgipoha') .doc('2ld9JLoBwe85VcvH2nid')// Make sure to specify the doc ID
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
                      'Effects of Poha',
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






