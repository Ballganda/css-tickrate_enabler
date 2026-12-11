cmake_minimum_required(VERSION 3.20)
project(tickrate_enabler LANGUAGES CXX)

if(NOT WIN32)
  message(FATAL_ERROR "This build is the 32-bit Windows srcds plugin.")
endif()

if(NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
  message(FATAL_ERROR "Configure a Win32 build. srcds.exe is 32-bit.")
endif()

set(HL2SDKCSS "C:/Users/user/Projects/tickrate_enabler/hl2sdk-css" CACHE PATH "HL2SDK css branch root")
if(NOT EXISTS "${HL2SDKCSS}/public/eiface.h")
  message(FATAL_ERROR "HL2SDKCSS does not contain public/eiface.h: ${HL2SDKCSS}")
endif()

set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded")

add_library(tickrate_enabler SHARED
  serverplugin_empty.cpp
  sourcehook_source/sourcehook.cpp
  sourcehook_source/sourcehook_hookmangen.cpp
  sourcehook_source/sourcehook_impl_chookidman.cpp
  sourcehook_source/sourcehook_impl_chookmaninfo.cpp
  sourcehook_source/sourcehook_impl_cproto.cpp
  sourcehook_source/sourcehook_impl_cvfnptr.cpp
)

target_include_directories(tickrate_enabler PRIVATE
  "${HL2SDKCSS}/public"
  "${HL2SDKCSS}/public/tier0"
  "${HL2SDKCSS}/public/tier1"
  "${CMAKE_SOURCE_DIR}/sourcehook_source"
)

target_compile_definitions(tickrate_enabler PRIVATE
  WIN32
  _WIN32
  NDEBUG
  _WINDOWS
  _USRDLL
  _CRT_SECURE_NO_WARNINGS
  _CRT_NONSTDC_NO_DEPRECATE
  COMPILER_MSVC
  COMPILER_MSVC32
)

if(MSVC)
  target_compile_options(tickrate_enabler PRIVATE /W3 /EHsc /wd4996)
endif()

target_link_directories(tickrate_enabler PRIVATE "${HL2SDKCSS}/lib/public/x86")
target_link_libraries(tickrate_enabler PRIVATE tier0.lib tier1.lib)

set_target_properties(tickrate_enabler PROPERTIES
  OUTPUT_NAME "tickrate_enabler"
  PREFIX ""
  SUFFIX ".dll"
)
