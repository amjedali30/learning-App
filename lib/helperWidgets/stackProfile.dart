import 'package:flutter/material.dart';

Widget avatarStack(List members) {
  return SizedBox(
    width: 60,
    height: 24,
    child: Stack(
      children: List.generate(
        members.length,
        (index) => Positioned(
          left: index * 16.0,
          child: CircleAvatar(
            radius: 12,
            backgroundImage: NetworkImage(members[index].avatar),
          ),
        ),
      ),
    ),
  );
}
