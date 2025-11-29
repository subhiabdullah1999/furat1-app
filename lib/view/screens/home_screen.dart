import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:furat1/controller/home_screen-controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/view/widghets/icon_cart_appbar.dart';
import 'package:furat1/view/widghets/search_appbar.dart';
import 'package:furat1/view/widghets/text_alfurat_appbar.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart'; // لتنسيق الوقت

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  
  
  String? selectedCurrencyCode;
  int _selectedIndex = 0;
  bool isFavorit  = false;
  List<Map<String, dynamic>> countries = [
    {
      'name': 'سوريا',
      'code': 'SY',
      'flag': '🇸🇾',
      'isDefault': true,
    },
    {
      'name': 'السعودية',
      'code': 'SA',
      'flag': '🇸🇦',
      'isDefault': false,
    },
    {
      'name': 'مصر',
      'code': 'EG',
      'flag': '🇪🇬',
      'isDefault': false,
    },
    {
      'name': 'الإمارات',
      'code': 'AE',
      'flag': '🇦🇪',
      'isDefault': false,
    },
  ];

  List<Map<String, dynamic>> currencies = [
    {
      'name': 'الريال السعودي',
      'code': 'SAR',
      'symbol': 'ر.س',
      'color': Colors.green,
      'isDefault': false,
    },
    {
      'name': 'الدولار الأمريكي',
      'code': 'USD',
      'symbol': '\$',
      'color': Colors.blue,
      'isDefault': true,
    },
    {
      'name': 'اليورو',
      'code': 'EUR',
      'symbol': '€',
      'color': Colors.blue[800],
      'isDefault': false,
    },
    {
      'name': 'الجنيه المصري',
      'code': 'EGP',
      'symbol': 'ج.م',
      'color': Colors.red,
      'isDefault': false,
    },
  ];
  String? selectedCountryCode;
  int _currentBanner = 0;
  int selectedIndex = 0; // for BottomNavigationBar

  // Mock data for categories
  final List<String> mainCategories = [
    'الكل',
    'إلكترونيات',
    'أزياء الأولاد',
    'أزياء النساء',
    'أزياء الرجال',
    "المنزل",
    'أزياء الرجال',
    'أزياء الرجال'
  ];

  // Mock data for grid categories
  final List<Map<String, dynamic>> gridCategories = [
    {'name': 'الهواتف الذكية', 'image': 'assets/images/11.png'},
    {'name': 'أجهزة الألعاب', 'image': 'assets/images/111.png'},
    {'name': 'الشاشات', 'image': 'assets/images/1111.png'},
    {'name': 'الكاميرا والتصوير', 'image': 'assets/images/111.png'},
    {'name': 'الهواتف الذكية', 'image': 'assets/images/11.png'},
    {'name': 'أزياء نساء', 'image': 'assets/images/1111.png'},
    {'name': 'عناية', 'image': 'assets/images/111.png'},
    {'name': 'الكاميرا والتصوير', 'image': 'assets/images/111.png'},

    {'name': 'أحذية', 'image': 'assets/images/11.png'},
    {'name': 'أزياء أطفال', 'image': 'assets/images/1111.png'},
    {'name': 'عناية', 'image': 'assets/images/111.png'},
    {'name': 'الهواتف الذكية', 'image': 'assets/images/11.png'},
    {'name': 'أزياء نساء', 'image': 'assets/images/1111.png'},
    {'name': 'عناية', 'image': 'assets/images/111.png'},
    {'name': 'الكاميرا والتصوير', 'image': 'assets/images/111.png'},

    {'name': 'أزياء رجال', 'image': 'assets/images/11.png'},
    {'name': 'أزياء نساء', 'image': 'assets/images/1111.png'},
    {'name': 'الهواتف الذكية', 'image': 'assets/images/11.png'},
    {'name': 'الكاميرا والتصوير', 'image': 'assets/images/111.png'},


  ];

  final List<Map<String, dynamic>> stories = [
    {'name': 'Love Store', 'image': 'assets/images/31.png'},
    {'name': 'Ikea Store', 'image': 'assets/images/32.png'},
    {'name': 'B&R Store', 'image': 'assets/images/33.png'},
    {'name': 'Green Store', 'image': 'assets/images/34.png'},
    {'name': 'Love Store', 'image': 'assets/images/31.png'},
    {'name': 'Ikea Store', 'image': 'assets/images/32.png'},
    {'name': 'B&R Store', 'image': 'assets/images/33.png'},
    


  ];


  // Mock data for exclusive offers
  final List<Map<String, dynamic>> exclusiveOffers = [
    {
      'image': 'assets/images/22.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'سجل دخول',
      'rate':"4.5",
      "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
      "priceSy":"150.000 ل.س",
      "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/222.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
     {
      'image': 'assets/images/222.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
  ];

  final List<Map<String, dynamic>> moreBuy = [
    {
      'image': 'assets/images/233.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'سجل دخول',
      'rate':"4.5",
      "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
      "priceSy":"150.000 ل.س",
      "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/222.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
     {
      'image': 'assets/images/233.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
  ];

  final List<Map<String, dynamic>> prodFavorite = [
    {
      'image': 'assets/images/41.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'سجل دخول',
      'rate':"4.5",
      "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
      "priceSy":"150.000 ل.س",
      "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/42.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
     {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/42.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
    {
      'image': 'assets/images/43.jpg',
      'discount': '20%',
      'namePro': 'آيفون 16 بلس',
      'buttonText': 'اشترك الآن',
      'rate':"3.5",
       "description":"معالج A18 لتحسين الأداء وعمر البطارية. كاميرا Fusion‏ 48MP مزدوجة لصور عالية الجودة ...",
         "priceSy":"150.000 ل.س",
         "priceOld":"14.000.000 ل.س",
      "priceDolar":"15\$",
      "store":"Ikea Store",
    },
  ];

  

  Widget _buildCurrencyCircle(Map<String, dynamic> currency) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: currency['color'],
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          currency['symbol'],
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    selectedCurrencyCode =
        currencies.firstWhere((c) => c['isDefault'] == true)['code'];
    selectedCountryCode =
        countries.firstWhere((c) => c['isDefault'] == true)['code'];
  }

  @override
  Widget build(BuildContext context) {
    String formattedTime = DateFormat('hh:mm a').format(DateTime.now());
    HomeScreencontrollerImp controller = Get.put(HomeScreencontrollerImp());

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100.0),
        child: AppBar(
      backgroundColor: AppColors.whiteColor,

          flexibleSpace: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconCartAppbar(),
                          const SizedBox(width: 5),
                          TextAlfuratAppbar(),
                        ],
                      ),
                      SearchAppbar(),
                      DropdownButton<String>(
                        value: selectedCountryCode,
                        icon: Icon(Icons.arrow_drop_down),
                        iconSize: 20,
                        elevation: 16,
                        style: TextStyle(color: Colors.deepPurple),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedCountryCode = newValue;
                          });
                        },
                        items: countries
                            .map<DropdownMenuItem<String>>(
                                (Map<String, dynamic> country) {
                          return DropdownMenuItem<String>(
                            value: country['code'],
                            child: Text(
                                countries
                                    .firstWhere(
                                        (c) => c['code'] == selectedCountryCode)["flag"],
                                style: TextStyle(fontSize: 16)),
                          );
                        }).toList(),
                      ),
                      const SizedBox(width: 4),
                      DropdownButton<String>(
                        value: selectedCurrencyCode,
                        icon: Icon(Icons.arrow_drop_down),
                        iconSize: 20,
                        elevation: 16,
                        style: TextStyle(color: Colors.black, fontSize: 16),
                        underline: Container(height: 0),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedCurrencyCode = newValue;
                          });
                        },
                        selectedItemBuilder: (BuildContext context) {
                          return currencies.map<Widget>(
                              (Map<String, dynamic> currency) {
                            return Row(
                              children: [
                                _buildCurrencyCircle(currency),
                              ],
                            );
                          }).toList();
                        },
                        items: currencies.map((Map<String, dynamic> currency) {
                          return DropdownMenuItem<String>(
                            value: currency['code'],
                            child: Row(
                              children: [
                                _buildCurrencyCircle(currency),
                                Text('(${currency['code']})',
                                    style: TextStyle(fontSize: 9)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(mainCategories.length, (index) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            mainCategories[index],
                            style: selectedIndex == index
                                ? Theme.of(context).textTheme.titleLarge!.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.green1)
                                : Theme.of(context).textTheme.titleLarge!.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.green1),
                          ),
                        ),
                      );
                    }),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16.0),
            // Banner Carousel
            CarouselSlider(
              items: [
                _buildBannerItem('assets/images/banar.png', '', ''),
                _buildBannerItem('assets/images/banar.png', '', ''),
                _buildBannerItem('assets/images/banar.png', '', ''),
              ],
              options: CarouselOptions(
                height: 128.0,
                autoPlay: true,
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                viewportFraction: 0.9,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentBanner = index;
                  });
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 3; i++)
                  Container(
                    width: _currentBanner == i ? 16 : 5.0,
                    height: 5.0,
                    margin:
                        const EdgeInsets.symmetric(vertical: 10.0, horizontal: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: (Theme.of(context).brightness == Brightness.dark
                              ? AppColors.whiteColor6
                              : AppColors.blackColors9)
                          .withOpacity(_currentBanner == i ? 0.9 : 0.4),
                    ),
                  ),
              ],
            ),
       
      
      const SizedBox(height: 20.0),
      
      // Categories Grid - Modified to show 3 rows with single horizontal scroll
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      Text(
        'الفئات',
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.blackColors2
            ),
      ),
      InkWell(
        onTap: () {
          // Navigate to all categories page
        },
        child: Text(
          'عرض الكل',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
        ),
      ),
          ],
        ),
      ),
      const SizedBox(height: 10.0),
      SizedBox(
        height: 360, // 3 rows × 120 height each
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3, // 3 rows
      mainAxisSpacing: 0,
      crossAxisSpacing: 15,
      childAspectRatio: 1.40, // Adjust this to control item width/height ratio
          ),
          itemCount: gridCategories.length,
          itemBuilder: (context, index) {
      return _buildCategoryItem(gridCategories[index]);
          },
        ),
      ),
      
      
      
            const SizedBox(height: 20.0),
      
            // Exclusive Offers Section
           Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      Text(
        "عروض حصرية اليوم",
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.blackColors2
            ),
      ),
      InkWell(
        onTap: () {
          // Navigate to all categories page
        },
        child: Text(
          'عرض الكل',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
        ),
      ),
          ],
        ),
      ),
            const SizedBox(height: 10.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: exclusiveOffers.map((offer) {
                  return _buildExclusiveOfferCard(offer);
                }).toList(),
              ),
            ),
            const SizedBox(height: 25.0),
      //             Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text(
      //             "أحدث المنتجات",
      //             style: Theme.of(context)
      //                 .textTheme
      //                 .titleLarge!
      //                 .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
      //                 color: AppColors.blackColors2
      //                 ),
      //           ),
      //           SizedBox(height: 5,),
      //           Text(
      //             "جديدنا بين يديك! تصفح أحدث الإضافات بعناية مختارة.",
      //             style: Theme.of(context)
      //                 .textTheme
      //                 .titleLarge!
      //                 .copyWith(fontSize: 11, fontWeight: FontWeight.w600,
      //                 color: AppColors.blackColors2
      //                 ),
      //           ),
      //         ],
      //       ),
      //       InkWell(
      //         onTap: () {
      //           // Navigate to all categories page
      //         },
      //         child: Row(
      //           children: [
      //             Text(
      //               'عرض الكل',
      //               style: Theme.of(context)
      //                   .textTheme
      //                   .bodyMedium!
      //                   .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
      //             ),
      //             SizedBox(width: 2,),
      //             Icon(Icons.arrow_forward_ios,size: 7,),
      
      //           ],
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      //  const SizedBox(height: 15.0),
      //             SingleChildScrollView(
      //               scrollDirection: Axis.horizontal,
      //               padding: const EdgeInsets.symmetric(horizontal: 16.0),
      //               child: Row(
      //                 children: exclusiveOffers.map((offer) {
      //                   return _buildMoreBuy(offer);
      //                 }).toList(),
      //               ),
      //             ),
      
         Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      Text(
        "الأكثر مبيعاً في سوريا",
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.blackColors2
            ),
      ),
      InkWell(
        onTap: () {
          // Navigate to all categories page
        },
        child: Text(
          'عرض الكل',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
        ),
      ),
          ],
        ),
      ),
            const SizedBox(height: 10.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: moreBuy.map((offer) {
                  return _buildMoreBuyCard(offer);
                }).toList(),
              ),
            ),
      
            const SizedBox(height: 20.0),
      
      // Categories Grid - Modified to show 3 rows with single horizontal scroll
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      Text(
        'المتاجر',
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.blackColors2
            ),
      ),
      InkWell(
        onTap: () {
          // Navigate to all categories page
        },
        child: Text(
          'عرض الكل',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
        ),
      ),
          ],
        ),
      ),
      
      const SizedBox(height: 10.0),
      SizedBox(
        height: 125, // 3 rows × 120 height each
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 1, // 3 rows
      mainAxisSpacing: 0,
      
      childAspectRatio: 1.5, // Adjust this to control item width/height ratio
          ),
          itemCount: stories.length,
          itemBuilder: (context, index) {
      return _buildStoriesItem(stories[index]);
          },
        ),
      ),
      
            const SizedBox(height: 1.0),
            SizedBox(
              height: 168,
              width: MediaQuery.of(context).size.width,
              child: Image.asset("assets/images/adds.png",fit:BoxFit.cover,),
            ),
            const SizedBox(height: 20.0),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      Text(
        'موصى به',
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.blackColors2
            ),
      ),
      InkWell(
        onTap: () {
          // Navigate to all categories page
        },
        child: Text(
          'عرض الكل',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(fontSize: 12, fontWeight: FontWeight.w300),
        ),
      ),
          ],
        ),
      ),
       const SizedBox(height: 10.0),
           SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: GridView.builder(
          shrinkWrap: true, 
          physics: const NeverScrollableScrollPhysics(), 
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2, 
      crossAxisSpacing: 1.0, 
      mainAxisSpacing: 10, 
      childAspectRatio: 0.575, 
          ),
          itemCount: prodFavorite.length,
          itemBuilder: (context, index) {
      final offer = prodFavorite[index];
      return _builProdFavoriteCard(offer);
          },
        ),
      ),
      
            const SizedBox(height: 45.0),
          ],
        ),
      ),

      
    );
  }
  

  Widget _buildCategoryItem(Map<String, dynamic> category) {
    return GestureDetector(
      onTap: () {
        print('Tapped on ${category['name']}');
      },
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: AppColors.whiteColor7,
              // borderRadius: BorderRadius.circular(15.0),
              shape: BoxShape.circle
            ),
            child: Image.asset(
              category['image'],
              width: 40,
              height: 40,
            ),
          ),
          const SizedBox(height: 5.0),
          SizedBox(
            width: 80, // Fixed width for text to prevent overflow
            child: Text(
              category['name'],
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 10,fontWeight: FontWeight.w400,
              color: AppColors.green1
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildStoriesItem(Map<String, dynamic> category) {
    return GestureDetector(
      onTap: () {
        print('Tapped on ${category['name']}');
      },
      child: Column(
        children: [
          Container(
  width: 60,
  height: 60,
  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  decoration: BoxDecoration(
    color: AppColors.whiteColor7,
    shape: BoxShape.circle,
  ),
  child: ClipOval( // ✂️ هذا هو الـ Widget الجديد
    child: Image.asset(
      category['image'],
      width: 60, // 📏 اجعل عرض وطول الصورة بنفس حجم الـ Container
      height: 60,
      fit: BoxFit.cover,
    ),
  ),
),
          const SizedBox(height: 5.0),
          SizedBox(
            width: 80, // Fixed width for text to prevent overflow
            child: Text(
              category['name'],
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 13,fontWeight: FontWeight.w500,
              color: AppColors.green1
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerItem(String imagePath, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.all(5.0),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        child: Stack(
          children: <Widget>[
            Image.asset(imagePath, fit: BoxFit.cover, width: 1000.0),
            Positioned(
              bottom: 0.0,
              left: 0.0,
              right: 0.0,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(200, 0, 0, 0),
                      Color.fromARGB(0, 0, 0, 0)
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                    vertical: 10.0, horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 7,
              left: MediaQuery.of(context).size.width / 2.89,
              child: InkWell(
                onTap: () {},
                child: Container(
                  width: 65,
                  height: 15,
                  decoration: BoxDecoration(
                      color: AppColors.goldColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                      child: Text('Shop Now',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(fontSize: 11))),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildExclusiveOfferCard(Map<String, dynamic> offer) {
    return Container(
      height: 284,
      width: 183,
      margin: const EdgeInsets.only(right: 2,left: 8),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
      
         borderRadius: BorderRadius.circular(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Image.asset(
                  offer['image'],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 10,
                  child: Container(
                    width: 27,
                    height: 27,
                    // padding:
                    //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.redcolor2,
                      // borderRadius: BorderRadius.circular(5),
                      shape: BoxShape.circle
                    ),
                    child: Center(
                      child: Text(
                        offer['discount'],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: AppColors.whiteColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700
                        )
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 10,
                  child: InkWell(
                    onTap: (){
                      setState(() {
                        if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
                      });
                    },
                    child: Container(
                      width: 27,
                      height: 27,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:isFavorit==true?AppColors.redcolor2: AppColors.gry5,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",

                        )
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(
                    offer['namePro'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  Expanded(child: Container()),
                  Icon(Icons.star,size: 8,color: AppColors.goldColor,),
                  Text(
                    offer['rate'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
             Padding(
              padding: const EdgeInsets.symmetric(vertical: 1,horizontal: 10),
              child: Text(
                offer['description'],
                style:Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

             Padding(
              padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        offer["priceSy"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(width: 5,),
                   Text(
                        offer["priceOld"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 8,
                          fontWeight: FontWeight.w500,
                          color: AppColors.redcolor2,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.red,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        
                      ),
                      
                    ],
                  ),
                      SizedBox(height: 5,),

                   Text(
                        offer["priceDolar"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Padding(
              padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 0),
              child: Row(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image:DecorationImage(image: AssetImage("assets/images/ikea.png",
                        
                        ),) 
                        ),
                        
                      ),
                      SizedBox(width: 2,),
                      Text(
                        offer["store"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                   Expanded(child: Container()),
                  InkWell(
                    onTap: (){},
                    child: Container(
                      height: 28,
                      width: 25,
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(3)
                      ),
                      child: Center(child: Image.asset("assets/images/cart1.png")))),
                  
                ],
              ),
            ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

   Widget _buildMoreBuyCard(Map<String, dynamic> offer) {
    return Container(
      height: 284,
      width: 183,
      margin: const EdgeInsets.only(right: 2.0,left: 8),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
      
         borderRadius: BorderRadius.circular(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Image.asset(
                  offer['image'],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
               
                Positioned(
                  top: 8,
                  left: 10,
                  child: InkWell(
                    onTap: (){
                      setState(() {
                        if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
                      });
                    },
                    child: Container(
                      width: 27,
                      height: 27,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:isFavorit==true?AppColors.redcolor2: AppColors.gry5,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",

                        )
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(
                    offer['namePro'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  Expanded(child: Container()),
                  Icon(Icons.star,size: 8,color: AppColors.goldColor,),
                  Text(
                    offer['rate'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
             Padding(
              padding: const EdgeInsets.symmetric(vertical: 1,horizontal: 10),
              child: Text(
                offer['description'],
                style:Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

             Padding(
              padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        offer["priceSy"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(width: 5,),
                   Text(
                        offer["priceOld"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 8,
                          fontWeight: FontWeight.w500,
                          color: AppColors.redcolor2,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.red,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        
                      ),
                      
                    ],
                  ),
                      SizedBox(height: 5,),

                   Text(
                        offer["priceDolar"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Padding(
              padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 0),
              child: Row(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image:DecorationImage(image: AssetImage("assets/images/ikea.png",
                        
                        ),) 
                        ),
                        
                      ),
                      SizedBox(width: 2,),
                      Text(
                        offer["store"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                   Expanded(child: Container()),
                  InkWell(
                    onTap: (){},
                    child: Container(
                      height: 28,
                      width: 25,
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(3)
                      ),
                      child: Center(child: Image.asset("assets/images/cart1.png")))),
                  
                ],
              ),
            ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _builProdFavoriteCard(Map<String, dynamic> offer) {
    return Container(
      height: 284,
      width: 183,
      margin: const EdgeInsets.only(right: 2.0,left: 8),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
      
         borderRadius: BorderRadius.circular(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Image.asset(
                  offer['image'],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
               
                Positioned(
                  top: 8,
                  left: 10,
                  child: InkWell(
                    onTap: (){
                      setState(() {
                        if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
                      });
                    },
                    child: Container(
                      width: 27,
                      height: 27,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:isFavorit==true?AppColors.redcolor2: AppColors.gry5,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",

                        )
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(
                    offer['namePro'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  Expanded(child: Container()),
                  Icon(Icons.star,size: 8,color: AppColors.goldColor,),
                  Text(
                    offer['rate'],
                    style:Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
             Padding(
              padding: const EdgeInsets.symmetric(vertical: 1,horizontal: 10),
              child: Text(
                offer['description'],
                style:Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

             Padding(
              padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        offer["priceSy"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(width: 5,),
                   Text(
                        offer["priceOld"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 8,
                          fontWeight: FontWeight.w500,
                          color: AppColors.redcolor2,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.red,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        
                      ),
                      
                    ],
                  ),
                      SizedBox(height: 5,),

                   Text(
                        offer["priceDolar"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Padding(
              padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 0),
              child: Row(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image:DecorationImage(image: AssetImage("assets/images/ikea.png",
                        
                        ),) 
                        ),
                        
                      ),
                      SizedBox(width: 2,),
                      Text(
                        offer["store"],
                        style:Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                   Expanded(child: Container()),
                  InkWell(
                    onTap: (){},
                    child: Container(
                      height: 28,
                      width: 25,
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(3)
                      ),
                      child: Center(child: Image.asset("assets/images/cart1.png")))),
                  
                ],
              ),
            ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}




