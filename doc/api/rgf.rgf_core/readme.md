# 包 rgf.rgf_core 

## API列表

## 函数
|  名称   | 描述  |
|  ----  | ----  |
|[rsCreateSysTimer(CFunc<(CPointer<Unit>,UInt8)->Unit>,CPointer<Unit>,UInt32,UInt32)](./func.md#func-rsCreateSysTimerCFuncCPointerUnitUInt8-UnitCPointerUnitUInt32UInt32)|设置一个定时器|
|[rsDestroy(ContextPtr)](./func.md#func-rsDestroyContextPtr)|RGF绘制库全局释放|
|[rsDestroySysTimer(RgfTimer)](./func.md#func-rsDestroySysTimerRgfTimer)|注销一个定时器|
|[rsGetContext()](./func.md#func-rsGetContext)|获取全局上下文|
|[rsGetMonitorFromPoint(Int32,Int32)](./func.md#func-rsGetMonitorFromPointInt32Int32)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(Point)](./func.md#func-rsGetMonitorFromPointPoint)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(FPoint)](./func.md#func-rsGetMonitorFromPointFPoint)|获取点所在的显示器工作区宽高|
|[rsInitialize()](./func.md#func-rsInitialize)|RGF绘制库全局初始化|
|[rsMain(()->Unit,()->Unit,RunMode)](./func.md#func-rsMain-Unit-UnitRunMode)|RGF库主入口函数|
|[rsMain(()->Unit)](./func.md#func-rsMain-Unit)|RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)|
|[rsMain(()->Unit,()->Unit)](./func.md#func-rsMain-Unit-Unit)|RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)|
|[rsMain(()->Unit)](./func.md#func-rsMain-Unit)|RGF库主入口函数(Debug：直接基于仓颉主线程)|
|[rsMain(()->Unit,()->Unit)](./func.md#func-rsMain-Unit-Unit)|RGF库主入口函数(Debug：直接基于仓颉主线程)|
|[rsModRefToCurrDir()](./func.md#func-rsModRefToCurrDir)|模块当前路径配置本函数将当前程序的存储路径作为相对路径的起始点|
|[ruFinished()](./func.md#func-ruFinished)|判断RGF库是否执行完成|
|[ruFree(CPointer<Unit>)](./func.md#func-ruFreeCPointerUnit)|释放宽字符串本函数用于释放 ruStrToWStr 函数申请的内存空间|
|[ruLlToPtr(IntNative)](./func.md#func-ruLlToPtrIntNative)|将有符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针（极少数情况下使用）|
|[ruRedefBit(T1)where T1 <: LittleEndianOrder < T1 > & CTypeT2 <: LittleEndianOrder < T2 > & CType](./func.md#func-ruRedefBitT1where-T1--LittleEndianOrder--T1---CTypeT2--LittleEndianOrder--T2---CType)|从内存比特层面重解释数据值(类似C++的联合体类型)|
|[ruSafeCStruct(Int64,(CPointer<T>)->RT)where T <: CType](./func.md#func-ruSafeCStructInt64CPointerT-RTwhere-T--CType)|自动创建CType内存，并且自动释放|
|[ruStrToCStr(String,(LPWSTR)->T)](./func.md#func-ruStrToCStrStringLPWSTR-T)|字符串编码转换与自动释放|
|[ruStrToWStr(String)](./func.md#func-ruStrToWStrString)|将Cangjie字符串转换为C宽字符串(含编码转换)|
|[ruToHdc(RgfHdc)](./func.md#func-ruToHdcRgfHdc)|RgfHdc 转 Win HDC|
|[ruToHwnd(RgfHwnd)](./func.md#func-ruToHwndRgfHwnd)|RgfHwnd 转 Win Hwnd|
|[ruTween(Float32,Float32,Float32,Tween)](./func.md#func-ruTweenFloat32Float32Float32Tween)|RGF缓动函数本函数用于将线性运动转为非线性运动|
|[ruUllToPtr(UIntNative)](./func.md#func-ruUllToPtrUIntNative)|将无符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针|
|[ruWStrToStr(LPWSTR)](./func.md#func-ruWStrToStrLPWSTR)|将C宽字符串转换为Cangjie字符串(含编码转换)|
|[ruWStrlen(LPWSTR)](./func.md#func-ruWStrlenLPWSTR)|获取C宽字符串长度|
|[rwBatchMove(Array<(RgfHwnd,Int32,Int32,Int32,Int32)>)](./func.md#func-rwBatchMoveArrayRgfHwndInt32Int32Int32Int32)|批量移动窗口|
|[rwBatchMove(Array<(WinCore,Int32,Int32,Int32,Int32)>)](./func.md#func-rwBatchMoveArrayWinCoreInt32Int32Int32Int32)|批量移动窗口|
|[rwBatchMove(Array<(IWinMethod,Int32,Int32,Int32,Int32)>)](./func.md#func-rwBatchMoveArrayIWinMethodInt32Int32Int32Int32)|批量移动窗口|
|[rwDefWindowProc(RgfHwnd,UInt32,UInt64,Int64)](./func.md#func-rwDefWindowProcRgfHwndUInt32UInt64Int64)|DefWindowProc 包装函数|
|[rwGetRgfClass(RgfHwnd)](./func.md#func-rwGetRgfClassRgfHwnd)|通过句柄获取窗口类|
|[rwIsMainWin(WinCore)](./func.md#func-rwIsMainWinWinCore)|判断窗口是否为主窗口|
|[rwIsMainWin(RgfHwnd)](./func.md#func-rwIsMainWinRgfHwnd)|判断窗口是否为主窗口|
|[rwIsMainWin(IWinMethod)](./func.md#func-rwIsMainWinIWinMethod)|判断窗口是否为主窗口|
|[rwRegister(WinContext,String,UInt32,Int32)](./func.md#func-rwRegisterWinContextStringUInt32Int32)|RGF绘制库封装的窗口类注册方法|
|[rwUnregister(WinContext)](./func.md#func-rwUnregisterWinContext)|RGF绘制库封装的窗口类注销方法|

## 类
|  名称   | 描述  |
|  ----  | ----  |
|[BindSurface](./class/BindSurface.md#class-BindSurface)|绑定式渲染表面|
|[Bitmap](./class/Bitmap.md#class-Bitmap)|位图|
|[BitmapBrush](./class/BitmapBrush.md#class-BitmapBrush)|位图画刷|
|[Brush](./class/Brush.md#class-Brush)|画刷父类|
|[ClusterMetrics](./class/ClusterMetrics.md#class-ClusterMetrics)|字形集群度量结果|
|[Color](./class/Color.md#class-Color)|色彩值|
|[ColorUtils](./class/ColorUtils.md#class-ColorUtils)|色彩工具类|
|[EvActivate](./class/EvActivate.md#class-EvActivate)|窗口激活 - 事件参数|
|[EvActivateApp](./class/EvActivateApp.md#class-EvActivateApp)|跨应用窗口激活变更 - 事件参数|
|[EvAppCommand](./class/EvAppCommand.md#class-EvAppCommand)|应用程序命令 - 事件参数|
|[EvAskCbFormatName](./class/EvAskCbFormatName.md#class-EvAskCbFormatName)|询问剪贴板格式名 - 事件参数|
|[EvCalcSize](./class/EvCalcSize.md#class-EvCalcSize)|计算窗口矩形 - 事件参数|
|[EvCaptureChanged](./class/EvCaptureChanged.md#class-EvCaptureChanged)|鼠标捕获状态变更 - 事件参数|
|[EvChangeCbChain](./class/EvChangeCbChain.md#class-EvChangeCbChain)|变更剪贴板链 - 事件参数|
|[EvChar](./class/EvChar.md#class-EvChar)|输入字符 - 事件参数|
|[EvCompacting](./class/EvCompacting.md#class-EvCompacting)|当系统在30到60秒间隔内检测到超过12.5%的系统时间用于压缩内存时触发压缩事件 - 事件参数|
|[EvCompareItem](./class/EvCompareItem.md#class-EvCompareItem)|比较 - 事件参数|
|[EvContextMenu](./class/EvContextMenu.md#class-EvContextMenu)|上下文菜单 - 事件参数|
|[EvCopyData](./class/EvCopyData.md#class-EvCopyData)|复制数据 - 事件参数|
|[EvCore](./class/EvCore.md#class-EvCore)|核心事件参数|
|[EvCreate](./class/EvCreate.md#class-EvCreate)|创建窗口 - 事件参数|
|[EvCtlColor](./class/EvCtlColor.md#class-EvCtlColor)|更改组件色彩 - 事件参数|
|[EvDeleteItem](./class/EvDeleteItem.md#class-EvDeleteItem)|删除项 - 事件参数|
|[EvDevModeChange](./class/EvDevModeChange.md#class-EvDevModeChange)|用户更改设备模式设置 - 事件参数|
|[EvDeviceChange](./class/EvDeviceChange.md#class-EvDeviceChange)|设备变更 - 事件参数|
|[EvDisplayChange](./class/EvDisplayChange.md#class-EvDisplayChange)|显示器变更 - 事件参数|
|[EvDpiChanged](./class/EvDpiChanged.md#class-EvDpiChanged)|DPI变更 - 事件参数|
|[EvDrawItem](./class/EvDrawItem.md#class-EvDrawItem)|单项绘制 - 事件参数|
|[EvDropFiles](./class/EvDropFiles.md#class-EvDropFiles)|窗口拖放文件 - 事件参数|
|[EvDwmColorizationColorChanged](./class/EvDwmColorizationColorChanged.md#class-EvDwmColorizationColorChanged)|DWM着色器色彩变更 - 事件参数|
|[EvDwmNcRenderingChanged](./class/EvDwmNcRenderingChanged.md#class-EvDwmNcRenderingChanged)|DWM非客户区渲染变更 - 事件参数|
|[EvDwmSendIconicThumbnail](./class/EvDwmSendIconicThumbnail.md#class-EvDwmSendIconicThumbnail)|DWM获取缩略图 - 事件参数|
|[EvDwmWindowMaximizedChange](./class/EvDwmWindowMaximizedChange.md#class-EvDwmWindowMaximizedChange)|DWM窗口最大化变更 - 事件参数|
|[EvEnable](./class/EvEnable.md#class-EvEnable)|可用性变更 - 事件参数|
|[EvEndSession](./class/EvEndSession.md#class-EvEndSession)|结束会话|
|[EvEnterIdle](./class/EvEnterIdle.md#class-EvEnterIdle)|进入空闲状态 - 事件参数|
|[EvGesture](./class/EvGesture.md#class-EvGesture)|手势触控 - 事件参数|
|[EvGestureNotify](./class/EvGestureNotify.md#class-EvGestureNotify)|手势触控通知 - 事件参数|
|[EvGetDlgCode](./class/EvGetDlgCode.md#class-EvGetDlgCode)|特殊键代码处理 - 事件参数|
|[EvGetDlgCodeSubStruct](./class/EvGetDlgCodeSubStruct.md#class-EvGetDlgCodeSubStruct)|获取对话框代码子结构 - 事件参数|
|[EvGetDpiScaledSize](./class/EvGetDpiScaledSize.md#class-EvGetDpiScaledSize)|窗口DPI缩放变更 - 事件参数|
|[EvGetIcon](./class/EvGetIcon.md#class-EvGetIcon)|获取图标 - 事件参数|
|[EvGetMinMaxInfo](./class/EvGetMinMaxInfo.md#class-EvGetMinMaxInfo)|窗口的大小或位置即将更改 - 事件参数|
|[EvGetObject](./class/EvGetObject.md#class-EvGetObject)|获取对象 - 事件参数|
|[EvGetText](./class/EvGetText.md#class-EvGetText)|获取文本 - 事件参数|
|[EvGetTitleBarInfoEx](./class/EvGetTitleBarInfoEx.md#class-EvGetTitleBarInfoEx)|扩展标题栏信息 - 事件参数|
|[EvHelp](./class/EvHelp.md#class-EvHelp)|用户请求帮助 - 事件参数|
|[EvHotKey](./class/EvHotKey.md#class-EvHotKey)|热键触发 - 事件参数|
|[EvImeComposition](./class/EvImeComposition.md#class-EvImeComposition)|输入法IME组合窗 - 事件参数|
|[EvImeSelect](./class/EvImeSelect.md#class-EvImeSelect)|输入法IME选择 - 事件参数|
|[EvImeSetContext](./class/EvImeSetContext.md#class-EvImeSetContext)|输入法IME设置上下文 - 事件参数|
|[EvInitDialog](./class/EvInitDialog.md#class-EvInitDialog)|初始化对话框 - 事件参数|
|[EvInitMenu](./class/EvInitMenu.md#class-EvInitMenu)|初始化菜单 - 事件参数|
|[EvInitMenuPopup](./class/EvInitMenuPopup.md#class-EvInitMenuPopup)|初始化弹出式菜单 - 事件参数|
|[EvInput](./class/EvInput.md#class-EvInput)|输入 - 事件参数|
|[EvInputDeviceChange](./class/EvInputDeviceChange.md#class-EvInputDeviceChange)|输入设备变更 - 事件参数|
|[EvInputLangChange](./class/EvInputLangChange.md#class-EvInputLangChange)|输入语言变更 - 事件参数|
|[EvInputLangChangeRequest](./class/EvInputLangChangeRequest.md#class-EvInputLangChangeRequest)|输入语言变更请求 - 事件参数|
|[EvKey](./class/EvKey.md#class-EvKey)|触发键 - 事件参数|
|[EvKillFocus](./class/EvKillFocus.md#class-EvKillFocus)|失去焦点 - 事件参数|
|[EvMDICreate](./class/EvMDICreate.md#class-EvMDICreate)|多文档窗口创建 - 事件参数|
|[EvMDIDistributed](./class/EvMDIDistributed.md#class-EvMDIDistributed)|多文档窗口子窗口布局 - 事件参数|
|[EvMDIHwnd](./class/EvMDIHwnd.md#class-EvMDIHwnd)|多文档窗口句柄 - 事件参数|
|[EvMDINext](./class/EvMDINext.md#class-EvMDINext)|多文档窗口激活下一个或上一个子窗口 - 事件参数|
|[EvMDISetMenu](./class/EvMDISetMenu.md#class-EvMDISetMenu)|多文档窗口设置菜单 - 事件参数|
|[EvMeasureItem](./class/EvMeasureItem.md#class-EvMeasureItem)|单项度量 - 事件参数|
|[EvMenuChar](./class/EvMenuChar.md#class-EvMenuChar)|菜单字符处理 - 事件参数|
|[EvMenuGetObject](./class/EvMenuGetObject.md#class-EvMenuGetObject)|菜单获取对象|
|[EvMenuIdx](./class/EvMenuIdx.md#class-EvMenuIdx)|菜单索引 - 事件参数|
|[EvMenuLoop](./class/EvMenuLoop.md#class-EvMenuLoop)|菜单循环处理 - 事件参数|
|[EvMenuSelect](./class/EvMenuSelect.md#class-EvMenuSelect)|菜单选中 - 事件参数|
|[EvMouse](./class/EvMouse.md#class-EvMouse)|鼠标操作 - 事件参数|
|[EvMouseActivate](./class/EvMouseActivate.md#class-EvMouseActivate)|鼠标激活窗口 - 事件参数|
|[EvMouseWheel](./class/EvMouseWheel.md#class-EvMouseWheel)|鼠标滚轮滚动 - 事件参数|
|[EvMove](./class/EvMove.md#class-EvMove)|移动窗口 - 事件参数|
|[EvMoving](./class/EvMoving.md#class-EvMoving)|窗口正在移动 - 事件参数|
|[EvNcActivate](./class/EvNcActivate.md#class-EvNcActivate)|非客户区激活 - 事件参数|
|[EvNcHitTest](./class/EvNcHitTest.md#class-EvNcHitTest)|非客户区命中测试 - 事件参数|
|[EvNcMouse](./class/EvNcMouse.md#class-EvNcMouse)|非客户区鼠标操作 - 事件参数|
|[EvNcMouseHit](./class/EvNcMouseHit.md#class-EvNcMouseHit)|非客户区鼠标命中测试 - 事件参数|
|[EvNcPaint](./class/EvNcPaint.md#class-EvNcPaint)|非客户区绘制 - 事件参数|
|[EvNcPointer](./class/EvNcPointer.md#class-EvNcPointer)|非客户区点位 - 事件参数|
|[EvNcXMouse](./class/EvNcXMouse.md#class-EvNcXMouse)|非客户区X鼠标操作 - 事件参数|
|[EvNextDlgCtl](./class/EvNextDlgCtl.md#class-EvNextDlgCtl)|对话框焦点变更 - 事件参数|
|[EvNextMenu](./class/EvNextMenu.md#class-EvNextMenu)|下一个菜单项 - 事件参数|
|[EvNotifyFormat](./class/EvNotifyFormat.md#class-EvNotifyFormat)|确定窗口接受 ANSI 或 Unicode 结构 - 事件参数|
|[EvPaintClipboard](./class/EvPaintClipboard.md#class-EvPaintClipboard)|剪贴板重绘触发 - 事件参数|
|[EvPallette](./class/EvPallette.md#class-EvPallette)|调色板 - 事件参数|
|[EvParentNotify](./class/EvParentNotify.md#class-EvParentNotify)|父级通知 - 事件参数|
|[EvPointer](./class/EvPointer.md#class-EvPointer)|窗口点位 - 事件参数|
|[EvPointerActivate](./class/EvPointerActivate.md#class-EvPointerActivate)|窗口点位激活 - 事件参数|
|[EvPointerCaptureChanged](./class/EvPointerCaptureChanged.md#class-EvPointerCaptureChanged)|窗口点位捕获状态变更 - 事件参数|
|[EvPointerWheel](./class/EvPointerWheel.md#class-EvPointerWheel)|旋转滚轮 - 事件参数|
|[EvPowerBroadcast](./class/EvPowerBroadcast.md#class-EvPowerBroadcast)|电量状态广播 - 事件参数|
|[EvPrint](./class/EvPrint.md#class-EvPrint)|打印 - 事件参数|
|[EvQueryEndSession](./class/EvQueryEndSession.md#class-EvQueryEndSession)|查询结束会话 - 事件参数|
|[EvRenderFormat](./class/EvRenderFormat.md#class-EvRenderFormat)|呈现剪贴板 - 事件参数|
|[EvScroll](./class/EvScroll.md#class-EvScroll)|滚动条滚动 - 事件参数|
|[EvScrollClipboard](./class/EvScrollClipboard.md#class-EvScrollClipboard)|剪贴板滚动 - 事件参数|
|[EvSetCursor](./class/EvSetCursor.md#class-EvSetCursor)|设置光标 - 事件参数|
|[EvSetFocus](./class/EvSetFocus.md#class-EvSetFocus)|获得焦点 - 事件参数|
|[EvSetFont](./class/EvSetFont.md#class-EvSetFont)|设置字体 - 事件参数|
|[EvSetHotKey](./class/EvSetHotKey.md#class-EvSetHotKey)|设置热键 - 事件参数|
|[EvSetIcon](./class/EvSetIcon.md#class-EvSetIcon)|设置图标 - 事件参数|
|[EvSetRedraw](./class/EvSetRedraw.md#class-EvSetRedraw)|设置是否可以重绘 - 事件参数|
|[EvSetText](./class/EvSetText.md#class-EvSetText)|设置文本 - 事件参数|
|[EvSettingChange](./class/EvSettingChange.md#class-EvSettingChange)|系统参数设置变更 - 事件参数|
|[EvShow](./class/EvShow.md#class-EvShow)|可视状态变更 - 事件参数|
|[EvSize](./class/EvSize.md#class-EvSize)|窗口尺寸变更 - 事件参数|
|[EvSizeClipboard](./class/EvSizeClipboard.md#class-EvSizeClipboard)|剪贴板尺寸变更 - 事件参数|
|[EvSizing](./class/EvSizing.md#class-EvSizing)|窗口正在改变尺寸 - 事件参数|
|[EvStyleChange](./class/EvStyleChange.md#class-EvStyleChange)|窗口风格变更 - 事件参数|
|[EvSysCommand](./class/EvSysCommand.md#class-EvSysCommand)|系统命令 - 事件参数|
|[EvTCard](./class/EvTCard.md#class-EvTCard)|用户触发帮助卡片 - 事件参数|
|[EvTimer](./class/EvTimer.md#class-EvTimer)|定时消息 - 事件参数|
|[EvTouch](./class/EvTouch.md#class-EvTouch)|多指触控 - 事件参数|
|[EvTouchHitTesting](./class/EvTouchHitTesting.md#class-EvTouchHitTesting)|多指触控命中测试 - 事件参数|
|[EvUIState](./class/EvUIState.md#class-EvUIState)|修改用户界面状态 - 事件参数|
|[EvUnInitMenuPopup](./class/EvUnInitMenuPopup.md#class-EvUnInitMenuPopup)|下拉菜单或子菜单已销毁 - 事件参数|
|[EvVKeyToItem](./class/EvVKeyToItem.md#class-EvVKeyToItem)|按下键跳转到指定项 - 事件参数|
|[EvWindowPosChange](./class/EvWindowPosChange.md#class-EvWindowPosChange)|窗口位置变更 - 事件参数|
|[EvWtsSessionChange](./class/EvWtsSessionChange.md#class-EvWtsSessionChange)|通知应用程序会话状态的更改 - 事件参数|
|[EvXMouse](./class/EvXMouse.md#class-EvXMouse)|X鼠标操作 - 事件参数|
|[FPoint](./class/FPoint.md#class-FPoint)|浮点位置值|
|[FRect](./class/FRect.md#class-FRect)|浮点矩形值|
|[HitTestMetrics](./class/HitTestMetrics.md#class-HitTestMetrics)|命中测试度量结果|
|[HitTestMetricsPosPck](./class/HitTestMetricsPosPck.md#class-HitTestMetricsPosPck)|命中测试度量结果位置包装|
|[HitTestMetricsTxtPck](./class/HitTestMetricsTxtPck.md#class-HitTestMetricsTxtPck)|命中测试度量结果文本包装|
|[Image](./class/Image.md#class-Image)|图像父类|
|[Layer](./class/Layer.md#class-Layer)|图层|
|[LineMetrics](./class/LineMetrics.md#class-LineMetrics)|行度量结果|
|[LineSpacing](./class/LineSpacing.md#class-LineSpacing)|行距|
|[LinearGradientBrush](./class/LinearGradientBrush.md#class-LinearGradientBrush)|线性渐变画刷|
|[Matrix](./class/Matrix.md#class-Matrix)|矩阵|
|[Matrix3X3](./class/Matrix3X3.md#class-Matrix3X3)|矩阵值|
|[MemBitmap](./class/MemBitmap.md#class-MemBitmap)|内存位图|
|[OverhangMetrics](./class/OverhangMetrics.md#class-OverhangMetrics)|悬垂度量结果|
|[Path](./class/Path.md#class-Path)|路径|
|[Point](./class/Point.md#class-Point)|位置值|
|[RangeFontStretch](./class/RangeFontStretch.md#class-RangeFontStretch)|局部字体拉伸|
|[RangeFontStyle](./class/RangeFontStyle.md#class-RangeFontStyle)|局部字体风格|
|[RangeFontWeight](./class/RangeFontWeight.md#class-RangeFontWeight)|局部字体权重|
|[RangeInlineObj](./class/RangeInlineObj.md#class-RangeInlineObj)|局部内联对象|
|[RangeName](./class/RangeName.md#class-RangeName)|局部区域名称|
|[RangeTextSize](./class/RangeTextSize.md#class-RangeTextSize)|局部文本大小|
|[Rect](./class/Rect.md#class-Rect)|矩形值|
|[RectUtils](./class/RectUtils.md#class-RectUtils)|矩形运算工具类|
|[Safe < T > where T <: IObjLink](./class/Safe.md#class-Safe--T--where-T--IObjLink)|安全接管泛型类|
|[Size](./class/Size.md#class-Size)|尺寸值|
|[SolidColorBrush](./class/SolidColorBrush.md#class-SolidColorBrush)|纯色画刷|
|[StrokeStyle](./class/StrokeStyle.md#class-StrokeStyle)|笔划风格|
|[Surface](./class/Surface.md#class-Surface)|窗口渲染表面|
|[TextCore](./class/TextCore.md#class-TextCore)|文本内核|
|[TextFormat](./class/TextFormat.md#class-TextFormat)|文本格式|
|[TextInlineObj](./class/TextInlineObj.md#class-TextInlineObj)|文本内联对象|
|[TextLayout](./class/TextLayout.md#class-TextLayout)|文本布局|
|[TextMetrics](./class/TextMetrics.md#class-TextMetrics)|文本度量结果|
|[TextRange](./class/TextRange.md#class-TextRange)|文本范围|
|[Trimming](./class/Trimming.md#class-Trimming)|溢出布局框的文本的剪裁选项|
|[TrimmingPck](./class/TrimmingPck.md#class-TrimmingPck)||
|[WinBase](./class/WinBase.md#class-WinBase)|基础窗口类|
|[WinContext](./class/WinContext.md#class-WinContext)|窗口上下文|
|[WinCore](./class/WinCore.md#class-WinCore)|RGF窗口核心|
|[WinException](./class/WinException.md#class-WinException)|Win异常类本异常为系统相关异常|

## 接口
|  名称   | 描述  |
|  ----  | ----  |
|[AutoEquatable < T > where T <: Hashable](./interface/AutoEquatable.md#interface-AutoEquatable--T--where-T--Hashable)|自动化相等判断接口|
|[ICreater](./interface/ICreater.md#interface-ICreater)|设备相关资源创建者接口|
|[IDraw](./interface/IDraw.md#interface-IDraw)|绘制方法接口|
|[IEvent](./interface/IEvent.md#interface-IEvent)|事件分发接口|
|[IObjLink](./interface/IObjLink.md#interface-IObjLink)|对象接口|
|[IWinMethod](./interface/IWinMethod.md#interface-IWinMethod)|窗口常用方法接口|

## 结构体
|  名称   | 描述  |
|  ----  | ----  |
|[ColorPct](./struct/ColorPct.md#struct-ColorPct)|颜色及百分比值|
|[Context](./struct/Context.md#struct-Context)|技术上下文|

## 枚举
|  名称   | 描述  |
|  ----  | ----  |
|[Antialias](./enum/Antialias.md#enum-Antialias)|抗锯齿模式|
|[BackGroundMod](./enum/BackGroundMod.md#enum-BackGroundMod)|背景绘制模式|
|[CapStyle](./enum/CapStyle.md#enum-CapStyle)|线段风格|
|[DashStyle](./enum/DashStyle.md#enum-DashStyle)|线条线段样式|
|[EmActionId](./enum/EmActionId.md#enum-EmActionId)|动作类型|
|[EmActivate](./enum/EmActivate.md#enum-EmActivate)|窗口激活类型|
|[EmClipboardFormat](./enum/EmClipboardFormat.md#enum-EmClipboardFormat)|剪贴板内容类型|
|[EmCompare](./enum/EmCompare.md#enum-EmCompare)|比较|
|[EmDeviceMsg](./enum/EmDeviceMsg.md#enum-EmDeviceMsg)|设备消息|
|[EmHitTest](./enum/EmHitTest.md#enum-EmHitTest)|命中类型|
|[EmHotKeyId](./enum/EmHotKeyId.md#enum-EmHotKeyId)|热键触发标识|
|[EmIcon](./enum/EmIcon.md#enum-EmIcon)|图标类型|
|[EmInput](./enum/EmInput.md#enum-EmInput)|输入类型|
|[EmInputDeviceChange](./enum/EmInputDeviceChange.md#enum-EmInputDeviceChange)|输入设备变更类型|
|[EmKey](./enum/EmKey.md#enum-EmKey)|键盘按下键类型|
|[EmMDIDistributed](./enum/EmMDIDistributed.md#enum-EmMDIDistributed)|多文档窗口子窗口分布类型 - 事件参数|
|[EmMenuCharRet](./enum/EmMenuCharRet.md#enum-EmMenuCharRet)|菜单字符处理结果|
|[EmMenuDragRet](./enum/EmMenuDragRet.md#enum-EmMenuDragRet)|菜单拖动返回值|
|[EmMenuGetObjectRet](./enum/EmMenuGetObjectRet.md#enum-EmMenuGetObjectRet)|菜单获取对象返回值|
|[EmMouseActivate](./enum/EmMouseActivate.md#enum-EmMouseActivate)|鼠标激活类型|
|[EmMsgFilter](./enum/EmMsgFilter.md#enum-EmMsgFilter)|消息过滤类型|
|[EmNfCommand](./enum/EmNfCommand.md#enum-EmNfCommand)|通知类型|
|[EmNotifyRtv](./enum/EmNotifyRtv.md#enum-EmNotifyRtv)|通知返回编码类型|
|[EmPointerActivate](./enum/EmPointerActivate.md#enum-EmPointerActivate)|点位激活状态|
|[EmPowerMsg](./enum/EmPowerMsg.md#enum-EmPowerMsg)|电量消息类型|
|[EmScrollCode](./enum/EmScrollCode.md#enum-EmScrollCode)|滚动条代码|
|[EmShow](./enum/EmShow.md#enum-EmShow)|窗口可视状态|
|[EmSize](./enum/EmSize.md#enum-EmSize)|尺寸变更类型|
|[EmSizeEdge](./enum/EmSizeEdge.md#enum-EmSizeEdge)|尺寸变更边缘类型|
|[EmSpiFlags](./enum/EmSpiFlags.md#enum-EmSpiFlags)|系统范围参数标识|
|[EmSysCommand](./enum/EmSysCommand.md#enum-EmSysCommand)|系统命令|
|[EmWinTerminalServerState](./enum/EmWinTerminalServerState.md#enum-EmWinTerminalServerState)|窗口终端服务状态|
|[FigureEnd](./enum/FigureEnd.md#enum-FigureEnd)|形状末端闭合模式|
|[FillMode](./enum/FillMode.md#enum-FillMode)|填充模式|
|[FlowDirection](./enum/FlowDirection.md#enum-FlowDirection)|文档流方向|
|[FontStretch](./enum/FontStretch.md#enum-FontStretch)|文本拉伸|
|[FontStyle](./enum/FontStyle.md#enum-FontStyle)|字体风格|
|[FontWeight](./enum/FontWeight.md#enum-FontWeight)|字体权重|
|[ImgFormat](./enum/ImgFormat.md#enum-ImgFormat)|图像格式|
|[ImgLock](./enum/ImgLock.md#enum-ImgLock)|图像锁|
|[LineJoin](./enum/LineJoin.md#enum-LineJoin)|线条接合点样式|
|[LineSpacingMethod](./enum/LineSpacingMethod.md#enum-LineSpacingMethod)|行距模式|
|[MatrixOrder](./enum/MatrixOrder.md#enum-MatrixOrder)|矩阵运算次序|
|[ParagraphAlignment](./enum/ParagraphAlignment.md#enum-ParagraphAlignment)|段落对齐|
|[ReadingDirection](./enum/ReadingDirection.md#enum-ReadingDirection)|阅读方向|
|[RenderingMode](./enum/RenderingMode.md#enum-RenderingMode)|文本渲染模式|
|[RunMode](./enum/RunMode.md#enum-RunMode)|主函数执行模式|
|[Substrate](./enum/Substrate.md#enum-Substrate)|渲染后端技术栈|
|[TextAlignment](./enum/TextAlignment.md#enum-TextAlignment)|文本对齐|
|[TrimmingGranularity](./enum/TrimmingGranularity.md#enum-TrimmingGranularity)|溢出裁剪模式|
|[Tween](./enum/Tween.md#enum-Tween)|缓动函数类型|
|[WinClassStyle](./enum/WinClassStyle.md#enum-WinClassStyle)|窗口类风格|
|[WinStyle](./enum/WinStyle.md#enum-WinStyle)|窗口风格|
|[WinStyleEx](./enum/WinStyleEx.md#enum-WinStyleEx)|扩展窗口风格|
|[WordWrapping](./enum/WordWrapping.md#enum-WordWrapping)|自动换行模式|

## 类型别名
|  名称   | 描述  |
|  ----  | ----  |
|[RgfHdc](./type.md#type-RgfHdc)|设备上下文|
|[RgfHwnd](./type.md#type-RgfHwnd)|窗口句柄|
|[RgfTimer](./type.md#type-RgfTimer)|Timer句柄|

## 变量与常量
|  名称   | 描述  |
|  ----  | ----  |
|[rgfErrorArrLenOverflow](./var.md#const-rgfErrorArrLenOverflow)|数组长度超出最大限额！|
|[rgfErrorArrLenOverflow](./var.md#const-rgfErrorArrLenOverflow)|数组长度超出最大限额！|
|[rgfErrorCpluapluaObjNotExist](./var.md#const-rgfErrorCpluapluaObjNotExist)|底层对象未初始化或已经释放！|
|[rgfErrorCpluapluaObjNotExist](./var.md#const-rgfErrorCpluapluaObjNotExist)|底层对象未初始化或已经释放！|
|[rgfErrorMainUiThreadinited](./var.md#const-rgfErrorMainUiThreadinited)|“RGF”的主UI线程已被初始化！|
|[rgfErrorMainUiThreadinited](./var.md#const-rgfErrorMainUiThreadinited)|“RGF”的主UI线程已被初始化！|
|[rgfErrorWinUncreated](./var.md#const-rgfErrorWinUncreated)|访问未创建的窗口类！|
|[rgfErrorWinUncreated](./var.md#const-rgfErrorWinUncreated)|访问未创建的窗口类！|
|[rgfErrorWindowsApi](./var.md#const-rgfErrorWindowsApi)|Windows Api 出现错误！错误码：|
|[rgfErrorWindowsApi](./var.md#const-rgfErrorWindowsApi)|Windows Api 出现错误！错误码：|
|[rgfMessageNote](./var.md#const-rgfMessageNote)|这是一条'调试程序'消息，不影响'正式程序'执行！|
|[rgfMessageNote](./var.md#const-rgfMessageNote)|这是一条'调试程序'消息，不影响'正式程序'执行！|
|[rgfNegativeReinter](./var.md#const-rgfNegativeReinter)|当前正在进行负值相关的数值重解释！|
|[rgfNegativeReinter](./var.md#const-rgfNegativeReinter)|当前正在进行负值相关的数值重解释！|
|[rgfWarnValidRdObj](./var.md#const-rgfWarnValidRdObj)|异步调用渲染时，请对类实例进行有效性验证！|
|[rgfWarnValidRdObj](./var.md#const-rgfWarnValidRdObj)|异步调用渲染时，请对类实例进行有效性验证！|
|[rgfWarningNote](./var.md#const-rgfWarningNote)|这是一条'调试程序'告警消息，不影响'正式程序'执行！|
|[rgfWarningNote](./var.md#const-rgfWarningNote)|这是一条'调试程序'告警消息，不影响'正式程序'执行！|

