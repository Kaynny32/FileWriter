import 'package:flutter/services.dart';

class FileService {
  // MethodChannel для связи с нативным iOS кодом
  static const MethodChannel _channel = MethodChannel('file_channel');
  
  /// Записывает текст в файл через нативный код
  static Future<String> writeToFile(String content) async {
    try {
      print('We send it to the native code: $content');
      
      // Вызываем метод в Swift коде
      final String result = await _channel.invokeMethod(
        'writeToFile', 
        {'content': content}
      );
      
      print('Response received from native code: $result');
      return result;
    } on PlatformException catch (e) {
      print('PlatformException error: ${e.message}');
      return "Write error: ${e.message}";
    } catch (e) {
      print('Unknown error: $e');
      return "Unknown error: $e";
    }
  }
  
  /// Читает содержимое файла через нативный код
  static Future<String> readFile() async {
    try {
      print('Requesting file reading from native code');
      
      final String result = await _channel.invokeMethod('readFile');
      
      print('File contents: $result');
      return result;
    } on PlatformException catch (e) {
      print('Reading error: ${e.message}');
      return "Reading error: ${e.message}";
    } catch (e) {
      print('Unknown error: $e');
      return "Unknown error: $e";
    }
  }
}