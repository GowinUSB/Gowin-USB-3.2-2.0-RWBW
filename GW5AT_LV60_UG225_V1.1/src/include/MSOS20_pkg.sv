`timescale 1ns/1ps

package MSOS20_pkg;


// MSOS2.0
localparam GET_VENDOR            = 8'hC0;
localparam VENDOR_CODE           = 8'h01;   //自定义
localparam GET_DESCRIPTOR_SET    = 8'h07;

//============================================== USB MSOS 2.0 des =============================================
localparam int MSOS20_PROP_NAME_CHARS = 20;
localparam [MSOS20_PROP_NAME_CHARS*8-1:0] MSOS20_PROP_NAME = "DeviceInterfaceGUIDs";

localparam logic [7:0] BULK_INTF_NUM  =   8'h00;
// localparam logic [7:0] APP_INTF_NUM   =   8'h01;

localparam int MSOS20_GUID_CHARS = 38;
localparam [MSOS20_GUID_CHARS*8-1:0]      BULK_MSOS20_GUID = "{6624D627-7011-74FB-85E1-B7082B437135}";

localparam int APP_LEN_OS20_DES = 168;

// Icarus Verilog 无法求值 unpacked 数组的 localparam，函数也不能返回数组，
// 所以这里把 168 字节打成一条 packed 向量：元素 i 位于 bits [(LEN-1-i)*8 +: 8]，
// 也就是**列表里第一个字节放在最高字节**，下面的字节表因此可以保持原有的
// 书写顺序和注释，不需要倒序。取字节统一走 os20_des_byte()。
localparam logic [APP_LEN_OS20_DES*8-1:0] OS20_APP_DES_TEMPLATE = {
  8'h0A, 8'h00,                                       // Set Header wLength = 10
  8'h00, 8'h00,                                       // MS_OS_20_SET_HEADER_DESCRIPTOR
  8'h00, 8'h00, 8'h03, 8'h06,                         // Windows 8.1 or later
  8'hA8, 8'h00,                                       // wDescriptorSetTotalLength = 338
//--- WCID20 compatible ID descriptor
  8'h14, 8'h00,                                       // Compatible ID wLength = 20
  8'h03, 8'h00,                                       // MS_OS_20_FEATURE_COMPATIBLE_ID
//--- WINUSB 
  "W", "I", "N", "U", "S", "B",                       /* cCID_8 */
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00,  8'h00, 8'h00, 8'h00, 8'h00, 8'h00,   /* cSubCID_8 */
//--- WCID20 registry property descriptor
  8'h84, 8'h00,                                       // Registry Property wLength = 132
  8'h04, 8'h00,                                       // MS_OS_20_FEATURE_REG_PROPERTY
  8'h07, 8'h00,                                       // REG_MULTI_SZ
// --- DeviceInterfaceGUIDs 
  8'h2A, 8'h00,                                       // PropertyName length = 42
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, //Null
// --- MSOS20_GUID 
  8'h50, 8'h00,                                       // PropertyData length = 80
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
  8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 
  8'h00, 8'h00, 8'h00, 8'h00, //Null Null

  8'h06, 8'h00, 
  8'h08, 8'h00, 8'h01, 8'h00

};

// 元素索引 k 对应 bits [(APP_LEN_OS20_DES-1-k)*8 +: 8]
function automatic logic [APP_LEN_OS20_DES*8-1:0] build_app_os20_des();
    logic [APP_LEN_OS20_DES*8-1:0] rom;
    int i;
    rom = OS20_APP_DES_TEMPLATE;
// --- DeviceInterfaceGUIDs 
    for (i = 0; i < MSOS20_PROP_NAME_CHARS; i++) begin
        rom[(APP_LEN_OS20_DES-1-(38 + i*2    ))*8 +: 8] = MSOS20_PROP_NAME[(MSOS20_PROP_NAME_CHARS - 1 - i)*8 +: 8];
        rom[(APP_LEN_OS20_DES-1-(38 + i*2 + 1))*8 +: 8] = 8'h00;
    end
// --- MSOS20_GUID 
    for (i = 0; i < MSOS20_GUID_CHARS; i++) begin
        rom[(APP_LEN_OS20_DES-1-(82 + i*2    ))*8 +: 8] = BULK_MSOS20_GUID[(MSOS20_GUID_CHARS - 1 - i)*8 +: 8];
        rom[(APP_LEN_OS20_DES-1-(82 + i*2 + 1))*8 +: 8] = 8'h00;
    end
    build_app_os20_des = rom;
endfunction

localparam logic [APP_LEN_OS20_DES*8-1:0] APP_OS20_DES = build_app_os20_des();

// 按原来的数组下标取一个字节（0 = 字节表里第一个字节）。
// 原来写作 APP_OS20_DES[sub_stage]，现在统一走这个函数，调用点更清楚。
function automatic logic [7:0] os20_des_byte(input int idx);
    os20_des_byte = APP_OS20_DES[(APP_LEN_OS20_DES-1-idx)*8 +: 8];
endfunction

//============================================== USB MSOS 2.0 des =============================================

endpackage