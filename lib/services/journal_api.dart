import 'dart:convert';
import 'package:http/http.dart' as http;

class JournalApi {
  static Future<bool> storeJournalImage({required String filePath}) async {
    final url =
        Uri.parse('https://lt1rkszv-8000.inc1.devtunnels.ms/add-record/image');
    var request = http.MultipartRequest('POST', url);
    request.files.add(await http.MultipartFile.fromPath('file', filePath));
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode == 200) {
      print('Journal image stored successfully');
      print('Response: ${response.body}');
      return true;
    } else {
      print('Image upload failed. Status: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception(
          'Failed to store journal image: Status ${response.statusCode} - ${response.body}');
    }
  }

  static Future<bool> storeJournalText(
      {required String text, required String inputDate}) async {
    final url =
        Uri.parse('https://lt1rkszv-8000.inc1.devtunnels.ms/add-record/text');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'input_date': inputDate,
        'text': text,
      }),
    );
    if (response.statusCode == 200) {
      print('Journal text stored successfully');
      print('Response: ${response.body}');
      return true;
    } else {
      throw Exception('Failed to store journal text: \n${response.body}');
    }
  }

  static Future<List<JournalRecord>> getAllRecords() async {
    final url =
        Uri.parse('https://lt1rkszv-8000.inc1.devtunnels.ms/get-all-records');

    try {
      final response = await http.get(
        url,
        headers: {'accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => JournalRecord.fromJson(json)).toList();
      } else {
        print('Failed to fetch records. Status: ${response.statusCode}');
        print('Response body: ${response.body}');
        throw Exception(
            'Failed to fetch journal records: Status ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching journal records: $e');
      throw Exception('Failed to fetch journal records: $e');
    }
  }
}

class JournalRecord {
  final int userId;
  final String date;
  final String condition;
  final String type;
  final String? remarks;

  JournalRecord({
    required this.userId,
    required this.date,
    required this.condition,
    required this.type,
    this.remarks,
  });

  factory JournalRecord.fromJson(Map<String, dynamic> json) {
    return JournalRecord(
      userId: json['user_id'] ?? 0,
      date: json['date'] ?? '',
      condition: json['condition'] ?? '',
      type: json['type'] ?? '',
      remarks: json['remarks'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'date': date,
      'condition': condition,
      'type': type,
      'remarks': remarks,
    };
  }
}
