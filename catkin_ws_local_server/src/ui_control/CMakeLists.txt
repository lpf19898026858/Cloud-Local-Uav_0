##############################################################################
# CMake
##############################################################################

cmake_minimum_required(VERSION 2.8.0)
project(ui_control)
add_compile_options(-std=c++11)
##############################################################################
# Catkin
##############################################################################

# qt_build provides the qt cmake glue, roscpp the comms for a default talker
find_package( OpenCV REQUIRED )
find_package(Qt5 REQUIRED COMPONENTS Widgets Core Gui)
find_package(catkin REQUIRED COMPONENTS roscpp
    nodelet
    sensor_msgs
    cv_bridge
    cloud_common
    )
include_directories(
 include
  ${catkin_INCLUDE_DIRS}
  /home/lpf/docker_shared/catkin_ws_local_server/build/ui_control
)


# Use this to define what the package will export (e.g. libs, headers).
# Since the default here is to produce only a binary, we don't worry about
# exporting anything. 
catkin_package(

   )

##############################################################################
# Qt Environment
##############################################################################

# this comes from qt_build's qt-ros.cmake which is automatically 
# included via the dependency call in package.xml
#rosbuild_prepare_qt4(QtCore QtGui) # Add the appropriate components to the component list here

##############################################################################
# Sections
##############################################################################

file(GLOB QT_FORMS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} ui/*.ui src/*.ui)
file(GLOB QT_RESOURCES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} resources/*.qrc)
file(GLOB_RECURSE QT_MOC RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} FOLLOW_SYMLINKS include/ui_control/*.hpp src/*.h)

# 使用 Qt5 的宏处理 UI 和资源文件
qt5_wrap_ui(QT_FORMS_HPP ${QT_FORMS})       # 生成与 .ui 文件对应的头文件
qt5_add_resources(QT_RESOURCES_CPP ${QT_RESOURCES}) # 生成资源文件的代码
qt5_wrap_cpp(QT_MOC_HPP ${QT_MOC})         # 生成与 MOC 文件对应的代码

##############################################################################
# Sources
##############################################################################

file(GLOB_RECURSE QT_SOURCES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} FOLLOW_SYMLINKS src/*.cpp)

##############################################################################
# Binaries
##############################################################################

add_executable(${PROJECT_NAME}_node ${QT_SOURCES} ${QT_RESOURCES_CPP} ${QT_FORMS_HPP} ${QT_MOC_HPP})
target_link_libraries(${PROJECT_NAME}_node      Qt5::Widgets   Qt5::Core   Qt5::Gui
${QT_LIBRARIES} ${catkin_LIBRARIES} ${OpenCV_LIBRARIES})
install(TARGETS ${PROJECT_NAME}_node RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION})

