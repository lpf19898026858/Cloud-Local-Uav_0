cmake_minimum_required(VERSION 3.0.2)
project(nlp_drone_control)

# ==============================================================================
#  设置C++标准为C++17
# ==============================================================================
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
# ==============================================================================

# 查找catkin依赖
find_package(catkin REQUIRED COMPONENTS
  roscpp
  std_msgs
  geometry_msgs
  #XmlRpc
  vlm_service
)

# ==============================================================================
#  catkin包配置
# ==============================================================================
# 这个宏对于任何catkin包都是必需的
catkin_package()

# ==============================================================================
#  构建部分
# ==============================================================================

# 添加头文件包含路径
# 包含catkin生成的路径和我们自己的json库路径
include_directories(
  ${catkin_INCLUDE_DIRS}
  ${PROJECT_SOURCE_DIR}/lib/json/include # 添加json库的头文件路径
  include
  ${XMLRPCPP_INCLUDE_DIRS}
)

# ------------------------------------------------------------------------------
#  核心修改：以“干净”的方式编译和管理第三方库 CPR
# ------------------------------------------------------------------------------
# 在包含cpr子目录之前，设置它的编译选项来防止环境污染

# 1. (推荐) 强制 cpr 使用系统预装的 libcurl。
#    这需要你先在系统中安装: sudo apt-get install libcurl4-openssl-dev
option(CPR_USE_SYSTEM_CURL "Use system curl" ON)

# 2. (最关键) 禁止 cpr 将其编译出的库文件（如libcpr.so, libcurl.so）安装到 devel/lib 目录。
set(CPR_INSTALL OFF CACHE BOOL "Disable installation of CPR")

# 3. (可选) 关闭 cpr 自身的测试，可以加快编译速度。
option(CPR_BUILD_TESTS "Build cpr tests" OFF)
option(CPR_GENERATE_COVERAGE "Generate coverage reports" OFF)

# 4. 现在，使用我们设置好的选项来编译 cpr
#    假设cpr的源码在包内的 lib/cpr 目录下
add_subdirectory(${PROJECT_SOURCE_DIR}/lib/cpr)
# ------------------------------------------------------------------------------


# 定义我们的ROS节点可执行文件
add_executable(llm_processor_node src/llm_processor_node.cpp)

# 链接 llm_processor_node 到所有它需要的库
# 包括catkin库和我们刚刚编译的cpr库
target_link_libraries(llm_processor_node
    ${catkin_LIBRARIES} # 链接所有在find_package中找到的catkin依赖库
    #${CMAKE_CURRENT_SOURCE_DIR}/include # If you put llm_processor_node.h in include/your_pkg_name
    cpr::cpr            # 链接到cpr库提供的CMake Target
    #XmlRpc::XmlRpc
    ${XMLRPCPP_LIBRARIES}
)

# ==============================================================================
#  安装和测试部分 (通常在开发阶段可以保持注释状态)
# ==============================================================================
# ... (你原来的install和testing部分都保持不变)
