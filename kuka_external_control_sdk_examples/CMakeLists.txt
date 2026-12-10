cmake_minimum_required(VERSION 3.13)

project(kuka_external_control_sdk_examples)

# Project dependencies
list(APPEND CMAKE_PREFIX_PATH "~/.local/lib/cmake")

find_package(ament_cmake QUIET)
find_package(kuka-external-control-sdk CONFIG REQUIRED)
find_package(kuka_external_control_sdk_common REQUIRED)
find_package(kuka-external-control-sdk-iiqka2 CONFIG REQUIRED)
find_package(kuka_external_control_sdk_iiqka2_eki_rsi CONFIG REQUIRED)

# Monitoring example
set(monitoring-sources
  src/monitoring_example.cc
)

set(monitoring-artifact_name monitoring-example)
add_executable(${monitoring-artifact_name} ${monitoring-sources})
target_compile_features(${monitoring-artifact_name} INTERFACE cxx_std_20 PRIVATE cxx_std_20)

target_link_libraries(${monitoring-artifact_name} PUBLIC
  Kuka::kuka-external-control-sdk
  Kuka::kuka-external-control-sdk-common
  Kuka::kuka-external-control-sdk-iiqka2
)
target_include_directories(${monitoring-artifact_name}
    PUBLIC
      $<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}/include>
)

# Control example
set(control-sources
  src/control_example.cc
)

set(control-artifact_name control-example)
add_executable(${control-artifact_name} ${control-sources})
target_compile_features(${control-artifact_name} INTERFACE cxx_std_20 PRIVATE cxx_std_20)

target_link_libraries(${control-artifact_name} PUBLIC
Kuka::kuka-external-control-sdk
Kuka::kuka-external-control-sdk-common
Kuka::kuka-external-control-sdk-iiqka2
)

target_include_directories(${control-artifact_name}
    PUBLIC
      $<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}/include>
)

# EKI + RSI example
add_executable(eki_rsi_example src/eki_rsi_example.cc)
target_compile_features(eki_rsi_example INTERFACE cxx_std_20 PRIVATE cxx_std_20)
target_link_libraries(eki_rsi_example PRIVATE Kroshu::kuka_external_control_sdk_iiqka2_eki_rsi)
target_include_directories(eki_rsi_example PRIVATE $<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}/include>)

# MXA + RSI example
add_executable(mxa_rsi_example src/mxa_rsi_example.cc)
target_compile_features(mxa_rsi_example INTERFACE cxx_std_20 PRIVATE cxx_std_20)
target_link_libraries(mxa_rsi_example PRIVATE
  Kuka::kuka-external-control-sdk
  Kuka::kuka-external-control-sdk-common
  Kuka::kuka-external-control-sdk-iiqka2
)
target_include_directories(mxa_rsi_example PRIVATE $<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}/include>)

# Multi RSI example
add_executable(multi_rsi_robot_example src/multi_rsi_robot_example.cc)
target_compile_features(multi_rsi_robot_example INTERFACE cxx_std_20 PRIVATE cxx_std_20)
target_link_libraries(multi_rsi_robot_example PRIVATE Kroshu::kuka_external_control_sdk_iiqka2_eki_rsi)
target_include_directories(multi_rsi_robot_example PRIVATE $<BUILD_INTERFACE:${CMAKE_CURRENT_LIST_DIR}/include>)

if(ament_cmake_FOUND)
  ament_package()
else()
  install(FILES package.xml DESTINATION share/external_control_sdk)
endif()
