import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final bool showDescription; // ✅ new optional flag

  const TaskCard({
    super.key,
    required this.task,
    this.showDescription = true, // default: show description
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              task.title,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis, // ✅ in case title is too long
            ),

            // ✅ Conditionally show description
            if (showDescription && task.taskContent.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                task.taskContent,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                maxLines: 2, // ✅ avoid overflow
                overflow: TextOverflow.ellipsis,
              ),
            ],

            const SizedBox(height: 6),

            // Status + Deadline
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    task.status.toUpperCase(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: task.status == "completed"
                      ? Colors.green
                      : const Color.fromARGB(255, 19, 86, 65),
                ),
                Text(
                  task.deadline.split("T").first, // YYYY-MM-DD
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
