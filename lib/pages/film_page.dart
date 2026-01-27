import 'package:flutter/material.dart';
import 'package:flutter_project_1/pages/mobile/film_page_mobile.dart';
import 'package:flutter_project_1/pages/widescreen/film_page_widescreen.dart';

class FilmPage extends StatelessWidget {
  const FilmPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return isMobile ? FilmPageMobile() : FilmPageWidescreen();
  }
}
