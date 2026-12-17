;WNDCLASSEX64
align 10h
wcx LABEL qword
wcx_cbSize dd 50h ;sizeof(WNDCLASSEX)
wcx_style dd 0Bh ;CS_HREDRAW | CS_VREDRAW | CS_DBLCLKS
wcx_lpfnWndProc dq offset WndProc
wcx_cbClsExtra dd 0
wcx_cbWndExtra dd 0
wcx_hInstance dq 0 ;hInstance
wcx_hIcon dq 0 ;LoadIcon(hInstance, MAKEINTRESOURCE(IDI_VULKAN))
wcx_hCursor dq 0 ;LoadCursor(nullptr, IDC_ARROW)
wcx_hbrBackground dq 6 ;(HBRUSH)(COLOR_WINDOW+1)
wcx_lpszMenuName dq 0 ;MAKEINTRESOURCEW(IDC_VULKAN)
wcx_lpszClassName dq offset szWndClassMain
wcx_hIconSm dq 0 ;LoadIcon(wcex.hInstance, MAKEINTRESOURCE(IDI_SMALL))

;MSG64
align 10h
msg LABEL qword
msg_hWnd dq 0
msg_message dd 0
msg_wParam dq 0
msg_lParam dq 0
msg_time dd 0
msg_pt_x dd 0
msg_pt_y dd 0
msg_lPrivate dd 0

;ACCELSTRUCT
align 10h ;Must be aligned to avoid error 0x03e6
accel LABEL qword
db 9 ;fVirt = FVIRTKEY | FCONTROL (1 + 8)
db 0 ;padding
dw 57h ;'VK_W'
dw IDM_FILE_EXIT ;command ID
db 1 ;fVirt = FVIRTKEY only
db 0 ;padding
dw 70h ;VK_F1 = 0x70
dw IDM_HELP_ABOUT ;command ID

;INITCOMMONCONTROLSEX
align 10h
icce LABEL qword
icce_dwSize dd 8 ;sizeof.INITCOMMONCONTROLSEX
icce_dwICC dd 4 ;ICC_BAR_CLASSES

;RECT
align 10h
rectClient LABEL qword
rectClient_left dd 0
rectClient_top dd 0
rectClient_right dd 0
rectClient_bottom dd 0

float4 STRUCT
x real4 0.0
y real4 0.0
z real4 0.0
w real4 0.0
float4 ENDS

;DirectX row-major matrix
;x_11_12_13_14 |00|01|02|03|
;y_21_22_23_24 |04|05|06|07|
;z_31_32_33_34 |08|09|10|11|
;w_41_42_43_44 |12|13|14|15|

float4x4 STRUCT
_11 real4 1.0 ;00 ;Row 1
_12 real4 0.0 ;01
_13 real4 0.0 ;02
_14 real4 0.0 ;03
_21 real4 0.0 ;04 ;Row 2
_22 real4 1.0 ;05
_23 real4 0.0 ;06
_24 real4 0.0 ;07
_31 real4 0.0 ;08 ;Row 3
_32 real4 0.0 ;09
_33 real4 1.0 ;10
_34 real4 0.0 ;11
_41 real4 0.0 ;12 ;Row 4
_42 real4 0.0 ;13
_43 real4 0.0 ;14
_44 real4 1.0 ;15
float4x4 ENDS


