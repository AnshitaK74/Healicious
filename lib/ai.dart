// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import'package:http/http.dart' as http;
//
// const String apiKey = "AQ.Ab8RN6Jd5uh77d_q5v4IY51_5ky8vPMm6Cu1slIlLgj3SX-N2w";
//
// class meal extends StatefulWidget {
//   const meal({super.key});
//
//   @override
//   State<meal> createState() => _mealState();
// }
//
// class _mealState extends State<meal> {
//   String selectedGoal = "Weight Loss";
//   String selectedDiet = "Veg";
//   String selectedCuisine = "Indian";
//
//
//   String data="";
//
//   Future<void> generatePlan() async{
//
//     String prompt =
//         "Create a simple one-day diet plan for a person whose goal is $selectedGoal, "
//         "who eats $selectedDiet food, and prefers $selectedCuisine cuisine. "
//         "Include breakfast, lunch, dinner and one snack with approx calories.";
//
//
//
// String url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";
//     try {
//       final response = await http.post(Uri.parse(''),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode
//           ({
//           "contents": [
//           {
//           "parts": [
//           {"text": prompt}
//           ]
//           }
//           ]
//           })
//
//
//     );
//
//     if(response.statusCode==200 || response.statusCode==201){
//     final data=jsonDecode(response.body);
//     }
//     else{
//     print('something went wrong');
//     }
//   }
//   catch(e){
//       print('Exception:$e(response.body');
//     }
//
//
//
// }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5FAF5),
//
//       appBar: AppBar(
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//         title: Text(
//           'AI Diet Planner',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             // Header
//             Text(
//               'Create Your Personalized Diet Plan',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green.shade900,
//               ),
//             ),
//
//             const SizedBox(height: 8),
//
//             Text(
//               'Tell us a few things about yourself and our AI will create a diet plan for you.',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade700,
//                 height: 1.4,
//               ),
//             ),
//
//             const SizedBox(height: 28),
//
//             // Goal
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Tell us about your Goal',
//                 style: TextStyle(
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             DropdownButtonFormField<String>(
//               decoration: InputDecoration(
//                 labelText: 'Select Goal',
//                 prefixIcon: Icon(
//                   Icons.flag_outlined,
//                   color: Colors.green.shade700,
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade100,
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade700,
//                     width: 2,
//                   ),
//                 ),
//               ),
//               items: [
//                 DropdownMenuItem(
//                   value: 'Weight Loss',
//                   child: Text('Weight Loss'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Muscle Gain',
//                   child: Text('Muscle Gain'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Weight Gain',
//                   child: Text('Weight Gain'),
//                 ),
//               ],
//               onChanged: (value) {},
//             ),
//
//             const SizedBox(height: 24),
//
//             // Diet Preference
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Choose your Diet Preference',
//                 style: TextStyle(
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             DropdownButtonFormField<String>(
//               decoration: InputDecoration(
//                 labelText: 'Select Diet',
//                 prefixIcon: Icon(
//                   Icons.restaurant_outlined,
//                   color: Colors.green.shade700,
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade100,
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade700,
//                     width: 2,
//                   ),
//                 ),
//               ),
//               items: [
//                 DropdownMenuItem(
//                   value: 'Veg',
//                   child: Text('Vegetarian'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Non-Veg',
//                   child: Text('Non-Vegetarian'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Vegan',
//                   child: Text('Vegan'),
//                 ),
//               ],
//               onChanged: (value) {},
//             ),
//
//             const SizedBox(height: 24),
//
//             // Cuisine
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Choose your Cuisine',
//                 style: TextStyle(
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             DropdownButtonFormField<String>(
//               decoration: InputDecoration(
//                 labelText: 'Select Cuisine',
//                 prefixIcon: Icon(
//                   Icons.public,
//                   color: Colors.green.shade700,
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade100,
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide(
//                     color: Colors.green.shade700,
//                     width: 2,
//                   ),
//                 ),
//               ),
//               items: [
//                 DropdownMenuItem(
//                   value: 'Japanese',
//                   child: Text('Japanese'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Indian',
//                   child: Text('Indian'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Chinese',
//                   child: Text('Chinese'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'Thai',
//                   child: Text('Thai'),
//                 ),
//               ],
//               onChanged: (value) {},
//             ),
//
//             const SizedBox(height: 35),
//
//             // Generate Button
//             SizedBox(
//               width: double.infinity,
//               height: 55,
//               child: ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: const Icon(
//                   Icons.auto_awesome,
//                   color: Colors.white,
//                 ),
//                 label: const Text(
//                   'Generate My Diet Plan',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green.shade700,
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 15),
//
//             Center(
//               child: Text(
//                 'Powered by AI • Personalized for you',
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: Colors.grey.shade600,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// PASTE YOUR REAL GEMINI KEY HERE (starts with AIzaSy...) from aistudio.google.com
const String apiKey =
    "AQ.Ab8RN6KImtbxbj31w6tNmCwiQR_YL2EG_4wCJguDWiMvK98TZQ";

class AI extends StatefulWidget {
  const AI({super.key});

  @override
  State<AI> createState() => _AIState();
}

class _AIState extends State<AI> {
  String selectedGoal = "Weight Loss";
  String selectedDiet = "Veg";
  String selectedCuisine = "Indian";

  bool isLoading = false;
  String data = "";

  Future<void> generatePlan() async {
    setState(() {
      isLoading = true;
      data = "";
    });

    final String prompt =
        "Create a simple one-day diet plan for a person whose goal is $selectedGoal, "
        "who eats $selectedDiet food, and prefers $selectedCuisine cuisine. "
        "Include breakfast, lunch, dinner and one snack with approximate calories.";

    const String url =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.6-flash:generateContent";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "x-goog-api-key": apiKey,
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": prompt,
                }
              ]
            }
          ]
        }),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        final generatedText =
        decoded["candidates"][0]["content"]["parts"][0]["text"];

        setState(() {
          data = generatedText;
        });
      } else {
        setState(() {
          data =
          "Gemini API Error (${response.statusCode})\n\n${response.body}";
        });
      }
    } catch (e) {
      setState(() {
        data = "Connection error: $e";
      });

      print("EXCEPTION: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FAF5),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'AI Diet Planner',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Create Your Personalized Diet Plan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tell us a few things about yourself and our AI will create a diet plan for you.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 28),

            // Goal
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tell us about your Goal',
                style: TextStyle(
                  color: Colors.green.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedGoal,
              decoration: InputDecoration(
                labelText: 'Select Goal',
                prefixIcon: Icon(Icons.flag_outlined, color: Colors.green.shade700),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade100),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade700, width: 2),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'Weight Loss', child: Text('Weight Loss')),
                DropdownMenuItem(value: 'Muscle Gain', child: Text('Muscle Gain')),
                DropdownMenuItem(value: 'Weight Gain', child: Text('Weight Gain')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedGoal = value!;
                });
              },
            ),

            const SizedBox(height: 24),

            // Diet Preference
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Choose your Diet Preference',
                style: TextStyle(
                  color: Colors.green.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedDiet,
              decoration: InputDecoration(
                labelText: 'Select Diet',
                prefixIcon: Icon(Icons.restaurant_outlined, color: Colors.green.shade700),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade100),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade700, width: 2),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'Veg', child: Text('Vegetarian')),
                DropdownMenuItem(value: 'Non-Veg', child: Text('Non-Vegetarian')),
                DropdownMenuItem(value: 'Vegan', child: Text('Vegan')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedDiet = value!;
                });
              },
            ),

            const SizedBox(height: 24),

            // Cuisine
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Choose your Cuisine',
                style: TextStyle(
                  color: Colors.green.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedCuisine,
              decoration: InputDecoration(
                labelText: 'Select Cuisine',
                prefixIcon: Icon(Icons.public, color: Colors.green.shade700),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade100),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.green.shade700, width: 2),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'Japanese', child: Text('Japanese')),
                DropdownMenuItem(value: 'Indian', child: Text('Indian')),
                DropdownMenuItem(value: 'Chinese', child: Text('Chinese')),
                DropdownMenuItem(value: 'Thai', child: Text('Thai')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCuisine = value!;
                });
              },
            ),

            const SizedBox(height: 35),

            // Generate Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : generatePlan,
                icon: isLoading
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Icon(Icons.auto_awesome, color: Colors.white),
                label: Text(
                  isLoading ? 'Generating...' : 'Generate My Diet Plan',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            if (data != "")
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.green.shade100),
                ),
                child: Text(data, style: const TextStyle(fontSize: 14, height: 1.5)),
              ),

            const SizedBox(height: 15),

            Center(
              child: Text(
                'Powered by AI • Personalized for you',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}