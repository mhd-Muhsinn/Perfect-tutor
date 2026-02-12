import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:perfect_admin/core/constants/cloudindary.dart';

class CloudinaryService {
  final String cloudName = Cloudinary.cloudName;
  final String uploadPreset = Cloudinary.uploadPreset;
  String apiSecret = Cloudinary.apiSecret;
  String apikey = Cloudinary.apiKey;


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

  Future<Map<String, dynamic>?> uploadFile(File file,
      {bool isVideo = false}) async {
    final mediaType = isVideo ? 'video' : 'image';
    final uploadUrl = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/$mediaType/upload',
    );

    try {
      final request = http.MultipartRequest('POST', uploadUrl)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] = 'course_videos'
        ..files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();
      final res = await http.Response.fromStream(response);
      if (response.statusCode == 200) {
        //check all other status code. handle all the cases
        final responseData = json.decode(res.body);
        return responseData;
      } else {
        return null;
      }
    } catch (e) {
      print("Exception during Cloudinary upload: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> updateFile({
    required File newFile,
    required String oldPublicId,
    required bool isVideo,
  }) async {
    // First delete the old file
    await deleteFile(oldPublicId, isVideo: isVideo);

    // Upload the new file
    return await uploadFile(newFile, isVideo: isVideo);
  }

  // DELETE by public_id using Admin API
  Future<void> deleteFile(String publicId, {bool isVideo = false}) async {
    final mediaType = isVideo ? 'video' : 'image';
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    try {
      final String signatureString =
          'public_id=$publicId&timestamp=$timestamp$apiSecret';
      final signature = sha1.convert(utf8.encode(signatureString)).toString();

      final url = Uri.parse(
          'https://api.cloudinary.com/v1_1/$cloudName/$mediaType/destroy');

      final response = await http.post(url, body: {
        'public_id': publicId,
        'api_key': apikey,
        'timestamp': timestamp.toString(),
        'signature': signature,
        'resource_type': mediaType
      });
      if (response.statusCode == 200) {
        // Success
      } else if (response.statusCode == 400) {
        // Handle bad request
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        // Handle auth error
      } else if (response.statusCode == 404) {
        // Handle not found
      } else {
        // Handle other errors
      }
    } catch (e) {
      return;
    }
  }

  ///  (FOR DAILY INSIGHTS, PROFILE, ETC.)
  Future<Map<String, dynamic>?> uploadByType({
    required File file,
    required String resourceType, // image | video | raw
    required String folder,
  }) {
    return _upload(
      file,
      resourceType: resourceType,
      folder: folder,
    );
  }

  Future<void> deleteByType({
    required String publicId,
    required String resourceType,
  }) {
    return delete(
      publicId,
      resourceType: resourceType,
    );
  }

  Future<Map<String, dynamic>?> _upload(
    File file, {
    required String resourceType,
    required String folder,
  }) async {
    final uploadUrl = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/$resourceType/upload',
    );

    try {
      final request = http.MultipartRequest('POST', uploadUrl)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] = folder
        ..files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();
      final res = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        return json.decode(res.body);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<void> delete(
    String publicId, {
    required String resourceType,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    final signatureString =
        'public_id=$publicId&timestamp=$timestamp$apiSecret';
    final signature = sha1.convert(utf8.encode(signatureString)).toString();

    final url = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/$resourceType/destroy',
    );

    await http.post(url, body: {
      'public_id': publicId,
      'api_key': apikey,
      'timestamp': timestamp.toString(),
      'signature': signature,
    });
  }
}
