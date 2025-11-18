class EndPoints {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1/";
  static const String searchCake = "${baseUrl}search.php?s=cake";
  static String searchByKeyword(String keyword) =>
      "${baseUrl}search.php?s=$keyword";
}
