import 'package:photo_manager/photo_manager.dart';

void requestPermission() async{
  outerloop:
  while(true){
    final permitted = await PhotoManager.requestPermissionExtend();
    if(permitted.isAuth){
      break outerloop;
    }else{
      continue outerloop;
    }
  }
}