import 'package:flutter/material.dart';
import 'package:azures_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = [
    _NotificationData('Test', 'Post', 'Description'),
    _NotificationData(
      'Honey Alcantara',
      'Enjoying a quiet afternoon',
      'Reacted to your post',
    ),
    _NotificationData(
      'Mika Santos',
      'Take a break and recharge',
      'Commented on your post',
    ),
    _NotificationData('Jamie Cruz', 'Weekend food trip', 'Liked your photo'),
    _NotificationData(
      'Alex Reyes',
      'One step at a time',
      'Reacted to your post',
    ),
    _NotificationData(
      'Sam Lee',
      'A new playlist for the commute',
      'Commented on your post',
    ),
    _NotificationData(
      'Taylor Kim',
      'Sunshine makes everything brighter',
      'Liked your photo',
    ),
    _NotificationData(
      'Jordan Park',
      'Thanks for the kind messages',
      'Reacted to your post',
    ),
    _NotificationData(
      'Gehlee Dangca',
      'Closer Official Music Video',
      'Mentioned you in a post',
    ),
    _NotificationData('Ouro Kronii', 'Cutie owl', 'Commented on your photo'),
    _NotificationData(
      'Kyle Smith',
      'Holiday season with friends',
      'Liked your photo',
    ),
    _NotificationData(
      'Mika Santos',
      'Take a break and recharge',
      'Mentioned you in a comment',
    ),
    _NotificationData(
      'Honey Alcantara',
      'Enjoying a quiet afternoon',
      'Commented on your post',
    ),
    _NotificationData('Alex Reyes', 'One step at a time', 'Liked your post'),
    _NotificationData(
      'Jamie Cruz',
      'Weekend food trip',
      'Mentioned you in a comment',
    ),
    _NotificationData(
      'Sam Lee',
      'A new playlist for the commute',
      'Reacted to your post',
    ),
    _NotificationData(
      'Taylor Kim',
      'Sunshine makes everything brighter',
      'Commented on your photo',
    ),
    _NotificationData(
      'Jordan Park',
      'Thanks for the kind messages',
      'Liked your post',
    ),
    _NotificationData(
      'Gehlee Dangca',
      'Closer Official Music Video',
      'Reacted to your post',
    ),
    _NotificationData('Ouro Kronii', 'Cutie owl', 'Liked your photo'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return NotificationWidget(
          name: notification.name,
          post: notification.post,
          description: notification.description,
          avatarImage: _avatarFor(notification.name),
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 1),
    );
  }

  String? _avatarFor(String name) {
    switch (name) {
      case 'Gehlee Dangca':
        return 'assets/images/closer.png';
      case 'Jamie Cruz':
        return 'assets/images/food.png';
      case 'Kyle Smith':
        return 'assets/images/holiday.png';
      case 'Taylor Kim':
        return 'assets/images/sunshine.png';
      case 'Ouro Kronii':
        return 'assets/images/owl.jpg';
      case 'Test':
        return null;
      default:
        return 'assets/images/virgo.png';
    }
  }
}

class _NotificationData {
  const _NotificationData(this.name, this.post, this.description);

  final String name;
  final String post;
  final String description;
}
