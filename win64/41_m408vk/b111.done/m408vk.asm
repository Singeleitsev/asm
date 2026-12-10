;vulkan-tutorial.com
option casemap:none
option prologue:none
option epilogue:none

;WinAPI
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\kernel32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\User32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\ComCtl32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\Gdi32.Lib"
includelib "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.26100.0\um\x64\gdiplus.lib"

;Vulkan API
includelib "C:\VulkanSDK\1.4.341.1\Lib\vulkan-1.lib"

include extern.asm ;External Functions
include macro.asm ;Macros

.const

include const.asm ;Numeric Constants

.data

include struct.asm ;Structures
include var.asm ;Single Numeric Variables
include sz.asm ;Text Strings

;Vulkan Extension Names
szExtDebugUtils db "VK_EXT_debug_utils",0
szExtKhrSurface db "VK_KHR_surface",0
szExtKhrWin32Surface db "VK_KHR_win32_surface",0
ppEnabledExtensions \
dq offset szExtKhrSurface
dq offset szExtKhrWin32Surface
dq 0 ;nullptr Terminator

;Device Extension Names
szDevExtSwapchain db "VK_KHR_swapchain",0
ppDeviceExtensions \
dq offset szDevExtSwapchain
dq 0 ;nullptr Terminator

.code

include App\00_WinMain.asm
;include App\01_Menu.asm ;inlined by 01_MainWnd.asm
;include App\02_Accel.asm ;inlined by 01_MainWnd.asm
;include App\03_StatusBar.asm ;inlined by 01_MainWnd.asm
;include App\04_CheckKeys.asm ;inlined by 00_WinMain.asm
include app\10_000_WndProc.asm
;include app\10_005_Size.asm ;inlined by 10_WndProc.asm
;include app\10_100_KeyDown.asm ;inlined by 10_WndProc.asm
;include app\10_111_Command.asm ;inlined by 10_WndProc.asm
include app\11_RefreshTitle.asm
include app\12_RefreshStatus.asm
include app\13_FloatToANSI.asm
include App\18_About.asm
include App\19_Close.asm
include app\80_FPS.asm
include App\90_Logger.asm
include App\91_WriteDecimal.asm
include app\92_WriteHexToLog.asm
include App\98_SpellRAX.asm
include App\99_SpellError.asm

include Vk\00_VkContext.asm
include Vk\01_VkInstance.asm
include Vk\02_Surface.asm
include Vk\03_PhysicalDevices.asm
include Vk\04_QueueFamily.asm
include Vk\05_GetCapabilities.asm
include Vk\06_GetFormats.asm
include Vk\07_PresentMode.asm
include Vk\08_LogicalDevice.asm
include Vk\09_Swapchain.asm
include Vk\10_Depth.asm
include Vk\11_RenderPass.asm
include Vk\20_UBO.asm
include Vk\21_PipelineLayout.asm
include Vk\22_ShaderModules.asm
include Vk\23_CommandPool.asm
include Vk\30_VBO.asm
include Vk\31_StagingVertexBuffer.asm
include Vk\32_DeviceVertexBuffer.asm
include Vk\33_StagingIndexBuffer.asm
include Vk\34_DeviceIndexBuffer.asm
include Vk\35_TransferBufferData.asm
include Vk\36_DestroyStagingBuffers.asm
include Vk\40_GraphicsPipeline.asm
include Vk\41_Semaphores.asm
include Vk\42_Fence.asm
include Vk\43_CommandBuffers.asm
include Vk\44_FrameBuffers.asm
include Vk\45_Record.asm
include Vk\46_PushData.asm
include Vk\47_UpdateGlobals.asm
include Vk\50_DrawScene.asm
include Vk\51_ResetScene.asm
include Vk\90_SaveAsJpg.asm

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
include math\30_LightDirection.asm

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
