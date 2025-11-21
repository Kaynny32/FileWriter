import Foundation

class FileHandler {
    private let fileName = "output.txt"
    
    // Получаем путь к Documents директории
    private func getDocumentsDirectory() -> String {
        let paths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
        return paths[0]
    }
    
    // Получаем полный путь к файлу
    private func getFilePath() -> String {
        let documentsDirectory = getDocumentsDirectory()
        return (documentsDirectory as NSString).appendingPathComponent(fileName)
    }
    
    // Записываем в файл с помощью C++
    func writeToFile(content: String) -> String {
        let filePath = getFilePath()
        
        print("📍 iOS: Путь к файлу - \(filePath)")
        print("✍️ iOS: Записываем в файл - \(content)")
        
        // Вызываем C++ функцию
        write_to_file_cpp(filePath, content)
        
        // Возвращаем обновленное содержимое файла
        return readFile()
    }
    
    // Читаем содержимое файла
    func readFile() -> String {
        let filePath = getFilePath()
        let fileManager = FileManager.default
        
        // Проверяем существует ли файл
        if fileManager.fileExists(atPath: filePath) {
            do {
                let content = try String(contentsOfFile: filePath, encoding: .utf8)
                print("✅ iOS: Файл прочитан успешно")
                return content
            } catch {
                print("❌ iOS: Ошибка чтения файла - \(error)")
                return "Ошибка чтения файла: \(error.localizedDescription)"
            }
        } else {
            print("📭 iOS: Файл не существует")
            return "Файл еще не создан. Нажмите кнопку чтобы создать."
        }
    }
    
    // Дополнительный метод для отладки - показывает путь к файлу
    func getFileURL() -> URL {
        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent(fileName)
    }
}