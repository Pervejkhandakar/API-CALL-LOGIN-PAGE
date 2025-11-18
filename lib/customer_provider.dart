import 'package:flutter/material.dart';
import 'auth_provider.dart';
import 'customer.dart';
import 'api_service.dart';

class CustomerProvider extends ChangeNotifier {
  AuthProvider? _auth;

  /// Attach AuthProvider to include token if needed
  void updateAuth(AuthProvider auth) {
    _auth = auth;
  }

  final List<Customer> _customers = [];
  List<Customer> get customers => List.unmodifiable(_customers);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool _hasMore = true;
  bool get hasMore => _hasMore;

  int _pageNo = 1;
  final int _pageSize = 20;
  String _searchQuery = '';

  /// Reset list (for new search or refresh)
  void reset({String search = ''}) {
    _customers.clear();
    _pageNo = 1;
    _hasMore = true;
    _searchQuery = search;
    notifyListeners();
  }

  /// Fetch next page of customers
  Future<void> fetchNext() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // If your AuthProvider has a token field, use it, otherwise skip
      final headers = <String, String>{};
      if (_auth != null) {
        try {
          final token = (_auth as dynamic).token; // safer
          if (token != null && token.isNotEmpty) {
            headers['Authorization'] = token;
          }
        } catch (_) {}
      }

      final rawData = await ApiService.getCustomers(
        searchQuery: _searchQuery.isEmpty ? '' : _searchQuery,
        pageNo: _pageNo,
        pageSize: _pageSize,
        sortBy: 'Balance',
        headers: headers.isEmpty ? null : headers,
      );

      // Convert dynamic list to Customer objects
      final pageItems = <Customer>[];
      if (rawData is List) {
        for (var e in rawData) {
          if (e is Map<String, dynamic>) {
            pageItems.add(Customer.fromJson(e));
          }
        }
      }

      if (pageItems.isEmpty) {
        _hasMore = false;
      } else {
        _customers.addAll(pageItems);
        _pageNo += 1;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
