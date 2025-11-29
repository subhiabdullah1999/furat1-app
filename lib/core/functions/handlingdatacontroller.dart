

import 'package:furat1/core/class/statusRequest.dart';

handlingData(response) {
  if (response == StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
