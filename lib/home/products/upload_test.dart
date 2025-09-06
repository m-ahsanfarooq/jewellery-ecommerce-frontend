import 'dart:html' as html;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

void main() {
  runApp(MyApp());
}

class VideoUploader {
  void pickVideo() {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
      ..accept = 'video/*';

    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      final file = files!.first;
      uploadFile(file, isVideo: true);
    });
  }

  void pickImages() {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
      ..accept = 'image/*'
      ..multiple = true;

    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      uploadMultipleFiles(files!, isVideo: false);
    });
  }

  Future<void> uploadFile(html.File file, {required bool isVideo}) async {
    final reader = html.FileReader();
    reader.readAsArrayBuffer(file);

    reader.onLoadEnd.listen((event) async {
      if (reader.readyState != html.FileReader.DONE) return;

      final bytes = reader.result as Uint8List;

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(isVideo
            ? 'http://localhost:3014/api/v1/videos'
            : 'http://localhost:3014/api/v1/picture'), // Replace with your API endpoint
      );

      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: file.name,
          contentType:
              isVideo ? MediaType('video', 'mp4') : MediaType('image', 'jpeg'),
        ),
      );

      try {
        var response = await request.send();

        if (response.statusCode == 201) {
          // Handle successful response
          print('File uploaded successfully');
          final responseString = await response.stream.bytesToString();
          print(responseString);
        } else {
          // Handle error response
          print('Failed to upload file');
        }
      } catch (e) {
        print('Error uploading file: $e');
      }
    });
  }

  Future<void> uploadMultipleFiles(List<html.File> files,
      {required bool isVideo}) async {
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
        // Handle successful response
        print('Files uploaded successfully');
        final responseString = await response.stream.bytesToString();
        print(responseString);
      } else {
        // Handle error response
        print('Failed to upload files');
      }
    } catch (e) {
      print('Error uploading files: $e');
    }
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
                  uploader.pickVideo(); // Upload video
                },
                child: const Text('Upload Video'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  uploader.pickImages(); // Upload images
                },
                child: const Text('Upload Images'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
