option casemap:none
option prologue: none
option epilogue: none

;WinAPI
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\kernel32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\User32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\ComCtl32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\Gdi32.Lib"
;OpenGL
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\OpenGL32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\GlU32.Lib"

include extern.asm ;External Functions
include macro.asm ;Macros

.const

include const.asm

.data

include struct.asm ;Structures
include var.asm ;Single Numeric Variables
include sz.asm ;Text Strings

.code

include app\00_WinMain.asm
include app\01_DummyWnd.asm
include app\02_MainWnd.asm
;include app\03_Menu.asm ;inlined by 01_MainWnd.asm
;include app\04_Accel.asm ;inlined by 01_MainWnd.asm
;include app\05_StatusBar.asm ;inlined by 01_MainWnd.asm
;include app\06_CheckKeys.asm ;inlined by 00_WinMain.asm
include app\10_000_WndProc.asm
;include app\10_005_Size.asm ;inlined by 10_WndProc.asm
;include app\10_100_KeyDown.asm ;inlined by 10_WndProc.asm
;include app\10_111_Command.asm ;inlined by 10_WndProc.asm
include app\11_RefreshTitle.asm
include app\12_RefreshStatus.asm
include app\13_FloatToANSI.asm
include app\18_About.asm
include app\19_Close.asm
include app\80_FPS.asm
include app\90_Logger.asm
include app\91_WriteDecimal.asm
include app\92_WriteHexToLog.asm
;include app\98_SpellRAX.asm
include app\99_SpellError.asm

include ogl\00_InitDummyGL.asm
include ogl\01_InitCoreGL.asm
include ogl\02_GetNames.asm
include ogl\10_Compile.asm
include ogl\11_LinkShaders.asm
include ogl\20_SetVBO.asm
include ogl\21_SetVAO.asm
include ogl\30_GetDefaults.asm
include ogl\31_ResetScene.asm
include ogl\80_DrawScene.asm
;include obj\81_LightDirection.asm ;inlined by 80_DrawScene.asm
;include obj\82_DrawVBO.asm ;inlined by 80_DrawScene.asm
include ogl\90_CloseGL.asm

include math\00_CameraMove.asm
include math\01_CameraDrag.asm
include math\02_CameraDolly.asm
include math\03_CameraRotate.asm
include math\10_ObjectMove.asm
include math\11_ObjectRotate.asm
include math\12_MulMat4Mat4.asm
include math\20_GetGlobalOrigin.asm
include math\21_Determinant.asm
include math\22_SetGlobalOrigin.asm

include Obj\00_ReadObjFile.asm
include Obj\01_CountObjEntities_GPR.asm
include Obj\02_AllocObjBuffers.asm
include Obj\10_ReadMtlFile.asm
include Obj\11_CountMtlEntities_GPR.asm
include Obj\12_AllocMtlBuffers.asm
include Obj\20_ParseMtlData_GPR.asm
include Obj\21_Parse_newmtl.asm
include Obj\22_Properties.asm
include Obj\30_ParseObjData_GPR.asm
include Obj\31_Parse_v.asm
include Obj\32_Parse_vn.asm
include Obj\33_Parse_vt.asm
include Obj\34_Parse_f.asm
include Obj\35_Parse_o.asm
include Obj\36_Parse_g.asm
include Obj\37_Parse_usemtl.asm
include Obj\38_Parse_s.asm
include Obj\39_Parse_mtllib.asm
include Obj\40_Separator.asm
include Obj\41_BuildGeometry.asm
include Obj\42_MaterialMap.asm
include Obj\43_GetMaterial.asm
include Obj\44_WriteFace.asm
;include Obj\45_Combined.asm
include Obj\80_TextHelpers.asm
include Obj\81_ParseString.asm
include Obj\82_ParseFloat.asm
include Obj\83_ParseSignedInt.asm

end


