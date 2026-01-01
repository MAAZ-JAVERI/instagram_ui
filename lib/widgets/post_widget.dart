import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Username + profile picture
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.grey,
          ),
          title: const Text(
            'username',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: const Icon(Icons.more_vert),
        ),

        // Post image placeholder
        Container(
          height: 250,
          color: Colors.grey[200], // light grey for placeholder
        ),

        // Like, comment, send icons
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: const [
              Icon(Icons.favorite_border),
              SizedBox(width: 12),
              Icon(Icons.comment_outlined),
              SizedBox(width: 12),
              Icon(Icons.send),
            ],
          ),
        ),

        // Likes text
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'Liked by user and others',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 12), // spacing after each post
      ],
    );
  }
}
