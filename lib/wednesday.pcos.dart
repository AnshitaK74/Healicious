// import 'package:flutter/material.dart';
//
// class wednesdaypcos extends StatefulWidget {
//   const wednesdaypcos({super.key});
//
//   @override
//   State<wednesdaypcos> createState() => _wednesdaypcosState();
// }
//
// class _wednesdaypcosState extends State<wednesdaypcos> {
//   final List<String> breakfast = [
//     "1 Plate Dhokla (6 to 8 pieces)",
//     "Calories: 300–320 kcal",
//     "Protein: 12–14g",
//     "Carbohydrates: 35–40g",
//     "Fats: 12g",
//     "Fibre: 5–6g",
//     "1 Apple",
//     "Calories: 80 kcal",
//     "Protein: 0.5g",
//     "Carbohydrates: 21g",
//     "Fats: 0.3g",
//     "Fibre: 4g",
//     "1 Orange",
//     "Calories: 60 kcal",
//     "Protein: 1g",
//     "Carbohydrates: 15g",
//     "Fats: 0.2g",
//     "Fibre: 2.3g",
//     "1 Boiled Egg",
//     "Calories: 70 kcal",
//     "Protein: 6.3g",
//     "Carbohydrates: 0.6g",
//     "Fats: 5.3g",
//     "Fibre: 0g"
//   ];
//
//   final List<String> lunch = [
//     "1 Mixed Dal (Moong + Toor + Masoor)",
//     "Calories: 180–200 kcal",
//     "Protein: 12–13g",
//     "Carbohydrates: 25–28g",
//     "Fats: 3–4g (with 1 tsp ghee)",
//     "Fibre: 6–8g",
//     "1 Brown/Hand-Pounded Rice",
//     "Calories: 110 kcal",
//     "Protein: 3g",
//     "Carbohydrates: 22g",
//     "Fats: 1.6g",
//     "Fibre: 3.5g",
//     "1 Large Makka Roti",
//     "Calories: 150 kcal",
//     "Protein: 3g",
//     "Carbohydrates: 31g",
//     "Fats: 1g",
//     "Fibre: 2.5g",
//     "2 Tbsp Mint-Coriander Chutney",
//     "Calories: 20 kcal",
//     "Protein: 1g",
//     "Carbohydrates: 7g",
//     "Fats: 0.5g",
//     "Fibre: 2g"
//   ];
//
//   final List<String> dinner = [
//     "2 Bowls Kala Chana",
//     "Calories: 330 kcal",
//     "Protein: 18g",
//     "Carbohydrates: 60g",
//     "Fats: 5g",
//     "Fibre: 12g",
//     "1 Wheat Roti",
//     "Calories: 120 kcal",
//     "Protein: 4g",
//     "Carbohydrates: 28g",
//     "Fats: 2g",
//     "Fibre: 3g"
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery responsive sizing
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final double padding = screenWidth * 0.04;
//     final double fontSizeTitle = screenWidth * 0.05;
//     final double fontSizeText = screenWidth * 0.04;
//     final double borderRadius = 10; // same fixed border radius
//     final double imageHeight = screenHeight * 0.25;
//     final double imageWidth = screenWidth * 0.4;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Wednesday',
//           style: TextStyle(
//               fontSize: fontSizeTitle + 10,
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(padding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'BREAKFAST',
//                   style: TextStyle(
//                       fontSize: fontSizeTitle,
//                       fontWeight: FontWeight.normal,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(borderRadius)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 child: Image.asset(
//                   'assets2/images2/images-25.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: breakfast.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     breakfast[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(breakfast[index])
//                           ? Colors.green.shade700
//                           : Colors.black,
//                       fontWeight: isFoodItem(breakfast[index])
//                           ? FontWeight.bold
//                           : FontWeight.normal,
//                     ),
//                   ),
//                 );
//               },
//             ),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: padding, top: padding),
//                 child: Text(
//                   'LUNCH',
//                   style: TextStyle(
//                       fontSize: fontSizeTitle,
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.normal),
//                 ),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(borderRadius)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 child: Image.asset(
//                   'assets2/images2/dal.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: lunch.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     lunch[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(lunch[index])
//                           ? Colors.green.shade700
//                           : Colors.black,
//                       fontWeight: isFoodItem(lunch[index])
//                           ? FontWeight.bold
//                           : FontWeight.normal,
//                     ),
//                   ),
//                 );
//               },
//             ),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: padding, top: padding),
//                 child: Text(
//                   'DINNER',
//                   style: TextStyle(
//                       fontSize: fontSizeTitle,
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.normal),
//                 ),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(borderRadius)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 child: Image.asset(
//                   'assets2/images2/chana.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: dinner.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     dinner[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(dinner[index])
//                           ? Colors.green.shade700
//                           : Colors.black,
//                       fontWeight: isFoodItem(dinner[index])
//                           ? FontWeight.bold
//                           : FontWeight.normal,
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
class wednesdaypcos extends StatefulWidget {
  const wednesdaypcos({super.key});

  @override
  State<wednesdaypcos> createState() => _wednesdaypcosState();
}

class _wednesdaypcosState extends State<wednesdaypcos> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final imageWidth = screenWidth * 0.4;
    final imageHeight = screenHeight * 0.32;
    final padding = screenWidth * 0.04;
    final fontSizeTitle = screenWidth * 0.05;
    final fontSizeText = screenWidth * 0.04;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Wednesday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('wednesdaypcosindia')
            .doc('WBaWsV8rkmxYUL3x4vu2')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("No data found"),
            );
          }

          final data =
          snapshot.data!.data() as Map<String, dynamic>;

          final List breakfast = data['breakfast'] ?? [];
          final List lunch = data['lunch'] ?? [];
          final List dinner = data['dinner'] ?? [];

          return SingleChildScrollView(
            child: Column(
              children: [

                // -------- BREAKFAST --------

                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'BREAKFAST',
                      style: TextStyle(
                        fontSize: fontSizeTitle,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                if (breakfast.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        breakfast[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: breakfast.length,
                  itemBuilder: (context, index) {
                    final item = breakfast[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- LUNCH --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'lunch',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (lunch.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        lunch[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lunch.length,
                  itemBuilder: (context, index) {
                    final item = lunch[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- DINNER --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'DINNER',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (dinner.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        dinner[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dinner.length,
                  itemBuilder: (context, index) {
                    final item = dinner[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade600,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),
              ],
            ),
          );
        },
      ),
    );
  }
}








