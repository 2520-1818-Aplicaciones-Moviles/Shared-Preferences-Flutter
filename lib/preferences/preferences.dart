import 'package:shared_preferences/shared_preferences.dart';

/// This class is a simple wrapper around SharedPreferences to manage user preferences.
/// It provides methods to initialize, read, and write preference values such as wifi status,
/// network name, bluetooth status, and general network status.

class preferences {
  bool wifi = false;
  String red = 'MiRed';
  bool bluetooth = false;
  bool net = false;

  SharedPreferences? _prefs;

  preferences();

  /// Initialize the wrapper by loading stored values (if any).
  Future<preferences> init() async {
    _prefs = await SharedPreferences.getInstance();
    wifi = _prefs?.getBool('wifi') ?? false;
    red = _prefs?.getString('red') ?? 'MiRed';
    return this;
  }

  /// Save the current `wifi` value to disk.
  Future<void> activateWifi() async {
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setBool('wifi', wifi);
  }

  /// Update and persist the network name.
  Future<void> setRed(String value) async {
    red = value;
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setString('red', red);
  }

  /// Save the current `bluetooth` value to disk.
  Future<void> activateBluetooth() async {
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setBool('bluetooth', bluetooth);
  }

  /// Save the current `net (network)` value to disk.
  Future<void> activateNet() async {
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setBool('net', net);
  }
}
