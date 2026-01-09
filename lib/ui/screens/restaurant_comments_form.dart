import 'package:flutter/material.dart';

import '../../models/comment.dart';
import '../../models/restaurant.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsForm({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final TextEditingController _feedbackController = TextEditingController();
  int selectedRate = 0;
  String? errorMessage;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void submitComment() {
    setState(() {
      errorMessage = null;
    });

    if (_feedbackController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Please feedback';
      });
      return;
    }

    final comment = Comment(
      feedback: _feedbackController.text.trim(),
      rate: selectedRate,
    );
    widget.restaurant.addComment(comment);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Add a comment',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text('Rate:'),
          DropdownButton<int>(
            value: selectedRate,
            isExpanded: true,
            items: List.generate(6, (index) {
              return DropdownMenuItem(
                value: index,
                child: Row(
                  children: [
                    Text('$index'),
                    const SizedBox(width: 8),
                  ],
                ),
              );
            }),
            onChanged: (value) {
              setState(() {
                selectedRate = value!;
              });
            },
          ),
          const SizedBox(height: 16),
          const Text('Feedback:'),
          TextField(
            controller: _feedbackController,
            maxLines: 3,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: 'Enter your feedback',
              errorText: errorMessage,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: submitComment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 65, 205, 240),
              ),
              child: const Text(
                'COMMENT',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}// YOUR CODE