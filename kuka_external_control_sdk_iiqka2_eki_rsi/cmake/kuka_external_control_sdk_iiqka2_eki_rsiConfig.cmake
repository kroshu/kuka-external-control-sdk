include(CMakeFindDependencyMacro)

find_dependency(kuka-external-control-sdk-iiqka2 CONFIG)
find_dependency(tinyxml2 CONFIG)

include("${CMAKE_CURRENT_LIST_DIR}/TinyXML2Compatibility.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/kuka_external_control_sdk_iiqka2_eki_rsiTargets.cmake")
