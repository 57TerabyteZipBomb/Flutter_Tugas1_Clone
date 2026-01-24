import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/film_model.dart';

class FilmController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var films = <FilmModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFilms();
  }

  void fetchFilms() {
    _db.collection("films").snapshots().listen((snapshot) {
      films.value = snapshot.docs
          .map((doc) => FilmModel.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  Future<void> addFilm(FilmModel film) async {
    await _db.collection("films").add(film.toMap());
  }

  Future<void> updateFilm(FilmModel film) async {
    await _db.collection("films").doc(film.id).update(film.toMap());
  }

  Future<void> deleteFilm(String id) async {
    await _db.collection("films").doc(id).delete();
  }
}
