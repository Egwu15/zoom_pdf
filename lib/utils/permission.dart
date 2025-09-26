import 'package:permission_handler/permission_handler.dart';

Future<bool> requestStoragePermission() async {
  var status = await Permission.mediaLibrary.request();
  return status.isGranted;
}
