if(NOT TARGET tinyxml2::tinyxml2)
  if(NOT TARGET tinyxml2)
    message(FATAL_ERROR "TinyXML2 must export either tinyxml2::tinyxml2 or tinyxml2")
  endif()

  add_library(tinyxml2::tinyxml2 INTERFACE IMPORTED)
  target_link_libraries(tinyxml2::tinyxml2 INTERFACE tinyxml2)
endif()
