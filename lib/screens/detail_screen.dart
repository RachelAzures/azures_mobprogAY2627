import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:azures_mobprog/constants.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numLikes,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numLikes;
  final String? imageUrl;
  final String? profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _numLikes = widget.numLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _numLikes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.userName,
          style: TextStyle(
            fontSize: ScreenUtil().setSp(18),
            color: Colors.black,
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.imageUrl != null)
                Image.asset(
                  widget.imageUrl!,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(360),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: ScreenUtil().setHeight(360),
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setWidth(20),
                      backgroundColor: fbLightPrimary,
                      backgroundImage: widget.profileImageUrl == null
                          ? null
                          : AssetImage(widget.profileImageUrl!),
                      child: widget.profileImageUrl == null
                          ? Icon(
                              Icons.person,
                              size: ScreenUtil().setSp(20),
                              color: fbDarkPrimary,
                            )
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            style: TextStyle(
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                widget.date,
                                style: TextStyle(
                                  fontSize: ScreenUtil().setSp(15),
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.more_horiz,
                      color: Colors.grey,
                      size: ScreenUtil().setSp(20),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Text(
                  widget.postContent,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      style: _isLiked
                          ? ButtonStyle(
                              side: WidgetStatePropertyAll(
                                BorderSide(
                                  color: Colors.green,
                                  width: ScreenUtil().setWidth(3),
                                ),
                              ),
                              shape: WidgetStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    ScreenUtil().setSp(8),
                                  ),
                                ),
                              ),
                            )
                          : null,
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: fbAccent,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: Text(
                        _numLikes.toString(),
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: Text(
                        'Comment',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: Text(
                        'Share',
                        style: TextStyle(
                          fontSize: ScreenUtil().setSp(12),
                          color: fbDarkPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
