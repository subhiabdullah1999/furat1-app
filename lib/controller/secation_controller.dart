import 'package:get/get.dart';

abstract class SecationController extends GetxController {}

class SecationControllerImp extends SecationController{

  int indexProName = 0;
  List <Map<String, dynamic>> gategList=[
    {'name': "أواني", 'image': 'assets/images/51.png'},
    {'name': "الخلاطات", 'image': 'assets/images/52.png'},
    {'name': "إسبريسو", 'image': 'assets/images/53.png'},
    {'name': "شوايات كهربائية", 'image': 'assets/images/54.png'},
    {'name': "حافظات حرارة", 'image': 'assets/images/55.jpg'},
    {'name': "أفران", 'image': 'assets/images/56.png'},
    {'name': "غسالات", 'image': 'assets/images/57.png'},
    {'name': "التبريد", 'image': 'assets/images/58.png'},
    {'name': 'صحون', 'image': 'assets/images/59.png'},
    {'name': 'تخزين وتنظيم', 'image': 'assets/images/60.png'},
    {'name': 'أدوات التقديم', 'image': 'assets/images/62.png'},
    {'name': "نظافة", 'image': 'assets/images/62.png'},
    {'name': "قوالب حلويات", 'image': 'assets/images/63.png'},
    {'name': "ملاعق طبخ", 'image': 'assets/images/64.png'},
    {'name': "سيراميك", 'image': 'assets/images/65.jpg'},
    {'name': "أطقم ضيافة", 'image': 'assets/images/66.png'},
    {'name': "طاولات", 'image': 'assets/images/67.png'},
    {'name': "كؤوس وأكواب", 'image': 'assets/images/68.png'},
    {'name': 'الكاميرا والتصوير', 'image': 'assets/images/60.png'},
    {'name': "أطقم ضيافة", 'image': 'assets/images/55.jpg'},
    {'name': "أطقم ضيافة", 'image': 'assets/images/67.png'},
    {'name': "أطقم ضيافة", 'image': 'assets/images/54.png'},
    {'name': "أطقم ضيافة", 'image': 'assets/images/62.png'},

  ];

  List<String>ProdName =[
    "الأكثر مبيعاً",
    "أدوات المطبخ",
    "كهربائيات",
    "الصحة والجمال",
    "الأزياء",
    "السيارات",
    "مستلزمات الرياضة",
    "الأطفال",
    "الهواتف الذكية",
    "أثاث منزلي",
    "الكاميرا والتصوير ",
    "الأحذية",
    "الحقائب",
    "مستلزمات المدرسة",
    "أجهزة الكمبيوتر",
    "الفناء والحديقة",
    "مستلزمات المدرسة",
    "الفناء والحديقة",
    "الفناء والحديقة",
    

  ];

  updateApp(){
    update();
  }
}