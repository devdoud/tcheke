import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcheke/navigation_menu.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  /// variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  /// Update Current Index When page Scroll
  void updatePageIndicator(index) => currentPageIndex.value = index;

  /// Jump to the specific dot selected  page
  void dotNavigationClick(index) {
    currentPageIndex.value = index; 
    pageController.jumpTo(index);
  }

  /// Update Current Index & Jump to the next page
  void nextPage(){
    if(currentPageIndex.value == 2){
      Get.to(NavigationMenu());
    } else {
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  /// Update Current Index & Jump to the last page
  void skipPage(){
    currentPageIndex.value = 2; 
    pageController.jumpToPage(2);
  }
}