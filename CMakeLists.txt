cmake_minimum_required(VERSION 3.16)

project(Calculator VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appCalculator
    main.cpp
)

file(GLOB_RECURSE APP_RESOURCES CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.png"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.svg"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.ico"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.icns"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.jpg"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.jpeg"
    "${CMAKE_CURRENT_SOURCE_DIR}/resources/*.webp"
)

set(_qml_resources_arg "")
if(APP_RESOURCES)
    set(_qml_resources_arg RESOURCES ${APP_RESOURCES})
endif()

qt_add_qml_module(appCalculator
    URI Calculator
    QML_FILES
        Main.qml
    ${_qml_resources_arg}
    SOURCES calculator.h calculator.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appCalculator PROPERTIES
    MACOSX_BUNDLE_GUI_IDENTIFIER "com.puroonjay.calculator"
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
    QT_ANDROID_PACKAGE_NAME "com.puroonjay.calculator"
    QT_ANDROID_APP_NAME "Calculator"
)

target_link_libraries(appCalculator
    PRIVATE Qt6::Quick
)

install(TARGETS appCalculator
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
