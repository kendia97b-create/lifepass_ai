import 'package:flutter/material.dart';
import 'notes.dart';


class HomePage extends StatelessWidget {

  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "LifePass AI 🤖",
        ),
      ),


      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children: [


            const Text(

              "Ο προσωπικός σου βοηθός ζωής",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),


            const SizedBox(height: 30),



            ElevatedButton(

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (context) =>
                    const NotesPage(),

                  ),

                );

              },

              child: const Text(
                "📝 Σημειώσεις",
              ),

            ),



            ElevatedButton(

              onPressed: () {},

              child: const Text(
                "📅 Ραντεβού",
              ),

            ),



            ElevatedButton(

              onPressed: () {},

              child: const Text(
                "✅ Εργασίες",
              ),

            ),



            ElevatedButton(

              onPressed: () {},

              child: const Text(
                "🤖 AI Βοηθός",
              ),

            ),


          ],

        ),

      ),

    );

  }

}
