cmake_minimum_required(VERSION 3.16)

project(c05_fluid_elements VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Quick REQUIRED)

qt_add_executable(appc05_fluid_elements
    main.cpp
)

qt_add_qml_module(appc05_fluid_elements
    URI c05_fluid_elements
    VERSION 1.0
    QML_FILES main.qml
    animation/AnimationExample.qml
    RESOURCES
    animation/assets/background.png
    animation/assets/background@2x.png
    animation/assets/background_medium.png
    animation/assets/background_medium@2x.png
    animation/assets/box_blue.png
    animation/assets/box_blue@2x.png
    animation/assets/box_green.png
    animation/assets/box_green@2x.png
    animation/assets/box_red.png
    animation/assets/box_red@2x.png
    animation/assets/planet.png
    animation/assets/rocket.png
    animation/assets/rocket2.png
    animation/assets/soccer_ball.png
    animation/assets/soccer_shadow.png
    animation/assets/ufo.png
    animation/assets/ufo_background.png
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appc05_fluid_elements PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appc05_fluid_elements
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appc05_fluid_elements
    PRIVATE Qt6::Quick)

include(GNUInstallDirs)
install(TARGETS appc05_fluid_elements
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
