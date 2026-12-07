import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityController {
  ConnectivityController._();

  static final ConnectivityController _instance = ConnectivityController._();

  static ConnectivityController get instance => _instance;

  ValueNotifier<bool> isConnected = ValueNotifier<bool>(true);

  Future<void> init() async {
    final results = await Connectivity().checkConnectivity();
    isInternetConnected(results);

    Connectivity().onConnectivityChanged.listen(isInternetConnected);
  }

  bool isInternetConnected(List<ConnectivityResult> results) {
    final hasConnection =
        results.isNotEmpty && !results.contains(ConnectivityResult.none);
    isConnected.value = hasConnection;
    return hasConnection;
  }
}
