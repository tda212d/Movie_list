class Movie {
  int? id;
  String title;
  double? voteAverage;
  String? releaseDate;
  String? overview;
  String? posterPath;

  // Constructor: เราใส่ required หน้า title เพราะหนังทุกเรื่องต้องมีชื่อ
  // ส่วนตัวอื่นใส่ ? ไว้ข้างบน แปลว่า "ไม่มีข้อมูลก็ได้" (เป็น null ได้)
  Movie({
    required this.title,
    this.id,
    this.voteAverage,
    this.releaseDate,
    this.overview,
    this.posterPath,
  });

  // Factory Constructor: หน้าที่คือรับ JSON (Map) มาแปลงเป็น Movie Object
  factory Movie.fromJson(Map<String, dynamic> parsedJson) {
    return Movie(
      id: parsedJson['id'],
      title: parsedJson['title'] ?? "", // ถ้าไม่มีชื่อ ให้ใส่ค่าว่าง "" แทน
      
      // ตรงนี้สำคัญ! บางที API ส่งเลขจำนวนเต็มมา แต่เราประกาศเป็น double
      // เราเลยต้องแปลงเป็น num ก่อน แล้วค่อย .toDouble() เพื่อกัน Error
      voteAverage: (parsedJson['vote_average'] as num?)?.toDouble(),
      
      releaseDate: parsedJson['release_date'],
      overview: parsedJson['overview'],
      posterPath: parsedJson['poster_path'],
    );
  }
}