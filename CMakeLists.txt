# Мінімально необхідна версія CMake
cmake_minimum_required(VERSION 3.10)

# Назва проекту
project(SimpleBuildProject CXX)

# Встановлення стандарту C++
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED True)

# 1. Створення статичної бібліотеки (STATIC)
add_library(mylib STATIC
    source1.cpp
)

# 2. Створення виконуваного файлу
add_executable(app source2.cpp)

# 3. Лінкування виконуваного файлу з бібліотекою
target_link_libraries(app
    mylib
)

# 4. Додавання каталогу з заголовками (header.h)
target_include_directories(app PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
