cmake_minimum_required(VERSION 3.8)
project(robot_interfaces)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# find dependencies
find_package(ament_cmake REQUIRED)
find_package(std_msgs REQUIRED)
find_package(nav_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
# find_package(geometry_msgs REQUIRED)

# add custom msg here
find_package(rosidl_default_generators REQUIRED)
rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/TaskServer.srv"
  "srv/ParamServer.srv"
  "srv/MapServer.srv"
  "srv/StartStop.srv"
  "srv/SaveMap.srv"
  "srv/NaviServer.srv"
  "msg/TaskStat.msg"
  "msg/NavigationState.msg"
  "msg/HMAutoDockState.msg"
  "msg/HMAutoDockTrigger.msg"
  "msg/Battery.msg"
  "srv/DockServer.srv"
  "msg/Tof.msg"
  "msg/MappingState.msg"
  "msg/CurrTaskState.msg"
  "srv/FaceRecogServer.srv"
  "srv/TrackingServer.srv"
  "msg/AutoDockState.msg"
  "srv/PointCloudServer.srv"
  "msg/TrackingState.msg"
  "srv/BaseDriverServer.srv"
  "msg/FallInformation.msg"
  "msg/AutoExploreMappingState.msg"
  "msg/AutoExploreMappingTrigger.msg"
  "msg/DockInfraRed.msg"
  "action/AutoDock.action"
  "msg/DockPoseStamped.msg"
  "msg/WallPoseStamped.msg"
  DEPENDENCIES std_msgs nav_msgs sensor_msgs
 )
# uncomment the following section in order to fill in
# further dependencies manually.
# find_package(<dependency> REQUIRED)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # the following line skips the linter which checks for copyrights
  # uncomment the line when a copyright and license is not present in all source files
  #set(ament_cmake_copyright_FOUND TRUE)
  # the following line skips cpplint (only works in a git repo)
  # uncomment the line when this package is not in a git repo
  #set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
