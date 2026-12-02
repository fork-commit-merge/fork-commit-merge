// C++ - Hard

#include "mystring.h"
#include <cstring>
#include <iostream>
#include <new>

// data is nullptr when the object is empty or when an allocation failed.
// Treat nullptr as the empty string everywhere it is read.
namespace {
const char* safe(const char* p) {
    return p ? p : "";
}
}

MyString::MyString() : data(nullptr), len(0) {
    data = new (std::nothrow) char[1];
    if (data) {
        data[0] = '\0';
    }
}

MyString::MyString(const char* s) : data(nullptr), len(0) {
    if (s == nullptr) {
        s = "";
    }
    len = static_cast<int>(std::strlen(s));
    data = new (std::nothrow) char[len + 1];
    if (data) {
        std::strcpy(data, s);
    } else {
        len = 0;
    }
}

MyString::MyString(const MyString& other) : data(nullptr), len(0) {
    len = other.len;
    data = new (std::nothrow) char[len + 1];
    if (data) {
        std::strcpy(data, safe(other.data));
    } else {
        len = 0;
    }
}

MyString::~MyString() {
    delete[] data;
}

int MyString::length() const {
    return len;
}

const char* MyString::c_str() const {
    return safe(data);
}

void MyString::append(const MyString& other) {
    int newLen = len + other.len;
    char* buffer = new (std::nothrow) char[newLen + 1];
    if (!buffer) {
        return;
    }
    std::strcpy(buffer, safe(data));
    std::strcat(buffer, safe(other.data));
    delete[] data;
    data = buffer;
    len = newLen;
}

int MyString::compare(const MyString& other) const {
    return std::strcmp(safe(data), safe(other.data));
}

MyString& MyString::operator=(const MyString& other) {
    if (this == &other) {
        return *this;
    }
    char* buffer = new (std::nothrow) char[other.len + 1];
    if (!buffer) {
        return *this;
    }
    std::strcpy(buffer, safe(other.data));
    delete[] data;
    data = buffer;
    len = other.len;
    return *this;
}

MyString MyString::operator+(const MyString& other) const {
    MyString result(*this);
    result.append(other);
    return result;
}

bool MyString::operator==(const MyString& other) const {
    return compare(other) == 0;
}

std::ostream& operator<<(std::ostream& os, const MyString& s) {
    os << s.c_str();
    return os;
}
