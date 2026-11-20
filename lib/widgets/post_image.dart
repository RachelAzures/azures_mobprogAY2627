import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostImage extends StatelessWidget {
  final String imageSource;
  final bool isNetwork;
  final double? height;

  const PostImage({
    super.key,
    required this.imageSource,
    this.isNetwork = false,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final double resolvedHeight = height ?? ScreenUtil().setHeight(200);

    Widget buildFallback() {
      return Container(
        height: resolvedHeight,
        color: Colors.grey[300],
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
      child: isNetwork
          ? Image.network(
              imageSource,
              width: double.infinity,
              height: resolvedHeight,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => buildFallback(),
            )
          : Image.asset(
              imageSource,
              width: double.infinity,
              height: resolvedHeight,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => buildFallback(),
            ),
    );
  }
}