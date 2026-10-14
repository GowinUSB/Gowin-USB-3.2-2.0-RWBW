"""
=========================================================================
USB 2.1 BULK (2 OUT / 2 IN) 设备配置总表
支持 Bulk 数据环回、DFU 固件升级 以及 MS OS 2.0 (WinUSB 免驱)
=========================================================================
【内存布局与生成顺序说明】

1. DEVICE DESCRIPTOR                    (设备描述符)
2. DEVICE QUALIFIER DESCRIPTOR          (设备限定描述符)
3. FS CONFIGURATION DESCRIPTOR          (全速配置描述符)
4. HS CONFIGURATION DESCRIPTOR          (高速配置描述符)
   └── Interface 0: BULK 2OUT/2IN
5. BOS DESCRIPTOR                       (BOS及MSOS2.0能力)
6. DFU DESCRIPTORS                      (固件升级模式描述符)
"""

import os
import sys
import ctypes

# 终端防乱码
if sys.platform.startswith('win'):
    sys.stdout.reconfigure(encoding='utf-8')

from usb_desc_lib.standard import (
    desc_Device_t, desc_Qualifier_t, desc_Config_t, desc_Interface_t,
    desc_Endpoint_t, desc_BOS_Header_t, desc_BOS_MSOS20_Capability_t,
    desc_DFU_Functional_t
)

# 引用符合规范的 USB2 生成引擎
from usb_desc_lib.writers.writer_usb2_hex import generate_usb2_dat_files

# =========================================================================
# 1. 核心设备参数
# =========================================================================
USB_VID         = 0x33AA
USB_PID         = 0x2010
DEVICE_BCD      = 0x0100
USB_BCD_VERSION = 0x0210  # 必须 >= 0x0201 才能支持 BOS/MSOS2.0


# =========================================================================
# 2. 标准设备与配置描述符
# =========================================================================

dev_desc = desc_Device_t(
    bLength            = ctypes.sizeof(desc_Device_t),
    bDescriptorType    = 0x01,       
    bcdUSB             = USB_BCD_VERSION,     
    bDeviceClass       = 0x02,       # CDC 类声明
    bDeviceSubClass    = 0x00,       
    bDeviceProtocol    = 0x00,       
    bMaxPacketSize0    = 0x40,       
    idVendor           = USB_VID,
    idProduct          = USB_PID,
    bcdDevice          = DEVICE_BCD,
    iManufacturer      = 1,
    iProduct           = 2,
    iSerialNumber      = 3,
    bNumConfigurations = 1
)

qual_desc = desc_Qualifier_t(
    bLength            = ctypes.sizeof(desc_Qualifier_t),
    bDescriptorType    = 0x06,       
    bcdUSB             = 0x0200,
    bDeviceClass       = 0xEF,       # Misc 类
    bDeviceSubClass    = 0x02,
    bDeviceProtocol    = 0x01,       # IAD 支持
    bMaxPacketSize0    = 0x40,
    bNumConfigurations = 1,
    bReserved          = 0x00
)

fs_cfg = desc_Config_t(
    bLength             = ctypes.sizeof(desc_Config_t),
    bDescriptorType     = 0x02,       
    wTotalLength        = 0x0176,    # no care
    bNumInterfaces      = 3,
    bConfigurationValue = 1,
    iConfiguration      = 0,
    bmAttributes        = 0x80,       
    bMaxPower           = 0x32        
)

hs_cfg = desc_Config_t(
    bLength             = ctypes.sizeof(desc_Config_t),
    bDescriptorType     = 0x02,       
    wTotalLength        = 0,         # 交由引擎自动修补
    bNumInterfaces      = 1,
    bConfigurationValue = 1,
    iConfiguration      = 0,
    bmAttributes        = 0x80,       
    bMaxPower           = 0x32        
)


# =========================================================================
# 3. 高速批量传输接口 (Interface 0: Bulk 2 OUT / 2 IN)
# =========================================================================

hs_intf_bulk = desc_Interface_t(
    bLength            = ctypes.sizeof(desc_Interface_t),
    bDescriptorType    = 0x04,       
    bInterfaceNumber   = 0,
    bAlternateSetting  = 0,
    bNumEndpoints      = 4,
    bInterfaceClass    = 0xFF,       # Vendor Specific
    bInterfaceSubclass = 0x00,       
    bInterfaceProtocol = 0x00,       
    iInterface         = 4           # 指向 STR4 "WinUSB Bulk"
)

ep1_out = desc_Endpoint_t(
    bLength            = ctypes.sizeof(desc_Endpoint_t),
    bDescriptorType    = 0x05,       
    bEndpointAddress   = 0x01,       
    bmAttributes       = 0x02,       # Bulk
    wMaxPacketSize     = 512,
    bInterval          = 0           
)

ep1_in = desc_Endpoint_t(
    bLength            = ctypes.sizeof(desc_Endpoint_t),
    bDescriptorType    = 0x05,
    bEndpointAddress   = 0x81,       
    bmAttributes       = 0x02,       # Bulk
    wMaxPacketSize     = 512,
    bInterval          = 0
)

ep2_out = desc_Endpoint_t(
    bLength            = ctypes.sizeof(desc_Endpoint_t),
    bDescriptorType    = 0x05,       
    bEndpointAddress   = 0x02,       
    bmAttributes       = 0x02,       # Bulk
    wMaxPacketSize     = 512,
    bInterval          = 0           
)

ep2_in = desc_Endpoint_t(
    bLength            = ctypes.sizeof(desc_Endpoint_t),
    bDescriptorType    = 0x05,
    bEndpointAddress   = 0x82,       
    bmAttributes       = 0x02,       # Bulk
    wMaxPacketSize     = 512,
    bInterval          = 0
)


# =========================================================================
# 4. 其他速率配置与 HID 报告
# =========================================================================

oscfg_bytes = bytes([0x07])

hid_report_bytes = bytes([
    0x05, 0x01, 0x09, 0x00, 0xA1, 0x01, 0x15, 0x00, 
    0x25, 0xFF, 0x19, 0x01, 0x29, 0x08, 0x95, 0x10, 
    0x75, 0x08, 0x81, 0x02, 0x19, 0x01, 0x29, 0x08, 
    0x91, 0x02, 0xC0
])


# =========================================================================
# 5. BOS 及 MS OS 2.0 (WinUSB 免驱支持)
# =========================================================================

bos_head = desc_BOS_Header_t(
    bLength         = ctypes.sizeof(desc_BOS_Header_t),
    bDescriptorType = 0x0F,
    wTotalLength    = 0,    # 引擎自动修补
    bNumDeviceCaps  = 0     # 引擎自动修补
)

bos_msos_desc = desc_BOS_MSOS20_Capability_t(
    bLength                       = ctypes.sizeof(desc_BOS_MSOS20_Capability_t),
    bDescriptorType               = 0x10,
    bDevCapabilityType            = 0x05,
    bReserved                     = 0x00,
    PlatformCapabilityUUID        = (ctypes.c_uint8 * 16)(
        0xDF, 0x60, 0xDD, 0xD8, 0x89, 0x45, 0xC7, 0x4C, 
        0x9C, 0xD2, 0x65, 0x9D, 0x9E, 0x64, 0x8A, 0x9F
    ),
    dwWindowsVersion              = 0x06030000, 
    wMSOSDescriptorSetTotalLength = 168,
    bMS_VendorCode                = 0x01,
    bAltEnumCode                  = 0x00
)


# =========================================================================
# 6. DFU 下载模式 (i_dfu_mode=1)
# =========================================================================

dfu_dev = desc_Device_t(
    bLength            = ctypes.sizeof(desc_Device_t),
    bDescriptorType    = 0x01,
    bcdUSB             = USB_BCD_VERSION,
    bDeviceClass       = 0x00,
    bDeviceSubClass    = 0x00,
    bDeviceProtocol    = 0x00,
    bMaxPacketSize0    = 0x40,
    idVendor           = USB_VID,
    idProduct          = 0xFE01,    
    bcdDevice          = DEVICE_BCD,
    iManufacturer      = 1,
    iProduct           = 2,
    iSerialNumber      = 3,
    bNumConfigurations = 1
)

dfu_cfg = desc_Config_t(
    bLength             = ctypes.sizeof(desc_Config_t),
    bDescriptorType     = 0x02,
    wTotalLength        = 0,        # 交由引擎修补
    bNumInterfaces      = 1,
    bConfigurationValue = 1,
    iConfiguration      = 0,
    bmAttributes        = 0x80,
    bMaxPower           = 0x32
)

dfu_intf = desc_Interface_t(
    bLength            = ctypes.sizeof(desc_Interface_t),
    bDescriptorType    = 0x04,
    bInterfaceNumber   = 0,
    bAlternateSetting  = 0,
    bNumEndpoints      = 0,
    bInterfaceClass    = 0xFE,       
    bInterfaceSubclass = 0x01,       
    bInterfaceProtocol = 0x02,       
    iInterface         = 6
)

dfu_func = desc_DFU_Functional_t(
    bLength            = ctypes.sizeof(desc_DFU_Functional_t),
    bDescriptorType    = 0x21,       
    bmAttributes       = 0x0B,       
    wDetachTimeOut     = 0x00FF,
    wTransferSize      = 0x0200,    
    bcdDFUVersion      = 0x0110     
)


# =========================================================================
# 7. 字符串描述符
# =========================================================================

strings_config = {
    "VENDOR":  "Gowinsemi",
    "PRODUCT": "Bandwidth Test",
    "SERIAL":  "TEST",
    "STR4":    "WinUSB Bulk",
    "STR5":    "HID Interface",
    "STR6":    "DFU Runtime"
}

lang_bytes = bytes([0x04, 0x03, 0x09, 0x04])


# =========================================================================
# 8. 打包并交由生成引擎 (扁平化结构模式)
# =========================================================================
if __name__ == "__main__":
    
    # 将所需载荷组合进列表，便于底层 file_writer.py 推导长度
    hs_payload = [
        hs_intf_bulk,
        ep1_out,
        ep1_in,
        ep2_out,
        ep2_in
    ]
    
    desc_data = {
        'dev_desc': dev_desc,
        'qual_desc': qual_desc,
        'fs_cfg': fs_cfg,
        'hs_cfg': hs_cfg,
        'hs_payload': hs_payload,
        
        'oscfg_bytes': oscfg_bytes,
        'hid_report_bytes': hid_report_bytes,
        
        'bos_head': bos_head,
        'bos_caps': [bos_msos_desc], 
        'lang_bytes': lang_bytes,
        
        'dfu_dev': dfu_dev,
        'dfu_cfg': dfu_cfg,
        'dfu_payload': [dfu_intf, dfu_func]
    }

    # 1. 获取当前这个 .py 脚本所在的绝对路径目录
    script_dir = os.path.dirname(os.path.abspath(__file__))
    
    # 2. 锚定脚本位置，拼接目标输出路径
    target_output_dir = os.path.join(script_dir, "..", "USB2.0", "usb_des")
    
    # 3. 规范化路径 (将路径中的 ".." 计算并折叠，变成干净的绝对路径)
    target_output_dir = os.path.normpath(target_output_dir)

    generate_usb2_dat_files(
        desc_data, 
        strings_config, 
        prefix="USB2_desc_RWBW", 
        output_dir=target_output_dir
    )
    
    print(f"成功！文件已生成至目标目录: {target_output_dir}")