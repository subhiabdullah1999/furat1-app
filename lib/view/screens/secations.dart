import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:furat1/controller/secation_controller.dart';
import 'package:furat1/core/constans/appColors.dart';
import 'package:furat1/view/widghets/icon_cart_appbar.dart';
import 'package:furat1/view/widghets/search_appbar.dart';
import 'package:furat1/view/widghets/text_alfurat_appbar.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class Secations extends StatelessWidget {
  const Secations({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SecationControllerImp());
    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      appBar:  AppBar(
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
                   
                    
                  ],
                ),
              ),
              
            ],
          ),
        ),
      ),
      body:GetBuilder<SecationControllerImp>(builder: (controller)=>
      Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,

        padding: EdgeInsets.symmetric(horizontal: 4,vertical: 6),
        child: Row(
          children: [
            Container(
              width: 121,
              height: MediaQuery.of(context).size.height, 
              decoration: BoxDecoration(
                color: AppColors.whiteColor8
              ),
              child: ListView.builder(
                itemCount: controller.ProdName.length,
                itemBuilder: (context,index){
                  return 
                  InkWell(
                    onTap: (){
                      controller.indexProName=index;
                      controller.update();
                    },
                    child: Container(
                      width: 121,
                      height: 40,
                      color:controller.indexProName==index?AppColors.blackColor:AppColors.whiteColor8 ,
                      child: Center(
                        child: Text(controller.ProdName[index],
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: controller.indexProName==index?AppColors.whiteColor:
                          AppColors.blackColor,
                          fontSize: 10
                        ),
                        ),
                      ),
                    ),
                  )
                  ;
                }),
            ),
            SingleChildScrollView(
              // physics: NeverScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(controller.ProdName[controller.indexProName],
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: AppColors.blackColor,
                      fontSize: 10,fontWeight: FontWeight.w700  ,
                      height: 1.8                ),
                    ),
                  ),
                  Container(
                            padding: EdgeInsets.only(bottom: 240),
                  
                    width: MediaQuery.of(context).size.width-130,
                    height: MediaQuery.of(context).size.height, 
                    child: GridView.builder(
                      itemCount:controller.gategList.length ,
                      
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.8
                      ),
                      
                       itemBuilder: (context,index){
                      return Column(
                        children: [
                          InkWell(
                            onTap: (){},
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor7,
                                shape: BoxShape.circle,
                            
                              ),
                              child: Center(
                                child: Image.asset(controller.gategList[index]["image"],
                                height: 48,
                                width: 39,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 3,),
                          Text(controller.gategList[index]["name"],
                          style:Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColors10,
                          
                          ) ,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ) ;
                    }),
                    
                  ),
                ],
              ),
            )

          ],
        ),
      ))
    );
  }
}