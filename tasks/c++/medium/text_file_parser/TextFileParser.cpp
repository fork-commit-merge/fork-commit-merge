#include <algorithm>
#include <cctype>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>

int main() {
    std::ifstream file("input.txt");
    if (!file) {
        std::cerr << "Could not open input.txt" << std::endl;
        return 1;
    }

    const std::set<std::string> stopWords = {
        "a", "an", "and", "at", "is", "it", "of", "on", "or", "the", "to", "which"
    };

    std::map<std::string, int> counts;
    std::string word;
    while (file >> word) {
        std::string clean;
        for (char ch : word) {
            if (std::isalpha(static_cast<unsigned char>(ch))) {
                clean += static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
            }
        }
        if (!clean.empty() && stopWords.count(clean) == 0) {
            counts[clean]++;
        }
    }

    std::vector<std::pair<std::string, int>> sorted(counts.begin(), counts.end());
    std::sort(sorted.begin(), sorted.end(),
              [](const auto& a, const auto& b) {
                  if (a.second != b.second) return a.second > b.second;
                  return a.first < b.first;
              });

    for (const auto& item : sorted) {
        std::cout << item.first << " - " << item.second << std::endl;
    }
    return 0;
}
