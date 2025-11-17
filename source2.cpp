// source2.cpp
#include "header.h"
#include <iostream>

int main() {
    int x = 5;
    int y = 7;
    int result = add(x, y); // Bиклик функції з бібліотеки

    std::cout << "Main program: Result is " << result << std::endl;
    return 0;
}
