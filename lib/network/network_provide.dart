import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkProvide {
  final String apiEndPoint;

  NetworkProvide({required this.apiEndPoint});

  Future<List<Map<String, dynamic>>> get fetchData async {
    try {
      final res = await http.get(Uri.parse(apiEndPoint));
      if (res.statusCode == 200) {
        final List<dynamic> data = jsonDecode(res.body);

        return data.map((item) {
          return {
            "author": item["author"] ?? "No title",
            "url": item['download_url'] ?? "",
            "description": "Photo by ${item["author"]}",
            "width": item["width"],
            "height": item["height"],
          };
        }).toList();
      } else {
        throw Exception("Failed to load data");
      }
    } catch (e) {
      rethrow;
    }
  }
}
