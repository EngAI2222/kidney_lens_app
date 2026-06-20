import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'classifier.dart';
import 'dart:io';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KidneyLens AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xff0B0F19),
        primaryColor: const Color(0xff00F2FE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff111827),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xff00F2FE),
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Cairo', color: Colors.white70),
        ),
      ),
      home: const WelcomeScreen(), // ✅ شاشة الترحيب أولاً
      debugShowCheckedModeBanner: false,
    );
  }
}

// =============================================
// 1️⃣ واجهة الترحيب (Welcome Screen)
// =============================================
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              // الشعار
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff00F2FE).withOpacity(0.2),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.medical_information,
                    size: 80,
                    color: Color(0xff00F2FE),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'KidneyLens AI',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '🩺 تشخيص أمراض الكلى بالذكاء الاصطناعي',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xff00F2FE),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 35),

              // بطاقة: عن المشروع
              _buildInfoCard(
                icon: Icons.medical_services,
                title: 'عن المشروع',
                description:
                    'نظام ذكي يعتمد على تقنيات التعلم العميق (CNN) لتحليل صور الأشعة المقطعية (CT Scan) وتشخيص أربع حالات: كيس كلوي، حصوة، ورم، أو طبيعي.',
              ),
              const SizedBox(height: 14),

              // بطاقة: الدقة
              _buildInfoCard(
                icon: Icons.analytics,
                title: 'دقة النموذج',
                description:
                    'دقة التشخيص الحالية: 84.95% (نموذج CNN محسن)، مع تحسين مستمر لزيادة الدقة.',
              ),
              const SizedBox(height: 14),

              // بطاقة: الخصوصية
              _buildInfoCard(
                icon: Icons.shield,
                title: 'خصوصية طبية مطلقة',
                description:
                    'جميع الصور والبيانات تُعالج محلياً داخل جهازك فقط. لا تُرفع إلى أي خادم خارجي، مما يضمن سرية تامة.',
              ),

              const Spacer(),

              // زر الانتقال للواجهة الرئيسية (بدون خلفية صفراء)
              Container(
                height: 58,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xff00F2FE), Color(0xff4F46E5)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff00F2FE).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DiagnosisScreen(),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_forward, color: Colors.white, size: 22),
                      SizedBox(width: 10),
                      Text(
                        'ابدأ الفحص الذكي',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff14192D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xff0B0F19),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xff00F2FE), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white60,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================
// 2️⃣ واجهة التشخيص (Diagnosis Screen)
// =============================================
class DiagnosisScreen extends StatefulWidget {
  const DiagnosisScreen({super.key});

  @override
  State<DiagnosisScreen> createState() => _DiagnosisScreenState();
}

class _DiagnosisScreenState extends State<DiagnosisScreen> {
  final KidneyClassifier _classifier = KidneyClassifier();
  bool _isModelReady = false;
  File? _image;
  String _result = '';
  double _confidence = 0.0;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      await _classifier.loadModel();
      setState(() => _isModelReady = true);
      debugPrint('✅ Model loaded successfully');
    } catch (e) {
      debugPrint('❌ Failed to load model: $e');
      // عرض رسالة للمستخدم
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('فشل تحميل النموذج: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: 500,
        maxHeight: 500,
      );
      if (picked == null) return;
      setState(() {
        _image = File(picked.path);
        _result = '';
        _confidence = 0.0;
        _isProcessing = true;
      });
      final result = await _classifier.classifyImage(_image!);
      setState(() {
        _result = result['label'];
        _confidence = result['confidence'];
        _isProcessing = false;
      });
    } catch (e) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ: $e'), backgroundColor: Colors.red),
      );
    }
  }

  String _generateReport(String diagnosis, double confidence) {
    switch (diagnosis) {
      case 'Cyst':
        return '✅ تم اكتشاف كيس كلوي. يُنصح بمتابعة الحجم واستشارة طبيب الكلى.';
      case 'Stone':
        return '⚠️ تم اكتشاف حصوة كلوية. يُنصح بشرب الماء بكثرة واستشارة أخصائي.';
      case 'Tumor':
        return '🔴 تم اكتشاف ورم في الكلية. يجب مراجعة أخصائي الأورام فوراً.';
      case 'Normal':
        return '🟢 الكلية تبدو طبيعية. لا توجد علامات تدل على وجود مرض.';
      default:
        return '❓ لم يتم التعرف على التشخيص. يرجى استشارة الطبيب.';
    }
  }

  @override
  void dispose() {
    _classifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KidneyLens AI • المختبر الذكي'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ---- مربع عرض الصورة ----
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xff1F2937),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xff00F2FE).withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff00F2FE).withOpacity(0.05),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: _image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.file(_image!, fit: BoxFit.cover),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.biotech,
                              size: 64,
                              color: Color(0xff00F2FE),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'يرجى رفع أو التقاط صورة للأشعة (CT Scan)',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: Colors.white54,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 25),

            // ---- أزرار الكاميرا والمعرض ----
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isModelReady
                        ? () => _pickImage(ImageSource.camera)
                        : null,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text(
                      'الكاميرا',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff4F46E5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isModelReady
                        ? () => _pickImage(ImageSource.gallery)
                        : null,
                    icon: const Icon(Icons.photo_library),
                    label: const Text(
                      'المعرض',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff00F2FE),
                      foregroundColor: const Color(0xff0B0F19),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ---- مؤشر التحميل ----
            if (_isProcessing)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: LinearProgressIndicator(
                  color: Color(0xff00F2FE),
                  backgroundColor: Color(0xff1F2937),
                ),
              ),

            // ---- بطاقة النتيجة ----
            if (!_isProcessing && _result.isNotEmpty)
              Expanded(
                flex: 2,
                child: Card(
                  color: const Color(0xff111827),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: Color(0xff4F46E5), width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'تحليل الذكاء الاصطناعي:',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.5),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _result,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff00F2FE),
                                ),
                              ),
                              Text(
                                '${(_confidence * 100).toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: _confidence,
                            backgroundColor: const Color(0xff1F2937),
                            color: Colors.greenAccent,
                          ),
                          const Divider(height: 24, color: Colors.white10),
                          Text(
                            'التقرير الطبي الاسترشادي:',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.5),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _generateReport(_result, _confidence),
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
