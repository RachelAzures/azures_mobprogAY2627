import 'package:flutter/material.dart';
import 'package:azures_mobprog/widgets/custom_info.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static final List<_Post> _posts = [
    _Post(
      userName: 'Honey Alcantara',
      postContent: 'Enjoying a quiet afternoon with a good book.',
      date: DateTime(2026, 10, 11),
      numOfLikes: 100,
    ),
    _Post(
      userName: 'Kyle Smith',
      postContent: 'Kicking off the holiday season with friends!',
      date: DateTime(2026, 12, 2),
      numOfLikes: 42,
      imageSource: 'assets/images/holiday.png',
    ),
    _Post(
      userName: 'Gehlee Dangca',
      postContent: 'GEHLEE - Closer Official Music Video out now! #Closer',
      date: DateTime(2026, 10, 23),
      numOfLikes: 10,
      imageSource: 'assets/images/closer.png',
    ),
    _Post(
      userName: 'Ouro Kronii',
      postContent: 'Cutie owl. #NanashiMumei',
      date: DateTime(2025, 3, 1),
      numOfLikes: 3000,
      imageSource: 'assets/images/owl.jpg',
    ),
    _Post(
      userName: 'Mika Santos',
      postContent: 'A little reminder to take a break and recharge.',
      date: DateTime(2026, 9, 18),
      numOfLikes: 86,
    ),
    _Post(
      userName: 'Jamie Cruz',
      postContent: 'Weekend food trip was worth the wait.',
      date: DateTime(2026, 8, 29),
      numOfLikes: 125,
      imageSource: 'assets/images/food.png',
    ),
    _Post(
      userName: 'Alex Reyes',
      postContent: 'One step at a time. Happy with the progress this week.',
      date: DateTime(2026, 7, 14),
      numOfLikes: 57,
    ),
    _Post(
      userName: 'Sam Lee',
      postContent: 'Found a new playlist for the commute.',
      date: DateTime(2026, 6, 5),
      numOfLikes: 33,
    ),
    _Post(
      userName: 'Taylor Kim',
      postContent: 'Sunshine makes everything feel a little brighter.',
      date: DateTime(2026, 5, 22),
      numOfLikes: 214,
      imageSource: 'assets/images/sunshine.png',
    ),
    _Post(
      userName: 'Jordan Park',
      postContent: 'Thanks everyone for the kind messages!',
      date: DateTime(2026, 4, 9),
      numOfLikes: 71,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return CustomInfo(
          name: post.userName,
          post: post.postContent,
          description: '',
          date: _formatDate(post.date),
          numOfLikes: post.numOfLikes,
          avatarImage: 'assets/images/virgo.png',
          imageUrl: post.imageSource,
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class _Post {
  const _Post({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageSource,
  });

  final String userName;
  final String postContent;
  final DateTime date;
  final int numOfLikes;
  final String? imageSource;
}
