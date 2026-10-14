import 'package:flutter/material.dart';
import '../components/note_item.dart';
import '../models/note.dart';



class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}


class _NotesScreenState extends State<NotesScreen> {

  List<Note> notes = [
    Note(
      title: 'Réviser Flutter',
      content: 'Apprendre les StatefulWidget et Navigator.',
    ),

    Note(
      title: 'Acheter du pain',
      content: 'Acheter du pain pour demain.',
    ),
  ];

  // =========================
  // ADD NOTE
  // =========================

  void addNote() {

    TextEditingController titleController =
        TextEditingController();

    TextEditingController contentController =
        TextEditingController();

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(
          title: const Text('Add Note'),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                controller: titleController,

                decoration: const InputDecoration(
                  labelText: 'Title',
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: contentController,

                decoration: const InputDecoration(
                  labelText: 'Content',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {

                if (titleController.text.isNotEmpty &&
                    contentController.text.isNotEmpty) {

                  setState(() {

                    notes.add(
                      Note(
                        title: titleController.text,
                        content: contentController.text,
                      ),
                    );

                  });

                  Navigator.pop(context);
                }
              },

              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // DELETE
  // =========================

  void deleteNote(int index) {

    setState(() {
      notes.removeAt(index);
    });
  }

  // =========================
  // EDIT
  // =========================

  void editNote(int index) {

    TextEditingController titleController =
        TextEditingController(
          text: notes[index].title,
        );

    TextEditingController contentController =
        TextEditingController(
          text: notes[index].content,
        );

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(
          title: const Text('Edit Note'),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                controller: titleController,

                decoration: const InputDecoration(
                  labelText: 'Title',
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: contentController,

                decoration: const InputDecoration(
                  labelText: 'Content',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {

                if (titleController.text.isNotEmpty &&
                    contentController.text.isNotEmpty) {

                  setState(() {

                    notes[index] = Note(
                      title: titleController.text,
                      content: contentController.text,
                    );

                  });

                  Navigator.pop(context);
                }
              },

              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // DETAILS
  // =========================

  void showNoteDetails(int index) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(
          title: Text(
            notes[index].title,
          ),

          content: Text(
            notes[index].content,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'My Notes',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: notes.length,

        itemBuilder: (context, index) {

          return NoteItem(
            note: notes[index],

            onTap: () {
              showNoteDetails(index);
            },

            onEdit: () {
              editNote(index);
            },

            onDelete: () {
              deleteNote(index);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,

        onPressed: addNote,

        child: const Icon(Icons.add),
      ),
    );
  }
}