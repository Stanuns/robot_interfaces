std_msgs/Header header
uint8 state #状态 不充不放无保护=0x00,充电中=0x01,充满=0x02,放电=0x03,过压=0x04,欠压=0x05,过流=0x06,过温=0x07,低温=0x08,禁用按键开关机状态(OTA过程中需要禁用，避免用户操作断电)=0x09,恢复按键开关机状态=0x0A
uint8 level #电量
float32 voltage   #电压
float32 current   #电流
int8 temp_ntc1 #温度1
int8 temp_ntc2 #温度2
