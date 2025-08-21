# 接口

<h2 id="interface-ievent">interface IEvent</h2>

```cj
public interface IEvent
```


接口分发函数调用示例：
```cj
public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
if(let Some(retv) <- callEvent(hwnd,uMsg,wParam,lParam)){
return retv
}else{
return super.wndProc(hwnd,uMsg,wParam,lParam)
}
}
```
<h3 id="func-calleventrgfhwnduint32uint64int64">func callEvent(RgfHwnd,UInt32,UInt64,Int64)</h3>

```cj
func callEvent(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64):?Int64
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

<h3 id="func-onactivateevactivate">func onActivate(EvActivate)</h3>

```cj
func onActivate(e: EvActivate): Unit
```
窗口激活

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvActivate||

<h3 id="func-onactivateappevactivateapp">func onActivateApp(EvActivateApp)</h3>

```cj
func onActivateApp(e: EvActivateApp): Unit
```
激活应用状态更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvActivateApp||

<h3 id="func-onappcommandevappcommand">func onAppCommand(EvAppCommand)</h3>

```cj
func onAppCommand(e: EvAppCommand): Unit
```
通知窗口用户生成应用程序命令事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvAppCommand||

<h3 id="func-onaskcbformatnameevaskcbformatname">func onAskCbFormatName(EvAskCbFormatName)</h3>

```cj
func onAskCbFormatName(e: EvAskCbFormatName): Unit
```
剪贴板查看器窗口发送给剪贴板所有者

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvAskCbFormatName||

<h3 id="func-oncalcsizeevcalcsize">func onCalcSize(EvCalcSize)</h3>

```cj
func onCalcSize(e: EvCalcSize): Int64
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

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCalcSize||

<h3 id="func-oncancelmodeevcore">func onCancelMode(EvCore)</h3>

```cj
func onCancelMode(e: EvCore): Unit
```
取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-oncapturechangedevcapturechanged">func onCaptureChanged(EvCaptureChanged)</h3>

```cj
func onCaptureChanged(e: EvCaptureChanged): Unit
```
丢失鼠标捕获时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCaptureChanged||

<h3 id="func-onchangecbchainevchangecbchain">func onChangeCbChain(EvChangeCbChain)</h3>

```cj
func onChangeCbChain(e: EvChangeCbChain): Unit
```
从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChangeCbChain||

<h3 id="func-onchangeuistateevuistate">func onChangeUIState(EvUIState)</h3>

```cj
func onChangeUIState(e: EvUIState): Unit
```
在应更改用户界面 (UI) 状态时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvUIState||

<h3 id="func-oncharevchar">func onChar(EvChar)</h3>

```cj
func onChar(e: EvChar): Unit
```
字符输入

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-onchildactivateevcore">func onChildActivate(EvCore)</h3>

```cj
func onChildActivate(e: EvCore): Unit
```
如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onclearevcore">func onClear(EvCore)</h3>

```cj
func onClear(e: EvCore): Unit
```
清除当前选择

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onclipboardupdateevcore">func onClipboardUpdate(EvCore)</h3>

```cj
func onClipboardUpdate(e: EvCore): Unit
```
剪贴板的内容发生更改时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onclossevcore">func onCloss(EvCore)</h3>

```cj
func onCloss(e: EvCore): Unit
```
获取字符串长度

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-oncommandevcore">func onCommand(EvCore)</h3>

```cj
func onCommand(e: EvCore): Int64
```
命令触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-oncompactingevcompacting">func onCompacting(EvCompacting)</h3>

```cj
func onCompacting(e: EvCompacting): Unit
```
系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCompacting||

<h3 id="func-oncompareitemevcompareitem">func onCompareItem(EvCompareItem)</h3>

```cj
func onCompareItem(e: EvCompareItem): EmCompare
```
新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCompareItem||

<h3 id="func-oncontextmenuevcontextmenu">func onContextMenu(EvContextMenu)</h3>

```cj
func onContextMenu(e: EvContextMenu): Unit
```
通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvContextMenu||

<h3 id="func-oncopyevcore">func onCopy(EvCore)</h3>

```cj
func onCopy(e: EvCore): Unit
```
复制到剪贴板

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-oncopydataevcopydata">func onCopyData(EvCopyData)</h3>

```cj
func onCopyData(e: EvCopyData): Bool
```
将数据从一个应用程序复制到另一个应用程序

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCopyData||

<h3 id="func-oncreateevcreate">func onCreate(EvCreate)</h3>

```cj
func onCreate(e: EvCreate): Bool
```
窗口创建

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCreate||

<h3 id="func-onctlcolorbtnevctlcolor">func onCtlColorBtn(EvCtlColor)</h3>

```cj
func onCtlColorBtn(e: EvCtlColor): CPointer < Unit >
```
在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcolordlgevctlcolor">func onCtlColorDlg(EvCtlColor)</h3>

```cj
func onCtlColorDlg(e: EvCtlColor): CPointer < Unit >
```
在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcoloreditevctlcolor">func onCtlColorEdit(EvCtlColor)</h3>

```cj
func onCtlColorEdit(e: EvCtlColor): CPointer < Unit >
```
在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcolorlistboxevctlcolor">func onCtlColorListBox(EvCtlColor)</h3>

```cj
func onCtlColorListBox(e: EvCtlColor): CPointer < Unit >
```
在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcolormsgboxevctlcolor">func onCtlColorMsgBox(EvCtlColor)</h3>

```cj
func onCtlColorMsgBox(e: EvCtlColor): CPointer < Unit >
```
在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcolorscrollbarevctlcolor">func onCtlColorScrollBar(EvCtlColor)</h3>

```cj
func onCtlColorScrollBar(e: EvCtlColor): CPointer < Unit >
```
在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-onctlcolorstaticevctlcolor">func onCtlColorStatic(EvCtlColor)</h3>

```cj
func onCtlColorStatic(e: EvCtlColor): CPointer < Unit >
```
在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||

<h3 id="func-oncutevcore">func onCut(EvCore)</h3>

```cj
func onCut(e: EvCore): Unit
```
剪切到剪贴板

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondeadcharevchar">func onDeadChar(EvChar)</h3>

```cj
func onDeadChar(e: EvChar): Unit
```
死键字符输入

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-ondeleteitemevdeleteitem">func onDeleteItem(EvDeleteItem)</h3>

```cj
func onDeleteItem(e: EvDeleteItem): Bool
```
框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDeleteItem||

<h3 id="func-ondestroyevcore">func onDestroy(EvCore)</h3>

```cj
func onDestroy(e: EvCore): Unit
```
窗口销毁

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondestroyclipboardevcore">func onDestroyClipboard(EvCore)</h3>

```cj
func onDestroyClipboard(e: EvCore): Unit
```
当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondevmodechangeevdevmodechange">func onDevModeChange(EvDevModeChange)</h3>

```cj
func onDevModeChange(e: EvDevModeChange): Unit
```
在用户更改设备模式设置时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDevModeChange||

<h3 id="func-ondevicechangeevdevicechange">func onDeviceChange(EvDeviceChange)</h3>

```cj
func onDeviceChange(e: EvDeviceChange): Bool
```
通知应用程序设备或计算机的硬件配置发生更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDeviceChange||

<h3 id="func-ondisplaychangeevdisplaychange">func onDisplayChange(EvDisplayChange)</h3>

```cj
func onDisplayChange(e: EvDisplayChange): Unit
```
系统显示分辨率更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDisplayChange||

<h3 id="func-ondpichangedevdpichanged">func onDpiChanged(EvDpiChanged)</h3>

```cj
func onDpiChanged(e: EvDpiChanged): Unit
```
DPI 已更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDpiChanged||

<h3 id="func-ondpichangedafterparentevcore">func onDpiChangedAfterParent(EvCore)</h3>

```cj
func onDpiChangedAfterParent(e: EvCore): Unit
```
DPI 已更改后所有子组件触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondpichangedbeforeparentevcore">func onDpiChangedBeforeParent(EvCore)</h3>

```cj
func onDpiChangedBeforeParent(e: EvCore): Unit
```
DPI 已更改前所有子组件触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondrawclipboardevcore">func onDrawClipboard(EvCore)</h3>

```cj
func onDrawClipboard(e: EvCore): Unit
```
当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondrawitemevdrawitem">func onDrawItem(EvDrawItem)</h3>

```cj
func onDrawItem(e: EvDrawItem): Bool
```
当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDrawItem||

<h3 id="func-ondropfilesevdropfiles">func onDropFiles(EvDropFiles)</h3>

```cj
func onDropFiles(e: EvDropFiles): Unit
```
当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDropFiles||

<h3 id="func-ondwmcolorizationcolorchangedevdwmcolorizationcolorchanged">func onDwmColorizationColorChanged(EvDwmColorizationColorChanged)</h3>

```cj
func onDwmColorizationColorChanged(e: EvDwmColorizationColorChanged): Unit
```
通知所有顶级窗口着色颜色已更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDwmColorizationColorChanged||

<h3 id="func-ondwmcompositionchangedevcore">func onDwmCompositionChanged(EvCore)</h3>

```cj
func onDwmCompositionChanged(e: EvCore): Unit
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondwmncrenderingchangedevdwmncrenderingchanged">func onDwmNcRenderingChanged(EvDwmNcRenderingChanged)</h3>

```cj
func onDwmNcRenderingChanged(e: EvDwmNcRenderingChanged): Unit
```
桌面窗口管理器 (DWM) 组合已启用或禁用时触发（在非工作区呈现策略更改时发送）

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDwmNcRenderingChanged||

<h3 id="func-ondwmsendiconiclivepreviewbitmapevcore">func onDwmSendIconicLivePreviewBitmap(EvCore)</h3>

```cj
func onDwmSendIconicLivePreviewBitmap(e: EvCore): Unit
```
指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ondwmsendiconicthumbnailevdwmsendiconicthumbnail">func onDwmSendIconicThumbnail(EvDwmSendIconicThumbnail)</h3>

```cj
func onDwmSendIconicThumbnail(e: EvDwmSendIconicThumbnail): Unit
```
指示窗口提供一个静态位图，用作该窗口的缩略图表示形式

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDwmSendIconicThumbnail||

<h3 id="func-ondwmwindowmaximizedchangeevdwmwindowmaximizedchange">func onDwmWindowMaximizedChange(EvDwmWindowMaximizedChange)</h3>

```cj
func onDwmWindowMaximizedChange(e: EvDwmWindowMaximizedChange): Unit
```
当桌面窗口管理器 (DWM) 组合窗口最大化时发送

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvDwmWindowMaximizedChange||

<h3 id="func-onenableevenable">func onEnable(EvEnable)</h3>

```cj
func onEnable(e: EvEnable): Unit
```
窗口启用或禁用

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvEnable||

<h3 id="func-onendsessionevendsession">func onEndSession(EvEndSession)</h3>

```cj
func onEndSession(e: EvEndSession): Unit
```
系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvEndSession||

<h3 id="func-onenteridleeventeridle">func onEnterIdle(EvEnterIdle)</h3>

```cj
func onEnterIdle(e: EvEnterIdle): Unit
```
对话框或消息框进入空闲状态

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvEnterIdle||

<h3 id="func-onentermenuloopevmenuloop">func onEnterMenuLoop(EvMenuLoop)</h3>

```cj
func onEnterMenuLoop(e: EvMenuLoop): Unit
```
进入菜单模式循环后触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuLoop||

<h3 id="func-onentersizemoveevcore">func onEnterSizeMove(EvCore)</h3>

```cj
func onEnterSizeMove(e: EvCore): Unit
```
进入窗口移动或缩放周期

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onexitmenuloopevmenuloop">func onExitMenuLoop(EvMenuLoop)</h3>

```cj
func onExitMenuLoop(e: EvMenuLoop): Unit
```
退出菜单模式循环后触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuLoop||

<h3 id="func-onexitsizemoveevcore">func onExitSizeMove(EvCore)</h3>

```cj
func onExitSizeMove(e: EvCore): Unit
```
退出窗口移动或缩放周期

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onfontchangeevcore">func onFontChange(EvCore)</h3>

```cj
func onFontChange(e: EvCore): Unit
```
系统字体资源更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ongestureevgesture">func onGesture(EvGesture)</h3>

```cj
func onGesture(e: EvGesture): Unit
```
手势触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGesture||

<h3 id="func-ongesturenotifyevgesturenotify">func onGestureNotify(EvGestureNotify)</h3>

```cj
func onGestureNotify(e: EvGestureNotify): Unit
```
本消息可设置手势配置

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGestureNotify||

<h3 id="func-ongetdlgcodeevgetdlgcode">func onGetDlgCode(EvGetDlgCode)</h3>

```cj
func onGetDlgCode(e: EvGetDlgCode): Int64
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

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetDlgCode||

<h3 id="func-ongetdpiscaledsizeevgetdpiscaledsize">func onGetDpiScaledSize(EvGetDpiScaledSize)</h3>

```cj
func onGetDpiScaledSize(e: EvGetDpiScaledSize): Bool
```
操作系统告知窗口的大小将调整为默认值以外的其他尺寸

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetDpiScaledSize||

<h3 id="func-ongetfontevcore">func onGetFont(EvCore)</h3>

```cj
func onGetFont(e: EvCore): CPointer < Unit >
```
获取控件在绘制文本时要使用的字体

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ongethotkeyevcore">func onGetHotKey(EvCore)</h3>

```cj
func onGetHotKey(e: EvCore): Int64
```
发送确定与窗口关联的热键

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ongeticonevgeticon">func onGetIcon(EvGetIcon)</h3>

```cj
func onGetIcon(e: EvGetIcon): CPointer < Unit >
```
获取图标

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetIcon||

<h3 id="func-ongetminmaxinfoevgetminmaxinfo">func onGetMinMaxInfo(EvGetMinMaxInfo)</h3>

```cj
func onGetMinMaxInfo(e: EvGetMinMaxInfo): Unit
```
当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetMinMaxInfo||

<h3 id="func-ongetobjectevgetobject">func onGetObject(EvGetObject)</h3>

```cj
func onGetObject(e: EvGetObject): Int64
```
请求获取对象

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetObject||

<h3 id="func-ongettextevgettext">func onGetText(EvGetText)</h3>

```cj
func onGetText(e: EvGetText): Int64
```
获取窗口指定长度字符串

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetText||

<h3 id="func-ongettextlengthevcore">func onGetTextlength(EvCore)</h3>

```cj
func onGetTextlength(e: EvCore): Int64
```
获取字符串长度

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ongettitlebarinfoexevgettitlebarinfoex">func onGetTitleBarInfoEx(EvGetTitleBarInfoEx)</h3>

```cj
func onGetTitleBarInfoEx(e: EvGetTitleBarInfoEx): Unit
```
发送请求扩展标题栏信息

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvGetTitleBarInfoEx||

<h3 id="func-onhscrollevscroll">func onHScroll(EvScroll)</h3>

```cj
func onHScroll(e: EvScroll): Unit
```
水平滚动条事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvScroll||

<h3 id="func-onhscrollclipboardevscrollclipboard">func onHScrollClipboard(EvScrollClipboard)</h3>

```cj
func onHScrollClipboard(e: EvScrollClipboard): Unit
```
剪贴板查看器水平滚动条事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvScrollClipboard||

<h3 id="func-onhelpevhelp">func onHelp(EvHelp)</h3>

```cj
func onHelp(e: EvHelp): Unit
```
用户按下 F1 打开帮助

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvHelp||

<h3 id="func-onhotkeyevhotkey">func onHotKey(EvHotKey)</h3>

```cj
func onHotKey(e: EvHotKey): Unit
```
当用户按下注册的热键时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvHotKey||

<h3 id="func-onimecharevchar">func onImeChar(EvChar)</h3>

```cj
func onImeChar(e: EvChar): Unit
```
IME 字符输入

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-onimecompositionevimecomposition">func onImeComposition(EvImeComposition)</h3>

```cj
func onImeComposition(e: EvImeComposition): Unit
```
当输入法因击键而更改组合状态时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvImeComposition||

<h3 id="func-onimecompositionfullevcore">func onImeCompositionFull(EvCore)</h3>

```cj
func onImeCompositionFull(e: EvCore): Unit
```
当 IME 窗口找不到用于扩展合成窗口区域的空间时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onimecontrolevcore">func onImeControl(EvCore)</h3>

```cj
func onImeControl(e: EvCore): Int64
```
指示 IME 窗口执行请求的命令

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onimeendcompositionevcore">func onImeEndComposition(EvCore)</h3>

```cj
func onImeEndComposition(e: EvCore): Unit
```
在输入法生成组合字符串之后触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onimekeydownevkey">func onImeKeyDown(EvKey)</h3>

```cj
func onImeKeyDown(e: EvKey): Unit
```
IME 键按下

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-onimekeyupevkey">func onImeKeyUp(EvKey)</h3>

```cj
func onImeKeyUp(e: EvKey): Unit
```
IME 键释放

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-onimenotifyevcore">func onImeNotify(EvCore)</h3>

```cj
func onImeNotify(e: EvCore): Int64
```
通知其输入法窗口变动的消息

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onimerequestevcore">func onImeRequest(EvCore)</h3>

```cj
func onImeRequest(e: EvCore): Int64
```
提供 IME 命令和请求信息

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onimeselectevimeselect">func onImeSelect(EvImeSelect)</h3>

```cj
func onImeSelect(e: EvImeSelect): Unit
```
当操作系统即将更改当前 IME 时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvImeSelect||

<h3 id="func-onimesetcontextevimesetcontext">func onImeSetContext(EvImeSetContext)</h3>

```cj
func onImeSetContext(e: EvImeSetContext): Int64
```
激活窗口时发送到输入法应用程序

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvImeSetContext||

<h3 id="func-onimestartcompositionevcore">func onImeStartComposition(EvCore)</h3>

```cj
func onImeStartComposition(e: EvCore): Unit
```
在输入法生成组合字符串之前立即触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-oninitdialogevinitdialog">func onInitDialog(EvInitDialog)</h3>

```cj
func onInitDialog(e: EvInitDialog): Bool
```
初始化对话框触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInitDialog||

<h3 id="func-oninitmenuevinitmenu">func onInitMenu(EvInitMenu)</h3>

```cj
func onInitMenu(e: EvInitMenu): Unit
```
当菜单即将变为活动状态时发送

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInitMenu||

<h3 id="func-oninitmenupopupevinitmenupopup">func onInitMenuPopup(EvInitMenuPopup)</h3>

```cj
func onInitMenuPopup(e: EvInitMenuPopup): Unit
```
弹出菜单即将变为获得状态

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInitMenuPopup||

<h3 id="func-oninputevinput">func onInput(EvInput)</h3>

```cj
func onInput(e: EvInput): Unit
```
窗口正在获取原始输入

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInput||

<h3 id="func-oninputdevicechangeevinputdevicechange">func onInputDeviceChange(EvInputDeviceChange)</h3>

```cj
func onInputDeviceChange(e: EvInputDeviceChange): Unit
```
注册接收原始输入的窗口会触发此方法

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInputDeviceChange||

<h3 id="func-oninputlangchangeevinputlangchange">func onInputLangChange(EvInputLangChange)</h3>

```cj
func onInputLangChange(e: EvInputLangChange): Unit
```
更改应用程序的输入语言后触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInputLangChange||

<h3 id="func-oninputlangchangerequestevinputlangchangerequest">func onInputLangChangeRequest(EvInputLangChangeRequest)</h3>

```cj
func onInputLangChangeRequest(e: EvInputLangChangeRequest): Unit
```
当用户选择新的输入语言时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvInputLangChangeRequest||

<h3 id="func-onkeydownevkey">func onKeyDown(EvKey)</h3>

```cj
func onKeyDown(e: EvKey): Unit
```
键按下

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-onkeyupevkey">func onKeyUp(EvKey)</h3>

```cj
func onKeyUp(e: EvKey): Unit
```
键释放

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-onkillfocusevkillfocus">func onKillFocus(EvKillFocus)</h3>

```cj
func onKillFocus(e: EvKillFocus): Unit
```
窗口失去焦点

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKillFocus||

<h3 id="func-onlbuttondblclkevmouse">func onLButtonDblClk(EvMouse)</h3>

```cj
func onLButtonDblClk(e: EvMouse): Unit
```
客户区双击鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onlbuttondownevmouse">func onLButtonDown(EvMouse)</h3>

```cj
func onLButtonDown(e: EvMouse): Unit
```
客户区按下鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onlbuttonupevmouse">func onLButtonUp(EvMouse)</h3>

```cj
func onLButtonUp(e: EvMouse): Unit
```
客户区释放鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmbuttondblclkevmouse">func onMButtonDblClk(EvMouse)</h3>

```cj
func onMButtonDblClk(e: EvMouse): Unit
```
客户区双击鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmbuttondownevmouse">func onMButtonDown(EvMouse)</h3>

```cj
func onMButtonDown(e: EvMouse): Unit
```
客户区按下鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmbuttonupevmouse">func onMButtonUp(EvMouse)</h3>

```cj
func onMButtonUp(e: EvMouse): Unit
```
客户区释放鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmdiactivateevmdihwnd">func onMDIActivate(EvMDIHwnd)</h3>

```cj
func onMDIActivate(e: EvMDIHwnd): Unit
```
MDI窗口激活

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||

<h3 id="func-onmdicascadeevmdidistributed">func onMDICascade(EvMDIDistributed)</h3>

```cj
func onMDICascade(e: EvMDIDistributed): Bool
```
MDI 子窗口层叠

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIDistributed||

<h3 id="func-onmdicreateevmdicreate">func onMDICreate(EvMDICreate)</h3>

```cj
func onMDICreate(e: EvMDICreate): Bool
```
MDI窗口创建

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDICreate||

<h3 id="func-onmdidestroyevmdihwnd">func onMDIDestroy(EvMDIHwnd)</h3>

```cj
func onMDIDestroy(e: EvMDIHwnd): Unit
```
MDI窗口销毁

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||

<h3 id="func-onmdigetactiveevcore">func onMDIGetActive(EvCore)</h3>

```cj
func onMDIGetActive(e: EvCore): RgfHwnd
```
检索活动 MDI 子窗口的句柄

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onmdiiconarrangeevcore">func onMDIIconArrange(EvCore)</h3>

```cj
func onMDIIconArrange(e: EvCore): Unit
```
MDI 客户端窗口排列所有最小化的 MDI 子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onmdimaximizeevmdihwnd">func onMDIMaximize(EvMDIHwnd)</h3>

```cj
func onMDIMaximize(e: EvMDIHwnd): Unit
```
MDI客户端窗口最大化 MDI 子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||

<h3 id="func-onmdinextevmdinext">func onMDINext(EvMDINext)</h3>

```cj
func onMDINext(e: EvMDINext): Unit
```
MDI激活下一个或上一个子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDINext||

<h3 id="func-onmdirefreshmenuevcore">func onMDIRefreshMenu(EvCore)</h3>

```cj
func onMDIRefreshMenu(e: EvCore): CPointer < Unit >
```
刷新MDI框架窗口菜单

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onmdirestoreevmdihwnd">func onMDIRestore(EvMDIHwnd)</h3>

```cj
func onMDIRestore(e: EvMDIHwnd): Unit
```
MDI窗口恢复

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||

<h3 id="func-onmdisetmenuevmdisetmenu">func onMDISetMenu(EvMDISetMenu)</h3>

```cj
func onMDISetMenu(e: EvMDISetMenu): CPointer < Unit >
```
MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDISetMenu||

<h3 id="func-onmditileevmdidistributed">func onMDITile(EvMDIDistributed)</h3>

```cj
func onMDITile(e: EvMDIDistributed): Bool
```
MDI 子窗口平铺

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMDIDistributed||

<h3 id="func-onmeasureitemevmeasureitem">func onMeasureItem(EvMeasureItem)</h3>

```cj
func onMeasureItem(e: EvMeasureItem): Bool
```
通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMeasureItem||

<h3 id="func-onmenucharevmenuchar">func onMenuChar(EvMenuChar)</h3>

```cj
func onMenuChar(e: EvMenuChar): EmMenuCharRet
```
当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuChar||

<h3 id="func-onmenucommandevmenuidx">func onMenuCommand(EvMenuIdx)</h3>

```cj
func onMenuCommand(e: EvMenuIdx): Unit
```
当用户从菜单进行选择时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||

<h3 id="func-onmenudragevmenuidx">func onMenuDrag(EvMenuIdx)</h3>

```cj
func onMenuDrag(e: EvMenuIdx): EmMenuDragRet
```
当用户拖动菜单项时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||

<h3 id="func-onmenugetobjectevmenugetobject">func onMenuGetObject(EvMenuGetObject)</h3>

```cj
func onMenuGetObject(e: EvMenuGetObject): EmMenuGetObjectRet
```
当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuGetObject||

<h3 id="func-onmenurbuttonupevmenuidx">func onMenuRButtonUp(EvMenuIdx)</h3>

```cj
func onMenuRButtonUp(e: EvMenuIdx): Unit
```
菜单上释放鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||

<h3 id="func-onmenuselectevmenuselect">func onMenuSelect(EvMenuSelect)</h3>

```cj
func onMenuSelect(e: EvMenuSelect): Unit
```
选择菜单

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMenuSelect||

<h3 id="func-onmouseactivateevmouseactivate">func onMouseActivate(EvMouseActivate)</h3>

```cj
func onMouseActivate(e: EvMouseActivate): EmMouseActivate
```
鼠标激活窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouseActivate||

<h3 id="func-onmousehwheelevmousewheel">func onMouseHWheel(EvMouseWheel)</h3>

```cj
func onMouseHWheel(e: EvMouseWheel): Unit
```
当鼠标水平滚轮倾斜或旋转时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouseWheel||

<h3 id="func-onmousehoverevmouse">func onMouseHover(EvMouse)</h3>

```cj
func onMouseHover(e: EvMouse): Unit
```
当光标将鼠标悬停在窗口的工作区上时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmouseleaveevcore">func onMouseLeave(EvCore)</h3>

```cj
func onMouseLeave(e: EvCore): Unit
```
当光标离开指定注册的窗口工作区上时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onmousemoveevmouse">func onMouseMove(EvMouse)</h3>

```cj
func onMouseMove(e: EvMouse): Unit
```
客户区光标移动

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onmousewheelevmousewheel">func onMouseWheel(EvMouseWheel)</h3>

```cj
func onMouseWheel(e: EvMouseWheel): Unit
```
当鼠标滚轮倾斜或旋转时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouseWheel||

<h3 id="func-onmoveevmove">func onMove(EvMove)</h3>

```cj
func onMove(e: EvMove): Unit
```
窗口移动

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMove||

<h3 id="func-onmovingevmoving">func onMoving(EvMoving)</h3>

```cj
func onMoving(e: EvMoving): Unit
```
窗口正在移动中

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMoving||

<h3 id="func-onnccreateevcreate">func onNCCreate(EvCreate)</h3>

```cj
func onNCCreate(e: EvCreate): Bool
```
窗口非客户区创建

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCreate||

<h3 id="func-onncdestroyevcore">func onNCDestroy(EvCore)</h3>

```cj
func onNCDestroy(e: EvCore): Unit
```
窗口非客户区销毁

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onncactivateevncactivate">func onNcActivate(EvNcActivate)</h3>

```cj
func onNcActivate(e: EvNcActivate): Bool
```
非客户区激活

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcActivate||

<h3 id="func-onnchittestevnchittest">func onNcHitTest(EvNcHitTest)</h3>

```cj
func onNcHitTest(e: EvNcHitTest): EmHitTest
```
非客户区命中测试

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcHitTest||

<h3 id="func-onnclbuttondblclkevncmouse">func onNcLButtonDblClk(EvNcMouse)</h3>

```cj
func onNcLButtonDblClk(e: EvNcMouse): Unit
```
非客户区双击鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onnclbuttondownevncmouse">func onNcLButtonDown(EvNcMouse)</h3>

```cj
func onNcLButtonDown(e: EvNcMouse): Unit
```
非客户区按下鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onnclbuttonupevncmouse">func onNcLButtonUp(EvNcMouse)</h3>

```cj
func onNcLButtonUp(e: EvNcMouse): Unit
```
非客户区释放鼠标左键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncmbuttondblclkevncmouse">func onNcMButtonDblClk(EvNcMouse)</h3>

```cj
func onNcMButtonDblClk(e: EvNcMouse): Unit
```
非客户区双击鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncmbuttondownevncmouse">func onNcMButtonDown(EvNcMouse)</h3>

```cj
func onNcMButtonDown(e: EvNcMouse): Unit
```
非客户区按下鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncmbuttonupevncmouse">func onNcMButtonUp(EvNcMouse)</h3>

```cj
func onNcMButtonUp(e: EvNcMouse): Unit
```
非客户区释放鼠标中键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncmousehoverevncmousehit">func onNcMouseHover(EvNcMouseHit)</h3>

```cj
func onNcMouseHover(e: EvNcMouseHit): Unit
```
当光标将鼠标悬停在窗口的非工作区上时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouseHit||

<h3 id="func-onncmouseleaveevcore">func onNcMouseLeave(EvCore)</h3>

```cj
func onNcMouseLeave(e: EvCore): Unit
```
当光标离开指定注册的窗口非工作区上时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onncmousemoveevncmouse">func onNcMouseMove(EvNcMouse)</h3>

```cj
func onNcMouseMove(e: EvNcMouse): Unit
```
非客户区光标移动

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncpaintevncpaint">func onNcPaint(EvNcPaint)</h3>

```cj
func onNcPaint(e: EvNcPaint): Unit
```
绘制非客户区

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcPaint||

<h3 id="func-onncpointerdownevncpointer">func onNcPointerDown(EvNcPointer)</h3>

```cj
func onNcPointerDown(e: EvNcPointer): Unit
```
当指针在窗口的非工作区上触摸时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||

<h3 id="func-onncpointerupevncpointer">func onNcPointerUp(EvNcPointer)</h3>

```cj
func onNcPointerUp(e: EvNcPointer): Unit
```
在窗口的非客户端区域上进行触摸的指针断开触摸时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||

<h3 id="func-onncpointerupdateevncpointer">func onNcPointerUpdate(EvNcPointer)</h3>

```cj
func onNcPointerUpdate(e: EvNcPointer): Unit
```
当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||

<h3 id="func-onncrbuttondblclkevncmouse">func onNcRButtonDblClk(EvNcMouse)</h3>

```cj
func onNcRButtonDblClk(e: EvNcMouse): Unit
```
非客户区双击鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncrbuttondownevncmouse">func onNcRButtonDown(EvNcMouse)</h3>

```cj
func onNcRButtonDown(e: EvNcMouse): Unit
```
非客户区按下鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncrbuttonupevncmouse">func onNcRButtonUp(EvNcMouse)</h3>

```cj
func onNcRButtonUp(e: EvNcMouse): Unit
```
非客户区释放鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||

<h3 id="func-onncxbuttondblclkevncxmouse">func onNcXButtonDblClk(EvNcXMouse)</h3>

```cj
func onNcXButtonDblClk(e: EvNcXMouse): Unit
```
非客户区双击鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||

<h3 id="func-onncxbuttondownevncxmouse">func onNcXButtonDown(EvNcXMouse)</h3>

```cj
func onNcXButtonDown(e: EvNcXMouse): Unit
```
非客户区按下鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||

<h3 id="func-onncxbuttonupevncxmouse">func onNcXButtonUp(EvNcXMouse)</h3>

```cj
func onNcXButtonUp(e: EvNcXMouse): Unit
```
非客户区释放鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||

<h3 id="func-onnextdlgctlevnextdlgctl">func onNextDlgCtl(EvNextDlgCtl)</h3>

```cj
func onNextDlgCtl(e: EvNextDlgCtl): Unit
```
发送到对话框过程，以将键盘焦点设置为对话框中的其他控件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNextDlgCtl||

<h3 id="func-onnextmenuevnextmenu">func onNextMenu(EvNextMenu)</h3>

```cj
func onNextMenu(e: EvNextMenu): Unit
```
使用向右键或向左键在菜单栏和系统菜单之间切换时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNextMenu||

<h3 id="func-onnotifyevcore">func onNotify(EvCore)</h3>

```cj
func onNotify(e: EvCore): Int64
```
消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onnotifyformatevnotifyformat">func onNotifyFormat(EvNotifyFormat)</h3>

```cj
func onNotifyFormat(e: EvNotifyFormat): EmNotifyRtv
```
确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvNotifyFormat||

<h3 id="func-onpaintclipboardevpaintclipboard">func onPaintClipboard(EvPaintClipboard)</h3>

```cj
func onPaintClipboard(e: EvPaintClipboard): Unit
```
当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPaintClipboard||

<h3 id="func-onpallettechangedevpallette">func onPalletteChanged(EvPallette)</h3>

```cj
func onPalletteChanged(e: EvPallette): Unit
```
在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPallette||

<h3 id="func-onpalletteischangingevpallette">func onPalletteIsChanging(EvPallette)</h3>

```cj
func onPalletteIsChanging(e: EvPallette): Unit
```
通知应用程序应用程序将实现其逻辑调色板

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPallette||

<h3 id="func-onparentnotifyevparentnotify">func onParentNotify(EvParentNotify)</h3>

```cj
func onParentNotify(e: EvParentNotify): Unit
```
当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvParentNotify||

<h3 id="func-onpasteevcore">func onPaste(EvCore)</h3>

```cj
func onPaste(e: EvCore): Unit
```
从剪贴板粘贴

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointeractivateevpointeractivate">func onPointerActivate(EvPointerActivate)</h3>

```cj
func onPointerActivate(e: EvPointerActivate): EmPointerActivate
```
当触摸点指针激活窗口时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointerActivate||

<h3 id="func-onpointercapturechangedevpointercapturechanged">func onPointerCaptureChanged(EvPointerCaptureChanged)</h3>

```cj
func onPointerCaptureChanged(e: EvPointerCaptureChanged): Unit
```
当触摸点指针被窗口捕获时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointerCaptureChanged||

<h3 id="func-onpointerdevicechangeevcore">func onPointerDeviceChange(EvCore)</h3>

```cj
func onPointerDeviceChange(e: EvCore): Unit
```
当附加了数字化器的监视器的设置发生更改时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerdeviceinrangeevcore">func onPointerDeviceInRange(EvCore)</h3>

```cj
func onPointerDeviceInRange(e: EvCore): Unit
```
在输入数字化器的监视器的范围内检测到指针设备时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerdeviceoutofrangeevcore">func onPointerDeviceOutOfRange(EvCore)</h3>

```cj
func onPointerDeviceOutOfRange(e: EvCore): Unit
```
当设备离开输入数字化器的监视器的范围时时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerdownevpointer">func onPointerDown(EvPointer)</h3>

```cj
func onPointerDown(e: EvPointer): Unit
```
当指针在窗口的工作区上触摸时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointer||

<h3 id="func-onpointerenterevpointer">func onPointerEnter(EvPointer)</h3>

```cj
func onPointerEnter(e: EvPointer): Unit
```
当触摸点指针进入时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointer||

<h3 id="func-onpointerhwheelevpointerwheel">func onPointerHWheel(EvPointerWheel)</h3>

```cj
func onPointerHWheel(e: EvPointerWheel): Unit
```
在水平滚轮旋转时，使用前台键盘焦点发布到窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointerWheel||

<h3 id="func-onpointerhittestevcore">func onPointerHitTest(EvCore)</h3>

```cj
func onPointerHitTest(e: EvCore): Unit
```
首次检测到指针输入时发送到窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerleaveevpointer">func onPointerLeave(EvPointer)</h3>

```cj
func onPointerLeave(e: EvPointer): Unit
```
当触摸点指针离开时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointer||

<h3 id="func-onpointerroutedawayevcore">func onPointerRoutedAway(EvCore)</h3>

```cj
func onPointerRoutedAway(e: EvCore): Unit
```
当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerroutedreleasedevcore">func onPointerRoutedReleased(EvCore)</h3>

```cj
func onPointerRoutedReleased(e: EvCore): Unit
```
在当前进程上收到 PointerUp 消息时，发送到所有进程

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerroutedtoevcore">func onPointerRoutedTo(EvCore)</h3>

```cj
func onPointerRoutedTo(e: EvCore): Unit
```
在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onpointerupevpointer">func onPointerUp(EvPointer)</h3>

```cj
func onPointerUp(e: EvPointer): Unit
```
在窗口的客户端区域上进行触摸的指针断开触摸时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointer||

<h3 id="func-onpointerupdateevpointer">func onPointerUpdate(EvPointer)</h3>

```cj
func onPointerUpdate(e: EvPointer): Unit
```
当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointer||

<h3 id="func-onpointerwheelevpointerwheel">func onPointerWheel(EvPointerWheel)</h3>

```cj
func onPointerWheel(e: EvPointerWheel): Unit
```
旋转滚轮时，使用前台键盘焦点发布到窗口

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPointerWheel||

<h3 id="func-onpowerbroadcastevpowerbroadcast">func onPowerBroadcast(EvPowerBroadcast)</h3>

```cj
func onPowerBroadcast(e: EvPowerBroadcast): Unit
```
通知应用程序发生了某个电源管理事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPowerBroadcast||

<h3 id="func-onprintevprint">func onPrint(EvPrint)</h3>

```cj
func onPrint(e: EvPrint): Unit
```
请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPrint||

<h3 id="func-onprintclientevprint">func onPrintClient(EvPrint)</h3>

```cj
func onPrintClient(e: EvPrint): Unit
```
请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvPrint||

<h3 id="func-onquerydragiconevcore">func onQueryDragIcon(EvCore)</h3>

```cj
func onQueryDragIcon(e: EvCore): CPointer < Unit >
```
发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标
应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 
该光标或图标必须与显示驱动程序的分辨率兼容。 
如果应用程序返回 NULL，则系统将显示默认游标</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onqueryendsessionevqueryendsession">func onQueryEndSession(EvQueryEndSession)</h3>

```cj
func onQueryEndSession(e: EvQueryEndSession): Bool
```
当用户选择结束会话或应用程序调用某个系统关闭函数时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvQueryEndSession||

<h3 id="func-onquerynewpaletteevcore">func onQueryNewPalette(EvCore)</h3>

```cj
func onQueryNewPalette(e: EvCore): Bool
```
窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onqueryopenevcore">func onQueryOpen(EvCore)</h3>

```cj
func onQueryOpen(e: EvCore): Bool
```
当用户请求将窗口还原到其以前的大小和位置时，发送到图标

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onqueryuistateevcore">func onQueryUIState(EvCore)</h3>

```cj
func onQueryUIState(e: EvCore): Int64
```
调用以检索窗口的用户界面 (UI) 状态

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
如果焦点指示器和键盘快捷键可见，则返回值为 0
UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。
UISF_HIDEACCEL 0x2 键盘加速键已隐藏。
UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onqueuesyncevcore">func onQueueSync(EvCore)</h3>

```cj
func onQueueSync(e: EvCore): Unit
```
由基于计算机的训练 (CBT) 应用程序发送触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onrbuttondblclkevmouse">func onRButtonDblClk(EvMouse)</h3>

```cj
func onRButtonDblClk(e: EvMouse): Unit
```
客户区双击鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onrbuttondownevmouse">func onRButtonDown(EvMouse)</h3>

```cj
func onRButtonDown(e: EvMouse): Unit
```
客户区按下鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onrbuttonupevmouse">func onRButtonUp(EvMouse)</h3>

```cj
func onRButtonUp(e: EvMouse): Unit
```
客户区释放鼠标右键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvMouse||

<h3 id="func-onrenderallformatsevcore">func onRenderAllFormats(EvCore)</h3>

```cj
func onRenderAllFormats(e: EvCore): Unit
```
如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onrenderformatevrenderformat">func onRenderFormat(EvRenderFormat)</h3>

```cj
func onRenderFormat(e: EvRenderFormat): Unit
```
呈现剪贴板触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvRenderFormat||

<h3 id="func-onsetcursorevsetcursor">func onSetCursor(EvSetCursor)</h3>

```cj
func onSetCursor(e: EvSetCursor): Unit
```
未捕获鼠标输入并且鼠标光标在窗口内移动

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetCursor||

<h3 id="func-onsetfocusevsetfocus">func onSetFocus(EvSetFocus)</h3>

```cj
func onSetFocus(e: EvSetFocus): Unit
```
窗口获得焦点

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetFocus||

<h3 id="func-onsetfontevsetfont">func onSetFont(EvSetFont)</h3>

```cj
func onSetFont(e: EvSetFont): Unit
```
设置控件在绘制文本时要使用的字体

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetFont||

<h3 id="func-onsethotkeyevsethotkey">func onSetHotKey(EvSetHotKey)</h3>

```cj
func onSetHotKey(e: EvSetHotKey): Int64
```
发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -1 函数不成功;热键无效。
返回值 0 函数不成功;窗口无效。
返回值 1 函数成功，并且没有其他窗口具有相同的热键。
返回值 2 函数成功，但另一个窗口已具有相同的热键。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetHotKey||

<h3 id="func-onseticonevseticon">func onSetIcon(EvSetIcon)</h3>

```cj
func onSetIcon(e: EvSetIcon): CPointer < Unit >
```
设置新图标

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetIcon||

<h3 id="func-onsetredrawevsetredraw">func onSetRedraw(EvSetRedraw)</h3>

```cj
func onSetRedraw(e: EvSetRedraw): Unit
```
窗口是否可重绘

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetRedraw||

<h3 id="func-onsettextevsettext">func onSetText(EvSetText)</h3>

```cj
func onSetText(e: EvSetText): Bool
```
窗口设置文本

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSetText||

<h3 id="func-onsettingchangeevsettingchange">func onSettingChange(EvSettingChange)</h3>

```cj
func onSettingChange(e: EvSettingChange): Unit
```
系统在参数设置更改时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSettingChange||

<h3 id="func-onshowwindowevshow">func onShowWindow(EvShow)</h3>

```cj
func onShowWindow(e: EvShow): Unit
```
窗口显示或隐藏

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvShow||

<h3 id="func-onsizeevsize">func onSize(EvSize)</h3>

```cj
func onSize(e: EvSize): Unit
```
窗口尺寸调整

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSize||

<h3 id="func-onsizeclipboardevsizeclipboard">func onSizeClipboard(EvSizeClipboard)</h3>

```cj
func onSizeClipboard(e: EvSizeClipboard): Unit
```
剪贴板查看器尺寸更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSizeClipboard||

<h3 id="func-onsizingevsizing">func onSizing(EvSizing)</h3>

```cj
func onSizing(e: EvSizing): Unit
```
窗口正在调整尺寸中

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSizing||

<h3 id="func-onstylechangedevstylechange">func onStyleChanged(EvStyleChange)</h3>

```cj
func onStyleChanged(e: EvStyleChange): Unit
```
窗口的一个或多个样式已更改时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvStyleChange||

<h3 id="func-onstylechangingevstylechange">func onStyleChanging(EvStyleChange)</h3>

```cj
func onStyleChanging(e: EvStyleChange): Unit
```
将更改窗口的一个或多个样式时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvStyleChange||

<h3 id="func-onsyncpaintevcore">func onSyncPaint(EvCore)</h3>

```cj
func onSyncPaint(e: EvCore): Int64
```
用于同步绘制，同时避免链接独立的 GUI 线程

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onsyscharevchar">func onSysChar(EvChar)</h3>

```cj
func onSysChar(e: EvChar): Unit
```
系统字符输入

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-onsyscolorchangeevcore">func onSysColorChange(EvCore)</h3>

```cj
func onSysColorChange(e: EvCore): Unit
```
系统配色更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onsyscommandevsyscommand">func onSysCommand(EvSysCommand)</h3>

```cj
func onSysCommand(e: EvSysCommand): Int64
```
系统命令触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvSysCommand||

<h3 id="func-onsysdeadcharevchar">func onSysDeadChar(EvChar)</h3>

```cj
func onSysDeadChar(e: EvChar): Unit
```
系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-onsyskeydownevkey">func onSysKeyDown(EvKey)</h3>

```cj
func onSysKeyDown(e: EvKey): Unit
```
系统键按下（当用户释放按住 Alt 键时按下的键）

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-onsyskeyupevkey">func onSysKeyUp(EvKey)</h3>

```cj
func onSysKeyUp(e: EvKey): Unit
```
系统键释放（当用户释放按住 Alt 键时按下的键）

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvKey||

<h3 id="func-ontcardevtcard">func onTCard(EvTCard)</h3>

```cj
func onTCard(e: EvTCard): Unit
```
当用户单击可创作型按钮时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvTCard||

<h3 id="func-onthemechangedevcore">func onThemeChanged(EvCore)</h3>

```cj
func onThemeChanged(e: EvCore): Unit
```
在系统主题更改事件后触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ontimechangeevcore">func onTimeChange(EvCore)</h3>

```cj
func onTimeChange(e: EvCore): Unit
```
系统时间被更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-ontimerevtimer">func onTimer(EvTimer)</h3>

```cj
func onTimer(e: EvTimer): Unit
```
时钟事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvTimer||

<h3 id="func-ontouchevtouch">func onTouch(EvTouch)</h3>

```cj
func onTouch(e: EvTouch): Unit
```
触屏事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvTouch||

<h3 id="func-ontouchhittestingevtouchhittesting">func onTouchHitTesting(EvTouchHitTesting)</h3>

```cj
func onTouchHitTesting(e: EvTouchHitTesting): Int64
```
向下发送到触摸的窗口，以确定最有可能的触摸目标

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvTouchHitTesting||

<h3 id="func-onundoevcore">func onUnDo(EvCore)</h3>

```cj
func onUnDo(e: EvCore): Bool
```
撤销编辑控件的上一次操作

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvCore||

<h3 id="func-onuninitmenupopupevuninitmenupopup">func onUnInitMenuPopup(EvUnInitMenuPopup)</h3>

```cj
func onUnInitMenuPopup(e: EvUnInitMenuPopup): Unit
```
在下拉菜单或子菜单已销毁时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvUnInitMenuPopup||

<h3 id="func-onunicharevchar">func onUniChar(EvChar)</h3>

```cj
func onUniChar(e: EvChar): Unit
```
Unicode字符输入 UTF-32

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvChar||

<h3 id="func-onupdateuistateevuistate">func onUpdateUIState(EvUIState)</h3>

```cj
func onUpdateUIState(e: EvUIState): Unit
```
调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvUIState||

<h3 id="func-onvkeytoitemevvkeytoitem">func onVKeyToItem(EvVKeyToItem)</h3>

```cj
func onVKeyToItem(e: EvVKeyToItem): Int64
```
列表框发送给其所有者，以响应 KeyDown 事件

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>
返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。
返回值 -1 表示列表框应执行默认操作来响应击键。
不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作</p>

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvVKeyToItem||

<h3 id="func-onvscrollevscroll">func onVScroll(EvScroll)</h3>

```cj
func onVScroll(e: EvScroll): Unit
```
垂直滚动条事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvScroll||

<h3 id="func-onvscrollclipboardevscrollclipboard">func onVScrollClipboard(EvScrollClipboard)</h3>

```cj
func onVScrollClipboard(e: EvScrollClipboard): Unit
```
剪贴板查看器垂直滚动条事件

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvScrollClipboard||

<h3 id="func-onwindowposchangedevwindowposchange">func onWindowPosChanged(EvWindowPosChange)</h3>

```cj
func onWindowPosChanged(e: EvWindowPosChange): Unit
```
更改大小、位置或 Z 顺序时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvWindowPosChange||

<h3 id="func-onwindowposchangingevwindowposchange">func onWindowPosChanging(EvWindowPosChange)</h3>

```cj
func onWindowPosChanging(e: EvWindowPosChange): Unit
```
即将更改大小、位置或 Z 顺序时触发

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvWindowPosChange||

<h3 id="func-onwtssessionchangeevwtssessionchange">func onWtsSessionChange(EvWtsSessionChange)</h3>

```cj
func onWtsSessionChange(e: EvWtsSessionChange): Unit
```
通知应用程序会话状态的更改

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvWtsSessionChange||

<h3 id="func-onxbuttondblclkevxmouse">func onXButtonDblClk(EvXMouse)</h3>

```cj
func onXButtonDblClk(e: EvXMouse): Unit
```
客户区双击鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||

<h3 id="func-onxbuttondownevxmouse">func onXButtonDown(EvXMouse)</h3>

```cj
func onXButtonDown(e: EvXMouse): Unit
```
客户区按下鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||

<h3 id="func-onxbuttonupevxmouse">func onXButtonUp(EvXMouse)</h3>

```cj
func onXButtonUp(e: EvXMouse): Unit
```
客户区释放鼠标X键

参数: 

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||

