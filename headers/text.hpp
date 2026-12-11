#pragma once
#include <vector>
#include <string>
#include <fstream>

struct Text {
  std::string filePath;
  std::vector<std::string> lines;
  Text();
  bool extractLinesFromFile();
  std::size_t countChars() const;
  bool writeToFile() const;
  private:
    void joinLines(std::string&) const;
};