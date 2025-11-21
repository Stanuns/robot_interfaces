#当前处于导航之中的状态
std_msgs/Header header
int8 state #当前状态，-2:导航节点未启动； -1:导航节点启动, 未处于导航中; 1:处于导航中; 0：导航暂停中
uint8 current_goal_index #从1开始，当前的导航点
uint8 goals_num #导航点总数
