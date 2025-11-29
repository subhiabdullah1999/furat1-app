import 'dart:io';

import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appNameRouts.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

abstract class SignUpTowController extends GetxController {
  goBack();
   goToScreenConfirmCode();
   goToLogin();
}

class SignUpTowControllerImp extends SignUpTowController{
  late TextEditingController phonenumber;
  bool confirmPre = false;
  @override
  goBack() {
    Get.back();
  }

  confirmPrev(){
    if(confirmPre== false){
      confirmPre= true;
    }else{
      confirmPre =false;
    }
    update();
  }

  bool isShowwPassword = true;
  showPassword() {
    isShowwPassword = isShowwPassword == false ? true : false;
    update();
  }
  
 
  goToScreenSignUpTow() {
    Get.toNamed(AppRoutsName.signUpTow);
  }

     Rx<File?> selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImageFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
    update();
  }

  Future<void> pickImageFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
    update();
  }

   void showImagePickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('اختر مصدر الصورة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('التقاط صورة'),
                onTap: () {
                  Navigator.pop(context);
                  pickImageFromCamera();
                  update();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('اختر من المعرض'),
                onTap: () {
                  Navigator.pop(context);
                  pickImageFromGallery();
                  update();
                },
              ),
            ],
          ),
        );
      },
    );
  }
   @override
  void onInit() {
    phonenumber = TextEditingController();
    

    super.onInit();
  }
  
  @override
  goToScreenConfirmCode() {
    Get.toNamed(AppRoutsName.confirmCode);
  }
  
  @override
  goToLogin() {
 Get.offAllNamed(AppRoutsName.login);
  }
  
 
  
}