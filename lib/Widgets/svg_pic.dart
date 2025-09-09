import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgPic extends StatelessWidget {
  final String asstestName;
  const SvgPic({super.key, required this.asstestName});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(asstestName, fit: BoxFit.cover);
  }
}
