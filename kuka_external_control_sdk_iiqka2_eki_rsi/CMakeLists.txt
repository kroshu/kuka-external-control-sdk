cmake_minimum_required(VERSION 3.16)
project(kuka_external_control_sdk_iiqka2_eki_rsi)

find_package(ament_cmake QUIET)
find_package(kuka-external-control-sdk-iiqka2 CONFIG REQUIRED)
if(ament_cmake_FOUND)
  find_package(tinyxml2_vendor REQUIRED)
  find_package(TinyXML2 REQUIRED)
else()
  find_package(tinyxml2 CONFIG REQUIRED)
  include(cmake/TinyXML2Compatibility.cmake)
endif()

add_library(${PROJECT_NAME} STATIC
  src/client.cc
  src/robot_interface.cc
)
add_library(Kroshu::${PROJECT_NAME} ALIAS ${PROJECT_NAME})
set_target_properties(${PROJECT_NAME} PROPERTIES POSITION_INDEPENDENT_CODE ON)
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_17)
target_include_directories(${PROJECT_NAME} PUBLIC
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  "$<INSTALL_INTERFACE:include/${PROJECT_NAME}>"
)
target_link_libraries(${PROJECT_NAME} PUBLIC
  Kuka::kuka-external-control-sdk-iiqka2
  tinyxml2::tinyxml2
)

if(BUILD_TESTING)
  if(ament_cmake_FOUND)
    find_package(ament_cmake_gtest REQUIRED)
    ament_add_gtest(test_eki_client_parsing test/test_eki_client_parsing.cc)
    if(TARGET test_eki_client_parsing)
      target_link_libraries(test_eki_client_parsing ${PROJECT_NAME})
    endif()
  else()
    enable_testing()
    find_package(GTest REQUIRED)
    add_executable(test_eki_client_parsing test/test_eki_client_parsing.cc)
    target_link_libraries(test_eki_client_parsing PRIVATE ${PROJECT_NAME} GTest::gtest_main)
    include(GoogleTest)
    gtest_discover_tests(test_eki_client_parsing)
  endif()
endif()

install(TARGETS ${PROJECT_NAME} EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib
)
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(DIRECTORY krc_setup doc DESTINATION share/${PROJECT_NAME})

if(ament_cmake_FOUND)
  ament_export_dependencies(kuka-external-control-sdk-iiqka2 tinyxml2_vendor TinyXML2)
  ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET NAMESPACE Kroshu::)
  ament_package()
else()
  install(EXPORT export_${PROJECT_NAME}
    NAMESPACE Kroshu::
    FILE ${PROJECT_NAME}Targets.cmake
    DESTINATION lib/cmake/${PROJECT_NAME}
  )
  install(FILES cmake/${PROJECT_NAME}Config.cmake cmake/TinyXML2Compatibility.cmake
    DESTINATION lib/cmake/${PROJECT_NAME}
  )
endif()
