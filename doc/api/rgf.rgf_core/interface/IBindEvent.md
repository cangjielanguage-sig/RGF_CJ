# 接口

<h2 id="interface-IBindEvent">interface IBindEvent</h2>



接口分发函数调用示例：
```cj
public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
if(let Some(retv) <- callListen(hwnd,uMsg,wParam,lParam)){
return retv
}else{
return super.wndProc(hwnd,uMsg,wParam,lParam)
}
}
- 代码

```cj
public interface IBindEvent
```
<h3 id="func-callBindRgfHwndUInt32UInt64Int64">func callBind(RgfHwnd,UInt32,UInt64,Int64)</h3>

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
func callBind(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64):?Int64
```
<h3 id="prop-bindActivate-Option-EvActivate---Unit-">prop bindActivate: Option <(EvActivate) -> Unit ></h3>

窗口激活
- 代码

```cj
mut prop bindActivate: Option <(EvActivate) -> Unit >
```
<h3 id="prop-bindActivateApp-Option-EvActivateApp---Unit-">prop bindActivateApp: Option <(EvActivateApp) -> Unit ></h3>

激活应用状态更改
- 代码

```cj
mut prop bindActivateApp: Option <(EvActivateApp) -> Unit >
```
<h3 id="prop-bindAppCommand-Option-EvAppCommand---Unit-">prop bindAppCommand: Option <(EvAppCommand) -> Unit ></h3>

通知窗口用户生成应用程序命令事件
- 代码

```cj
mut prop bindAppCommand: Option <(EvAppCommand) -> Unit >
```
<h3 id="prop-bindAskCbFormatName-Option-EvAskCbFormatName---Unit-">prop bindAskCbFormatName: Option <(EvAskCbFormatName) -> Unit ></h3>

剪贴板查看器窗口发送给剪贴板所有者
- 代码

```cj
mut prop bindAskCbFormatName: Option <(EvAskCbFormatName) -> Unit >
```
<h3 id="prop-bindCalcSize-Option-EvCalcSize---Int64-">prop bindCalcSize: Option <(EvCalcSize) -> Int64 ></h3>

在必须计算窗口工作区的大小和位置时触发
> 当 e.calcValidRects 为 true 时，需要返回以下值之一或组合WVR_ALIGNTOP 0x0010 指定保留窗口的工作区，并与窗口新位置的顶部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。WVR_ALIGNRIGHT 0x0080 指定保留窗口的工作区，并与窗口新位置的右侧对齐。 例如，若要将工作区与右下角对齐，请返回 WVR_ALIGNRIGHT 和WVR_ALIGNBOTTOM值。WVR_ALIGNLEFT 0x0020 指定保留窗口的工作区，并与窗口新位置的左侧对齐。 例如，若要将工作区与左下角对齐，请返回 WVR_ALIGNLEFT 和 WVR_ALIGNBOTTOM 值。WVR_ALIGNBOTTOM 0x0040 指定保留窗口的工作区，并与窗口新位置的底部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。WVR_HREDRAW 0x0100 与除 WVR_VALIDRECTS以外的任何其他值结合使用，如果客户端矩形水平更改大小，则窗口将完全重新绘制。 此值类似于 CS_HREDRAW 类样式WVR_VREDRAW 0x0200 如果客户端矩形垂直更改大小，则与其他任何值（ WVR_VALIDRECTS除外）结合使用会导致完全重绘窗口。 此值类似于 CS_VREDRAW 类样式WVR_REDRAW 0x0300 此值会导致重新绘制整个窗口。 它是 WVR_HREDRAW 和 WVR_VREDRAW 值的组合。WVR_VALIDRECTS 0x0400 此值指示从WM_NCCALCSIZE返回时，由NCCALCSIZE_PARAMS结构的rgrc[1] 和 rgrc[2] 成员指定的矩形分别包含有效的目标矩形和源区域矩形。 系统将合并这些矩形，以计算要保留的窗口面积。 系统会复制源矩形内窗口图像的任何部分，并将图像剪辑到目标矩形。 这两个矩形都采用父相对坐标或屏幕相对坐标。 此标志不能与任何其他标志组合使用。此返回值允许应用程序实现更详细的工作区保留策略，例如居中或保留工作区的子集。

- 代码

```cj
mut prop bindCalcSize: Option <(EvCalcSize) -> Int64 >
```
<h3 id="prop-bindCancelMode-Option-EvCore---Unit-">prop bindCancelMode: Option <(EvCore) -> Unit ></h3>

取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发
- 代码

```cj
mut prop bindCancelMode: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindCaptureChanged-Option-EvCaptureChanged---Unit-">prop bindCaptureChanged: Option <(EvCaptureChanged) -> Unit ></h3>

丢失鼠标捕获时触发
- 代码

```cj
mut prop bindCaptureChanged: Option <(EvCaptureChanged) -> Unit >
```
<h3 id="prop-bindChangeCbChain-Option-EvChangeCbChain---Unit-">prop bindChangeCbChain: Option <(EvChangeCbChain) -> Unit ></h3>

从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口
- 代码

```cj
mut prop bindChangeCbChain: Option <(EvChangeCbChain) -> Unit >
```
<h3 id="prop-bindChangeUIState-Option-EvUIState---Unit-">prop bindChangeUIState: Option <(EvUIState) -> Unit ></h3>

在应更改用户界面 (UI) 状态时触发
- 代码

```cj
mut prop bindChangeUIState: Option <(EvUIState) -> Unit >
```
<h3 id="prop-bindChar-Option-EvChar---Unit-">prop bindChar: Option <(EvChar) -> Unit ></h3>

字符输入
- 代码

```cj
mut prop bindChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindChildActivate-Option-EvCore---Unit-">prop bindChildActivate: Option <(EvCore) -> Unit ></h3>

如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发
- 代码

```cj
mut prop bindChildActivate: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindClear-Option-EvCore---Unit-">prop bindClear: Option <(EvCore) -> Unit ></h3>

清除当前选择
- 代码

```cj
mut prop bindClear: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindClipboardUpdate-Option-EvCore---Unit-">prop bindClipboardUpdate: Option <(EvCore) -> Unit ></h3>

剪贴板的内容发生更改时触发
- 代码

```cj
mut prop bindClipboardUpdate: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindCloss-Option-EvCore---Unit-">prop bindCloss: Option <(EvCore) -> Unit ></h3>

获取字符串长度
- 代码

```cj
mut prop bindCloss: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindCommand-Option-EvCore---Int64-">prop bindCommand: Option <(EvCore) -> Int64 ></h3>

命令触发
- 代码

```cj
mut prop bindCommand: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindCompacting-Option-EvCompacting---Unit-">prop bindCompacting: Option <(EvCompacting) -> Unit ></h3>

系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发
- 代码

```cj
mut prop bindCompacting: Option <(EvCompacting) -> Unit >
```
<h3 id="prop-bindCompareItem-Option-EvCompareItem---EmCompare-">prop bindCompareItem: Option <(EvCompareItem) -> EmCompare ></h3>

新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法
- 代码

```cj
mut prop bindCompareItem: Option <(EvCompareItem) -> EmCompare >
```
<h3 id="prop-bindContextMenu-Option-EvContextMenu---Unit-">prop bindContextMenu: Option <(EvContextMenu) -> Unit ></h3>

通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用
- 代码

```cj
mut prop bindContextMenu: Option <(EvContextMenu) -> Unit >
```
<h3 id="prop-bindCopy-Option-EvCore---Unit-">prop bindCopy: Option <(EvCore) -> Unit ></h3>

复制到剪贴板
- 代码

```cj
mut prop bindCopy: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindCopyData-Option-EvCopyData---Bool-">prop bindCopyData: Option <(EvCopyData) -> Bool ></h3>

将数据从一个应用程序复制到另一个应用程序
- 代码

```cj
mut prop bindCopyData: Option <(EvCopyData) -> Bool >
```
<h3 id="prop-bindCreate-Option-EvCreate---Bool-">prop bindCreate: Option <(EvCreate) -> Bool ></h3>

窗口创建
- 代码

```cj
mut prop bindCreate: Option <(EvCreate) -> Bool >
```
<h3 id="prop-bindCtlColorBtn-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorBtn: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorBtn: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorDlg-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorDlg: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorDlg: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorEdit-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorEdit: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorEdit: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorListBox-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorListBox: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorListBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorMsgBox-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorMsgBox: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorMsgBox: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorScrollBar-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorScrollBar: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorScrollBar: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCtlColorStatic-Option-EvCtlColor---CPointer--Unit-">prop bindCtlColorStatic: Option <(EvCtlColor) -> CPointer < Unit >></h3>

在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄
- 代码

```cj
mut prop bindCtlColorStatic: Option <(EvCtlColor) -> CPointer < Unit >>
```
<h3 id="prop-bindCut-Option-EvCore---Unit-">prop bindCut: Option <(EvCore) -> Unit ></h3>

剪切到剪贴板
- 代码

```cj
mut prop bindCut: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDeadChar-Option-EvChar---Unit-">prop bindDeadChar: Option <(EvChar) -> Unit ></h3>

死键字符输入
> （死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）

- 代码

```cj
mut prop bindDeadChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindDeleteItem-Option-EvDeleteItem---Bool-">prop bindDeleteItem: Option <(EvDeleteItem) -> Bool ></h3>

框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁
- 代码

```cj
mut prop bindDeleteItem: Option <(EvDeleteItem) -> Bool >
```
<h3 id="prop-bindDestroy-Option-EvCore---Unit-">prop bindDestroy: Option <(EvCore) -> Unit ></h3>

窗口销毁
- 代码

```cj
mut prop bindDestroy: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDestroyClipboard-Option-EvCore---Unit-">prop bindDestroyClipboard: Option <(EvCore) -> Unit ></h3>

当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者
- 代码

```cj
mut prop bindDestroyClipboard: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDevModeChange-Option-EvDevModeChange---Unit-">prop bindDevModeChange: Option <(EvDevModeChange) -> Unit ></h3>

在用户更改设备模式设置时触发
- 代码

```cj
mut prop bindDevModeChange: Option <(EvDevModeChange) -> Unit >
```
<h3 id="prop-bindDeviceChange-Option-EvDeviceChange---Bool-">prop bindDeviceChange: Option <(EvDeviceChange) -> Bool ></h3>

通知应用程序设备或计算机的硬件配置发生更改
- 代码

```cj
mut prop bindDeviceChange: Option <(EvDeviceChange) -> Bool >
```
<h3 id="prop-bindDisplayChange-Option-EvDisplayChange---Unit-">prop bindDisplayChange: Option <(EvDisplayChange) -> Unit ></h3>

系统显示分辨率更改
- 代码

```cj
mut prop bindDisplayChange: Option <(EvDisplayChange) -> Unit >
```
<h3 id="prop-bindDpiChanged-Option-EvDpiChanged---Unit-">prop bindDpiChanged: Option <(EvDpiChanged) -> Unit ></h3>

DPI 已更改
- 代码

```cj
mut prop bindDpiChanged: Option <(EvDpiChanged) -> Unit >
```
<h3 id="prop-bindDpiChangedAfterParent-Option-EvCore---Unit-">prop bindDpiChangedAfterParent: Option <(EvCore) -> Unit ></h3>

DPI 已更改后所有子组件触发
- 代码

```cj
mut prop bindDpiChangedAfterParent: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDpiChangedBeforeParent-Option-EvCore---Unit-">prop bindDpiChangedBeforeParent: Option <(EvCore) -> Unit ></h3>

DPI 已更改前所有子组件触发
- 代码

```cj
mut prop bindDpiChangedBeforeParent: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDrawClipboard-Option-EvCore---Unit-">prop bindDrawClipboard: Option <(EvCore) -> Unit ></h3>

当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口
- 代码

```cj
mut prop bindDrawClipboard: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDrawItem-Option-EvDrawItem---Bool-">prop bindDrawItem: Option <(EvDrawItem) -> Bool ></h3>

当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口
- 代码

```cj
mut prop bindDrawItem: Option <(EvDrawItem) -> Bool >
```
<h3 id="prop-bindDropFiles-Option-EvDropFiles---Unit-">prop bindDropFiles: Option <(EvDropFiles) -> Unit ></h3>

当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发
- 代码

```cj
mut prop bindDropFiles: Option <(EvDropFiles) -> Unit >
```
<h3 id="prop-bindDwmColorizationColorChanged-Option-EvDwmColorizationColorChanged---Unit-">prop bindDwmColorizationColorChanged: Option <(EvDwmColorizationColorChanged) -> Unit ></h3>

通知所有顶级窗口着色颜色已更改
- 代码

```cj
mut prop bindDwmColorizationColorChanged: Option <(EvDwmColorizationColorChanged) -> Unit >
```
<h3 id="prop-bindDwmCompositionChanged-Option-EvCore---Unit-">prop bindDwmCompositionChanged: Option <(EvCore) -> Unit ></h3>

桌面窗口管理器 (DWM) 组合已启用或禁用时触发
- 代码

```cj
mut prop bindDwmCompositionChanged: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDwmNcRenderingChanged-Option-EvDwmNcRenderingChanged---Unit-">prop bindDwmNcRenderingChanged: Option <(EvDwmNcRenderingChanged) -> Unit ></h3>

桌面窗口管理器 (DWM) 组合已启用或禁用时触发（在非工作区呈现策略更改时发送）
- 代码

```cj
mut prop bindDwmNcRenderingChanged: Option <(EvDwmNcRenderingChanged) -> Unit >
```
<h3 id="prop-bindDwmSendIconicLivePreviewBitmap-Option-EvCore---Unit-">prop bindDwmSendIconicLivePreviewBitmap: Option <(EvCore) -> Unit ></h3>

指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)
- 代码

```cj
mut prop bindDwmSendIconicLivePreviewBitmap: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindDwmSendIconicThumbnail-Option-EvDwmSendIconicThumbnail---Unit-">prop bindDwmSendIconicThumbnail: Option <(EvDwmSendIconicThumbnail) -> Unit ></h3>

指示窗口提供一个静态位图，用作该窗口的缩略图表示形式
- 代码

```cj
mut prop bindDwmSendIconicThumbnail: Option <(EvDwmSendIconicThumbnail) -> Unit >
```
<h3 id="prop-bindDwmWindowMaximizedChange-Option-EvDwmWindowMaximizedChange---Unit-">prop bindDwmWindowMaximizedChange: Option <(EvDwmWindowMaximizedChange) -> Unit ></h3>

当桌面窗口管理器 (DWM) 组合窗口最大化时发送
- 代码

```cj
mut prop bindDwmWindowMaximizedChange: Option <(EvDwmWindowMaximizedChange) -> Unit >
```
<h3 id="prop-bindEnable-Option-EvEnable---Unit-">prop bindEnable: Option <(EvEnable) -> Unit ></h3>

窗口启用或禁用
- 代码

```cj
mut prop bindEnable: Option <(EvEnable) -> Unit >
```
<h3 id="prop-bindEndSession-Option-EvEndSession---Unit-">prop bindEndSession: Option <(EvEndSession) -> Unit ></h3>

系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束
- 代码

```cj
mut prop bindEndSession: Option <(EvEndSession) -> Unit >
```
<h3 id="prop-bindEnterIdle-Option-EvEnterIdle---Unit-">prop bindEnterIdle: Option <(EvEnterIdle) -> Unit ></h3>

对话框或消息框进入空闲状态
- 代码

```cj
mut prop bindEnterIdle: Option <(EvEnterIdle) -> Unit >
```
<h3 id="prop-bindEnterMenuLoop-Option-EvMenuLoop---Unit-">prop bindEnterMenuLoop: Option <(EvMenuLoop) -> Unit ></h3>

进入菜单模式循环后触发
- 代码

```cj
mut prop bindEnterMenuLoop: Option <(EvMenuLoop) -> Unit >
```
<h3 id="prop-bindEnterSizeMove-Option-EvCore---Unit-">prop bindEnterSizeMove: Option <(EvCore) -> Unit ></h3>

进入窗口移动或缩放周期
- 代码

```cj
mut prop bindEnterSizeMove: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindExitMenuLoop-Option-EvMenuLoop---Unit-">prop bindExitMenuLoop: Option <(EvMenuLoop) -> Unit ></h3>

退出菜单模式循环后触发
- 代码

```cj
mut prop bindExitMenuLoop: Option <(EvMenuLoop) -> Unit >
```
<h3 id="prop-bindExitSizeMove-Option-EvCore---Unit-">prop bindExitSizeMove: Option <(EvCore) -> Unit ></h3>

退出窗口移动或缩放周期
- 代码

```cj
mut prop bindExitSizeMove: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindFontChange-Option-EvCore---Unit-">prop bindFontChange: Option <(EvCore) -> Unit ></h3>

系统字体资源更改
- 代码

```cj
mut prop bindFontChange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindGesture-Option-EvGesture---Unit-">prop bindGesture: Option <(EvGesture) -> Unit ></h3>

手势触发
- 代码

```cj
mut prop bindGesture: Option <(EvGesture) -> Unit >
```
<h3 id="prop-bindGestureNotify-Option-EvGestureNotify---Unit-">prop bindGestureNotify: Option <(EvGestureNotify) -> Unit ></h3>

本消息可设置手势配置
- 代码

```cj
mut prop bindGestureNotify: Option <(EvGestureNotify) -> Unit >
```
<h3 id="prop-bindGetDlgCode-Option-EvGetDlgCode---Int64-">prop bindGetDlgCode: Option <(EvGetDlgCode) -> Int64 ></h3>

针对控件进行调用，以便控件可以自己处理箭头键和 TAB 键输入
> DLGC_BUTTON 0x2000 按钮。DLGC_DEFPUSHBUTTON 0x0010 默认按下按钮。DLGC_HASSETSEL 0x0008 EM_SETSEL 消息。DLGC_RADIOBUTTON 0x0040 单选按钮。DLGC_STATIC 0x0100 静态控件。DLGC_UNDEFPUSHBUTTON 0x0020 非默认的按下按钮。DLGC_WANTALLKEYS 0x0004 所有键盘输入。DLGC_WANTARROWS 0x0001 方向键。DLGC_WANTCHARS 0x0080 WM_CHAR 消息。DLGC_WANTMESSAGE 0x0004 所有键盘输入 (应用程序将此消息在 MSG 结构中传递给控件) 。DLGC_WANTTAB 0x0002

- 代码

```cj
mut prop bindGetDlgCode: Option <(EvGetDlgCode) -> Int64 >
```
<h3 id="prop-bindGetDpiScaledSize-Option-EvGetDpiScaledSize---Bool-">prop bindGetDpiScaledSize: Option <(EvGetDpiScaledSize) -> Bool ></h3>

操作系统告知窗口的大小将调整为默认值以外的其他尺寸
- 代码

```cj
mut prop bindGetDpiScaledSize: Option <(EvGetDpiScaledSize) -> Bool >
```
<h3 id="prop-bindGetFont-Option-EvCore---CPointer--Unit-">prop bindGetFont: Option <(EvCore) -> CPointer < Unit >></h3>

获取控件在绘制文本时要使用的字体
- 代码

```cj
mut prop bindGetFont: Option <(EvCore) -> CPointer < Unit >>
```
<h3 id="prop-bindGetHotKey-Option-EvCore---Int64-">prop bindGetHotKey: Option <(EvCore) -> Int64 ></h3>

发送确定与窗口关联的热键
> 返回值 -1 函数不成功;热键无效。返回值 0 函数不成功;窗口无效。返回值 1 函数成功，并且没有其他窗口具有相同的热键。返回值 2 函数成功，但另一个窗口已具有相同的热键。

- 代码

```cj
mut prop bindGetHotKey: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindGetIcon-Option-EvGetIcon---CPointer--Unit-">prop bindGetIcon: Option <(EvGetIcon) -> CPointer < Unit >></h3>

获取图标
- 代码

```cj
mut prop bindGetIcon: Option <(EvGetIcon) -> CPointer < Unit >>
```
<h3 id="prop-bindGetMinMaxInfo-Option-EvGetMinMaxInfo---Unit-">prop bindGetMinMaxInfo: Option <(EvGetMinMaxInfo) -> Unit ></h3>

当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小
- 代码

```cj
mut prop bindGetMinMaxInfo: Option <(EvGetMinMaxInfo) -> Unit >
```
<h3 id="prop-bindGetObject-Option-EvGetObject---Int64-">prop bindGetObject: Option <(EvGetObject) -> Int64 ></h3>

请求获取对象
- 代码

```cj
mut prop bindGetObject: Option <(EvGetObject) -> Int64 >
```
<h3 id="prop-bindGetText-Option-EvGetText---Int64-">prop bindGetText: Option <(EvGetText) -> Int64 ></h3>

获取窗口指定长度字符串
- 代码

```cj
mut prop bindGetText: Option <(EvGetText) -> Int64 >
```
<h3 id="prop-bindGetTextlength-Option-EvCore---Int64-">prop bindGetTextlength: Option <(EvCore) -> Int64 ></h3>

获取字符串长度
- 代码

```cj
mut prop bindGetTextlength: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindGetTitleBarInfoEx-Option-EvGetTitleBarInfoEx---Unit-">prop bindGetTitleBarInfoEx: Option <(EvGetTitleBarInfoEx) -> Unit ></h3>

发送请求扩展标题栏信息
- 代码

```cj
mut prop bindGetTitleBarInfoEx: Option <(EvGetTitleBarInfoEx) -> Unit >
```
<h3 id="prop-bindHScroll-Option-EvScroll---Unit-">prop bindHScroll: Option <(EvScroll) -> Unit ></h3>

水平滚动条事件
- 代码

```cj
mut prop bindHScroll: Option <(EvScroll) -> Unit >
```
<h3 id="prop-bindHScrollClipboard-Option-EvScrollClipboard---Unit-">prop bindHScrollClipboard: Option <(EvScrollClipboard) -> Unit ></h3>

剪贴板查看器水平滚动条事件
- 代码

```cj
mut prop bindHScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
<h3 id="prop-bindHelp-Option-EvHelp---Unit-">prop bindHelp: Option <(EvHelp) -> Unit ></h3>

用户按下 F1 打开帮助
- 代码

```cj
mut prop bindHelp: Option <(EvHelp) -> Unit >
```
<h3 id="prop-bindHotKey-Option-EvHotKey---Unit-">prop bindHotKey: Option <(EvHotKey) -> Unit ></h3>

当用户按下注册的热键时触发
- 代码

```cj
mut prop bindHotKey: Option <(EvHotKey) -> Unit >
```
<h3 id="prop-bindImeChar-Option-EvChar---Unit-">prop bindImeChar: Option <(EvChar) -> Unit ></h3>

IME 字符输入
- 代码

```cj
mut prop bindImeChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindImeComposition-Option-EvImeComposition---Unit-">prop bindImeComposition: Option <(EvImeComposition) -> Unit ></h3>

当输入法因击键而更改组合状态时触发
- 代码

```cj
mut prop bindImeComposition: Option <(EvImeComposition) -> Unit >
```
<h3 id="prop-bindImeCompositionFull-Option-EvCore---Unit-">prop bindImeCompositionFull: Option <(EvCore) -> Unit ></h3>

当 IME 窗口找不到用于扩展合成窗口区域的空间时触发
- 代码

```cj
mut prop bindImeCompositionFull: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindImeControl-Option-EvCore---Int64-">prop bindImeControl: Option <(EvCore) -> Int64 ></h3>

指示 IME 窗口执行请求的命令
- 代码

```cj
mut prop bindImeControl: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindImeEndComposition-Option-EvCore---Unit-">prop bindImeEndComposition: Option <(EvCore) -> Unit ></h3>

在输入法生成组合字符串之后触发
- 代码

```cj
mut prop bindImeEndComposition: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindImeKeyDown-Option-EvKey---Unit-">prop bindImeKeyDown: Option <(EvKey) -> Unit ></h3>

IME 键按下
- 代码

```cj
mut prop bindImeKeyDown: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindImeKeyUp-Option-EvKey---Unit-">prop bindImeKeyUp: Option <(EvKey) -> Unit ></h3>

IME 键释放
- 代码

```cj
mut prop bindImeKeyUp: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindImeNotify-Option-EvCore---Int64-">prop bindImeNotify: Option <(EvCore) -> Int64 ></h3>

通知其输入法窗口变动的消息
- 代码

```cj
mut prop bindImeNotify: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindImeRequest-Option-EvCore---Int64-">prop bindImeRequest: Option <(EvCore) -> Int64 ></h3>

提供 IME 命令和请求信息
- 代码

```cj
mut prop bindImeRequest: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindImeSelect-Option-EvImeSelect---Unit-">prop bindImeSelect: Option <(EvImeSelect) -> Unit ></h3>

当操作系统即将更改当前 IME 时触发
- 代码

```cj
mut prop bindImeSelect: Option <(EvImeSelect) -> Unit >
```
<h3 id="prop-bindImeSetContext-Option-EvImeSetContext---Int64-">prop bindImeSetContext: Option <(EvImeSetContext) -> Int64 ></h3>

激活窗口时发送到输入法应用程序
- 代码

```cj
mut prop bindImeSetContext: Option <(EvImeSetContext) -> Int64 >
```
<h3 id="prop-bindImeStartComposition-Option-EvCore---Unit-">prop bindImeStartComposition: Option <(EvCore) -> Unit ></h3>

在输入法生成组合字符串之前立即触发
- 代码

```cj
mut prop bindImeStartComposition: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindInitDialog-Option-EvInitDialog---Bool-">prop bindInitDialog: Option <(EvInitDialog) -> Bool ></h3>

初始化对话框触发
- 代码

```cj
mut prop bindInitDialog: Option <(EvInitDialog) -> Bool >
```
<h3 id="prop-bindInitMenu-Option-EvInitMenu---Unit-">prop bindInitMenu: Option <(EvInitMenu) -> Unit ></h3>

当菜单即将变为活动状态时发送
- 代码

```cj
mut prop bindInitMenu: Option <(EvInitMenu) -> Unit >
```
<h3 id="prop-bindInitMenuPopup-Option-EvInitMenuPopup---Unit-">prop bindInitMenuPopup: Option <(EvInitMenuPopup) -> Unit ></h3>

弹出菜单即将变为获得状态
- 代码

```cj
mut prop bindInitMenuPopup: Option <(EvInitMenuPopup) -> Unit >
```
<h3 id="prop-bindInput-Option-EvInput---Unit-">prop bindInput: Option <(EvInput) -> Unit ></h3>

窗口正在获取原始输入
- 代码

```cj
mut prop bindInput: Option <(EvInput) -> Unit >
```
<h3 id="prop-bindInputDeviceChange-Option-EvInputDeviceChange---Unit-">prop bindInputDeviceChange: Option <(EvInputDeviceChange) -> Unit ></h3>

注册接收原始输入的窗口会触发此方法
- 代码

```cj
mut prop bindInputDeviceChange: Option <(EvInputDeviceChange) -> Unit >
```
<h3 id="prop-bindInputLangChange-Option-EvInputLangChange---Unit-">prop bindInputLangChange: Option <(EvInputLangChange) -> Unit ></h3>

更改应用程序的输入语言后触发
- 代码

```cj
mut prop bindInputLangChange: Option <(EvInputLangChange) -> Unit >
```
<h3 id="prop-bindInputLangChangeRequest-Option-EvInputLangChangeRequest---Unit-">prop bindInputLangChangeRequest: Option <(EvInputLangChangeRequest) -> Unit ></h3>

当用户选择新的输入语言时触发
- 代码

```cj
mut prop bindInputLangChangeRequest: Option <(EvInputLangChangeRequest) -> Unit >
```
<h3 id="prop-bindKeyDown-Option-EvKey---Unit-">prop bindKeyDown: Option <(EvKey) -> Unit ></h3>

键按下
- 代码

```cj
mut prop bindKeyDown: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindKeyUp-Option-EvKey---Unit-">prop bindKeyUp: Option <(EvKey) -> Unit ></h3>

键释放
- 代码

```cj
mut prop bindKeyUp: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindKillFocus-Option-EvKillFocus---Unit-">prop bindKillFocus: Option <(EvKillFocus) -> Unit ></h3>

窗口失去焦点
- 代码

```cj
mut prop bindKillFocus: Option <(EvKillFocus) -> Unit >
```
<h3 id="prop-bindLButtonDblClk-Option-EvMouse---Unit-">prop bindLButtonDblClk: Option <(EvMouse) -> Unit ></h3>

客户区双击鼠标左键
- 代码

```cj
mut prop bindLButtonDblClk: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindLButtonDown-Option-EvMouse---Unit-">prop bindLButtonDown: Option <(EvMouse) -> Unit ></h3>

客户区按下鼠标左键
- 代码

```cj
mut prop bindLButtonDown: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindLButtonUp-Option-EvMouse---Unit-">prop bindLButtonUp: Option <(EvMouse) -> Unit ></h3>

客户区释放鼠标左键
- 代码

```cj
mut prop bindLButtonUp: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMButtonDblClk-Option-EvMouse---Unit-">prop bindMButtonDblClk: Option <(EvMouse) -> Unit ></h3>

客户区双击鼠标中键
- 代码

```cj
mut prop bindMButtonDblClk: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMButtonDown-Option-EvMouse---Unit-">prop bindMButtonDown: Option <(EvMouse) -> Unit ></h3>

客户区按下鼠标中键
- 代码

```cj
mut prop bindMButtonDown: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMButtonUp-Option-EvMouse---Unit-">prop bindMButtonUp: Option <(EvMouse) -> Unit ></h3>

客户区释放鼠标中键
- 代码

```cj
mut prop bindMButtonUp: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMDIActivate-Option-EvMDIHwnd---Unit-">prop bindMDIActivate: Option <(EvMDIHwnd) -> Unit ></h3>

MDI窗口激活
- 代码

```cj
mut prop bindMDIActivate: Option <(EvMDIHwnd) -> Unit >
```
<h3 id="prop-bindMDICascade-Option-EvMDIDistributed---Bool-">prop bindMDICascade: Option <(EvMDIDistributed) -> Bool ></h3>

MDI 子窗口层叠
- 代码

```cj
mut prop bindMDICascade: Option <(EvMDIDistributed) -> Bool >
```
<h3 id="prop-bindMDICreate-Option-EvMDICreate---Bool-">prop bindMDICreate: Option <(EvMDICreate) -> Bool ></h3>

MDI窗口创建
- 代码

```cj
mut prop bindMDICreate: Option <(EvMDICreate) -> Bool >
```
<h3 id="prop-bindMDIDestroy-Option-EvMDIHwnd---Unit-">prop bindMDIDestroy: Option <(EvMDIHwnd) -> Unit ></h3>

MDI窗口销毁
- 代码

```cj
mut prop bindMDIDestroy: Option <(EvMDIHwnd) -> Unit >
```
<h3 id="prop-bindMDIGetActive-Option-EvCore---RgfHwnd-">prop bindMDIGetActive: Option <(EvCore) -> RgfHwnd ></h3>

检索活动 MDI 子窗口的句柄
- 代码

```cj
mut prop bindMDIGetActive: Option <(EvCore) -> RgfHwnd >
```
<h3 id="prop-bindMDIIconArrange-Option-EvCore---Unit-">prop bindMDIIconArrange: Option <(EvCore) -> Unit ></h3>

MDI 客户端窗口排列所有最小化的 MDI 子窗口
- 代码

```cj
mut prop bindMDIIconArrange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindMDIMaximize-Option-EvMDIHwnd---Unit-">prop bindMDIMaximize: Option <(EvMDIHwnd) -> Unit ></h3>

MDI客户端窗口最大化 MDI 子窗口
- 代码

```cj
mut prop bindMDIMaximize: Option <(EvMDIHwnd) -> Unit >
```
<h3 id="prop-bindMDINext-Option-EvMDINext---Unit-">prop bindMDINext: Option <(EvMDINext) -> Unit ></h3>

MDI激活下一个或上一个子窗口
- 代码

```cj
mut prop bindMDINext: Option <(EvMDINext) -> Unit >
```
<h3 id="prop-bindMDIRefreshMenu-Option-EvCore---CPointer--Unit-">prop bindMDIRefreshMenu: Option <(EvCore) -> CPointer < Unit >></h3>

刷新MDI框架窗口菜单
- 代码

```cj
mut prop bindMDIRefreshMenu: Option <(EvCore) -> CPointer < Unit >>
```
<h3 id="prop-bindMDIRestore-Option-EvMDIHwnd---Unit-">prop bindMDIRestore: Option <(EvMDIHwnd) -> Unit ></h3>

MDI窗口恢复
- 代码

```cj
mut prop bindMDIRestore: Option <(EvMDIHwnd) -> Unit >
```
<h3 id="prop-bindMDISetMenu-Option-EvMDISetMenu---CPointer--Unit-">prop bindMDISetMenu: Option <(EvMDISetMenu) -> CPointer < Unit >></h3>

MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单
- 代码

```cj
mut prop bindMDISetMenu: Option <(EvMDISetMenu) -> CPointer < Unit >>
```
<h3 id="prop-bindMDITile-Option-EvMDIDistributed---Bool-">prop bindMDITile: Option <(EvMDIDistributed) -> Bool ></h3>

MDI 子窗口平铺
- 代码

```cj
mut prop bindMDITile: Option <(EvMDIDistributed) -> Bool >
```
<h3 id="prop-bindMeasureItem-Option-EvMeasureItem---Bool-">prop bindMeasureItem: Option <(EvMeasureItem) -> Bool ></h3>

通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互
- 代码

```cj
mut prop bindMeasureItem: Option <(EvMeasureItem) -> Bool >
```
<h3 id="prop-bindMenuChar-Option-EvMenuChar---EmMenuCharRet-">prop bindMenuChar: Option <(EvMenuChar) -> EmMenuCharRet ></h3>

当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发
- 代码

```cj
mut prop bindMenuChar: Option <(EvMenuChar) -> EmMenuCharRet >
```
<h3 id="prop-bindMenuCommand-Option-EvMenuIdx---Unit-">prop bindMenuCommand: Option <(EvMenuIdx) -> Unit ></h3>

当用户从菜单进行选择时触发
- 代码

```cj
mut prop bindMenuCommand: Option <(EvMenuIdx) -> Unit >
```
<h3 id="prop-bindMenuDrag-Option-EvMenuIdx---EmMenuDragRet-">prop bindMenuDrag: Option <(EvMenuIdx) -> EmMenuDragRet ></h3>

当用户拖动菜单项时触发
- 代码

```cj
mut prop bindMenuDrag: Option <(EvMenuIdx) -> EmMenuDragRet >
```
<h3 id="prop-bindMenuGetObject-Option-EvMenuGetObject---EmMenuGetObjectRet-">prop bindMenuGetObject: Option <(EvMenuGetObject) -> EmMenuGetObjectRet ></h3>

当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发
- 代码

```cj
mut prop bindMenuGetObject: Option <(EvMenuGetObject) -> EmMenuGetObjectRet >
```
<h3 id="prop-bindMenuRButtonUp-Option-EvMenuIdx---Unit-">prop bindMenuRButtonUp: Option <(EvMenuIdx) -> Unit ></h3>

菜单上释放鼠标右键
- 代码

```cj
mut prop bindMenuRButtonUp: Option <(EvMenuIdx) -> Unit >
```
<h3 id="prop-bindMenuSelect-Option-EvMenuSelect---Unit-">prop bindMenuSelect: Option <(EvMenuSelect) -> Unit ></h3>

选择菜单
- 代码

```cj
mut prop bindMenuSelect: Option <(EvMenuSelect) -> Unit >
```
<h3 id="prop-bindMouseActivate-Option-EvMouseActivate---EmMouseActivate-">prop bindMouseActivate: Option <(EvMouseActivate) -> EmMouseActivate ></h3>

鼠标激活窗口
- 代码

```cj
mut prop bindMouseActivate: Option <(EvMouseActivate) -> EmMouseActivate >
```
<h3 id="prop-bindMouseHWheel-Option-EvMouseWheel---Unit-">prop bindMouseHWheel: Option <(EvMouseWheel) -> Unit ></h3>

当鼠标水平滚轮倾斜或旋转时触发
- 代码

```cj
mut prop bindMouseHWheel: Option <(EvMouseWheel) -> Unit >
```
<h3 id="prop-bindMouseHover-Option-EvMouse---Unit-">prop bindMouseHover: Option <(EvMouse) -> Unit ></h3>

当光标将鼠标悬停在窗口的工作区上时触发
- 代码

```cj
mut prop bindMouseHover: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMouseLeave-Option-EvCore---Unit-">prop bindMouseLeave: Option <(EvCore) -> Unit ></h3>

当光标离开指定注册的窗口工作区上时触发
- 代码

```cj
mut prop bindMouseLeave: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindMouseMove-Option-EvMouse---Unit-">prop bindMouseMove: Option <(EvMouse) -> Unit ></h3>

客户区光标移动
- 代码

```cj
mut prop bindMouseMove: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindMouseWheel-Option-EvMouseWheel---Unit-">prop bindMouseWheel: Option <(EvMouseWheel) -> Unit ></h3>

当鼠标滚轮倾斜或旋转时触发
- 代码

```cj
mut prop bindMouseWheel: Option <(EvMouseWheel) -> Unit >
```
<h3 id="prop-bindMove-Option-EvMove---Unit-">prop bindMove: Option <(EvMove) -> Unit ></h3>

窗口移动
- 代码

```cj
mut prop bindMove: Option <(EvMove) -> Unit >
```
<h3 id="prop-bindMoving-Option-EvMoving---Unit-">prop bindMoving: Option <(EvMoving) -> Unit ></h3>

窗口正在移动中
- 代码

```cj
mut prop bindMoving: Option <(EvMoving) -> Unit >
```
<h3 id="prop-bindNCCreate-Option-EvCreate---Bool-">prop bindNCCreate: Option <(EvCreate) -> Bool ></h3>

窗口非客户区创建
- 代码

```cj
mut prop bindNCCreate: Option <(EvCreate) -> Bool >
```
<h3 id="prop-bindNCDestroy-Option-EvCore---Unit-">prop bindNCDestroy: Option <(EvCore) -> Unit ></h3>

窗口非客户区销毁
- 代码

```cj
mut prop bindNCDestroy: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindNcActivate-Option-EvNcActivate---Bool-">prop bindNcActivate: Option <(EvNcActivate) -> Bool ></h3>

非客户区激活
- 代码

```cj
mut prop bindNcActivate: Option <(EvNcActivate) -> Bool >
```
<h3 id="prop-bindNcHitTest-Option-EvNcHitTest---EmHitTest-">prop bindNcHitTest: Option <(EvNcHitTest) -> EmHitTest ></h3>

非客户区命中测试
- 代码

```cj
mut prop bindNcHitTest: Option <(EvNcHitTest) -> EmHitTest >
```
<h3 id="prop-bindNcLButtonDblClk-Option-EvNcMouse---Unit-">prop bindNcLButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

非客户区双击鼠标左键
- 代码

```cj
mut prop bindNcLButtonDblClk: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcLButtonDown-Option-EvNcMouse---Unit-">prop bindNcLButtonDown: Option <(EvNcMouse) -> Unit ></h3>

非客户区按下鼠标左键
- 代码

```cj
mut prop bindNcLButtonDown: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcLButtonUp-Option-EvNcMouse---Unit-">prop bindNcLButtonUp: Option <(EvNcMouse) -> Unit ></h3>

非客户区释放鼠标左键
- 代码

```cj
mut prop bindNcLButtonUp: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcMButtonDblClk-Option-EvNcMouse---Unit-">prop bindNcMButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

非客户区双击鼠标中键
- 代码

```cj
mut prop bindNcMButtonDblClk: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcMButtonDown-Option-EvNcMouse---Unit-">prop bindNcMButtonDown: Option <(EvNcMouse) -> Unit ></h3>

非客户区按下鼠标中键
- 代码

```cj
mut prop bindNcMButtonDown: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcMButtonUp-Option-EvNcMouse---Unit-">prop bindNcMButtonUp: Option <(EvNcMouse) -> Unit ></h3>

非客户区释放鼠标中键
- 代码

```cj
mut prop bindNcMButtonUp: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcMouseHover-Option-EvNcMouseHit---Unit-">prop bindNcMouseHover: Option <(EvNcMouseHit) -> Unit ></h3>

当光标将鼠标悬停在窗口的非工作区上时触发
- 代码

```cj
mut prop bindNcMouseHover: Option <(EvNcMouseHit) -> Unit >
```
<h3 id="prop-bindNcMouseLeave-Option-EvCore---Unit-">prop bindNcMouseLeave: Option <(EvCore) -> Unit ></h3>

当光标离开指定注册的窗口非工作区上时触发
- 代码

```cj
mut prop bindNcMouseLeave: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindNcMouseMove-Option-EvNcMouse---Unit-">prop bindNcMouseMove: Option <(EvNcMouse) -> Unit ></h3>

非客户区光标移动
- 代码

```cj
mut prop bindNcMouseMove: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcPaint-Option-EvNcPaint---Unit-">prop bindNcPaint: Option <(EvNcPaint) -> Unit ></h3>

绘制非客户区
- 代码

```cj
mut prop bindNcPaint: Option <(EvNcPaint) -> Unit >
```
<h3 id="prop-bindNcPointerDown-Option-EvNcPointer---Unit-">prop bindNcPointerDown: Option <(EvNcPointer) -> Unit ></h3>

当指针在窗口的非工作区上触摸时触发
- 代码

```cj
mut prop bindNcPointerDown: Option <(EvNcPointer) -> Unit >
```
<h3 id="prop-bindNcPointerUp-Option-EvNcPointer---Unit-">prop bindNcPointerUp: Option <(EvNcPointer) -> Unit ></h3>

在窗口的非客户端区域上进行触摸的指针断开触摸时触发
- 代码

```cj
mut prop bindNcPointerUp: Option <(EvNcPointer) -> Unit >
```
<h3 id="prop-bindNcPointerUpdate-Option-EvNcPointer---Unit-">prop bindNcPointerUpdate: Option <(EvNcPointer) -> Unit ></h3>

当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发
- 代码

```cj
mut prop bindNcPointerUpdate: Option <(EvNcPointer) -> Unit >
```
<h3 id="prop-bindNcRButtonDblClk-Option-EvNcMouse---Unit-">prop bindNcRButtonDblClk: Option <(EvNcMouse) -> Unit ></h3>

非客户区双击鼠标右键
- 代码

```cj
mut prop bindNcRButtonDblClk: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcRButtonDown-Option-EvNcMouse---Unit-">prop bindNcRButtonDown: Option <(EvNcMouse) -> Unit ></h3>

非客户区按下鼠标右键
- 代码

```cj
mut prop bindNcRButtonDown: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcRButtonUp-Option-EvNcMouse---Unit-">prop bindNcRButtonUp: Option <(EvNcMouse) -> Unit ></h3>

非客户区释放鼠标右键
- 代码

```cj
mut prop bindNcRButtonUp: Option <(EvNcMouse) -> Unit >
```
<h3 id="prop-bindNcXButtonDblClk-Option-EvNcXMouse---Unit-">prop bindNcXButtonDblClk: Option <(EvNcXMouse) -> Unit ></h3>

非客户区双击鼠标X键
- 代码

```cj
mut prop bindNcXButtonDblClk: Option <(EvNcXMouse) -> Unit >
```
<h3 id="prop-bindNcXButtonDown-Option-EvNcXMouse---Unit-">prop bindNcXButtonDown: Option <(EvNcXMouse) -> Unit ></h3>

非客户区按下鼠标X键
- 代码

```cj
mut prop bindNcXButtonDown: Option <(EvNcXMouse) -> Unit >
```
<h3 id="prop-bindNcXButtonUp-Option-EvNcXMouse---Unit-">prop bindNcXButtonUp: Option <(EvNcXMouse) -> Unit ></h3>

非客户区释放鼠标X键
- 代码

```cj
mut prop bindNcXButtonUp: Option <(EvNcXMouse) -> Unit >
```
<h3 id="prop-bindNextDlgCtl-Option-EvNextDlgCtl---Unit-">prop bindNextDlgCtl: Option <(EvNextDlgCtl) -> Unit ></h3>

发送到对话框过程，以将键盘焦点设置为对话框中的其他控件
- 代码

```cj
mut prop bindNextDlgCtl: Option <(EvNextDlgCtl) -> Unit >
```
<h3 id="prop-bindNextMenu-Option-EvNextMenu---Unit-">prop bindNextMenu: Option <(EvNextMenu) -> Unit ></h3>

使用向右键或向左键在菜单栏和系统菜单之间切换时触发
- 代码

```cj
mut prop bindNextMenu: Option <(EvNextMenu) -> Unit >
```
<h3 id="prop-bindNotify-Option-EvCore---Int64-">prop bindNotify: Option <(EvCore) -> Int64 ></h3>

消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口
- 代码

```cj
mut prop bindNotify: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindNotifyFormat-Option-EvNotifyFormat---EmNotifyRtv-">prop bindNotifyFormat: Option <(EvNotifyFormat) -> EmNotifyRtv ></h3>

确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构
- 代码

```cj
mut prop bindNotifyFormat: Option <(EvNotifyFormat) -> EmNotifyRtv >
```
<h3 id="prop-bindPaintClipboard-Option-EvPaintClipboard---Unit-">prop bindPaintClipboard: Option <(EvPaintClipboard) -> Unit ></h3>

当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发
- 代码

```cj
mut prop bindPaintClipboard: Option <(EvPaintClipboard) -> Unit >
```
<h3 id="prop-bindPalletteChanged-Option-EvPallette---Unit-">prop bindPalletteChanged: Option <(EvPallette) -> Unit ></h3>

在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口
- 代码

```cj
mut prop bindPalletteChanged: Option <(EvPallette) -> Unit >
```
<h3 id="prop-bindPalletteIsChanging-Option-EvPallette---Unit-">prop bindPalletteIsChanging: Option <(EvPallette) -> Unit ></h3>

通知应用程序应用程序将实现其逻辑调色板
- 代码

```cj
mut prop bindPalletteIsChanging: Option <(EvPallette) -> Unit >
```
<h3 id="prop-bindParentNotify-Option-EvParentNotify---Unit-">prop bindParentNotify: Option <(EvParentNotify) -> Unit ></h3>

当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发
- 代码

```cj
mut prop bindParentNotify: Option <(EvParentNotify) -> Unit >
```
<h3 id="prop-bindPaste-Option-EvCore---Unit-">prop bindPaste: Option <(EvCore) -> Unit ></h3>

从剪贴板粘贴
- 代码

```cj
mut prop bindPaste: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerActivate-Option-EvPointerActivate---EmPointerActivate-">prop bindPointerActivate: Option <(EvPointerActivate) -> EmPointerActivate ></h3>

当触摸点指针激活窗口时触发
- 代码

```cj
mut prop bindPointerActivate: Option <(EvPointerActivate) -> EmPointerActivate >
```
<h3 id="prop-bindPointerCaptureChanged-Option-EvPointerCaptureChanged---Unit-">prop bindPointerCaptureChanged: Option <(EvPointerCaptureChanged) -> Unit ></h3>

当触摸点指针被窗口捕获时触发
- 代码

```cj
mut prop bindPointerCaptureChanged: Option <(EvPointerCaptureChanged) -> Unit >
```
<h3 id="prop-bindPointerDeviceChange-Option-EvCore---Unit-">prop bindPointerDeviceChange: Option <(EvCore) -> Unit ></h3>

当附加了数字化器的监视器的设置发生更改时触发
- 代码

```cj
mut prop bindPointerDeviceChange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerDeviceInRange-Option-EvCore---Unit-">prop bindPointerDeviceInRange: Option <(EvCore) -> Unit ></h3>

在输入数字化器的监视器的范围内检测到指针设备时触发
- 代码

```cj
mut prop bindPointerDeviceInRange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerDeviceOutOfRange-Option-EvCore---Unit-">prop bindPointerDeviceOutOfRange: Option <(EvCore) -> Unit ></h3>

当设备离开输入数字化器的监视器的范围时时触发
- 代码

```cj
mut prop bindPointerDeviceOutOfRange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerDown-Option-EvPointer---Unit-">prop bindPointerDown: Option <(EvPointer) -> Unit ></h3>

当指针在窗口的工作区上触摸时触发
- 代码

```cj
mut prop bindPointerDown: Option <(EvPointer) -> Unit >
```
<h3 id="prop-bindPointerEnter-Option-EvPointer---Unit-">prop bindPointerEnter: Option <(EvPointer) -> Unit ></h3>

当触摸点指针进入时触发
- 代码

```cj
mut prop bindPointerEnter: Option <(EvPointer) -> Unit >
```
<h3 id="prop-bindPointerHWheel-Option-EvPointerWheel---Unit-">prop bindPointerHWheel: Option <(EvPointerWheel) -> Unit ></h3>

在水平滚轮旋转时，使用前台键盘焦点发布到窗口
- 代码

```cj
mut prop bindPointerHWheel: Option <(EvPointerWheel) -> Unit >
```
<h3 id="prop-bindPointerHitTest-Option-EvCore---Unit-">prop bindPointerHitTest: Option <(EvCore) -> Unit ></h3>

首次检测到指针输入时发送到窗口
- 代码

```cj
mut prop bindPointerHitTest: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerLeave-Option-EvPointer---Unit-">prop bindPointerLeave: Option <(EvPointer) -> Unit ></h3>

当触摸点指针离开时触发
- 代码

```cj
mut prop bindPointerLeave: Option <(EvPointer) -> Unit >
```
<h3 id="prop-bindPointerRoutedAway-Option-EvCore---Unit-">prop bindPointerRoutedAway: Option <(EvCore) -> Unit ></h3>

当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发
- 代码

```cj
mut prop bindPointerRoutedAway: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerRoutedReleased-Option-EvCore---Unit-">prop bindPointerRoutedReleased: Option <(EvCore) -> Unit ></h3>

在当前进程上收到 PointerUp 消息时，发送到所有进程
- 代码

```cj
mut prop bindPointerRoutedReleased: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerRoutedTo-Option-EvCore---Unit-">prop bindPointerRoutedTo: Option <(EvCore) -> Unit ></h3>

在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程
- 代码

```cj
mut prop bindPointerRoutedTo: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindPointerUp-Option-EvPointer---Unit-">prop bindPointerUp: Option <(EvPointer) -> Unit ></h3>

在窗口的客户端区域上进行触摸的指针断开触摸时触发
- 代码

```cj
mut prop bindPointerUp: Option <(EvPointer) -> Unit >
```
<h3 id="prop-bindPointerUpdate-Option-EvPointer---Unit-">prop bindPointerUpdate: Option <(EvPointer) -> Unit ></h3>

当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发
- 代码

```cj
mut prop bindPointerUpdate: Option <(EvPointer) -> Unit >
```
<h3 id="prop-bindPointerWheel-Option-EvPointerWheel---Unit-">prop bindPointerWheel: Option <(EvPointerWheel) -> Unit ></h3>

旋转滚轮时，使用前台键盘焦点发布到窗口
- 代码

```cj
mut prop bindPointerWheel: Option <(EvPointerWheel) -> Unit >
```
<h3 id="prop-bindPowerBroadcast-Option-EvPowerBroadcast---Unit-">prop bindPowerBroadcast: Option <(EvPowerBroadcast) -> Unit ></h3>

通知应用程序发生了某个电源管理事件
- 代码

```cj
mut prop bindPowerBroadcast: Option <(EvPowerBroadcast) -> Unit >
```
<h3 id="prop-bindPrint-Option-EvPrint---Unit-">prop bindPrint: Option <(EvPrint) -> Unit ></h3>

请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身
- 代码

```cj
mut prop bindPrint: Option <(EvPrint) -> Unit >
```
<h3 id="prop-bindPrintClient-Option-EvPrint---Unit-">prop bindPrintClient: Option <(EvPrint) -> Unit ></h3>

请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中
- 代码

```cj
mut prop bindPrintClient: Option <(EvPrint) -> Unit >
```
<h3 id="prop-bindQueryDragIcon-Option-EvCore---CPointer--Unit-">prop bindQueryDragIcon: Option <(EvCore) -> CPointer < Unit >></h3>

发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。
> 应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 该光标或图标必须与显示驱动程序的分辨率兼容。 如果应用程序返回 NULL，则系统将显示默认游标

- 代码

```cj
mut prop bindQueryDragIcon: Option <(EvCore) -> CPointer < Unit >>
```
<h3 id="prop-bindQueryEndSession-Option-EvQueryEndSession---Bool-">prop bindQueryEndSession: Option <(EvQueryEndSession) -> Bool ></h3>

当用户选择结束会话或应用程序调用某个系统关闭函数时触发
- 代码

```cj
mut prop bindQueryEndSession: Option <(EvQueryEndSession) -> Bool >
```
<h3 id="prop-bindQueryNewPalette-Option-EvCore---Bool-">prop bindQueryNewPalette: Option <(EvCore) -> Bool ></h3>

窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板
- 代码

```cj
mut prop bindQueryNewPalette: Option <(EvCore) -> Bool >
```
<h3 id="prop-bindQueryOpen-Option-EvCore---Bool-">prop bindQueryOpen: Option <(EvCore) -> Bool ></h3>

当用户请求将窗口还原到其以前的大小和位置时，发送到图标
- 代码

```cj
mut prop bindQueryOpen: Option <(EvCore) -> Bool >
```
<h3 id="prop-bindQueryUIState-Option-EvCore---Int64-">prop bindQueryUIState: Option <(EvCore) -> Int64 ></h3>

调用以检索窗口的用户界面 (UI) 状态
> 如果焦点指示器和键盘快捷键可见，则返回值为 0UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。UISF_HIDEACCEL 0x2 键盘加速键已隐藏。UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。

- 代码

```cj
mut prop bindQueryUIState: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindQueueSync-Option-EvCore---Unit-">prop bindQueueSync: Option <(EvCore) -> Unit ></h3>

由基于计算机的训练 (CBT) 应用程序发送触发
- 代码

```cj
mut prop bindQueueSync: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindRButtonDblClk-Option-EvMouse---Unit-">prop bindRButtonDblClk: Option <(EvMouse) -> Unit ></h3>

客户区双击鼠标右键
- 代码

```cj
mut prop bindRButtonDblClk: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindRButtonDown-Option-EvMouse---Unit-">prop bindRButtonDown: Option <(EvMouse) -> Unit ></h3>

客户区按下鼠标右键
- 代码

```cj
mut prop bindRButtonDown: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindRButtonUp-Option-EvMouse---Unit-">prop bindRButtonUp: Option <(EvMouse) -> Unit ></h3>

客户区释放鼠标右键
- 代码

```cj
mut prop bindRButtonUp: Option <(EvMouse) -> Unit >
```
<h3 id="prop-bindRenderAllFormats-Option-EvCore---Unit-">prop bindRenderAllFormats: Option <(EvCore) -> Unit ></h3>

如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者
- 代码

```cj
mut prop bindRenderAllFormats: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindRenderFormat-Option-EvRenderFormat---Unit-">prop bindRenderFormat: Option <(EvRenderFormat) -> Unit ></h3>

呈现剪贴板触发
- 代码

```cj
mut prop bindRenderFormat: Option <(EvRenderFormat) -> Unit >
```
<h3 id="prop-bindSetCursor-Option-EvSetCursor---Unit-">prop bindSetCursor: Option <(EvSetCursor) -> Unit ></h3>

未捕获鼠标输入并且鼠标光标在窗口内移动
- 代码

```cj
mut prop bindSetCursor: Option <(EvSetCursor) -> Unit >
```
<h3 id="prop-bindSetFocus-Option-EvSetFocus---Unit-">prop bindSetFocus: Option <(EvSetFocus) -> Unit ></h3>

窗口获得焦点
- 代码

```cj
mut prop bindSetFocus: Option <(EvSetFocus) -> Unit >
```
<h3 id="prop-bindSetFont-Option-EvSetFont---Unit-">prop bindSetFont: Option <(EvSetFont) -> Unit ></h3>

设置控件在绘制文本时要使用的字体
- 代码

```cj
mut prop bindSetFont: Option <(EvSetFont) -> Unit >
```
<h3 id="prop-bindSetHotKey-Option-EvSetHotKey---Int64-">prop bindSetHotKey: Option <(EvSetHotKey) -> Int64 ></h3>

发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口
> 返回值 -1 函数不成功;热键无效。返回值 0 函数不成功;窗口无效。返回值 1 函数成功，并且没有其他窗口具有相同的热键。返回值 2 函数成功，但另一个窗口已具有相同的热键。

- 代码

```cj
mut prop bindSetHotKey: Option <(EvSetHotKey) -> Int64 >
```
<h3 id="prop-bindSetIcon-Option-EvSetIcon---CPointer--Unit-">prop bindSetIcon: Option <(EvSetIcon) -> CPointer < Unit >></h3>

设置新图标
- 代码

```cj
mut prop bindSetIcon: Option <(EvSetIcon) -> CPointer < Unit >>
```
<h3 id="prop-bindSetRedraw-Option-EvSetRedraw---Unit-">prop bindSetRedraw: Option <(EvSetRedraw) -> Unit ></h3>

窗口是否可重绘
- 代码

```cj
mut prop bindSetRedraw: Option <(EvSetRedraw) -> Unit >
```
<h3 id="prop-bindSetText-Option-EvSetText---Bool-">prop bindSetText: Option <(EvSetText) -> Bool ></h3>

窗口设置文本
- 代码

```cj
mut prop bindSetText: Option <(EvSetText) -> Bool >
```
<h3 id="prop-bindSettingChange-Option-EvSettingChange---Unit-">prop bindSettingChange: Option <(EvSettingChange) -> Unit ></h3>

系统在参数设置更改时触发
- 代码

```cj
mut prop bindSettingChange: Option <(EvSettingChange) -> Unit >
```
<h3 id="prop-bindShowWindow-Option-EvShow---Unit-">prop bindShowWindow: Option <(EvShow) -> Unit ></h3>

窗口显示或隐藏
- 代码

```cj
mut prop bindShowWindow: Option <(EvShow) -> Unit >
```
<h3 id="prop-bindSize-Option-EvSize---Unit-">prop bindSize: Option <(EvSize) -> Unit ></h3>

窗口尺寸调整
- 代码

```cj
mut prop bindSize: Option <(EvSize) -> Unit >
```
<h3 id="prop-bindSizeClipboard-Option-EvSizeClipboard---Unit-">prop bindSizeClipboard: Option <(EvSizeClipboard) -> Unit ></h3>

剪贴板查看器尺寸更改
- 代码

```cj
mut prop bindSizeClipboard: Option <(EvSizeClipboard) -> Unit >
```
<h3 id="prop-bindSizing-Option-EvSizing---Unit-">prop bindSizing: Option <(EvSizing) -> Unit ></h3>

窗口正在调整尺寸中
- 代码

```cj
mut prop bindSizing: Option <(EvSizing) -> Unit >
```
<h3 id="prop-bindStyleChanged-Option-EvStyleChange---Unit-">prop bindStyleChanged: Option <(EvStyleChange) -> Unit ></h3>

窗口的一个或多个样式已更改时触发
- 代码

```cj
mut prop bindStyleChanged: Option <(EvStyleChange) -> Unit >
```
<h3 id="prop-bindStyleChanging-Option-EvStyleChange---Unit-">prop bindStyleChanging: Option <(EvStyleChange) -> Unit ></h3>

将更改窗口的一个或多个样式时触发
- 代码

```cj
mut prop bindStyleChanging: Option <(EvStyleChange) -> Unit >
```
<h3 id="prop-bindSyncPaint-Option-EvCore---Int64-">prop bindSyncPaint: Option <(EvCore) -> Int64 ></h3>

用于同步绘制，同时避免链接独立的 GUI 线程
- 代码

```cj
mut prop bindSyncPaint: Option <(EvCore) -> Int64 >
```
<h3 id="prop-bindSysChar-Option-EvChar---Unit-">prop bindSysChar: Option <(EvChar) -> Unit ></h3>

系统字符输入
- 代码

```cj
mut prop bindSysChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindSysColorChange-Option-EvCore---Unit-">prop bindSysColorChange: Option <(EvCore) -> Unit ></h3>

系统配色更改
- 代码

```cj
mut prop bindSysColorChange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindSysCommand-Option-EvSysCommand---Int64-">prop bindSysCommand: Option <(EvSysCommand) -> Int64 ></h3>

系统命令触发
- 代码

```cj
mut prop bindSysCommand: Option <(EvSysCommand) -> Int64 >
```
<h3 id="prop-bindSysDeadChar-Option-EvChar---Unit-">prop bindSysDeadChar: Option <(EvChar) -> Unit ></h3>

系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）
- 代码

```cj
mut prop bindSysDeadChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindSysKeyDown-Option-EvKey---Unit-">prop bindSysKeyDown: Option <(EvKey) -> Unit ></h3>

系统键按下（当用户释放按住 Alt 键时按下的键）
- 代码

```cj
mut prop bindSysKeyDown: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindSysKeyUp-Option-EvKey---Unit-">prop bindSysKeyUp: Option <(EvKey) -> Unit ></h3>

系统键释放（当用户释放按住 Alt 键时按下的键）
- 代码

```cj
mut prop bindSysKeyUp: Option <(EvKey) -> Unit >
```
<h3 id="prop-bindTCard-Option-EvTCard---Unit-">prop bindTCard: Option <(EvTCard) -> Unit ></h3>

当用户单击可创作型按钮时触发
- 代码

```cj
mut prop bindTCard: Option <(EvTCard) -> Unit >
```
<h3 id="prop-bindThemeChanged-Option-EvCore---Unit-">prop bindThemeChanged: Option <(EvCore) -> Unit ></h3>

在系统主题更改事件后触发
- 代码

```cj
mut prop bindThemeChanged: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindTimeChange-Option-EvCore---Unit-">prop bindTimeChange: Option <(EvCore) -> Unit ></h3>

系统时间被更改
- 代码

```cj
mut prop bindTimeChange: Option <(EvCore) -> Unit >
```
<h3 id="prop-bindTimer-Option-EvTimer---Unit-">prop bindTimer: Option <(EvTimer) -> Unit ></h3>

时钟事件
- 代码

```cj
mut prop bindTimer: Option <(EvTimer) -> Unit >
```
<h3 id="prop-bindTouch-Option-EvTouch---Unit-">prop bindTouch: Option <(EvTouch) -> Unit ></h3>

触屏事件
- 代码

```cj
mut prop bindTouch: Option <(EvTouch) -> Unit >
```
<h3 id="prop-bindTouchHitTesting-Option-EvTouchHitTesting---Int64-">prop bindTouchHitTesting: Option <(EvTouchHitTesting) -> Int64 ></h3>

向下发送到触摸的窗口，以确定最有可能的触摸目标
- 代码

```cj
mut prop bindTouchHitTesting: Option <(EvTouchHitTesting) -> Int64 >
```
<h3 id="prop-bindUnDo-Option-EvCore---Bool-">prop bindUnDo: Option <(EvCore) -> Bool ></h3>

撤销编辑控件的上一次操作
- 代码

```cj
mut prop bindUnDo: Option <(EvCore) -> Bool >
```
<h3 id="prop-bindUnInitMenuPopup-Option-EvUnInitMenuPopup---Unit-">prop bindUnInitMenuPopup: Option <(EvUnInitMenuPopup) -> Unit ></h3>

在下拉菜单或子菜单已销毁时触发
- 代码

```cj
mut prop bindUnInitMenuPopup: Option <(EvUnInitMenuPopup) -> Unit >
```
<h3 id="prop-bindUniChar-Option-EvChar---Unit-">prop bindUniChar: Option <(EvChar) -> Unit ></h3>

Unicode字符输入 UTF-32
- 代码

```cj
mut prop bindUniChar: Option <(EvChar) -> Unit >
```
<h3 id="prop-bindUpdateUIState-Option-EvUIState---Unit-">prop bindUpdateUIState: Option <(EvUIState) -> Unit ></h3>

调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态
- 代码

```cj
mut prop bindUpdateUIState: Option <(EvUIState) -> Unit >
```
<h3 id="prop-bindVKeyToItem-Option-EvVKeyToItem---Int64-">prop bindVKeyToItem: Option <(EvVKeyToItem) -> Int64 ></h3>

列表框发送给其所有者，以响应 KeyDown 事件
> 返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。返回值 -1 表示列表框应执行默认操作来响应击键。不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作

- 代码

```cj
mut prop bindVKeyToItem: Option <(EvVKeyToItem) -> Int64 >
```
<h3 id="prop-bindVScroll-Option-EvScroll---Unit-">prop bindVScroll: Option <(EvScroll) -> Unit ></h3>

垂直滚动条事件
- 代码

```cj
mut prop bindVScroll: Option <(EvScroll) -> Unit >
```
<h3 id="prop-bindVScrollClipboard-Option-EvScrollClipboard---Unit-">prop bindVScrollClipboard: Option <(EvScrollClipboard) -> Unit ></h3>

剪贴板查看器垂直滚动条事件
- 代码

```cj
mut prop bindVScrollClipboard: Option <(EvScrollClipboard) -> Unit >
```
<h3 id="prop-bindWindowPosChanged-Option-EvWindowPosChange---Unit-">prop bindWindowPosChanged: Option <(EvWindowPosChange) -> Unit ></h3>

更改大小、位置或 Z 顺序时触发
- 代码

```cj
mut prop bindWindowPosChanged: Option <(EvWindowPosChange) -> Unit >
```
<h3 id="prop-bindWindowPosChanging-Option-EvWindowPosChange---Unit-">prop bindWindowPosChanging: Option <(EvWindowPosChange) -> Unit ></h3>

即将更改大小、位置或 Z 顺序时触发
- 代码

```cj
mut prop bindWindowPosChanging: Option <(EvWindowPosChange) -> Unit >
```
<h3 id="prop-bindWtsSessionChange-Option-EvWtsSessionChange---Unit-">prop bindWtsSessionChange: Option <(EvWtsSessionChange) -> Unit ></h3>

通知应用程序会话状态的更改
- 代码

```cj
mut prop bindWtsSessionChange: Option <(EvWtsSessionChange) -> Unit >
```
<h3 id="prop-bindXButtonDblClk-Option-EvXMouse---Unit-">prop bindXButtonDblClk: Option <(EvXMouse) -> Unit ></h3>

客户区双击鼠标X键
- 代码

```cj
mut prop bindXButtonDblClk: Option <(EvXMouse) -> Unit >
```
<h3 id="prop-bindXButtonDown-Option-EvXMouse---Unit-">prop bindXButtonDown: Option <(EvXMouse) -> Unit ></h3>

客户区按下鼠标X键
- 代码

```cj
mut prop bindXButtonDown: Option <(EvXMouse) -> Unit >
```
<h3 id="prop-bindXButtonUp-Option-EvXMouse---Unit-">prop bindXButtonUp: Option <(EvXMouse) -> Unit ></h3>

客户区释放鼠标X键
- 代码

```cj
mut prop bindXButtonUp: Option <(EvXMouse) -> Unit >
```
