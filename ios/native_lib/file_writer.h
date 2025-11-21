#ifndef FILE_WRITER_H
#define FILE_WRITER_H

// Обязательно для совместимости с Swift
#ifdef __cplusplus
extern "C" {
#endif

// Объявляем функцию которую будем вызывать из Swift
void write_to_file_cpp(const char* file_path, const char* content);

#ifdef __cplusplus
}
#endif

#endif