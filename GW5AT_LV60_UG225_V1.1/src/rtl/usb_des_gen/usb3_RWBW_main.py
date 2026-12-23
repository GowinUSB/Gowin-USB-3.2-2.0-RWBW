"""
=========================================================================
USB 3.2 UAC 2.0 Composite Device 配置总表
=========================================================================
【内存布局与生成顺序说明 (与 FPGA 底层 ROM 寻址对应)】

1. DEVICE DESCRIPTOR                    (设备描述符     )
2. CONFIGURATION DESCRIPTOR             (配置描述符      )
3. BOS DESCRIPTOR                       (BOS描述符      )
4. STRING DESCRIPTORS                   (字符串描述符)
5. MS OS DESCRIPTORS                    (MSOS2.0描述符  )
"""
import os
import sys
import ctypes

# 终端防乱码
if sys.platform.startswith('win'):
    sys.stdout.reconfigure(encoding='utf-8')

from usb_desc_lib.standard import (
    desc_Device_t, desc_Config_t, desc_Interface_t, desc_Endpoint_t,
    desc_IAD_t, desc_SS_Endpoint_Companion_t, desc_BOS_Header_t,
    desc_BOS_SS_Device_Capability_t, desc_BOS_SSP_Device_Capability_t,
    desc_MS_OS_Compat_ID_Header_t, desc_MS_OS_Compat_ID_Function_t
)

from usb_desc_lib.writers.writer_usb3_dat import generate_usb3_dat_files
from usb_desc_lib.constants import *


# =========================================================================
# 【核心设备参数】(Device Core Parameters)
# =========================================================================
USB_VID         = 0x33AA
USB_PID         = 0x7606
DEVICE_BCD      = 0x0000
USB_BCD_VERSION = 0x0320  # USB 3.2

# =========================================================================
# 1. 预处理与设备描述符
# =========================================================================

dev_desc = desc_Device_t(
    bLength            = ctypes.sizeof(desc_Device_t),
    bDescriptorType    = DESC_TYPE_DEVICE,       
    bcdUSB             = USB_BCD_VERSION,       
    bDeviceClass       = 0x00,                  # 由接口定义类
    bDeviceSubClass    = 0x00,       
    bDeviceProtocol    = 0x00,          
    bMaxPacketSize0    = 0x09,                  # 2^9 = 512 bytes
    idVendor           = USB_VID,               
    idProduct          = USB_PID,               
    bcdDevice          = DEVICE_BCD,            
    iManufacturer      = 1,
    iProduct           = 2,
    iSerialNumber      = 0,                     
    bNumConfigurations = 1
)


# =========================================================================
# 2. 全局配置大表
# =========================================================================
desc_config_ps = {
    # -------------------------------------------------------------
    # Configuration 头部 (Self-Powered, 0mA)
    # -------------------------------------------------------------
    "config": desc_Config_t(
        bLength             = ctypes.sizeof(desc_Config_t),
        bDescriptorType     = DESC_TYPE_CONFIG,       
        wTotalLength        = 0,                    
        bNumInterfaces      = 1,
        bConfigurationValue = 1,
        iConfiguration      = 0,
        bmAttributes        = 0xC0,                 
        bMaxPower           = 0x00                  
    ),

    # -------------------------------------------------------------
    # Interface 0: 厂商自定义 (Vendor Specific) Bulk 接口
    # -------------------------------------------------------------
    "interface_bulk": {
        "interface": desc_Interface_t(
            bLength            = ctypes.sizeof(desc_Interface_t),
            bDescriptorType    = DESC_TYPE_INTERFACE,
            bInterfaceNumber   = 0,
            bAlternateSetting  = 0,
            bNumEndpoints      = 4,                 # 4个端点
            bInterfaceClass    = 0xFF,              # Vendor Specific
            bInterfaceSubclass = 0x00,   
            bInterfaceProtocol = 0x00,          
            iInterface         = 0
        ),
        
        # --- EP1 IN ---
        "ep1_in": desc_Endpoint_t(
            bLength            = ctypes.sizeof(desc_Endpoint_t),
            bDescriptorType    = DESC_TYPE_ENDPOINT,       
            bEndpointAddress   = 0x81, 
            bmAttributes       = 0x02,              # Bulk
            wMaxPacketSize     = 1024,
            bInterval          = 0
        ),
        "ep1_in_ss": desc_SS_Endpoint_Companion_t(
            bLength            = ctypes.sizeof(desc_SS_Endpoint_Companion_t),
            bDescriptorType    = DESC_TYPE_SS_ENDPOINT_COMPANION,       
            bMaxBurst          = 15,                
            bmAttributes       = 0,
            wBytesPerInterval  = 0
        ),
        
        # --- EP1 OUT ---
        "ep1_out": desc_Endpoint_t(
            bLength            = ctypes.sizeof(desc_Endpoint_t),
            bDescriptorType    = DESC_TYPE_ENDPOINT,       
            bEndpointAddress   = 0x01, 
            bmAttributes       = 0x02,              # Bulk
            wMaxPacketSize     = 1024,
            bInterval          = 0
        ),
        "ep1_out_ss": desc_SS_Endpoint_Companion_t(
            bLength            = ctypes.sizeof(desc_SS_Endpoint_Companion_t),
            bDescriptorType    = DESC_TYPE_SS_ENDPOINT_COMPANION,       
            bMaxBurst          = 15,                
            bmAttributes       = 0,
            wBytesPerInterval  = 0
        ),

        # --- EP2 IN ---
        "ep2_in": desc_Endpoint_t(
            bLength            = ctypes.sizeof(desc_Endpoint_t),
            bDescriptorType    = DESC_TYPE_ENDPOINT,       
            bEndpointAddress   = 0x82, 
            bmAttributes       = 0x02,              # Bulk
            wMaxPacketSize     = 1024,
            bInterval          = 0
        ),
        "ep2_in_ss": desc_SS_Endpoint_Companion_t(
            bLength            = ctypes.sizeof(desc_SS_Endpoint_Companion_t),
            bDescriptorType    = DESC_TYPE_SS_ENDPOINT_COMPANION,       
            bMaxBurst          = 15,               
            bmAttributes       = 0,
            wBytesPerInterval  = 0
        ),
        
        # --- EP2 OUT ---
        "ep2_out": desc_Endpoint_t(
            bLength            = ctypes.sizeof(desc_Endpoint_t),
            bDescriptorType    = DESC_TYPE_ENDPOINT,       
            bEndpointAddress   = 0x02, 
            bmAttributes       = 0x02,              # Bulk
            wMaxPacketSize     = 1024,
            bInterval          = 0
        ),
        "ep2_out_ss": desc_SS_Endpoint_Companion_t(
            bLength            = ctypes.sizeof(desc_SS_Endpoint_Companion_t),
            bDescriptorType    = DESC_TYPE_SS_ENDPOINT_COMPANION,       
            bMaxBurst          = 15,                
            bmAttributes       = 0,
            wBytesPerInterval  = 0
        )
    }
}

# =========================================================================
# 3. BOS 与 MS OS 兼容性描述符
# =========================================================================
bos_head = desc_BOS_Header_t(
    bLength         = ctypes.sizeof(desc_BOS_Header_t),
    bDescriptorType = DESC_TYPE_BOS,
    wTotalLength    = 0,    
    bNumDeviceCaps  = 0     
)
bos_usb2_ext = bytes([0x07, 0x10, 0x02, 0x02, 0x00, 0x00, 0x00])

bos_ss_cap = desc_BOS_SS_Device_Capability_t(
    bLength               = ctypes.sizeof(desc_BOS_SS_Device_Capability_t),
    bDescriptorType       = DESC_TYPE_DEVICE_CAPABILITY,
    bDevCapabilityType    = 0x03,    
    bmAttributes          = 0x00,
    wSpeedsSupported      = 0x000E,  
    bFunctionalitySupport = 0x03,    
    bU1DevExitLat         = 0x00,
    wU2DevExitLat         = 0x0000
)

bos_ssp_cap = desc_BOS_SSP_Device_Capability_t(
    bLength               = ctypes.sizeof(desc_BOS_SSP_Device_Capability_t),
    bDescriptorType       = DESC_TYPE_DEVICE_CAPABILITY,
    bDevCapabilityType    = 0x0A,    
    bReserved             = 0x00,
    bmAttributes          = 0x00000001, 
    wFunctionalitySupport = 0x1100,
    wReserved             = 0x0000,
    bmSublinkSpeedAttr0   = 0x000A4030, 
    bmSublinkSpeedAttr1   = 0x000A40B0  
)

_msft_signature = "MSFT100".encode("utf-16le")
_vendor_code    = 0x01   
_pad            = 0x00

msft_string = (
    bytes([len(_msft_signature) + 4, DESC_TYPE_STRING]) + 
    _msft_signature + 
    bytes([_vendor_code, _pad])
)

compat_id_header = desc_MS_OS_Compat_ID_Header_t(
    dwLength   = 0,             
    bcdVersion = 0x0100,
    wIndex     = 0x0004,
    bCount     = 0,             
    bReserved1 = (ctypes.c_uint8 * 7)(0)
)

compat_id_func = desc_MS_OS_Compat_ID_Function_t(
    bFirstInterfaceNumber = 1,                            
    bReserved             = 1,                           
    compatibleID          = (ctypes.c_uint8 * 8)(*b"WINUSB\0\0"), 
    subCompatibleID       = (ctypes.c_uint8 * 8)(0),
    bReserved2            = (ctypes.c_uint8 * 6)(0)
)

lang_bytes = bytes([0x04, 0x03, 0x09, 0x04])

strings_config = {
    "VENDOR":  "Gowin",
    "PRODUCT": "Bandwidth Test"
}

# =========================================================================
# 4. 生成执行 (对用户透明，一键化处理)
# =========================================================================
if __name__ == "__main__":

    def _flatten_config(config_dict):
        payload_list = []
        for key, value in config_dict.items():
            if key == "config":  
                continue
            if isinstance(value, dict):
                payload_list.extend(_flatten_config(value))
            else:
                payload_list.append(value)
        return payload_list

    desc_data = {
        'dev_desc': dev_desc,
        'hs_cfg': desc_config_ps["config"],                
        'hs_payload': _flatten_config(desc_config_ps), 
        
        'bos_head': bos_head,
        'bos_caps': [bos_usb2_ext, bos_ss_cap, bos_ssp_cap],
        'lang_bytes': lang_bytes,
        'msft_string': msft_string,
        'compat_id': [compat_id_header, compat_id_func]
    }

    # 1. 获取当前这个 .py 脚本所在的绝对路径目录
    script_dir = os.path.dirname(os.path.abspath(__file__))
    
    # 2. 锚定脚本位置，拼接目标输出路径
    target_output_dir = os.path.join(script_dir, "..", "USB3.2", "usb3_2_user_layer", "descriptors")
    
    # 3. 规范化路径 (将路径中的 ".." 计算并折叠，变成干净的绝对路径)
    target_output_dir = os.path.normpath(target_output_dir)

    generate_usb3_dat_files(
        desc_data, 
        strings_config, 
        prefix="USB3_2_desc_RWBW", 
        output_dir=target_output_dir
    )
    
    print(f"成功！文件已生成至目标目录: {target_output_dir}")