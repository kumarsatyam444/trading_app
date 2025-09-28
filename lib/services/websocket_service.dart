import 'dart:async';
import 'dart:math';
import '../models/stock.dart';

class WebSocketService {
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;
  WebSocketService._internal();

  final StreamController<List<Stock>> _stockStreamController = StreamController<List<Stock>>.broadcast();
  Stream<List<Stock>> get stockStream => _stockStreamController.stream;

  Timer? _timer;
  final Random _random = Random();
  List<Stock> _currentStocks = [];

  // Mock stock symbols and names
  final List<Map<String, String>> _stockData = [
    {'symbol': 'AAPL', 'name': 'Apple Inc.'},
    {'symbol': 'GOOGL', 'name': 'Alphabet Inc.'},
    {'symbol': 'MSFT', 'name': 'Microsoft Corp.'},
    {'symbol': 'AMZN', 'name': 'Amazon.com Inc.'},
    {'symbol': 'TSLA', 'name': 'Tesla Inc.'},
    {'symbol': 'META', 'name': 'Meta Platforms'},
    {'symbol': 'NVDA', 'name': 'NVIDIA Corp.'},
    {'symbol': 'NFLX', 'name': 'Netflix Inc.'},
    {'symbol': 'PYPL', 'name': 'PayPal Holdings'},
    {'symbol': 'ADBE', 'name': 'Adobe Inc.'},
    {'symbol': 'INTC', 'name': 'Intel Corp.'},
    {'symbol': 'CSCO', 'name': 'Cisco Systems'},
    {'symbol': 'PEP', 'name': 'PepsiCo Inc.'},
    {'symbol': 'COST', 'name': 'Costco Wholesale'},
    {'symbol': 'AVGO', 'name': 'Broadcom Inc.'},
    {'symbol': 'TXN', 'name': 'Texas Instruments'},
    {'symbol': 'QCOM', 'name': 'Qualcomm Inc.'},
    {'symbol': 'CMCSA', 'name': 'Comcast Corp.'},
    {'symbol': 'HON', 'name': 'Honeywell Intl'},
    {'symbol': 'AMGN', 'name': 'Amgen Inc.'},
    {'symbol': 'INTU', 'name': 'Intuit Inc.'},
    {'symbol': 'BKNG', 'name': 'Booking Holdings'},
    {'symbol': 'ISRG', 'name': 'Intuitive Surgical'},
    {'symbol': 'MDLZ', 'name': 'Mondelez Intl'},
    {'symbol': 'ADP', 'name': 'Automatic Data Processing'},
    {'symbol': 'GILD', 'name': 'Gilead Sciences'},
    {'symbol': 'VRTX', 'name': 'Vertex Pharmaceuticals'},
    {'symbol': 'FISV', 'name': 'Fiserv Inc.'},
    {'symbol': 'CSX', 'name': 'CSX Corp.'},
    {'symbol': 'REGN', 'name': 'Regeneron Pharmaceuticals'},
    {'symbol': 'ATVI', 'name': 'Activision Blizzard'},
    {'symbol': 'MU', 'name': 'Micron Technology'},
    {'symbol': 'KLAC', 'name': 'KLA Corp.'},
    {'symbol': 'AMAT', 'name': 'Applied Materials'},
    {'symbol': 'ADI', 'name': 'Analog Devices'},
    {'symbol': 'LRCX', 'name': 'Lam Research'},
    {'symbol': 'MCHP', 'name': 'Microchip Technology'},
    {'symbol': 'ORLY', 'name': 'O\'Reilly Automotive'},
    {'symbol': 'CTAS', 'name': 'Cintas Corp.'},
    {'symbol': 'PAYX', 'name': 'Paychex Inc.'},
    {'symbol': 'FAST', 'name': 'Fastenal Co.'},
    {'symbol': 'WDAY', 'name': 'Workday Inc.'},
    {'symbol': 'ROST', 'name': 'Ross Stores'},
    {'symbol': 'KDP', 'name': 'Keurig Dr Pepper'},
    {'symbol': 'EA', 'name': 'Electronic Arts'},
    {'symbol': 'VRSK', 'name': 'Verisk Analytics'},
    {'symbol': 'XEL', 'name': 'Xcel Energy'},
    {'symbol': 'CTSH', 'name': 'Cognizant Technology'},
    {'symbol': 'DXCM', 'name': 'DexCom Inc.'},
    {'symbol': 'WBA', 'name': 'Walgreens Boots Alliance'},
  ];

  void startConnection() {
    // Initialize stocks with random data
    _currentStocks = _stockData.map((stockInfo) {
      final basePrice = 100 + _random.nextDouble() * 400; // Price between 100-500
      return Stock(
        symbol: stockInfo['symbol']!,
        name: stockInfo['name']!,
        price: basePrice,
        change: 0,
        changePercent: 0,
        volume: 1000000 + _random.nextInt(50000000),
        lastUpdated: DateTime.now(),
      );
    }).toList();

    // Start periodic updates every 500ms
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      _updateStockPrices();
    });

    // Emit initial data
    _stockStreamController.add(_currentStocks);
  }

  void _updateStockPrices() {
    // Update a few random stocks each cycle for realistic behavior
    final stocksToUpdate = List<Stock>.from(_currentStocks);
    final updateCount = 5 + _random.nextInt(15); // Update 5-20 stocks

    for (int i = 0; i < updateCount && i < stocksToUpdate.length; i++) {
      final randomIndex = _random.nextInt(stocksToUpdate.length);
      final stock = stocksToUpdate[randomIndex];
      
      // Generate realistic price changes
      final changePercent = (_random.nextDouble() - 0.5) * 0.06; // ±3% max change
      final priceChange = stock.price * changePercent;
      final newPrice = (stock.price + priceChange).clamp(1.0, double.infinity);
      
      stocksToUpdate[randomIndex] = stock.copyWith(
        price: newPrice,
        change: priceChange,
        changePercent: changePercent * 100,
        lastUpdated: DateTime.now(),
      );
    }

    _currentStocks = stocksToUpdate;
    _stockStreamController.add(_currentStocks);
  }

  void stopConnection() {
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
    _stockStreamController.close();
  }
}
