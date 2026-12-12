# Install rules added by rclnodejs create-package
if(NOT IS_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/node_modules")
  message(FATAL_ERROR
    "Missing node_modules in ${CMAKE_CURRENT_SOURCE_DIR}. "
    "Run \"npm install\" before \"colcon build\"."
  )
endif()

install(FILES
  package.json
  DESTINATION share/${PROJECT_NAME}/
)

install(DIRECTORY
  src
  node_modules
  DESTINATION share/${PROJECT_NAME}/
)

install(DIRECTORY
  config
  dist
  launch
  DESTINATION share/${PROJECT_NAME}/
  OPTIONAL
)
