# 接口

<h2 id="interface-IEvent">interface IEvent</h2>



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
- 代码

```cj
public interface IEvent
```
<h3 id="func-callEventRgfHwndUInt32UInt64Int64">func callEvent(RgfHwnd,UInt32,UInt64,Int64)</h3>

方法 - 调用窗口过程
> 凡是通过此函数传递的消息都会触发相关的方法

- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||
|uMsg|UInt32|窗口消息|
|wParam|UInt64|参数|
|lParam|Int64|参数|
- 返回

|描述|
|---|
|Int64 返回值 , Bool 是否被自定义事件方法处理|
- 代码

```cj
func callEvent(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64):?Int64
```
<h3 id="func-onActivateEvActivate">func onActivate(EvActivate)</h3>

窗口激活
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvActivate||
- 代码

```cj
func onActivate(e: EvActivate): Unit
```
<h3 id="func-onActivateAppEvActivateApp">func onActivateApp(EvActivateApp)</h3>

激活应用状态更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvActivateApp||
- 代码

```cj
func onActivateApp(e: EvActivateApp): Unit
```
<h3 id="func-onAppCommandEvAppCommand">func onAppCommand(EvAppCommand)</h3>

通知窗口用户生成应用程序命令事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvAppCommand||
- 代码

```cj
func onAppCommand(e: EvAppCommand): Unit
```
<h3 id="func-onAskCbFormatNameEvAskCbFormatName">func onAskCbFormatName(EvAskCbFormatName)</h3>

剪贴板查看器窗口发送给剪贴板所有者
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvAskCbFormatName||
- 代码

```cj
func onAskCbFormatName(e: EvAskCbFormatName): Unit
```
<h3 id="func-onCalcSizeEvCalcSize">func onCalcSize(EvCalcSize)</h3>

在必须计算窗口工作区的大小和位置时触发
> 当 e.calcValidRects 为 true 时，需要返回以下值之一或组合WVR_ALIGNTOP 0x0010 指定保留窗口的工作区，并与窗口新位置的顶部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。WVR_ALIGNRIGHT 0x0080 指定保留窗口的工作区，并与窗口新位置的右侧对齐。 例如，若要将工作区与右下角对齐，请返回 WVR_ALIGNRIGHT 和WVR_ALIGNBOTTOM值。WVR_ALIGNLEFT 0x0020 指定保留窗口的工作区，并与窗口新位置的左侧对齐。 例如，若要将工作区与左下角对齐，请返回 WVR_ALIGNLEFT 和 WVR_ALIGNBOTTOM 值。WVR_ALIGNBOTTOM 0x0040 指定保留窗口的工作区，并与窗口新位置的底部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。WVR_HREDRAW 0x0100 与除 WVR_VALIDRECTS以外的任何其他值结合使用，如果客户端矩形水平更改大小，则窗口将完全重新绘制。 此值类似于 CS_HREDRAW 类样式WVR_VREDRAW 0x0200 如果客户端矩形垂直更改大小，则与其他任何值（ WVR_VALIDRECTS除外）结合使用会导致完全重绘窗口。 此值类似于 CS_VREDRAW 类样式WVR_REDRAW 0x0300 此值会导致重新绘制整个窗口。 它是 WVR_HREDRAW 和 WVR_VREDRAW 值的组合。WVR_VALIDRECTS 0x0400 此值指示从WM_NCCALCSIZE返回时，由NCCALCSIZE_PARAMS结构的rgrc[1] 和 rgrc[2] 成员指定的矩形分别包含有效的目标矩形和源区域矩形。 系统将合并这些矩形，以计算要保留的窗口面积。 系统会复制源矩形内窗口图像的任何部分，并将图像剪辑到目标矩形。 这两个矩形都采用父相对坐标或屏幕相对坐标。 此标志不能与任何其他标志组合使用。此返回值允许应用程序实现更详细的工作区保留策略，例如居中或保留工作区的子集。

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCalcSize||
- 代码

```cj
func onCalcSize(e: EvCalcSize): Int64
```
<h3 id="func-onCancelModeEvCore">func onCancelMode(EvCore)</h3>

取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onCancelMode(e: EvCore): Unit
```
<h3 id="func-onCaptureChangedEvCaptureChanged">func onCaptureChanged(EvCaptureChanged)</h3>

丢失鼠标捕获时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCaptureChanged||
- 代码

```cj
func onCaptureChanged(e: EvCaptureChanged): Unit
```
<h3 id="func-onChangeCbChainEvChangeCbChain">func onChangeCbChain(EvChangeCbChain)</h3>

从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChangeCbChain||
- 代码

```cj
func onChangeCbChain(e: EvChangeCbChain): Unit
```
<h3 id="func-onChangeUIStateEvUIState">func onChangeUIState(EvUIState)</h3>

在应更改用户界面 (UI) 状态时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvUIState||
- 代码

```cj
func onChangeUIState(e: EvUIState): Unit
```
<h3 id="func-onCharEvChar">func onChar(EvChar)</h3>

字符输入
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onChar(e: EvChar): Unit
```
<h3 id="func-onChildActivateEvCore">func onChildActivate(EvCore)</h3>

如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onChildActivate(e: EvCore): Unit
```
<h3 id="func-onClearEvCore">func onClear(EvCore)</h3>

清除当前选择
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onClear(e: EvCore): Unit
```
<h3 id="func-onClipboardUpdateEvCore">func onClipboardUpdate(EvCore)</h3>

剪贴板的内容发生更改时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onClipboardUpdate(e: EvCore): Unit
```
<h3 id="func-onClossEvCore">func onCloss(EvCore)</h3>

获取字符串长度
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onCloss(e: EvCore): Unit
```
<h3 id="func-onCommandEvCore">func onCommand(EvCore)</h3>

命令触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onCommand(e: EvCore): Int64
```
<h3 id="func-onCompactingEvCompacting">func onCompacting(EvCompacting)</h3>

系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCompacting||
- 代码

```cj
func onCompacting(e: EvCompacting): Unit
```
<h3 id="func-onCompareItemEvCompareItem">func onCompareItem(EvCompareItem)</h3>

新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCompareItem||
- 代码

```cj
func onCompareItem(e: EvCompareItem): EmCompare
```
<h3 id="func-onContextMenuEvContextMenu">func onContextMenu(EvContextMenu)</h3>

通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvContextMenu||
- 代码

```cj
func onContextMenu(e: EvContextMenu): Unit
```
<h3 id="func-onCopyEvCore">func onCopy(EvCore)</h3>

复制到剪贴板
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onCopy(e: EvCore): Unit
```
<h3 id="func-onCopyDataEvCopyData">func onCopyData(EvCopyData)</h3>

将数据从一个应用程序复制到另一个应用程序
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCopyData||
- 代码

```cj
func onCopyData(e: EvCopyData): Bool
```
<h3 id="func-onCreateEvCreate">func onCreate(EvCreate)</h3>

窗口创建
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCreate||
- 代码

```cj
func onCreate(e: EvCreate): Bool
```
<h3 id="func-onCtlColorBtnEvCtlColor">func onCtlColorBtn(EvCtlColor)</h3>

在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorBtn(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorDlgEvCtlColor">func onCtlColorDlg(EvCtlColor)</h3>

在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorDlg(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorEditEvCtlColor">func onCtlColorEdit(EvCtlColor)</h3>

在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorEdit(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorListBoxEvCtlColor">func onCtlColorListBox(EvCtlColor)</h3>

在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorListBox(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorMsgBoxEvCtlColor">func onCtlColorMsgBox(EvCtlColor)</h3>

在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorMsgBox(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorScrollBarEvCtlColor">func onCtlColorScrollBar(EvCtlColor)</h3>

在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorScrollBar(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCtlColorStaticEvCtlColor">func onCtlColorStatic(EvCtlColor)</h3>

在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCtlColor||
- 代码

```cj
func onCtlColorStatic(e: EvCtlColor): CPointer < Unit >
```
<h3 id="func-onCutEvCore">func onCut(EvCore)</h3>

剪切到剪贴板
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onCut(e: EvCore): Unit
```
<h3 id="func-onDeadCharEvChar">func onDeadChar(EvChar)</h3>

死键字符输入
> （死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onDeadChar(e: EvChar): Unit
```
<h3 id="func-onDeleteItemEvDeleteItem">func onDeleteItem(EvDeleteItem)</h3>

框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDeleteItem||
- 代码

```cj
func onDeleteItem(e: EvDeleteItem): Bool
```
<h3 id="func-onDestroyEvCore">func onDestroy(EvCore)</h3>

窗口销毁
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDestroy(e: EvCore): Unit
```
<h3 id="func-onDestroyClipboardEvCore">func onDestroyClipboard(EvCore)</h3>

当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDestroyClipboard(e: EvCore): Unit
```
<h3 id="func-onDevModeChangeEvDevModeChange">func onDevModeChange(EvDevModeChange)</h3>

在用户更改设备模式设置时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDevModeChange||
- 代码

```cj
func onDevModeChange(e: EvDevModeChange): Unit
```
<h3 id="func-onDeviceChangeEvDeviceChange">func onDeviceChange(EvDeviceChange)</h3>

通知应用程序设备或计算机的硬件配置发生更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDeviceChange||
- 代码

```cj
func onDeviceChange(e: EvDeviceChange): Bool
```
<h3 id="func-onDisplayChangeEvDisplayChange">func onDisplayChange(EvDisplayChange)</h3>

系统显示分辨率更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDisplayChange||
- 代码

```cj
func onDisplayChange(e: EvDisplayChange): Unit
```
<h3 id="func-onDpiChangedEvDpiChanged">func onDpiChanged(EvDpiChanged)</h3>

DPI 已更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDpiChanged||
- 代码

```cj
func onDpiChanged(e: EvDpiChanged): Unit
```
<h3 id="func-onDpiChangedAfterParentEvCore">func onDpiChangedAfterParent(EvCore)</h3>

DPI 已更改后所有子组件触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDpiChangedAfterParent(e: EvCore): Unit
```
<h3 id="func-onDpiChangedBeforeParentEvCore">func onDpiChangedBeforeParent(EvCore)</h3>

DPI 已更改前所有子组件触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDpiChangedBeforeParent(e: EvCore): Unit
```
<h3 id="func-onDrawClipboardEvCore">func onDrawClipboard(EvCore)</h3>

当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDrawClipboard(e: EvCore): Unit
```
<h3 id="func-onDrawItemEvDrawItem">func onDrawItem(EvDrawItem)</h3>

当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDrawItem||
- 代码

```cj
func onDrawItem(e: EvDrawItem): Bool
```
<h3 id="func-onDropFilesEvDropFiles">func onDropFiles(EvDropFiles)</h3>

当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDropFiles||
- 代码

```cj
func onDropFiles(e: EvDropFiles): Unit
```
<h3 id="func-onDwmColorizationColorChangedEvDwmColorizationColorChanged">func onDwmColorizationColorChanged(EvDwmColorizationColorChanged)</h3>

通知所有顶级窗口着色颜色已更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDwmColorizationColorChanged||
- 代码

```cj
func onDwmColorizationColorChanged(e: EvDwmColorizationColorChanged): Unit
```
<h3 id="func-onDwmCompositionChangedEvCore">func onDwmCompositionChanged(EvCore)</h3>

桌面窗口管理器 (DWM) 组合已启用或禁用时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDwmCompositionChanged(e: EvCore): Unit
```
<h3 id="func-onDwmNcRenderingChangedEvDwmNcRenderingChanged">func onDwmNcRenderingChanged(EvDwmNcRenderingChanged)</h3>

桌面窗口管理器 (DWM) 组合已启用或禁用时触发（在非工作区呈现策略更改时发送）
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDwmNcRenderingChanged||
- 代码

```cj
func onDwmNcRenderingChanged(e: EvDwmNcRenderingChanged): Unit
```
<h3 id="func-onDwmSendIconicLivePreviewBitmapEvCore">func onDwmSendIconicLivePreviewBitmap(EvCore)</h3>

指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onDwmSendIconicLivePreviewBitmap(e: EvCore): Unit
```
<h3 id="func-onDwmSendIconicThumbnailEvDwmSendIconicThumbnail">func onDwmSendIconicThumbnail(EvDwmSendIconicThumbnail)</h3>

指示窗口提供一个静态位图，用作该窗口的缩略图表示形式
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDwmSendIconicThumbnail||
- 代码

```cj
func onDwmSendIconicThumbnail(e: EvDwmSendIconicThumbnail): Unit
```
<h3 id="func-onDwmWindowMaximizedChangeEvDwmWindowMaximizedChange">func onDwmWindowMaximizedChange(EvDwmWindowMaximizedChange)</h3>

当桌面窗口管理器 (DWM) 组合窗口最大化时发送
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvDwmWindowMaximizedChange||
- 代码

```cj
func onDwmWindowMaximizedChange(e: EvDwmWindowMaximizedChange): Unit
```
<h3 id="func-onEnableEvEnable">func onEnable(EvEnable)</h3>

窗口启用或禁用
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvEnable||
- 代码

```cj
func onEnable(e: EvEnable): Unit
```
<h3 id="func-onEndSessionEvEndSession">func onEndSession(EvEndSession)</h3>

系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvEndSession||
- 代码

```cj
func onEndSession(e: EvEndSession): Unit
```
<h3 id="func-onEnterIdleEvEnterIdle">func onEnterIdle(EvEnterIdle)</h3>

对话框或消息框进入空闲状态
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvEnterIdle||
- 代码

```cj
func onEnterIdle(e: EvEnterIdle): Unit
```
<h3 id="func-onEnterMenuLoopEvMenuLoop">func onEnterMenuLoop(EvMenuLoop)</h3>

进入菜单模式循环后触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuLoop||
- 代码

```cj
func onEnterMenuLoop(e: EvMenuLoop): Unit
```
<h3 id="func-onEnterSizeMoveEvCore">func onEnterSizeMove(EvCore)</h3>

进入窗口移动或缩放周期
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onEnterSizeMove(e: EvCore): Unit
```
<h3 id="func-onExitMenuLoopEvMenuLoop">func onExitMenuLoop(EvMenuLoop)</h3>

退出菜单模式循环后触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuLoop||
- 代码

```cj
func onExitMenuLoop(e: EvMenuLoop): Unit
```
<h3 id="func-onExitSizeMoveEvCore">func onExitSizeMove(EvCore)</h3>

退出窗口移动或缩放周期
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onExitSizeMove(e: EvCore): Unit
```
<h3 id="func-onFontChangeEvCore">func onFontChange(EvCore)</h3>

系统字体资源更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onFontChange(e: EvCore): Unit
```
<h3 id="func-onGestureEvGesture">func onGesture(EvGesture)</h3>

手势触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGesture||
- 代码

```cj
func onGesture(e: EvGesture): Unit
```
<h3 id="func-onGestureNotifyEvGestureNotify">func onGestureNotify(EvGestureNotify)</h3>

本消息可设置手势配置
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGestureNotify||
- 代码

```cj
func onGestureNotify(e: EvGestureNotify): Unit
```
<h3 id="func-onGetDlgCodeEvGetDlgCode">func onGetDlgCode(EvGetDlgCode)</h3>

针对控件进行调用，以便控件可以自己处理箭头键和 TAB 键输入
> DLGC_BUTTON 0x2000 按钮。DLGC_DEFPUSHBUTTON 0x0010 默认按下按钮。DLGC_HASSETSEL 0x0008 EM_SETSEL 消息。DLGC_RADIOBUTTON 0x0040 单选按钮。DLGC_STATIC 0x0100 静态控件。DLGC_UNDEFPUSHBUTTON 0x0020 非默认的按下按钮。DLGC_WANTALLKEYS 0x0004 所有键盘输入。DLGC_WANTARROWS 0x0001 方向键。DLGC_WANTCHARS 0x0080 WM_CHAR 消息。DLGC_WANTMESSAGE 0x0004 所有键盘输入 (应用程序将此消息在 MSG 结构中传递给控件) 。DLGC_WANTTAB 0x0002

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetDlgCode||
- 代码

```cj
func onGetDlgCode(e: EvGetDlgCode): Int64
```
<h3 id="func-onGetDpiScaledSizeEvGetDpiScaledSize">func onGetDpiScaledSize(EvGetDpiScaledSize)</h3>

操作系统告知窗口的大小将调整为默认值以外的其他尺寸
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetDpiScaledSize||
- 代码

```cj
func onGetDpiScaledSize(e: EvGetDpiScaledSize): Bool
```
<h3 id="func-onGetFontEvCore">func onGetFont(EvCore)</h3>

获取控件在绘制文本时要使用的字体
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onGetFont(e: EvCore): CPointer < Unit >
```
<h3 id="func-onGetHotKeyEvCore">func onGetHotKey(EvCore)</h3>

发送确定与窗口关联的热键
> 返回值 -1 函数不成功;热键无效。返回值 0 函数不成功;窗口无效。返回值 1 函数成功，并且没有其他窗口具有相同的热键。返回值 2 函数成功，但另一个窗口已具有相同的热键。

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onGetHotKey(e: EvCore): Int64
```
<h3 id="func-onGetIconEvGetIcon">func onGetIcon(EvGetIcon)</h3>

获取图标
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetIcon||
- 代码

```cj
func onGetIcon(e: EvGetIcon): CPointer < Unit >
```
<h3 id="func-onGetMinMaxInfoEvGetMinMaxInfo">func onGetMinMaxInfo(EvGetMinMaxInfo)</h3>

当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetMinMaxInfo||
- 代码

```cj
func onGetMinMaxInfo(e: EvGetMinMaxInfo): Unit
```
<h3 id="func-onGetObjectEvGetObject">func onGetObject(EvGetObject)</h3>

请求获取对象
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetObject||
- 代码

```cj
func onGetObject(e: EvGetObject): Int64
```
<h3 id="func-onGetTextEvGetText">func onGetText(EvGetText)</h3>

获取窗口指定长度字符串
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetText||
- 代码

```cj
func onGetText(e: EvGetText): Int64
```
<h3 id="func-onGetTextlengthEvCore">func onGetTextlength(EvCore)</h3>

获取字符串长度
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onGetTextlength(e: EvCore): Int64
```
<h3 id="func-onGetTitleBarInfoExEvGetTitleBarInfoEx">func onGetTitleBarInfoEx(EvGetTitleBarInfoEx)</h3>

发送请求扩展标题栏信息
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvGetTitleBarInfoEx||
- 代码

```cj
func onGetTitleBarInfoEx(e: EvGetTitleBarInfoEx): Unit
```
<h3 id="func-onHScrollEvScroll">func onHScroll(EvScroll)</h3>

水平滚动条事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvScroll||
- 代码

```cj
func onHScroll(e: EvScroll): Unit
```
<h3 id="func-onHScrollClipboardEvScrollClipboard">func onHScrollClipboard(EvScrollClipboard)</h3>

剪贴板查看器水平滚动条事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvScrollClipboard||
- 代码

```cj
func onHScrollClipboard(e: EvScrollClipboard): Unit
```
<h3 id="func-onHelpEvHelp">func onHelp(EvHelp)</h3>

用户按下 F1 打开帮助
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvHelp||
- 代码

```cj
func onHelp(e: EvHelp): Unit
```
<h3 id="func-onHotKeyEvHotKey">func onHotKey(EvHotKey)</h3>

当用户按下注册的热键时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvHotKey||
- 代码

```cj
func onHotKey(e: EvHotKey): Unit
```
<h3 id="func-onImeCharEvChar">func onImeChar(EvChar)</h3>

IME 字符输入
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onImeChar(e: EvChar): Unit
```
<h3 id="func-onImeCompositionEvImeComposition">func onImeComposition(EvImeComposition)</h3>

当输入法因击键而更改组合状态时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvImeComposition||
- 代码

```cj
func onImeComposition(e: EvImeComposition): Unit
```
<h3 id="func-onImeCompositionFullEvCore">func onImeCompositionFull(EvCore)</h3>

当 IME 窗口找不到用于扩展合成窗口区域的空间时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeCompositionFull(e: EvCore): Unit
```
<h3 id="func-onImeControlEvCore">func onImeControl(EvCore)</h3>

指示 IME 窗口执行请求的命令
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeControl(e: EvCore): Int64
```
<h3 id="func-onImeEndCompositionEvCore">func onImeEndComposition(EvCore)</h3>

在输入法生成组合字符串之后触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeEndComposition(e: EvCore): Unit
```
<h3 id="func-onImeKeyDownEvKey">func onImeKeyDown(EvKey)</h3>

IME 键按下
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onImeKeyDown(e: EvKey): Unit
```
<h3 id="func-onImeKeyUpEvKey">func onImeKeyUp(EvKey)</h3>

IME 键释放
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onImeKeyUp(e: EvKey): Unit
```
<h3 id="func-onImeNotifyEvCore">func onImeNotify(EvCore)</h3>

通知其输入法窗口变动的消息
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeNotify(e: EvCore): Int64
```
<h3 id="func-onImeRequestEvCore">func onImeRequest(EvCore)</h3>

提供 IME 命令和请求信息
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeRequest(e: EvCore): Int64
```
<h3 id="func-onImeSelectEvImeSelect">func onImeSelect(EvImeSelect)</h3>

当操作系统即将更改当前 IME 时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvImeSelect||
- 代码

```cj
func onImeSelect(e: EvImeSelect): Unit
```
<h3 id="func-onImeSetContextEvImeSetContext">func onImeSetContext(EvImeSetContext)</h3>

激活窗口时发送到输入法应用程序
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvImeSetContext||
- 代码

```cj
func onImeSetContext(e: EvImeSetContext): Int64
```
<h3 id="func-onImeStartCompositionEvCore">func onImeStartComposition(EvCore)</h3>

在输入法生成组合字符串之前立即触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onImeStartComposition(e: EvCore): Unit
```
<h3 id="func-onInitDialogEvInitDialog">func onInitDialog(EvInitDialog)</h3>

初始化对话框触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInitDialog||
- 代码

```cj
func onInitDialog(e: EvInitDialog): Bool
```
<h3 id="func-onInitMenuEvInitMenu">func onInitMenu(EvInitMenu)</h3>

当菜单即将变为活动状态时发送
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInitMenu||
- 代码

```cj
func onInitMenu(e: EvInitMenu): Unit
```
<h3 id="func-onInitMenuPopupEvInitMenuPopup">func onInitMenuPopup(EvInitMenuPopup)</h3>

弹出菜单即将变为获得状态
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInitMenuPopup||
- 代码

```cj
func onInitMenuPopup(e: EvInitMenuPopup): Unit
```
<h3 id="func-onInputEvInput">func onInput(EvInput)</h3>

窗口正在获取原始输入
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInput||
- 代码

```cj
func onInput(e: EvInput): Unit
```
<h3 id="func-onInputDeviceChangeEvInputDeviceChange">func onInputDeviceChange(EvInputDeviceChange)</h3>

注册接收原始输入的窗口会触发此方法
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInputDeviceChange||
- 代码

```cj
func onInputDeviceChange(e: EvInputDeviceChange): Unit
```
<h3 id="func-onInputLangChangeEvInputLangChange">func onInputLangChange(EvInputLangChange)</h3>

更改应用程序的输入语言后触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInputLangChange||
- 代码

```cj
func onInputLangChange(e: EvInputLangChange): Unit
```
<h3 id="func-onInputLangChangeRequestEvInputLangChangeRequest">func onInputLangChangeRequest(EvInputLangChangeRequest)</h3>

当用户选择新的输入语言时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvInputLangChangeRequest||
- 代码

```cj
func onInputLangChangeRequest(e: EvInputLangChangeRequest): Unit
```
<h3 id="func-onKeyDownEvKey">func onKeyDown(EvKey)</h3>

键按下
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onKeyDown(e: EvKey): Unit
```
<h3 id="func-onKeyUpEvKey">func onKeyUp(EvKey)</h3>

键释放
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onKeyUp(e: EvKey): Unit
```
<h3 id="func-onKillFocusEvKillFocus">func onKillFocus(EvKillFocus)</h3>

窗口失去焦点
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKillFocus||
- 代码

```cj
func onKillFocus(e: EvKillFocus): Unit
```
<h3 id="func-onLButtonDblClkEvMouse">func onLButtonDblClk(EvMouse)</h3>

客户区双击鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onLButtonDblClk(e: EvMouse): Unit
```
<h3 id="func-onLButtonDownEvMouse">func onLButtonDown(EvMouse)</h3>

客户区按下鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onLButtonDown(e: EvMouse): Unit
```
<h3 id="func-onLButtonUpEvMouse">func onLButtonUp(EvMouse)</h3>

客户区释放鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onLButtonUp(e: EvMouse): Unit
```
<h3 id="func-onMButtonDblClkEvMouse">func onMButtonDblClk(EvMouse)</h3>

客户区双击鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onMButtonDblClk(e: EvMouse): Unit
```
<h3 id="func-onMButtonDownEvMouse">func onMButtonDown(EvMouse)</h3>

客户区按下鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onMButtonDown(e: EvMouse): Unit
```
<h3 id="func-onMButtonUpEvMouse">func onMButtonUp(EvMouse)</h3>

客户区释放鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onMButtonUp(e: EvMouse): Unit
```
<h3 id="func-onMDIActivateEvMDIHwnd">func onMDIActivate(EvMDIHwnd)</h3>

MDI窗口激活
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||
- 代码

```cj
func onMDIActivate(e: EvMDIHwnd): Unit
```
<h3 id="func-onMDICascadeEvMDIDistributed">func onMDICascade(EvMDIDistributed)</h3>

MDI 子窗口层叠
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIDistributed||
- 代码

```cj
func onMDICascade(e: EvMDIDistributed): Bool
```
<h3 id="func-onMDICreateEvMDICreate">func onMDICreate(EvMDICreate)</h3>

MDI窗口创建
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDICreate||
- 代码

```cj
func onMDICreate(e: EvMDICreate): Bool
```
<h3 id="func-onMDIDestroyEvMDIHwnd">func onMDIDestroy(EvMDIHwnd)</h3>

MDI窗口销毁
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||
- 代码

```cj
func onMDIDestroy(e: EvMDIHwnd): Unit
```
<h3 id="func-onMDIGetActiveEvCore">func onMDIGetActive(EvCore)</h3>

检索活动 MDI 子窗口的句柄
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onMDIGetActive(e: EvCore): RgfHwnd
```
<h3 id="func-onMDIIconArrangeEvCore">func onMDIIconArrange(EvCore)</h3>

MDI 客户端窗口排列所有最小化的 MDI 子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onMDIIconArrange(e: EvCore): Unit
```
<h3 id="func-onMDIMaximizeEvMDIHwnd">func onMDIMaximize(EvMDIHwnd)</h3>

MDI客户端窗口最大化 MDI 子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||
- 代码

```cj
func onMDIMaximize(e: EvMDIHwnd): Unit
```
<h3 id="func-onMDINextEvMDINext">func onMDINext(EvMDINext)</h3>

MDI激活下一个或上一个子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDINext||
- 代码

```cj
func onMDINext(e: EvMDINext): Unit
```
<h3 id="func-onMDIRefreshMenuEvCore">func onMDIRefreshMenu(EvCore)</h3>

刷新MDI框架窗口菜单
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onMDIRefreshMenu(e: EvCore): CPointer < Unit >
```
<h3 id="func-onMDIRestoreEvMDIHwnd">func onMDIRestore(EvMDIHwnd)</h3>

MDI窗口恢复
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIHwnd||
- 代码

```cj
func onMDIRestore(e: EvMDIHwnd): Unit
```
<h3 id="func-onMDISetMenuEvMDISetMenu">func onMDISetMenu(EvMDISetMenu)</h3>

MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDISetMenu||
- 代码

```cj
func onMDISetMenu(e: EvMDISetMenu): CPointer < Unit >
```
<h3 id="func-onMDITileEvMDIDistributed">func onMDITile(EvMDIDistributed)</h3>

MDI 子窗口平铺
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMDIDistributed||
- 代码

```cj
func onMDITile(e: EvMDIDistributed): Bool
```
<h3 id="func-onMeasureItemEvMeasureItem">func onMeasureItem(EvMeasureItem)</h3>

通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMeasureItem||
- 代码

```cj
func onMeasureItem(e: EvMeasureItem): Bool
```
<h3 id="func-onMenuCharEvMenuChar">func onMenuChar(EvMenuChar)</h3>

当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuChar||
- 代码

```cj
func onMenuChar(e: EvMenuChar): EmMenuCharRet
```
<h3 id="func-onMenuCommandEvMenuIdx">func onMenuCommand(EvMenuIdx)</h3>

当用户从菜单进行选择时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||
- 代码

```cj
func onMenuCommand(e: EvMenuIdx): Unit
```
<h3 id="func-onMenuDragEvMenuIdx">func onMenuDrag(EvMenuIdx)</h3>

当用户拖动菜单项时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||
- 代码

```cj
func onMenuDrag(e: EvMenuIdx): EmMenuDragRet
```
<h3 id="func-onMenuGetObjectEvMenuGetObject">func onMenuGetObject(EvMenuGetObject)</h3>

当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuGetObject||
- 代码

```cj
func onMenuGetObject(e: EvMenuGetObject): EmMenuGetObjectRet
```
<h3 id="func-onMenuRButtonUpEvMenuIdx">func onMenuRButtonUp(EvMenuIdx)</h3>

菜单上释放鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuIdx||
- 代码

```cj
func onMenuRButtonUp(e: EvMenuIdx): Unit
```
<h3 id="func-onMenuSelectEvMenuSelect">func onMenuSelect(EvMenuSelect)</h3>

选择菜单
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMenuSelect||
- 代码

```cj
func onMenuSelect(e: EvMenuSelect): Unit
```
<h3 id="func-onMouseActivateEvMouseActivate">func onMouseActivate(EvMouseActivate)</h3>

鼠标激活窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouseActivate||
- 代码

```cj
func onMouseActivate(e: EvMouseActivate): EmMouseActivate
```
<h3 id="func-onMouseHWheelEvMouseWheel">func onMouseHWheel(EvMouseWheel)</h3>

当鼠标水平滚轮倾斜或旋转时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouseWheel||
- 代码

```cj
func onMouseHWheel(e: EvMouseWheel): Unit
```
<h3 id="func-onMouseHoverEvMouse">func onMouseHover(EvMouse)</h3>

当光标将鼠标悬停在窗口的工作区上时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onMouseHover(e: EvMouse): Unit
```
<h3 id="func-onMouseLeaveEvCore">func onMouseLeave(EvCore)</h3>

当光标离开指定注册的窗口工作区上时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onMouseLeave(e: EvCore): Unit
```
<h3 id="func-onMouseMoveEvMouse">func onMouseMove(EvMouse)</h3>

客户区光标移动
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onMouseMove(e: EvMouse): Unit
```
<h3 id="func-onMouseWheelEvMouseWheel">func onMouseWheel(EvMouseWheel)</h3>

当鼠标滚轮倾斜或旋转时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouseWheel||
- 代码

```cj
func onMouseWheel(e: EvMouseWheel): Unit
```
<h3 id="func-onMoveEvMove">func onMove(EvMove)</h3>

窗口移动
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMove||
- 代码

```cj
func onMove(e: EvMove): Unit
```
<h3 id="func-onMovingEvMoving">func onMoving(EvMoving)</h3>

窗口正在移动中
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMoving||
- 代码

```cj
func onMoving(e: EvMoving): Unit
```
<h3 id="func-onNCCreateEvCreate">func onNCCreate(EvCreate)</h3>

窗口非客户区创建
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCreate||
- 代码

```cj
func onNCCreate(e: EvCreate): Bool
```
<h3 id="func-onNCDestroyEvCore">func onNCDestroy(EvCore)</h3>

窗口非客户区销毁
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onNCDestroy(e: EvCore): Unit
```
<h3 id="func-onNcActivateEvNcActivate">func onNcActivate(EvNcActivate)</h3>

非客户区激活
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcActivate||
- 代码

```cj
func onNcActivate(e: EvNcActivate): Bool
```
<h3 id="func-onNcHitTestEvNcHitTest">func onNcHitTest(EvNcHitTest)</h3>

非客户区命中测试
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcHitTest||
- 代码

```cj
func onNcHitTest(e: EvNcHitTest): EmHitTest
```
<h3 id="func-onNcLButtonDblClkEvNcMouse">func onNcLButtonDblClk(EvNcMouse)</h3>

非客户区双击鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcLButtonDblClk(e: EvNcMouse): Unit
```
<h3 id="func-onNcLButtonDownEvNcMouse">func onNcLButtonDown(EvNcMouse)</h3>

非客户区按下鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcLButtonDown(e: EvNcMouse): Unit
```
<h3 id="func-onNcLButtonUpEvNcMouse">func onNcLButtonUp(EvNcMouse)</h3>

非客户区释放鼠标左键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcLButtonUp(e: EvNcMouse): Unit
```
<h3 id="func-onNcMButtonDblClkEvNcMouse">func onNcMButtonDblClk(EvNcMouse)</h3>

非客户区双击鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcMButtonDblClk(e: EvNcMouse): Unit
```
<h3 id="func-onNcMButtonDownEvNcMouse">func onNcMButtonDown(EvNcMouse)</h3>

非客户区按下鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcMButtonDown(e: EvNcMouse): Unit
```
<h3 id="func-onNcMButtonUpEvNcMouse">func onNcMButtonUp(EvNcMouse)</h3>

非客户区释放鼠标中键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcMButtonUp(e: EvNcMouse): Unit
```
<h3 id="func-onNcMouseHoverEvNcMouseHit">func onNcMouseHover(EvNcMouseHit)</h3>

当光标将鼠标悬停在窗口的非工作区上时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouseHit||
- 代码

```cj
func onNcMouseHover(e: EvNcMouseHit): Unit
```
<h3 id="func-onNcMouseLeaveEvCore">func onNcMouseLeave(EvCore)</h3>

当光标离开指定注册的窗口非工作区上时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onNcMouseLeave(e: EvCore): Unit
```
<h3 id="func-onNcMouseMoveEvNcMouse">func onNcMouseMove(EvNcMouse)</h3>

非客户区光标移动
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcMouseMove(e: EvNcMouse): Unit
```
<h3 id="func-onNcPaintEvNcPaint">func onNcPaint(EvNcPaint)</h3>

绘制非客户区
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcPaint||
- 代码

```cj
func onNcPaint(e: EvNcPaint): Unit
```
<h3 id="func-onNcPointerDownEvNcPointer">func onNcPointerDown(EvNcPointer)</h3>

当指针在窗口的非工作区上触摸时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||
- 代码

```cj
func onNcPointerDown(e: EvNcPointer): Unit
```
<h3 id="func-onNcPointerUpEvNcPointer">func onNcPointerUp(EvNcPointer)</h3>

在窗口的非客户端区域上进行触摸的指针断开触摸时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||
- 代码

```cj
func onNcPointerUp(e: EvNcPointer): Unit
```
<h3 id="func-onNcPointerUpdateEvNcPointer">func onNcPointerUpdate(EvNcPointer)</h3>

当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcPointer||
- 代码

```cj
func onNcPointerUpdate(e: EvNcPointer): Unit
```
<h3 id="func-onNcRButtonDblClkEvNcMouse">func onNcRButtonDblClk(EvNcMouse)</h3>

非客户区双击鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcRButtonDblClk(e: EvNcMouse): Unit
```
<h3 id="func-onNcRButtonDownEvNcMouse">func onNcRButtonDown(EvNcMouse)</h3>

非客户区按下鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcRButtonDown(e: EvNcMouse): Unit
```
<h3 id="func-onNcRButtonUpEvNcMouse">func onNcRButtonUp(EvNcMouse)</h3>

非客户区释放鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcMouse||
- 代码

```cj
func onNcRButtonUp(e: EvNcMouse): Unit
```
<h3 id="func-onNcXButtonDblClkEvNcXMouse">func onNcXButtonDblClk(EvNcXMouse)</h3>

非客户区双击鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||
- 代码

```cj
func onNcXButtonDblClk(e: EvNcXMouse): Unit
```
<h3 id="func-onNcXButtonDownEvNcXMouse">func onNcXButtonDown(EvNcXMouse)</h3>

非客户区按下鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||
- 代码

```cj
func onNcXButtonDown(e: EvNcXMouse): Unit
```
<h3 id="func-onNcXButtonUpEvNcXMouse">func onNcXButtonUp(EvNcXMouse)</h3>

非客户区释放鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNcXMouse||
- 代码

```cj
func onNcXButtonUp(e: EvNcXMouse): Unit
```
<h3 id="func-onNextDlgCtlEvNextDlgCtl">func onNextDlgCtl(EvNextDlgCtl)</h3>

发送到对话框过程，以将键盘焦点设置为对话框中的其他控件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNextDlgCtl||
- 代码

```cj
func onNextDlgCtl(e: EvNextDlgCtl): Unit
```
<h3 id="func-onNextMenuEvNextMenu">func onNextMenu(EvNextMenu)</h3>

使用向右键或向左键在菜单栏和系统菜单之间切换时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNextMenu||
- 代码

```cj
func onNextMenu(e: EvNextMenu): Unit
```
<h3 id="func-onNotifyEvCore">func onNotify(EvCore)</h3>

消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onNotify(e: EvCore): Int64
```
<h3 id="func-onNotifyFormatEvNotifyFormat">func onNotifyFormat(EvNotifyFormat)</h3>

确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvNotifyFormat||
- 代码

```cj
func onNotifyFormat(e: EvNotifyFormat): EmNotifyRtv
```
<h3 id="func-onPaintClipboardEvPaintClipboard">func onPaintClipboard(EvPaintClipboard)</h3>

当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPaintClipboard||
- 代码

```cj
func onPaintClipboard(e: EvPaintClipboard): Unit
```
<h3 id="func-onPalletteChangedEvPallette">func onPalletteChanged(EvPallette)</h3>

在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPallette||
- 代码

```cj
func onPalletteChanged(e: EvPallette): Unit
```
<h3 id="func-onPalletteIsChangingEvPallette">func onPalletteIsChanging(EvPallette)</h3>

通知应用程序应用程序将实现其逻辑调色板
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPallette||
- 代码

```cj
func onPalletteIsChanging(e: EvPallette): Unit
```
<h3 id="func-onParentNotifyEvParentNotify">func onParentNotify(EvParentNotify)</h3>

当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvParentNotify||
- 代码

```cj
func onParentNotify(e: EvParentNotify): Unit
```
<h3 id="func-onPasteEvCore">func onPaste(EvCore)</h3>

从剪贴板粘贴
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPaste(e: EvCore): Unit
```
<h3 id="func-onPointerActivateEvPointerActivate">func onPointerActivate(EvPointerActivate)</h3>

当触摸点指针激活窗口时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointerActivate||
- 代码

```cj
func onPointerActivate(e: EvPointerActivate): EmPointerActivate
```
<h3 id="func-onPointerCaptureChangedEvPointerCaptureChanged">func onPointerCaptureChanged(EvPointerCaptureChanged)</h3>

当触摸点指针被窗口捕获时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointerCaptureChanged||
- 代码

```cj
func onPointerCaptureChanged(e: EvPointerCaptureChanged): Unit
```
<h3 id="func-onPointerDeviceChangeEvCore">func onPointerDeviceChange(EvCore)</h3>

当附加了数字化器的监视器的设置发生更改时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerDeviceChange(e: EvCore): Unit
```
<h3 id="func-onPointerDeviceInRangeEvCore">func onPointerDeviceInRange(EvCore)</h3>

在输入数字化器的监视器的范围内检测到指针设备时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerDeviceInRange(e: EvCore): Unit
```
<h3 id="func-onPointerDeviceOutOfRangeEvCore">func onPointerDeviceOutOfRange(EvCore)</h3>

当设备离开输入数字化器的监视器的范围时时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerDeviceOutOfRange(e: EvCore): Unit
```
<h3 id="func-onPointerDownEvPointer">func onPointerDown(EvPointer)</h3>

当指针在窗口的工作区上触摸时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointer||
- 代码

```cj
func onPointerDown(e: EvPointer): Unit
```
<h3 id="func-onPointerEnterEvPointer">func onPointerEnter(EvPointer)</h3>

当触摸点指针进入时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointer||
- 代码

```cj
func onPointerEnter(e: EvPointer): Unit
```
<h3 id="func-onPointerHWheelEvPointerWheel">func onPointerHWheel(EvPointerWheel)</h3>

在水平滚轮旋转时，使用前台键盘焦点发布到窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointerWheel||
- 代码

```cj
func onPointerHWheel(e: EvPointerWheel): Unit
```
<h3 id="func-onPointerHitTestEvCore">func onPointerHitTest(EvCore)</h3>

首次检测到指针输入时发送到窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerHitTest(e: EvCore): Unit
```
<h3 id="func-onPointerLeaveEvPointer">func onPointerLeave(EvPointer)</h3>

当触摸点指针离开时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointer||
- 代码

```cj
func onPointerLeave(e: EvPointer): Unit
```
<h3 id="func-onPointerRoutedAwayEvCore">func onPointerRoutedAway(EvCore)</h3>

当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerRoutedAway(e: EvCore): Unit
```
<h3 id="func-onPointerRoutedReleasedEvCore">func onPointerRoutedReleased(EvCore)</h3>

在当前进程上收到 PointerUp 消息时，发送到所有进程
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerRoutedReleased(e: EvCore): Unit
```
<h3 id="func-onPointerRoutedToEvCore">func onPointerRoutedTo(EvCore)</h3>

在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onPointerRoutedTo(e: EvCore): Unit
```
<h3 id="func-onPointerUpEvPointer">func onPointerUp(EvPointer)</h3>

在窗口的客户端区域上进行触摸的指针断开触摸时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointer||
- 代码

```cj
func onPointerUp(e: EvPointer): Unit
```
<h3 id="func-onPointerUpdateEvPointer">func onPointerUpdate(EvPointer)</h3>

当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointer||
- 代码

```cj
func onPointerUpdate(e: EvPointer): Unit
```
<h3 id="func-onPointerWheelEvPointerWheel">func onPointerWheel(EvPointerWheel)</h3>

旋转滚轮时，使用前台键盘焦点发布到窗口
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPointerWheel||
- 代码

```cj
func onPointerWheel(e: EvPointerWheel): Unit
```
<h3 id="func-onPowerBroadcastEvPowerBroadcast">func onPowerBroadcast(EvPowerBroadcast)</h3>

通知应用程序发生了某个电源管理事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPowerBroadcast||
- 代码

```cj
func onPowerBroadcast(e: EvPowerBroadcast): Unit
```
<h3 id="func-onPrintEvPrint">func onPrint(EvPrint)</h3>

请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPrint||
- 代码

```cj
func onPrint(e: EvPrint): Unit
```
<h3 id="func-onPrintClientEvPrint">func onPrintClient(EvPrint)</h3>

请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvPrint||
- 代码

```cj
func onPrintClient(e: EvPrint): Unit
```
<h3 id="func-onQueryDragIconEvCore">func onQueryDragIcon(EvCore)</h3>

发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。
> 应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 该光标或图标必须与显示驱动程序的分辨率兼容。 如果应用程序返回 NULL，则系统将显示默认游标

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onQueryDragIcon(e: EvCore): CPointer < Unit >
```
<h3 id="func-onQueryEndSessionEvQueryEndSession">func onQueryEndSession(EvQueryEndSession)</h3>

当用户选择结束会话或应用程序调用某个系统关闭函数时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvQueryEndSession||
- 代码

```cj
func onQueryEndSession(e: EvQueryEndSession): Bool
```
<h3 id="func-onQueryNewPaletteEvCore">func onQueryNewPalette(EvCore)</h3>

窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onQueryNewPalette(e: EvCore): Bool
```
<h3 id="func-onQueryOpenEvCore">func onQueryOpen(EvCore)</h3>

当用户请求将窗口还原到其以前的大小和位置时，发送到图标
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onQueryOpen(e: EvCore): Bool
```
<h3 id="func-onQueryUIStateEvCore">func onQueryUIState(EvCore)</h3>

调用以检索窗口的用户界面 (UI) 状态
> 如果焦点指示器和键盘快捷键可见，则返回值为 0UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。UISF_HIDEACCEL 0x2 键盘加速键已隐藏。UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onQueryUIState(e: EvCore): Int64
```
<h3 id="func-onQueueSyncEvCore">func onQueueSync(EvCore)</h3>

由基于计算机的训练 (CBT) 应用程序发送触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onQueueSync(e: EvCore): Unit
```
<h3 id="func-onRButtonDblClkEvMouse">func onRButtonDblClk(EvMouse)</h3>

客户区双击鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onRButtonDblClk(e: EvMouse): Unit
```
<h3 id="func-onRButtonDownEvMouse">func onRButtonDown(EvMouse)</h3>

客户区按下鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onRButtonDown(e: EvMouse): Unit
```
<h3 id="func-onRButtonUpEvMouse">func onRButtonUp(EvMouse)</h3>

客户区释放鼠标右键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvMouse||
- 代码

```cj
func onRButtonUp(e: EvMouse): Unit
```
<h3 id="func-onRenderAllFormatsEvCore">func onRenderAllFormats(EvCore)</h3>

如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onRenderAllFormats(e: EvCore): Unit
```
<h3 id="func-onRenderFormatEvRenderFormat">func onRenderFormat(EvRenderFormat)</h3>

呈现剪贴板触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvRenderFormat||
- 代码

```cj
func onRenderFormat(e: EvRenderFormat): Unit
```
<h3 id="func-onSetCursorEvSetCursor">func onSetCursor(EvSetCursor)</h3>

未捕获鼠标输入并且鼠标光标在窗口内移动
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetCursor||
- 代码

```cj
func onSetCursor(e: EvSetCursor): Unit
```
<h3 id="func-onSetFocusEvSetFocus">func onSetFocus(EvSetFocus)</h3>

窗口获得焦点
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetFocus||
- 代码

```cj
func onSetFocus(e: EvSetFocus): Unit
```
<h3 id="func-onSetFontEvSetFont">func onSetFont(EvSetFont)</h3>

设置控件在绘制文本时要使用的字体
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetFont||
- 代码

```cj
func onSetFont(e: EvSetFont): Unit
```
<h3 id="func-onSetHotKeyEvSetHotKey">func onSetHotKey(EvSetHotKey)</h3>

发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口
> 返回值 -1 函数不成功;热键无效。返回值 0 函数不成功;窗口无效。返回值 1 函数成功，并且没有其他窗口具有相同的热键。返回值 2 函数成功，但另一个窗口已具有相同的热键。

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetHotKey||
- 代码

```cj
func onSetHotKey(e: EvSetHotKey): Int64
```
<h3 id="func-onSetIconEvSetIcon">func onSetIcon(EvSetIcon)</h3>

设置新图标
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetIcon||
- 代码

```cj
func onSetIcon(e: EvSetIcon): CPointer < Unit >
```
<h3 id="func-onSetRedrawEvSetRedraw">func onSetRedraw(EvSetRedraw)</h3>

窗口是否可重绘
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetRedraw||
- 代码

```cj
func onSetRedraw(e: EvSetRedraw): Unit
```
<h3 id="func-onSetTextEvSetText">func onSetText(EvSetText)</h3>

窗口设置文本
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSetText||
- 代码

```cj
func onSetText(e: EvSetText): Bool
```
<h3 id="func-onSettingChangeEvSettingChange">func onSettingChange(EvSettingChange)</h3>

系统在参数设置更改时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSettingChange||
- 代码

```cj
func onSettingChange(e: EvSettingChange): Unit
```
<h3 id="func-onShowWindowEvShow">func onShowWindow(EvShow)</h3>

窗口显示或隐藏
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvShow||
- 代码

```cj
func onShowWindow(e: EvShow): Unit
```
<h3 id="func-onSizeEvSize">func onSize(EvSize)</h3>

窗口尺寸调整
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSize||
- 代码

```cj
func onSize(e: EvSize): Unit
```
<h3 id="func-onSizeClipboardEvSizeClipboard">func onSizeClipboard(EvSizeClipboard)</h3>

剪贴板查看器尺寸更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSizeClipboard||
- 代码

```cj
func onSizeClipboard(e: EvSizeClipboard): Unit
```
<h3 id="func-onSizingEvSizing">func onSizing(EvSizing)</h3>

窗口正在调整尺寸中
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSizing||
- 代码

```cj
func onSizing(e: EvSizing): Unit
```
<h3 id="func-onStyleChangedEvStyleChange">func onStyleChanged(EvStyleChange)</h3>

窗口的一个或多个样式已更改时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvStyleChange||
- 代码

```cj
func onStyleChanged(e: EvStyleChange): Unit
```
<h3 id="func-onStyleChangingEvStyleChange">func onStyleChanging(EvStyleChange)</h3>

将更改窗口的一个或多个样式时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvStyleChange||
- 代码

```cj
func onStyleChanging(e: EvStyleChange): Unit
```
<h3 id="func-onSyncPaintEvCore">func onSyncPaint(EvCore)</h3>

用于同步绘制，同时避免链接独立的 GUI 线程
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onSyncPaint(e: EvCore): Int64
```
<h3 id="func-onSysCharEvChar">func onSysChar(EvChar)</h3>

系统字符输入
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onSysChar(e: EvChar): Unit
```
<h3 id="func-onSysColorChangeEvCore">func onSysColorChange(EvCore)</h3>

系统配色更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onSysColorChange(e: EvCore): Unit
```
<h3 id="func-onSysCommandEvSysCommand">func onSysCommand(EvSysCommand)</h3>

系统命令触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvSysCommand||
- 代码

```cj
func onSysCommand(e: EvSysCommand): Int64
```
<h3 id="func-onSysDeadCharEvChar">func onSysDeadChar(EvChar)</h3>

系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onSysDeadChar(e: EvChar): Unit
```
<h3 id="func-onSysKeyDownEvKey">func onSysKeyDown(EvKey)</h3>

系统键按下（当用户释放按住 Alt 键时按下的键）
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onSysKeyDown(e: EvKey): Unit
```
<h3 id="func-onSysKeyUpEvKey">func onSysKeyUp(EvKey)</h3>

系统键释放（当用户释放按住 Alt 键时按下的键）
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvKey||
- 代码

```cj
func onSysKeyUp(e: EvKey): Unit
```
<h3 id="func-onTCardEvTCard">func onTCard(EvTCard)</h3>

当用户单击可创作型按钮时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvTCard||
- 代码

```cj
func onTCard(e: EvTCard): Unit
```
<h3 id="func-onThemeChangedEvCore">func onThemeChanged(EvCore)</h3>

在系统主题更改事件后触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onThemeChanged(e: EvCore): Unit
```
<h3 id="func-onTimeChangeEvCore">func onTimeChange(EvCore)</h3>

系统时间被更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onTimeChange(e: EvCore): Unit
```
<h3 id="func-onTimerEvTimer">func onTimer(EvTimer)</h3>

时钟事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvTimer||
- 代码

```cj
func onTimer(e: EvTimer): Unit
```
<h3 id="func-onTouchEvTouch">func onTouch(EvTouch)</h3>

触屏事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvTouch||
- 代码

```cj
func onTouch(e: EvTouch): Unit
```
<h3 id="func-onTouchHitTestingEvTouchHitTesting">func onTouchHitTesting(EvTouchHitTesting)</h3>

向下发送到触摸的窗口，以确定最有可能的触摸目标
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvTouchHitTesting||
- 代码

```cj
func onTouchHitTesting(e: EvTouchHitTesting): Int64
```
<h3 id="func-onUnDoEvCore">func onUnDo(EvCore)</h3>

撤销编辑控件的上一次操作
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvCore||
- 代码

```cj
func onUnDo(e: EvCore): Bool
```
<h3 id="func-onUnInitMenuPopupEvUnInitMenuPopup">func onUnInitMenuPopup(EvUnInitMenuPopup)</h3>

在下拉菜单或子菜单已销毁时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvUnInitMenuPopup||
- 代码

```cj
func onUnInitMenuPopup(e: EvUnInitMenuPopup): Unit
```
<h3 id="func-onUniCharEvChar">func onUniChar(EvChar)</h3>

Unicode字符输入 UTF-32
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvChar||
- 代码

```cj
func onUniChar(e: EvChar): Unit
```
<h3 id="func-onUpdateUIStateEvUIState">func onUpdateUIState(EvUIState)</h3>

调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvUIState||
- 代码

```cj
func onUpdateUIState(e: EvUIState): Unit
```
<h3 id="func-onVKeyToItemEvVKeyToItem">func onVKeyToItem(EvVKeyToItem)</h3>

列表框发送给其所有者，以响应 KeyDown 事件
> 返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。返回值 -1 表示列表框应执行默认操作来响应击键。不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作

- 参数

|名称|类型|描述|
|---|---|---|
|e|EvVKeyToItem||
- 代码

```cj
func onVKeyToItem(e: EvVKeyToItem): Int64
```
<h3 id="func-onVScrollEvScroll">func onVScroll(EvScroll)</h3>

垂直滚动条事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvScroll||
- 代码

```cj
func onVScroll(e: EvScroll): Unit
```
<h3 id="func-onVScrollClipboardEvScrollClipboard">func onVScrollClipboard(EvScrollClipboard)</h3>

剪贴板查看器垂直滚动条事件
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvScrollClipboard||
- 代码

```cj
func onVScrollClipboard(e: EvScrollClipboard): Unit
```
<h3 id="func-onWindowPosChangedEvWindowPosChange">func onWindowPosChanged(EvWindowPosChange)</h3>

更改大小、位置或 Z 顺序时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvWindowPosChange||
- 代码

```cj
func onWindowPosChanged(e: EvWindowPosChange): Unit
```
<h3 id="func-onWindowPosChangingEvWindowPosChange">func onWindowPosChanging(EvWindowPosChange)</h3>

即将更改大小、位置或 Z 顺序时触发
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvWindowPosChange||
- 代码

```cj
func onWindowPosChanging(e: EvWindowPosChange): Unit
```
<h3 id="func-onWtsSessionChangeEvWtsSessionChange">func onWtsSessionChange(EvWtsSessionChange)</h3>

通知应用程序会话状态的更改
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvWtsSessionChange||
- 代码

```cj
func onWtsSessionChange(e: EvWtsSessionChange): Unit
```
<h3 id="func-onXButtonDblClkEvXMouse">func onXButtonDblClk(EvXMouse)</h3>

客户区双击鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||
- 代码

```cj
func onXButtonDblClk(e: EvXMouse): Unit
```
<h3 id="func-onXButtonDownEvXMouse">func onXButtonDown(EvXMouse)</h3>

客户区按下鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||
- 代码

```cj
func onXButtonDown(e: EvXMouse): Unit
```
<h3 id="func-onXButtonUpEvXMouse">func onXButtonUp(EvXMouse)</h3>

客户区释放鼠标X键
- 参数

|名称|类型|描述|
|---|---|---|
|e|EvXMouse||
- 代码

```cj
func onXButtonUp(e: EvXMouse): Unit
```
