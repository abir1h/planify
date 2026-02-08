import 'dart:io';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config/app.dart';
import '../config/api_credential.dart';
import '../utility/pretty_print_json.dart';

class Server {
  static final Server _s = Server._();
  late http.Client _client;
  static Server get instance => _s;
  
  Server._() {
    _client = http.Client();
  }

  final StreamController<String> _sessionExpireStreamController =
      StreamController.broadcast();
  Stream<String> get onUnauthorizedRequest =>
      _sessionExpireStreamController.stream;

  static String get host => ApiCredential.baseUrl;

  Future<ServerResponse> postRequest({
    required String url,
    required dynamic postData,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      final fullUrl = uri.toString();
      final encodedBody = json.encode(postData);

      debugPrint("🔹 POST => $fullUrl");
      final headers = _headers(uri);
      debugPrint("🔹 Headers => $headers");
      debugPrint("🔹 Body => $encodedBody");

      final response = await _client.post(
        uri,
        headers: headers,
        body: utf8.encode(encodedBody),
      );

      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      return _parseResponse(response);
    } on SocketException {
      debugPrint("❌ SocketException: No internet connection.");
      return _noInternetResponse();
    } catch (e, stack) {
      debugPrint("❌ postRequest Exception: $e\n$stack");
      return _unknownErrorResponse();
    }
  }

  Future<ServerResponse> deleteRequest({required String url}) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      final headers = _headers(uri);
      
      var response = await _client.delete(
        uri,
        headers: headers,
      );
      
      debugPrint("REQUEST => ${response.request.toString()}");
      debugPrint("RESPONSE DATA => ${response.body.toString()}");

      String decodedBody = utf8.decode(response.bodyBytes);
      var jsonData = jsonDecode(decodedBody);
      if (response.statusCode != 401) {
        return ServerResponse.fromJson(jsonData);
      } else {
        if (!_sessionExpireStreamController.isClosed) {
          _sessionExpireStreamController.sink.add(jsonData["message"]);
        }
        return ServerResponse(
            status: false, data: jsonData, message: jsonData["message"]);
      }
    } on SocketException catch (e) {
      return ServerResponse(
          status: false,
          data: e,
          message: "Request failed! Check internet connection.");
    } on Exception catch (e) {
      return ServerResponse(
          status: false,
          data: e,
          message: "Request failed! Unknown error occurred.");
    }
  }

  Future<ServerResponse> putRequest({
    required String url,
    required dynamic putData,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      final fullUrl = uri.toString();
      final encodedBody = json.encode(putData);

      debugPrint("🔹 PUT => $fullUrl");
      final headers = _headers(uri);
      debugPrint("🔹 Headers => $headers");
      debugPrint("🔹 Body => $encodedBody");

      final response = await _client.put(
        uri,
        headers: headers,
        body: utf8.encode(encodedBody),
      );

      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      return _parseResponse(response);
    } on SocketException {
      debugPrint("❌ SocketException: No internet connection.");
      return _noInternetResponse();
    } catch (e, stack) {
      debugPrint("❌ putRequest Exception: $e\n$stack");
      return _unknownErrorResponse();
    }
  }

  Future<ServerResponse> getRequest({
    required String url,
    Map<String, String>? queryParameters,
    bool includeXRequestedWith = false,
  }) async {
    try {
      var uri = Uri.parse("$host/api/$url");
      
      // Add query parameters if provided
      if (queryParameters != null && queryParameters.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParameters);
      }
      
      final fullUrl = uri.toString();
      debugPrint("🔹 GET => $fullUrl");
      
      // Build headers
      final headers = Map<String, String>.from(_headers(uri));
      if (includeXRequestedWith) {
        headers['X-Requested-With'] = 'XMLHttpRequest';
      }
      
      debugPrint("🔹 Headers => $headers");

      final response = await _client.get(
        uri,
        headers: headers,
      );

      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      return _parseResponse(response);
    } on SocketException {
      debugPrint("❌ SocketException: No internet connection.");
      return _noInternetResponse();
    } catch (e, stack) {
      debugPrint("❌ getRequest Exception: $e\n$stack");
      return _unknownErrorResponse();
    }
  }

  Future<ServerResponse> postRequestWithFileCustom({
    required String url,
    required String fileField,
    required File file,
    required Map<String, String> bodyData,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      final fullUrl = uri.toString();
      final headers = _headers(uri);
      
      debugPrint("📤 POST FILE => $fullUrl");
      debugPrint("📦 Headers => $headers");
      debugPrint("📝 Body Data => $bodyData");
      debugPrint("📂 File => ${file.path} (${await file.length()} bytes)");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(headers);

      bodyData.forEach((key, value) {
        request.fields[key] = value;
      });

      var attachedFile = await http.MultipartFile.fromPath(fileField, file.path);
      request.files.add(attachedFile);

      debugPrint("📌 Sending request...");
      var response = await request.send();

      debugPrint("📥 Response Status => ${response.statusCode}");

      var value = await response.stream.bytesToString();
      debugPrint("📥 Response Body => $value");

      var jsonData = jsonDecode(value);

      if (response.statusCode != 401) {
        return ServerResponse.fromJson(jsonData);
      } else {
        debugPrint("⚠️ Unauthorized (401) => ${jsonData["message"]}");
        if (!_sessionExpireStreamController.isClosed) {
          _sessionExpireStreamController.sink.add(jsonData["message"]);
        }
        return ServerResponse(
          status: false,
          data: jsonData,
          message: jsonData["message"],
        );
      }
    } on SocketException catch (e, stack) {
      debugPrint("❌ SocketException: $e\n$stack");
      return ServerResponse(
        status: false,
        data: e,
        message: "Request failed! Check internet connection.",
      );
    } on Exception catch (e, stack) {
      debugPrint("❌ Exception: $e\n$stack");
      return ServerResponse(
        status: false,
        data: e,
        message: "Request failed! Unknown error occurred.",
      );
    }
  }

  void uploadFile({
    required String url,
    required File file,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 UPLOAD FILE => $uri");
      debugPrint("🔹 File => ${file.path}");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.files.add(await http.MultipartFile.fromPath('image', file.path));

      final response = await request.send();
      
      final responseBody = await response.stream.bytesToString();
      debugPrint("🔸 RESPONSE (${response.statusCode}) => $responseBody");

      final decoded = jsonDecode(responseBody);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ uploadFile Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  void postRequestWithFiles({
    required String url,
    required dynamic postData,
    required List<File> files,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 POST MULTI FILES => $uri");
      debugPrint("🔹 Fields => $postData");
      debugPrint("🔹 Files => ${files.map((f) => f.path).toList()}");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(postData);

      for (File file in files) {
        request.files.add(await http.MultipartFile.fromPath(
          'attachment_files[]',
          file.path,
        ));
      }

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ postRequestWithFiles Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  void postRequestWithNamedFilesBeta({
    required String url,
    required Map<String, dynamic> postData,
    required Map<String, List<File>> namedFiles,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(postData.map((key, value) => MapEntry(key, value.toString())));

      for (final entry in namedFiles.entries) {
        final fieldName = entry.key;
        final files = entry.value;
        for (final file in files) {
          request.files.add(await http.MultipartFile.fromPath(fieldName, file.path));
        }
      }

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      final decoded = jsonDecode(response.body);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  void postRequestWithNamedFiles2({
    required String url,
    required dynamic postData,
    required Map<String, File> namedFiles,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 POST NAMED FILES => $uri");
      debugPrint("🔹 Fields => $postData");
      debugPrint("🔹 Named Files => ${namedFiles.map((k, v) => MapEntry(k, v.path))}");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(postData);

      for (final entry in namedFiles.entries) {
        request.files.add(await http.MultipartFile.fromPath(entry.key, entry.value.path));
      }

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ postRequestWithNamedFiles2 Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  void putRequestWithNamedFiles2({
    required String url,
    required dynamic postData,
    required Map<String, File> namedFiles,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 PUT NAMED FILES => $uri");
      debugPrint("🔹 Fields => $postData");
      debugPrint("🔹 Named Files => ${namedFiles.map((k, v) => MapEntry(k, v.path))}");

      var request = http.MultipartRequest("PUT", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(postData);

      for (final entry in namedFiles.entries) {
        request.files.add(await http.MultipartFile.fromPath(entry.key, entry.value.path));
      }

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ putRequestWithNamedFiles2 Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  void postRequestWithNamedFilesFlexible({
    required String url,
    required dynamic postData,
    required Map<String, List<File>> namedFiles,
    required void Function(ServerResponse response) onComplete,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 POST NAMED FILES => $uri");
      debugPrint("🔹 Fields => $postData");
      debugPrint("🔹 Named Files => ${namedFiles.map((k, v) => MapEntry(k, v.map((f) => f.path).toList()))}");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(Map<String, String>.from(postData));

      for (final entry in namedFiles.entries) {
        final fieldName = entry.key;
        final files = entry.value;

        for (var file in files) {
          request.files.add(await http.MultipartFile.fromPath(fieldName, file.path));
        }
      }

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      _handleMultipartResponse(response.statusCode, decoded, onComplete);
    } catch (e, stack) {
      debugPrint("❌ postRequestWithNamedFilesFlexible Exception: $e\n$stack");
      onComplete(_unknownErrorResponse(data: e));
    }
  }

  Future<ServerResponse> postRequestWithFile({
    required String url,
    required dynamic postData,
    required List<File> files,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 POST FILE (supporting_doc) => $uri");
      debugPrint("🔹 Fields => $postData");
      debugPrint("🔹 File => ${files.first.path}");

      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(_headers(uri));
      request.fields.addAll(postData);

      request.files.add(await http.MultipartFile.fromPath(
        'supporting_doc',
        files.first.path,
      ));

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ServerResponse.fromJson(decoded);
      } else {
        return ServerResponse(
          status: false,
          data: "",
          message: decoded["message"] ?? "Upload failed!",
          errors: (decoded["error"] as Map?)?.map(
                (key, value) => MapEntry(key.toString(), List<String>.from(value)),
          ),
        );
      }
    } catch (e, stack) {
      debugPrint("❌ postRequestWithFile Exception: $e\n$stack");
      return _unknownErrorResponse(data: e);
    }
  }

  Future<ServerResponse> postRequestWithFormData({
    required String url,
    required Map<String, String> formData,
  }) async {
    try {
      final uri = Uri.parse("$host/api/$url");
      debugPrint("🔹 POST FORM DATA => $uri");
      debugPrint("🔹 Form Data => $formData");

      var request = http.MultipartRequest("POST", uri);
      final headers = _headers(uri);
      headers["X-Requested-With"] = "XMLHttpRequest";
      request.headers.addAll(headers);
      request.fields.addAll(formData);

      final streamedResponse = await request.send();
      
      final response = await http.Response.fromStream(streamedResponse);
      debugPrint("🔸 RESPONSE (${response.statusCode}) => ${response.body}");

      final decoded = jsonDecode(response.body);
      
      if (response.statusCode != 401) {
        return ServerResponse.fromJson(decoded);
      } else {
        debugPrint("⚠️ Unauthorized (401) => ${decoded["message"]}");
        if (!_sessionExpireStreamController.isClosed) {
          _sessionExpireStreamController.sink.add(decoded["message"]);
        }
        return ServerResponse(
          status: false,
          data: decoded,
          message: decoded["message"] ?? "Unauthorized",
        );
      }
    } on SocketException catch (e, stack) {
      debugPrint("❌ SocketException: $e\n$stack");
      return _noInternetResponse();
    } catch (e, stack) {
      debugPrint("❌ postRequestWithFormData Exception: $e\n$stack");
      return _unknownErrorResponse();
    }
  }

  // ---------------- Helpers ----------------

  Map<String, String> _headers(Uri uri) {
    final headers = <String, String>{
      "Accept": "application/json",
      "Content-Type": "application/json",
    };

    // Add Bearer token from current session
    final session = App.currentSession;
    final token = session.accessToken.isNotEmpty 
        ? session.accessToken 
        : "";
    headers["Authorization"] = "Bearer $token";

    return headers;
  }

  ServerResponse _parseResponse(http.Response response) {
    final jsonData = jsonDecode(response.body);
    
    // Pretty print the response
    PrettyPrintJson.printJson(
      jsonData,
      title: 'RESPONSE (${response.statusCode})',
    );
    
    if (response.statusCode != 401) {
      return ServerResponse.fromJson(jsonData);
    } else {
      if (!_sessionExpireStreamController.isClosed) {
        _sessionExpireStreamController.sink.add(jsonData["message"] ?? "Session expired");
      }
      return ServerResponse(
        status: false,
        data: jsonData,
        message: jsonData["message"] ?? "Unauthorized request.",
        errors: (jsonData["error"] as Map?)?.map(
              (key, value) => MapEntry(key.toString(), List<String>.from(value)),
        ),
      );
    }
  }

  void _handleMultipartResponse(
      int statusCode,
      dynamic decoded,
      void Function(ServerResponse) onComplete,
      ) {
    // Pretty print the response
    PrettyPrintJson.printJson(
      decoded,
      title: 'MULTIPART RESPONSE ($statusCode)',
    );
    
    if (statusCode == 200 || statusCode == 201) {
      onComplete(ServerResponse.fromJson(decoded));
    } else {
      onComplete(ServerResponse(
        status: false,
        data: "",
        message: decoded["message"] ?? "Request failed!",
        errors: (decoded["error"] as Map?)?.map(
              (key, value) => MapEntry(key.toString(), List<String>.from(value)),
        ),
      ));
    }
  }

  ServerResponse _noInternetResponse() => ServerResponse(
    status: false,
    data: null,
    message: "Request failed! Check internet connection.",
  );

  ServerResponse _unknownErrorResponse({dynamic data}) => ServerResponse(
    status: false,
    data: data,
    message: "Request failed! Unknown error occurred.",
  );

  void dispose() {
    _client.close();
    _sessionExpireStreamController.close();
  }
}

class ServerResponse {
  final dynamic data;
  final String message;
  final bool status;
  final Map<String, List<String>>? errors;

  ServerResponse({
    this.data,
    required this.message,
    required this.status,
    this.errors,
  });

  factory ServerResponse.fromJson(Map<String, dynamic> json) {
    return ServerResponse(
      status: json['Status'] == 1 ? true : (json['status'] == true),
      message: json['Message'] ?? json['message'] ?? "",
      data: json['Data'] ?? json['data'],
      errors: (json['errors'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), List<String>.from(value)),
      ),
    );
  }
}
