import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

class CloudinaryService {
  final String cloudName = 'di53pfjnr';
  final String uploadPreset = 'dededw';

  /// Upload a single image to specified folder and return both `url` and `public_id`
  Future<Map<String, String>?> uploadImage({
    required File file,
    final String folder = 'Trainers_photos',
  }) async {
    print(6);
    try {
      final uri =
          Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
      final request = http.MultipartRequest('POST', uri)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] = folder
        ..files.add(await http.MultipartFile.fromPath('file', file.path));
      print(100);
      final response = await request.send();
      print(7);
      if (response.statusCode == 200) {
        print(8);
        final resStr = await response.stream.bytesToString();
        print(9);
        final jsonResponse = json.decode(resStr);
        print(10);
        return {
          'url': jsonResponse['secure_url'],
          'public_id': jsonResponse['public_id'],
        };
      } else {
        print('Upload failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error uploading to Cloudinary: $e');
      return null;
    }
  }

  /// Upload multiple certificates in parallel
  Future<List<Map<String, String>>> uploadCertificates({
    required List<File> files,
    String folder = 'trainer_certificates',
  }) async {
    return await Future.wait(files.map((file) async {
      final uri =
          Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
      final request = http.MultipartRequest('POST', uri)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] = folder
        ..files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();
      final resStr = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(resStr);
        return {
          'url': jsonResponse['secure_url'],
          'public_id': jsonResponse['public_id'],
        };
      } else {
        print('Upload failed: $resStr');
        return {'url': '', 'public_id': ''};
      }
    }));
  }

  /// Pick one image (for profile photo)
  Future<File?> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  /// Pick multiple images (for certificates)
  Future<List<File>> pickCertificates() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
    );
    if (result != null) {
      return result.paths
          .whereType<String>()
          .map((path) => File(path))
          .toList();
    }
    return [];
  }
}
