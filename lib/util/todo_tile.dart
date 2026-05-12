import 'package:flutter/material.dart';

class TodoTile extends StatefulWidget {
  const TodoTile({
    super.key,
    required this.tName,
    required this.isChecked,
    required this.onChanged,
    required this.onDelete,
  });

  final String tName;
  final bool isChecked;
  final Function(bool?) onChanged;
  final VoidCallback onDelete;

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            // Checkbox
            Checkbox(
              value: widget.isChecked,
              onChanged: widget.onChanged,
            ),

            const SizedBox(width: 10),

            // Text (Flexible)
            Expanded(
              child: Text(
                widget.tName,
                style: TextStyle(
                  fontSize: 18,
                  decoration: widget.isChecked
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
                overflow: TextOverflow.ellipsis, // prevents overflow
                maxLines: 1,
              ),
            ),

            // Delete Button
            IconButton(
              onPressed: widget.onDelete,
              icon: const Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}