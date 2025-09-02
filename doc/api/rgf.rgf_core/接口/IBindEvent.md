# 接口
## interface IBindEvent
```cj
public interface IBindEvent
```
事件绑定式分发接口

### func callBind\(RgfHwnd\,UInt32\,UInt64\,Int64\)
```cj
func callBind(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64):?Int64
```
方法 - 调用窗口过程

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>凡是通过此函数传递的消息都会触发相关的方法</p>

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||
|uMsg|UInt32|窗口消息|
|wParam|UInt64|参数|
|lParam|Int64|参数|

返回: 

- Int64 返回值 , Bool 是否被自定义事件方法处理

### prop bindActivateApp\: Option \<\(EvActivateApp\) \-\> Unit \>
```cj
mut prop bindActivateApp: Option <(EvActivateApp) -> Unit >
```
激活应用状态更改

### prop bindActivate\: Option \<\(EvActivate\) \-\> Unit \>
```cj
mut prop bindActivate: Option <(EvActivate) -> Unit >
```
窗口激活

### prop bindAppCommand\: Option \<\(EvAppCommand\) \-\> Unit \>
```cj
mut prop bindAppCommand: Option <(EvAppCommand) -> Unit >
```
通知窗口用户生成应用程序命令事件

### prop bindAskCbFormatName\: Option \<\(EvAskCbFormatName\) \-\> Unit \>
```cj
mut prop bindAskCbFormatName: Option <(EvAskCbFormatName) -> Unit >
```
剪贴板查看器窗口发送给剪贴板所有者

### prop bindCalcSize\: Option \<\(EvCalcSize\) \-\> Int64 \>
```cj
mut prop bindCalcSize: Option <(EvCalcSize) -> Int64 >
```
在必须计算窗口工作区的大小和位置时触发

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当 e.calcValidRects 为 true 时，需要返回以下值之一或组合
WVR_ALIGNTOP 0x0010 指定保留窗口的工作区，并与窗口新位置的顶部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
WVR_ALIGNRIGHT 0x0080 指定保留窗口的工作区，并与窗口新位置的右侧对齐。 例如，若要将工作区与右下角对齐，请返回 WVR_ALIGNRIGHT 和WVR_ALIGNBOTTOM值。
WVR_ALIGNLEFT 0x0020 指定保留窗口的工作区，并与窗口新位置的左侧对齐。 例如，若要将工作区与左下角对齐，请返回 WVR_ALIGNLEFT 和 WVR_ALIGNBOTTOM 值。
WVR_ALIGNBOTTOM 0x0040 指定保留窗口的工作区，并与窗口新位置的底部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
WVR_HREDRAW 0x0100 与除 WVR_VALIDRECTS以外的任何其他值结合使用，如果客户端矩形水平更改大小，则窗口将完全重新绘制。 此值类似于 CS_HREDRAW 类样式
WVR_VREDRAW 0x0200 如果客户端矩形垂直更改大小，则与其他任何值（ WVR_VALIDRECTS除外）结合使用会导致完全重绘窗口。 此值类似于 CS_VREDRAW 类样式
WVR_REDRAW 0x0300 此值会导致重新绘制整个窗口。 它是 WVR_HREDRAW 和 WVR_VREDRAW 值的组合。
WVR_VALIDRECTS 0x0400 此值指示从WM_NCCALCSIZE返回时，由NCCALCSIZE_PARAMS结构的rgrc[1] 和 rgrc[2] 成员指定的矩形分别包含有效的目标矩形和源区域矩形。 系统将合并这些矩形，以计算要保留的窗口面积。 系统会复制源矩形内窗口图像的任何部分，并将图像剪辑到目标矩形。 这两个矩形都采用父相对坐标或屏幕相对坐标。 此标志不能与任何其他标志组合使用。
此返回值允许应用程序实现更详细的工作区保留策略，例如居中或保留工作区的子集。</p>

### prop bindCancelMode\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindCancelMode: Option <(EvCore) -> Unit >
```
取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发

### prop bindCaptureChanged\: Option \<\(EvCaptureChanged\) \-\> Unit \>
```cj
mut prop bindCaptureChanged: Option <(EvCaptureChanged) -> Unit >
```
丢失鼠标捕获时触发

### prop bindChangeCbChain\: Option \<\(EvChangeCbChain\) \-\> Unit \>
```cj
mut prop bindChangeCbChain: Option <(EvChangeCbChain) -> Unit >
```
从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口

### prop bindChangeUIState\: Option \<\(EvUIState\) \-\> Unit \>
```cj
mut prop bindChangeUIState: Option <(EvUIState) -> Unit >
```
在应更改用户界面 (UI) 状态时触发

### prop bindChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindChar: Option <(EvChar) -> Unit >
```
字符输入

### prop bindChildActivate\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindChildActivate: Option <(EvCore) -> Unit >
```
如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发

### prop bindClear\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindClear: Option <(EvCore) -> Unit >
```
清除当前选择

### prop bindClipboardUpdate\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindClipboardUpdate: Option <(EvCore) -> Unit >
```
剪贴板的内容发生更改时触发

### prop bindCloss\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindCloss: Option <(EvCore) -> Unit >
```
获取字符串长度

### prop bindCommand\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindCommand: Option <(EvCore) -> Int64 >
```
命令触发

### prop bindCompacting\: Option \<\(EvCompacting\) \-\> Unit \>
```cj
mut prop bindCompacting: Option <(EvCompacting) -> Unit >
```
系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发

### prop bindCompareItem\: Option \<\(EvCompareItem\) \-\> EmCompare \>
```cj
mut prop bindCompareItem: Option <(EvCompareItem) -> EmCompare >
```
新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法

### prop bindContextMenu\: Option \<\(EvContextMenu\) \-\> Unit \>
```cj
mut prop bindContextMenu: Option <(EvContextMenu) -> Unit >
```
通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用

### prop bindCopyData\: Option \<\(EvCopyData\) \-\> Bool \>
```cj
mut prop bindCopyData: Option <(EvCopyData) -> Bool >
```
将数据从一个应用程序复制到另一个应用程序

### prop bindCopy\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindCopy: Option <(EvCore) -> Unit >
```
复制到剪贴板

### prop bindCreate\: Option \<\(EvCreate\) \-\> Bool \>
```cj
mut prop bindCreate: Option <(EvCreate) -> Bool >
```
窗口创建

### prop bindCtlColorBtn\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorBtn: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorDlg\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorDlg: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorEdit\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorEdit: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorListBox\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorListBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorMsgBox\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorMsgBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorScrollBar\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorScrollBar: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCtlColorStatic\: Option \<\(EvCtlColor\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindCtlColorStatic: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄

### prop bindCut\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindCut: Option <(EvCore) -> Unit >
```
剪切到剪贴板

### prop bindDeadChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindDeadChar: Option <(EvChar) -> Unit >
```
死键字符输入

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）</p>

### prop bindDeleteItem\: Option \<\(EvDeleteItem\) \-\> Bool \>
```cj
mut prop bindDeleteItem: Option <(EvDeleteItem) -> Bool >
```
框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁

### prop bindDestroyClipboard\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDestroyClipboard: Option <(EvCore) -> Unit >
```
当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者

### prop bindDestroy\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDestroy: Option <(EvCore) -> Unit >
```
窗口销毁

### prop bindDevModeChange\: Option \<\(EvDevModeChange\) \-\> Unit \>
```cj
mut prop bindDevModeChange: Option <(EvDevModeChange) -> Unit >
```
在用户更改设备模式设置时触发

### prop bindDeviceChange\: Option \<\(EvDeviceChange\) \-\> Bool \>
```cj
mut prop bindDeviceChange: Option <(EvDeviceChange) -> Bool >
```
通知应用程序设备或计算机的硬件配置发生更改

### prop bindDisplayChange\: Option \<\(EvDisplayChange\) \-\> Unit \>
```cj
mut prop bindDisplayChange: Option <(EvDisplayChange) -> Unit >
```
系统显示分辨率更改

### prop bindDpiChangedAfterParent\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDpiChangedAfterParent: Option <(EvCore) -> Unit >
```
DPI 已更改后所有子组件触发

### prop bindDpiChangedBeforeParent\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDpiChangedBeforeParent: Option <(EvCore) -> Unit >
```
DPI 已更改前所有子组件触发

### prop bindDpiChanged\: Option \<\(EvDpiChanged\) \-\> Unit \>
```cj
mut prop bindDpiChanged: Option <(EvDpiChanged) -> Unit >
```
DPI 已更改

### prop bindDrawClipboard\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDrawClipboard: Option <(EvCore) -> Unit >
```
当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口

### prop bindDrawItem\: Option \<\(EvDrawItem\) \-\> Bool \>
```cj
mut prop bindDrawItem: Option <(EvDrawItem) -> Bool >
```
当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口

### prop bindDropFiles\: Option \<\(EvDropFiles\) \-\> Unit \>
```cj
mut prop bindDropFiles: Option <(EvDropFiles) -> Unit >
```
当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发

### prop bindDwmColorizationColorChanged\: Option \<\(EvDwmColorizationColorChanged\) \-\> Unit \>
```cj
mut prop bindDwmColorizationColorChanged: Option <(EvDwmColorizationColorChanged) -> Unit >
```
通知所有顶级窗口着色颜色已更改

### prop bindDwmCompositionChanged\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDwmCompositionChanged: Option <(EvCore) -> Unit >
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发

### prop bindDwmNcRenderingChanged\: Option \<\(EvDwmNcRenderingChanged\) \-\> Unit \>
```cj
mut prop bindDwmNcRenderingChanged: Option <(EvDwmNcRenderingChanged) -> Unit >
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发（在非工作区呈现策略更改时发送）

### prop bindDwmSendIconicLivePreviewBitmap\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindDwmSendIconicLivePreviewBitmap: Option <(EvCore) -> Unit >
```
指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)

### prop bindDwmSendIconicThumbnail\: Option \<\(EvDwmSendIconicThumbnail\) \-\> Unit \>
```cj
mut prop bindDwmSendIconicThumbnail: Option <(EvDwmSendIconicThumbnail) -> Unit >
```
指示窗口提供一个静态位图，用作该窗口的缩略图表示形式

### prop bindDwmWindowMaximizedChange\: Option \<\(EvDwmWindowMaximizedChange\) \-\> Unit \>
```cj
mut prop bindDwmWindowMaximizedChange: Option <(EvDwmWindowMaximizedChange) -> Unit >
```
当桌面窗口管理器 (DWM) 组合窗口最大化时发送

### prop bindEnable\: Option \<\(EvEnable\) \-\> Unit \>
```cj
mut prop bindEnable: Option <(EvEnable) -> Unit >
```
窗口启用或禁用

### prop bindEndSession\: Option \<\(EvEndSession\) \-\> Unit \>
```cj
mut prop bindEndSession: Option <(EvEndSession) -> Unit >
```
系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束

### prop bindEnterIdle\: Option \<\(EvEnterIdle\) \-\> Unit \>
```cj
mut prop bindEnterIdle: Option <(EvEnterIdle) -> Unit >
```
对话框或消息框进入空闲状态

### prop bindEnterMenuLoop\: Option \<\(EvMenuLoop\) \-\> Unit \>
```cj
mut prop bindEnterMenuLoop: Option <(EvMenuLoop) -> Unit >
```
进入菜单模式循环后触发

### prop bindEnterSizeMove\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindEnterSizeMove: Option <(EvCore) -> Unit >
```
进入窗口移动或缩放周期

### prop bindExitMenuLoop\: Option \<\(EvMenuLoop\) \-\> Unit \>
```cj
mut prop bindExitMenuLoop: Option <(EvMenuLoop) -> Unit >
```
退出菜单模式循环后触发

### prop bindExitSizeMove\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindExitSizeMove: Option <(EvCore) -> Unit >
```
退出窗口移动或缩放周期

### prop bindFontChange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindFontChange: Option <(EvCore) -> Unit >
```
系统字体资源更改

### prop bindGestureNotify\: Option \<\(EvGestureNotify\) \-\> Unit \>
```cj
mut prop bindGestureNotify: Option <(EvGestureNotify) -> Unit >
```
本消息可设置手势配置

### prop bindGesture\: Option \<\(EvGesture\) \-\> Unit \>
```cj
mut prop bindGesture: Option <(EvGesture) -> Unit >
```
手势触发

### prop bindGetDlgCode\: Option \<\(EvGetDlgCode\) \-\> Int64 \>
```cj
mut prop bindGetDlgCode: Option <(EvGetDlgCode) -> Int64 >
```
针对控件进行调用，以便控件可以自己处理箭头键和 TAB 键输入

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>DLGC_BUTTON 0x2000 按钮。
DLGC_DEFPUSHBUTTON 0x0010 默认按下按钮。
DLGC_HASSETSEL 0x0008 EM_SETSEL 消息。
DLGC_RADIOBUTTON 0x0040 单选按钮。
DLGC_STATIC 0x0100 静态控件。
DLGC_UNDEFPUSHBUTTON 0x0020 非默认的按下按钮。
DLGC_WANTALLKEYS 0x0004 所有键盘输入。
DLGC_WANTARROWS 0x0001 方向键。
DLGC_WANTCHARS 0x0080 WM_CHAR 消息。
DLGC_WANTMESSAGE 0x0004 所有键盘输入 (应用程序将此消息在 MSG 结构中传递给控件) 。
DLGC_WANTTAB 0x0002</p>

### prop bindGetDpiScaledSize\: Option \<\(EvGetDpiScaledSize\) \-\> Bool \>
```cj
mut prop bindGetDpiScaledSize: Option <(EvGetDpiScaledSize) -> Bool >
```
操作系统告知窗口的大小将调整为默认值以外的其他尺寸

### prop bindGetFont\: Option \<\(EvCore\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindGetFont: Option <(EvCore) -> CPointer < Unit >>
```
获取控件在绘制文本时要使用的字体

### prop bindGetHotKey\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindGetHotKey: Option <(EvCore) -> Int64 >
```
发送确定与窗口关联的热键

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

### prop bindGetIcon\: Option \<\(EvGetIcon\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindGetIcon: Option <(EvGetIcon) -> CPointer < Unit >>
```
获取图标

### prop bindGetMinMaxInfo\: Option \<\(EvGetMinMaxInfo\) \-\> Unit \>
```cj
mut prop bindGetMinMaxInfo: Option <(EvGetMinMaxInfo) -> Unit >
```
当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小

### prop bindGetObject\: Option \<\(EvGetObject\) \-\> Int64 \>
```cj
mut prop bindGetObject: Option <(EvGetObject) -> Int64 >
```
请求获取对象

### prop bindGetText\: Option \<\(EvGetText\) \-\> Int64 \>
```cj
mut prop bindGetText: Option <(EvGetText) -> Int64 >
```
获取窗口指定长度字符串

### prop bindGetTextlength\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindGetTextlength: Option <(EvCore) -> Int64 >
```
获取字符串长度

### prop bindGetTitleBarInfoEx\: Option \<\(EvGetTitleBarInfoEx\) \-\> Unit \>
```cj
mut prop bindGetTitleBarInfoEx: Option <(EvGetTitleBarInfoEx) -> Unit >
```
发送请求扩展标题栏信息

### prop bindHScrollClipboard\: Option \<\(EvScrollClipboard\) \-\> Unit \>
```cj
mut prop bindHScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
剪贴板查看器水平滚动条事件

### prop bindHScroll\: Option \<\(EvScroll\) \-\> Unit \>
```cj
mut prop bindHScroll: Option <(EvScroll) -> Unit >
```
水平滚动条事件

### prop bindHelp\: Option \<\(EvHelp\) \-\> Unit \>
```cj
mut prop bindHelp: Option <(EvHelp) -> Unit >
```
用户按下 F1 打开帮助

### prop bindHotKey\: Option \<\(EvHotKey\) \-\> Unit \>
```cj
mut prop bindHotKey: Option <(EvHotKey) -> Unit >
```
当用户按下注册的热键时触发

### prop bindImeChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindImeChar: Option <(EvChar) -> Unit >
```
IME 字符输入

### prop bindImeCompositionFull\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindImeCompositionFull: Option <(EvCore) -> Unit >
```
当 IME 窗口找不到用于扩展合成窗口区域的空间时触发

### prop bindImeComposition\: Option \<\(EvImeComposition\) \-\> Unit \>
```cj
mut prop bindImeComposition: Option <(EvImeComposition) -> Unit >
```
当输入法因击键而更改组合状态时触发

### prop bindImeControl\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindImeControl: Option <(EvCore) -> Int64 >
```
指示 IME 窗口执行请求的命令

### prop bindImeEndComposition\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindImeEndComposition: Option <(EvCore) -> Unit >
```
在输入法生成组合字符串之后触发

### prop bindImeKeyDown\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindImeKeyDown: Option <(EvKey) -> Unit >
```
IME 键按下

### prop bindImeKeyUp\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindImeKeyUp: Option <(EvKey) -> Unit >
```
IME 键释放

### prop bindImeNotify\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindImeNotify: Option <(EvCore) -> Int64 >
```
通知其输入法窗口变动的消息

### prop bindImeRequest\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindImeRequest: Option <(EvCore) -> Int64 >
```
提供 IME 命令和请求信息

### prop bindImeSelect\: Option \<\(EvImeSelect\) \-\> Unit \>
```cj
mut prop bindImeSelect: Option <(EvImeSelect) -> Unit >
```
当操作系统即将更改当前 IME 时触发

### prop bindImeSetContext\: Option \<\(EvImeSetContext\) \-\> Int64 \>
```cj
mut prop bindImeSetContext: Option <(EvImeSetContext) -> Int64 >
```
激活窗口时发送到输入法应用程序

### prop bindImeStartComposition\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindImeStartComposition: Option <(EvCore) -> Unit >
```
在输入法生成组合字符串之前立即触发

### prop bindInitDialog\: Option \<\(EvInitDialog\) \-\> Bool \>
```cj
mut prop bindInitDialog: Option <(EvInitDialog) -> Bool >
```
初始化对话框触发

### prop bindInitMenuPopup\: Option \<\(EvInitMenuPopup\) \-\> Unit \>
```cj
mut prop bindInitMenuPopup: Option <(EvInitMenuPopup) -> Unit >
```
弹出菜单即将变为获得状态

### prop bindInitMenu\: Option \<\(EvInitMenu\) \-\> Unit \>
```cj
mut prop bindInitMenu: Option <(EvInitMenu) -> Unit >
```
当菜单即将变为活动状态时发送

### prop bindInputDeviceChange\: Option \<\(EvInputDeviceChange\) \-\> Unit \>
```cj
mut prop bindInputDeviceChange: Option <(EvInputDeviceChange) -> Unit >
```
注册接收原始输入的窗口会触发此方法

### prop bindInputLangChangeRequest\: Option \<\(EvInputLangChangeRequest\) \-\> Unit \>
```cj
mut prop bindInputLangChangeRequest: Option <(EvInputLangChangeRequest) -> Unit >
```
当用户选择新的输入语言时触发

### prop bindInputLangChange\: Option \<\(EvInputLangChange\) \-\> Unit \>
```cj
mut prop bindInputLangChange: Option <(EvInputLangChange) -> Unit >
```
更改应用程序的输入语言后触发

### prop bindInput\: Option \<\(EvInput\) \-\> Unit \>
```cj
mut prop bindInput: Option <(EvInput) -> Unit >
```
窗口正在获取原始输入

### prop bindKeyDown\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindKeyDown: Option <(EvKey) -> Unit >
```
键按下

### prop bindKeyUp\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindKeyUp: Option <(EvKey) -> Unit >
```
键释放

### prop bindKillFocus\: Option \<\(EvKillFocus\) \-\> Unit \>
```cj
mut prop bindKillFocus: Option <(EvKillFocus) -> Unit >
```
窗口失去焦点

### prop bindLButtonDblClk\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindLButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标左键

### prop bindLButtonDown\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindLButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标左键

### prop bindLButtonUp\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindLButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标左键

### prop bindMButtonDblClk\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindMButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标中键

### prop bindMButtonDown\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindMButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标中键

### prop bindMButtonUp\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindMButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标中键

### prop bindMDIActivate\: Option \<\(EvMDIHwnd\) \-\> Unit \>
```cj
mut prop bindMDIActivate: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口激活

### prop bindMDICascade\: Option \<\(EvMDIDistributed\) \-\> Bool \>
```cj
mut prop bindMDICascade: Option <(EvMDIDistributed) -> Bool >
```
MDI 子窗口层叠

### prop bindMDICreate\: Option \<\(EvMDICreate\) \-\> Bool \>
```cj
mut prop bindMDICreate: Option <(EvMDICreate) -> Bool >
```
MDI窗口创建

### prop bindMDIDestroy\: Option \<\(EvMDIHwnd\) \-\> Unit \>
```cj
mut prop bindMDIDestroy: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口销毁

### prop bindMDIGetActive\: Option \<\(EvCore\) \-\> RgfHwnd \>
```cj
mut prop bindMDIGetActive: Option <(EvCore) -> RgfHwnd >
```
检索活动 MDI 子窗口的句柄

### prop bindMDIIconArrange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindMDIIconArrange: Option <(EvCore) -> Unit >
```
MDI 客户端窗口排列所有最小化的 MDI 子窗口

### prop bindMDIMaximize\: Option \<\(EvMDIHwnd\) \-\> Unit \>
```cj
mut prop bindMDIMaximize: Option <(EvMDIHwnd) -> Unit >
```
MDI客户端窗口最大化 MDI 子窗口

### prop bindMDINext\: Option \<\(EvMDINext\) \-\> Unit \>
```cj
mut prop bindMDINext: Option <(EvMDINext) -> Unit >
```
MDI激活下一个或上一个子窗口

### prop bindMDIRefreshMenu\: Option \<\(EvCore\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindMDIRefreshMenu: Option <(EvCore) -> CPointer < Unit >>
```
刷新MDI框架窗口菜单

### prop bindMDIRestore\: Option \<\(EvMDIHwnd\) \-\> Unit \>
```cj
mut prop bindMDIRestore: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口恢复

### prop bindMDISetMenu\: Option \<\(EvMDISetMenu\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindMDISetMenu: Option <(EvMDISetMenu) -> CPointer < Unit >>
```
MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单

### prop bindMDITile\: Option \<\(EvMDIDistributed\) \-\> Bool \>
```cj
mut prop bindMDITile: Option <(EvMDIDistributed) -> Bool >
```
MDI 子窗口平铺

### prop bindMeasureItem\: Option \<\(EvMeasureItem\) \-\> Bool \>
```cj
mut prop bindMeasureItem: Option <(EvMeasureItem) -> Bool >
```
通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互

### prop bindMenuChar\: Option \<\(EvMenuChar\) \-\> EmMenuCharRet \>
```cj
mut prop bindMenuChar: Option <(EvMenuChar) -> EmMenuCharRet >
```
当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发

### prop bindMenuCommand\: Option \<\(EvMenuIdx\) \-\> Unit \>
```cj
mut prop bindMenuCommand: Option <(EvMenuIdx) -> Unit >
```
当用户从菜单进行选择时触发

### prop bindMenuDrag\: Option \<\(EvMenuIdx\) \-\> EmMenuDragRet \>
```cj
mut prop bindMenuDrag: Option <(EvMenuIdx) -> EmMenuDragRet >
```
当用户拖动菜单项时触发

### prop bindMenuGetObject\: Option \<\(EvMenuGetObject\) \-\> EmMenuGetObjectRet \>
```cj
mut prop bindMenuGetObject: Option <(EvMenuGetObject) -> EmMenuGetObjectRet >
```
当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发

### prop bindMenuRButtonUp\: Option \<\(EvMenuIdx\) \-\> Unit \>
```cj
mut prop bindMenuRButtonUp: Option <(EvMenuIdx) -> Unit >
```
菜单上释放鼠标右键

### prop bindMenuSelect\: Option \<\(EvMenuSelect\) \-\> Unit \>
```cj
mut prop bindMenuSelect: Option <(EvMenuSelect) -> Unit >
```
选择菜单

### prop bindMouseActivate\: Option \<\(EvMouseActivate\) \-\> EmMouseActivate \>
```cj
mut prop bindMouseActivate: Option <(EvMouseActivate) -> EmMouseActivate >
```
鼠标激活窗口

### prop bindMouseHWheel\: Option \<\(EvMouseWheel\) \-\> Unit \>
```cj
mut prop bindMouseHWheel: Option <(EvMouseWheel) -> Unit >
```
当鼠标水平滚轮倾斜或旋转时触发

### prop bindMouseHover\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindMouseHover: Option <(EvMouse) -> Unit >
```
当光标将鼠标悬停在窗口的工作区上时触发

### prop bindMouseLeave\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindMouseLeave: Option <(EvCore) -> Unit >
```
当光标离开指定注册的窗口工作区上时触发

### prop bindMouseMove\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindMouseMove: Option <(EvMouse) -> Unit >
```
客户区光标移动

### prop bindMouseWheel\: Option \<\(EvMouseWheel\) \-\> Unit \>
```cj
mut prop bindMouseWheel: Option <(EvMouseWheel) -> Unit >
```
当鼠标滚轮倾斜或旋转时触发

### prop bindMove\: Option \<\(EvMove\) \-\> Unit \>
```cj
mut prop bindMove: Option <(EvMove) -> Unit >
```
窗口移动

### prop bindMoving\: Option \<\(EvMoving\) \-\> Unit \>
```cj
mut prop bindMoving: Option <(EvMoving) -> Unit >
```
窗口正在移动中

### prop bindNCCreate\: Option \<\(EvCreate\) \-\> Bool \>
```cj
mut prop bindNCCreate: Option <(EvCreate) -> Bool >
```
窗口非客户区创建

### prop bindNCDestroy\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindNCDestroy: Option <(EvCore) -> Unit >
```
窗口非客户区销毁

### prop bindNcActivate\: Option \<\(EvNcActivate\) \-\> Bool \>
```cj
mut prop bindNcActivate: Option <(EvNcActivate) -> Bool >
```
非客户区激活

### prop bindNcHitTest\: Option \<\(EvNcHitTest\) \-\> EmHitTest \>
```cj
mut prop bindNcHitTest: Option <(EvNcHitTest) -> EmHitTest >
```
非客户区命中测试

### prop bindNcLButtonDblClk\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcLButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标左键

### prop bindNcLButtonDown\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcLButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标左键

### prop bindNcLButtonUp\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcLButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标左键

### prop bindNcMButtonDblClk\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcMButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标中键

### prop bindNcMButtonDown\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcMButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标中键

### prop bindNcMButtonUp\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcMButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标中键

### prop bindNcMouseHover\: Option \<\(EvNcMouseHit\) \-\> Unit \>
```cj
mut prop bindNcMouseHover: Option <(EvNcMouseHit) -> Unit >
```
当光标将鼠标悬停在窗口的非工作区上时触发

### prop bindNcMouseLeave\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindNcMouseLeave: Option <(EvCore) -> Unit >
```
当光标离开指定注册的窗口非工作区上时触发

### prop bindNcMouseMove\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcMouseMove: Option <(EvNcMouse) -> Unit >
```
非客户区光标移动

### prop bindNcPaint\: Option \<\(EvNcPaint\) \-\> Unit \>
```cj
mut prop bindNcPaint: Option <(EvNcPaint) -> Unit >
```
绘制非客户区

### prop bindNcPointerDown\: Option \<\(EvNcPointer\) \-\> Unit \>
```cj
mut prop bindNcPointerDown: Option <(EvNcPointer) -> Unit >
```
当指针在窗口的非工作区上触摸时触发

### prop bindNcPointerUp\: Option \<\(EvNcPointer\) \-\> Unit \>
```cj
mut prop bindNcPointerUp: Option <(EvNcPointer) -> Unit >
```
在窗口的非客户端区域上进行触摸的指针断开触摸时触发

### prop bindNcPointerUpdate\: Option \<\(EvNcPointer\) \-\> Unit \>
```cj
mut prop bindNcPointerUpdate: Option <(EvNcPointer) -> Unit >
```
当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发

### prop bindNcRButtonDblClk\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcRButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标右键

### prop bindNcRButtonDown\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcRButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标右键

### prop bindNcRButtonUp\: Option \<\(EvNcMouse\) \-\> Unit \>
```cj
mut prop bindNcRButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标右键

### prop bindNcXButtonDblClk\: Option \<\(EvNcXMouse\) \-\> Unit \>
```cj
mut prop bindNcXButtonDblClk: Option <(EvNcXMouse) -> Unit >
```
非客户区双击鼠标X键

### prop bindNcXButtonDown\: Option \<\(EvNcXMouse\) \-\> Unit \>
```cj
mut prop bindNcXButtonDown: Option <(EvNcXMouse) -> Unit >
```
非客户区按下鼠标X键

### prop bindNcXButtonUp\: Option \<\(EvNcXMouse\) \-\> Unit \>
```cj
mut prop bindNcXButtonUp: Option <(EvNcXMouse) -> Unit >
```
非客户区释放鼠标X键

### prop bindNextDlgCtl\: Option \<\(EvNextDlgCtl\) \-\> Unit \>
```cj
mut prop bindNextDlgCtl: Option <(EvNextDlgCtl) -> Unit >
```
发送到对话框过程，以将键盘焦点设置为对话框中的其他控件

### prop bindNextMenu\: Option \<\(EvNextMenu\) \-\> Unit \>
```cj
mut prop bindNextMenu: Option <(EvNextMenu) -> Unit >
```
使用向右键或向左键在菜单栏和系统菜单之间切换时触发

### prop bindNotifyFormat\: Option \<\(EvNotifyFormat\) \-\> EmNotifyRtv \>
```cj
mut prop bindNotifyFormat: Option <(EvNotifyFormat) -> EmNotifyRtv >
```
确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构

### prop bindNotify\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindNotify: Option <(EvCore) -> Int64 >
```
消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口

### prop bindPaintClipboard\: Option \<\(EvPaintClipboard\) \-\> Unit \>
```cj
mut prop bindPaintClipboard: Option <(EvPaintClipboard) -> Unit >
```
当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发

### prop bindPalletteChanged\: Option \<\(EvPallette\) \-\> Unit \>
```cj
mut prop bindPalletteChanged: Option <(EvPallette) -> Unit >
```
在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口

### prop bindPalletteIsChanging\: Option \<\(EvPallette\) \-\> Unit \>
```cj
mut prop bindPalletteIsChanging: Option <(EvPallette) -> Unit >
```
通知应用程序应用程序将实现其逻辑调色板

### prop bindParentNotify\: Option \<\(EvParentNotify\) \-\> Unit \>
```cj
mut prop bindParentNotify: Option <(EvParentNotify) -> Unit >
```
当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发

### prop bindPaste\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPaste: Option <(EvCore) -> Unit >
```
从剪贴板粘贴

### prop bindPointerActivate\: Option \<\(EvPointerActivate\) \-\> EmPointerActivate \>
```cj
mut prop bindPointerActivate: Option <(EvPointerActivate) -> EmPointerActivate >
```
当触摸点指针激活窗口时触发

### prop bindPointerCaptureChanged\: Option \<\(EvPointerCaptureChanged\) \-\> Unit \>
```cj
mut prop bindPointerCaptureChanged: Option <(EvPointerCaptureChanged) -> Unit >
```
当触摸点指针被窗口捕获时触发

### prop bindPointerDeviceChange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerDeviceChange: Option <(EvCore) -> Unit >
```
当附加了数字化器的监视器的设置发生更改时触发

### prop bindPointerDeviceInRange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerDeviceInRange: Option <(EvCore) -> Unit >
```
在输入数字化器的监视器的范围内检测到指针设备时触发

### prop bindPointerDeviceOutOfRange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerDeviceOutOfRange: Option <(EvCore) -> Unit >
```
当设备离开输入数字化器的监视器的范围时时触发

### prop bindPointerDown\: Option \<\(EvPointer\) \-\> Unit \>
```cj
mut prop bindPointerDown: Option <(EvPointer) -> Unit >
```
当指针在窗口的工作区上触摸时触发

### prop bindPointerEnter\: Option \<\(EvPointer\) \-\> Unit \>
```cj
mut prop bindPointerEnter: Option <(EvPointer) -> Unit >
```
当触摸点指针进入时触发

### prop bindPointerHWheel\: Option \<\(EvPointerWheel\) \-\> Unit \>
```cj
mut prop bindPointerHWheel: Option <(EvPointerWheel) -> Unit >
```
在水平滚轮旋转时，使用前台键盘焦点发布到窗口

### prop bindPointerHitTest\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerHitTest: Option <(EvCore) -> Unit >
```
首次检测到指针输入时发送到窗口

### prop bindPointerLeave\: Option \<\(EvPointer\) \-\> Unit \>
```cj
mut prop bindPointerLeave: Option <(EvPointer) -> Unit >
```
当触摸点指针离开时触发

### prop bindPointerRoutedAway\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerRoutedAway: Option <(EvCore) -> Unit >
```
当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发

### prop bindPointerRoutedReleased\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerRoutedReleased: Option <(EvCore) -> Unit >
```
在当前进程上收到 PointerUp 消息时，发送到所有进程

### prop bindPointerRoutedTo\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindPointerRoutedTo: Option <(EvCore) -> Unit >
```
在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程

### prop bindPointerUp\: Option \<\(EvPointer\) \-\> Unit \>
```cj
mut prop bindPointerUp: Option <(EvPointer) -> Unit >
```
在窗口的客户端区域上进行触摸的指针断开触摸时触发

### prop bindPointerUpdate\: Option \<\(EvPointer\) \-\> Unit \>
```cj
mut prop bindPointerUpdate: Option <(EvPointer) -> Unit >
```
当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发

### prop bindPointerWheel\: Option \<\(EvPointerWheel\) \-\> Unit \>
```cj
mut prop bindPointerWheel: Option <(EvPointerWheel) -> Unit >
```
旋转滚轮时，使用前台键盘焦点发布到窗口

### prop bindPowerBroadcast\: Option \<\(EvPowerBroadcast\) \-\> Unit \>
```cj
mut prop bindPowerBroadcast: Option <(EvPowerBroadcast) -> Unit >
```
通知应用程序发生了某个电源管理事件

### prop bindPrintClient\: Option \<\(EvPrint\) \-\> Unit \>
```cj
mut prop bindPrintClient: Option <(EvPrint) -> Unit >
```
请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中

### prop bindPrint\: Option \<\(EvPrint\) \-\> Unit \>
```cj
mut prop bindPrint: Option <(EvPrint) -> Unit >
```
请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身

### prop bindQueryDragIcon\: Option \<\(EvCore\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindQueryDragIcon: Option <(EvCore) -> CPointer < Unit >>
```
发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标
应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 
该光标或图标必须与显示驱动程序的分辨率兼容。 
如果应用程序返回 NULL，则系统将显示默认游标</p>

### prop bindQueryEndSession\: Option \<\(EvQueryEndSession\) \-\> Bool \>
```cj
mut prop bindQueryEndSession: Option <(EvQueryEndSession) -> Bool >
```
当用户选择结束会话或应用程序调用某个系统关闭函数时触发

### prop bindQueryNewPalette\: Option \<\(EvCore\) \-\> Bool \>
```cj
mut prop bindQueryNewPalette: Option <(EvCore) -> Bool >
```
窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板

### prop bindQueryOpen\: Option \<\(EvCore\) \-\> Bool \>
```cj
mut prop bindQueryOpen: Option <(EvCore) -> Bool >
```
当用户请求将窗口还原到其以前的大小和位置时，发送到图标

### prop bindQueryUIState\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindQueryUIState: Option <(EvCore) -> Int64 >
```
调用以检索窗口的用户界面 (UI) 状态

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>如果焦点指示器和键盘快捷键可见，则返回值为 0
UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。
UISF_HIDEACCEL 0x2 键盘加速键已隐藏。
UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。</p>

### prop bindQueueSync\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindQueueSync: Option <(EvCore) -> Unit >
```
由基于计算机的训练 (CBT) 应用程序发送触发

### prop bindRButtonDblClk\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindRButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标右键

### prop bindRButtonDown\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindRButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标右键

### prop bindRButtonUp\: Option \<\(EvMouse\) \-\> Unit \>
```cj
mut prop bindRButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标右键

### prop bindRenderAllFormats\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindRenderAllFormats: Option <(EvCore) -> Unit >
```
如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者

### prop bindRenderFormat\: Option \<\(EvRenderFormat\) \-\> Unit \>
```cj
mut prop bindRenderFormat: Option <(EvRenderFormat) -> Unit >
```
呈现剪贴板触发

### prop bindSetCursor\: Option \<\(EvSetCursor\) \-\> Unit \>
```cj
mut prop bindSetCursor: Option <(EvSetCursor) -> Unit >
```
未捕获鼠标输入并且鼠标光标在窗口内移动

### prop bindSetFocus\: Option \<\(EvSetFocus\) \-\> Unit \>
```cj
mut prop bindSetFocus: Option <(EvSetFocus) -> Unit >
```
窗口获得焦点

### prop bindSetFont\: Option \<\(EvSetFont\) \-\> Unit \>
```cj
mut prop bindSetFont: Option <(EvSetFont) -> Unit >
```
设置控件在绘制文本时要使用的字体

### prop bindSetHotKey\: Option \<\(EvSetHotKey\) \-\> Int64 \>
```cj
mut prop bindSetHotKey: Option <(EvSetHotKey) -> Int64 >
```
发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

### prop bindSetIcon\: Option \<\(EvSetIcon\) \-\> CPointer \< Unit \>\>
```cj
mut prop bindSetIcon: Option <(EvSetIcon) -> CPointer < Unit >>
```
设置新图标

### prop bindSetRedraw\: Option \<\(EvSetRedraw\) \-\> Unit \>
```cj
mut prop bindSetRedraw: Option <(EvSetRedraw) -> Unit >
```
窗口是否可重绘

### prop bindSetText\: Option \<\(EvSetText\) \-\> Bool \>
```cj
mut prop bindSetText: Option <(EvSetText) -> Bool >
```
窗口设置文本

### prop bindSettingChange\: Option \<\(EvSettingChange\) \-\> Unit \>
```cj
mut prop bindSettingChange: Option <(EvSettingChange) -> Unit >
```
系统在参数设置更改时触发

### prop bindShowWindow\: Option \<\(EvShow\) \-\> Unit \>
```cj
mut prop bindShowWindow: Option <(EvShow) -> Unit >
```
窗口显示或隐藏

### prop bindSizeClipboard\: Option \<\(EvSizeClipboard\) \-\> Unit \>
```cj
mut prop bindSizeClipboard: Option <(EvSizeClipboard) -> Unit >
```
剪贴板查看器尺寸更改

### prop bindSize\: Option \<\(EvSize\) \-\> Unit \>
```cj
mut prop bindSize: Option <(EvSize) -> Unit >
```
窗口尺寸调整

### prop bindSizing\: Option \<\(EvSizing\) \-\> Unit \>
```cj
mut prop bindSizing: Option <(EvSizing) -> Unit >
```
窗口正在调整尺寸中

### prop bindStyleChanged\: Option \<\(EvStyleChange\) \-\> Unit \>
```cj
mut prop bindStyleChanged: Option <(EvStyleChange) -> Unit >
```
窗口的一个或多个样式已更改时触发

### prop bindStyleChanging\: Option \<\(EvStyleChange\) \-\> Unit \>
```cj
mut prop bindStyleChanging: Option <(EvStyleChange) -> Unit >
```
将更改窗口的一个或多个样式时触发

### prop bindSyncPaint\: Option \<\(EvCore\) \-\> Int64 \>
```cj
mut prop bindSyncPaint: Option <(EvCore) -> Int64 >
```
用于同步绘制，同时避免链接独立的 GUI 线程

### prop bindSysChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindSysChar: Option <(EvChar) -> Unit >
```
系统字符输入

### prop bindSysColorChange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindSysColorChange: Option <(EvCore) -> Unit >
```
系统配色更改

### prop bindSysCommand\: Option \<\(EvSysCommand\) \-\> Int64 \>
```cj
mut prop bindSysCommand: Option <(EvSysCommand) -> Int64 >
```
系统命令触发

### prop bindSysDeadChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindSysDeadChar: Option <(EvChar) -> Unit >
```
系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）

### prop bindSysKeyDown\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindSysKeyDown: Option <(EvKey) -> Unit >
```
系统键按下（当用户释放按住 Alt 键时按下的键）

### prop bindSysKeyUp\: Option \<\(EvKey\) \-\> Unit \>
```cj
mut prop bindSysKeyUp: Option <(EvKey) -> Unit >
```
系统键释放（当用户释放按住 Alt 键时按下的键）

### prop bindTCard\: Option \<\(EvTCard\) \-\> Unit \>
```cj
mut prop bindTCard: Option <(EvTCard) -> Unit >
```
当用户单击可创作型按钮时触发

### prop bindThemeChanged\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindThemeChanged: Option <(EvCore) -> Unit >
```
在系统主题更改事件后触发

### prop bindTimeChange\: Option \<\(EvCore\) \-\> Unit \>
```cj
mut prop bindTimeChange: Option <(EvCore) -> Unit >
```
系统时间被更改

### prop bindTimer\: Option \<\(EvTimer\) \-\> Unit \>
```cj
mut prop bindTimer: Option <(EvTimer) -> Unit >
```
时钟事件

### prop bindTouchHitTesting\: Option \<\(EvTouchHitTesting\) \-\> Int64 \>
```cj
mut prop bindTouchHitTesting: Option <(EvTouchHitTesting) -> Int64 >
```
向下发送到触摸的窗口，以确定最有可能的触摸目标

### prop bindTouch\: Option \<\(EvTouch\) \-\> Unit \>
```cj
mut prop bindTouch: Option <(EvTouch) -> Unit >
```
触屏事件

### prop bindUnDo\: Option \<\(EvCore\) \-\> Bool \>
```cj
mut prop bindUnDo: Option <(EvCore) -> Bool >
```
撤销编辑控件的上一次操作

### prop bindUnInitMenuPopup\: Option \<\(EvUnInitMenuPopup\) \-\> Unit \>
```cj
mut prop bindUnInitMenuPopup: Option <(EvUnInitMenuPopup) -> Unit >
```
在下拉菜单或子菜单已销毁时触发

### prop bindUniChar\: Option \<\(EvChar\) \-\> Unit \>
```cj
mut prop bindUniChar: Option <(EvChar) -> Unit >
```
Unicode字符输入 UTF-32

### prop bindUpdateUIState\: Option \<\(EvUIState\) \-\> Unit \>
```cj
mut prop bindUpdateUIState: Option <(EvUIState) -> Unit >
```
调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态

### prop bindVKeyToItem\: Option \<\(EvVKeyToItem\) \-\> Int64 \>
```cj
mut prop bindVKeyToItem: Option <(EvVKeyToItem) -> Int64 >
```
列表框发送给其所有者，以响应 KeyDown 事件

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。
返回值 -1 表示列表框应执行默认操作来响应击键。
不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作</p>

### prop bindVScrollClipboard\: Option \<\(EvScrollClipboard\) \-\> Unit \>
```cj
mut prop bindVScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
剪贴板查看器垂直滚动条事件

### prop bindVScroll\: Option \<\(EvScroll\) \-\> Unit \>
```cj
mut prop bindVScroll: Option <(EvScroll) -> Unit >
```
垂直滚动条事件

### prop bindWindowPosChanged\: Option \<\(EvWindowPosChange\) \-\> Unit \>
```cj
mut prop bindWindowPosChanged: Option <(EvWindowPosChange) -> Unit >
```
更改大小、位置或 Z 顺序时触发

### prop bindWindowPosChanging\: Option \<\(EvWindowPosChange\) \-\> Unit \>
```cj
mut prop bindWindowPosChanging: Option <(EvWindowPosChange) -> Unit >
```
即将更改大小、位置或 Z 顺序时触发

### prop bindWtsSessionChange\: Option \<\(EvWtsSessionChange\) \-\> Unit \>
```cj
mut prop bindWtsSessionChange: Option <(EvWtsSessionChange) -> Unit >
```
通知应用程序会话状态的更改

### prop bindXButtonDblClk\: Option \<\(EvXMouse\) \-\> Unit \>
```cj
mut prop bindXButtonDblClk: Option <(EvXMouse) -> Unit >
```
客户区双击鼠标X键

### prop bindXButtonDown\: Option \<\(EvXMouse\) \-\> Unit \>
```cj
mut prop bindXButtonDown: Option <(EvXMouse) -> Unit >
```
客户区按下鼠标X键

### prop bindXButtonUp\: Option \<\(EvXMouse\) \-\> Unit \>
```cj
mut prop bindXButtonUp: Option <(EvXMouse) -> Unit >
```
客户区释放鼠标X键

