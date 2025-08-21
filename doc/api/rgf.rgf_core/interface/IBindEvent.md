# 接口

<h2 id="interface-ibindevent">interface IBindEvent</h2>

```cj
public interface IBindEvent
```


接口分发函数调用示例：
```cj
public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
if(let Some(retv) <- callListen(hwnd,uMsg,wParam,lParam)){
return retv
}else{
return super.wndProc(hwnd,uMsg,wParam,lParam)
}
}
<h3 id="func-callbindrgfhwnduint32uint64int64">func callBind(RgfHwnd,UInt32,UInt64,Int64)</h3>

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

<h3 id="prop-bindactivate-option-evactivate---unit-">prop bindActivate: Option <(EvActivate) -> Unit ></h3>

```cj
mut prop bindActivate: Option <(EvActivate) -> Unit >
```
窗口激活
<h3 id="prop-bindactivateapp-option-evactivateapp---unit-">prop bindActivateApp: Option <(EvActivateApp) -> Unit ></h3>

```cj
mut prop bindActivateApp: Option <(EvActivateApp) -> Unit >
```
激活应用状态更改
<h3 id="prop-bindappcommand-option-evappcommand---unit-">prop bindAppCommand: Option <(EvAppCommand) -> Unit ></h3>

```cj
mut prop bindAppCommand: Option <(EvAppCommand) -> Unit >
```
通知窗口用户生成应用程序命令事件
<h3 id="prop-bindaskcbformatname-option-evaskcbformatname---unit-">prop bindAskCbFormatName: Option <(EvAskCbFormatName) -> Unit ></h3>

```cj
mut prop bindAskCbFormatName: Option <(EvAskCbFormatName) -> Unit >
```
剪贴板查看器窗口发送给剪贴板所有者
<h3 id="prop-bindcalcsize-option-evcalcsize---int64-">prop bindCalcSize: Option <(EvCalcSize) -> Int64 ></h3>

```cj
mut prop bindCalcSize: Option <(EvCalcSize) -> Int64 >
```
在必须计算窗口工作区的大小和位置时触发
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
当 e.calcValidRects 为 true 时，需要返回以下值之一或组合
WVR_ALIGNTOP 0x0010 指定保留窗口的工作区，并与窗口新位置的顶部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
WVR_ALIGNRIGHT 0x0080 指定保留窗口的工作区，并与窗口新位置的右侧对齐。 例如，若要将工作区与右下角对齐，请返回 WVR_ALIGNRIGHT 和WVR_ALIGNBOTTOM值。
WVR_ALIGNLEFT 0x0020 指定保留窗口的工作区，并与窗口新位置的左侧对齐。 例如，若要将工作区与左下角对齐，请返回 WVR_ALIGNLEFT 和 WVR_ALIGNBOTTOM 值。
WVR_ALIGNBOTTOM 0x0040 指定保留窗口的工作区，并与窗口新位置的底部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
WVR_HREDRAW 0x0100 与除 WVR_VALIDRECTS以外的任何其他值结合使用，如果客户端矩形水平更改大小，则窗口将完全重新绘制。 此值类似于 CS_HREDRAW 类样式
WVR_VREDRAW 0x0200 如果客户端矩形垂直更改大小，则与其他任何值（ WVR_VALIDRECTS除外）结合使用会导致完全重绘窗口。 此值类似于 CS_VREDRAW 类样式
WVR_REDRAW 0x0300 此值会导致重新绘制整个窗口。 它是 WVR_HREDRAW 和 WVR_VREDRAW 值的组合。
WVR_VALIDRECTS 0x0400 此值指示从WM_NCCALCSIZE返回时，由NCCALCSIZE_PARAMS结构的rgrc[1] 和 rgrc[2] 成员指定的矩形分别包含有效的目标矩形和源区域矩形。 系统将合并这些矩形，以计算要保留的窗口面积。 系统会复制源矩形内窗口图像的任何部分，并将图像剪辑到目标矩形。 这两个矩形都采用父相对坐标或屏幕相对坐标。 此标志不能与任何其他标志组合使用。
此返回值允许应用程序实现更详细的工作区保留策略，例如居中或保留工作区的子集。</p>

<h3 id="prop-bindcancelmode-option-evcore---unit-">prop bindCancelMode: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindCancelMode: Option <(EvCore) -> Unit >
```
取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发
<h3 id="prop-bindcapturechanged-option-evcapturechanged---unit-">prop bindCaptureChanged: Option <(EvCaptureChanged) -> Unit ></h3>

```cj
mut prop bindCaptureChanged: Option <(EvCaptureChanged) -> Unit >
```
丢失鼠标捕获时触发
<h3 id="prop-bindchangecbchain-option-evchangecbchain---unit-">prop bindChangeCbChain: Option <(EvChangeCbChain) -> Unit ></h3>

```cj
mut prop bindChangeCbChain: Option <(EvChangeCbChain) -> Unit >
```
从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口
<h3 id="prop-bindchangeuistate-option-evuistate---unit-">prop bindChangeUIState: Option <(EvUIState) -> Unit ></h3>

```cj
mut prop bindChangeUIState: Option <(EvUIState) -> Unit >
```
在应更改用户界面 (UI) 状态时触发
<h3 id="prop-bindchar-option-evchar---unit-">prop bindChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindChar: Option <(EvChar) -> Unit >
```
字符输入
<h3 id="prop-bindchildactivate-option-evcore---unit-">prop bindChildActivate: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindChildActivate: Option <(EvCore) -> Unit >
```
如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发
<h3 id="prop-bindclear-option-evcore---unit-">prop bindClear: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindClear: Option <(EvCore) -> Unit >
```
清除当前选择
<h3 id="prop-bindclipboardupdate-option-evcore---unit-">prop bindClipboardUpdate: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindClipboardUpdate: Option <(EvCore) -> Unit >
```
剪贴板的内容发生更改时触发
<h3 id="prop-bindcloss-option-evcore---unit-">prop bindCloss: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindCloss: Option <(EvCore) -> Unit >
```
获取字符串长度
<h3 id="prop-bindcommand-option-evcore---int64-">prop bindCommand: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindCommand: Option <(EvCore) -> Int64 >
```
命令触发
<h3 id="prop-bindcompacting-option-evcompacting---unit-">prop bindCompacting: Option <(EvCompacting) -> Unit ></h3>

```cj
mut prop bindCompacting: Option <(EvCompacting) -> Unit >
```
系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发
<h3 id="prop-bindcompareitem-option-evcompareitem---emcompare-">prop bindCompareItem: Option <(EvCompareItem) -> EmCompare ></h3>

```cj
mut prop bindCompareItem: Option <(EvCompareItem) -> EmCompare >
```
新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法
<h3 id="prop-bindcontextmenu-option-evcontextmenu---unit-">prop bindContextMenu: Option <(EvContextMenu) -> Unit ></h3>

```cj
mut prop bindContextMenu: Option <(EvContextMenu) -> Unit >
```
通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用
<h3 id="prop-bindcopy-option-evcore---unit-">prop bindCopy: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindCopy: Option <(EvCore) -> Unit >
```
复制到剪贴板
<h3 id="prop-bindcopydata-option-evcopydata---bool-">prop bindCopyData: Option <(EvCopyData) -> Bool ></h3>

```cj
mut prop bindCopyData: Option <(EvCopyData) -> Bool >
```
将数据从一个应用程序复制到另一个应用程序
<h3 id="prop-bindcreate-option-evcreate---bool-">prop bindCreate: Option <(EvCreate) -> Bool ></h3>

```cj
mut prop bindCreate: Option <(EvCreate) -> Bool >
```
窗口创建
<h3 id="prop-bindctlcolorbtn-option-evctlcolor---cpointer-unit-">prop bindCtlColorBtn: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorBtn: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcolordlg-option-evctlcolor---cpointer-unit-">prop bindCtlColorDlg: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorDlg: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcoloredit-option-evctlcolor---cpointer-unit-">prop bindCtlColorEdit: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorEdit: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcolorlistbox-option-evctlcolor---cpointer-unit-">prop bindCtlColorListBox: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorListBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcolormsgbox-option-evctlcolor---cpointer-unit-">prop bindCtlColorMsgBox: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorMsgBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcolorscrollbar-option-evctlcolor---cpointer-unit-">prop bindCtlColorScrollBar: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorScrollBar: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindctlcolorstatic-option-evctlcolor---cpointer-unit-">prop bindCtlColorStatic: Option <(EvCtlColor) -> CPointer < Unit >></h3>

```cj
mut prop bindCtlColorStatic: Option <(EvCtlColor) -> CPointer < Unit >>
```
在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄
<h3 id="prop-bindcut-option-evcore---unit-">prop bindCut: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindCut: Option <(EvCore) -> Unit >
```
剪切到剪贴板
<h3 id="prop-binddeadchar-option-evchar---unit-">prop bindDeadChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindDeadChar: Option <(EvChar) -> Unit >
```
死键字符输入
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）</p>

<h3 id="prop-binddeleteitem-option-evdeleteitem---bool-">prop bindDeleteItem: Option <(EvDeleteItem) -> Bool ></h3>

```cj
mut prop bindDeleteItem: Option <(EvDeleteItem) -> Bool >
```
框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁
<h3 id="prop-binddestroy-option-evcore---unit-">prop bindDestroy: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDestroy: Option <(EvCore) -> Unit >
```
窗口销毁
<h3 id="prop-binddestroyclipboard-option-evcore---unit-">prop bindDestroyClipboard: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDestroyClipboard: Option <(EvCore) -> Unit >
```
当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者
<h3 id="prop-binddevmodechange-option-evdevmodechange---unit-">prop bindDevModeChange: Option <(EvDevModeChange) -> Unit ></h3>

```cj
mut prop bindDevModeChange: Option <(EvDevModeChange) -> Unit >
```
在用户更改设备模式设置时触发
<h3 id="prop-binddevicechange-option-evdevicechange---bool-">prop bindDeviceChange: Option <(EvDeviceChange) -> Bool ></h3>

```cj
mut prop bindDeviceChange: Option <(EvDeviceChange) -> Bool >
```
通知应用程序设备或计算机的硬件配置发生更改
<h3 id="prop-binddisplaychange-option-evdisplaychange---unit-">prop bindDisplayChange: Option <(EvDisplayChange) -> Unit ></h3>

```cj
mut prop bindDisplayChange: Option <(EvDisplayChange) -> Unit >
```
系统显示分辨率更改
<h3 id="prop-binddpichanged-option-evdpichanged---unit-">prop bindDpiChanged: Option <(EvDpiChanged) -> Unit ></h3>

```cj
mut prop bindDpiChanged: Option <(EvDpiChanged) -> Unit >
```
DPI 已更改
<h3 id="prop-binddpichangedafterparent-option-evcore---unit-">prop bindDpiChangedAfterParent: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDpiChangedAfterParent: Option <(EvCore) -> Unit >
```
DPI 已更改后所有子组件触发
<h3 id="prop-binddpichangedbeforeparent-option-evcore---unit-">prop bindDpiChangedBeforeParent: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDpiChangedBeforeParent: Option <(EvCore) -> Unit >
```
DPI 已更改前所有子组件触发
<h3 id="prop-binddrawclipboard-option-evcore---unit-">prop bindDrawClipboard: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDrawClipboard: Option <(EvCore) -> Unit >
```
当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口
<h3 id="prop-binddrawitem-option-evdrawitem---bool-">prop bindDrawItem: Option <(EvDrawItem) -> Bool ></h3>

```cj
mut prop bindDrawItem: Option <(EvDrawItem) -> Bool >
```
当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口
<h3 id="prop-binddropfiles-option-evdropfiles---unit-">prop bindDropFiles: Option <(EvDropFiles) -> Unit ></h3>

```cj
mut prop bindDropFiles: Option <(EvDropFiles) -> Unit >
```
当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发
<h3 id="prop-binddwmcolorizationcolorchanged-option-evdwmcolorizationcolorchanged---unit-">prop bindDwmColorizationColorChanged: Option <(EvDwmColorizationColorChanged) -> Unit ></h3>

```cj
mut prop bindDwmColorizationColorChanged: Option <(EvDwmColorizationColorChanged) -> Unit >
```
通知所有顶级窗口着色颜色已更改
<h3 id="prop-binddwmcompositionchanged-option-evcore---unit-">prop bindDwmCompositionChanged: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDwmCompositionChanged: Option <(EvCore) -> Unit >
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发
<h3 id="prop-binddwmncrenderingchanged-option-evdwmncrenderingchanged---unit-">prop bindDwmNcRenderingChanged: Option <(EvDwmNcRenderingChanged) -> Unit ></h3>

```cj
mut prop bindDwmNcRenderingChanged: Option <(EvDwmNcRenderingChanged) -> Unit >
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发（在非工作区呈现策略更改时发送）
<h3 id="prop-binddwmsendiconiclivepreviewbitmap-option-evcore---unit-">prop bindDwmSendIconicLivePreviewBitmap: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindDwmSendIconicLivePreviewBitmap: Option <(EvCore) -> Unit >
```
指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)
<h3 id="prop-binddwmsendiconicthumbnail-option-evdwmsendiconicthumbnail---unit-">prop bindDwmSendIconicThumbnail: Option <(EvDwmSendIconicThumbnail) -> Unit ></h3>

```cj
mut prop bindDwmSendIconicThumbnail: Option <(EvDwmSendIconicThumbnail) -> Unit >
```
指示窗口提供一个静态位图，用作该窗口的缩略图表示形式
<h3 id="prop-binddwmwindowmaximizedchange-option-evdwmwindowmaximizedchange---unit-">prop bindDwmWindowMaximizedChange: Option <(EvDwmWindowMaximizedChange) -> Unit ></h3>

```cj
mut prop bindDwmWindowMaximizedChange: Option <(EvDwmWindowMaximizedChange) -> Unit >
```
当桌面窗口管理器 (DWM) 组合窗口最大化时发送
<h3 id="prop-bindenable-option-evenable---unit-">prop bindEnable: Option <(EvEnable) -> Unit ></h3>

```cj
mut prop bindEnable: Option <(EvEnable) -> Unit >
```
窗口启用或禁用
<h3 id="prop-bindendsession-option-evendsession---unit-">prop bindEndSession: Option <(EvEndSession) -> Unit ></h3>

```cj
mut prop bindEndSession: Option <(EvEndSession) -> Unit >
```
系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束
<h3 id="prop-bindenteridle-option-eventeridle---unit-">prop bindEnterIdle: Option <(EvEnterIdle) -> Unit ></h3>

```cj
mut prop bindEnterIdle: Option <(EvEnterIdle) -> Unit >
```
对话框或消息框进入空闲状态
<h3 id="prop-bindentermenuloop-option-evmenuloop---unit-">prop bindEnterMenuLoop: Option <(EvMenuLoop) -> Unit ></h3>

```cj
mut prop bindEnterMenuLoop: Option <(EvMenuLoop) -> Unit >
```
进入菜单模式循环后触发
<h3 id="prop-bindentersizemove-option-evcore---unit-">prop bindEnterSizeMove: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindEnterSizeMove: Option <(EvCore) -> Unit >
```
进入窗口移动或缩放周期
<h3 id="prop-bindexitmenuloop-option-evmenuloop---unit-">prop bindExitMenuLoop: Option <(EvMenuLoop) -> Unit ></h3>

```cj
mut prop bindExitMenuLoop: Option <(EvMenuLoop) -> Unit >
```
退出菜单模式循环后触发
<h3 id="prop-bindexitsizemove-option-evcore---unit-">prop bindExitSizeMove: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindExitSizeMove: Option <(EvCore) -> Unit >
```
退出窗口移动或缩放周期
<h3 id="prop-bindfontchange-option-evcore---unit-">prop bindFontChange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindFontChange: Option <(EvCore) -> Unit >
```
系统字体资源更改
<h3 id="prop-bindgesture-option-evgesture---unit-">prop bindGesture: Option <(EvGesture) -> Unit ></h3>

```cj
mut prop bindGesture: Option <(EvGesture) -> Unit >
```
手势触发
<h3 id="prop-bindgesturenotify-option-evgesturenotify---unit-">prop bindGestureNotify: Option <(EvGestureNotify) -> Unit ></h3>

```cj
mut prop bindGestureNotify: Option <(EvGestureNotify) -> Unit >
```
本消息可设置手势配置
<h3 id="prop-bindgetdlgcode-option-evgetdlgcode---int64-">prop bindGetDlgCode: Option <(EvGetDlgCode) -> Int64 ></h3>

```cj
mut prop bindGetDlgCode: Option <(EvGetDlgCode) -> Int64 >
```
针对控件进行调用，以便控件可以自己处理箭头键和 TAB 键输入
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
DLGC_BUTTON 0x2000 按钮。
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

<h3 id="prop-bindgetdpiscaledsize-option-evgetdpiscaledsize---bool-">prop bindGetDpiScaledSize: Option <(EvGetDpiScaledSize) -> Bool ></h3>

```cj
mut prop bindGetDpiScaledSize: Option <(EvGetDpiScaledSize) -> Bool >
```
操作系统告知窗口的大小将调整为默认值以外的其他尺寸
<h3 id="prop-bindgetfont-option-evcore---cpointer-unit-">prop bindGetFont: Option <(EvCore) -> CPointer < Unit >></h3>

```cj
mut prop bindGetFont: Option <(EvCore) -> CPointer < Unit >>
```
获取控件在绘制文本时要使用的字体
<h3 id="prop-bindgethotkey-option-evcore---int64-">prop bindGetHotKey: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindGetHotKey: Option <(EvCore) -> Int64 >
```
发送确定与窗口关联的热键
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

<h3 id="prop-bindgeticon-option-evgeticon---cpointer-unit-">prop bindGetIcon: Option <(EvGetIcon) -> CPointer < Unit >></h3>

```cj
mut prop bindGetIcon: Option <(EvGetIcon) -> CPointer < Unit >>
```
获取图标
<h3 id="prop-bindgetminmaxinfo-option-evgetminmaxinfo---unit-">prop bindGetMinMaxInfo: Option <(EvGetMinMaxInfo) -> Unit ></h3>

```cj
mut prop bindGetMinMaxInfo: Option <(EvGetMinMaxInfo) -> Unit >
```
当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小
<h3 id="prop-bindgetobject-option-evgetobject---int64-">prop bindGetObject: Option <(EvGetObject) -> Int64 ></h3>

```cj
mut prop bindGetObject: Option <(EvGetObject) -> Int64 >
```
请求获取对象
<h3 id="prop-bindgettext-option-evgettext---int64-">prop bindGetText: Option <(EvGetText) -> Int64 ></h3>

```cj
mut prop bindGetText: Option <(EvGetText) -> Int64 >
```
获取窗口指定长度字符串
<h3 id="prop-bindgettextlength-option-evcore---int64-">prop bindGetTextlength: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindGetTextlength: Option <(EvCore) -> Int64 >
```
获取字符串长度
<h3 id="prop-bindgettitlebarinfoex-option-evgettitlebarinfoex---unit-">prop bindGetTitleBarInfoEx: Option <(EvGetTitleBarInfoEx) -> Unit ></h3>

```cj
mut prop bindGetTitleBarInfoEx: Option <(EvGetTitleBarInfoEx) -> Unit >
```
发送请求扩展标题栏信息
<h3 id="prop-bindhscroll-option-evscroll---unit-">prop bindHScroll: Option <(EvScroll) -> Unit ></h3>

```cj
mut prop bindHScroll: Option <(EvScroll) -> Unit >
```
水平滚动条事件
<h3 id="prop-bindhscrollclipboard-option-evscrollclipboard---unit-">prop bindHScrollClipboard: Option <(EvScrollClipboard) -> Unit ></h3>

```cj
mut prop bindHScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
剪贴板查看器水平滚动条事件
<h3 id="prop-bindhelp-option-evhelp---unit-">prop bindHelp: Option <(EvHelp) -> Unit ></h3>

```cj
mut prop bindHelp: Option <(EvHelp) -> Unit >
```
用户按下 F1 打开帮助
<h3 id="prop-bindhotkey-option-evhotkey---unit-">prop bindHotKey: Option <(EvHotKey) -> Unit ></h3>

```cj
mut prop bindHotKey: Option <(EvHotKey) -> Unit >
```
当用户按下注册的热键时触发
<h3 id="prop-bindimechar-option-evchar---unit-">prop bindImeChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindImeChar: Option <(EvChar) -> Unit >
```
IME 字符输入
<h3 id="prop-bindimecomposition-option-evimecomposition---unit-">prop bindImeComposition: Option <(EvImeComposition) -> Unit ></h3>

```cj
mut prop bindImeComposition: Option <(EvImeComposition) -> Unit >
```
当输入法因击键而更改组合状态时触发
<h3 id="prop-bindimecompositionfull-option-evcore---unit-">prop bindImeCompositionFull: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindImeCompositionFull: Option <(EvCore) -> Unit >
```
当 IME 窗口找不到用于扩展合成窗口区域的空间时触发
<h3 id="prop-bindimecontrol-option-evcore---int64-">prop bindImeControl: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindImeControl: Option <(EvCore) -> Int64 >
```
指示 IME 窗口执行请求的命令
<h3 id="prop-bindimeendcomposition-option-evcore---unit-">prop bindImeEndComposition: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindImeEndComposition: Option <(EvCore) -> Unit >
```
在输入法生成组合字符串之后触发
<h3 id="prop-bindimekeydown-option-evkey---unit-">prop bindImeKeyDown: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindImeKeyDown: Option <(EvKey) -> Unit >
```
IME 键按下
<h3 id="prop-bindimekeyup-option-evkey---unit-">prop bindImeKeyUp: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindImeKeyUp: Option <(EvKey) -> Unit >
```
IME 键释放
<h3 id="prop-bindimenotify-option-evcore---int64-">prop bindImeNotify: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindImeNotify: Option <(EvCore) -> Int64 >
```
通知其输入法窗口变动的消息
<h3 id="prop-bindimerequest-option-evcore---int64-">prop bindImeRequest: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindImeRequest: Option <(EvCore) -> Int64 >
```
提供 IME 命令和请求信息
<h3 id="prop-bindimeselect-option-evimeselect---unit-">prop bindImeSelect: Option <(EvImeSelect) -> Unit ></h3>

```cj
mut prop bindImeSelect: Option <(EvImeSelect) -> Unit >
```
当操作系统即将更改当前 IME 时触发
<h3 id="prop-bindimesetcontext-option-evimesetcontext---int64-">prop bindImeSetContext: Option <(EvImeSetContext) -> Int64 ></h3>

```cj
mut prop bindImeSetContext: Option <(EvImeSetContext) -> Int64 >
```
激活窗口时发送到输入法应用程序
<h3 id="prop-bindimestartcomposition-option-evcore---unit-">prop bindImeStartComposition: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindImeStartComposition: Option <(EvCore) -> Unit >
```
在输入法生成组合字符串之前立即触发
<h3 id="prop-bindinitdialog-option-evinitdialog---bool-">prop bindInitDialog: Option <(EvInitDialog) -> Bool ></h3>

```cj
mut prop bindInitDialog: Option <(EvInitDialog) -> Bool >
```
初始化对话框触发
<h3 id="prop-bindinitmenu-option-evinitmenu---unit-">prop bindInitMenu: Option <(EvInitMenu) -> Unit ></h3>

```cj
mut prop bindInitMenu: Option <(EvInitMenu) -> Unit >
```
当菜单即将变为活动状态时发送
<h3 id="prop-bindinitmenupopup-option-evinitmenupopup---unit-">prop bindInitMenuPopup: Option <(EvInitMenuPopup) -> Unit ></h3>

```cj
mut prop bindInitMenuPopup: Option <(EvInitMenuPopup) -> Unit >
```
弹出菜单即将变为获得状态
<h3 id="prop-bindinput-option-evinput---unit-">prop bindInput: Option <(EvInput) -> Unit ></h3>

```cj
mut prop bindInput: Option <(EvInput) -> Unit >
```
窗口正在获取原始输入
<h3 id="prop-bindinputdevicechange-option-evinputdevicechange---unit-">prop bindInputDeviceChange: Option <(EvInputDeviceChange) -> Unit ></h3>

```cj
mut prop bindInputDeviceChange: Option <(EvInputDeviceChange) -> Unit >
```
注册接收原始输入的窗口会触发此方法
<h3 id="prop-bindinputlangchange-option-evinputlangchange---unit-">prop bindInputLangChange: Option <(EvInputLangChange) -> Unit ></h3>

```cj
mut prop bindInputLangChange: Option <(EvInputLangChange) -> Unit >
```
更改应用程序的输入语言后触发
<h3 id="prop-bindinputlangchangerequest-option-evinputlangchangerequest---unit-">prop bindInputLangChangeRequest: Option <(EvInputLangChangeRequest) -> Unit ></h3>

```cj
mut prop bindInputLangChangeRequest: Option <(EvInputLangChangeRequest) -> Unit >
```
当用户选择新的输入语言时触发
<h3 id="prop-bindkeydown-option-evkey---unit-">prop bindKeyDown: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindKeyDown: Option <(EvKey) -> Unit >
```
键按下
<h3 id="prop-bindkeyup-option-evkey---unit-">prop bindKeyUp: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindKeyUp: Option <(EvKey) -> Unit >
```
键释放
<h3 id="prop-bindkillfocus-option-evkillfocus---unit-">prop bindKillFocus: Option <(EvKillFocus) -> Unit ></h3>

```cj
mut prop bindKillFocus: Option <(EvKillFocus) -> Unit >
```
窗口失去焦点
<h3 id="prop-bindlbuttondblclk-option-evmouse---unit-">prop bindLButtonDblClk: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindLButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标左键
<h3 id="prop-bindlbuttondown-option-evmouse---unit-">prop bindLButtonDown: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindLButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标左键
<h3 id="prop-bindlbuttonup-option-evmouse---unit-">prop bindLButtonUp: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindLButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标左键
<h3 id="prop-bindmbuttondblclk-option-evmouse---unit-">prop bindMButtonDblClk: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindMButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标中键
<h3 id="prop-bindmbuttondown-option-evmouse---unit-">prop bindMButtonDown: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindMButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标中键
<h3 id="prop-bindmbuttonup-option-evmouse---unit-">prop bindMButtonUp: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindMButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标中键
<h3 id="prop-bindmdiactivate-option-evmdihwnd---unit-">prop bindMDIActivate: Option <(EvMDIHwnd) -> Unit ></h3>

```cj
mut prop bindMDIActivate: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口激活
<h3 id="prop-bindmdicascade-option-evmdidistributed---bool-">prop bindMDICascade: Option <(EvMDIDistributed) -> Bool ></h3>

```cj
mut prop bindMDICascade: Option <(EvMDIDistributed) -> Bool >
```
MDI 子窗口层叠
<h3 id="prop-bindmdicreate-option-evmdicreate---bool-">prop bindMDICreate: Option <(EvMDICreate) -> Bool ></h3>

```cj
mut prop bindMDICreate: Option <(EvMDICreate) -> Bool >
```
MDI窗口创建
<h3 id="prop-bindmdidestroy-option-evmdihwnd---unit-">prop bindMDIDestroy: Option <(EvMDIHwnd) -> Unit ></h3>

```cj
mut prop bindMDIDestroy: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口销毁
<h3 id="prop-bindmdigetactive-option-evcore---rgfhwnd-">prop bindMDIGetActive: Option <(EvCore) -> RgfHwnd ></h3>

```cj
mut prop bindMDIGetActive: Option <(EvCore) -> RgfHwnd >
```
检索活动 MDI 子窗口的句柄
<h3 id="prop-bindmdiiconarrange-option-evcore---unit-">prop bindMDIIconArrange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindMDIIconArrange: Option <(EvCore) -> Unit >
```
MDI 客户端窗口排列所有最小化的 MDI 子窗口
<h3 id="prop-bindmdimaximize-option-evmdihwnd---unit-">prop bindMDIMaximize: Option <(EvMDIHwnd) -> Unit ></h3>

```cj
mut prop bindMDIMaximize: Option <(EvMDIHwnd) -> Unit >
```
MDI客户端窗口最大化 MDI 子窗口
<h3 id="prop-bindmdinext-option-evmdinext---unit-">prop bindMDINext: Option <(EvMDINext) -> Unit ></h3>

```cj
mut prop bindMDINext: Option <(EvMDINext) -> Unit >
```
MDI激活下一个或上一个子窗口
<h3 id="prop-bindmdirefreshmenu-option-evcore---cpointer-unit-">prop bindMDIRefreshMenu: Option <(EvCore) -> CPointer < Unit >></h3>

```cj
mut prop bindMDIRefreshMenu: Option <(EvCore) -> CPointer < Unit >>
```
刷新MDI框架窗口菜单
<h3 id="prop-bindmdirestore-option-evmdihwnd---unit-">prop bindMDIRestore: Option <(EvMDIHwnd) -> Unit ></h3>

```cj
mut prop bindMDIRestore: Option <(EvMDIHwnd) -> Unit >
```
MDI窗口恢复
<h3 id="prop-bindmdisetmenu-option-evmdisetmenu---cpointer-unit-">prop bindMDISetMenu: Option <(EvMDISetMenu) -> CPointer < Unit >></h3>

```cj
mut prop bindMDISetMenu: Option <(EvMDISetMenu) -> CPointer < Unit >>
```
MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单
<h3 id="prop-bindmditile-option-evmdidistributed---bool-">prop bindMDITile: Option <(EvMDIDistributed) -> Bool ></h3>

```cj
mut prop bindMDITile: Option <(EvMDIDistributed) -> Bool >
```
MDI 子窗口平铺
<h3 id="prop-bindmeasureitem-option-evmeasureitem---bool-">prop bindMeasureItem: Option <(EvMeasureItem) -> Bool ></h3>

```cj
mut prop bindMeasureItem: Option <(EvMeasureItem) -> Bool >
```
通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互
<h3 id="prop-bindmenuchar-option-evmenuchar---emmenucharret-">prop bindMenuChar: Option <(EvMenuChar) -> EmMenuCharRet ></h3>

```cj
mut prop bindMenuChar: Option <(EvMenuChar) -> EmMenuCharRet >
```
当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发
<h3 id="prop-bindmenucommand-option-evmenuidx---unit-">prop bindMenuCommand: Option <(EvMenuIdx) -> Unit ></h3>

```cj
mut prop bindMenuCommand: Option <(EvMenuIdx) -> Unit >
```
当用户从菜单进行选择时触发
<h3 id="prop-bindmenudrag-option-evmenuidx---emmenudragret-">prop bindMenuDrag: Option <(EvMenuIdx) -> EmMenuDragRet ></h3>

```cj
mut prop bindMenuDrag: Option <(EvMenuIdx) -> EmMenuDragRet >
```
当用户拖动菜单项时触发
<h3 id="prop-bindmenugetobject-option-evmenugetobject---emmenugetobjectret-">prop bindMenuGetObject: Option <(EvMenuGetObject) -> EmMenuGetObjectRet ></h3>

```cj
mut prop bindMenuGetObject: Option <(EvMenuGetObject) -> EmMenuGetObjectRet >
```
当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发
<h3 id="prop-bindmenurbuttonup-option-evmenuidx---unit-">prop bindMenuRButtonUp: Option <(EvMenuIdx) -> Unit ></h3>

```cj
mut prop bindMenuRButtonUp: Option <(EvMenuIdx) -> Unit >
```
菜单上释放鼠标右键
<h3 id="prop-bindmenuselect-option-evmenuselect---unit-">prop bindMenuSelect: Option <(EvMenuSelect) -> Unit ></h3>

```cj
mut prop bindMenuSelect: Option <(EvMenuSelect) -> Unit >
```
选择菜单
<h3 id="prop-bindmouseactivate-option-evmouseactivate---emmouseactivate-">prop bindMouseActivate: Option <(EvMouseActivate) -> EmMouseActivate ></h3>

```cj
mut prop bindMouseActivate: Option <(EvMouseActivate) -> EmMouseActivate >
```
鼠标激活窗口
<h3 id="prop-bindmousehwheel-option-evmousewheel---unit-">prop bindMouseHWheel: Option <(EvMouseWheel) -> Unit ></h3>

```cj
mut prop bindMouseHWheel: Option <(EvMouseWheel) -> Unit >
```
当鼠标水平滚轮倾斜或旋转时触发
<h3 id="prop-bindmousehover-option-evmouse---unit-">prop bindMouseHover: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindMouseHover: Option <(EvMouse) -> Unit >
```
当光标将鼠标悬停在窗口的工作区上时触发
<h3 id="prop-bindmouseleave-option-evcore---unit-">prop bindMouseLeave: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindMouseLeave: Option <(EvCore) -> Unit >
```
当光标离开指定注册的窗口工作区上时触发
<h3 id="prop-bindmousemove-option-evmouse---unit-">prop bindMouseMove: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindMouseMove: Option <(EvMouse) -> Unit >
```
客户区光标移动
<h3 id="prop-bindmousewheel-option-evmousewheel---unit-">prop bindMouseWheel: Option <(EvMouseWheel) -> Unit ></h3>

```cj
mut prop bindMouseWheel: Option <(EvMouseWheel) -> Unit >
```
当鼠标滚轮倾斜或旋转时触发
<h3 id="prop-bindmove-option-evmove---unit-">prop bindMove: Option <(EvMove) -> Unit ></h3>

```cj
mut prop bindMove: Option <(EvMove) -> Unit >
```
窗口移动
<h3 id="prop-bindmoving-option-evmoving---unit-">prop bindMoving: Option <(EvMoving) -> Unit ></h3>

```cj
mut prop bindMoving: Option <(EvMoving) -> Unit >
```
窗口正在移动中
<h3 id="prop-bindnccreate-option-evcreate---bool-">prop bindNCCreate: Option <(EvCreate) -> Bool ></h3>

```cj
mut prop bindNCCreate: Option <(EvCreate) -> Bool >
```
窗口非客户区创建
<h3 id="prop-bindncdestroy-option-evcore---unit-">prop bindNCDestroy: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindNCDestroy: Option <(EvCore) -> Unit >
```
窗口非客户区销毁
<h3 id="prop-bindncactivate-option-evncactivate---bool-">prop bindNcActivate: Option <(EvNcActivate) -> Bool ></h3>

```cj
mut prop bindNcActivate: Option <(EvNcActivate) -> Bool >
```
非客户区激活
<h3 id="prop-bindnchittest-option-evnchittest---emhittest-">prop bindNcHitTest: Option <(EvNcHitTest) -> EmHitTest ></h3>

```cj
mut prop bindNcHitTest: Option <(EvNcHitTest) -> EmHitTest >
```
非客户区命中测试
<h3 id="prop-bindnclbuttondblclk-option-evncmouse---unit-">prop bindNcLButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcLButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标左键
<h3 id="prop-bindnclbuttondown-option-evncmouse---unit-">prop bindNcLButtonDown: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcLButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标左键
<h3 id="prop-bindnclbuttonup-option-evncmouse---unit-">prop bindNcLButtonUp: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcLButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标左键
<h3 id="prop-bindncmbuttondblclk-option-evncmouse---unit-">prop bindNcMButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcMButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标中键
<h3 id="prop-bindncmbuttondown-option-evncmouse---unit-">prop bindNcMButtonDown: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcMButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标中键
<h3 id="prop-bindncmbuttonup-option-evncmouse---unit-">prop bindNcMButtonUp: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcMButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标中键
<h3 id="prop-bindncmousehover-option-evncmousehit---unit-">prop bindNcMouseHover: Option <(EvNcMouseHit) -> Unit ></h3>

```cj
mut prop bindNcMouseHover: Option <(EvNcMouseHit) -> Unit >
```
当光标将鼠标悬停在窗口的非工作区上时触发
<h3 id="prop-bindncmouseleave-option-evcore---unit-">prop bindNcMouseLeave: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindNcMouseLeave: Option <(EvCore) -> Unit >
```
当光标离开指定注册的窗口非工作区上时触发
<h3 id="prop-bindncmousemove-option-evncmouse---unit-">prop bindNcMouseMove: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcMouseMove: Option <(EvNcMouse) -> Unit >
```
非客户区光标移动
<h3 id="prop-bindncpaint-option-evncpaint---unit-">prop bindNcPaint: Option <(EvNcPaint) -> Unit ></h3>

```cj
mut prop bindNcPaint: Option <(EvNcPaint) -> Unit >
```
绘制非客户区
<h3 id="prop-bindncpointerdown-option-evncpointer---unit-">prop bindNcPointerDown: Option <(EvNcPointer) -> Unit ></h3>

```cj
mut prop bindNcPointerDown: Option <(EvNcPointer) -> Unit >
```
当指针在窗口的非工作区上触摸时触发
<h3 id="prop-bindncpointerup-option-evncpointer---unit-">prop bindNcPointerUp: Option <(EvNcPointer) -> Unit ></h3>

```cj
mut prop bindNcPointerUp: Option <(EvNcPointer) -> Unit >
```
在窗口的非客户端区域上进行触摸的指针断开触摸时触发
<h3 id="prop-bindncpointerupdate-option-evncpointer---unit-">prop bindNcPointerUpdate: Option <(EvNcPointer) -> Unit ></h3>

```cj
mut prop bindNcPointerUpdate: Option <(EvNcPointer) -> Unit >
```
当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发
<h3 id="prop-bindncrbuttondblclk-option-evncmouse---unit-">prop bindNcRButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcRButtonDblClk: Option <(EvNcMouse) -> Unit >
```
非客户区双击鼠标右键
<h3 id="prop-bindncrbuttondown-option-evncmouse---unit-">prop bindNcRButtonDown: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcRButtonDown: Option <(EvNcMouse) -> Unit >
```
非客户区按下鼠标右键
<h3 id="prop-bindncrbuttonup-option-evncmouse---unit-">prop bindNcRButtonUp: Option <(EvNcMouse) -> Unit ></h3>

```cj
mut prop bindNcRButtonUp: Option <(EvNcMouse) -> Unit >
```
非客户区释放鼠标右键
<h3 id="prop-bindncxbuttondblclk-option-evncxmouse---unit-">prop bindNcXButtonDblClk: Option <(EvNcXMouse) -> Unit ></h3>

```cj
mut prop bindNcXButtonDblClk: Option <(EvNcXMouse) -> Unit >
```
非客户区双击鼠标X键
<h3 id="prop-bindncxbuttondown-option-evncxmouse---unit-">prop bindNcXButtonDown: Option <(EvNcXMouse) -> Unit ></h3>

```cj
mut prop bindNcXButtonDown: Option <(EvNcXMouse) -> Unit >
```
非客户区按下鼠标X键
<h3 id="prop-bindncxbuttonup-option-evncxmouse---unit-">prop bindNcXButtonUp: Option <(EvNcXMouse) -> Unit ></h3>

```cj
mut prop bindNcXButtonUp: Option <(EvNcXMouse) -> Unit >
```
非客户区释放鼠标X键
<h3 id="prop-bindnextdlgctl-option-evnextdlgctl---unit-">prop bindNextDlgCtl: Option <(EvNextDlgCtl) -> Unit ></h3>

```cj
mut prop bindNextDlgCtl: Option <(EvNextDlgCtl) -> Unit >
```
发送到对话框过程，以将键盘焦点设置为对话框中的其他控件
<h3 id="prop-bindnextmenu-option-evnextmenu---unit-">prop bindNextMenu: Option <(EvNextMenu) -> Unit ></h3>

```cj
mut prop bindNextMenu: Option <(EvNextMenu) -> Unit >
```
使用向右键或向左键在菜单栏和系统菜单之间切换时触发
<h3 id="prop-bindnotify-option-evcore---int64-">prop bindNotify: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindNotify: Option <(EvCore) -> Int64 >
```
消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口
<h3 id="prop-bindnotifyformat-option-evnotifyformat---emnotifyrtv-">prop bindNotifyFormat: Option <(EvNotifyFormat) -> EmNotifyRtv ></h3>

```cj
mut prop bindNotifyFormat: Option <(EvNotifyFormat) -> EmNotifyRtv >
```
确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构
<h3 id="prop-bindpaintclipboard-option-evpaintclipboard---unit-">prop bindPaintClipboard: Option <(EvPaintClipboard) -> Unit ></h3>

```cj
mut prop bindPaintClipboard: Option <(EvPaintClipboard) -> Unit >
```
当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发
<h3 id="prop-bindpallettechanged-option-evpallette---unit-">prop bindPalletteChanged: Option <(EvPallette) -> Unit ></h3>

```cj
mut prop bindPalletteChanged: Option <(EvPallette) -> Unit >
```
在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口
<h3 id="prop-bindpalletteischanging-option-evpallette---unit-">prop bindPalletteIsChanging: Option <(EvPallette) -> Unit ></h3>

```cj
mut prop bindPalletteIsChanging: Option <(EvPallette) -> Unit >
```
通知应用程序应用程序将实现其逻辑调色板
<h3 id="prop-bindparentnotify-option-evparentnotify---unit-">prop bindParentNotify: Option <(EvParentNotify) -> Unit ></h3>

```cj
mut prop bindParentNotify: Option <(EvParentNotify) -> Unit >
```
当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发
<h3 id="prop-bindpaste-option-evcore---unit-">prop bindPaste: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPaste: Option <(EvCore) -> Unit >
```
从剪贴板粘贴
<h3 id="prop-bindpointeractivate-option-evpointeractivate---empointeractivate-">prop bindPointerActivate: Option <(EvPointerActivate) -> EmPointerActivate ></h3>

```cj
mut prop bindPointerActivate: Option <(EvPointerActivate) -> EmPointerActivate >
```
当触摸点指针激活窗口时触发
<h3 id="prop-bindpointercapturechanged-option-evpointercapturechanged---unit-">prop bindPointerCaptureChanged: Option <(EvPointerCaptureChanged) -> Unit ></h3>

```cj
mut prop bindPointerCaptureChanged: Option <(EvPointerCaptureChanged) -> Unit >
```
当触摸点指针被窗口捕获时触发
<h3 id="prop-bindpointerdevicechange-option-evcore---unit-">prop bindPointerDeviceChange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerDeviceChange: Option <(EvCore) -> Unit >
```
当附加了数字化器的监视器的设置发生更改时触发
<h3 id="prop-bindpointerdeviceinrange-option-evcore---unit-">prop bindPointerDeviceInRange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerDeviceInRange: Option <(EvCore) -> Unit >
```
在输入数字化器的监视器的范围内检测到指针设备时触发
<h3 id="prop-bindpointerdeviceoutofrange-option-evcore---unit-">prop bindPointerDeviceOutOfRange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerDeviceOutOfRange: Option <(EvCore) -> Unit >
```
当设备离开输入数字化器的监视器的范围时时触发
<h3 id="prop-bindpointerdown-option-evpointer---unit-">prop bindPointerDown: Option <(EvPointer) -> Unit ></h3>

```cj
mut prop bindPointerDown: Option <(EvPointer) -> Unit >
```
当指针在窗口的工作区上触摸时触发
<h3 id="prop-bindpointerenter-option-evpointer---unit-">prop bindPointerEnter: Option <(EvPointer) -> Unit ></h3>

```cj
mut prop bindPointerEnter: Option <(EvPointer) -> Unit >
```
当触摸点指针进入时触发
<h3 id="prop-bindpointerhwheel-option-evpointerwheel---unit-">prop bindPointerHWheel: Option <(EvPointerWheel) -> Unit ></h3>

```cj
mut prop bindPointerHWheel: Option <(EvPointerWheel) -> Unit >
```
在水平滚轮旋转时，使用前台键盘焦点发布到窗口
<h3 id="prop-bindpointerhittest-option-evcore---unit-">prop bindPointerHitTest: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerHitTest: Option <(EvCore) -> Unit >
```
首次检测到指针输入时发送到窗口
<h3 id="prop-bindpointerleave-option-evpointer---unit-">prop bindPointerLeave: Option <(EvPointer) -> Unit ></h3>

```cj
mut prop bindPointerLeave: Option <(EvPointer) -> Unit >
```
当触摸点指针离开时触发
<h3 id="prop-bindpointerroutedaway-option-evcore---unit-">prop bindPointerRoutedAway: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerRoutedAway: Option <(EvCore) -> Unit >
```
当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发
<h3 id="prop-bindpointerroutedreleased-option-evcore---unit-">prop bindPointerRoutedReleased: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerRoutedReleased: Option <(EvCore) -> Unit >
```
在当前进程上收到 PointerUp 消息时，发送到所有进程
<h3 id="prop-bindpointerroutedto-option-evcore---unit-">prop bindPointerRoutedTo: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindPointerRoutedTo: Option <(EvCore) -> Unit >
```
在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程
<h3 id="prop-bindpointerup-option-evpointer---unit-">prop bindPointerUp: Option <(EvPointer) -> Unit ></h3>

```cj
mut prop bindPointerUp: Option <(EvPointer) -> Unit >
```
在窗口的客户端区域上进行触摸的指针断开触摸时触发
<h3 id="prop-bindpointerupdate-option-evpointer---unit-">prop bindPointerUpdate: Option <(EvPointer) -> Unit ></h3>

```cj
mut prop bindPointerUpdate: Option <(EvPointer) -> Unit >
```
当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发
<h3 id="prop-bindpointerwheel-option-evpointerwheel---unit-">prop bindPointerWheel: Option <(EvPointerWheel) -> Unit ></h3>

```cj
mut prop bindPointerWheel: Option <(EvPointerWheel) -> Unit >
```
旋转滚轮时，使用前台键盘焦点发布到窗口
<h3 id="prop-bindpowerbroadcast-option-evpowerbroadcast---unit-">prop bindPowerBroadcast: Option <(EvPowerBroadcast) -> Unit ></h3>

```cj
mut prop bindPowerBroadcast: Option <(EvPowerBroadcast) -> Unit >
```
通知应用程序发生了某个电源管理事件
<h3 id="prop-bindprint-option-evprint---unit-">prop bindPrint: Option <(EvPrint) -> Unit ></h3>

```cj
mut prop bindPrint: Option <(EvPrint) -> Unit >
```
请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身
<h3 id="prop-bindprintclient-option-evprint---unit-">prop bindPrintClient: Option <(EvPrint) -> Unit ></h3>

```cj
mut prop bindPrintClient: Option <(EvPrint) -> Unit >
```
请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中
<h3 id="prop-bindquerydragicon-option-evcore---cpointer-unit-">prop bindQueryDragIcon: Option <(EvCore) -> CPointer < Unit >></h3>

```cj
mut prop bindQueryDragIcon: Option <(EvCore) -> CPointer < Unit >>
```
发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标
应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 
该光标或图标必须与显示驱动程序的分辨率兼容。 
如果应用程序返回 NULL，则系统将显示默认游标</p>

<h3 id="prop-bindqueryendsession-option-evqueryendsession---bool-">prop bindQueryEndSession: Option <(EvQueryEndSession) -> Bool ></h3>

```cj
mut prop bindQueryEndSession: Option <(EvQueryEndSession) -> Bool >
```
当用户选择结束会话或应用程序调用某个系统关闭函数时触发
<h3 id="prop-bindquerynewpalette-option-evcore---bool-">prop bindQueryNewPalette: Option <(EvCore) -> Bool ></h3>

```cj
mut prop bindQueryNewPalette: Option <(EvCore) -> Bool >
```
窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板
<h3 id="prop-bindqueryopen-option-evcore---bool-">prop bindQueryOpen: Option <(EvCore) -> Bool ></h3>

```cj
mut prop bindQueryOpen: Option <(EvCore) -> Bool >
```
当用户请求将窗口还原到其以前的大小和位置时，发送到图标
<h3 id="prop-bindqueryuistate-option-evcore---int64-">prop bindQueryUIState: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindQueryUIState: Option <(EvCore) -> Int64 >
```
调用以检索窗口的用户界面 (UI) 状态
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
如果焦点指示器和键盘快捷键可见，则返回值为 0
UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。
UISF_HIDEACCEL 0x2 键盘加速键已隐藏。
UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。</p>

<h3 id="prop-bindqueuesync-option-evcore---unit-">prop bindQueueSync: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindQueueSync: Option <(EvCore) -> Unit >
```
由基于计算机的训练 (CBT) 应用程序发送触发
<h3 id="prop-bindrbuttondblclk-option-evmouse---unit-">prop bindRButtonDblClk: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindRButtonDblClk: Option <(EvMouse) -> Unit >
```
客户区双击鼠标右键
<h3 id="prop-bindrbuttondown-option-evmouse---unit-">prop bindRButtonDown: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindRButtonDown: Option <(EvMouse) -> Unit >
```
客户区按下鼠标右键
<h3 id="prop-bindrbuttonup-option-evmouse---unit-">prop bindRButtonUp: Option <(EvMouse) -> Unit ></h3>

```cj
mut prop bindRButtonUp: Option <(EvMouse) -> Unit >
```
客户区释放鼠标右键
<h3 id="prop-bindrenderallformats-option-evcore---unit-">prop bindRenderAllFormats: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindRenderAllFormats: Option <(EvCore) -> Unit >
```
如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者
<h3 id="prop-bindrenderformat-option-evrenderformat---unit-">prop bindRenderFormat: Option <(EvRenderFormat) -> Unit ></h3>

```cj
mut prop bindRenderFormat: Option <(EvRenderFormat) -> Unit >
```
呈现剪贴板触发
<h3 id="prop-bindsetcursor-option-evsetcursor---unit-">prop bindSetCursor: Option <(EvSetCursor) -> Unit ></h3>

```cj
mut prop bindSetCursor: Option <(EvSetCursor) -> Unit >
```
未捕获鼠标输入并且鼠标光标在窗口内移动
<h3 id="prop-bindsetfocus-option-evsetfocus---unit-">prop bindSetFocus: Option <(EvSetFocus) -> Unit ></h3>

```cj
mut prop bindSetFocus: Option <(EvSetFocus) -> Unit >
```
窗口获得焦点
<h3 id="prop-bindsetfont-option-evsetfont---unit-">prop bindSetFont: Option <(EvSetFont) -> Unit ></h3>

```cj
mut prop bindSetFont: Option <(EvSetFont) -> Unit >
```
设置控件在绘制文本时要使用的字体
<h3 id="prop-bindsethotkey-option-evsethotkey---int64-">prop bindSetHotKey: Option <(EvSetHotKey) -> Int64 ></h3>

```cj
mut prop bindSetHotKey: Option <(EvSetHotKey) -> Int64 >
```
发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

<h3 id="prop-bindseticon-option-evseticon---cpointer-unit-">prop bindSetIcon: Option <(EvSetIcon) -> CPointer < Unit >></h3>

```cj
mut prop bindSetIcon: Option <(EvSetIcon) -> CPointer < Unit >>
```
设置新图标
<h3 id="prop-bindsetredraw-option-evsetredraw---unit-">prop bindSetRedraw: Option <(EvSetRedraw) -> Unit ></h3>

```cj
mut prop bindSetRedraw: Option <(EvSetRedraw) -> Unit >
```
窗口是否可重绘
<h3 id="prop-bindsettext-option-evsettext---bool-">prop bindSetText: Option <(EvSetText) -> Bool ></h3>

```cj
mut prop bindSetText: Option <(EvSetText) -> Bool >
```
窗口设置文本
<h3 id="prop-bindsettingchange-option-evsettingchange---unit-">prop bindSettingChange: Option <(EvSettingChange) -> Unit ></h3>

```cj
mut prop bindSettingChange: Option <(EvSettingChange) -> Unit >
```
系统在参数设置更改时触发
<h3 id="prop-bindshowwindow-option-evshow---unit-">prop bindShowWindow: Option <(EvShow) -> Unit ></h3>

```cj
mut prop bindShowWindow: Option <(EvShow) -> Unit >
```
窗口显示或隐藏
<h3 id="prop-bindsize-option-evsize---unit-">prop bindSize: Option <(EvSize) -> Unit ></h3>

```cj
mut prop bindSize: Option <(EvSize) -> Unit >
```
窗口尺寸调整
<h3 id="prop-bindsizeclipboard-option-evsizeclipboard---unit-">prop bindSizeClipboard: Option <(EvSizeClipboard) -> Unit ></h3>

```cj
mut prop bindSizeClipboard: Option <(EvSizeClipboard) -> Unit >
```
剪贴板查看器尺寸更改
<h3 id="prop-bindsizing-option-evsizing---unit-">prop bindSizing: Option <(EvSizing) -> Unit ></h3>

```cj
mut prop bindSizing: Option <(EvSizing) -> Unit >
```
窗口正在调整尺寸中
<h3 id="prop-bindstylechanged-option-evstylechange---unit-">prop bindStyleChanged: Option <(EvStyleChange) -> Unit ></h3>

```cj
mut prop bindStyleChanged: Option <(EvStyleChange) -> Unit >
```
窗口的一个或多个样式已更改时触发
<h3 id="prop-bindstylechanging-option-evstylechange---unit-">prop bindStyleChanging: Option <(EvStyleChange) -> Unit ></h3>

```cj
mut prop bindStyleChanging: Option <(EvStyleChange) -> Unit >
```
将更改窗口的一个或多个样式时触发
<h3 id="prop-bindsyncpaint-option-evcore---int64-">prop bindSyncPaint: Option <(EvCore) -> Int64 ></h3>

```cj
mut prop bindSyncPaint: Option <(EvCore) -> Int64 >
```
用于同步绘制，同时避免链接独立的 GUI 线程
<h3 id="prop-bindsyschar-option-evchar---unit-">prop bindSysChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindSysChar: Option <(EvChar) -> Unit >
```
系统字符输入
<h3 id="prop-bindsyscolorchange-option-evcore---unit-">prop bindSysColorChange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindSysColorChange: Option <(EvCore) -> Unit >
```
系统配色更改
<h3 id="prop-bindsyscommand-option-evsyscommand---int64-">prop bindSysCommand: Option <(EvSysCommand) -> Int64 ></h3>

```cj
mut prop bindSysCommand: Option <(EvSysCommand) -> Int64 >
```
系统命令触发
<h3 id="prop-bindsysdeadchar-option-evchar---unit-">prop bindSysDeadChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindSysDeadChar: Option <(EvChar) -> Unit >
```
系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）
<h3 id="prop-bindsyskeydown-option-evkey---unit-">prop bindSysKeyDown: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindSysKeyDown: Option <(EvKey) -> Unit >
```
系统键按下（当用户释放按住 Alt 键时按下的键）
<h3 id="prop-bindsyskeyup-option-evkey---unit-">prop bindSysKeyUp: Option <(EvKey) -> Unit ></h3>

```cj
mut prop bindSysKeyUp: Option <(EvKey) -> Unit >
```
系统键释放（当用户释放按住 Alt 键时按下的键）
<h3 id="prop-bindtcard-option-evtcard---unit-">prop bindTCard: Option <(EvTCard) -> Unit ></h3>

```cj
mut prop bindTCard: Option <(EvTCard) -> Unit >
```
当用户单击可创作型按钮时触发
<h3 id="prop-bindthemechanged-option-evcore---unit-">prop bindThemeChanged: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindThemeChanged: Option <(EvCore) -> Unit >
```
在系统主题更改事件后触发
<h3 id="prop-bindtimechange-option-evcore---unit-">prop bindTimeChange: Option <(EvCore) -> Unit ></h3>

```cj
mut prop bindTimeChange: Option <(EvCore) -> Unit >
```
系统时间被更改
<h3 id="prop-bindtimer-option-evtimer---unit-">prop bindTimer: Option <(EvTimer) -> Unit ></h3>

```cj
mut prop bindTimer: Option <(EvTimer) -> Unit >
```
时钟事件
<h3 id="prop-bindtouch-option-evtouch---unit-">prop bindTouch: Option <(EvTouch) -> Unit ></h3>

```cj
mut prop bindTouch: Option <(EvTouch) -> Unit >
```
触屏事件
<h3 id="prop-bindtouchhittesting-option-evtouchhittesting---int64-">prop bindTouchHitTesting: Option <(EvTouchHitTesting) -> Int64 ></h3>

```cj
mut prop bindTouchHitTesting: Option <(EvTouchHitTesting) -> Int64 >
```
向下发送到触摸的窗口，以确定最有可能的触摸目标
<h3 id="prop-bindundo-option-evcore---bool-">prop bindUnDo: Option <(EvCore) -> Bool ></h3>

```cj
mut prop bindUnDo: Option <(EvCore) -> Bool >
```
撤销编辑控件的上一次操作
<h3 id="prop-binduninitmenupopup-option-evuninitmenupopup---unit-">prop bindUnInitMenuPopup: Option <(EvUnInitMenuPopup) -> Unit ></h3>

```cj
mut prop bindUnInitMenuPopup: Option <(EvUnInitMenuPopup) -> Unit >
```
在下拉菜单或子菜单已销毁时触发
<h3 id="prop-bindunichar-option-evchar---unit-">prop bindUniChar: Option <(EvChar) -> Unit ></h3>

```cj
mut prop bindUniChar: Option <(EvChar) -> Unit >
```
Unicode字符输入 UTF-32
<h3 id="prop-bindupdateuistate-option-evuistate---unit-">prop bindUpdateUIState: Option <(EvUIState) -> Unit ></h3>

```cj
mut prop bindUpdateUIState: Option <(EvUIState) -> Unit >
```
调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态
<h3 id="prop-bindvkeytoitem-option-evvkeytoitem---int64-">prop bindVKeyToItem: Option <(EvVKeyToItem) -> Int64 ></h3>

```cj
mut prop bindVKeyToItem: Option <(EvVKeyToItem) -> Int64 >
```
列表框发送给其所有者，以响应 KeyDown 事件
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。
返回值 -1 表示列表框应执行默认操作来响应击键。
不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作</p>

<h3 id="prop-bindvscroll-option-evscroll---unit-">prop bindVScroll: Option <(EvScroll) -> Unit ></h3>

```cj
mut prop bindVScroll: Option <(EvScroll) -> Unit >
```
垂直滚动条事件
<h3 id="prop-bindvscrollclipboard-option-evscrollclipboard---unit-">prop bindVScrollClipboard: Option <(EvScrollClipboard) -> Unit ></h3>

```cj
mut prop bindVScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
剪贴板查看器垂直滚动条事件
<h3 id="prop-bindwindowposchanged-option-evwindowposchange---unit-">prop bindWindowPosChanged: Option <(EvWindowPosChange) -> Unit ></h3>

```cj
mut prop bindWindowPosChanged: Option <(EvWindowPosChange) -> Unit >
```
更改大小、位置或 Z 顺序时触发
<h3 id="prop-bindwindowposchanging-option-evwindowposchange---unit-">prop bindWindowPosChanging: Option <(EvWindowPosChange) -> Unit ></h3>

```cj
mut prop bindWindowPosChanging: Option <(EvWindowPosChange) -> Unit >
```
即将更改大小、位置或 Z 顺序时触发
<h3 id="prop-bindwtssessionchange-option-evwtssessionchange---unit-">prop bindWtsSessionChange: Option <(EvWtsSessionChange) -> Unit ></h3>

```cj
mut prop bindWtsSessionChange: Option <(EvWtsSessionChange) -> Unit >
```
通知应用程序会话状态的更改
<h3 id="prop-bindxbuttondblclk-option-evxmouse---unit-">prop bindXButtonDblClk: Option <(EvXMouse) -> Unit ></h3>

```cj
mut prop bindXButtonDblClk: Option <(EvXMouse) -> Unit >
```
客户区双击鼠标X键
<h3 id="prop-bindxbuttondown-option-evxmouse---unit-">prop bindXButtonDown: Option <(EvXMouse) -> Unit ></h3>

```cj
mut prop bindXButtonDown: Option <(EvXMouse) -> Unit >
```
客户区按下鼠标X键
<h3 id="prop-bindxbuttonup-option-evxmouse---unit-">prop bindXButtonUp: Option <(EvXMouse) -> Unit ></h3>

```cj
mut prop bindXButtonUp: Option <(EvXMouse) -> Unit >
```
客户区释放鼠标X键
