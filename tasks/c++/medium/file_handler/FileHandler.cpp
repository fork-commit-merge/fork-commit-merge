// C++ - Medium

#include "FileHandler.h"
#include <fstream>
#include <sstream>

std::string FileHandler::ReadFile(const std::string& filePath) {
    std::ifstream file(filePath);
    if (!file) {
        return "";
    }
    std::ostringstream content;
    content << file.rdbuf();
    return content.str();
}

bool FileHandler::WriteFile(const std::string& filePath, const std::string& content) {
    std::ofstream file(filePath);
    if (!file) {
        return false;
    }
    file << content;
    return file.good();
}

bool FileHandler::AppendFile(const std::string& filePath, const std::string& content) {
    std::ofstream file(filePath, std::ios::app);
    if (!file) {
        return false;
    }
    file << content;
    return file.good();
}

bool FileHandler::FileExists(const std::string& filePath) {
    std::ifstream file(filePath);
    return file.good();
}
