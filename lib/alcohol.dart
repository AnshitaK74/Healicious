// import 'package:flutter/material.dart';
//
// class alcohol extends StatefulWidget {
//   const alcohol({super.key});
//
//   @override
//   State<alcohol> createState() => _alcoholState();
// }
//
// class _alcoholState extends State<alcohol> {
//   final ScrollController _scrollController = ScrollController();
//   final List<String> impacts = [
//     "Impaired Blood Sugar Control: Alcohol can interfere with insulin sensitivity, making it harder for your body to regulate glucose levels. This can lead to poor blood sugar control over time.",
//     "Increased Triglycerides: Drinking alcohol, especially in excess, can lead to higher triglyceride levels (a type of fat in the blood), which increases the risk of cardiovascular disease, already higher in diabetics.",
//     "Dehydration and Hyperglycemia: Alcohol is a diuretic, which can lead to dehydration. Dehydration concentrates glucose in the blood, potentially causing higher blood sugar levels.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery sizes
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Alcohol',
//           style: TextStyle(
//             fontSize: screenWidth * 0.08, // 32 → responsive
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: EdgeInsets.all(screenWidth * 0.04), // 16 → responsive
//           child: Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(top: screenHeight * 0.018), // 14
//                 child: Card(
//                   elevation: 6,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(screenWidth * 0.025), // 10
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                     child: Image.asset(
//                       'assets2/images2/beer.jpg',
//                       height: screenHeight * 0.3, // 250
//                       width: screenWidth * 0.55, // 200
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.035), // 28
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.04), // 14
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Nutrients per 1 glass',
//                     style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: screenWidth * 0.05, // 20
//                       color: Colors.green.shade800,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.04), // 30
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius:
//                   BorderRadius.circular(screenWidth * 0.013), // 5
//                 ),
//                 child: DataTable(
//                   columns: [
//                     DataColumn(
//                         label: Text(
//                           'Nutrients',
//                           style: TextStyle(fontSize: screenWidth * 0.045),
//                         )),
//                     DataColumn(
//                         label: Text(
//                           'Values',
//                           style: TextStyle(fontSize: screenWidth * 0.045),
//                         )),
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text('Calories',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('150-200 kcal',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Carbohydrates',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('10-15 g',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sugar',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('3 g',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Alcohol content',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                       DataCell(Text('4-6%',
//                           style:
//                           TextStyle(fontSize: screenWidth * 0.04))),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.04), // 30
//               Padding(
//                 padding: EdgeInsets.only(left: screenWidth * 0.04), // 14
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Effect of Alcohol',
//                     style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: screenWidth * 0.05, // 20
//                       color: Colors.green.shade800,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.013), // 10
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding:
//                     EdgeInsets.only(bottom: screenHeight * 0.015), // 12
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: screenWidth * 0.04),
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

class alcohol extends StatefulWidget {
  const alcohol({super.key});

  @override
  State<alcohol> createState() => _alcoholState();
}

class _alcoholState extends State<alcohol> {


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
          "Alcohol",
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
            .collection('japandiabetesalcohol') .doc('VFfjGOM8t4nbpzGT3LL5')// Make sure to specify the doc ID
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
                      'Effects of Alcohol',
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



