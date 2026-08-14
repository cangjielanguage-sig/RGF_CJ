# 包 rgf.rgf_core 

## API列表

### 函数
|  名称   | 描述  |
|  ----  | ----  |
|[rsCreateSysTimer(CFunc<(CPointer<Unit>,UInt8)->Unit>,CPointer<Unit>,UInt32,UInt32)](./函数.md#func-rscreatesystimercfunccpointerunituint8-unitcpointerunituint32uint32)|设置一个定时器|
|[rsDestroySysTimer(RgfTimer)](./函数.md#func-rsdestroysystimerrgftimer)|注销一个定时器|
|[rsDestroy(ContextPtr)](./函数.md#func-rsdestroycontextptr)|RGF绘制库全局释放|
|[rsEnd(UInt32)](./函数.md#func-rsenduint32)|结束进程|
|[rsGetContext()](./函数.md#func-rsgetcontext)|获取全局上下文|
|[rsGetMonitorFromPoint(Int32,Int32)](./函数.md#func-rsgetmonitorfrompointint32int32)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(Point)](./函数.md#func-rsgetmonitorfrompointpoint)|获取点所在的显示器工作区宽高|
|[rsGetMonitorFromPoint(FPoint)](./函数.md#func-rsgetmonitorfrompointfpoint)|获取点所在的显示器工作区宽高|
|[rsInitialize()](./函数.md#func-rsinitialize)|RGF绘制库全局初始化|
|[rsMain(()->Unit,()->Unit,RunMode)](./函数.md#func-rsmain-unit-unitrunmode)|RGF库主入口函数|
|[rsMain(()->Unit)](./函数.md#func-rsmain-unit)|RGF库主入口函数|
|[rsMain(()->Unit,()->Unit)](./函数.md#func-rsmain-unit-unit)|RGF库主入口函数|
|[rsMain(()->Unit)](./函数.md#func-rsmain-unit)|RGF库主入口函数|
|[rsMain(()->Unit,()->Unit)](./函数.md#func-rsmain-unit-unit)|RGF库主入口函数|
|[rsMain(()->Unit,RunMode)](./函数.md#func-rsmain-unitrunmode)|RGF库主入口函数|
|[rsModRefToCurrDir()](./函数.md#func-rsmodreftocurrdir)|模块当前路径配置 本函数将当前程序的存储路径作为相对路径的起始点|
|[ruFinished()](./函数.md#func-rufinished)|判断RGF库是否执行完成|
|[ruFree(CPointer<Unit>)](./函数.md#func-rufreecpointerunit)|释放宽字符串 本函数用于释放 ruStrToWStr 函数申请的内存空间|
|[ruLlToPtr(IntNative)](./函数.md#func-rulltoptrintnative)|将有符号数值转换为C侧指针 本函数用于明确指针地址值时，将地址恢复为指针（极少数情况下使用）|
|[ruRedefBit(T1)where T1 <: LittleEndianOrder < T1 > & CTypeT2 <: LittleEndianOrder < T2 > & CType](./函数.md#func-ruredefbitt1where-t1-littleendianorder-t1-ctypet2-littleendianorder-t2-ctype)|从内存比特层面重解释数据值(类似C++的联合体类型)|
|[ruSafeCStruct(Int64,(CPointer<T>)->RT)where T <: CType](./函数.md#func-rusafecstructint64cpointert-rtwhere-t-ctype)|自动创建CType内存，并且自动释放|
|[ruStrToCStr(String,(LPWSTR)->T)](./函数.md#func-rustrtocstrstringlpwstr-t)|字符串编码转换与自动释放|
|[ruStrToWStr(String)](./函数.md#func-rustrtowstrstring)|将Cangjie字符串转换为C宽字符串(含编码转换)|
|[ruToHdc(RgfHdc)](./函数.md#func-rutohdcrgfhdc)|RgfHdc 转 Win HDC|
|[ruToHwnd(RgfHwnd)](./函数.md#func-rutohwndrgfhwnd)|RgfHwnd 转 Win Hwnd|
|[ruUllToPtr(UIntNative)](./函数.md#func-ruulltoptruintnative)|将无符号数值转换为C侧指针 本函数用于明确指针地址值时，将地址恢复为指针|
|[ruWStrToStr(LPWSTR)](./函数.md#func-ruwstrtostrlpwstr)|将C宽字符串转换为Cangjie字符串(含编码转换)|
|[ruWStrlen(LPWSTR)](./函数.md#func-ruwstrlenlpwstr)|获取C宽字符串长度|
|[rwBatchMove(Array<(RgfHwnd,Int32,Int32,Int32,Int32)>)](./函数.md#func-rwbatchmovearrayrgfhwndint32int32int32int32)|批量移动窗口|
|[rwBatchMove(Array<(WinPure,Int32,Int32,Int32,Int32)>)](./函数.md#func-rwbatchmovearraywinpureint32int32int32int32)|批量移动窗口|
|[rwBatchMove(Array<(IWinMethod,Int32,Int32,Int32,Int32)>)](./函数.md#func-rwbatchmovearrayiwinmethodint32int32int32int32)|批量移动窗口|
|[rwDefWindowProc(RgfHwnd,UInt32,UInt64,Int64)](./函数.md#func-rwdefwindowprocrgfhwnduint32uint64int64)|DefWindowProc 包装函数|
|[rwGetRgfClass(RgfHwnd)](./函数.md#func-rwgetrgfclassrgfhwnd)|通过句柄获取窗口类|
|[rwIsMainWin(WinPure)](./函数.md#func-rwismainwinwinpure)|判断窗口是否为主窗口|
|[rwIsMainWin(RgfHwnd)](./函数.md#func-rwismainwinrgfhwnd)|判断窗口是否为主窗口|
|[rwIsMainWin(IWinMethod)](./函数.md#func-rwismainwiniwinmethod)|判断窗口是否为主窗口|
|[rwRegister(WinContext,String,UInt32,Int32)](./函数.md#func-rwregisterwincontextstringuint32int32)|RGF绘制库封装的窗口类注册方法|
|[rwUnregister(WinContext)](./函数.md#func-rwunregisterwincontext)|RGF绘制库封装的窗口类注销方法|

### 类
|  名称   | 描述  |
|  ----  | ----  |
|[BindSurface](./类/BindSurface.md#class-bindsurface)|绑定式渲染表面|
|[BitmapBrush](./类/BitmapBrush.md#class-bitmapbrush)|位图画刷|
|[Bitmap](./类/Bitmap.md#class-bitmap)|位图|
|[Brush](./类/Brush.md#class-brush)|画刷父类|
|[ClusterMetrics](./类/ClusterMetrics.md#class-clustermetrics)|字形集群度量结果|
|[Color](./类/Color.md#class-color)|色彩值|
|[EvActivateApp](./类/EvActivateApp.md#class-evactivateapp)|跨应用窗口激活变更 - 事件参数|
|[EvActivate](./类/EvActivate.md#class-evactivate)|窗口激活 - 事件参数|
|[EvAppCommand](./类/EvAppCommand.md#class-evappcommand)|应用程序命令 - 事件参数|
|[EvAskCbFormatName](./类/EvAskCbFormatName.md#class-evaskcbformatname)|询问剪贴板格式名 - 事件参数|
|[EvCalcSize](./类/EvCalcSize.md#class-evcalcsize)|计算窗口矩形 - 事件参数|
|[EvCaptureChanged](./类/EvCaptureChanged.md#class-evcapturechanged)|鼠标捕获状态变更 - 事件参数|
|[EvChangeCbChain](./类/EvChangeCbChain.md#class-evchangecbchain)|变更剪贴板链 - 事件参数|
|[EvChar](./类/EvChar.md#class-evchar)|输入字符 - 事件参数|
|[EvCompacting](./类/EvCompacting.md#class-evcompacting)|当系统在30到60秒间隔内检测到超过12.5%的系统时间用于压缩内存时触发压缩事件 - 事件参数|
|[EvCompareItem](./类/EvCompareItem.md#class-evcompareitem)|比较 - 事件参数|
|[EvContextMenu](./类/EvContextMenu.md#class-evcontextmenu)|上下文菜单 - 事件参数|
|[EvCopyData](./类/EvCopyData.md#class-evcopydata)|复制数据 - 事件参数|
|[EvCore](./类/EvCore.md#class-evcore)|核心事件参数|
|[EvCreate](./类/EvCreate.md#class-evcreate)|创建窗口 - 事件参数|
|[EvCtlColor](./类/EvCtlColor.md#class-evctlcolor)|更改组件色彩 - 事件参数|
|[EvDeleteItem](./类/EvDeleteItem.md#class-evdeleteitem)|删除项 - 事件参数|
|[EvDevModeChange](./类/EvDevModeChange.md#class-evdevmodechange)|用户更改设备模式设置 - 事件参数|
|[EvDeviceChange](./类/EvDeviceChange.md#class-evdevicechange)|设备变更 - 事件参数|
|[EvDisplayChange](./类/EvDisplayChange.md#class-evdisplaychange)|显示器变更 - 事件参数|
|[EvDpiChanged](./类/EvDpiChanged.md#class-evdpichanged)|DPI变更 - 事件参数|
|[EvDrawItem](./类/EvDrawItem.md#class-evdrawitem)|单项绘制 - 事件参数|
|[EvDropFiles](./类/EvDropFiles.md#class-evdropfiles)|窗口拖放文件 - 事件参数|
|[EvDwmColorizationColorChanged](./类/EvDwmColorizationColorChanged.md#class-evdwmcolorizationcolorchanged)|DWM着色器色彩变更 - 事件参数|
|[EvDwmNcRenderingChanged](./类/EvDwmNcRenderingChanged.md#class-evdwmncrenderingchanged)|DWM非客户区渲染变更 - 事件参数|
|[EvDwmSendIconicThumbnail](./类/EvDwmSendIconicThumbnail.md#class-evdwmsendiconicthumbnail)|DWM获取缩略图 - 事件参数|
|[EvDwmWindowMaximizedChange](./类/EvDwmWindowMaximizedChange.md#class-evdwmwindowmaximizedchange)|DWM窗口最大化变更 - 事件参数|
|[EvEnable](./类/EvEnable.md#class-evenable)|可用性变更 - 事件参数|
|[EvEndSession](./类/EvEndSession.md#class-evendsession)|结束会话|
|[EvEnterIdle](./类/EvEnterIdle.md#class-eventeridle)|进入空闲状态 - 事件参数|
|[EvGestureNotify](./类/EvGestureNotify.md#class-evgesturenotify)|手势触控通知 - 事件参数|
|[EvGesture](./类/EvGesture.md#class-evgesture)|手势触控 - 事件参数|
|[EvGetDlgCodeSubStruct](./类/EvGetDlgCodeSubStruct.md#class-evgetdlgcodesubstruct)|获取对话框代码子结构 - 事件参数|
|[EvGetDlgCode](./类/EvGetDlgCode.md#class-evgetdlgcode)|特殊键代码处理 - 事件参数|
|[EvGetDpiScaledSize](./类/EvGetDpiScaledSize.md#class-evgetdpiscaledsize)|窗口DPI缩放变更 - 事件参数|
|[EvGetIcon](./类/EvGetIcon.md#class-evgeticon)|获取图标 - 事件参数|
|[EvGetMinMaxInfo](./类/EvGetMinMaxInfo.md#class-evgetminmaxinfo)|窗口的大小或位置即将更改 - 事件参数|
|[EvGetObject](./类/EvGetObject.md#class-evgetobject)|获取对象 - 事件参数|
|[EvGetText](./类/EvGetText.md#class-evgettext)|获取文本 - 事件参数|
|[EvGetTitleBarInfoEx](./类/EvGetTitleBarInfoEx.md#class-evgettitlebarinfoex)|扩展标题栏信息 - 事件参数|
|[EvHelp](./类/EvHelp.md#class-evhelp)|用户请求帮助 - 事件参数|
|[EvHotKey](./类/EvHotKey.md#class-evhotkey)|热键触发 - 事件参数|
|[EvImeComposition](./类/EvImeComposition.md#class-evimecomposition)|输入法IME组合窗 - 事件参数|
|[EvImeSelect](./类/EvImeSelect.md#class-evimeselect)|输入法IME选择 - 事件参数|
|[EvImeSetContext](./类/EvImeSetContext.md#class-evimesetcontext)|输入法IME设置上下文 - 事件参数|
|[EvInitDialog](./类/EvInitDialog.md#class-evinitdialog)|初始化对话框 - 事件参数|
|[EvInitMenuPopup](./类/EvInitMenuPopup.md#class-evinitmenupopup)|初始化弹出式菜单 - 事件参数|
|[EvInitMenu](./类/EvInitMenu.md#class-evinitmenu)|初始化菜单 - 事件参数|
|[EvInputDeviceChange](./类/EvInputDeviceChange.md#class-evinputdevicechange)|输入设备变更 - 事件参数|
|[EvInputLangChangeRequest](./类/EvInputLangChangeRequest.md#class-evinputlangchangerequest)|输入语言变更请求 - 事件参数|
|[EvInputLangChange](./类/EvInputLangChange.md#class-evinputlangchange)|输入语言变更 - 事件参数|
|[EvInput](./类/EvInput.md#class-evinput)|输入 - 事件参数|
|[EvKey](./类/EvKey.md#class-evkey)|触发键 - 事件参数|
|[EvKillFocus](./类/EvKillFocus.md#class-evkillfocus)|失去焦点 - 事件参数|
|[EvMDICreate](./类/EvMDICreate.md#class-evmdicreate)|多文档窗口创建 - 事件参数|
|[EvMDIDistributed](./类/EvMDIDistributed.md#class-evmdidistributed)|多文档窗口子窗口布局 - 事件参数|
|[EvMDIHwnd](./类/EvMDIHwnd.md#class-evmdihwnd)|多文档窗口句柄 - 事件参数|
|[EvMDINext](./类/EvMDINext.md#class-evmdinext)|多文档窗口激活下一个或上一个子窗口 - 事件参数|
|[EvMDISetMenu](./类/EvMDISetMenu.md#class-evmdisetmenu)|多文档窗口设置菜单 - 事件参数|
|[EvMeasureItem](./类/EvMeasureItem.md#class-evmeasureitem)|单项度量 - 事件参数|
|[EvMenuChar](./类/EvMenuChar.md#class-evmenuchar)|菜单字符处理 - 事件参数|
|[EvMenuGetObject](./类/EvMenuGetObject.md#class-evmenugetobject)|菜单获取对象|
|[EvMenuIdx](./类/EvMenuIdx.md#class-evmenuidx)|菜单索引 - 事件参数|
|[EvMenuLoop](./类/EvMenuLoop.md#class-evmenuloop)|菜单循环处理 - 事件参数|
|[EvMenuSelect](./类/EvMenuSelect.md#class-evmenuselect)|菜单选中 - 事件参数|
|[EvMouseActivate](./类/EvMouseActivate.md#class-evmouseactivate)|鼠标激活窗口 - 事件参数|
|[EvMouseWheel](./类/EvMouseWheel.md#class-evmousewheel)|鼠标滚轮滚动 - 事件参数|
|[EvMouse](./类/EvMouse.md#class-evmouse)|鼠标操作 - 事件参数|
|[EvMove](./类/EvMove.md#class-evmove)|移动窗口 - 事件参数|
|[EvMoving](./类/EvMoving.md#class-evmoving)|窗口正在移动 - 事件参数|
|[EvNcActivate](./类/EvNcActivate.md#class-evncactivate)|非客户区激活 - 事件参数|
|[EvNcHitTest](./类/EvNcHitTest.md#class-evnchittest)|非客户区命中测试 - 事件参数|
|[EvNcMouseHit](./类/EvNcMouseHit.md#class-evncmousehit)|非客户区鼠标命中测试 - 事件参数|
|[EvNcMouse](./类/EvNcMouse.md#class-evncmouse)|非客户区鼠标操作 - 事件参数|
|[EvNcPaint](./类/EvNcPaint.md#class-evncpaint)|非客户区绘制 - 事件参数|
|[EvNcPointer](./类/EvNcPointer.md#class-evncpointer)|非客户区点位 - 事件参数|
|[EvNcXMouse](./类/EvNcXMouse.md#class-evncxmouse)|非客户区X鼠标操作 - 事件参数|
|[EvNextDlgCtl](./类/EvNextDlgCtl.md#class-evnextdlgctl)|对话框焦点变更 - 事件参数|
|[EvNextMenu](./类/EvNextMenu.md#class-evnextmenu)|下一个菜单项 - 事件参数|
|[EvNotifyFormat](./类/EvNotifyFormat.md#class-evnotifyformat)|确定窗口接受 ANSI 或 Unicode 结构 - 事件参数|
|[EvPaintClipboard](./类/EvPaintClipboard.md#class-evpaintclipboard)|剪贴板重绘触发 - 事件参数|
|[EvPallette](./类/EvPallette.md#class-evpallette)|调色板 - 事件参数|
|[EvParentNotify](./类/EvParentNotify.md#class-evparentnotify)|父级通知 - 事件参数|
|[EvPointerActivate](./类/EvPointerActivate.md#class-evpointeractivate)|窗口点位激活 - 事件参数|
|[EvPointerCaptureChanged](./类/EvPointerCaptureChanged.md#class-evpointercapturechanged)|窗口点位捕获状态变更 - 事件参数|
|[EvPointerWheel](./类/EvPointerWheel.md#class-evpointerwheel)|旋转滚轮 - 事件参数|
|[EvPointer](./类/EvPointer.md#class-evpointer)|窗口点位 - 事件参数|
|[EvPowerBroadcast](./类/EvPowerBroadcast.md#class-evpowerbroadcast)|电量状态广播 - 事件参数|
|[EvPrint](./类/EvPrint.md#class-evprint)|打印 - 事件参数|
|[EvQueryEndSession](./类/EvQueryEndSession.md#class-evqueryendsession)|查询结束会话 - 事件参数|
|[EvRenderFormat](./类/EvRenderFormat.md#class-evrenderformat)|呈现剪贴板 - 事件参数|
|[EvScrollClipboard](./类/EvScrollClipboard.md#class-evscrollclipboard)|剪贴板滚动 - 事件参数|
|[EvScroll](./类/EvScroll.md#class-evscroll)|滚动条滚动 - 事件参数|
|[EvSetCursor](./类/EvSetCursor.md#class-evsetcursor)|设置光标 - 事件参数|
|[EvSetFocus](./类/EvSetFocus.md#class-evsetfocus)|获得焦点 - 事件参数|
|[EvSetFont](./类/EvSetFont.md#class-evsetfont)|设置字体 - 事件参数|
|[EvSetHotKey](./类/EvSetHotKey.md#class-evsethotkey)|设置热键 - 事件参数|
|[EvSetIcon](./类/EvSetIcon.md#class-evseticon)|设置图标 - 事件参数|
|[EvSetRedraw](./类/EvSetRedraw.md#class-evsetredraw)|设置是否可以重绘 - 事件参数|
|[EvSetText](./类/EvSetText.md#class-evsettext)|设置文本 - 事件参数|
|[EvSettingChange](./类/EvSettingChange.md#class-evsettingchange)|系统参数设置变更 - 事件参数|
|[EvShow](./类/EvShow.md#class-evshow)|可视状态变更 - 事件参数|
|[EvSizeClipboard](./类/EvSizeClipboard.md#class-evsizeclipboard)|剪贴板尺寸变更 - 事件参数|
|[EvSize](./类/EvSize.md#class-evsize)|窗口尺寸变更 - 事件参数|
|[EvSizing](./类/EvSizing.md#class-evsizing)|窗口正在改变尺寸 - 事件参数|
|[EvStyleChange](./类/EvStyleChange.md#class-evstylechange)|窗口风格变更 - 事件参数|
|[EvSysCommand](./类/EvSysCommand.md#class-evsyscommand)|系统命令 - 事件参数|
|[EvTCard](./类/EvTCard.md#class-evtcard)|用户触发帮助卡片 - 事件参数|
|[EvTimer](./类/EvTimer.md#class-evtimer)|定时消息 - 事件参数|
|[EvTouchHitTesting](./类/EvTouchHitTesting.md#class-evtouchhittesting)|多指触控命中测试 - 事件参数|
|[EvTouch](./类/EvTouch.md#class-evtouch)|多指触控 - 事件参数|
|[EvUIState](./类/EvUIState.md#class-evuistate)|修改用户界面状态 - 事件参数|
|[EvUnInitMenuPopup](./类/EvUnInitMenuPopup.md#class-evuninitmenupopup)|下拉菜单或子菜单已销毁 - 事件参数|
|[EvVKeyToItem](./类/EvVKeyToItem.md#class-evvkeytoitem)|按下键跳转到指定项 - 事件参数|
|[EvWindowPosChange](./类/EvWindowPosChange.md#class-evwindowposchange)|窗口位置变更 - 事件参数|
|[EvWtsSessionChange](./类/EvWtsSessionChange.md#class-evwtssessionchange)|通知应用程序会话状态的更改 - 事件参数|
|[EvXMouse](./类/EvXMouse.md#class-evxmouse)|X鼠标操作 - 事件参数|
|[FPoint](./类/FPoint.md#class-fpoint)|浮点位置值|
|[FRect](./类/FRect.md#class-frect)|浮点矩形值|
|[FSize](./类/FSize.md#class-fsize)||
|[HitTestMetricsPosPck](./类/HitTestMetricsPosPck.md#class-hittestmetricspospck)|命中测试度量结果位置包装|
|[HitTestMetricsTxtPck](./类/HitTestMetricsTxtPck.md#class-hittestmetricstxtpck)|命中测试度量结果文本包装|
|[HitTestMetrics](./类/HitTestMetrics.md#class-hittestmetrics)|命中测试度量结果|
|[Image](./类/Image.md#class-image)|图像父类|
|[Layer](./类/Layer.md#class-layer)|图层|
|[LineMetrics](./类/LineMetrics.md#class-linemetrics)|行度量结果|
|[LineSpacing](./类/LineSpacing.md#class-linespacing)|行距|
|[LinearGradientBrush](./类/LinearGradientBrush.md#class-lineargradientbrush)|线性渐变画刷|
|[Matrix3X3](./类/Matrix3X3.md#class-matrix3x3)|矩阵值|
|[Matrix](./类/Matrix.md#class-matrix)|矩阵|
|[MemBitmap](./类/MemBitmap.md#class-membitmap)|内存位图|
|[OverhangMetrics](./类/OverhangMetrics.md#class-overhangmetrics)|悬垂度量结果|
|[Path](./类/Path.md#class-path)|路径|
|[Point](./类/Point.md#class-point)|位置值|
|[RangeFontStretch](./类/RangeFontStretch.md#class-rangefontstretch)|局部字体拉伸|
|[RangeFontStyle](./类/RangeFontStyle.md#class-rangefontstyle)|局部字体风格|
|[RangeFontWeight](./类/RangeFontWeight.md#class-rangefontweight)|局部字体权重|
|[RangeInlineObj](./类/RangeInlineObj.md#class-rangeinlineobj)|局部内联对象|
|[RangeName](./类/RangeName.md#class-rangename)|局部区域名称|
|[RangeTextSize](./类/RangeTextSize.md#class-rangetextsize)|局部文本大小|
|[Rect](./类/Rect.md#class-rect)|矩形值|
|[SBindSurface](./类/SBindSurface.md#class-sbindsurface)|设备相关资源 - 自释放 - 绑定式表面|
|[SBitmapBrush](./类/SBitmapBrush.md#class-sbitmapbrush)|设备相关资源 - 自释放 - 位图画刷|
|[SBitmap](./类/SBitmap.md#class-sbitmap)|设备相关资源 - 自释放 - 位图|
|[SLayer](./类/SLayer.md#class-slayer)|设备相关资源 - 自释放 - 图层|
|[SLinearGradientBrush](./类/SLinearGradientBrush.md#class-slineargradientbrush)|设备相关资源 - 自释放 - 线性渐变画刷|
|[SMatrix](./类/SMatrix.md#class-smatrix)|设备无关资源 - 自释放 - 矩阵|
|[SMemBitmap](./类/SMemBitmap.md#class-smembitmap)|设备无关资源 - 自释放 - 内存位图|
|[SPath](./类/SPath.md#class-spath)|设备相关资源 - 自释放 - 路径|
|[SSolidColorBrush](./类/SSolidColorBrush.md#class-ssolidcolorbrush)|设备相关资源 - 自释放 - 纯色画刷|
|[SStrokeStyle](./类/SStrokeStyle.md#class-sstrokestyle)|设备相关资源 - 自释放 - 笔划风格|
|[STextCore](./类/STextCore.md#class-stextcore)|设备相关资源 - 自释放 - 文本内核|
|[STextFormat](./类/STextFormat.md#class-stextformat)|设备相关资源 - 自释放 - 文本格式|
|[STextInlineObj](./类/STextInlineObj.md#class-stextinlineobj)|设备相关资源 - 自释放 - 文本内联对象|
|[STextLayout](./类/STextLayout.md#class-stextlayout)|设备相关资源 - 自释放 - 文本布局|
|[Size](./类/Size.md#class-size)|尺寸值|
|[SolidColorBrush](./类/SolidColorBrush.md#class-solidcolorbrush)|纯色画刷|
|[StrokeStyle](./类/StrokeStyle.md#class-strokestyle)|笔划风格|
|[Surface](./类/Surface.md#class-surface)|窗口渲染表面|
|[TextCore](./类/TextCore.md#class-textcore)|文本内核|
|[TextFormat](./类/TextFormat.md#class-textformat)|文本格式|
|[TextInlineObj](./类/TextInlineObj.md#class-textinlineobj)|文本内联对象|
|[TextLayout](./类/TextLayout.md#class-textlayout)|文本布局|
|[TextMetrics](./类/TextMetrics.md#class-textmetrics)|文本度量结果|
|[TextRange](./类/TextRange.md#class-textrange)|文本范围|
|[TrimmingPck](./类/TrimmingPck.md#class-trimmingpck)||
|[Trimming](./类/Trimming.md#class-trimming)|溢出布局框的文本的剪裁选项|
|[WinBase](./类/WinBase.md#class-winbase)|基础窗口类|
|[WinContext](./类/WinContext.md#class-wincontext)|窗口上下文|
|[WinCore](./类/WinCore.md#class-wincore)|RGF窗口核心（继承 WinPure，具备渲染能力）|
|[WinPure](./类/WinPure.md#class-winpure)|RGF窗口核心|

### 接口
|  名称   | 描述  |
|  ----  | ----  |
|[IBindEvent](./接口/IBindEvent.md#interface-ibindevent)|事件绑定式分发接口|
|[IBindRenderEventCore](./接口/IBindRenderEventCore.md#interface-ibindrendereventcore)|绑定式窗口渲染事件核心|
|[IBindRenderEvent](./接口/IBindRenderEvent.md#interface-ibindrenderevent)|绑定式窗口渲染事件|
|[ICreater](./接口/ICreater.md#interface-icreater)|设备相关资源创建者接口|
|[IDraw](./接口/IDraw.md#interface-idraw)|绘制方法接口|
|[IEvent](./接口/IEvent.md#interface-ievent)|事件分发接口|
|[IObjLink](./接口/IObjLink.md#interface-iobjlink)|对象接口|
|[IPoint<T>](./接口/IPoint.md#interface-ipoint-t-)|点位接口|
|[IRect<T>](./接口/IRect.md#interface-irect-t-)|矩形接口|
|[IRenderEventCore](./接口/IRenderEventCore.md#interface-irendereventcore)|窗口渲染事件核心|
|[IRenderEvent](./接口/IRenderEvent.md#interface-irenderevent)|窗口渲染事件|
|[ISize<T>](./接口/ISize.md#interface-isize-t-)|尺寸接口|
|[IWinMethod](./接口/IWinMethod.md#interface-iwinmethod)|窗口常用方法接口|

### 结构体
|  名称   | 描述  |
|  ----  | ----  |
|[ColorPct](./结构体/ColorPct.md#struct-colorpct)|颜色及百分比值|
|[Context](./结构体/Context.md#struct-context)|技术上下文|

### 枚举
|  名称   | 描述  |
|  ----  | ----  |
|[Antialias](./枚举/Antialias.md#enum-antialias)|抗锯齿模式|
|[BackGroundMod](./枚举/BackGroundMod.md#enum-backgroundmod)|背景绘制模式|
|[CapStyle](./枚举/CapStyle.md#enum-capstyle)|线段风格|
|[DashStyle](./枚举/DashStyle.md#enum-dashstyle)|线条线段样式|
|[EmActionId](./枚举/EmActionId.md#enum-emactionid)|动作类型|
|[EmActivate](./枚举/EmActivate.md#enum-emactivate)|窗口激活类型|
|[EmClipboardFormat](./枚举/EmClipboardFormat.md#enum-emclipboardformat)|剪贴板内容类型|
|[EmCompare](./枚举/EmCompare.md#enum-emcompare)|比较|
|[EmDeviceMsg](./枚举/EmDeviceMsg.md#enum-emdevicemsg)|设备消息|
|[EmHitTest](./枚举/EmHitTest.md#enum-emhittest)|命中类型|
|[EmHotKeyId](./枚举/EmHotKeyId.md#enum-emhotkeyid)|热键触发标识|
|[EmIcon](./枚举/EmIcon.md#enum-emicon)|图标类型|
|[EmInputDeviceChange](./枚举/EmInputDeviceChange.md#enum-eminputdevicechange)|输入设备变更类型|
|[EmInput](./枚举/EmInput.md#enum-eminput)|输入类型|
|[EmKey](./枚举/EmKey.md#enum-emkey)|键盘按下键类型|
|[EmMDIDistributed](./枚举/EmMDIDistributed.md#enum-emmdidistributed)|多文档窗口子窗口分布类型 - 事件参数|
|[EmMenuCharRet](./枚举/EmMenuCharRet.md#enum-emmenucharret)|菜单字符处理结果|
|[EmMenuDragRet](./枚举/EmMenuDragRet.md#enum-emmenudragret)|菜单拖动返回值|
|[EmMenuGetObjectRet](./枚举/EmMenuGetObjectRet.md#enum-emmenugetobjectret)|菜单获取对象返回值|
|[EmMouseActivate](./枚举/EmMouseActivate.md#enum-emmouseactivate)|鼠标激活类型|
|[EmMsgFilter](./枚举/EmMsgFilter.md#enum-emmsgfilter)|消息过滤类型|
|[EmNfCommand](./枚举/EmNfCommand.md#enum-emnfcommand)|通知类型|
|[EmNotifyRtv](./枚举/EmNotifyRtv.md#enum-emnotifyrtv)|通知返回编码类型|
|[EmPointerActivate](./枚举/EmPointerActivate.md#enum-empointeractivate)|点位激活状态|
|[EmPowerMsg](./枚举/EmPowerMsg.md#enum-empowermsg)|电量消息类型|
|[EmScrollCode](./枚举/EmScrollCode.md#enum-emscrollcode)|滚动条代码|
|[EmShow](./枚举/EmShow.md#enum-emshow)|窗口可视状态|
|[EmSizeEdge](./枚举/EmSizeEdge.md#enum-emsizeedge)|尺寸变更边缘类型|
|[EmSize](./枚举/EmSize.md#enum-emsize)|尺寸变更类型|
|[EmSpiFlags](./枚举/EmSpiFlags.md#enum-emspiflags)|系统范围参数标识|
|[EmSysCommand](./枚举/EmSysCommand.md#enum-emsyscommand)|系统命令|
|[EmWinTerminalServerState](./枚举/EmWinTerminalServerState.md#enum-emwinterminalserverstate)|窗口终端服务状态|
|[FigureEnd](./枚举/FigureEnd.md#enum-figureend)|形状末端闭合模式|
|[FillMode](./枚举/FillMode.md#enum-fillmode)|填充模式|
|[FlowDirection](./枚举/FlowDirection.md#enum-flowdirection)|文档流方向|
|[FontStretch](./枚举/FontStretch.md#enum-fontstretch)|文本拉伸|
|[FontStyle](./枚举/FontStyle.md#enum-fontstyle)|字体风格|
|[FontWeight](./枚举/FontWeight.md#enum-fontweight)|字体权重|
|[ImgFormat](./枚举/ImgFormat.md#enum-imgformat)|图像格式|
|[ImgLock](./枚举/ImgLock.md#enum-imglock)|图像锁|
|[LineJoin](./枚举/LineJoin.md#enum-linejoin)|线条接合点样式|
|[LineSpacingMethod](./枚举/LineSpacingMethod.md#enum-linespacingmethod)|行距模式|
|[MatrixOrder](./枚举/MatrixOrder.md#enum-matrixorder)|矩阵运算次序|
|[ParagraphAlignment](./枚举/ParagraphAlignment.md#enum-paragraphalignment)|段落对齐|
|[ReadingDirection](./枚举/ReadingDirection.md#enum-readingdirection)|阅读方向|
|[RenderingMode](./枚举/RenderingMode.md#enum-renderingmode)|文本渲染模式|
|[RunMode](./枚举/RunMode.md#enum-runmode)|主函数执行模式|
|[Substrate](./枚举/Substrate.md#enum-substrate)|渲染后端技术栈|
|[TextAlignment](./枚举/TextAlignment.md#enum-textalignment)|文本对齐|
|[TrimmingGranularity](./枚举/TrimmingGranularity.md#enum-trimminggranularity)|溢出裁剪模式|
|[WinClassStyle](./枚举/WinClassStyle.md#enum-winclassstyle)|窗口类风格|
|[WinStyleEx](./枚举/WinStyleEx.md#enum-winstyleex)|扩展窗口风格|
|[WinStyle](./枚举/WinStyle.md#enum-winstyle)|窗口风格|
|[WordWrapping](./枚举/WordWrapping.md#enum-wordwrapping)|自动换行模式|

### 类型别名
|  名称   | 描述  |
|  ----  | ----  |
|[RgfHdc](./类型别名.md#type-rgfhdc)|设备上下文|
|[RgfHwnd](./类型别名.md#type-rgfhwnd)|窗口句柄|
|[RgfTimer](./类型别名.md#type-rgftimer)|Timer句柄|

### 变量与常量
|  名称   | 描述  |
|  ----  | ----  |
|[rgfErrorArrLenOverflow](./变量与常量.md#const-rgferrorarrlenoverflow)|数组长度超出最大限额！|
|[rgfErrorCpluapluaObjNotExist](./变量与常量.md#const-rgferrorcpluapluaobjnotexist)|底层对象未初始化或已经释放！|
|[rgfErrorMainUiThreadinited](./变量与常量.md#const-rgferrormainuithreadinited)|“RGF”的主UI线程已被初始化！|
|[rgfErrorWinUncreated](./变量与常量.md#const-rgferrorwinuncreated)|访问未创建的窗口类！|
|[rgfErrorWindowsApi](./变量与常量.md#const-rgferrorwindowsapi)|Windows Api 出现错误！错误码：|
|[rgfFunctionWillIgnored](./变量与常量.md#const-rgffunctionwillignored)|当前控件并未实现此绑定式事件！传入的事件函数将被忽略！|
|[rgfMessageNote](./变量与常量.md#const-rgfmessagenote)|这是一条'调试程序'消息，不影响'正式程序'执行！|
|[rgfNegativeReinter](./变量与常量.md#const-rgfnegativereinter)|当前正在进行负值相关的数值重解释！|
|[rgfWarnValidRdObj](./变量与常量.md#const-rgfwarnvalidrdobj)|异步调用渲染时，请对类实例进行有效性验证！|
|[rgfWarningNote](./变量与常量.md#const-rgfwarningnote)|这是一条'调试程序'告警消息，不影响'正式程序'执行！|
|[rgfWrongAttribution](./变量与常量.md#const-rgfwrongattribution)|当前控件并未实现此绑定式事件！传入的事件函数将被忽略！|

### 异常
|  名称   | 描述  |
|  ----  | ----  |
|[WinException](./异常/WinException.md#class-winexception)|Win异常类（本异常为系统相关异常）|

