std_msgs/Header header
int32 task_type #CHARGE=1, MAPPING=2, NAVI=3, TRACK=4
string task_name
int8 navigation_state #导航当前状态，-2:导航节点未启动; -1:导航节点启动, 未处于导航中，或者导航已完成; 1:处于导航中; 0:导航暂停中
int8 mapping_state #建图当前状态，0:未建图; 1:建图中
int8 charge_state #回充当前状态, -2:停止导航到充电桩附近;  -1:导航到充电桩附近途中;  1:底盘回充中;  0:底盘停止回充;  2:回充完成;  3:底盘停止回充后运动但未开始回充/其他未触发回充状态; 
int8 track_state #跟随当前状态， 0:未跟随;  1:跟随中

