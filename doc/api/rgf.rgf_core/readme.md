# 包 rgf.rgf_core 

## API列表

## 函数
|  名称   | 描述  |
|  ----  | ----  |
|[rsCreateSysTimer(CFunc<(CPointer<Unit>,UInt8)->Unit>,CPointer<Unit>,UInt32,UInt32)](./func.md#func-rscreatesystimercfunccpointerunituint8-unitcpointerunituint32uint32)|设置一个定时器|
|[rsDestroy(ContextPtr)](./func.md#func-rsdestroycontextptr)|RGF绘制库全局释放|
|[rsDestroySysTimer(RgfTimer)](./func.md#func-rsdestroysystimerrgftimer)|注销一个定时器|
|[rsGetContext()](./func.md#func-rsgetcontext)|获取全局上下文|
|[rsGetMonitorFromPoint(Int32,Int32)](./func.md#func-rsgetmonitorfrompointint32int32)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(Point)](./func.md#func-rsgetmonitorfrompointpoint)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(FPoint)](./func.md#func-rsgetmonitorfrompointfpoint)|获取点所在的显示器工作区宽高|
|[rsInitialize()](./func.md#func-rsinitialize)|RGF绘制库全局初始化|
|[rsMain(()->Unit,()->Unit,RunMode)](./func.md#func-rsmain-unit-unitrunmode)|RGF库主入口函数|
|[rsMain(()->Unit)](./func.md#func-rsmain-unit)|RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)|
|[rsMain(()->Unit,()->Unit)](./func.md#func-rsmain-unit-unit)|RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)|
|[rsMain(()->Unit)](./func.md#func-rsmain-unit)|RGF库主入口函数(Debug：直接基于仓颉主线程)|
|[rsMain(()->Unit,()->Unit)](./func.md#func-rsmain-unit-unit)|RGF库主入口函数(Debug：直接基于仓颉主线程)|
|[rsModRefToCurrDir()](./func.md#func-rsmodreftocurrdir)|模块当前路径配置 本函数将当前程序的存储路径作为相对路径的起始点|
|[ruFinished()](./func.md#func-rufinished)|判断RGF库是否执行完成|
|[ruFree(CPointer<Unit>)](./func.md#func-rufreecpointerunit)|释放宽字符串 本函数用于释放 ruStrToWStr 函数申请的内存空间|
|[ruLlToPtr(IntNative)](./func.md#func-rulltoptrintnative)|将有符号数值转换为C侧指针 本函数用于明确指针地址值时，将地址恢复为指针（极少数情况下使用）|
|[ruRedefBit(T1)where T1 <: LittleEndianOrder < T1 > & CTypeT2 <: LittleEndianOrder < T2 > & CType](./func.md#func-ruredefbitt1where-t1-littleendianorder-t1-ctypet2-littleendianorder-t2-ctype)|从内存比特层面重解释数据值(类似C++的联合体类型)|
|[ruSafeCStruct(Int64,(CPointer<T>)->RT)where T <: CType](./func.md#func-rusafecstructint64cpointert-rtwhere-t-ctype)|自动创建CType内存，并且自动释放|
|[ruStrToCStr(String,(LPWSTR)->T)](./func.md#func-rustrtocstrstringlpwstr-t)|字符串编码转换与自动释放|
|[ruStrToWStr(String)](./func.md#func-rustrtowstrstring)|将Cangjie字符串转换为C宽字符串(含编码转换)|
|[ruToHdc(RgfHdc)](./func.md#func-rutohdcrgfhdc)|RgfHdc 转 Win HDC|
|[ruToHwnd(RgfHwnd)](./func.md#func-rutohwndrgfhwnd)|RgfHwnd 转 Win Hwnd|
|[ruUllToPtr(UIntNative)](./func.md#func-ruulltoptruintnative)|将无符号数值转换为C侧指针 本函数用于明确指针地址值时，将地址恢复为指针|
|[ruWStrToStr(LPWSTR)](./func.md#func-ruwstrtostrlpwstr)|将C宽字符串转换为Cangjie字符串(含编码转换)|
|[ruWStrlen(LPWSTR)](./func.md#func-ruwstrlenlpwstr)|获取C宽字符串长度|
|[rwBatchMove(Array<(RgfHwnd,Int32,Int32,Int32,Int32)>)](./func.md#func-rwbatchmovearrayrgfhwndint32int32int32int32)|批量移动窗口|
|[rwBatchMove(Array<(WinCore,Int32,Int32,Int32,Int32)>)](./func.md#func-rwbatchmovearraywincoreint32int32int32int32)|批量移动窗口|
|[rwBatchMove(Array<(IWinMethod,Int32,Int32,Int32,Int32)>)](./func.md#func-rwbatchmovearrayiwinmethodint32int32int32int32)|批量移动窗口|
|[rwDefWindowProc(RgfHwnd,UInt32,UInt64,Int64)](./func.md#func-rwdefwindowprocrgfhwnduint32uint64int64)|DefWindowProc 包装函数|
|[rwGetRgfClass(RgfHwnd)](./func.md#func-rwgetrgfclassrgfhwnd)|通过句柄获取窗口类|
|[rwIsMainWin(WinCore)](./func.md#func-rwismainwinwincore)|判断窗口是否为主窗口|
|[rwIsMainWin(RgfHwnd)](./func.md#func-rwismainwinrgfhwnd)|判断窗口是否为主窗口|
|[rwIsMainWin(IWinMethod)](./func.md#func-rwismainwiniwinmethod)|判断窗口是否为主窗口|
|[rwRegister(WinContext,String,UInt32,Int32)](./func.md#func-rwregisterwincontextstringuint32int32)|RGF绘制库封装的窗口类注册方法|
|[rwUnregister(WinContext)](./func.md#func-rwunregisterwincontext)|RGF绘制库封装的窗口类注销方法|

## 类
|  名称   | 描述  |
|  ----  | ----  |
|[BindSurface](./class/BindSurface.md#class-bindsurface)|绑定式渲染表面|
|[Bitmap](./class/Bitmap.md#class-bitmap)|位图|
|[BitmapBrush](./class/BitmapBrush.md#class-bitmapbrush)|位图画刷|
|[Brush](./class/Brush.md#class-brush)|画刷父类|
|[ClusterMetrics](./class/ClusterMetrics.md#class-clustermetrics)|字形集群度量结果|
|[Color](./class/Color.md#class-color)|色彩值|
|[EvActivate](./class/EvActivate.md#class-evactivate)|窗口激活 - 事件参数|
|[EvActivateApp](./class/EvActivateApp.md#class-evactivateapp)|跨应用窗口激活变更 - 事件参数|
|[EvAppCommand](./class/EvAppCommand.md#class-evappcommand)|应用程序命令 - 事件参数|
|[EvAskCbFormatName](./class/EvAskCbFormatName.md#class-evaskcbformatname)|询问剪贴板格式名 - 事件参数|
|[EvCalcSize](./class/EvCalcSize.md#class-evcalcsize)|计算窗口矩形 - 事件参数|
|[EvCaptureChanged](./class/EvCaptureChanged.md#class-evcapturechanged)|鼠标捕获状态变更 - 事件参数|
|[EvChangeCbChain](./class/EvChangeCbChain.md#class-evchangecbchain)|变更剪贴板链 - 事件参数|
|[EvChar](./class/EvChar.md#class-evchar)|输入字符 - 事件参数|
|[EvCompacting](./class/EvCompacting.md#class-evcompacting)|当系统在30到60秒间隔内检测到超过12.5%的系统时间用于压缩内存时触发压缩事件 - 事件参数|
|[EvCompareItem](./class/EvCompareItem.md#class-evcompareitem)|比较 - 事件参数|
|[EvContextMenu](./class/EvContextMenu.md#class-evcontextmenu)|上下文菜单 - 事件参数|
|[EvCopyData](./class/EvCopyData.md#class-evcopydata)|复制数据 - 事件参数|
|[EvCore](./class/EvCore.md#class-evcore)|核心事件参数|
|[EvCreate](./class/EvCreate.md#class-evcreate)|创建窗口 - 事件参数|
|[EvCtlColor](./class/EvCtlColor.md#class-evctlcolor)|更改组件色彩 - 事件参数|
|[EvDeleteItem](./class/EvDeleteItem.md#class-evdeleteitem)|删除项 - 事件参数|
|[EvDevModeChange](./class/EvDevModeChange.md#class-evdevmodechange)|用户更改设备模式设置 - 事件参数|
|[EvDeviceChange](./class/EvDeviceChange.md#class-evdevicechange)|设备变更 - 事件参数|
|[EvDisplayChange](./class/EvDisplayChange.md#class-evdisplaychange)|显示器变更 - 事件参数|
|[EvDpiChanged](./class/EvDpiChanged.md#class-evdpichanged)|DPI变更 - 事件参数|
|[EvDrawItem](./class/EvDrawItem.md#class-evdrawitem)|单项绘制 - 事件参数|
|[EvDropFiles](./class/EvDropFiles.md#class-evdropfiles)|窗口拖放文件 - 事件参数|
|[EvDwmColorizationColorChanged](./class/EvDwmColorizationColorChanged.md#class-evdwmcolorizationcolorchanged)|DWM着色器色彩变更 - 事件参数|
|[EvDwmNcRenderingChanged](./class/EvDwmNcRenderingChanged.md#class-evdwmncrenderingchanged)|DWM非客户区渲染变更 - 事件参数|
|[EvDwmSendIconicThumbnail](./class/EvDwmSendIconicThumbnail.md#class-evdwmsendiconicthumbnail)|DWM获取缩略图 - 事件参数|
|[EvDwmWindowMaximizedChange](./class/EvDwmWindowMaximizedChange.md#class-evdwmwindowmaximizedchange)|DWM窗口最大化变更 - 事件参数|
|[EvEnable](./class/EvEnable.md#class-evenable)|可用性变更 - 事件参数|
|[EvEndSession](./class/EvEndSession.md#class-evendsession)|结束会话|
|[EvEnterIdle](./class/EvEnterIdle.md#class-eventeridle)|进入空闲状态 - 事件参数|
|[EvGesture](./class/EvGesture.md#class-evgesture)|手势触控 - 事件参数|
|[EvGestureNotify](./class/EvGestureNotify.md#class-evgesturenotify)|手势触控通知 - 事件参数|
|[EvGetDlgCode](./class/EvGetDlgCode.md#class-evgetdlgcode)|特殊键代码处理 - 事件参数|
|[EvGetDlgCodeSubStruct](./class/EvGetDlgCodeSubStruct.md#class-evgetdlgcodesubstruct)|获取对话框代码子结构 - 事件参数|
|[EvGetDpiScaledSize](./class/EvGetDpiScaledSize.md#class-evgetdpiscaledsize)|窗口DPI缩放变更 - 事件参数|
|[EvGetIcon](./class/EvGetIcon.md#class-evgeticon)|获取图标 - 事件参数|
|[EvGetMinMaxInfo](./class/EvGetMinMaxInfo.md#class-evgetminmaxinfo)|窗口的大小或位置即将更改 - 事件参数|
|[EvGetObject](./class/EvGetObject.md#class-evgetobject)|获取对象 - 事件参数|
|[EvGetText](./class/EvGetText.md#class-evgettext)|获取文本 - 事件参数|
|[EvGetTitleBarInfoEx](./class/EvGetTitleBarInfoEx.md#class-evgettitlebarinfoex)|扩展标题栏信息 - 事件参数|
|[EvHelp](./class/EvHelp.md#class-evhelp)|用户请求帮助 - 事件参数|
|[EvHotKey](./class/EvHotKey.md#class-evhotkey)|热键触发 - 事件参数|
|[EvImeComposition](./class/EvImeComposition.md#class-evimecomposition)|输入法IME组合窗 - 事件参数|
|[EvImeSelect](./class/EvImeSelect.md#class-evimeselect)|输入法IME选择 - 事件参数|
|[EvImeSetContext](./class/EvImeSetContext.md#class-evimesetcontext)|输入法IME设置上下文 - 事件参数|
|[EvInitDialog](./class/EvInitDialog.md#class-evinitdialog)|初始化对话框 - 事件参数|
|[EvInitMenu](./class/EvInitMenu.md#class-evinitmenu)|初始化菜单 - 事件参数|
|[EvInitMenuPopup](./class/EvInitMenuPopup.md#class-evinitmenupopup)|初始化弹出式菜单 - 事件参数|
|[EvInput](./class/EvInput.md#class-evinput)|输入 - 事件参数|
|[EvInputDeviceChange](./class/EvInputDeviceChange.md#class-evinputdevicechange)|输入设备变更 - 事件参数|
|[EvInputLangChange](./class/EvInputLangChange.md#class-evinputlangchange)|输入语言变更 - 事件参数|
|[EvInputLangChangeRequest](./class/EvInputLangChangeRequest.md#class-evinputlangchangerequest)|输入语言变更请求 - 事件参数|
|[EvKey](./class/EvKey.md#class-evkey)|触发键 - 事件参数|
|[EvKillFocus](./class/EvKillFocus.md#class-evkillfocus)|失去焦点 - 事件参数|
|[EvMDICreate](./class/EvMDICreate.md#class-evmdicreate)|多文档窗口创建 - 事件参数|
|[EvMDIDistributed](./class/EvMDIDistributed.md#class-evmdidistributed)|多文档窗口子窗口布局 - 事件参数|
|[EvMDIHwnd](./class/EvMDIHwnd.md#class-evmdihwnd)|多文档窗口句柄 - 事件参数|
|[EvMDINext](./class/EvMDINext.md#class-evmdinext)|多文档窗口激活下一个或上一个子窗口 - 事件参数|
|[EvMDISetMenu](./class/EvMDISetMenu.md#class-evmdisetmenu)|多文档窗口设置菜单 - 事件参数|
|[EvMeasureItem](./class/EvMeasureItem.md#class-evmeasureitem)|单项度量 - 事件参数|
|[EvMenuChar](./class/EvMenuChar.md#class-evmenuchar)|菜单字符处理 - 事件参数|
|[EvMenuGetObject](./class/EvMenuGetObject.md#class-evmenugetobject)|菜单获取对象|
|[EvMenuIdx](./class/EvMenuIdx.md#class-evmenuidx)|菜单索引 - 事件参数|
|[EvMenuLoop](./class/EvMenuLoop.md#class-evmenuloop)|菜单循环处理 - 事件参数|
|[EvMenuSelect](./class/EvMenuSelect.md#class-evmenuselect)|菜单选中 - 事件参数|
|[EvMouse](./class/EvMouse.md#class-evmouse)|鼠标操作 - 事件参数|
|[EvMouseActivate](./class/EvMouseActivate.md#class-evmouseactivate)|鼠标激活窗口 - 事件参数|
|[EvMouseWheel](./class/EvMouseWheel.md#class-evmousewheel)|鼠标滚轮滚动 - 事件参数|
|[EvMove](./class/EvMove.md#class-evmove)|移动窗口 - 事件参数|
|[EvMoving](./class/EvMoving.md#class-evmoving)|窗口正在移动 - 事件参数|
|[EvNcActivate](./class/EvNcActivate.md#class-evncactivate)|非客户区激活 - 事件参数|
|[EvNcHitTest](./class/EvNcHitTest.md#class-evnchittest)|非客户区命中测试 - 事件参数|
|[EvNcMouse](./class/EvNcMouse.md#class-evncmouse)|非客户区鼠标操作 - 事件参数|
|[EvNcMouseHit](./class/EvNcMouseHit.md#class-evncmousehit)|非客户区鼠标命中测试 - 事件参数|
|[EvNcPaint](./class/EvNcPaint.md#class-evncpaint)|非客户区绘制 - 事件参数|
|[EvNcPointer](./class/EvNcPointer.md#class-evncpointer)|非客户区点位 - 事件参数|
|[EvNcXMouse](./class/EvNcXMouse.md#class-evncxmouse)|非客户区X鼠标操作 - 事件参数|
|[EvNextDlgCtl](./class/EvNextDlgCtl.md#class-evnextdlgctl)|对话框焦点变更 - 事件参数|
|[EvNextMenu](./class/EvNextMenu.md#class-evnextmenu)|下一个菜单项 - 事件参数|
|[EvNotifyFormat](./class/EvNotifyFormat.md#class-evnotifyformat)|确定窗口接受 ANSI 或 Unicode 结构 - 事件参数|
|[EvPaintClipboard](./class/EvPaintClipboard.md#class-evpaintclipboard)|剪贴板重绘触发 - 事件参数|
|[EvPallette](./class/EvPallette.md#class-evpallette)|调色板 - 事件参数|
|[EvParentNotify](./class/EvParentNotify.md#class-evparentnotify)|父级通知 - 事件参数|
|[EvPointer](./class/EvPointer.md#class-evpointer)|窗口点位 - 事件参数|
|[EvPointerActivate](./class/EvPointerActivate.md#class-evpointeractivate)|窗口点位激活 - 事件参数|
|[EvPointerCaptureChanged](./class/EvPointerCaptureChanged.md#class-evpointercapturechanged)|窗口点位捕获状态变更 - 事件参数|
|[EvPointerWheel](./class/EvPointerWheel.md#class-evpointerwheel)|旋转滚轮 - 事件参数|
|[EvPowerBroadcast](./class/EvPowerBroadcast.md#class-evpowerbroadcast)|电量状态广播 - 事件参数|
|[EvPrint](./class/EvPrint.md#class-evprint)|打印 - 事件参数|
|[EvQueryEndSession](./class/EvQueryEndSession.md#class-evqueryendsession)|查询结束会话 - 事件参数|
|[EvRenderFormat](./class/EvRenderFormat.md#class-evrenderformat)|呈现剪贴板 - 事件参数|
|[EvScroll](./class/EvScroll.md#class-evscroll)|滚动条滚动 - 事件参数|
|[EvScrollClipboard](./class/EvScrollClipboard.md#class-evscrollclipboard)|剪贴板滚动 - 事件参数|
|[EvSetCursor](./class/EvSetCursor.md#class-evsetcursor)|设置光标 - 事件参数|
|[EvSetFocus](./class/EvSetFocus.md#class-evsetfocus)|获得焦点 - 事件参数|
|[EvSetFont](./class/EvSetFont.md#class-evsetfont)|设置字体 - 事件参数|
|[EvSetHotKey](./class/EvSetHotKey.md#class-evsethotkey)|设置热键 - 事件参数|
|[EvSetIcon](./class/EvSetIcon.md#class-evseticon)|设置图标 - 事件参数|
|[EvSetRedraw](./class/EvSetRedraw.md#class-evsetredraw)|设置是否可以重绘 - 事件参数|
|[EvSetText](./class/EvSetText.md#class-evsettext)|设置文本 - 事件参数|
|[EvSettingChange](./class/EvSettingChange.md#class-evsettingchange)|系统参数设置变更 - 事件参数|
|[EvShow](./class/EvShow.md#class-evshow)|可视状态变更 - 事件参数|
|[EvSize](./class/EvSize.md#class-evsize)|窗口尺寸变更 - 事件参数|
|[EvSizeClipboard](./class/EvSizeClipboard.md#class-evsizeclipboard)|剪贴板尺寸变更 - 事件参数|
|[EvSizing](./class/EvSizing.md#class-evsizing)|窗口正在改变尺寸 - 事件参数|
|[EvStyleChange](./class/EvStyleChange.md#class-evstylechange)|窗口风格变更 - 事件参数|
|[EvSysCommand](./class/EvSysCommand.md#class-evsyscommand)|系统命令 - 事件参数|
|[EvTCard](./class/EvTCard.md#class-evtcard)|用户触发帮助卡片 - 事件参数|
|[EvTimer](./class/EvTimer.md#class-evtimer)|定时消息 - 事件参数|
|[EvTouch](./class/EvTouch.md#class-evtouch)|多指触控 - 事件参数|
|[EvTouchHitTesting](./class/EvTouchHitTesting.md#class-evtouchhittesting)|多指触控命中测试 - 事件参数|
|[EvUIState](./class/EvUIState.md#class-evuistate)|修改用户界面状态 - 事件参数|
|[EvUnInitMenuPopup](./class/EvUnInitMenuPopup.md#class-evuninitmenupopup)|下拉菜单或子菜单已销毁 - 事件参数|
|[EvVKeyToItem](./class/EvVKeyToItem.md#class-evvkeytoitem)|按下键跳转到指定项 - 事件参数|
|[EvWindowPosChange](./class/EvWindowPosChange.md#class-evwindowposchange)|窗口位置变更 - 事件参数|
|[EvWtsSessionChange](./class/EvWtsSessionChange.md#class-evwtssessionchange)|通知应用程序会话状态的更改 - 事件参数|
|[EvXMouse](./class/EvXMouse.md#class-evxmouse)|X鼠标操作 - 事件参数|
|[FPoint](./class/FPoint.md#class-fpoint)|浮点位置值|
|[FRect](./class/FRect.md#class-frect)|浮点矩形值|
|[HitTestMetrics](./class/HitTestMetrics.md#class-hittestmetrics)|命中测试度量结果|
|[HitTestMetricsPosPck](./class/HitTestMetricsPosPck.md#class-hittestmetricspospck)|命中测试度量结果位置包装|
|[HitTestMetricsTxtPck](./class/HitTestMetricsTxtPck.md#class-hittestmetricstxtpck)|命中测试度量结果文本包装|
|[Image](./class/Image.md#class-image)|图像父类|
|[Layer](./class/Layer.md#class-layer)|图层|
|[LineMetrics](./class/LineMetrics.md#class-linemetrics)|行度量结果|
|[LineSpacing](./class/LineSpacing.md#class-linespacing)|行距|
|[LinearGradientBrush](./class/LinearGradientBrush.md#class-lineargradientbrush)|线性渐变画刷|
|[Matrix](./class/Matrix.md#class-matrix)|矩阵|
|[Matrix3X3](./class/Matrix3X3.md#class-matrix3x3)|矩阵值|
|[MemBitmap](./class/MemBitmap.md#class-membitmap)|内存位图|
|[OverhangMetrics](./class/OverhangMetrics.md#class-overhangmetrics)|悬垂度量结果|
|[Path](./class/Path.md#class-path)|路径|
|[Point](./class/Point.md#class-point)|位置值|
|[RangeFontStretch](./class/RangeFontStretch.md#class-rangefontstretch)|局部字体拉伸|
|[RangeFontStyle](./class/RangeFontStyle.md#class-rangefontstyle)|局部字体风格|
|[RangeFontWeight](./class/RangeFontWeight.md#class-rangefontweight)|局部字体权重|
|[RangeInlineObj](./class/RangeInlineObj.md#class-rangeinlineobj)|局部内联对象|
|[RangeName](./class/RangeName.md#class-rangename)|局部区域名称|
|[RangeTextSize](./class/RangeTextSize.md#class-rangetextsize)|局部文本大小|
|[Rect](./class/Rect.md#class-rect)|矩形值|
|[Size](./class/Size.md#class-size)|尺寸值|
|[SolidColorBrush](./class/SolidColorBrush.md#class-solidcolorbrush)|纯色画刷|
|[StrokeStyle](./class/StrokeStyle.md#class-strokestyle)|笔划风格|
|[Surface](./class/Surface.md#class-surface)|窗口渲染表面|
|[TextCore](./class/TextCore.md#class-textcore)|文本内核|
|[TextFormat](./class/TextFormat.md#class-textformat)|文本格式|
|[TextInlineObj](./class/TextInlineObj.md#class-textinlineobj)|文本内联对象|
|[TextLayout](./class/TextLayout.md#class-textlayout)|文本布局|
|[TextMetrics](./class/TextMetrics.md#class-textmetrics)|文本度量结果|
|[TextRange](./class/TextRange.md#class-textrange)|文本范围|
|[Trimming](./class/Trimming.md#class-trimming)|溢出布局框的文本的剪裁选项|
|[TrimmingPck](./class/TrimmingPck.md#class-trimmingpck)||
|[WinBase](./class/WinBase.md#class-winbase)|基础窗口类|
|[WinContext](./class/WinContext.md#class-wincontext)|窗口上下文|
|[WinCore](./class/WinCore.md#class-wincore)|RGF窗口核心|

## 接口
|  名称   | 描述  |
|  ----  | ----  |
|[IBindEvent](./interface/IBindEvent.md#interface-ibindevent)|事件绑定式分发接口|
|[IBindRenderEvent](./interface/IBindRenderEvent.md#interface-ibindrenderevent)|绑定式窗口渲染事件|
|[ICreater](./interface/ICreater.md#interface-icreater)|设备相关资源创建者接口|
|[IDraw](./interface/IDraw.md#interface-idraw)|绘制方法接口|
|[IEvent](./interface/IEvent.md#interface-ievent)|事件分发接口|
|[IObjLink](./interface/IObjLink.md#interface-iobjlink)|对象接口|
|[IRenderEvent](./interface/IRenderEvent.md#interface-irenderevent)|窗口渲染事件|
|[IWinMethod](./interface/IWinMethod.md#interface-iwinmethod)|窗口常用方法接口|

## 结构体
|  名称   | 描述  |
|  ----  | ----  |
|[ColorPct](./struct/ColorPct.md#struct-colorpct)|颜色及百分比值|
|[Context](./struct/Context.md#struct-context)|技术上下文|

## 枚举
|  名称   | 描述  |
|  ----  | ----  |
|[Antialias](./enum/Antialias.md#enum-antialias)|抗锯齿模式|
|[BackGroundMod](./enum/BackGroundMod.md#enum-backgroundmod)|背景绘制模式|
|[CapStyle](./enum/CapStyle.md#enum-capstyle)|线段风格|
|[DashStyle](./enum/DashStyle.md#enum-dashstyle)|线条线段样式|
|[EmActionId](./enum/EmActionId.md#enum-emactionid)|动作类型|
|[EmActivate](./enum/EmActivate.md#enum-emactivate)|窗口激活类型|
|[EmClipboardFormat](./enum/EmClipboardFormat.md#enum-emclipboardformat)|剪贴板内容类型|
|[EmCompare](./enum/EmCompare.md#enum-emcompare)|比较|
|[EmDeviceMsg](./enum/EmDeviceMsg.md#enum-emdevicemsg)|设备消息|
|[EmHitTest](./enum/EmHitTest.md#enum-emhittest)|命中类型|
|[EmHotKeyId](./enum/EmHotKeyId.md#enum-emhotkeyid)|热键触发标识|
|[EmIcon](./enum/EmIcon.md#enum-emicon)|图标类型|
|[EmInput](./enum/EmInput.md#enum-eminput)|输入类型|
|[EmInputDeviceChange](./enum/EmInputDeviceChange.md#enum-eminputdevicechange)|输入设备变更类型|
|[EmKey](./enum/EmKey.md#enum-emkey)|键盘按下键类型|
|[EmMDIDistributed](./enum/EmMDIDistributed.md#enum-emmdidistributed)|多文档窗口子窗口分布类型 - 事件参数|
|[EmMenuCharRet](./enum/EmMenuCharRet.md#enum-emmenucharret)|菜单字符处理结果|
|[EmMenuDragRet](./enum/EmMenuDragRet.md#enum-emmenudragret)|菜单拖动返回值|
|[EmMenuGetObjectRet](./enum/EmMenuGetObjectRet.md#enum-emmenugetobjectret)|菜单获取对象返回值|
|[EmMouseActivate](./enum/EmMouseActivate.md#enum-emmouseactivate)|鼠标激活类型|
|[EmMsgFilter](./enum/EmMsgFilter.md#enum-emmsgfilter)|消息过滤类型|
|[EmNfCommand](./enum/EmNfCommand.md#enum-emnfcommand)|通知类型|
|[EmNotifyRtv](./enum/EmNotifyRtv.md#enum-emnotifyrtv)|通知返回编码类型|
|[EmPointerActivate](./enum/EmPointerActivate.md#enum-empointeractivate)|点位激活状态|
|[EmPowerMsg](./enum/EmPowerMsg.md#enum-empowermsg)|电量消息类型|
|[EmScrollCode](./enum/EmScrollCode.md#enum-emscrollcode)|滚动条代码|
|[EmShow](./enum/EmShow.md#enum-emshow)|窗口可视状态|
|[EmSize](./enum/EmSize.md#enum-emsize)|尺寸变更类型|
|[EmSizeEdge](./enum/EmSizeEdge.md#enum-emsizeedge)|尺寸变更边缘类型|
|[EmSpiFlags](./enum/EmSpiFlags.md#enum-emspiflags)|系统范围参数标识|
|[EmSysCommand](./enum/EmSysCommand.md#enum-emsyscommand)|系统命令|
|[EmWinTerminalServerState](./enum/EmWinTerminalServerState.md#enum-emwinterminalserverstate)|窗口终端服务状态|
|[FigureEnd](./enum/FigureEnd.md#enum-figureend)|形状末端闭合模式|
|[FillMode](./enum/FillMode.md#enum-fillmode)|填充模式|
|[FlowDirection](./enum/FlowDirection.md#enum-flowdirection)|文档流方向|
|[FontStretch](./enum/FontStretch.md#enum-fontstretch)|文本拉伸|
|[FontStyle](./enum/FontStyle.md#enum-fontstyle)|字体风格|
|[FontWeight](./enum/FontWeight.md#enum-fontweight)|字体权重|
|[ImgFormat](./enum/ImgFormat.md#enum-imgformat)|图像格式|
|[ImgLock](./enum/ImgLock.md#enum-imglock)|图像锁|
|[LineJoin](./enum/LineJoin.md#enum-linejoin)|线条接合点样式|
|[LineSpacingMethod](./enum/LineSpacingMethod.md#enum-linespacingmethod)|行距模式|
|[MatrixOrder](./enum/MatrixOrder.md#enum-matrixorder)|矩阵运算次序|
|[ParagraphAlignment](./enum/ParagraphAlignment.md#enum-paragraphalignment)|段落对齐|
|[ReadingDirection](./enum/ReadingDirection.md#enum-readingdirection)|阅读方向|
|[RenderingMode](./enum/RenderingMode.md#enum-renderingmode)|文本渲染模式|
|[RunMode](./enum/RunMode.md#enum-runmode)|主函数执行模式|
|[Substrate](./enum/Substrate.md#enum-substrate)|渲染后端技术栈|
|[TextAlignment](./enum/TextAlignment.md#enum-textalignment)|文本对齐|
|[TrimmingGranularity](./enum/TrimmingGranularity.md#enum-trimminggranularity)|溢出裁剪模式|
|[WinClassStyle](./enum/WinClassStyle.md#enum-winclassstyle)|窗口类风格|
|[WinStyle](./enum/WinStyle.md#enum-winstyle)|窗口风格|
|[WinStyleEx](./enum/WinStyleEx.md#enum-winstyleex)|扩展窗口风格|
|[WordWrapping](./enum/WordWrapping.md#enum-wordwrapping)|自动换行模式|

## 类型别名
|  名称   | 描述  |
|  ----  | ----  |
|[RgfHdc](./type.md#type-rgfhdc)|设备上下文|
|[RgfHwnd](./type.md#type-rgfhwnd)|窗口句柄|
|[RgfTimer](./type.md#type-rgftimer)|Timer句柄|

## 变量与常量
|  名称   | 描述  |
|  ----  | ----  |
|[rgfErrorArrLenOverflow](./var.md#const-rgferrorarrlenoverflow)|数组长度超出最大限额！|
|[rgfErrorArrLenOverflow](./var.md#const-rgferrorarrlenoverflow)|数组长度超出最大限额！|
|[rgfErrorCpluapluaObjNotExist](./var.md#const-rgferrorcpluapluaobjnotexist)|底层对象未初始化或已经释放！|
|[rgfErrorCpluapluaObjNotExist](./var.md#const-rgferrorcpluapluaobjnotexist)|底层对象未初始化或已经释放！|
|[rgfErrorMainUiThreadinited](./var.md#const-rgferrormainuithreadinited)|“RGF”的主UI线程已被初始化！|
|[rgfErrorMainUiThreadinited](./var.md#const-rgferrormainuithreadinited)|“RGF”的主UI线程已被初始化！|
|[rgfErrorWinUncreated](./var.md#const-rgferrorwinuncreated)|访问未创建的窗口类！|
|[rgfErrorWinUncreated](./var.md#const-rgferrorwinuncreated)|访问未创建的窗口类！|
|[rgfErrorWindowsApi](./var.md#const-rgferrorwindowsapi)|Windows Api 出现错误！错误码：|
|[rgfErrorWindowsApi](./var.md#const-rgferrorwindowsapi)|Windows Api 出现错误！错误码：|
|[rgfMessageNote](./var.md#const-rgfmessagenote)|这是一条'调试程序'消息，不影响'正式程序'执行！|
|[rgfMessageNote](./var.md#const-rgfmessagenote)|这是一条'调试程序'消息，不影响'正式程序'执行！|
|[rgfNegativeReinter](./var.md#const-rgfnegativereinter)|当前正在进行负值相关的数值重解释！|
|[rgfNegativeReinter](./var.md#const-rgfnegativereinter)|当前正在进行负值相关的数值重解释！|
|[rgfWarnValidRdObj](./var.md#const-rgfwarnvalidrdobj)|异步调用渲染时，请对类实例进行有效性验证！|
|[rgfWarnValidRdObj](./var.md#const-rgfwarnvalidrdobj)|异步调用渲染时，请对类实例进行有效性验证！|
|[rgfWarningNote](./var.md#const-rgfwarningnote)|这是一条'调试程序'告警消息，不影响'正式程序'执行！|
|[rgfWarningNote](./var.md#const-rgfwarningnote)|这是一条'调试程序'告警消息，不影响'正式程序'执行！|

## 异常
|  名称   | 描述  |
|  ----  | ----  |
|[WinException](./exception/WinException.md#class-winexception)|Win异常类（本异常为系统相关异常）|

