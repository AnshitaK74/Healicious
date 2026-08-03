// import 'package:flutter/material.dart';
//
// class BobaTea extends StatefulWidget {
//   const BobaTea({super.key});
//
//   @override
//   State<BobaTea> createState() => _BobaTeaState();
// }
//
// class _BobaTeaState extends State<BobaTea> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in Sugar: Boba Tea often contains excessive sugar, which can contribute to weight gain and may negatively affect your blood sugar levels.",
//     "High in Calories: The sweet syrup and chewy tapioca pearls increase the calorie content significantly, which can be problematic for those monitoring their calorie intake.",
//     "Digestive Issues: The tapioca pearls may be hard to digest for some people, leading to bloating or discomfort, especially for those with gut sensitivities.",
//     "Lack of Nutritional Value: Boba Tea provides little to no nutritional benefits, with most calories coming from sugar and fats rather than vitamins or minerals.",
//     "Additives: Many boba drinks contain artificial flavors and colors, which can be harmful when consumed in excess."
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Boba Tea',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//             fontSize: width * 0.075, // ✅ responsive font
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         padding: EdgeInsets.all(width * 0.04),
//         child: Column(
//           children: [
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//                 child: Image.asset(
//                   'assets6/images6/d.webp',
//                   height: height * 0.31, // ✅ responsive height
//                   width: width * 0.53,   // ✅ responsive width
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.034),
//
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Nutrients per 1 Glass',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.037),
//
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(width * 0.015),
//               ),
//               child: DataTable(
//                 columnSpacing: width * 0.04,
//                 columns: [
//                   DataColumn(
//                     label: Text(
//                       'Nutrient',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                   DataColumn(
//                     label: Text(
//                       'Amount per 1 Glass',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('300–450 kcal', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('50–70 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('1–3 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('5–10 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sugar', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('30–50 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.034),
//
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Effects of Boba Tea', // ✅ plural for consistency
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.015),
//
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: impacts.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: EdgeInsets.only(bottom: height * 0.015),
//                   child: ListTile(
//                     title: Text(
//                       impacts[index],
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BobaTea extends StatefulWidget {
  const BobaTea({super.key});

  @override
  State<BobaTea> createState() => _BobaTeaState();
}

class _BobaTeaState extends State<BobaTea> {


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
          "Boba Tea",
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
            .collection('boba') .doc('wECcI3rTTXtbLYVe0kSp')// Make sure to specify the doc ID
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
                      'Effects of Boba Tea',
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
















