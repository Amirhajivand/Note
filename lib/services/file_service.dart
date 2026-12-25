import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class FileService {
  static Future<String> keepFile(String source,{String? folder}) async {
    final root=await getApplicationDocumentsDirectory(); final dir=Directory(p.join(root.path,folder??'attachments')); await dir.create(recursive:true);
    final name='${DateTime.now().microsecondsSinceEpoch}_${p.basename(source)}'; final target=p.join(dir.path,name); await File(source).copy(target); return target;
  }
  static Future<String?> pickImage() async {final x=await ImagePicker().pickImage(source:ImageSource.gallery,imageQuality:88,maxWidth:2200); if(x==null)return null;return keepFile(x.path,folder:'images');}
  static Future<String?> pickPdf() async {final r=await FilePicker.platform.pickFiles(type:FileType.custom,allowedExtensions:['pdf'],withData:false); final path=r?.files.single.path;if(path==null)return null;return keepFile(path,folder:'pdfs');}
}
