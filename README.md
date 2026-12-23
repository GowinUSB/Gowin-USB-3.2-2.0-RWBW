#############################################################
<<<<<<< HEAD

# 更新日期： 2026.12.23

# 版本号：   V1.2

# 开发板型号：DK_USB_GW5AT_LV60_UG225_V1.0/ V1.1
=======
# 更新日期： 2026.10.14

# 版本号：   V1.0.2

# 开发板型号：DK_USB_GW5AT_LV60_UG225_V1.0/V1.1
>>>>>>> e08bd19f327efd9b86ffd93eb21211221a8d3001

# 软件版本：V1.9.12.04 (89079)

# 项目简介:
<<<<<<< HEAD
本 Demo 实现了 USB 3.2 与 USB 2.0 IP 的数据回环与带宽测试功能。设备具备自适应能力，能够根据主机 USB 端口的不同速率自动完成匹配。用户可直接运行附件中提供的 USB_RWBWTest_V1.0.4.exe 应用程序进行测试。


##############################################################

# README.mdDate: 2026.12.23   

# Version: V1.2   

# Board Model: DK_USB_GW5AT_LV60_UG225_V1.0 / V1.1  

# Software Version: V1.9.12.04 (89079)   

# Project Description
This demo implements data loopback and bandwidth testing for USB 3.2 and USB 2.0 IPs. The device features automatic speed negotiation to seamlessly adapt to different host USB port speeds. Users can perform the test by running the attached USB_RWBWTest_V1.0.4.exe application. 
=======
本 Demo 实现了 USB 3.2 与 USB 2.0 IP 的数据回环与带宽测试功能。设备具备自适应能力，能够根据主机 USB 端口的不同速率自动完成匹配。用户可直接运行附件中提供的 USB_RWBWTest_V1.0.exe 应用程序进行测试。


#============================================================

源代码记录：

V1.0.2 (2026.10.14)：
1. USB2.0 device + softphy 均采用 V1.9.12.04 (89079) RTL生成
2. USB3.2 device controller 使用 官网 “ USB3.1 PHY —— 260810 版本”
    ———— 修改内部 usb_ltssm 状态机 , 增加8次训练失败时启动USB2.0 fallback。
3. USB3.2 Serdes 采用 xingyu 261008_支持正反插 版本，
    ———— 由RTL 1.9.12.04 IP(89079) 生成。
>>>>>>> e08bd19f327efd9b86ffd93eb21211221a8d3001
