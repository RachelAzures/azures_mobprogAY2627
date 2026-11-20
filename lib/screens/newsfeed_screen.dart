import 'package:flutter/material.dart';
import 'package:azures_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Gehlee Dangca',
          postContent: 'GEHLEE - Closer Official Music Video out now!!#Gehlee #Closer',
          date: 'Oct 23, 2026',
          numOfLikes: 10,
        ),
        NewsfeedCard(
          userName: 'Ouro Kronii',
          postContent: 'Cutie Owl. #NanashiMumei',
          date: 'March 1, 2025',
          numOfLikes: 3000,
          hasImage: true,
        ),
      ],
    );
  }
}
