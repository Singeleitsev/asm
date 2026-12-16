;doCreateAccel:
invoke WriteLog,offset szCreateAcceleratorTableA

;The number of ACCEL structures in the array = 2 (see struct.asm)
invoke CreateAcceleratorTableA,offset accel,2 
test eax,eax
je lbl_WinError
mov ghAccTable,eax

;Success
invoke WriteLog,offset szOK


