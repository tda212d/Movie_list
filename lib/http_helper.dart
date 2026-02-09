import 'dart:convert'; // ใช้สำหรับแปลง JSON เป็นข้อมูลที่แอปเข้าใจ
import 'dart:io';      // ใช้สำหรับเช็คสถานะการเชื่อมต่อ (HttpStatus)
import 'package:http/http.dart' as http; // พระเอกของเรา แพ็กเกจ http
import 'movie.dart';   // นำเข้า Model ที่เราสร้างไว้ในขั้นตอนที่ 2

class HttpHelper {
  // ⚠️ สำคัญ: อย่าลืมเปลี่ยนตรงนี้เป็น Key ของคุณเองที่ได้จากขั้นตอนที่ 1
  final String urlKey = 'api_key=9e097eff7d6e8a02ae1c801512402293'; 
  
  final String urlBase = 'https://api.themoviedb.org/3/movie';
  final String urlUpcoming = '/upcoming?';
  final String urlLanguage = '&language=th-TH'; // ผมเปลี่ยนเป็นภาษาไทยให้เลย (th-TH)

  // ฟังก์ชันสำหรับดึงข้อมูลหนัง (ทำงานแบบ Asynchronous)
  Future<List<Movie>> getUpcoming() async {
    // 1. ประกอบร่าง URL เข้าด้วยกัน
    final String upcoming = urlBase + urlUpcoming + urlKey + urlLanguage;
    
    // 2. ส่งคำขอไปที่เว็บ (Request)
    // 🛑 จุดที่แก้: ต้องใช้ Uri.parse() ครอบ URL ที่เป็น String เสมอ
    http.Response result = await http.get(Uri.parse(upcoming));

    // 3. เช็คว่าเว็บตอบกลับมาว่า "โอเค" หรือไม่ (Status Code 200)
    if (result.statusCode == HttpStatus.ok) {
      // 4. แปลงข้อมูล JSON ที่ได้มา
      final jsonResponse = json.decode(result.body);
      
      // 5. เจาะเข้าไปเอาเฉพาะส่วน 'results' ที่เป็นลิสต์รายการหนัง
      final moviesMap = jsonResponse['results'];
      
      // 6. แปลงข้อมูลแต่ละชิ้นให้เป็น Movie Object ด้วยคำสั่ง map
      List<Movie> movies = List<Movie>.from(
          moviesMap.map((i) => Movie.fromJson(i))); 

      return movies;
    } else {
      // ถ้ามีปัญหา (เช่น เน็ตหลุด, Key ผิด) ให้ส่งลิสต์ว่างกลับไป
      return []; 
    }
  }
}