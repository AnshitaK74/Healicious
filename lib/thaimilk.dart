// import 'package:flutter/material.dart';
//
// class MilkScreen extends StatefulWidget {
//   const MilkScreen({super.key});
//
//   @override
//   State<MilkScreen> createState() => _MilkScreenState();
// }
//
// class _MilkScreenState extends State<MilkScreen> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "Blood Sugar Spikes (in flavored or sweetened milk): Many dairy drinks — like flavored milk, milk tea, milkshakes — contain added sugar, which can rapidly raise blood glucose levels.",
//     "Hormonal Effects: Some studies suggest that hormones in cow’s milk (like IGF-1) may interfere with insulin function, though more research is needed.",
//     "Weight Gain Risk: Regular consumption of full-fat milk or dairy-based desserts can lead to excess calorie intake, contributing to weight gain, which worsens Type 2 diabetes risk.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final w = size.width;
//     final h = size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Milk',
//           style: TextStyle(
//             fontSize: w * 0.065,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: EdgeInsets.all(w * 0.04),
//           child: Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(top: h * 0.015),
//                 child: Card(
//                   elevation: 6,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(w * 0.03),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(w * 0.03),
//                     child: Image.asset(
//                       'assets20/images20/img_4.png',
//                       height: h * 0.3,
//                       width: w * 0.6,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: h * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Nutrients in 1 glass',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: w * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: h * 0.025),
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius: BorderRadius.circular(w * 0.02),
//                 ),
//                 child: DataTable(
//                   columns: [
//                     DataColumn(
//                         label: Text('Nutrients',
//                             style: TextStyle(fontSize: w * 0.04))),
//                     DataColumn(
//                         label: Text('Values',
//                             style: TextStyle(fontSize: w * 0.04))),
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text('Calories',
//                           style: TextStyle(fontSize: w * 0.04))),
//                       DataCell(Text('220–350 kcal',
//                           style: TextStyle(fontSize: w * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sugar',
//                           style: TextStyle(fontSize: w * 0.04))),
//                       DataCell(Text('25–35 g',
//                           style: TextStyle(fontSize: w * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fat',
//                           style: TextStyle(fontSize: w * 0.04))),
//                       DataCell(Text('6–12 g',
//                           style: TextStyle(fontSize: w * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Carbohydrates',
//                           style: TextStyle(fontSize: w * 0.04))),
//                       DataCell(Text('35–45 g',
//                           style: TextStyle(fontSize: w * 0.04))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fiber',
//                           style: TextStyle(fontSize: w * 0.04))),
//                       DataCell(Text('<1 g',
//                           style: TextStyle(fontSize: w * 0.04))),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: h * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Effects of Milk',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: w * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: h * 0.015),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: h * 0.015),
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: w * 0.04),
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

class MilkScreen extends StatefulWidget {
  const MilkScreen({super.key});

  @override
  State<MilkScreen> createState() => _MilkScreenState();
}

class _MilkScreenState extends State<MilkScreen> {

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
          "Milk",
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
            .collection('milk') .doc('nNPX5Bk80uGmo9RGt3MM')// Make sure to specify the doc ID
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
                      'Effects of Milk',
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



