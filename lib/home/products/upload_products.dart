import 'dart:convert';
import 'dart:html' as html;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import 'products.dart';

void main() {
  runApp(MyApp());
}

class VideoUploader {
  void pickAndUploadFile(BuildContext context, {required bool isVideo}) {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement();

    if (isVideo) {
      uploadInput.accept = 'video/*';
    } else {
      uploadInput.accept = 'image/*';
      uploadInput.multiple = true; // Allow multiple file selection for images
    }
    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      if (isVideo) {
        final file = files!.first;
        uploadFile(context, file, isVideo: isVideo);
      } else {
        // Handle multiple files for images
        uploadMultipleFiles(context, files!);
      }
    });
  }

  Future<MediaListResponse?> uploadFile(BuildContext context, html.File file,
      {required bool isVideo}) async {
    final reader = html.FileReader();
    reader.readAsArrayBuffer(file);
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(isVideo
          ? 'http://localhost:3014/api/v1/videos'
          : 'http://localhost:3014/api/v1/picture'),
    );
    reader.onLoadEnd.listen((event) async {
      if (reader.readyState != html.FileReader.DONE) return;

      final bytes = reader.result as Uint8List;

      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: file.name,
          contentType:
              isVideo ? MediaType('video', 'mp4') : MediaType('image', 'jpeg'),
        ),
      );
    });
    try {
      var response = await request.send();
      if (response.statusCode == 201) {
        debugPrint('Video uploaded successfully');
        final responseString = await response.stream.bytesToString();
        return MediaListResponse.fromJson(jsonDecode(responseString));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to upload Video')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error uploading Video: $e')));
    }
    return null;
  }

  Future<MediaListResponse?> uploadMultipleFiles(
    BuildContext context,
    List<html.File> files,
  ) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(
          'http://localhost:3014/api/v1/picture/many'), // Replace with your API endpoint for multiple files
    );

    for (var file in files) {
      final reader = html.FileReader();
      reader.readAsArrayBuffer(file);

      await reader.onLoadEnd.first;

      final bytes = reader.result as Uint8List;

      request.files.add(
        http.MultipartFile.fromBytes(
          'files',
          bytes,
          filename: file.name,
          contentType: MediaType('image', 'jpeg'),
        ),
      );
    }

    try {
      var response = await request.send();

      if (response.statusCode == 201) {
        debugPrint('Images uploaded successfully');
        final responseString = await response.stream.bytesToString();
        return MediaListResponse.fromJson(jsonDecode(responseString));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to upload Video')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error uploading Video: $e')));
    }
    return null;
  }
}

class MyApp extends StatelessWidget {
  final VideoUploader uploader = VideoUploader();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'File Upload Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('File Upload Example'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  uploader.pickAndUploadFile(context,
                      isVideo: true); // Upload video
                },
                child: const Text('Upload Video'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  uploader.pickAndUploadFile(context,
                      isVideo: false); // Upload image
                },
                child: const Text('Upload Image'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
