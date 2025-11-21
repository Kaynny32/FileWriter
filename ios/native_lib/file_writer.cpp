#include "file_writer.h"
#include <fstream>
#include <string>

// Реализация функции записи в файл
void write_to_file_cpp(const char* file_path, const char* content) {
    // Открываем файл в режиме добавления (append)
    std::ofstream file;
    file.open(file_path, std::ios_base::app);
    
    if (file.is_open()) {
        // Записываем содержимое
        file << content;
        file.close();
        
        // Для отладки - выводим в консоль Xcode
        printf("✅ C++: Успешно записано в файл: %s\n", content);
    } else {
        printf("❌ C++: Ошибка открытия файла по пути: %s\n", file_path);
    }
}