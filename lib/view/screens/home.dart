import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:furat1/controller/home_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/core/functions/alertdialogexitapp.dart';
import 'package:furat1/view/widghets/custombutomabb.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        floatingActionButton: RawMaterialButton(
          splashColor: Colors.transparent, // إزالة لون الـ splash
highlightColor: Colors.transparent,
  onPressed: () {
    // Get.toNamed(AppRoutsName.carttest);
  },
  fillColor: AppColors.whiteColor,
  shape: CircleBorder(),
  // elevation: 4,
  constraints: BoxConstraints.tightFor(width: 70, height: 70),
  child:
  SvgPicture.asset(
  'assets/icons/fire.svg',
  width: 25,
  height: 32,
  colorFilter: const ColorFilter.mode(
    Color(0xFFFF4C00), // اللون المأخوذ من SVG
    BlendMode.srcIn,
  ),
)
),
         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          padding: EdgeInsets.symmetric(horizontal: 2),
          color: AppColors.whiteColor,
          height: 80,
          // notchMargin: 10,
          child: Row(
            children: [
              ...List.generate(controller.listPages.length + 1, (index) {
                int i = index > 2 ? index - 1 : index;
                return index == 2
                    ? const Spacer()
                    : CustomBottomAbb(
                        onPressed: () {
                          controller.changePages(i);
                        },
                        text: controller.titleButtomAbbar[i],
                        iconData: controller.listIconData[i],
                        active: controller.curentpage == i ? true : false);
              })
            ],
          ),
        ),
        body: WillPopScope(
            child: Stack(
              children: [
                controller.listPages.elementAt(controller.curentpage),
                 controller.myServices.sharedPreferences.getString("login")=="1"?SizedBox():
          Positioned
          (
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),
              width: MediaQuery.of(context).size.width,
              height: 60,
              decoration: BoxDecoration(
                color: Color.fromARGB(171, 0, 0, 0),
                // borderRadius: BorderRadius.circular(10)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("انضم لعالم من المزايا الحصرية!",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(color: AppColors.whiteColor,
                  fontSize: 12,fontWeight: FontWeight.w600
                  ),
                  ),
                  Expanded(child: Container()),
                  // SizedBox(width: 80,),
                  InkWell(
                    onTap: (){
                      controller.goToLoginScreen();
                    },
                    child: Container(
                      width: 90,
                      height: 25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: AppColors.whiteColor
                      ),
                      child: Center(child: Text("سجل دخول",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.blackColor,
                      fontSize: 9,fontWeight: FontWeight.w700
                      ),
                      ),
                      
                      ),
                    ),
                  )
              
                ],
              ),
            ))
              ],
            ),
            onWillPop: alertDialogExitApp),
      ),
    );
  }
}