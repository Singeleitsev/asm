WinMain proc hInstance:QWORD, hPrevInstance:QWORD, lpCmdLine:QWORD, nCmdShow:QWORD

PROLOG 100h

test rcx,rcx ;hInstance = 0
jz lbl_WinMain_WinError

;Save the Parameters to the Global Variables
mov ghInstance,rcx
mov ghPrevInstance,rdx ;NULL
mov gpCmdLine,r8
mov gnCmdShow,r9

call InitLogger

LOG_TEXT szLogEnterWinMain

;Fill the rest of WNDCLASSEXA
LOG_TEXT szRegisterClass
mov rax,ghInstance
mov wcx_hInstance,rax

;Load Icon
mov rcx,rax
mov rdx,7F00h ;hIcon = IDI_APPLICATION = 32512 = 7F00h
call LoadIconA
mov wcx_hIcon,rax
mov wcx_hIconSm,rax

;Load Cursor
xor rcx,rcx
mov rdx,7F00h ;hCursor = IDC_ARROW = 32512 = 7F00h
call LoadCursorA
mov wcx_hCursor,rax

;Load Background Brush Handle
mov rcx,2 ;GRAY_BRUSH
call GetStockObject
mov wcx_hbrBackground,rax

;Now call the Function
lea rcx,wcx
call RegisterClassExA
test rax,rax
jz lbl_WinMain_WinError
mov gnWndClass,rax
LOG_TEXT szOK

include 01_Menu.asm
include 02_Accel.asm

;Create the Window
LOG_TEXT szCreateWindow
mov rcx,40100h ;dwExStyle = WS_EX_APPWINDOW | WS_EX_WINDOWEDGE
lea rdx,szMainWndClass
lea r8,szMainWndTitle
;mov r9,16CF000Bh ;dwStyle = CS_VREDRAW | CS_HREDRAW | CS_DBLCLKS | WS_VISIBLE | WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN | WS_CLIPSIBLINGS = 16CF.000Bh
mov r9,16C8000Bh ;~(WS_MINIMIZEBOX | WS_MAXIMIZEBOX | WS_SIZEBOX)
mov qword ptr [rsp+20h],10h ;x = 16
mov qword ptr [rsp+28h],10h ;y = 16
mov qword ptr [rsp+30h],DEFAULT_WND_WIDTH ;nWidth = 800
mov qword ptr [rsp+38h],DEFAULT_WND_HEIGHT ;nHeight = 600
mov qword ptr [rsp+40h],0 ;hWndParent
mov rax,ghMenuMain
mov qword ptr [rsp+48h],rax ;hMenu
mov rax,ghInstance
mov qword ptr [rsp+50h],rax
mov qword ptr [rsp+58h],0 ;Don't Pass Anything To WM_CREATE
call CreateWindowExA
test rax,rax
jz lbl_WinMain_WinError
mov ghWndMain,rax
LOG_TEXT szOK

include 03_StatusBar.asm

LOG_TEXT szUpdateWindow
mov rcx,ghWndMain
call UpdateWindow
LOG_TEXT szOK

;Get the System Frequency for FPS
lea rcx,qpcFreq
call QueryPerformanceFrequency

;Load the Graphical Data
call readObjFile
test al,al
jz lbl_WinMain_End

;Start the Graphical Engine
call createVkContext
test al,al
jz lbl_WinMain_End

;Enter the Loop
LOG_TEXT szLogEnterMessageLoop

lbl_WinMain_Loop:
lea rcx,msg
xor rdx,rdx ;0
xor r8,r8 ;0
xor r9,r9 ;0
mov qword ptr[rsp+20h],1 ;PM_REMOVE
call PeekMessageA
test rax,rax ;Is there a Message?
jnz ProceedMessage

;WinMain_NoMessages:
cmp isActive,0
je Wait2ms

;Proceed the Keyboard State
include 04_CheckKeys.asm

;WinMain_Active:
cmp isRefreshed,0
jne Wait16ms

;WinMain_ReDraw:
call DrawScene
jmp lbl_WinMain_Loop

ProceedMessage:
cmp msg_message,12h ;WM_QUIT
je lbl_WinMain_End

mov rcx,ghWndMain
mov rdx,ghAccTable
lea r8,msg
call TranslateAcceleratorA
test eax,eax
jnz lbl_WinMain_Loop

lea rcx,msg
call TranslateMessage
lea rcx,msg
call DispatchMessageA
jmp lbl_WinMain_Loop

Wait2ms:
mov rcx,2
call Sleep
jmp lbl_WinMain_Loop

Wait16ms:
mov rcx,10h
call Sleep
jmp lbl_WinMain_Loop

;Errors
lbl_WinMain_WinError:
call SpellWinError
jmp lbl_WinMain_End

;Exit messages
lbl_WinMain_Return_wParam:
mov rcx,msg_wParam
jmp lbl_WinMain_End

lbl_WinMain_Return0:
xor rax,rax
;jmp lbl_WinMain_End

lbl_WinMain_End:
LOG_TEXT szExitProcess
call CloseLogger
;Instead of Epilogue
xor rcx,rcx
call ExitProcess
WinMain endp

