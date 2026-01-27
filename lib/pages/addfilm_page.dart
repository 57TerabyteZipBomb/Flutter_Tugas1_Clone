import 'package:flutter/material.dart';
import 'package:flutter_project_1/pages/mobile/addfilm_page_mobile.dart';
import 'package:flutter_project_1/pages/widescreen/addfilm_page_widescreen.dart';

class AddFilmPage extends StatelessWidget {
  const AddFilmPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return isMobile ? AddFilmPageMobile() : AddFilmPageWidescreen();
  }
}
