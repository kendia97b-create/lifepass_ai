import 'package:flutter/material.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  final TextEditingController controller = TextEditingController();

  final List<String> notes = [];

  void addNote() {
    if (controller.text.isEmpty) return;

    setState(() {
      notes.add(controller.text);
      controller.clear();
    });
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Σημειώσεις"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Γράψε σημείωση",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: addNote,
            child: const Text("Αποθήκευση"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(notes[index]),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),

                    onPressed: () {
                      deleteNote(index);
                    },
                  ),
                );

              },
            ),
          ),

        ],
      ),
    );
  }
}
