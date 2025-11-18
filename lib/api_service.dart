import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseLink = "https://www.pqstec.com/InvoiceApps/Values/";
  static const String imageBaseLink = "https://www.pqstec.com/InvoiceApps/";

  /// Login API
  /// Returns JSON response
  static Future<Map<String, dynamic>> login(
      {required String username,
        required String password,
        int comId = 1}) async {
    final url = Uri.parse(
        "${baseLink}LogIn?UserName=$username&Password=$password&ComId=$comId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data as Map<String, dynamic>;
    } else {
      throw Exception("Login failed with status: ${response.statusCode}");
    }
  }

  /// Fetch Customer List with pagination
  /// searchQuery = search string, pageNo = 1, pageSize = 20
  /// sortBy = 'Balance' by default
  /// headers = optional headers for auth
  static Future<List<dynamic>> getCustomers({
    required String searchQuery,
    required int pageNo,
    required int pageSize,
    String sortBy = 'Balance',
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse(
        "${baseLink}GetCustomerList?searchquery=$searchQuery&pageNo=$pageNo&pageSize=$pageSize&SortyBy=$sortBy");

    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data is List) {
        return data;
      } else {
        throw Exception("Unexpected API response format");
      }
    } else {
      throw Exception(
          "Failed to load customers, status: ${response.statusCode}");
    }
  }
}
