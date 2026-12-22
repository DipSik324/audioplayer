import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox('storage');
  }

  //ИЗБРАННОЕ

  static List<String> getFavorites() {
    var data = Hive.box('storage').get('fav', defaultValue: []);
    return List<String>.from(data);
  }

  static Future<bool> addFavorite(String id) async {
    if (id.isEmpty) return false; // проверка данных

    var list = getFavorites();
    if (!list.contains(id)) {
      list.add(id);
      await Hive.box('storage').put('fav', list); // запись
    }
    return true;
  }

  static Future<void> removeFavorite(String id) async {
    var list = getFavorites();
    list.remove(id);
    await Hive.box('storage').put('fav', list);
  }

  //ИСТОРИЯ

  static List<String> getHistory() {
    var data = Hive.box('storage').get('hist', defaultValue: []);
    return List<String>.from(data);
  }

  static Future<bool> addHistory(String title, String artist) async {
    if (title.isEmpty || artist.isEmpty) return false; // проверка

    var list = getHistory();
    list.insert(0, title + ' - ' + artist);

    if (list.length > 50) {
      list.removeLast();
    }

    await Hive.box('storage').put('hist', list); // запись
    return true;
  }
}