import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final ImageProvider<dynamic> coverImage;
  final ImageProvider<dynamic> avatar;
  final String title;
  final String subtitle;
  final List<Widget> actions;

  const ProfileHeader(
      {Key? key,
      required this.coverImage,
      required this.avatar,
      required this.title,
      required this.subtitle,
      required this.actions})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Ink(
          height: MediaQuery.of(context).size.height * 0.270,
          decoration: BoxDecoration(
            image: DecorationImage(
                image: coverImage as ImageProvider<Object>, fit: BoxFit.cover),
          ),
        ),
        /* Ink(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black38,
          ),
        ),*/

        Container(
          width: double.infinity,
          margin:
              EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.200),
          child: Column(
            children: <Widget>[
              Avatar(
                //for image from server
                // image: avatar,
                image: AssetImage('assets/userinfo.png'),
                radius: MediaQuery.of(context).size.height * 0.09,
                backgroundColor: Colors.lightGreen[400] ?? Colors.lightGreen,
                borderColor: Colors.green,
                borderWidth: MediaQuery.of(context).size.height * 0.00,
              ),

              /* Text(
                title,
                style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.040,
                    color: Colors.black),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 5.0),
                Text(
                  subtitle,
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.030,
                      color: Colors.black),
                ),]*/
            ],
          ),
        )
      ],
    );
  }
}

class Avatar extends StatelessWidget {
  final ImageProvider<dynamic> image;
  final Color borderColor;
  final Color backgroundColor;
  final double radius;
  final double borderWidth;

  const Avatar(
      {Key? key,
      required this.image,
      this.borderColor = Colors.grey,
      required this.backgroundColor,
      this.radius = 30,
      this.borderWidth = 5})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius + borderWidth,
      backgroundColor: borderColor,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor != null
            ? backgroundColor
            : Theme.of(context).primaryColor,
        child: CircleAvatar(
          backgroundColor: Colors.white,
          radius: radius - borderWidth,
          backgroundImage: image as ImageProvider<Object>,
        ),
      ),
    );
  }
}
