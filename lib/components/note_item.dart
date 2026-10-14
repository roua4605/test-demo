import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteItem extends StatelessWidget {

  final Note note;

  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const NoteItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      child: ListTile(

        contentPadding: const EdgeInsets.all(15),

        leading: Container(

          width: 45,
          height: 45,

          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,

            borderRadius: BorderRadius.circular(12),
          ),

          child: const Icon(
            Icons.note_alt,
            color: Colors.deepPurple,
          ),
        ),

        title: Text(
          note.title,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),

        subtitle: Text(
          note.content,

          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),

        onTap: onTap,

        trailing: Row(
          mainAxisSize: MainAxisSize.min,

          children: [

            IconButton(
              onPressed: onEdit,

              icon: const Icon(
                Icons.edit,
                color: Colors.deepPurple,
              ),
            ),

            IconButton(
              onPressed: onDelete,

              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}