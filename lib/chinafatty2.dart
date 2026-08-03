import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/fries.dart';
import 'package:recepie_app/frytofu.dart';
import 'package:recepie_app/fw.dart';
import 'package:recepie_app/orange.dart';
import 'package:recepie_app/salt.dart';

class chinafatty2 extends StatefulWidget {
  const chinafatty2({super.key});

  @override
  State<chinafatty2> createState() => _chinafatty2State();
}

class _chinafatty2State extends State<chinafatty2> {
  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive values (same style as ChinaDiabetes)
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final cardRadius = screenWidth * 0.025;

    final horizontalPadding = screenWidth * 0.06;
    final verticalPadding = screenHeight * 0.015;

    final titleFontSize = screenWidth * 0.07;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.045;

    return Scaffold(

        appBar: AppBar(
          title: Text('Fat rich Food',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.green.shade800),),
        ),
        body: SingleChildScrollView(

            child: Column(

              children: [
                Padding(
                  padding: EdgeInsets.only(left: 20,top: 15),

                  child: Align(
                    alignment: Alignment.centerLeft,

                    child: Text('Food  To Avoid', style: TextStyle(
                        fontSize: 20, color: Colors.green.shade800),),
                  ),
                ),
                SizedBox(height: 22,),
                StreamBuilder<QuerySnapshot>(
                    stream:FirebaseFirestore.instance.collection('chinagutfried').snapshots(),
                    builder:(context,snapshot){
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(child: Text("No data found"));
                      }

                      final data = snapshot.data!.docs;
                      return GridView.builder(
                        shrinkWrap: true,
                        // 🔥 important inside scroll
                        physics: NeverScrollableScrollPhysics(),
                        // 🔥 disable inner scroll
                        padding: EdgeInsets.all(horizontalPadding),

                        itemCount: data.length,

                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 20,
                          childAspectRatio: 0.62,
                        ),

                        itemBuilder: (context, index) {
                          final item = data[index];

                          return Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  final route = item['route'];

                                  if (route == 'Orange Chicken') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => OrangeChickenPage()),
                                    );
                                  } else if (route == 'Fried Wontons ') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => FriedWontonsPagee()),
                                    );
                                  } else if (route == 'DeepF Fried Tofu') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => FriedTofuPage()),
                                    );
                                  } else if (route == 'Salt Pepper Spare Ribs') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) =>SaltPepperSpareRibsPage()),
                                    );
                                  }
                                },

                                child: Card(
                                  elevation: 6,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        cardRadius),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                        cardRadius),
                                    child: Image.asset(
                                      item['image'],
                                      height: imageHeight,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: screenHeight * 0.01),

                              Text(
                                item['name'],
                                style: TextStyle(
                                  fontSize: textFontSize, // 🔥 fixed
                                  color: Colors.green.shade800,
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
                )
              ]
            )
        )
    );
  }
}


