import 'package:flutter/material.dart';
import '../models/stock.dart';
import '../services/websocket_service.dart';
import 'dart:async';

class StockProvider with ChangeNotifier {
  final WebSocketService _webSocketService = WebSocketService();
  List<Stock> _stocks = [];
  StreamSubscription<List<Stock>>? _stockSubscription;
  bool _isConnected = false;
  String _sortBy = 'symbol';
  bool _ascending = true;

  List<Stock> get stocks => _stocks;
  bool get isConnected => _isConnected;
  String get sortBy => _sortBy;
  bool get ascending => _ascending;

  void startConnection() {
    if (!_isConnected) {
      _webSocketService.startConnection();
      _stockSubscription = _webSocketService.stockStream.listen(
        (stocks) {
          _stocks = List.from(stocks);
          _sortStocks();
          notifyListeners();
        },
        onError: (error) {
          debugPrint('WebSocket error: $error');
          _isConnected = false;
          notifyListeners();
        },
      );
      _isConnected = true;
      notifyListeners();
    }
  }

  void stopConnection() {
    _stockSubscription?.cancel();
    _webSocketService.stopConnection();
    _isConnected = false;
    notifyListeners();
  }

  void sortStocks(String field) {
    if (_sortBy == field) {
      _ascending = !_ascending;
    } else {
      _sortBy = field;
      _ascending = true;
    }
    _sortStocks();
    notifyListeners();
  }

  void _sortStocks() {
    _stocks.sort((a, b) {
      int result;
      switch (_sortBy) {
        case 'symbol':
          result = a.symbol.compareTo(b.symbol);
          break;
        case 'name':
          result = a.name.compareTo(b.name);
          break;
        case 'price':
          result = a.price.compareTo(b.price);
          break;
        case 'change':
          result = a.change.compareTo(b.change);
          break;
        case 'changePercent':
          result = a.changePercent.compareTo(b.changePercent);
          break;
        case 'volume':
          result = a.volume.compareTo(b.volume);
          break;
        default:
          result = 0;
      }
      return _ascending ? result : -result;
    });
  }

  Stock? getStock(String symbol) {
    try {
      return _stocks.firstWhere((stock) => stock.symbol == symbol);
    } catch (e) {
      return null;
    }
  }

  @override
  void dispose() {
    _stockSubscription?.cancel();
    _webSocketService.dispose();
    super.dispose();
  }
}
