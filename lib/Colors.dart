import 'package:flutter/material.dart';
import 'Quiz.dart';


// Page3 receives the color name and the actual Color value
class Page3 extends StatelessWidget {
  final String colorName; // The name of the color
  final Color color; // The actual Color used for the circle and text

  const Page3({Key? key, required this.colorName, required this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
  return Scaffold(

    // ------------------ APP BAR -----------------
      appBar: AppBar(
        title: Text('Let’s have fun learning colors today! 🖌️🌟' ,
          style: TextStyle(
            fontFamily: 'Comic Sans MS',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),


    // ------------------ BODY CONTENT -------------------
    body: Column(

      // pushes elements to top and bottom evenly
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        const SizedBox(height: 60),  // Space at the top

        // ------------------ COLOR CIRCLE ------------------
        CircleAvatar(
          radius: 100, // Size of the circle
          backgroundColor: color,  // Circle uses passed-in color
        ),


        // ------------------ COLOR NAME TEXT -----------------
        Text(
          colorName, // Display the color name
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: color, // the text is the same color of the circle
          ),
        ),


        // ------------------ BOTTOM BUTTONS --------------------------
        Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              // ---------- PREVIOUS PAGE BUTTON --------------------------
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop(); // Go back to Page2
                },
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                label: const Text('Previous Page',
                    style: TextStyle(color: Colors.white , fontSize: 20,)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),


              // ------------------ VOICE BUTTON ----------------
              ElevatedButton.icon(
                onPressed: () {
                  // add my voice function here later
                },
                icon: const Icon(Icons.volume_up, color: Colors.white),
                label:
                const Text('Voice', style: TextStyle(color: Colors.white , fontSize: 20,)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 25, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),


              // ------------------- QUIZ BUTTON -----------------------
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizPage()),
                  );
                },
                icon: const Icon(Icons.quiz, color: Colors.white),
                label:
                const Text('Quiz', style: TextStyle(color: Colors.white , fontSize: 20,)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ],
          ),
        ),
      ],
    ),



  );
  }

}
