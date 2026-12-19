add_executable(test_version test_version.cpp)
target_link_libraries(test_version PRIVATE mlap_core)
add_test(NAME mlap.version COMMAND test_version)
