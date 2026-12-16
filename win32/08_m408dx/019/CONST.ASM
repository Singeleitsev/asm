;Numeric
f32_negOne real4 -1.0
f32_PiOver180 real4 0.017453292519943295
f32_0p1 real4 0.1
f32_posOne real4 1.0

;Default Window Sizes
DEFAULT_WND_WIDTH equ 800
DEFAULT_WND_HEIGHT equ 600
MIN_WND_WIDTH  equ 480
MIN_WND_HEIGHT equ 360

;Menu
IDM_FILE_SAVE equ 103h
IDM_FILE_EXIT equ 109h
IDM_HELP_ABOUT equ 901h

;Status Bar
STATUS_BAR_PARTS equ 6

;String
TEXT_BUFFER_SIZE equ 40h ;64 bytes

;Mouse Modes
MOUSE_MODE_FREE equ 0
MOUSE_MODE_CAMERA_ROTATE equ 1
MOUSE_MODE_CAMERA_DRAG equ 2
MOUSE_MODE_OBJECT_ROTATE equ 3

;DirectX GUIDs

;DEFINE_GUID( IID_IDirectDraw7, 0x15e65ec0, 0x3b9c, 0x11d2, 0xb9, 0x2f, 0x00, 0x60, 0x97, 0x97, 0xea, 0x5b );
IID_IDirectDraw7 LABEL dword
dd 015e65ec0h ;Data1 (DWORD)
dw 03b9ch ;Data2 (WORD)
dw 011d2h ;Data3 (WORD)
db 0b9h, 02fh, 000h, 060h, 097h, 097h, 0eah, 05bh ;Data4 (8 BYTES)

;DEFINE_GUID( IID_IDirect3D7, 0xf5049e77, 0x4861, 0x11d2, 0xa4, 0x07, 0x00, 0xa0, 0xc9, 0x06, 0x29, 0xa8 );
IID_IDirect3D7 LABEL BYTE
dd 0f5049e77h
dw 04861h
dw 011d2h
db 0a4h, 007h, 000h, 0a0h, 0c9h, 006h, 029h, 0a8h

;DEFINE_GUID( IID_IDirect3DHALDevice, 0x84e63de0, 0x46aa, 0x11cf, 0x81, 0x6f, 0x00, 0x00, 0xc0, 0x20, 0x15, 0x6e );
IID_IDirect3DHALDevice LABEL BYTE
dd 084e63de0h
dw 046aah
dw 011cfh
db 081h, 06fh, 000h, 000h, 0c0h, 020h, 015h, 06eh


;Object
STRIDE equ 18h ;24: x, y, z, nx, ny, nz


