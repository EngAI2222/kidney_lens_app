import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class KidneyClassifier {
  // الرابط السحابي النشط الخاص بك على كولاب حالياً
  final String _cloudUrl = 'https://easy-cycles-joke.loca.lt/predict';

  // دالة تحميل الموديل (أصبحت فارغة لأن الموديل محمل بالفعل في السحابة)
  Future<void> loadModel() async {
    // السيرفر جاهز في السحاب، لا داعي لانتظار التحميل المحلي
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // دالة إرسال الصورة إلى سيرفر جوجل كولاب واستقبال النتيجة
  Future<Map<String, dynamic>> classifyImage(File imageFile) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(_cloudUrl));

      // إضافة ملف الصورة إلى الطلب المرسل
      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile.path),
      );

      // إرسال الطلب واستقبال الرد
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        // فك تشفير البيانات القادمة من السيرفر السحابي
        var data = jsonDecode(response.body);

        // إرجاع النتيجة بنفس التنسيق الذي يتوقعه ملف main.dart
        return {
          'label': data['result'] ?? 'Unknown',
          'confidence': (data['confidence'] ?? 0.0) as double,
        };
      } else {
        throw Exception('السيرفر أعاد خطأ برمز: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('فشل الاتصال بالسيرفر السحابي: $e');
    }
  }

  // دالة إغلاق الموديل عند الخروج من الشاشة
  void dispose() {
    // لا يوجد مصادر محلية لإغلاقها الآن
  }
}
