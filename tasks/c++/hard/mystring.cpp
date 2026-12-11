#include "mystring.h"
#include <cstring>

MyString::MyString() : data(nullptr), len(0) {
    data = new char[1];
    data[0] = '\0';
}

MyString::MyString(const char* str) : data(nullptr), len(0) {
    if (str) {
        len = std::strlen(str);
        data = new char[len + 1];
        std::strcpy(data, str);
    } else {
        len = 0;
        data = new char[1];
        data[0] = '\0';
    }
}

MyString::MyString(const MyString& other) : data(nullptr), len(other.len) {
    data = new char[len + 1];
    std::strcpy(data, other.data);
}

MyString::~MyString() {
    delete[] data;
}

std::size_t MyString::length() const {
    return len;
}

const char* MyString::c_str() const {
    return data;
}

void MyString::append(const MyString& other) {
    std::size_t newLen = len + other.len;
    char* newData = new char[newLen + 1];
    std::strcpy(newData, data);
    std::strcat(newData, other.data);
    delete[] data;
    data = newData;
    len = newLen;
}

int MyString::compare(const MyString& other) const {
    return std::strcmp(data, other.data);
}

MyString& MyString::operator=(const MyString& other) {
    if (this != &other) {
        char* newData = new char[other.len + 1];
        std::strcpy(newData, other.data);
        delete[] data;
        data = newData;
        len = other.len;
    }
    return *this;
}

MyString MyString::operator+(const MyString& other) const {
    MyString result(*this);
    result.append(other);
    return result;
}

bool MyString::operator==(const MyString& other) const {
    return std::strcmp(data, other.data) == 0;
}

std::ostream& operator<<(std::ostream& os, const MyString& str) {
    os << str.data;
    return os;
}