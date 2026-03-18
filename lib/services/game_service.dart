class GameService {
  int calculateScore(String type, double distance) {
    if (type == "walk") return (distance * 10).toInt();
    if (type == "bike") return (distance * 7).toInt();
    if (type == "car") return (distance * -5).toInt();
    return 0;
  }

  int calculateTerritory(double distance) {
    return distance.toInt(); // 1km = 1칸
  }
}