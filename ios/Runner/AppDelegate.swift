import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    
    // Создаем MethodChannel с именем "file_channel" (должно совпадать с Dart)
    let fileChannel = FlutterMethodChannel(
      name: "file_channel",
      binaryMessenger: controller.binaryMessenger
    )
    
    // Создаем обработчик файлов
    let fileHandler = FileHandler()
    
    // Устанавливаем обработчик вызовов из Flutter
    fileChannel.setMethodCallHandler({
      [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      
      print("📱 iOS: Получен вызов из Flutter - \(call.method)")
      
      switch call.method {
      case "writeToFile":
        // Обрабатываем запись в файл
        guard let args = call.arguments as? [String: Any],
              let content = args["content"] as? String else {
          result(FlutterError(
            code: "INVALID_ARGUMENTS",
            message: "Invalid arguments for writeToFile",
            details: nil
          ))
          return
        }
        
        print("📝 iOS: Получен текст для записи - \(content)")
        
        // Вызываем C++ код для записи в файл
        let fileContent = fileHandler.writeToFile(content: content)
        result(fileContent)
        
      case "readFile":
        // Обрабатываем чтение файла
        print("📖 iOS: Запрос на чтение файла")
        let fileContent = fileHandler.readFile()
        result(fileContent)
        
      default:
        // Если метод не найден
        result(FlutterMethodNotImplemented)
        print("❌ iOS: Неизвестный метод - \(call.method)")
      }
    })
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}