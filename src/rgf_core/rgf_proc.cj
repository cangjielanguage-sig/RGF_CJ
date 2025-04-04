/**
 * Copyright 2025 RaoZiJun
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package rgf.rgf_core
import rgf.win_def.*
import std.math.*



/*
    约定：事件以 On 开头接具体含义
    事件相关的参数类命名时，RgfEv+具体含义
    事件相关的枚举命名时，RgfEm+具体含义
    当参数指针可能为空时，若关联的结构体过于复杂，可另外建立一个以 SubStruct 结尾的类结构
    其余遵守仓颉命名规范
*/

public open class RgfEvCore{
    // 当前方法是否已经被覆盖
    internal var isOverride:Bool = true;
    public let message:UInt32
    public let wParam:UInt64
    public let lParam:Int64
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        this.message = uMsg;
        this.wParam = wParam;
        this.lParam = lParam;
    }
}
public open class RgfEvCreate <: RgfEvCore{
    /*public var lpCreateParams:LPVOID;
    public var hInstance:HINSTANCE;
    public var hMenu:HMENU;*/
    public let hwndParent:RgfHwnd;
    public let cy:Int32;
    public let cx:Int32;
    public let y:Int32;
    public let x:Int32;
    public let style:Int32;
    public let lpszName:String;
    public let lpszClass:String;
    public let dwExStyle:UInt32;
    public init (uMsg:UInt32, wParam:UInt64, lParam:Int64){
        super(uMsg ,wParam,lParam)
        if(lParam != 0){
            let ptr:CPointer<tagCREATESTRUCTA> = CPointer<tagCREATESTRUCTA>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
            let stu:CREATESTRUCTA = unsafe{ ptr.read() }
            /*this.lpCreateParams = stu.lpCreateParams
            this.hInstance = stu.hInstance
            this.hMenu = stu.hMenu*/
            this.hwndParent = stu.hwndParent.toUIntNative()
            this.cy = stu.cy
            this.cx = stu.cx
            this.y = stu.y
            this.x = stu.x
            this.style = stu.style
            this.dwExStyle = stu.dwExStyle
            this.lpszName = rgfWcharStrToCharStr(stu.lpszName).toString()
            this.lpszClass = rgfWcharStrToCharStr(stu.lpszClass).toString()
        }else{
            /*this.lpCreateParams = LPVOID();
            this.hInstance = HINSTANCE();
            this.hMenu = HMENU();*/
            this.hwndParent = 0
            this.cy = 0
            this.cx = 0
            this.y = 0
            this.x = 0
            this.style = 0
            this.dwExStyle = 0
            this.lpszName = ""
            this.lpszClass = ""
        }
    }
}
public open class RgfEvMove <: RgfEvCore{
    public let x:Int32;
    public let y:Int32;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0003 /*WM_MOVE*/,wParam,lParam)
        x = winGetLParamX(lParam)
        y = winGetLParamY(lParam)
    }
}
public enum RgfEmSize{
    | MaxHide //当其他一些窗口最大化时，消息将发送到所有弹出窗口。
    | Maximized //窗口已最大化。
    | MaxShow //当其他一些窗口还原到其之前的大小时，消息将发送到所有弹出窗口。
    | Minimized //窗口已最小化。
    | Restored //窗口已调整大小，但 Minimized 和 Maximized 值都不适用。
    public const static func e2Num(tk:RgfEmSize):UInt8{
        return match (tk) {
            case MaxHide => 4u8
            case Maximized => 2u8
            case MaxShow => 3u8
            case Minimized => 1u8
            case Restored => 0u8
        }
    }
    public const static func num2e(num:UInt8):RgfEmSize{
        return match (num) {
            case 4u8 => MaxHide
            case 2u8 => Maximized
            case 3u8 => MaxShow
            case 1u8 => Minimized
            case 0u8 => Restored
            case _ => Restored
        }
    }
    public operator func ==(right:RgfEmSize):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmSize):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvSize <: RgfEvCore{
    public let width:Int32;
    public let height:Int32;
    public let state:RgfEmSize;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0005 /*WM_SIZE*/,wParam,lParam)
        state = RgfEmSize.num2e(UInt8(wParam))
        width = rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
        height = rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam)))
    }
}
public enum RgfEmActivate{
    | InActive //正在停用窗口。
    | Active //正在通过除鼠标单击以外的某种方法激活窗口（例如，通过使用键盘接口选择窗口）。
    | ClickActive //正在通过鼠标单击激活窗口。
    public const static func e2Num(tk:RgfEmActivate):UInt8{
        return match (tk) {
            case InActive => 0u8
            case Active => 1u8
            case ClickActive => 2u8
        }
    }
    public const static func num2e(num:UInt8):RgfEmActivate{
        return match (num) {
            case 0u8 => InActive
            case 1u8 => Active
            case 2u8 => ClickActive
            case _ => InActive
        }
    }
    public operator func ==(right:RgfEmActivate):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmActivate):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvActivate <: RgfEvCore{
    public let state:RgfEmActivate
    // 要激活或停用的窗口的句柄
    public let hwnd:?RgfHwnd
    // 窗口是否已最小化
    public let minimized:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0006 /*WM_ACTIVATE*/,wParam,lParam)
        state = RgfEmActivate.num2e(UInt8(LOWORD(wParam)))
        minimized = HIWORD(wParam) != 0
        if(lParam != 0){
            hwnd = UIntNative(lParam)
        }else{
            hwnd = None
        }
        
    }
}
public open class RgfEvSetFocus <: RgfEvCore{
    // 已失去键盘焦点的窗口的句柄
    public let hwnd:?RgfHwnd
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0007 /*WM_SETFOCUS*/,wParam,lParam)
        if(wParam != 0){
            hwnd = UIntNative(wParam)
        }else{
            hwnd = None
        }
    }
}
public open class RgfEvKillFocus <: RgfEvCore{
    // 接收键盘焦点的窗口的句柄
    public let hwnd:?RgfHwnd
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0008 /*WM_KILLFOCUS*/,wParam,lParam)
        if(wParam != 0){
            hwnd = UIntNative(wParam)
        }else{
            hwnd = None
        }
    }
}
public open class RgfEvEnable <: RgfEvCore{
    // 对象是已启用还是已禁用
    public let enable:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x000A /*WM_ENABLE*/,wParam,lParam)
        enable = wParam != 0
    }
}
public open class RgfEvSetRedraw <: RgfEvCore{
    // 对象是否可以重画
    public let redraw :Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x000B /*WM_SETREDRAW*/,wParam,lParam)
        redraw = wParam != 0
    }
}
public open class RgfEvSetText <: RgfEvCore{
    // 窗口文本
    public let str :String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x000C /*WM_SETTEXT*/,wParam,lParam)
        str = rgfWcharStrToCharStr(LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))).toString()
    }
}
public open class RgfEvGetText <: RgfEvCore{
    // 请求的长度
    public let len:Int64
    // 置入的文本
    public var str :String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x000D /*WM_GETTEXT*/,wParam,lParam)
        len = Int64(wParam)
        str = ""
    }
    public func postProcess(input:Int64):Int64{
        // 将传回的字符串按要求复制入指针
        let strPtr:LPWSTR = LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        let min = min(len,str.size / 2 + 1)
        let strTmp:LPWSTR = rgfStrToWcharStr(str)
        for(e in 0..(min - 1)){
            unsafe{ strPtr.write(e,strTmp.read(e)) }
        }
        if(min > 0){
            unsafe{ strPtr.write(min - 1,0) }
        }
        unsafe{
            rApiReleaseWcharStr(strTmp)
        }
        return min
    }
}
public open class RgfEvQueryEndSession <: RgfEvCore{
    // 应用程序使用的文件必须替换、系统正在服务或系统资源耗尽。 
    public let clossApp:Bool
    // 应用程序被强制关闭。
    public let critical:Bool
    // 用户正在注销
    public let loggingOff:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0011 /*WM_QUERYENDSESSION*/,wParam,lParam)
        clossApp = (0x00000001 & lParam) != 0
        critical = (0x40000000 & lParam) != 0
        loggingOff = (0x80000000 & lParam) != 0
    }
}
public open class RgfEvEndSession <: RgfEvCore{
    // 如果会话正在结束，则此参数为 TRUE;会话可以在所有应用程序返回处理此消息后的任何时间结束。 否则为 FALSE。
    public let isEnding:Bool
    /*
        如果 wParam 为 TRUE，则必须关闭应用程序。任何数据都应自动保存，而不提示用户。 
        当应用程序使用需要替换的文件、必须为系统提供服务或系统资源耗尽时，重启管理器会发送此消息。
        如果应用程序已注册使用 RegisterApplicationRestart 函数进行重启，则会重启。
        如果 wParam 为 FALSE，则应用程序不应关闭。
    */
    public let clossApp:Bool
    // 应用程序被强制关闭。
    public let critical:Bool
    // 用户正在注销
    public let loggingOff:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0016 /*WM_ENDSESSION*/,wParam,lParam)
        isEnding = wParam != 0
        clossApp = (0x00000001 & lParam) != 0
        critical = (0x40000000 & lParam) != 0
        loggingOff = (0x80000000 & lParam) != 0
    }
}
public enum RgfEmShow{
    |OtherUnzoom // 正在展示窗口，因为最大化窗口已还原或最小化。
    |OtherZoom //窗口正被已最大化的另一个窗口覆盖。
    |ParentClosing //窗口的所有者(父级)窗口正在最小化。
    |ParentOpening //正在还原窗口的所有者(父级)窗口。
    |Null // 未定义
    public const static func e2Num(tk:RgfEmShow):UInt8{
        return match (tk) {
            case OtherUnzoom => 4u8
            case OtherZoom => 2u8
            case ParentClosing => 1u8
            case ParentOpening => 3u8
            case Null => 0u8
        }
    }
    public const static func num2e(num:UInt8):RgfEmShow{
        return match (num) {
            case 4u8 => OtherUnzoom
            case 2u8 => OtherZoom
            case 1u8 => ParentClosing
            case 3u8 => ParentOpening
            case _ => Null
        }
    }
    public operator func ==(right:RgfEmShow):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmShow):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvShow <: RgfEvCore{
    // 是否正在显示窗口。 如果正在显示窗口，则此参数为 TRUE；如果正在隐藏窗口，则为 FALSE
    public let show:Bool
    // 变化状态
    public let state:RgfEmShow
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0018 /*WM_SHOWWINDOW*/,wParam,lParam)
        show = wParam != 0
        state = RgfEmShow.num2e(UInt8(lParam))
    }
}
public enum RgfEmSpiFlags{
    | Unknow
    | GetBeep
    | SetBeep
    | GetMouse
    | SetMouse
    | GetBorder
    | SetBorder
    | GetKeyboardSpeed
    | SetKeyboardSpeed
    | LangDriver
    | IconHorizontalSpacing
    | GetScreenSaverTimeout
    | SetScreenSaverTimeout
    | GetScreenSaveActive
    | SetScreenSaveActive
    | GetGridGranularity
    | SetGridGranularity
    | SetDeskWallpaper
    | SetDeskPattern
    | GetKeyboardDelay
    | SetKeyboardDelay
    | IconVerticalSpacing
    | GetIconTitleWrap
    | SetIconTitleWrap
    | GetMenuDropAlignment
    | SetMenuDropAlignment
    | SetDoubleClickWidth
    | SetDoubleClickHeight
    | GetIconTitleLogFont
    | SetDoubleClickTime
    | SetMouseButtonSwap
    | SetIconTitleLogFont
    | GetFastTaskSwitch
    | SetFastTaskSwitch
    | SetDragFullWindows
    | GetDragFullWindows
    | GetNonClientMetrics
    | SetNonClientMetrics
    | GetMinimizedMetrics
    | SetMinimizedMetrics
    | GetIconMetrics
    | SetIconMetrics
    | SetWorkArea
    | GetWorkArea
    | SetPenWindows
    | GetHighContrast
    | SetHighContrast
    | GetKeyboardPref
    | SetKeyboardPref
    | GetScreenReader
    | SetScreenReader
    | GetAnimation
    | SetAnimation
    | GetFontSmoothing
    | SetFontSmoothing
    | SetDragWidth
    | SetDragHeight
    | SetHandheld
    | GetLowPowerTimeout
    | GetPowerOffTimeout
    | SetLowPowerTimeout
    | SetPowerOffTimeout
    | GetLowPowerActive
    | GetPowerOffActive
    | SetLowPowerActive
    | SetPowerOffActive
    | SetCursors
    | SetIcons
    | GetDefaultInputLang
    | SetDefaultInputLang
    | SetLangToggle
    | GetWindowsExtension
    | SetMouseTrails
    | GetMouseTrails
    | SetScreenSaverRunningOrScreensaverRunning
    | GetFilterKeys
    | SetFilterKeys
    | GetToggleKeys
    | SetToggleKeys
    | GetMouseKeys
    | SetMouseKeys
    | GetShowSounds
    | SetShowSounds
    | GetStickyKeys
    | SetStickyKeys
    | GetAccessTimeout
    | SetAccessTimeout
    | GetSerialKeys
    | SetSerialKeys
    | GetSoundSentry
    | SetSoundSentry
    | GetSnapToDefButton
    | SetSnapToDefButton
    | GetMouseHoverWidth
    | SetMouseHoverWidth
    | GetMouseHoverHeight
    | SetMouseHoverHeight
    | GetMouseHoverTime
    | SetMouseHoverTime
    | GetWheelScrollLines
    | SetWheelScrollLines
    | GetMenuShowDelay
    | SetMenuShowDelay
    | GetWheelScrollChars
    | SetWheelScrollChars
    | GetShowImeUi
    | SetShowImeUi
    | GetMouseSpeed
    | SetMouseSpeed
    | GetScreenSaverRunning
    | GetDeskWallpaper
    | GetAudioDescription
    | SetAudioDescription
    | GetScreenSaveSecure
    | SetScreenSaveSecure
    | GetHungAppTimeout
    | SetHungAppTimeout
    | GetWaitToKillTimeout
    | SetWaitToKillTimeout
    | GetWaitToKillServiceTimeout
    | SetWaitToKillServiceTimeout
    | GetMouseDockThreshold
    | SetMouseDockThreshold
    | GetPenDockThreshold
    | SetPenDockThreshold
    | GetWinArranging
    | SetWinArranging
    | GetMouseDragOutThreshold
    | SetMouseDragOutThreshold
    | GetPenDragOutThreshold
    | SetPenDragOutThreshold
    | GetMouseSideMoveThreshold
    | SetMouseSideMoveThreshold
    | GetPenSideMoveThreshold
    | SetPenSideMoveThreshold
    | GetDragFromMaximize
    | SetDragFromMaximize
    | GetSnapSizing
    | SetSnapSizing
    | GetDockMoving
    | SetDockMoving
    | GetTouchPredictionParameters
    | SetTouchPredictionParameters
    | GetLogicalDpiOverride
    | SetLogicalDpiOverride
    | GetMouseCornerClipLength
    | SetMouseCornerClipLength
    | GetMenuRect
    | SetMenuRect
    | GetActiveWindowTracking
    | SetActiveWindowTracking
    | GetMenuAnimation
    | SetMenuAnimation
    | GetComboBoxAnimation
    | SetComboBoxAnimation
    | GetListBoxSmoothScrolling
    | SetListBoxSmoothScrolling
    | GetGradientCaptions
    | SetGradientCaptions
    | GetKeyboardCuesOrGetMenuUnderlines
    | SetKeyboardCuesOrSetMenuUnderlines
    | GetActiveWndTrkZOrder
    | SetActiveWndTrkZOrder
    | GetHotTracking
    | SetHotTracking
    | GetMenuFade
    | SetMenuFade
    | GetSelectionFade
    | SetSelectionFade
    | GetTooltipAnimation
    | SetTooltipAnimation
    | GetTooltipFade
    | SetTooltipFade
    | GetCursorShadow
    | SetCursorShadow
    | GetMouseSonar
    | SetMouseSonar
    | GetMouseClickLock
    | SetMouseClickLock
    | GetMouseVanish
    | SetMouseVanish
    | GetFlatMenu
    | SetFlatMenu
    | GetDropShadow
    | SetDropShadow
    | GetBlockSendInputResets
    | SetBlockSendInputResets
    | GetUiEffects
    | SetUiEffects
    | GetDisableOverlappedContent
    | SetDisableOverlappedContent
    | GetClientAreaAnimation
    | SetClientAreaAnimation
    | GetClearType
    | SetClearType
    | GetSpeechRecognition
    | SetSpeechRecognition
    | GetCaretBrowsing
    | SetCaretBrowsing
    | GetThreadLocalInputSettings
    | SetThreadLocalInputSettings
    | GetSystemLanguageBar
    | SetSystemLanguageBar
    | GetForegroundLockTimeout
    | SetForegroundLockTimeout
    | GetActiveWndTrkTimeout
    | SetActiveWndTrkTimeout
    | GetForegroundFlashCount
    | SetForegroundFlashCount
    | GetCaretWidth
    | SetCaretWidth
    | GetMouseClickLockTime
    | SetMouseClickLockTime
    | GetFontSmoothingType
    | SetFontSmoothingType
    | GetFontSmoothingContrast
    | SetFontSmoothingContrast
    | GetFocusBorderWidth
    | SetFocusBorderWidth
    | GetFocusBorderHeight
    | SetFocusBorderHeight
    | GetFontSmoothingOrientation
    | SetFontSmoothingOrientation
    | GetMinimumHitRadius
    | SetMinimumHitRadius
    | GetMessageDuration
    | SetMessageDuration
    | GetContactVisualization
    | SetContactVisualization
    | GetGestureVisualization
    | SetGestureVisualization
    | GetMouseWheelRouting
    | SetMouseWheelRouting
    | GetPenVisualization
    | SetPenVisualization
    | GetPenArbitrationType
    | SetPenArbitrationType
    | GetCaretTimeout
    | SetCaretTimeout
    | GetHandedness
    | SetHandedness
    public const static func e2Num(tk:RgfEmSpiFlags):UInt16{
        return match (tk) {
            case Unknow => 0
            case GetBeep => 0x0001
            case SetBeep => 0x0002
            case GetMouse => 0x0003
            case SetMouse => 0x0004
            case GetBorder => 0x0005
            case SetBorder => 0x0006
            case GetKeyboardSpeed => 0x000A
            case SetKeyboardSpeed => 0x000B
            case LangDriver => 0x000C
            case IconHorizontalSpacing => 0x000D
            case GetScreenSaverTimeout => 0x000E
            case SetScreenSaverTimeout => 0x000F
            case GetScreenSaveActive => 0x0010
            case SetScreenSaveActive => 0x0011
            case GetGridGranularity => 0x0012
            case SetGridGranularity => 0x0013
            case SetDeskWallpaper => 0x0014
            case SetDeskPattern => 0x0015
            case GetKeyboardDelay => 0x0016
            case SetKeyboardDelay => 0x0017
            case IconVerticalSpacing => 0x0018
            case GetIconTitleWrap => 0x0019
            case SetIconTitleWrap => 0x001A
            case GetMenuDropAlignment => 0x001B
            case SetMenuDropAlignment => 0x001C
            case SetDoubleClickWidth => 0x001D
            case SetDoubleClickHeight => 0x001E
            case GetIconTitleLogFont => 0x001F
            case SetDoubleClickTime => 0x0020
            case SetMouseButtonSwap => 0x0021
            case SetIconTitleLogFont => 0x0022
            case GetFastTaskSwitch => 0x0023
            case SetFastTaskSwitch => 0x0024
            case SetDragFullWindows => 0x0025
            case GetDragFullWindows => 0x0026
            case GetNonClientMetrics => 0x0029
            case SetNonClientMetrics => 0x002A
            case GetMinimizedMetrics => 0x002B
            case SetMinimizedMetrics => 0x002C
            case GetIconMetrics => 0x002D
            case SetIconMetrics => 0x002E
            case SetWorkArea => 0x002F
            case GetWorkArea => 0x0030
            case SetPenWindows => 0x0031
            case GetHighContrast => 0x0042
            case SetHighContrast => 0x0043
            case GetKeyboardPref => 0x0044
            case SetKeyboardPref => 0x0045
            case GetScreenReader => 0x0046
            case SetScreenReader => 0x0047
            case GetAnimation => 0x0048
            case SetAnimation => 0x0049
            case GetFontSmoothing => 0x004A
            case SetFontSmoothing => 0x004B
            case SetDragWidth => 0x004C
            case SetDragHeight => 0x004D
            case SetHandheld => 0x004E
            case GetLowPowerTimeout => 0x004F
            case GetPowerOffTimeout => 0x0050
            case SetLowPowerTimeout => 0x0051
            case SetPowerOffTimeout => 0x0052
            case GetLowPowerActive => 0x0053
            case GetPowerOffActive => 0x0054
            case SetLowPowerActive => 0x0055
            case SetPowerOffActive => 0x0056
            case SetCursors => 0x0057
            case SetIcons => 0x0058
            case GetDefaultInputLang => 0x0059
            case SetDefaultInputLang => 0x005A
            case SetLangToggle => 0x005B
            case GetWindowsExtension => 0x005C
            case SetMouseTrails => 0x005D
            case GetMouseTrails => 0x005E
            case SetScreenSaverRunningOrScreensaverRunning => 0x0061
            case GetFilterKeys => 0x0032
            case SetFilterKeys => 0x0033
            case GetToggleKeys => 0x0034
            case SetToggleKeys => 0x0035
            case GetMouseKeys => 0x0036
            case SetMouseKeys => 0x0037
            case GetShowSounds => 0x0038
            case SetShowSounds => 0x0039
            case GetStickyKeys => 0x003A
            case SetStickyKeys => 0x003B
            case GetAccessTimeout => 0x003C
            case SetAccessTimeout => 0x003D
            case GetSerialKeys => 0x003E
            case SetSerialKeys => 0x003F
            case GetSoundSentry => 0x0040
            case SetSoundSentry => 0x0041
            case GetSnapToDefButton => 0x005F
            case SetSnapToDefButton => 0x0060
            case GetMouseHoverWidth => 0x0062
            case SetMouseHoverWidth => 0x0063
            case GetMouseHoverHeight => 0x0064
            case SetMouseHoverHeight => 0x0065
            case GetMouseHoverTime => 0x0066
            case SetMouseHoverTime => 0x0067
            case GetWheelScrollLines => 0x0068
            case SetWheelScrollLines => 0x0069
            case GetMenuShowDelay => 0x006A
            case SetMenuShowDelay => 0x006B
            case GetWheelScrollChars => 0x006C
            case SetWheelScrollChars => 0x006D
            case GetShowImeUi => 0x006E
            case SetShowImeUi => 0x006F
            case GetMouseSpeed => 0x0070
            case SetMouseSpeed => 0x0071
            case GetScreenSaverRunning => 0x0072
            case GetDeskWallpaper => 0x0073
            case GetAudioDescription => 0x0074
            case SetAudioDescription => 0x0075
            case GetScreenSaveSecure => 0x0076
            case SetScreenSaveSecure => 0x0077
            case GetHungAppTimeout => 0x0078
            case SetHungAppTimeout => 0x0079
            case GetWaitToKillTimeout => 0x007A
            case SetWaitToKillTimeout => 0x007B
            case GetWaitToKillServiceTimeout => 0x007C
            case SetWaitToKillServiceTimeout => 0x007D
            case GetMouseDockThreshold => 0x007E
            case SetMouseDockThreshold => 0x007F
            case GetPenDockThreshold => 0x0080
            case SetPenDockThreshold => 0x0081
            case GetWinArranging => 0x0082
            case SetWinArranging => 0x0083
            case GetMouseDragOutThreshold => 0x0084
            case SetMouseDragOutThreshold => 0x0085
            case GetPenDragOutThreshold => 0x0086
            case SetPenDragOutThreshold => 0x0087
            case GetMouseSideMoveThreshold => 0x0088
            case SetMouseSideMoveThreshold => 0x0089
            case GetPenSideMoveThreshold => 0x008A
            case SetPenSideMoveThreshold => 0x008B
            case GetDragFromMaximize => 0x008C
            case SetDragFromMaximize => 0x008D
            case GetSnapSizing => 0x008E
            case SetSnapSizing => 0x008F
            case GetDockMoving => 0x0090
            case SetDockMoving => 0x0091
            case GetTouchPredictionParameters => 0x009C
            case SetTouchPredictionParameters => 0x009D
            case GetLogicalDpiOverride => 0x009E
            case SetLogicalDpiOverride => 0x009F
            case GetMouseCornerClipLength => 0x00A0
            case SetMouseCornerClipLength => 0x00A1
            case GetMenuRect => 0x00A2
            case SetMenuRect => 0x00A3
            case GetActiveWindowTracking => 0x1000
            case SetActiveWindowTracking => 0x1001
            case GetMenuAnimation => 0x1002
            case SetMenuAnimation => 0x1003
            case GetComboBoxAnimation => 0x1004
            case SetComboBoxAnimation => 0x1005
            case GetListBoxSmoothScrolling => 0x1006
            case SetListBoxSmoothScrolling => 0x1007
            case GetGradientCaptions => 0x1008
            case SetGradientCaptions => 0x1009
            case GetKeyboardCuesOrGetMenuUnderlines => 0x100A
            case SetKeyboardCuesOrSetMenuUnderlines => 0x100B
            case GetActiveWndTrkZOrder => 0x100C
            case SetActiveWndTrkZOrder => 0x100D
            case GetHotTracking => 0x100E
            case SetHotTracking => 0x100F
            case GetMenuFade => 0x1012
            case SetMenuFade => 0x1013
            case GetSelectionFade => 0x1014
            case SetSelectionFade => 0x1015
            case GetTooltipAnimation => 0x1016
            case SetTooltipAnimation => 0x1017
            case GetTooltipFade => 0x1018
            case SetTooltipFade => 0x1019
            case GetCursorShadow => 0x101A
            case SetCursorShadow => 0x101B
            case GetMouseSonar => 0x101C
            case SetMouseSonar => 0x101D
            case GetMouseClickLock => 0x101E
            case SetMouseClickLock => 0x101F
            case GetMouseVanish => 0x1020
            case SetMouseVanish => 0x1021
            case GetFlatMenu => 0x1022
            case SetFlatMenu => 0x1023
            case GetDropShadow => 0x1024
            case SetDropShadow => 0x1025
            case GetBlockSendInputResets => 0x1026
            case SetBlockSendInputResets => 0x1027
            case GetUiEffects => 0x103E
            case SetUiEffects => 0x103F
            case GetDisableOverlappedContent => 0x1040
            case SetDisableOverlappedContent => 0x1041
            case GetClientAreaAnimation => 0x1042
            case SetClientAreaAnimation => 0x1043
            case GetClearType => 0x1048
            case SetClearType => 0x1049
            case GetSpeechRecognition => 0x104A
            case SetSpeechRecognition => 0x104B
            case GetCaretBrowsing => 0x104C
            case SetCaretBrowsing => 0x104D
            case GetThreadLocalInputSettings => 0x104E
            case SetThreadLocalInputSettings => 0x104F
            case GetSystemLanguageBar => 0x1050
            case SetSystemLanguageBar => 0x1051
            case GetForegroundLockTimeout => 0x2000
            case SetForegroundLockTimeout => 0x2001
            case GetActiveWndTrkTimeout => 0x2002
            case SetActiveWndTrkTimeout => 0x2003
            case GetForegroundFlashCount => 0x2004
            case SetForegroundFlashCount => 0x2005
            case GetCaretWidth => 0x2006
            case SetCaretWidth => 0x2007
            case GetMouseClickLockTime => 0x2008
            case SetMouseClickLockTime => 0x2009
            case GetFontSmoothingType => 0x200A
            case SetFontSmoothingType => 0x200B
            case GetFontSmoothingContrast => 0x200C
            case SetFontSmoothingContrast => 0x200D
            case GetFocusBorderWidth => 0x200E
            case SetFocusBorderWidth => 0x200F
            case GetFocusBorderHeight => 0x2010
            case SetFocusBorderHeight => 0x2011
            case GetFontSmoothingOrientation => 0x2012
            case SetFontSmoothingOrientation => 0x2013
            case GetMinimumHitRadius => 0x2014
            case SetMinimumHitRadius => 0x2015
            case GetMessageDuration => 0x2016
            case SetMessageDuration => 0x2017
            case GetContactVisualization => 0x2018
            case SetContactVisualization => 0x2019
            case GetGestureVisualization => 0x201A
            case SetGestureVisualization => 0x201B
            case GetMouseWheelRouting => 0x201C
            case SetMouseWheelRouting => 0x201D
            case GetPenVisualization => 0x201E
            case SetPenVisualization => 0x201F
            case GetPenArbitrationType => 0x2020
            case SetPenArbitrationType => 0x2021
            case GetCaretTimeout => 0x2022
            case SetCaretTimeout => 0x2023
            case GetHandedness => 0x2024
            case SetHandedness => 0x2025
        }
    }
    public const static func num2e(num:UInt16):RgfEmSpiFlags{
        return match (num) {
            case 0x0001 => GetBeep
            case 0x0002 => SetBeep
            case 0x0003 => GetMouse
            case 0x0004 => SetMouse
            case 0x0005 => GetBorder
            case 0x0006 => SetBorder
            case 0x000A => GetKeyboardSpeed
            case 0x000B => SetKeyboardSpeed
            case 0x000C => LangDriver
            case 0x000D => IconHorizontalSpacing
            case 0x000E => GetScreenSaverTimeout
            case 0x000F => SetScreenSaverTimeout
            case 0x0010 => GetScreenSaveActive
            case 0x0011 => SetScreenSaveActive
            case 0x0012 => GetGridGranularity
            case 0x0013 => SetGridGranularity
            case 0x0014 => SetDeskWallpaper
            case 0x0015 => SetDeskPattern
            case 0x0016 => GetKeyboardDelay
            case 0x0017 => SetKeyboardDelay
            case 0x0018 => IconVerticalSpacing
            case 0x0019 => GetIconTitleWrap
            case 0x001A => SetIconTitleWrap
            case 0x001B => GetMenuDropAlignment
            case 0x001C => SetMenuDropAlignment
            case 0x001D => SetDoubleClickWidth
            case 0x001E => SetDoubleClickHeight
            case 0x001F => GetIconTitleLogFont
            case 0x0020 => SetDoubleClickTime
            case 0x0021 => SetMouseButtonSwap
            case 0x0022 => SetIconTitleLogFont
            case 0x0023 => GetFastTaskSwitch
            case 0x0024 => SetFastTaskSwitch
            case 0x0025 => SetDragFullWindows
            case 0x0026 => GetDragFullWindows
            case 0x0029 => GetNonClientMetrics
            case 0x002A => SetNonClientMetrics
            case 0x002B => GetMinimizedMetrics
            case 0x002C => SetMinimizedMetrics
            case 0x002D => GetIconMetrics
            case 0x002E => SetIconMetrics
            case 0x002F => SetWorkArea
            case 0x0030 => GetWorkArea
            case 0x0031 => SetPenWindows
            case 0x0042 => GetHighContrast
            case 0x0043 => SetHighContrast
            case 0x0044 => GetKeyboardPref
            case 0x0045 => SetKeyboardPref
            case 0x0046 => GetScreenReader
            case 0x0047 => SetScreenReader
            case 0x0048 => GetAnimation
            case 0x0049 => SetAnimation
            case 0x004A => GetFontSmoothing
            case 0x004B => SetFontSmoothing
            case 0x004C => SetDragWidth
            case 0x004D => SetDragHeight
            case 0x004E => SetHandheld
            case 0x004F => GetLowPowerTimeout
            case 0x0050 => GetPowerOffTimeout
            case 0x0051 => SetLowPowerTimeout
            case 0x0052 => SetPowerOffTimeout
            case 0x0053 => GetLowPowerActive
            case 0x0054 => GetPowerOffActive
            case 0x0055 => SetLowPowerActive
            case 0x0056 => SetPowerOffActive
            case 0x0057 => SetCursors
            case 0x0058 => SetIcons
            case 0x0059 => GetDefaultInputLang
            case 0x005A => SetDefaultInputLang
            case 0x005B => SetLangToggle
            case 0x005C => GetWindowsExtension
            case 0x005D => SetMouseTrails
            case 0x005E => GetMouseTrails
            case 0x0061 => SetScreenSaverRunningOrScreensaverRunning
            case 0x0032 => GetFilterKeys
            case 0x0033 => SetFilterKeys
            case 0x0034 => GetToggleKeys
            case 0x0035 => SetToggleKeys
            case 0x0036 => GetMouseKeys
            case 0x0037 => SetMouseKeys
            case 0x0038 => GetShowSounds
            case 0x0039 => SetShowSounds
            case 0x003A => GetStickyKeys
            case 0x003B => SetStickyKeys
            case 0x003C => GetAccessTimeout
            case 0x003D => SetAccessTimeout
            case 0x003E => GetSerialKeys
            case 0x003F => SetSerialKeys
            case 0x0040 => GetSoundSentry
            case 0x0041 => SetSoundSentry
            case 0x005F => GetSnapToDefButton
            case 0x0060 => SetSnapToDefButton
            case 0x0062 => GetMouseHoverWidth
            case 0x0063 => SetMouseHoverWidth
            case 0x0064 => GetMouseHoverHeight
            case 0x0065 => SetMouseHoverHeight
            case 0x0066 => GetMouseHoverTime
            case 0x0067 => SetMouseHoverTime
            case 0x0068 => GetWheelScrollLines
            case 0x0069 => SetWheelScrollLines
            case 0x006A => GetMenuShowDelay
            case 0x006B => SetMenuShowDelay
            case 0x006C => GetWheelScrollChars
            case 0x006D => SetWheelScrollChars
            case 0x006E => GetShowImeUi
            case 0x006F => SetShowImeUi
            case 0x0070 => GetMouseSpeed
            case 0x0071 => SetMouseSpeed
            case 0x0072 => GetScreenSaverRunning
            case 0x0073 => GetDeskWallpaper
            case 0x0074 => GetAudioDescription
            case 0x0075 => SetAudioDescription
            case 0x0076 => GetScreenSaveSecure
            case 0x0077 => SetScreenSaveSecure
            case 0x0078 => GetHungAppTimeout
            case 0x0079 => SetHungAppTimeout
            case 0x007A => GetWaitToKillTimeout
            case 0x007B => SetWaitToKillTimeout
            case 0x007C => GetWaitToKillServiceTimeout
            case 0x007D => SetWaitToKillServiceTimeout
            case 0x007E => GetMouseDockThreshold
            case 0x007F => SetMouseDockThreshold
            case 0x0080 => GetPenDockThreshold
            case 0x0081 => SetPenDockThreshold
            case 0x0082 => GetWinArranging
            case 0x0083 => SetWinArranging
            case 0x0084 => GetMouseDragOutThreshold
            case 0x0085 => SetMouseDragOutThreshold
            case 0x0086 => GetPenDragOutThreshold
            case 0x0087 => SetPenDragOutThreshold
            case 0x0088 => GetMouseSideMoveThreshold
            case 0x0089 => SetMouseSideMoveThreshold
            case 0x008A => GetPenSideMoveThreshold
            case 0x008B => SetPenSideMoveThreshold
            case 0x008C => GetDragFromMaximize
            case 0x008D => SetDragFromMaximize
            case 0x008E => GetSnapSizing
            case 0x008F => SetSnapSizing
            case 0x0090 => GetDockMoving
            case 0x0091 => SetDockMoving
            case 0x009C => GetTouchPredictionParameters
            case 0x009D => SetTouchPredictionParameters
            case 0x009E => GetLogicalDpiOverride
            case 0x009F => SetLogicalDpiOverride
            case 0x00A0 => GetMouseCornerClipLength
            case 0x00A1 => SetMouseCornerClipLength
            case 0x00A2 => GetMenuRect
            case 0x00A3 => SetMenuRect
            case 0x1000 => GetActiveWindowTracking
            case 0x1001 => SetActiveWindowTracking
            case 0x1002 => GetMenuAnimation
            case 0x1003 => SetMenuAnimation
            case 0x1004 => GetComboBoxAnimation
            case 0x1005 => SetComboBoxAnimation
            case 0x1006 => GetListBoxSmoothScrolling
            case 0x1007 => SetListBoxSmoothScrolling
            case 0x1008 => GetGradientCaptions
            case 0x1009 => SetGradientCaptions
            case 0x100A => GetKeyboardCuesOrGetMenuUnderlines
            case 0x100B => SetKeyboardCuesOrSetMenuUnderlines
            case 0x100C => GetActiveWndTrkZOrder
            case 0x100D => SetActiveWndTrkZOrder
            case 0x100E => GetHotTracking
            case 0x100F => SetHotTracking
            case 0x1012 => GetMenuFade
            case 0x1013 => SetMenuFade
            case 0x1014 => GetSelectionFade
            case 0x1015 => SetSelectionFade
            case 0x1016 => GetTooltipAnimation
            case 0x1017 => SetTooltipAnimation
            case 0x1018 => GetTooltipFade
            case 0x1019 => SetTooltipFade
            case 0x101A => GetCursorShadow
            case 0x101B => SetCursorShadow
            case 0x101C => GetMouseSonar
            case 0x101D => SetMouseSonar
            case 0x101E => GetMouseClickLock
            case 0x101F => SetMouseClickLock
            case 0x1020 => GetMouseVanish
            case 0x1021 => SetMouseVanish
            case 0x1022 => GetFlatMenu
            case 0x1023 => SetFlatMenu
            case 0x1024 => GetDropShadow
            case 0x1025 => SetDropShadow
            case 0x1026 => GetBlockSendInputResets
            case 0x1027 => SetBlockSendInputResets
            case 0x103E => GetUiEffects
            case 0x103F => SetUiEffects
            case 0x1040 => GetDisableOverlappedContent
            case 0x1041 => SetDisableOverlappedContent
            case 0x1042 => GetClientAreaAnimation
            case 0x1043 => SetClientAreaAnimation
            case 0x1048 => GetClearType
            case 0x1049 => SetClearType
            case 0x104A => GetSpeechRecognition
            case 0x104B => SetSpeechRecognition
            case 0x104C => GetCaretBrowsing
            case 0x104D => SetCaretBrowsing
            case 0x104E => GetThreadLocalInputSettings
            case 0x104F => SetThreadLocalInputSettings
            case 0x1050 => GetSystemLanguageBar
            case 0x1051 => SetSystemLanguageBar
            case 0x2000 => GetForegroundLockTimeout
            case 0x2001 => SetForegroundLockTimeout
            case 0x2002 => GetActiveWndTrkTimeout
            case 0x2003 => SetActiveWndTrkTimeout
            case 0x2004 => GetForegroundFlashCount
            case 0x2005 => SetForegroundFlashCount
            case 0x2006 => GetCaretWidth
            case 0x2007 => SetCaretWidth
            case 0x2008 => GetMouseClickLockTime
            case 0x2009 => SetMouseClickLockTime
            case 0x200A => GetFontSmoothingType
            case 0x200B => SetFontSmoothingType
            case 0x200C => GetFontSmoothingContrast
            case 0x200D => SetFontSmoothingContrast
            case 0x200E => GetFocusBorderWidth
            case 0x200F => SetFocusBorderWidth
            case 0x2010 => GetFocusBorderHeight
            case 0x2011 => SetFocusBorderHeight
            case 0x2012 => GetFontSmoothingOrientation
            case 0x2013 => SetFontSmoothingOrientation
            case 0x2014 => GetMinimumHitRadius
            case 0x2015 => SetMinimumHitRadius
            case 0x2016 => GetMessageDuration
            case 0x2017 => SetMessageDuration
            case 0x2018 => GetContactVisualization
            case 0x2019 => SetContactVisualization
            case 0x201A => GetGestureVisualization
            case 0x201B => SetGestureVisualization
            case 0x201C => GetMouseWheelRouting
            case 0x201D => SetMouseWheelRouting
            case 0x201E => GetPenVisualization
            case 0x201F => SetPenVisualization
            case 0x2020 => GetPenArbitrationType
            case 0x2021 => SetPenArbitrationType
            case 0x2022 => GetCaretTimeout
            case 0x2023 => SetCaretTimeout
            case 0x2024 => GetHandedness
            case 0x2025 => SetHandedness
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmSpiFlags):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmSpiFlags):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvSettingChange <: RgfEvCore{
    // 要检索或设置的系统范围参数
    public let flags:RgfEmSpiFlags
    public let section:String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x001A /*WM_SETTINGCHANGE*/,wParam,lParam)
        let strPtr:LPWSTR = LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        section = rgfWcharStrToCharStr(strPtr).toString()
        flags = RgfEmSpiFlags.num2e(rgfUtilRedefBit(wParam))
    }
}
public open class RgfEvDevModeChange <: RgfEvCore{
    // 指定设备名称的字符串
    public let deviceName:String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x001B /*WM_DEVMODECHANGE*/,wParam,lParam)
        let strPtr:LPWSTR = LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        deviceName = rgfWcharStrToCharStr(strPtr).toString()
    }
}
public open class RgfEvActivateApp <: RgfEvCore{
    // 指示窗口是激活还是停用。 如果正在激活窗口，则此参数为 TRUE ;如果正在停用窗口，则为 FALSE 。
    public let active:Bool
    // 线程标识符。 如果 wParam 参数为 TRUE， 则 lParam 是拥有正在停用的窗口的线程的标识符。 如果 wParam 为 FALSE， 则 lParam 是拥有正在激活的窗口的线程的标识符。
    public let threadID:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x001C /*WM_ACTIVATEAPP*/,wParam,lParam)
        active = wParam != 0
        threadID = UInt32(lParam)
    }
}
public enum RgfEmHitTest{
    | Border //在没有大小调整边框的窗口边框中
    | Bottom //在可调整大小的窗口的下水平边框中（用户可以单击鼠标以垂直调整窗口大小）
    | BottomLeft //在可调整大小的窗口的边框左下角（用户可以单击鼠标以对角线调整窗口大小）
    | BottomRight //在可调整大小的窗口的边框右下角（用户可以单击鼠标以对角线调整窗口大小）
    | Caption //在标题栏中
    | Client //在工作区中
    | Close //在“关闭”按钮中
    | Error //在屏幕背景上或窗口之间的分割线上（与 NowHere 相同，只是 DefWindowProc 函数会生成系统蜂鸣音以指示错误）
    | Growbox //在大小框中（与 SIZE 相同）
    | Help //在“帮助”按钮中
    | HScroll //在水平滚动条中
    | Left //在可调整大小的窗口的左边框中（用户可以单击鼠标以水平调整窗口大小）
    | Menu //在菜单中
    | MaxButton //在“最大化”按钮中
    | MinButton //在“最小化”按钮中
    | NowHere //在屏幕背景上，或在窗口之间的分隔线上
    | Right //在可调整大小的窗口的右左边框中（用户可以单击鼠标以水平调整窗口大小）
    | SysMenu // 在窗口菜单或子窗口的关闭按钮中
    | Top //在窗口的上水平边框中
    | TopLeft //在窗口边框的左上角
    | TopRight //在窗口边框的右上角
    | Transparent //在同一线程当前由另一个窗口覆盖的窗口中（消息将发送到同一线程中的基础窗口，直到其中一个窗口返回不是 HTTRANSPARENT 的代码）
    | VScroll //在垂直滚动条中
    public const static func e2Num(tk:RgfEmHitTest):Int8{
        return match (tk) {
            case Border => 18i8
            case Bottom => 15i8
            case BottomLeft => 16i8
            case BottomRight => 17i8
            case Caption => 2i8
            case Client => 1i8
            case Close => 20i8
            case Error => -2i8
            case Growbox => 4i8
            case Help => 21i8
            case HScroll => 6i8
            case Left => 10i8
            case Menu => 5i8
            case MaxButton => 9i8
            case MinButton => 8i8
            case NowHere => 0i8
            case Right => 11i8
            case SysMenu => 3i8
            case Top => 12i8
            case TopLeft => 13i8
            case TopRight => 14i8
            case Transparent => -1i8
            case VScroll => 7i8
        }
    }
    public const static func num2e(num:Int8):RgfEmHitTest{
        return match (num) {
            case 18i8 => Border
            case 15i8 => Bottom
            case 16i8 => BottomLeft
            case 17i8 => BottomRight
            case 2i8 => Caption
            case 1i8 => Client
            case 20i8 => Close
            case -2i8 => Error
            case 4i8 => Growbox
            case 21i8 => Help
            case 6i8 => HScroll
            case 10i8 => Left
            case 5i8 => Menu
            case 9i8 => MaxButton
            case 8i8 => MinButton
            case 11i8 => Right
            case 3i8 => SysMenu
            case 12i8 => Top
            case 13i8 => TopLeft
            case 14i8 => TopRight
            case -1i8 => Transparent
            case 7i8 => VScroll
            case _ => NowHere
        }
    }
    public operator func ==(right:RgfEmHitTest):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmHitTest):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public enum RgfEmMouseActivate{
    | Activate //激活窗口，并且不丢弃鼠标消息。
    | ActivateAndEat //激活窗口，并丢弃鼠标消息。
    | NoActivate //不激活窗口，并且不丢弃鼠标消息。
    | NoActivateAndEat //不激活窗口，但丢弃鼠标消息。
    public const static func e2Num(tk:RgfEmMouseActivate):UInt8{
        return match (tk) {
            case Activate => 1u8
            case ActivateAndEat => 2u8
            case NoActivate => 3u8
            case NoActivateAndEat => 4u8
        }
    }
    public const static func num2e(num:UInt8):RgfEmMouseActivate{
        return match (num) {
            case 1u8 => Activate
            case 2u8 => ActivateAndEat
            case 3u8 => NoActivate
            case _ => NoActivateAndEat
        }
    }
    public operator func ==(right:RgfEmMouseActivate):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMouseActivate):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvSetCursor <: RgfEvCore{
    // 包含光标的窗口的句柄
    public let hwnd:RgfHwnd
    // 光标位置的命中测试结果
    public let hitTest:RgfEmHitTest
    // 触发此事件的鼠标窗口消息
    public let msMessage:Int32
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0020 /*WM_SETCURSOR*/,wParam,lParam)
        hwnd = UIntNative(wParam)
        hitTest = RgfEmHitTest.num2e(rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam))))
        msMessage = rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam)))
    }
}
public open class RgfEvMouseActivate <: RgfEvCore{
    // 包含光标的窗口的句柄
    public let parentHwnd:RgfHwnd
    // 光标位置的命中测试结果
    public let hitTest:RgfEmHitTest
    // 触发此事件的鼠标窗口消息
    public let msMessage:Int32
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0020 /*WM_SETCURSOR*/,wParam,lParam)
        parentHwnd = UIntNative(wParam)
        hitTest = RgfEmHitTest.num2e(rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam))))
        msMessage = rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam)))
    }
}
public open class RgfEvGetMinMaxInfo <: RgfEvCore{
    public var ptReserved:RgfPoint;
    public var ptMaxSize:RgfPoint;
    public var ptMaxPosition:RgfPoint;
    public var ptMinTrackSize:RgfPoint;
    public var ptMaxTrackSize:RgfPoint;

    internal let ptr:CPointer<MINMAXINFO>;
    internal var Obj:MINMAXINFO;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0024 /*WM_GETMINMAXINFO*/,wParam,lParam)
        ptr = CPointer<MINMAXINFO>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }
        ptReserved = RgfPoint.toClass(Obj.ptReserved)
        ptMaxSize = RgfPoint.toClass(Obj.ptMaxSize)
        ptMaxPosition = RgfPoint.toClass(Obj.ptMaxPosition)
        ptMinTrackSize = RgfPoint.toClass(Obj.ptMinTrackSize)
        ptMaxTrackSize = RgfPoint.toClass(Obj.ptMaxTrackSize)
    }
    public func postProcess(){
        Obj.ptReserved = ptReserved.toStruct()
        Obj.ptMaxSize = ptMaxSize.toStruct()
        Obj.ptMaxPosition = ptMaxPosition.toStruct()
        Obj.ptMinTrackSize = ptMinTrackSize.toStruct()
        Obj.ptMaxTrackSize = ptMaxTrackSize.toStruct()
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvNextDlgCtl <: RgfEvCore{
    // 接收焦点的控件关联的句柄
    public let hwnd:?RgfHwnd
    // 允许Tab切换的下一个或上一个控件是否接收焦点
    public let next:?Bool
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0028 /*WM_NEXTDLGCTL*/,wParam,lParam)
        if(LOWORD(rgfUtilRedefBit(lParam)) != 0){
            hwnd = UIntNative(wParam)
            next = None
        }else{
            hwnd = None
            next = wParam != 0
        }
    }
}
public open class RgfEvDrawItem <: RgfEvCore{
    public let id:UInt64;
    public var ctlType:UInt32;
    public var ctlID:UInt32;
    public var itemID:UInt32;
    public var itemAction:UInt32;
    public var itemState:UInt32;
    public let hwndItem:RgfHwnd ;
    public let hDC:RgfHdc;
    public var rcItem:RgfRect = RgfRect();
    public var itemData:UInt64;

    internal let ptr:CPointer<DRAWITEMSTRUCT>;
    internal var Obj:DRAWITEMSTRUCT;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x002B /*WM_DRAWITEM*/,wParam,lParam)
        ptr = CPointer<DRAWITEMSTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        id = wParam

        ctlType = Obj.CtlType
        ctlID = Obj.CtlID
        itemID = Obj.itemID
        itemAction = Obj.itemAction
        itemState = Obj.itemState
        hwndItem = Obj.hwndItem.toUIntNative()
        hDC = Obj.hDC.toUIntNative()
        rcItem = RgfRect.toClass(Obj.rcItem)
        itemData = Obj.itemData
    }
    public func postProcess(){
        Obj.CtlType = ctlType
        Obj.CtlID = ctlID
        Obj.itemID = itemID
        Obj.itemAction = itemAction
        Obj.itemState = itemState
        //Obj.hwndItem = rgfUtilRgfHwndToHwnd(hwndItem)
        //Obj.hDC = rgfUtilRgfHdcToHdc(hDC)
        Obj.rcItem = rcItem.toStruct()
        Obj.itemData = itemData
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvMeasureItem <: RgfEvCore{
    public let id:UInt64;
    public var ctlType:UInt32;
    public var ctlID:UInt32;
    public var itemID:UInt32;
    public var itemWidth:UInt32;
    public var itemHeight:UInt32;
    public var itemData:UInt64 = 0;

    internal let ptr:CPointer<MEASUREITEMSTRUCT>;
    internal var Obj:MEASUREITEMSTRUCT;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x002C /*WM_MEASUREITEM*/,wParam,lParam)
        ptr = CPointer<MEASUREITEMSTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        id = wParam

        ctlType = Obj.CtlType
        ctlID = Obj.CtlID
        itemID = Obj.itemID
        itemWidth = Obj.itemWidth
        itemHeight = Obj.itemHeight
        itemData = Obj.itemData
    }
    public func postProcess(){
        Obj.CtlType = ctlType
        Obj.CtlID = ctlID
        Obj.itemID = itemID
        Obj.itemWidth = itemWidth
        Obj.itemHeight = itemHeight
        Obj.itemData = itemData
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvDeleteItem <: RgfEvCore{
    public let id:UInt64;
    public var ctlType:UInt32;
    public var ctlID:UInt32;
    public var itemID:UInt32;
    public let hwndItem:RgfHwnd;
    public var itemData:UInt64;

    internal let ptr:CPointer<DELETEITEMSTRUCT>;
    internal var Obj:DELETEITEMSTRUCT;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x002D /*WM_DELETEITEM*/,wParam,lParam)
        ptr = CPointer<DELETEITEMSTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        id = wParam

        ctlType = Obj.CtlType
        ctlID = Obj.CtlID
        itemID = Obj.itemID
        hwndItem = Obj.hwndItem.toUIntNative()
        itemData = Obj.itemData
    }
    public func postProcess(){
        Obj.CtlType = ctlType
        Obj.CtlID = ctlID
        Obj.itemID = itemID
        //Obj.hwndItem = rgfUtilRgfHwndToHwnd(hwndItem)
        //Obj.hDC = rgfUtilRgfHdcToHdc(hDC)
        Obj.itemData = itemData
        unsafe{ ptr.write(Obj) }
    }
}
public enum RgfEmKey {
    | Unknow
    | LButton
    | RButton
    | Cancel
    | MButton
    | XButton1
    | XButton2
    | Back
    | Tab
    | Clear
    | Return
    | Shift
    | Control
    | Menu
    | Pause
    | Capital
    | KanaOrHangeulOrHangul
    | ImeOn
    | Junja
    | Final
    | HanjaOrKanji
    | ImeOff
    | Escape
    | Convert
    | NonConvert
    | Accept
    | ModeChange
    | Space
    | Prior
    | Next
    | End
    | Home
    | Left
    | Up
    | Right
    | Down
    | Select
    | Print
    | Execute
    | Snapshot
    | Insert
    | Delete
    | Help
    | LWin
    | RWin
    | Apps
    | Sleep
    | Numpad0
    | Numpad1
    | Numpad2
    | Numpad3
    | Numpad4
    | Numpad5
    | Numpad6
    | Numpad7
    | Numpad8
    | Numpad9
    | Multiply
    | Add
    | Separator
    | Subtract
    | Decimal
    | Divide
    | F1
    | F2
    | F3
    | F4
    | F5
    | F6
    | F7
    | F8
    | F9
    | F10
    | F11
    | F12
    | F13
    | F14
    | F15
    | F16
    | F17
    | F18
    | F19
    | F20
    | F21
    | F22
    | F23
    | F24
    | NavigationView
    | NavigationMenu
    | NavigationUp
    | NavigationDown
    | NavigationLeft
    | NavigationRight
    | NavigationAccept
    | NavigationCancel
    | Numlock
    | Scroll
    | OemNecEqualOrOemFjJisho
    | OemFjMasshou
    | OemFjTouroku
    | OemFjLoya
    | OemFjRoya
    | LShift
    | RShift
    | LControl
    | RControl
    | LMenu
    | RMenu
    | BrowserBack
    | BrowserForward
    | BrowserRefresh
    | BrowserStop
    | BrowserSearch
    | BrowserFavorites
    | BrowserHome
    | VolumeMute
    | VolumeDown
    | VolumeUp
    | MediaNextTrack
    | MediaPrevTrack
    | MediaStop
    | MediaPlayPause
    | LaunchMail
    | LaunchMediaSelect
    | LaunchApp1
    | LaunchApp2
    | Oem1
    | OemPlus
    | OemComma
    | OemMinus
    | OemPeriod
    | Oem2
    | Oem3
    | GamepadA
    | GamepadB
    | GamepadX
    | GamepadY
    | GamepadRightShoulder
    | GamepadLeftShoulder
    | GamepadLeftTrigger
    | GamepadRightTrigger
    | GamepadDpadUp
    | GamepadDpadDown
    | GamepadDpadLeft
    | GamepadDpadRight
    | GamepadMenu
    | GamepadView
    | GamepadLeftThumbstickButton
    | GamepadRightThumbstickButton
    | GamepadLeftThumbstickUp
    | GamepadLeftThumbstickDown
    | GamepadLeftThumbstickRight
    | GamepadLeftThumbstickLeft
    | GamepadRightThumbstickUp
    | GamepadRightThumbstickDown
    | GamepadRightThumbstickRight
    | GamepadRightThumbstickLeft
    | Oem4
    | Oem5
    | Oem6
    | Oem7
    | Oem8
    | OemAx
    | Oem102
    | IcoHelp
    | Ico00
    | ProcessKey
    | IcoClear
    | Packet
    | OemReset
    | OemJump
    | OemPa1
    | OemPa2
    | OemPa3
    | OemWsctrl
    | OemCusel
    | OemAttn
    | OemFinish
    | OemCopy
    | OemAuto
    | OemEnlw
    | OemBacktab
    | Attn
    | Crsel
    | Exsel
    | Ereof
    | Play
    | Zoom
    | Noname
    | Pa1
    | OemClear
    public const static func e2Num(tk:RgfEmKey):UInt8{
        return match (tk) {
            case Unknow => 0x00
            case LButton => 0x01
            case RButton => 0x02
            case Cancel => 0x03
            case MButton => 0x04
            case XButton1 => 0x05
            case XButton2 => 0x06
            case Back => 0x08
            case Tab => 0x09
            case Clear => 0x0C
            case Return => 0x0D
            case Shift => 0x10
            case Control => 0x11
            case Menu => 0x12
            case Pause => 0x13
            case Capital => 0x14
            case KanaOrHangeulOrHangul => 0x15
            case ImeOn => 0x16
            case Junja => 0x17
            case Final => 0x18
            case HanjaOrKanji => 0x19
            case ImeOff => 0x1A
            case Escape => 0x1B
            case Convert => 0x1C
            case NonConvert => 0x1D
            case Accept => 0x1E
            case ModeChange => 0x1F
            case Space => 0x20
            case Prior => 0x21
            case Next => 0x22
            case End => 0x23
            case Home => 0x24
            case Left => 0x25
            case Up => 0x26
            case Right => 0x27
            case Down => 0x28
            case Select => 0x29
            case Print => 0x2A
            case Execute => 0x2B
            case Snapshot => 0x2C
            case Insert => 0x2D
            case Delete => 0x2E
            case Help => 0x2F
            case LWin => 0x5B
            case RWin => 0x5C
            case Apps => 0x5D
            case Sleep => 0x5F
            case Numpad0 => 0x60
            case Numpad1 => 0x61
            case Numpad2 => 0x62
            case Numpad3 => 0x63
            case Numpad4 => 0x64
            case Numpad5 => 0x65
            case Numpad6 => 0x66
            case Numpad7 => 0x67
            case Numpad8 => 0x68
            case Numpad9 => 0x69
            case Multiply => 0x6A
            case Add => 0x6B
            case Separator => 0x6C
            case Subtract => 0x6D
            case Decimal => 0x6E
            case Divide => 0x6F
            case F1 => 0x70
            case F2 => 0x71
            case F3 => 0x72
            case F4 => 0x73
            case F5 => 0x74
            case F6 => 0x75
            case F7 => 0x76
            case F8 => 0x77
            case F9 => 0x78
            case F10 => 0x79
            case F11 => 0x7A
            case F12 => 0x7B
            case F13 => 0x7C
            case F14 => 0x7D
            case F15 => 0x7E
            case F16 => 0x7F
            case F17 => 0x80
            case F18 => 0x81
            case F19 => 0x82
            case F20 => 0x83
            case F21 => 0x84
            case F22 => 0x85
            case F23 => 0x86
            case F24 => 0x87
            case NavigationView => 0x88
            case NavigationMenu => 0x89
            case NavigationUp => 0x8A
            case NavigationDown => 0x8B
            case NavigationLeft => 0x8C
            case NavigationRight => 0x8D
            case NavigationAccept => 0x8E
            case NavigationCancel => 0x8F
            case Numlock => 0x90
            case Scroll => 0x91
            case OemNecEqualOrOemFjJisho => 0x92
            case OemFjMasshou => 0x93
            case OemFjTouroku => 0x94
            case OemFjLoya => 0x95
            case OemFjRoya => 0x96
            case LShift => 0xA0
            case RShift => 0xA1
            case LControl => 0xA2
            case RControl => 0xA3
            case LMenu => 0xA4
            case RMenu => 0xA5
            case BrowserBack => 0xA6
            case BrowserForward => 0xA7
            case BrowserRefresh => 0xA8
            case BrowserStop => 0xA9
            case BrowserSearch => 0xAA
            case BrowserFavorites => 0xAB
            case BrowserHome => 0xAC
            case VolumeMute => 0xAD
            case VolumeDown => 0xAE
            case VolumeUp => 0xAF
            case MediaNextTrack => 0xB0
            case MediaPrevTrack => 0xB1
            case MediaStop => 0xB2
            case MediaPlayPause => 0xB3
            case LaunchMail => 0xB4
            case LaunchMediaSelect => 0xB5
            case LaunchApp1 => 0xB6
            case LaunchApp2 => 0xB7
            case Oem1 => 0xBA
            case OemPlus => 0xBB
            case OemComma => 0xBC
            case OemMinus => 0xBD
            case OemPeriod => 0xBE
            case Oem2 => 0xBF
            case Oem3 => 0xC0
            case GamepadA => 0xC3
            case GamepadB => 0xC4
            case GamepadX => 0xC5
            case GamepadY => 0xC6
            case GamepadRightShoulder => 0xC7
            case GamepadLeftShoulder => 0xC8
            case GamepadLeftTrigger => 0xC9
            case GamepadRightTrigger => 0xCA
            case GamepadDpadUp => 0xCB
            case GamepadDpadDown => 0xCC
            case GamepadDpadLeft => 0xCD
            case GamepadDpadRight => 0xCE
            case GamepadMenu => 0xCF
            case GamepadView => 0xD0
            case GamepadLeftThumbstickButton => 0xD1
            case GamepadRightThumbstickButton => 0xD2
            case GamepadLeftThumbstickUp => 0xD3
            case GamepadLeftThumbstickDown => 0xD4
            case GamepadLeftThumbstickRight => 0xD5
            case GamepadLeftThumbstickLeft => 0xD6
            case GamepadRightThumbstickUp => 0xD7
            case GamepadRightThumbstickDown => 0xD8
            case GamepadRightThumbstickRight => 0xD9
            case GamepadRightThumbstickLeft => 0xDA
            case Oem4 => 0xDB
            case Oem5 => 0xDC
            case Oem6 => 0xDD
            case Oem7 => 0xDE
            case Oem8 => 0xDF
            case OemAx => 0xE1
            case Oem102 => 0xE2
            case IcoHelp => 0xE3
            case Ico00 => 0xE4
            case ProcessKey => 0xE5
            case IcoClear => 0xE6
            case Packet => 0xE7
            case OemReset => 0xE9
            case OemJump => 0xEA
            case OemPa1 => 0xEB
            case OemPa2 => 0xEC
            case OemPa3 => 0xED
            case OemWsctrl => 0xEE
            case OemCusel => 0xEF
            case OemAttn => 0xF0
            case OemFinish => 0xF1
            case OemCopy => 0xF2
            case OemAuto => 0xF3
            case OemEnlw => 0xF4
            case OemBacktab => 0xF5
            case Attn => 0xF6
            case Crsel => 0xF7
            case Exsel => 0xF8
            case Ereof => 0xF9
            case Play => 0xFA
            case Zoom => 0xFB
            case Noname => 0xFC
            case Pa1 => 0xFD
            case OemClear => 0xFE
        }
    }
    public const static func num2e(num:UInt8):RgfEmKey{
        return match (num) {
            case 0x01 => LButton
            case 0x02 => RButton
            case 0x03 => Cancel
            case 0x04 => MButton
            case 0x05 => XButton1
            case 0x06 => XButton2
            case 0x08 => Back
            case 0x09 => Tab
            case 0x0C => Clear
            case 0x0D => Return
            case 0x10 => Shift
            case 0x11 => Control
            case 0x12 => Menu
            case 0x13 => Pause
            case 0x14 => Capital
            case 0x15 => KanaOrHangeulOrHangul
            case 0x16 => ImeOn
            case 0x17 => Junja
            case 0x18 => Final
            case 0x19 => HanjaOrKanji
            case 0x1A => ImeOff
            case 0x1B => Escape
            case 0x1C => Convert
            case 0x1D => NonConvert
            case 0x1E => Accept
            case 0x1F => ModeChange
            case 0x20 => Space
            case 0x21 => Prior
            case 0x22 => Next
            case 0x23 => End
            case 0x24 => Home
            case 0x25 => Left
            case 0x26 => Up
            case 0x27 => Right
            case 0x28 => Down
            case 0x29 => Select
            case 0x2A => Print
            case 0x2B => Execute
            case 0x2C => Snapshot
            case 0x2D => Insert
            case 0x2E => Delete
            case 0x2F => Help
            case 0x5B => LWin
            case 0x5C => RWin
            case 0x5D => Apps
            case 0x5F => Sleep
            case 0x60 => Numpad0
            case 0x61 => Numpad1
            case 0x62 => Numpad2
            case 0x63 => Numpad3
            case 0x64 => Numpad4
            case 0x65 => Numpad5
            case 0x66 => Numpad6
            case 0x67 => Numpad7
            case 0x68 => Numpad8
            case 0x69 => Numpad9
            case 0x6A => Multiply
            case 0x6B => Add
            case 0x6C => Separator
            case 0x6D => Subtract
            case 0x6E => Decimal
            case 0x6F => Divide
            case 0x70 => F1
            case 0x71 => F2
            case 0x72 => F3
            case 0x73 => F4
            case 0x74 => F5
            case 0x75 => F6
            case 0x76 => F7
            case 0x77 => F8
            case 0x78 => F9
            case 0x79 => F10
            case 0x7A => F11
            case 0x7B => F12
            case 0x7C => F13
            case 0x7D => F14
            case 0x7E => F15
            case 0x7F => F16
            case 0x80 => F17
            case 0x81 => F18
            case 0x82 => F19
            case 0x83 => F20
            case 0x84 => F21
            case 0x85 => F22
            case 0x86 => F23
            case 0x87 => F24
            case 0x88 => NavigationView
            case 0x89 => NavigationMenu
            case 0x8A => NavigationUp
            case 0x8B => NavigationDown
            case 0x8C => NavigationLeft
            case 0x8D => NavigationRight
            case 0x8E => NavigationAccept
            case 0x8F => NavigationCancel
            case 0x90 => Numlock
            case 0x91 => Scroll
            case 0x92 => OemNecEqualOrOemFjJisho
            case 0x93 => OemFjMasshou
            case 0x94 => OemFjTouroku
            case 0x95 => OemFjLoya
            case 0x96 => OemFjRoya
            case 0xA0 => LShift
            case 0xA1 => RShift
            case 0xA2 => LControl
            case 0xA3 => RControl
            case 0xA4 => LMenu
            case 0xA5 => RMenu
            case 0xA6 => BrowserBack
            case 0xA7 => BrowserForward
            case 0xA8 => BrowserRefresh
            case 0xA9 => BrowserStop
            case 0xAA => BrowserSearch
            case 0xAB => BrowserFavorites
            case 0xAC => BrowserHome
            case 0xAD => VolumeMute
            case 0xAE => VolumeDown
            case 0xAF => VolumeUp
            case 0xB0 => MediaNextTrack
            case 0xB1 => MediaPrevTrack
            case 0xB2 => MediaStop
            case 0xB3 => MediaPlayPause
            case 0xB4 => LaunchMail
            case 0xB5 => LaunchMediaSelect
            case 0xB6 => LaunchApp1
            case 0xB7 => LaunchApp2
            case 0xBA => Oem1
            case 0xBB => OemPlus
            case 0xBC => OemComma
            case 0xBD => OemMinus
            case 0xBE => OemPeriod
            case 0xBF => Oem2
            case 0xC0 => Oem3
            case 0xC3 => GamepadA
            case 0xC4 => GamepadB
            case 0xC5 => GamepadX
            case 0xC6 => GamepadY
            case 0xC7 => GamepadRightShoulder
            case 0xC8 => GamepadLeftShoulder
            case 0xC9 => GamepadLeftTrigger
            case 0xCA => GamepadRightTrigger
            case 0xCB => GamepadDpadUp
            case 0xCC => GamepadDpadDown
            case 0xCD => GamepadDpadLeft
            case 0xCE => GamepadDpadRight
            case 0xCF => GamepadMenu
            case 0xD0 => GamepadView
            case 0xD1 => GamepadLeftThumbstickButton
            case 0xD2 => GamepadRightThumbstickButton
            case 0xD3 => GamepadLeftThumbstickUp
            case 0xD4 => GamepadLeftThumbstickDown
            case 0xD5 => GamepadLeftThumbstickRight
            case 0xD6 => GamepadLeftThumbstickLeft
            case 0xD7 => GamepadRightThumbstickUp
            case 0xD8 => GamepadRightThumbstickDown
            case 0xD9 => GamepadRightThumbstickRight
            case 0xDA => GamepadRightThumbstickLeft
            case 0xDB => Oem4
            case 0xDC => Oem5
            case 0xDD => Oem6
            case 0xDE => Oem7
            case 0xDF => Oem8
            case 0xE1 => OemAx
            case 0xE2 => Oem102
            case 0xE3 => IcoHelp
            case 0xE4 => Ico00
            case 0xE5 => ProcessKey
            case 0xE6 => IcoClear
            case 0xE7 => Packet
            case 0xE9 => OemReset
            case 0xEA => OemJump
            case 0xEB => OemPa1
            case 0xEC => OemPa2
            case 0xED => OemPa3
            case 0xEE => OemWsctrl
            case 0xEF => OemCusel
            case 0xF0 => OemAttn
            case 0xF1 => OemFinish
            case 0xF2 => OemCopy
            case 0xF3 => OemAuto
            case 0xF4 => OemEnlw
            case 0xF5 => OemBacktab
            case 0xF6 => Attn
            case 0xF7 => Crsel
            case 0xF8 => Exsel
            case 0xF9 => Ereof
            case 0xFA => Play
            case 0xFB => Zoom
            case 0xFC => Noname
            case 0xFD => Pa1
            case 0xFE => OemClear
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmKey):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmKey):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvVKeyToItem <: RgfEvCore{
    public let key:RgfEmKey;
    public let listBox:RgfHwnd;
    public let index:UInt32;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x002E /*WM_VKEYTOITEM*/,wParam,lParam)
        key =RgfEmKey.num2e(rgfUtilRedefBit(LOWORD(wParam)))
        index = rgfUtilRedefBit(HIWORD(wParam))
        listBox = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
    }
}
public open class RgfEvSetFont <: RgfEvCore{
    public let font:?CPointer<Unit>
    public let redraw:Bool
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0030 /*WM_SETFONT*/,wParam,lParam)
        if(wParam != 0){
            font = rgfUll2Ptr(UIntNative(wParam))
        }else{
            font = None
        }
        redraw = LOWORD(rgfUtilRedefBit(lParam)) != 0
    }
}
public open class RgfEvSetHotKey <: RgfEvCore{
    public let key:RgfEmKey;
    public let alt:Bool; // Alt 键 是否按下
    public let control:Bool; // Ctrl 键 是否按下
    public let ext:Bool; // 扩展 键 是否按下
    public let shift:Bool; // Shift 键 是否按下
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0032 /*WM_SETHOTKEY*/,wParam,lParam)
        // 出于传递考虑，阻止 wParam 传递为 NULL ( “将 wParam 设置为 NULL 会删除与窗口关联的热键。” )
        key = RgfEmKey.num2e(rgfUtilRedefBit(LOWORD(wParam)))
        let tmpVal = HIWORD(wParam)
        alt = (tmpVal & 0x04) != 0
        control = (tmpVal & 0x02) != 0
        ext = (tmpVal & 0x08) != 0
        shift = (tmpVal & 0x01) != 0
    }
}
public enum RgfEmCompare{
    |Less
    |Equal
    |Greater
    public const static func e2Num(tk:RgfEmCompare):Int8{
        return match (tk) {
            case Less => -1
            case Equal => 0
            case Greater => 1
        }
    }
    public const static func num2e(num:Int8):RgfEmCompare{
        return match (num) {
            case -1 => Less
            case 1 => Greater
            case _ => Equal
        }
    }
    public operator func ==(right:RgfEmCompare):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmCompare):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvCompareItem <: RgfEvCore{
    public let id:UInt64;
    public var ctlType:UINT;
    public var ctlID:UINT;
    public let hwndItem:RgfHwnd;
    public var itemID1:UINT;
    public var itemData1:ULONG_PTR;
    public var itemID2:UINT;
    public var itemData2:ULONG_PTR;
    public var dwLocaleId:DWORD;

    internal let ptr:CPointer<COMPAREITEMSTRUCT>;
    internal var Obj:COMPAREITEMSTRUCT;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0039 /*WM_COMPAREITEM*/,wParam,lParam)
        ptr = CPointer<COMPAREITEMSTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        id = wParam

        ctlType = Obj.CtlType
        ctlID = Obj.CtlID
        hwndItem = Obj.hwndItem.toUIntNative()
        itemID1 = Obj.itemID1
        itemData1 = Obj.itemData1
        itemID2 = Obj.itemID2
        itemData2 = Obj.itemData2
        dwLocaleId = Obj.dwLocaleId
    }
    public func postProcess(){
        Obj.CtlType = ctlType
        Obj.CtlID = ctlID
        Obj.itemID1 = itemID1
        Obj.itemData1 = itemData1
        Obj.itemID2 = itemID2
        Obj.itemData2 = itemData2
        Obj.dwLocaleId = dwLocaleId
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvGetObject <: RgfEvCore{
    // 相关标志
    public let flags:UInt64
    // 对象标识
    public let objId:Int64;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x003D /*WM_GETOBJECT*/,wParam,lParam)
        flags = wParam
        objId = lParam
    }
}
public open class RgfEvCompacting <: RgfEvCore{
    // Cpu在压缩内上的占比
    public let cpuRate:Float32
    public let cpuTime:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0041 /*WM_COMPACTING*/,wParam,lParam)
        cpuRate = Float32(wParam) / Float32(0xFFFF)
        cpuTime = UInt32(wParam)
    }
}
public open class RgfEvWindowPosChange <: RgfEvCore{
    public let hwnd:RgfHwnd;
    public let hwndInsertAfter:RgfHwnd;
    public var x:Int32;
    public var y:Int32;
    public var cx:Int32;
    public var cy:Int32;
    public var flags:UInt32;

    internal let ptr:CPointer<WINDOWPOS>;
    internal var Obj:WINDOWPOS;
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        ptr = CPointer<WINDOWPOS>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        hwnd = Obj.hwnd.toUIntNative()
        hwndInsertAfter = Obj.hwndInsertAfter.toUIntNative()
        x = Obj.x
        y = Obj.y
        cx = Obj.cx
        cy = Obj.cy
        flags = Obj.flags
    }
    public func postProcess(){
        Obj.x = x
        Obj.y = y
        Obj.cx = cx
        Obj.cy = cy
        Obj.flags = flags
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvCopyData <: RgfEvCore{
    public let srcHwnd:RgfHwnd;

    public var dwData:UInt64;
    public var cbData:UInt32;
    public var lpData:CPointer<Unit>;

    internal let ptr:CPointer<COPYDATASTRUCT>;
    internal var Obj:COPYDATASTRUCT;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x004A /*WM_COPYDATA*/, wParam,lParam)
        ptr = CPointer<COPYDATASTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        srcHwnd = UIntNative(wParam)
        dwData = Obj.dwData
        cbData = Obj.cbData
        lpData = Obj.lpData
    }
    public func postProcess(){
        Obj.dwData = dwData
        Obj.cbData = cbData
        Obj.lpData = lpData
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvInputLangChangeRequest <: RgfEvCore{
    public let flags:UInt32
    public let localeId:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0050 /*WM_INPUTLANGCHANGEREQUEST*/, wParam,lParam)
        flags = UInt32(wParam)
        localeId = UInt32(lParam)
    }
}
public open class RgfEvInputLangChange <: RgfEvCore{
    public let charSet:UInt32
    public let primaryLangId:UInt16
    public let subLangId:UInt16
    public let devHandle:UInt16
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0051 /*WM_INPUTLANGCHANGE*/, wParam,lParam)
        charSet = UInt32(wParam)
        primaryLangId = UInt16(lParam & 0b11_11111111)
        subLangId = UInt16((lParam >> 10) & 0b111111)
        devHandle = HIWORD(rgfUtilRedefBit(lParam))
    }
}
public enum RgfEmActionId{
    | Unknow
    | Ok
    | Cancel
    | Abort
    | Retry
    | Ignore
    | Yes
    | No
    | Close
    | Help
    | TryAgain
    | Continue
    public const static func e2Num(tk:RgfEmActionId):UInt8{
        return match (tk) {
            case Unknow => 0
            case Ok => 1
            case Cancel => 2
            case Abort => 3
            case Retry => 4
            case Ignore => 5
            case Yes => 6
            case No => 7
            case Close => 8
            case Help => 9
            case TryAgain => 10
            case Continue => 11
        }
    }
    public const static func num2e(num:UInt8):RgfEmActionId{
        return match (num) {
            case 1 => Ok
            case 2 => Cancel
            case 3 => Abort
            case 4 => Retry
            case 5 => Ignore
            case 6 => Yes
            case 7 => No
            case 8 => Close
            case 9 => Help
            case 10 => TryAgain
            case 11 => Continue
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmActionId):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmActionId):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvTCard <: RgfEvCore{
    public let actionId:RgfEmActionId
    public let actionData:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0052 /*WM_TCARD*/, wParam,lParam)
        actionId = RgfEmActionId.num2e(UInt8(wParam))
        actionData = UInt32(lParam)
    }
}
public open class RgfEvHelp <: RgfEvCore{
    public var size:UInt32;
    public var contextType:Int32;
    public var ctrlId:Int32;
    public var itemHandle:CPointer<Unit>;
    public var contextId:UInt64;
    public var mousePos:RgfPoint;

    internal let ptr:CPointer<HELPINFO>;
    internal var Obj:HELPINFO;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0053 /*WM_HELP*/, wParam,lParam)
        ptr = CPointer<HELPINFO>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        size = Obj.cbSize
        contextType = Obj.iContextType
        ctrlId = Obj.iCtrlId
        itemHandle = Obj.hItemHandle
        contextId = Obj.dwContextId
        mousePos = RgfPoint.toClass(Obj.MousePos)
    }
    public func postProcess(){
        Obj.cbSize = size
        Obj.iContextType = contextType
        Obj.iCtrlId = ctrlId
        Obj.hItemHandle = itemHandle
        Obj.dwContextId = contextId
        Obj.MousePos = mousePos.toStruct()
        unsafe{ ptr.write(Obj) }
    }
}
public enum RgfEmNfCommand{
    | Unknow
    | Query
    | ReQuery
    public const static func e2Num(tk:RgfEmNfCommand):UInt8{
        return match (tk) {
            case Unknow => 0
            case Query => 3
            case ReQuery => 4
        }
    }
    public const static func num2e(num:UInt8):RgfEmNfCommand{
        return match (num) {
            case 3 => Query
            case 4 => ReQuery
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmNfCommand):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmNfCommand):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public enum RgfEmNotifyRtv{
    | Error
    | Ansi
    | Unicode
    public const static func e2Num(tk:RgfEmNotifyRtv):UInt8{
        return match (tk) {
            case Error => 0
            case Ansi => 1
            case Unicode => 2
        }
    }
    public const static func num2e(num:UInt8):RgfEmNotifyRtv{
        return match (num) {
            case 1 => Ansi
            case 2 => Unicode
            case _ => Error
        }
    }
    public operator func ==(right:RgfEmNotifyRtv):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmNotifyRtv):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvNotifyFormat <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let command:RgfEmNfCommand
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0055 /*WM_NOTIFYFORMAT*/, wParam,lParam)
        hwnd = UIntNative(wParam)
        command = RgfEmNfCommand.num2e(rgfUtilRedefBit(lParam))
    }
}
public open class RgfEvContextMenu <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let pos:RgfPoint
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x007B /*WM_CONTEXTMENU*/, wParam,lParam)
        hwnd = UIntNative(wParam)
        pos = RgfPoint(winGetLParamX(lParam),winGetLParamY(lParam))
    }
}
public open class RgfEvStyleChange <: RgfEvCore{
    // 窗口扩展风格被更改
    public let changeExStyle:Bool;
    // 窗口风格被更改
    public let changeStyle:Bool;
    // 旧风格
    public var styleOld:UInt32;
    // 新风格
    public var styleNew:UInt32;

    internal let ptr:CPointer<STYLESTRUCT>;
    internal var Obj:STYLESTRUCT;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        ptr = CPointer<STYLESTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        changeExStyle = (wParam & rgfUtilRedefBit<Int64,UInt64>(-20)/*GWL_EXSTYLE*/) != 0
        changeStyle = (wParam & rgfUtilRedefBit<Int64,UInt64>(-16)/*GWL_STYLE*/) != 0

        styleOld = Obj.styleOld
        styleNew = Obj.styleNew
    }
    public func postProcess(){
        Obj.styleNew = styleNew
        Obj.styleOld = styleOld
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvDisplayChange <: RgfEvCore{
    // 显示的新图像深度，以每像素位数为单位
    public let pxBit:UInt32
    // 屏幕分辨率
    public let resolution:RgfSize
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x007E /*WM_DISPLAYCHANGE*/, wParam,lParam)
        pxBit = UInt32(wParam)

        resolution = RgfSize(
            rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam))),
            rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
        )
    }
}
public enum RgfEmIcon{
    | Big
    | Small
    | Small2
    public const static func e2Num(tk:RgfEmIcon):UInt8{
        return match (tk) {
            case Big => 1
            case Small => 0
            case Small2 => 2
        }
    }
    public const static func num2e(num:UInt8):RgfEmIcon{
        return match (num) {
            case 1 => Big
            case 2 => Small2
            case _ => Small
        }
    }
    public operator func ==(right:RgfEmIcon):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmIcon):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvGetIcon <: RgfEvCore{
    // 请求的icon类型
    public let iconType:RgfEmIcon
    // 请求的dpi
    public let dpi:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x007F /*WM_GETICON*/, wParam,lParam)
        iconType = RgfEmIcon.num2e(UInt8(wParam))
        dpi = UInt32(lParam)
    }
}
public open class RgfEvSetIcon <: RgfEvCore{
    // 请求的icon类型(值只会为 Big 或 Small)
    public let iconType:RgfEmIcon
    // 请求图标句柄，有可能为空
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0080 /*WM_SETICON*/, wParam,lParam)
        iconType = RgfEmIcon.num2e(UInt8(wParam))
        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public open class RgfEvCalcSize <: RgfEvCore{
    // 指定应用程序是否应指定工作区的哪个部分包含有效信息
    public let calcValidRects:Bool
    // 窗口当前位置矩形，（返回: 窗口返回的工作区矩形）
    public var rect1:RgfRect
    // 移动窗口之前窗口的坐标，（返回: 有效的目标矩形）
    public var rect2:RgfRect
    // 移动窗口之前窗口工作区的坐标，（返回: 有效的源矩形）
    public var rect3:RgfRect

    public let hwnd:RgfHwnd;
    public let hwndInsertAfter:RgfHwnd;
    public var x:Int32;
    public var y:Int32;
    public var cx:Int32;
    public var cy:Int32;
    public var flags:UInt32;

    internal let ptr:CPointer<Unit>;
    internal var Obj:Any;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0083 /*WM_NCCALCSIZE*/, wParam,lParam)
        ptr = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))

        calcValidRects = wParam != 0
        if(calcValidRects){
            let tmp:NCCALCSIZE_PARAMS = unsafe{ CPointer<NCCALCSIZE_PARAMS>(ptr).read() }
            Obj = tmp

            rect1 = RgfRect.toClass(tmp.rgrc[0])
            rect2 = RgfRect.toClass(tmp.rgrc[1])
            rect3 = RgfRect.toClass(tmp.rgrc[2])

            let wPos:WINDOWPOS = unsafe{ tmp.lppos.read() }
            hwnd = wPos.hwnd.toUIntNative()
            hwndInsertAfter = wPos.hwndInsertAfter.toUIntNative()
            x = wPos.x
            y = wPos.y
            cx = wPos.cx
            cy = wPos.cy
            flags = wPos.flags
        }else{
            let tmp:RECT = unsafe{ CPointer<RECT>(ptr).read() }
            Obj = tmp

            rect1 = RgfRect.toClass(tmp)
            rect2 = RgfRect()
            rect3 = RgfRect()

            hwnd = 0
            hwndInsertAfter = 0
            x = 0
            y = 0
            cx = 0
            cy = 0
            flags = 0
        }
    }
    public func postProcess(){
        if(calcValidRects){
            var tmp:NCCALCSIZE_PARAMS = (Obj as NCCALCSIZE_PARAMS).getOrThrow()

            tmp.rgrc[0] = rect1.toStruct()
            tmp.rgrc[1] = rect2.toStruct()
            tmp.rgrc[2] = rect3.toStruct()

            var wPos:WINDOWPOS = unsafe{ tmp.lppos.read() }
            wPos.x = x
            wPos.y = y
            wPos.cx = cx
            wPos.cy = cy
            wPos.flags = flags
            unsafe{ tmp.lppos.write(wPos) }
            unsafe{ CPointer<NCCALCSIZE_PARAMS>(ptr).write(tmp) }
        }else{
            var tmp:RECT = (Obj as RECT).getOrThrow()

            tmp = rect1.toStruct()

            unsafe{ CPointer<RECT>(ptr).write(tmp) }
        }
    }
}
public open class RgfEvNcHitTest <: RgfEvCore{
    public let pos:RgfPoint
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0084 /*WM_NCHITTEST*/, wParam,lParam)
        pos = RgfPoint(winGetLParamX(lParam),winGetLParamY(lParam))
    }
}
public open class RgfEvNcPaint <: RgfEvCore{
    public let hdc:RgfHdc
    public init(hwnd:RgfHwnd, wParam:UInt64, lParam:Int64) {
        super(0x0085 /*WM_NCPAINT*/, wParam,lParam)
        hdc = winGetDCEx(rgfUtilRgfHwndToHwnd(hwnd),HRGN(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))),0x00000001 | 0x00000080/*DCX_WINDOW|DCX_INTERSECTRGN*/).toUIntNative()
    }
    public func postProcess(hwnd:RgfHwnd){
        if(hdc != 0){
            winReleaseDC(rgfUtilRgfHwndToHwnd(hwnd),rgfUtilRgfHdcToHdc(hdc))
        }
    }
}
public open class RgfEvNcActivate <: RgfEvCore{
    public let active:Bool
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0086 /*WM_NCACTIVATE*/, wParam,lParam)
        active = wParam != 0
    }
}
public class RgfEvGetDlgCodeSubStruct {
    public var hwnd:RgfHwnd = 0;
    public var msg:UInt32 = 0;
    public var paramW:UInt64 = 0;
    public var paramL:Int64 = 0;
    public var time:UInt32 = 0;
    public var pt:RgfPoint = RgfPoint();
}
public open class RgfEvGetDlgCode <: RgfEvCore{
    public let key:RgfEmKey;

    public var msg:Option<RgfEvGetDlgCodeSubStruct> = Option<RgfEvGetDlgCodeSubStruct>.None

    internal let ptr:CPointer<MSG>;
    internal var Obj:MSG;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0087 /*WM_GETDLGCODE*/, wParam,lParam)
        key = RgfEmKey.num2e(UInt8(wParam))

        if(lParam != 0){
            let tmpObj = RgfEvGetDlgCodeSubStruct()

            ptr = CPointer<MSG>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
            Obj = unsafe{ ptr.read() }
            tmpObj.hwnd = Obj.hwnd.toUIntNative()
            tmpObj.msg = Obj.message
            tmpObj.paramW = Obj.wParam
            tmpObj.paramL = Obj.lParam
            tmpObj.time = Obj.time
            tmpObj.pt = RgfPoint.toClass(Obj.pt)

            msg = tmpObj
        }else{
            Obj = MSG()
            ptr = CPointer<MSG>()
        }
    }
    public func postProcess(){
        if(lParam != 0){
            Obj.hwnd = rgfUtilRgfHwndToHwnd(msg.getOrThrow().hwnd)
            Obj.message = msg.getOrThrow().msg
            Obj.wParam = msg.getOrThrow().paramW
            Obj.lParam = msg.getOrThrow().paramL
            Obj.time = msg.getOrThrow().time
            Obj.pt = msg.getOrThrow().pt.toStruct()
            unsafe{ ptr.write(Obj) }
        }
    }
}
public open class RgfEvNcMouse <: RgfEvCore{
    public let key:RgfEmKey;
    public let point:RgfPoint;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        key = RgfEmKey.num2e(UInt8(wParam))

        //let pt:POINTS = unsafe{ CPointer<POINTS>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))).read() }
        //point = RgfPoint(Int32(pt.x),Int32(pt.y))
        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
    }
}
public open class RgfEvNcXMouse <: RgfEvCore{
    public let key:RgfEmKey;
    public let point:RgfPoint;
    public let xButton:UInt32;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        key = RgfEmKey.num2e(UInt8(LOWORD(wParam)))

        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
        
        xButton = rgfUtilRedefBit(HIWORD(wParam))
    }
}
public enum RgfEmInputDeviceChange{
    | Unknow
    | Arrival
    | Removal
    public const static func e2Num(tk:RgfEmInputDeviceChange):UInt8{
        return match (tk) {
            case Arrival => 1
            case Removal => 2
            case Unknow => 0
        }
    }
    public const static func num2e(num:UInt8):RgfEmInputDeviceChange{
        return match (num) {
            case 1 => Arrival
            case 2 => Removal
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmInputDeviceChange):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmInputDeviceChange):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvInputDeviceChange <: RgfEvCore{
    public let flag:RgfEmInputDeviceChange;
    public let handle:CPointer<Unit>;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x00fe /*WM_INPUT_DEVICE_CHANGE*/, wParam,lParam)
        flag = RgfEmInputDeviceChange.num2e(UInt8(wParam))
        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public enum RgfEmInput{
    | Input
    | InputSink
    public const static func e2Num(tk:RgfEmInput):UInt8{
        return match (tk) {
            case Input => 0
            case InputSink => 1
        }
    }
    public const static func num2e(num:UInt8):RgfEmInput{
        return match (num) {
            case 1 => InputSink
            case _ => Input
        }
    }
    public operator func ==(right:RgfEmInput):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmInput):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvInput <: RgfEvCore{
    public let flag:RgfEmInput;
    public let handle:CPointer<Unit>;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x00FF /*WM_INPUT*/, wParam,lParam)
        flag = RgfEmInput.num2e(UInt8(wParam))
        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public open class RgfEvKey <: RgfEvCore{
    public let key:RgfEmKey;
    public let repeatCount:UInt32;
    public let flags:UInt32;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        key = RgfEmKey.num2e(UInt8(wParam))
        repeatCount = rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
        flags = UInt32(HIWORD(rgfUtilRedefBit(lParam)))
    }
}
public open class RgfEvChar <: RgfEvCore{
    public let char:UInt32;
    public let repeatCount:UInt32;
    public let flags:UInt32;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        char = UInt32(wParam)
        repeatCount = rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
        flags = UInt32(HIWORD(rgfUtilRedefBit(lParam)))
    }
}
public open class RgfEvImeComposition <: RgfEvCore{
    // DBCS 字符
    public let dbcsChar:UInt32;
    // 以下值之一或组合
    // GCS_COMPREADSTR                 0x0001
    // GCS_COMPREADATTR                0x0002
    // GCS_COMPREADCLAUSE              0x0004
    // GCS_COMPSTR                     0x0008
    // GCS_COMPATTR                    0x0010
    // GCS_COMPCLAUSE                  0x0020
    // GCS_CURSORPOS                   0x0080
    // GCS_DELTASTART                  0x0100
    // GCS_RESULTREADSTR               0x0200
    // GCS_RESULTREADCLAUSE            0x0400
    // GCS_RESULTSTR                   0x0800
    // GCS_RESULTCLAUSE                0x1000
    public let flags:UInt32;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x010F/*WM_IME_COMPOSITION*/,wParam,lParam)
        dbcsChar = UInt32(wParam)
        flags = UInt32(lParam)
    }
}
public open class RgfEvInitDialog <: RgfEvCore{
    // 控件的句柄，用于接收默认键盘焦点。 仅当对话框过程返回 TRUE 时，系统才会分配默认键盘焦点
    public let hwnd:RgfHwnd;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0110/*WM_INITDIALOG*/,wParam,lParam)
        hwnd = UIntNative(wParam)
        // lParam
        // 其他初始化数据。 在调用 CreateDialogIndirectParam、CreateDialogParam、DialogBoxIndirectParam 或用于创建对话框的 DialogBoxParam 函数时，此数据作为 lParam 参数传递给系统。 对于属性表，此参数是指向用于创建页面的 PROPSHEETPAGE 结构的指针。 如果使用任何其他对话框创建函数，则此参数为零
    }
}
public enum RgfEmSysCommand{
    | Unknow
    | Size
    | Move
    | Minimize
    | Maximize
    | NextWindow
    | PrevWindow
    | Close
    | VScroll
    | HScroll
    | MouseMenu
    | KeyMenu
    | Arrange
    | Restore
    | TaskList
    | ScreenSave
    | HotKey
    | Default
    | MonitorPower
    | ContextHelp
    | Separator
    public const static func e2Num(tk:RgfEmSysCommand):UInt16{
        return match (tk) {
            case Unknow => 0
            case Size => 0xF000
            case Move => 0xF010
            case Minimize => 0xF020
            case Maximize => 0xF030
            case NextWindow => 0xF040
            case PrevWindow => 0xF050
            case Close => 0xF060
            case VScroll => 0xF070
            case HScroll => 0xF080
            case MouseMenu => 0xF090
            case KeyMenu => 0xF100
            case Arrange => 0xF110
            case Restore => 0xF120
            case TaskList => 0xF130
            case ScreenSave => 0xF140
            case HotKey => 0xF150
            case Default => 0xF160
            case MonitorPower => 0xF170
            case ContextHelp => 0xF180
            case Separator => 0xF00F
        }
    }
    public const static func num2e(num:UInt16):RgfEmSysCommand{
        return match (num) {
            case 0xF000 => Size
            case 0xF010 => Move
            case 0xF020 => Minimize
            case 0xF030 => Maximize
            case 0xF040 => NextWindow
            case 0xF050 => PrevWindow
            case 0xF060 => Close
            case 0xF070 => VScroll
            case 0xF080 => HScroll
            case 0xF090 => MouseMenu
            case 0xF100 => KeyMenu
            case 0xF110 => Arrange
            case 0xF120 => Restore
            case 0xF130 => TaskList
            case 0xF140 => ScreenSave
            case 0xF150 => HotKey
            case 0xF160 => Default
            case 0xF170 => MonitorPower
            case 0xF180 => ContextHelp
            case 0xF00F => Separator
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmSysCommand):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmSysCommand):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvSysCommand <: RgfEvCore{
    // 命令类型
    public let cmd:RgfEmSysCommand;
    // 光标位置
    public let point:?RgfPoint;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0112/*WM_SYSCOMMAND*/,wParam,lParam)
        cmd = RgfEmSysCommand.num2e(UInt16(wParam & 0xFFF0))
        if(cmd == RgfEmSysCommand.MouseMenu){
            point = RgfPoint(
                winGetLParamX(lParam),
                winGetLParamY(lParam)
            )
        }else{
            point = None
        }
        // lParam
        // 如果使用系统加速器选择命令，则此参数为 1;如果使用助记键，则此参数为 0。
    }
}
public open class RgfEvTimer <: RgfEvCore{
    // 定时器标识
    public let idEvent:UInt32
    // 定时器注册的函数
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0113/*WM_TIMER*/,wParam,lParam)
        idEvent = UInt32(wParam)
    }
}
public enum RgfEmScrollCode{
    | LineUpOrLineLeft
    | LineDownOrLineRight
    | PageUpOrPageLeft
    | PageDownOrPageRight
    | ThumbPosition
    | ThumbTrack
    | TopOrLeft
    | BottomOrRight
    | EndScroll
    public const static func e2Num(tk:RgfEmScrollCode):UInt8{
        return match (tk) {
            case LineUpOrLineLeft => 0
            case LineDownOrLineRight => 1
            case PageUpOrPageLeft => 2
            case PageDownOrPageRight => 3
            case ThumbPosition => 4
            case ThumbTrack => 5
            case TopOrLeft => 6
            case BottomOrRight => 7
            case EndScroll => 8
        }
    }
    public const static func num2e(num:UInt8):RgfEmScrollCode{
        return match (num) {
            case 1 => LineDownOrLineRight
            case 2 => PageUpOrPageLeft
            case 3 => PageDownOrPageRight
            case 4 => ThumbPosition
            case 5 => ThumbTrack
            case 6 => TopOrLeft
            case 7 => BottomOrRight
            case 8 => EndScroll
            case _ => LineUpOrLineLeft
        }
    }
    public operator func ==(right:RgfEmScrollCode):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmScrollCode):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvScroll <: RgfEvCore{
    // 滚动条代码
    public let sbCode:RgfEmScrollCode
    // 滚动条值
    public let pos:?UInt32
    // 发送源控件句柄，可能为空
    public let hwnd:?RgfHwnd
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        sbCode = RgfEmScrollCode.num2e(UInt8(LOWORD(wParam)))
        pos = match(sbCode){
            case ThumbPosition => UInt32(HIWORD(wParam))
            case ThumbTrack => UInt32(HIWORD(wParam))
            case _ => None
        }
        if(lParam != 0){
            hwnd = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
        }else{
            hwnd = None
        }
        
    }
}
public open class RgfEvInitMenu <: RgfEvCore{
    // 要初始化的菜单的句柄
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0116 /*WM_INITMENU*/,wParam,lParam)
        hwnd = UIntNative(wParam)
    }
}
public open class RgfEvInitMenuPopup <: RgfEvCore{
    // 要初始化的菜单的句柄
    public let hwnd:RgfHwnd
    // 菜单索引
    public let index:UInt32
    // 是否为系统菜单
    public let sysMenu:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0117 /*WM_INITMENUPOPUP*/,wParam,lParam)
        hwnd = UIntNative(wParam)
        index = UInt32(LOWORD(rgfUtilRedefBit(lParam)))
        sysMenu = HIWORD(rgfUtilRedefBit(lParam)) != 0
    }
}
/*
public enum RgfEmMenuFlags{
    | InsertOrByCommandOrEnabledOrUncheckedOrStringOrUnhilite
    | ChangeOrHiliteOrEnd
    | AppendOrOwnerDraw
    | DeleteOrUseCheckBitmaps
    | RemoveOrDefault
    | ByPosition
    | Separator
    | Grayed
    | Disabled
    | Checked
    | Bitmap
    | Popup
    | MenuBarBreak
    | MenuBreak
    | SysMenu
    | HelpOrRightJustify
    | MouseSelect
    public const static func e2Num(tk:RgfEmMenuFlags):UInt16{
        return match (tk) {
            case InsertOrByCommandOrEnabledOrUncheckedOrStringOrUnhilite => 0x00000000
            case ChangeOrHiliteOrEnd => 0x00000080
            case AppendOrOwnerDraw => 0x00000100
            case DeleteOrUseCheckBitmaps => 0x00000200
            case RemoveOrDefault => 0x00001000
            case ByPosition => 0x00000400
            case Separator => 0x00000800
            case Grayed => 0x00000001
            case Disabled => 0x00000002
            case Checked => 0x00000008
            case Bitmap => 0x00000004
            case Popup => 0x00000010
            case MenuBarBreak => 0x00000020
            case MenuBreak => 0x00000040
            case SysMenu => 0x00002000
            case HelpOrRightJustify => 0x00004000
            case MouseSelect => 0x00008000
        }
    }
    public const static func num2e(num:UInt16):RgfEmMenuFlags{
        return match (num) {
            case 0x00000080 => ChangeOrHiliteOrEnd
            case 0x00000100 => AppendOrOwnerDraw
            case 0x00000200 => DeleteOrUseCheckBitmaps
            case 0x00001000 => RemoveOrDefault
            case 0x00000400 => ByPosition
            case 0x00000800 => Separator
            case 0x00000001 => Grayed
            case 0x00000002 => Disabled
            case 0x00000008 => Checked
            case 0x00000004 => Bitmap
            case 0x00000010 => Popup
            case 0x00000020 => MenuBarBreak
            case 0x00000040 => MenuBreak
            case 0x00002000 => SysMenu
            case 0x00004000 => HelpOrRightJustify
            case 0x00008000 => MouseSelect
            case _ => InsertOrByCommandOrEnabledOrUncheckedOrStringOrUnhilite
        }
    }
    public operator func ==(right:RgfEmMenuFlags):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMenuFlags):Bool{
        return e2Num(this) != e2Num(right);
    }
}
*/
public open class RgfEvMenuSelect <: RgfEvCore{
    // 菜单索引
    public let itemID:UInt32
    /** 菜单标志，以下值之一或组合
        MF_BITMAP 0x00000004 项显示位图。
        MF_CHECKED 0x00000008 项已选中。
        MF_DISABLED 0x00000002 项已禁用。
        MF_GRAYED 0x00000001 项已灰显。
        MF_HILITE 0x00000080 项已突出显示。
        MF_MOUSESELECT 0x00008000 已使用鼠标选择项。
        MF_OWNERDRAW 0x00000100 项是所有者绘制的项。
        MF_POPUP 0x00000010 项打开了下拉菜单或子菜单。
        MF_SYSMENU 0x00002000 项包含在窗口菜单中。 lParam 参数包含与消息关联的菜单的句柄。
    */
    public let flags:UInt32
    // 菜单句柄
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x011F /*WM_MENUSELECT*/,wParam,lParam)
        itemID = UInt32(LOWORD(wParam))
        flags = UInt32(HIWORD(wParam))

        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public open class RgfEvGesture <: RgfEvCore{
    // 参数信息
    public let arguments:UInt64
    // 信息句柄
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0119 /*WM_GESTURE*/,wParam,lParam)
        arguments = wParam

        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public open class RgfEvGestureNotify <: RgfEvCore{
    public var cbSize:UInt32;
    public var dwFlags:UInt32;
    public var hwndTarget:RgfHwnd;
    public var ptsLocation:RgfPoint;
    public var dwInstanceID:UInt32;

    internal let ptr:CPointer<GESTURENOTIFYSTRUCT>;
    internal var Obj:GESTURENOTIFYSTRUCT;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x011A /*WM_GESTURENOTIFY*/, wParam,lParam)
        ptr = CPointer<GESTURENOTIFYSTRUCT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        cbSize = Obj.cbSize
        dwFlags = Obj.dwFlags
        hwndTarget = Obj.hwndTarget.toUIntNative()
        ptsLocation = RgfPoint(Int32(Obj.ptsLocation.x),Int32(Obj.ptsLocation.y))
        dwInstanceID = Obj.dwInstanceID
    }
    @OverflowWrapping
    public func postProcess(){
        Obj.cbSize = cbSize
        Obj.dwFlags = dwFlags
        Obj.hwndTarget = rgfUtilRgfHwndToHwnd(hwndTarget)
        Obj.ptsLocation.x = Int16(ptsLocation.x)
        Obj.ptsLocation.y = Int16(ptsLocation.y)
        Obj.dwInstanceID = dwInstanceID
        unsafe{ ptr.write(Obj) }
    }
}
public enum RgfEmMenuCharRet{
    | Ignore
    | Close
    | Execute
    | Select
    public const static func e2Num(tk:RgfEmMenuCharRet):UInt8{
        return match (tk) {
            case Ignore => 0
            case Close => 1
            case Execute => 2
            case Select => 3
        }
    }
    public const static func num2e(num:UInt8):RgfEmMenuCharRet{
        return match (num) {
            case 2 => Close
            case 3 => Execute
            case 4 => Select
            case _ => Ignore
        }
    }
    public operator func ==(right:RgfEmMenuCharRet):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMenuCharRet):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvMenuChar <: RgfEvCore{
    // 字符代码
    public let char:UInt32
    // 符号
    public let flags:UInt32
    // 菜单句柄
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x011A /*WM_GESTURENOTIFY*/, wParam,lParam)
        char = UInt32(LOWORD(wParam))
        flags = UInt32(HIWORD(wParam))

        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public enum RgfEmMsgFilter{
    | DialogBox
    | MessageBox
    | Menu
    | ScrollBar
    | NextWindow
    public const static func e2Num(tk:RgfEmMsgFilter):UInt8{
        return match (tk) {
            case DialogBox => 0
            case MessageBox => 1
            case Menu => 2
            case ScrollBar => 5
            case NextWindow => 6
        }
    }
    public const static func num2e(num:UInt8):RgfEmMsgFilter{
        return match (num) {
            case 1 => MessageBox
            case 2 => Menu
            case 5 => ScrollBar
            case 6 => NextWindow
            case _ => DialogBox
        }
    }
    public operator func ==(right:RgfEmMsgFilter):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMsgFilter):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvEnterIdle <: RgfEvCore{
    // DialogBox 或 MessageBox
    public let fType:RgfEmMsgFilter
    // 进入空闲态的句柄
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0121 /*WM_ENTERIDLE*/, wParam,lParam)
        fType = RgfEmMsgFilter.num2e(UInt8(wParam))
        hwnd = rgfUtilInt64SafeToUIntNative(lParam)
    }
}
public open class RgfEvMenuIdx <: RgfEvCore{
    // 菜单索引
    public let index:UInt32
    // 菜单句柄
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        index = UInt32(wParam)
        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam))
    }
}
public enum RgfEmMenuDragRet{
    | Continue
    | End
    public const static func e2Num(tk:RgfEmMenuDragRet):UInt8{
        return match (tk) {
            case Continue => 0
            case End => 1
        }
    }
    public const static func num2e(num:UInt8):RgfEmMenuDragRet{
        return match (num) {
            case 1 => End
            case _ => Continue
        }
    }
    public operator func ==(right:RgfEmMenuDragRet):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMenuDragRet):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvMenuGetObject <: RgfEvCore{
    public var dwFlags:UInt32;
    public var uPos:UInt32;
    public var hmenu:CPointer<Unit>;
    public var riid:CPointer<Unit>;
    public var pvObj:CPointer<Unit>;

    internal let ptr:CPointer<MENUGETOBJECTINFO>;
    internal var Obj:MENUGETOBJECTINFO;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0124 /*WM_MENUGETOBJECT*/, wParam,lParam)
        ptr = CPointer<MENUGETOBJECTINFO>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        dwFlags = Obj.dwFlags
        uPos = Obj.uPos
        hmenu = CPointer<Unit>(Obj.hmenu)
        riid = Obj.riid
        pvObj = Obj.pvObj
    }
    public func postProcess(){
        Obj.dwFlags = dwFlags
        Obj.uPos = uPos
        Obj.hmenu = CPointer<UNUSED>(hmenu)
        Obj.riid = riid
        Obj.pvObj = pvObj
        unsafe{ ptr.write(Obj) }
    }
}
public enum RgfEmMenuGetObjectRet{
    | NoInterface
    | NoError
    public const static func e2Num(tk:RgfEmMenuGetObjectRet):UInt8{
        return match (tk) {
            case NoInterface => 0x00000000
            case NoError => 0x00000001
        }
    }
    public const static func num2e(num:UInt8):RgfEmMenuGetObjectRet{
        return match (num) {
            case 1 => NoError
            case _ => NoInterface
        }
    }
    public operator func ==(right:RgfEmMenuGetObjectRet):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMenuGetObjectRet):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvUnInitMenuPopup <: RgfEvCore{
    /**
        MF_SYSMENU 0x00002000 项包含在窗口菜单中。 lParam 参数包含与消息关联的菜单的句柄。
    */
    public let flags:UInt32
    // 菜单句柄
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0125 /*WM_UNINITMENUPOPUP*/,wParam,lParam)
        flags = UInt32(HIWORD(rgfUtilRedefBit(lParam)))

        handle = rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(rgfUtilRedefBit(wParam)))
    }
}
public open class RgfEvUIState <: RgfEvCore{
    public let action:UInt32
    public let uiElement:UInt32
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        action = UInt32(LOWORD(wParam))
        uiElement = UInt32(HIWORD(wParam))
    }
}
public open class RgfEvCtlColor <: RgfEvCore{
    // 设备上下文
    public let devContext:RgfHdc
    // 相关控件句柄
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        devContext = rgfUtilInt64SafeToUIntNative(rgfUtilRedefBit(wParam))
        hwnd = rgfUtilInt64SafeToUIntNative(lParam)
    }
}
public open class RgfEvMouse <: RgfEvCore{
    /**
        MK_CONTROL 0x0008 Ctrl 键已按下。
        MK_LBUTTON 0x0001 鼠标左键已按下。
        MK_MBUTTON 0x0010 鼠标中间按钮已按下。
        MK_RBUTTON 0x0002 鼠标右键已按下。
        MK_SHIFT 0x0004 SHIFT 键已按下。
        MK_XBUTTON1 0x0020 XBUTTON1已按下。
        MK_XBUTTON2 0x0040 XBUTTON2已按下。
    */
    public let keyFlags:UInt32;
    public let point:RgfPoint;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        keyFlags = UInt32(wParam)
        
        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
    }
}
public open class RgfEvXMouse <: RgfEvCore{
    /**
        MK_CONTROL 0x0008 Ctrl 键已按下。
        MK_LBUTTON 0x0001 鼠标左键已按下。
        MK_MBUTTON 0x0010 鼠标中间按钮已按下。
        MK_RBUTTON 0x0002 鼠标右键已按下。
        MK_SHIFT 0x0004 SHIFT 键已按下。
        MK_XBUTTON1 0x0020 XBUTTON1已按下。
        MK_XBUTTON2 0x0040 XBUTTON2已按下。
    */
    public let keyFlags:UInt32;
    public let point:RgfPoint;
    public let xButton:UInt32;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        keyFlags = UInt32(LOWORD(wParam))
        
        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
        
        xButton = rgfUtilRedefBit(HIWORD(wParam))
    }
}
public open class RgfEvMouseWheel <: RgfEvCore{
    /**
        MK_CONTROL 0x0008 Ctrl 键已按下。
        MK_LBUTTON 0x0001 鼠标左键已按下。
        MK_MBUTTON 0x0010 鼠标中间按钮已按下。
        MK_RBUTTON 0x0002 鼠标右键已按下。
        MK_SHIFT 0x0004 SHIFT 键已按下。
        MK_XBUTTON1 0x0020 XBUTTON1已按下。
        MK_XBUTTON2 0x0040 XBUTTON2已按下。
    */
    public let keyFlags:UInt32;
    public let point:RgfPoint;
    public let delta:Int16;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        keyFlags = UInt32(LOWORD(wParam))
        
        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
        
        delta = rgfUtilRedefBit(HIWORD(wParam))
    }
}
public open class RgfEvParentNotify <: RgfEvCore{
    public let msg:UInt32;
    public let high16Bit:UInt32;
    public let hwnd:?RgfHwnd;
    public let point:?RgfPoint;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0210/*WM_PARENTNOTIFY*/, wParam,lParam)
        msg = UInt32(LOWORD(wParam))
        high16Bit = UInt32(HIWORD(wParam))
        if(message == 0x0001/*WM_CREATE*/ || message == 0x0002/*WM_DESTROY*/){
            hwnd = rgfUtilInt64SafeToUIntNative(lParam)
            point = None
        }else{
            hwnd = None
            point = RgfPoint(
                winGetLParamX(lParam),
                winGetLParamY(lParam)
            )
        }
        
    }
}
public open class RgfEvMenuLoop <: RgfEvCore{
    public let isTrackPopupMenu:Bool;
    @OverflowWrapping
    public init(uMsg:UInt32,wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        isTrackPopupMenu = wParam != 0
    }
}
public open class RgfEvNextMenu <: RgfEvCore{
    public let key:RgfEmKey

    public var hmenuIn:CPointer<Unit>;
    public var hmenuNext:CPointer<Unit>;
    public var hwndNext:RgfHwnd;

    internal let ptr:CPointer<MDINEXTMENU>;
    internal var Obj:MDINEXTMENU;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0213 /*WM_NEXTMENU*/, wParam,lParam)
        ptr = CPointer<MDINEXTMENU>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        key = RgfEmKey.num2e(UInt8(wParam))

        hmenuIn = CPointer<Unit>(Obj.hmenuIn)
        hmenuNext = CPointer<Unit>(Obj.hmenuNext)
        hwndNext = Obj.hwndNext.toUIntNative()
    }
    public func postProcess(){
        Obj.hmenuIn = CPointer<UNUSED>(hmenuIn)
        Obj.hmenuNext = CPointer<UNUSED>(hmenuNext)
        Obj.hwndNext = rgfUtilRgfHwndToHwnd(hwndNext)
        unsafe{ ptr.write(Obj) }
    }
}
public enum RgfEmSizeEdge {
    | Unknow
    | Left
    | Right
    | Top
    | TopLeft
    | TopRight
    | Bottom
    | BottomLeft
    | BottomRight
    public const static func e2Num(tk:RgfEmSizeEdge):UInt8{
        return match (tk) {
            case Unknow => 0
            case Left => 1
            case Right => 2
            case Top => 3
            case TopLeft => 4
            case TopRight => 5
            case Bottom => 6
            case BottomLeft => 7
            case BottomRight => 8
        }
    }
    public const static func num2e(num:UInt8):RgfEmSizeEdge{
        return match (num) {
            case 1 => Left
            case 2 => Right
            case 3 => Top
            case 4 => TopLeft
            case 5 => TopRight
            case 6 => Bottom
            case 7 => BottomLeft
            case 8 => BottomRight
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmSizeEdge):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmSizeEdge):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvSizing <: RgfEvCore{
    public let edge:RgfEmSizeEdge
    public var rect:RgfRect

    internal let ptr:CPointer<RECT>;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0214 /*WM_SIZING*/, wParam,lParam)
        ptr = CPointer<RECT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        let Obj:RECT = unsafe{ ptr.read() }

        edge = RgfEmSizeEdge.num2e(UInt8(wParam))

        rect = RgfRect.toClass(Obj)
    }
    public func postProcess(){
        unsafe{ ptr.write(rect.toStruct()) }
    }
}
public open class RgfEvCaptureChanged <: RgfEvCore{
    // 获取鼠标捕获的窗口的句柄
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0215 /*WM_CAPTURECHANGED*/, wParam,lParam)

        hwnd = rgfUtilInt64SafeToUIntNative(lParam)
    }
}
public open class RgfEvMoving <: RgfEvCore{
    public var rect:RgfRect

    internal let ptr:CPointer<RECT>;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0214 /*WM_SIZING*/, wParam,lParam)
        ptr = CPointer<RECT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        let Obj:RECT = unsafe{ ptr.read() }

        rect = RgfRect.toClass(Obj)
    }
    public func postProcess(){
        unsafe{ ptr.write(rect.toStruct()) }
    }
}
public enum RgfEmPowerMsg {
    | ApmQuerySuspend
    | ApmQueryStandby
    | ApmQuerySuspendFailed
    | ApmQueryStandbyFailed
    | ApmSuspend
    | ApmStandby
    | ApmResumeCritical
    | ApmResumeSuspend
    | ApmResumeStandby
    | ApmBatteryLow
    | ApmPowerStatusChange
    | ApmOemEvent
    | ApmResumeAutomatic
    | PowerSettingChange
    public const static func e2Num(tk:RgfEmPowerMsg):UInt16{
        return match (tk) {
            case ApmQuerySuspend => 0x0000
            case ApmQueryStandby => 0x0001
            case ApmQuerySuspendFailed => 0x0002
            case ApmQueryStandbyFailed => 0x0003
            case ApmSuspend => 0x0004
            case ApmStandby => 0x0005
            case ApmResumeCritical => 0x0006
            case ApmResumeSuspend => 0x0007
            case ApmResumeStandby => 0x0008
            case ApmBatteryLow => 0x0009
            case ApmPowerStatusChange => 0x000A
            case ApmOemEvent => 0x000B
            case ApmResumeAutomatic => 0x0012
            case PowerSettingChange => 0x8013
        }
    }
    public const static func num2e(num:UInt16):RgfEmPowerMsg{
        return match (num) {
            case 0x0001 => ApmQueryStandby
            case 0x0002 => ApmQuerySuspendFailed
            case 0x0003 => ApmQueryStandbyFailed
            case 0x0004 => ApmSuspend
            case 0x0005 => ApmStandby
            case 0x0006 => ApmResumeCritical
            case 0x0007 => ApmResumeSuspend
            case 0x0008 => ApmResumeStandby
            case 0x0009 => ApmBatteryLow
            case 0x000A => ApmPowerStatusChange
            case 0x000B => ApmOemEvent
            case 0x0012 => ApmResumeAutomatic
            case 0x8013 => PowerSettingChange
            case _ => ApmQuerySuspend
        }
    }
    public operator func ==(right:RgfEmPowerMsg):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmPowerMsg):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvPowerBroadcast <: RgfEvCore{
    public let powerEvent:RgfEmPowerMsg
    public let ptr:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0218 /*WM_POWERBROADCAST*/, wParam,lParam)
        powerEvent = RgfEmPowerMsg.num2e(UInt16(wParam))
        ptr = unsafe{ rApiUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))}
    }
}
public enum RgfEmDeviceMsg {
    | AppyBegin
    | AppyEnd
    | DevnodesChanged
    | QueryChangeConfig
    | ConfigChanged
    | ConfigChangeCanceled
    | MonitorChange
    | ShellLoggedOn
    | ConfigMgApi32
    | VxdInitComplete
    | VolLockQueryLock
    | VolLockLockTaken
    | VolLockLockFailed
    | VolLockQueryUnlock
    | VolLockLockReleased
    | VolLockUnlockFailed
    | NoDiskSpace
    | LowDiskSpace
    | ConfigMgPrivate
    | DeviceArrival
    | DeviceQueryRemove
    | DeviceQueryRemoveFailed
    | DeviceRemovePending
    | DeviceRemoveComplete
    | DeviceTypeSpecific
    | CustomEvent
    | VPowerDapi
    | UserDefined
    public const static func e2Num(tk:RgfEmDeviceMsg):UInt16{
        return match (tk) {
            case AppyBegin => 0x0000
            case AppyEnd => 0x0001
            case DevnodesChanged => 0x0007
            case QueryChangeConfig => 0x0017
            case ConfigChanged => 0x0018
            case ConfigChangeCanceled => 0x0019
            case MonitorChange => 0x001B
            case ShellLoggedOn => 0x0020
            case ConfigMgApi32 => 0x0022
            case VxdInitComplete => 0x0023
            case VolLockQueryLock => 0x8041
            case VolLockLockTaken => 0x8042
            case VolLockLockFailed => 0x8043
            case VolLockQueryUnlock => 0x8044
            case VolLockLockReleased => 0x8045
            case VolLockUnlockFailed => 0x8046
            case NoDiskSpace => 0x0047
            case LowDiskSpace => 0x0048
            case ConfigMgPrivate => 0x7FFF
            case DeviceArrival => 0x8000
            case DeviceQueryRemove => 0x8001
            case DeviceQueryRemoveFailed => 0x8002
            case DeviceRemovePending => 0x8003
            case DeviceRemoveComplete => 0x8004
            case DeviceTypeSpecific => 0x8005
            case CustomEvent => 0x8006
            case VPowerDapi => 0x8100
            case UserDefined => 0xFFFF
        }
    }
    public const static func num2e(num:UInt16):RgfEmDeviceMsg{
        return match (num) {
            case 0x0001 => AppyEnd
            case 0x0007 => DevnodesChanged
            case 0x0017 => QueryChangeConfig
            case 0x0018 => ConfigChanged
            case 0x0019 => ConfigChangeCanceled
            case 0x001B => MonitorChange
            case 0x0020 => ShellLoggedOn
            case 0x0022 => ConfigMgApi32
            case 0x0023 => VxdInitComplete
            case 0x8041 => VolLockQueryLock
            case 0x8042 => VolLockLockTaken
            case 0x8043 => VolLockLockFailed
            case 0x8044 => VolLockQueryUnlock
            case 0x8045 => VolLockLockReleased
            case 0x8046 => VolLockUnlockFailed
            case 0x0047 => NoDiskSpace
            case 0x0048 => LowDiskSpace
            case 0x7FFF => ConfigMgPrivate
            case 0x8000 => DeviceArrival
            case 0x8001 => DeviceQueryRemove
            case 0x8002 => DeviceQueryRemoveFailed
            case 0x8003 => DeviceRemovePending
            case 0x8004 => DeviceRemoveComplete
            case 0x8005 => DeviceTypeSpecific
            case 0x8006 => CustomEvent
            case 0x8100 => VPowerDapi
            case 0xFFFF => UserDefined
            case _ => AppyBegin
        }
    }
    public operator func ==(right:RgfEmDeviceMsg):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmDeviceMsg):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvDeviceChange <: RgfEvCore{
    public let deviceEvent:RgfEmDeviceMsg
    public let ptr:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0219 /*WM_DEVICECHANGE*/, wParam,lParam)
        deviceEvent = RgfEmDeviceMsg.num2e(UInt16(wParam))
        ptr = unsafe{ rApiUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))}
    }
}
public open class RgfEvMDICreate <: RgfEvCore{
    public var szClass:String;
    public var szTitle:String;
    public var owner:CPointer<Unit>;
    public var x:Int32;
    public var y:Int32;
    public var cx:Int32;
    public var cy:Int32;
    public var style:UInt32;
    public var paramL:Int64;
    public init (wParam:UInt64, lParam:Int64){
        super(0x0220 /*WM_MDICREATE*/,wParam,lParam)
        if(lParam != 0){
            let ptr:CPointer<MDICREATESTRUCTW> = CPointer<MDICREATESTRUCTW>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
            let stu:MDICREATESTRUCTW = unsafe{ ptr.read() }
            this.owner = stu.hOwner
            this.cy = stu.cy
            this.cx = stu.cx
            this.y = stu.y
            this.x = stu.x
            this.style = stu.style
            this.szTitle = rgfWcharStrToCharStr(stu.szTitle).toString()
            this.szClass = rgfWcharStrToCharStr(stu.szClass).toString()
            this.paramL = stu.lParam
        }else{
            this.owner = CPointer<Unit>()
            this.cy = 0
            this.cx = 0
            this.y = 0
            this.x = 0
            this.style = 0
            this.szTitle = ""
            this.szClass = ""
            this.paramL = 0
        }
    }
}
public open class RgfEvMDIHwnd <: RgfEvCore{
    public let mdiHwnd:RgfHwnd
    public init (uMsg:UInt32,wParam:UInt64, lParam:Int64){
        super(uMsg,wParam,lParam)
        mdiHwnd = UIntNative(wParam)
    }
}
public open class RgfEvMDINext <: RgfEvCore{
    public let wHwnd:?RgfHwnd
    public let lHwnd:RgfHwnd
    public init (wParam:UInt64, lParam:Int64){
        super(0x0223/*WM_MDINEXT*/,wParam,lParam)
        if(wParam != 0){
            wHwnd = UIntNative(wParam)
        }else{
            wHwnd = None
        }
        lHwnd = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
    }
}
public enum RgfEmMDIDistributed {
    | Vertical
    | Horizontal
    | SkipDisabled
    | ZOrder
    public const static func e2Num(tk:RgfEmMDIDistributed):UInt8{
        return match (tk) {
            case Vertical => 0x0000
            case Horizontal => 0x0001
            case SkipDisabled => 0x0002
            case ZOrder => 0x0004
        }
    }
    public const static func num2e(num:UInt8):RgfEmMDIDistributed{
        return match (num) {
            case 0x0001 => Horizontal
            case 0x0002 => SkipDisabled
            case 0x0004 => ZOrder
            case _ => Vertical
        }
    }
    public operator func ==(right:RgfEmMDIDistributed):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmMDIDistributed):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvMDIDistributed <: RgfEvCore{
    public let mdiType:RgfEmMDIDistributed
    public init (uMsg:UInt32,wParam:UInt64, lParam:Int64){
        super(uMsg,wParam,lParam)
        mdiType = RgfEmMDIDistributed.num2e(UInt8(wParam & 0b1))
    }
}
public open class RgfEvMDISetMenu <: RgfEvCore{
    public let wHwnd:CPointer<Unit>
    public let lHwnd:CPointer<Unit>
    public init (wParam:UInt64, lParam:Int64){
        super(0x0230/*WM_MDISETMENU*/,wParam,lParam)
        wHwnd = rgfUll2Ptr(UIntNative(wParam))
        lHwnd = rgfUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))
    }
}
public open class RgfEvDropFiles <: RgfEvCore{
    public let hDropInfo:CPointer<Unit>
    public init (wParam:UInt64, lParam:Int64){
        super(0x0233/*WM_DROPFILES*/,wParam,lParam)
        hDropInfo = rgfUll2Ptr(UIntNative(wParam))
    }
}
/*
public enum RgfEmPointerDeviceChange {
    | Unknow
    | Arrival
    | Removal
    | Orientation0
    | Orientation90
    | Orientation180
    | Orientation270
    | ModeDefault
    | ModeCentered
    | MappingChange
    | Resolution
    | Origin
    | ModeAspectRatioPreserved
    public const static func e2Num(tk:RgfEmPointerDeviceChange):UInt16{
        return match (tk) {
            case Unknow => 0
            case Arrival => 0x001
            case Removal => 0x002
            case Orientation0 => 0x004
            case Orientation90 => 0x008
            case Orientation180 => 0x010
            case Orientation270 => 0x020
            case ModeDefault => 0x040
            case ModeCentered => 0x080
            case MappingChange => 0x100
            case Resolution => 0x200
            case Origin => 0x400
            case ModeAspectRatioPreserved => 0x800
        }
    }
    public const static func num2e(num:UInt16):RgfEmPointerDeviceChange{
        return match (num) {
            case 0x001 => Arrival
            case 0x002 => Removal
            case 0x004 => Orientation0
            case 0x008 => Orientation90
            case 0x010 => Orientation180
            case 0x020 => Orientation270
            case 0x040 => ModeDefault
            case 0x080 => ModeCentered
            case 0x100 => MappingChange
            case 0x200 => Resolution
            case 0x400 => Origin
            case 0x800 => ModeAspectRatioPreserved
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmPointerDeviceChange):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmPointerDeviceChange):Bool{
        return e2Num(this) != e2Num(right);
    }
}
*/
public open class RgfEvTouch <: RgfEvCore{
    public let nInputsCount:UInt32
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init (wParam:UInt64, lParam:Int64){
        super(0x0240/*WM_TOUCH*/,wParam,lParam)
        nInputsCount = UInt32(wParam)
        handle = rgfUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))
    }
}
public open class RgfEvNcPointer <: RgfEvCore{
    // 指针标识符
    public let pointerId:UInt32;
    // 位置的命中测试结果
    public let hitTest:RgfEmHitTest
    // 坐标
    public let point:RgfPoint;
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        pointerId = UInt32(LOWORD(wParam))
        hitTest = RgfEmHitTest.num2e(rgfUtilRedefBit(HIWORD(wParam)))

        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
    }
}
public open class RgfEvPointer <: RgfEvCore{
    // 指针标识符
    public let pointerId:UInt32;
    // 相关标志位
    public let flags:UInt32
    // 坐标
    public let point:RgfPoint;
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        pointerId = UInt32(LOWORD(wParam))
        flags = UInt32(HIWORD(wParam))

        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
    }
}
public enum RgfEmPointerActivate {
    | Unknow
    | Activate
    | NoActivate
    public const static func e2Num(tk:RgfEmPointerActivate):UInt8{
        return match (tk) {
            case Activate => 1
            case NoActivate => 3
            case Unknow => 0
        }
    }
    public const static func num2e(num:UInt8):RgfEmPointerActivate{
        return match (num) {
            case 1 => Activate
            case 3 => NoActivate
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmPointerActivate):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmPointerActivate):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvPointerActivate <: RgfEvCore{
    // 指针标识符
    public let pointerId:UInt32;
    // 位置的命中测试结果
    public let hitTest:RgfEmHitTest
    // 激活窗口句柄
    public let hwnd:RgfHwnd;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x024b/*WM_POINTERACTIVATE*/, wParam,lParam)
        pointerId = UInt32(LOWORD(wParam))
        hitTest = RgfEmHitTest.num2e(rgfUtilRedefBit(HIWORD(wParam)))

        hwnd = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
    }
}
public open class RgfEvPointerCaptureChanged <: RgfEvCore{
    // 指针标识符
    public let pointerId:UInt32;
    // 捕获输入的窗口句柄
    public let hwnd:RgfHwnd;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x024c/*WM_POINTERCAPTURECHANGED*/, wParam,lParam)
        pointerId = UInt32(LOWORD(wParam))

        hwnd = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
    }
}
public open class RgfEvTouchHitTesting <: RgfEvCore{
    public var pointerId:UInt32;
    public var point:RgfPoint;
    public var boundingBox:RgfRect;
    public var nonOccludedBoundingBox:RgfRect;
    public var orientation:UInt32;

    internal let ptr:CPointer<TOUCH_HIT_TESTING_INPUT>;
    internal var Obj:TOUCH_HIT_TESTING_INPUT;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x024d /*WM_TOUCHHITTESTING*/, wParam,lParam)
        ptr = CPointer<TOUCH_HIT_TESTING_INPUT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }

        pointerId = Obj.pointerId
        point = RgfPoint.toClass(Obj.point)
        boundingBox = RgfRect.toClass(Obj.boundingBox)
        nonOccludedBoundingBox = RgfRect.toClass(Obj.nonOccludedBoundingBox)
        orientation = Obj.orientation
    }
    public func postProcess(){
        Obj.pointerId = pointerId
        Obj.point = point.toStruct()
        Obj.boundingBox = boundingBox.toStruct()
        Obj.nonOccludedBoundingBox = nonOccludedBoundingBox.toStruct()
        Obj.orientation = orientation
        unsafe{ ptr.write(Obj) }
    }
}
public open class RgfEvPointerWheel <: RgfEvCore{
    // 指针标识符
    public let pointerId:UInt32;
    public let point:RgfPoint;
    public let delta:Int16;
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        pointerId = UInt32(LOWORD(wParam))
        
        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
        
        delta = rgfUtilRedefBit(HIWORD(wParam))
    }
}
public open class RgfEvImeSetContext <: RgfEvCore{
    public let active:Bool;
    public let flags:UInt32;
    @OverflowWrapping
    public init( wParam:UInt64, lParam:Int64) {
        super(0x0281/*WM_IME_SETCONTEXT*/, wParam,lParam)
        active = wParam != 0
        flags = rgfUtilRedefBit(lParam)
    }
}
public open class RgfEvImeSelect <: RgfEvCore{
    public let select:Bool;
    public let handle:CPointer<Unit>;
    @OverflowWrapping
    public init( wParam:UInt64, lParam:Int64) {
        super(0x0285/*WM_IME_SELECT*/, wParam,lParam)
        select = wParam != 0
        handle = rgfUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))
    }
}
public open class RgfEvNcMouseHit <: RgfEvCore{
    // 光标位置的命中测试结果
    public let hitTest:RgfEmHitTest
    public let point:RgfPoint;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x02A0 /*WM_NCMOUSEHOVER*/,wParam,lParam)
        hitTest = RgfEmHitTest.num2e(rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam))))

        point = RgfPoint(
            winGetLParamX(lParam),
            winGetLParamY(lParam)
        )
    }
}
public enum RgfEmWinTerminalServerState {
    | Unknow
    | ConsoleConnect
    | ConsoleDisconnect
    | RemoteConnect
    | RemoteDisconnect
    | SessionLogon
    | SessionLogoff
    | SessionLock
    | SessionUnlock
    | SessionRemoteControl
    | SessionCreate
    | SessionTerminate
    public const static func e2Num(tk:RgfEmWinTerminalServerState):UInt8{
        return match (tk) {
            case Unknow => 0x0
            case ConsoleConnect => 0x1
            case ConsoleDisconnect => 0x2
            case RemoteConnect => 0x3
            case RemoteDisconnect => 0x4
            case SessionLogon => 0x5
            case SessionLogoff => 0x6
            case SessionLock => 0x7
            case SessionUnlock => 0x8
            case SessionRemoteControl => 0x9
            case SessionCreate => 0xa
            case SessionTerminate => 0xb
        }
    }
    public const static func num2e(num:UInt8):RgfEmWinTerminalServerState{
        return match (num) {
            case 0x1 => ConsoleConnect
            case 0x2 => ConsoleDisconnect
            case 0x3 => RemoteConnect
            case 0x4 => RemoteDisconnect
            case 0x5 => SessionLogon
            case 0x6 => SessionLogoff
            case 0x7 => SessionLock
            case 0x8 => SessionUnlock
            case 0x9 => SessionRemoteControl
            case 0xa => SessionCreate
            case 0xb => SessionTerminate
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmWinTerminalServerState):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmWinTerminalServerState):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvWtsSessionChange <: RgfEvCore{
    // 光标位置的命中测试结果
    public let state:RgfEmWinTerminalServerState
    public let sessionId:UInt32;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x02B1 /*WM_WTSSESSION_CHANGE*/,wParam,lParam)
        state = RgfEmWinTerminalServerState.num2e(UInt8(wParam))

        sessionId = rgfUtilRedefBit(lParam)
    }
}
public open class RgfEvDpiChanged <: RgfEvCore{
    public let dpiX:UInt32;
    public let dpiY:UInt32;
    public let rect:RgfRect

    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x02e0 /*WM_DPICHANGED*/, wParam,lParam)
        dpiX = UInt32(LOWORD(rgfUtilRedefBit(wParam)))
        dpiY = UInt32(HIWORD(rgfUtilRedefBit(wParam)))
        let ptr:CPointer<RECT> = CPointer<RECT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        let Obj:RECT = unsafe{ ptr.read() }
        rect = RgfRect.toClass(Obj)
    }
}
public open class RgfEvGetDpiScaledSize <: RgfEvCore{
    public let dpi:UInt32;
    public let size:RgfSize

    internal let ptr:CPointer<SIZE>;
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x02e4 /*WM_GETDPISCALEDSIZE*/, wParam,lParam)
        dpi = UInt32(wParam)

        ptr = CPointer<SIZE>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        size = RgfSize.toClass(unsafe{ ptr.read() })
    }
    public func postProcess(){
        unsafe{ ptr.write(size.toStruct()) }
    }
}
public enum RgfEmClipboardFormat {
    | Unknow
    | Text
    | Bitmap
    | MetafilePict
    | Sylk
    | Dif
    | Tiff
    | OemText
    | Dib
    | Palette
    | PenData
    | Riff
    | Wave
    | UnicodeText
    | EnhMetafile
    | Hdrop
    | Locale
    | DibV5
    | OwnerDisplay
    | DspText
    | DspBitmap
    | DspMetafilePict
    | DspEnhMetafile
    | PrivateFirst
    | PrivateLast
    | GdiObjFirst
    | GdiObjLast
    public const static func e2Num(tk:RgfEmClipboardFormat):UInt16{
        return match (tk) {
            case Unknow => 0
            case Text => 1
            case Bitmap => 2
            case MetafilePict => 3
            case Sylk => 4
            case Dif => 5
            case Tiff => 6
            case OemText => 7
            case Dib => 8
            case Palette => 9
            case PenData => 10
            case Riff => 11
            case Wave => 12
            case UnicodeText => 13
            case EnhMetafile => 14
            case Hdrop => 15
            case Locale => 16
            case DibV5 => 17
            case OwnerDisplay => 0x0080
            case DspText => 0x0081
            case DspBitmap => 0x0082
            case DspMetafilePict => 0x0083
            case DspEnhMetafile => 0x008E
            case PrivateFirst => 0x0200
            case PrivateLast => 0x02FF
            case GdiObjFirst => 0x0300
            case GdiObjLast => 0x03FF
        }
    }
    public const static func num2e(num:UInt16):RgfEmClipboardFormat{
        return match (num) {
            case 1 => Text
            case 2 => Bitmap
            case 3 => MetafilePict
            case 4 => Sylk
            case 5 => Dif
            case 6 => Tiff
            case 7 => OemText
            case 8 => Dib
            case 9 => Palette
            case 10 => PenData
            case 11 => Riff
            case 12 => Wave
            case 13 => UnicodeText
            case 14 => EnhMetafile
            case 15 => Hdrop
            case 16 => Locale
            case 17 => DibV5
            case 0x0080 => OwnerDisplay
            case 0x0081 => DspText
            case 0x0082 => DspBitmap
            case 0x0083 => DspMetafilePict
            case 0x008E => DspEnhMetafile
            case 0x0200 => PrivateFirst
            case 0x02FF => PrivateLast
            case 0x0300 => GdiObjFirst
            case 0x03FF => GdiObjLast
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmClipboardFormat):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmClipboardFormat):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvRenderFormat <: RgfEvCore{
    public let format:RgfEmClipboardFormat
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0305 /*WM_RENDERFORMAT*/,wParam,lParam)
        format = RgfEmClipboardFormat.num2e(UInt16(wParam))
    }
}
public open class RgfEvPaintClipboard <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let handle:CPointer<Unit>
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0309 /*WM_PAINTCLIPBOARD*/,wParam,lParam)
        hwnd = UIntNative(wParam)

        handle = rgfUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))
    }
}
public open class RgfEvScrollClipboard <: RgfEvCore{
    // 滚动条代码
    public let sbCode:RgfEmScrollCode
    // 滚动条值
    public let pos:?UInt32
    // 发送源控件句柄，可能为空
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(uMsg:UInt32, wParam:UInt64, lParam:Int64) {
        super(uMsg,wParam,lParam)
        hwnd = UIntNative(wParam)

        sbCode = RgfEmScrollCode.num2e(UInt8(LOWORD(rgfUtilRedefBit<Int64,UInt64>(lParam))))
        pos = match(sbCode){
            case ThumbPosition => UInt32(HIWORD(rgfUtilRedefBit<Int64,UInt64>(lParam)))
            case _ => None
        }
        
    }
}
public open class RgfEvSizeClipboard <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let handle:CPointer<Unit>

    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x030B /*WM_SIZECLIPBOARD*/, wParam,lParam)
        hwnd = UIntNative(wParam)

        handle = rgfUll2Ptr(UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam)))
    }
}
public open class RgfEvAskCbFormatName <: RgfEvCore{
    public var name:String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x030C /*WM_ASKCBFORMATNAME*/, wParam,lParam)
        name = ""
    }
    public func postProcess(){
        // 将传回的字符串按要求复制入指针
        let strPtr:LPWSTR = LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        let min = min(rgfUtilRedefBit(wParam),name.size / 2 + 1)
        let strTmp:LPWSTR = rgfStrToWcharStr(name)
        for(e in 0..(min - 1)){
            unsafe{ strPtr.write(e,strTmp.read(e)) }
        }
        if(min > 0){
            unsafe{ strPtr.write(min - 1,0) }
        }
        unsafe{
            rApiReleaseWcharStr(strTmp)
        }
    }
}
public open class RgfEvChangeCbChain <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let nextHwnd:?RgfHwnd

    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x030F /*WM_QUERYNEWPALETTE*/, wParam,lParam)
        hwnd = UIntNative(wParam)
        if(lParam != 0){
            nextHwnd = UIntNative(rgfUtilRedefBit<Int64,UInt64>(lParam))
        }else{
            nextHwnd = None
        }
        
    }
}
public open class RgfEvPallette <: RgfEvCore{
    public let hwnd:RgfHwnd
    @OverflowWrapping
    public init(uMsg:UInt32,wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        hwnd = UIntNative(wParam)
    }
}
public enum RgfEmHotKeyId {
    | Unknow
    | SnapWindow
    | SnapDesktop
    public const static func e2Num(tk:RgfEmHotKeyId):Int8{
        return match (tk) {
            case Unknow => 0
            case SnapWindow => -1
            case SnapDesktop => -2
        }
    }
    public const static func num2e(num:Int8):RgfEmHotKeyId{
        return match (num) {
            case -1 => SnapWindow
            case -2 => SnapDesktop
            case _ => Unknow
        }
    }
    public operator func ==(right:RgfEmHotKeyId):Bool{
        return e2Num(this) == e2Num(right);
    }
    public operator func !=(right:RgfEmHotKeyId):Bool{
        return e2Num(this) != e2Num(right);
    }
}
public open class RgfEvHotKey <: RgfEvCore{
    public let hotKeyId:RgfEmHotKeyId
    public let keyFlags:UInt32
    public let key:RgfEmKey
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0312/*WM_HOTKEY*/, wParam,lParam)
        hotKeyId = RgfEmHotKeyId.num2e(Int8(rgfUtilRedefBit<UInt64,Int64>(wParam)))

        keyFlags = rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
        key = RgfEmKey.num2e(rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam))))
    }
}
public open class RgfEvPrint <: RgfEvCore{
    public let hdc:RgfHdc
    public let flags:UInt32
    @OverflowWrapping
    public init(uMsg:UInt32,wParam:UInt64, lParam:Int64) {
        super(uMsg, wParam,lParam)
        hdc = UIntNative(wParam)
        flags = UInt32(lParam)
    }
}
public open class RgfEvAppCommand <: RgfEvCore{
    public let hwnd:RgfHwnd
    public let flags:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0319 /*WM_APPCOMMAND*/, wParam,lParam)
        hwnd = UIntNative(wParam)
        flags = rgfUtilRedefBit(lParam)
    }
}
public open class RgfEvDwmNcRenderingChanged <: RgfEvCore{
    public let isRendering:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x031f /*WM_DWMNCRENDERINGCHANGED*/, wParam,lParam)
        isRendering = wParam != 0
    }
}
public open class RgfEvDwmColorizationColorChanged <: RgfEvCore{
    // 0xAARRGGBB 
    public let colorizationColor:UInt32
    public let opacity:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/, wParam,lParam)
        colorizationColor = UInt32(wParam)
        opacity = lParam != 0
    }
}
public open class RgfEvDwmWindowMaximizedChange <: RgfEvCore{
    public let isMaximized:Bool
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/, wParam,lParam)
        isMaximized = wParam != 0
    }
}
public open class RgfEvDwmSendIconicThumbnail <: RgfEvCore{
    public let width:UInt32
    public let height:UInt32
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/, wParam,lParam)
        width = rgfUtilRedefBit(HIWORD(rgfUtilRedefBit(lParam)))
        height = rgfUtilRedefBit(LOWORD(rgfUtilRedefBit(lParam)))
    }
}
public open class RgfEvGetTitleBarInfoEx <: RgfEvCore{
    public var titleBar:RgfRect;
    public var state:Array<UInt32>
    public var rect:Array<RgfRect>

    internal let ptr:CPointer<TITLEBARINFOEX>;
    internal var Obj:TITLEBARINFOEX;
    public init(wParam:UInt64, lParam:Int64) {
        super(0x033f /*WM_GETTITLEBARINFOEX*/,wParam,lParam)
        ptr = CPointer<TITLEBARINFOEX>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        Obj = unsafe{ ptr.read() }
        let tmp = Box(Obj)

        titleBar = RgfRect.toClass(Obj.rcTitleBar)
        state = Array(6,{idx=>tmp.value.rgstate[idx]})
        rect = Array(6,{idx=>RgfRect.toClass(tmp.value.rgrect[idx])})
    }
    public func postProcess(){
        Obj.cbSize = 140 //sizeof(TITLEBARINFOEX)
        Obj.rcTitleBar = titleBar.toStruct()
        for(i in 0..6){
            Obj.rgstate[i] = state[i]
        }
        for(i in 0..6){
            Obj.rgrect[i] = rect[i].toStruct()
        }
        unsafe{ ptr.write(Obj) }
    }
}



public interface IEventMethod{
    /**
    *  @brief 方法 - 调用窗口过程
    *  @param uMsg      窗口消息
    *  @param wParam    参数
    *  @param lParam    参数
    *  @return Int64 返回值 , Bool 是否被自定义事件方法处理
    *  @note 凡是通过此函数传递的消息都会触发相关的方法
    */
    func callEvent(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):?Int64{
        let retvTmp:(Int64,Bool) = match (uMsg) {
            case 0x0001 /*WM_CREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0001,wParam,lParam)
                let retv = onCreate(eObj)
                return (if(retv){0}else{-1},eObj.isOverride)
            }
            case 0x0002 /*WM_DESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0002,wParam,lParam)
                onDestroy(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0003 /*WM_MOVE*/ =>{=>
                let eObj:RgfEvMove = RgfEvMove(wParam,lParam)
                onMove(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0005 /*WM_SIZE*/ =>{=>
                let eObj:RgfEvSize = RgfEvSize(wParam,lParam)
                onSize(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0006 /*WM_ACTIVATE*/ =>{=>
                let eObj:RgfEvActivate = RgfEvActivate(wParam,lParam)
                onActivate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0007 /*WM_SETFOCUS*/ =>{=>
                let eObj:RgfEvSetFocus = RgfEvSetFocus(wParam,lParam)
                onSetFocus(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
                let eObj:RgfEvKillFocus = RgfEvKillFocus(wParam,lParam)
                onKillFocus(eObj)
                return (0,eObj.isOverride)
            }
            case 0x000A /*WM_ENABLE*/ =>{=>
                let eObj:RgfEvEnable = RgfEvEnable(wParam,lParam)
                onEnable(eObj)
                return (0,eObj.isOverride)
            }
            case 0x000B /*WM_SETREDRAW*/ =>{=>
                let eObj:RgfEvSetRedraw = RgfEvSetRedraw(wParam,lParam)
                onSetRedraw(eObj)
                return (0,eObj.isOverride)
            }
            case 0x000C /*WM_SETTEXT*/ =>{=>
                let eObj:RgfEvSetText = RgfEvSetText(wParam,lParam)
                let retv:Bool = onSetText(eObj)
                return (Int64(if(retv){1}else{0}),eObj.isOverride)
            }
            case 0x000D /*WM_GETTEXT*/ =>{=>
                let eObj:RgfEvGetText = RgfEvGetText(wParam,lParam)
                var retv:Int64 = onGetText(eObj)
                if(eObj.isOverride){
                    retv = eObj.postProcess(retv)
                }
                return (retv,eObj.isOverride)
            }
            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x000E,wParam,lParam)
                let retv:Int64 = onGetTextlength(eObj)
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0010 /*WM_CLOSE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0010,wParam,lParam)
                onCloss(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
                let eObj:RgfEvQueryEndSession = RgfEvQueryEndSession(wParam,lParam)
                let retv:Int64 = if(onQueryEndSession(eObj)){1}else{0}
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0013,wParam,lParam)
                let retv:Int64 = if(onQueryOpen(eObj)){1}else{0}
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0016 /*WM_ENDSESSION*/ =>{=>
                let eObj:RgfEvEndSession = RgfEvEndSession(wParam,lParam)
                onEndSession(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0015,wParam,lParam)
                onSysColorChange(eObj)
                return (0,false/*eObj.isOverride*/) // <-- 作为通知，始终具备传递属性
            }
            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
                let eObj:RgfEvShow = RgfEvShow(wParam,lParam)
                onShowWindow(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
                let eObj:RgfEvSettingChange = RgfEvSettingChange(wParam,lParam)
                onSettingChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
                let eObj:RgfEvDevModeChange = RgfEvDevModeChange(wParam,lParam)
                onDevModeChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
                let eObj:RgfEvActivateApp = RgfEvActivateApp(wParam,lParam)
                onActivateApp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001D /*WM_FONTCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001D,wParam,lParam)
                onFontChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001E /*WM_TIMECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001E,wParam,lParam)
                onTimeChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x001F /*WM_CANCELMODE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001F,wParam,lParam)
                onCancelMode(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0020 /*WM_SETCURSOR*/ =>{=>
                let eObj:RgfEvSetCursor = RgfEvSetCursor(wParam,lParam)
                onSetCursor(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
                let eObj:RgfEvMouseActivate = RgfEvMouseActivate(wParam,lParam)
                let retv:UInt8 = RgfEmMouseActivate.e2Num(onMouseActivate(eObj))
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0022,wParam,lParam)
                onChildActivate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0023,wParam,lParam)
                onQueueSync(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
                let eObj:RgfEvGetMinMaxInfo = RgfEvGetMinMaxInfo(wParam,lParam)
                onGetMinMaxInfo(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (0,eObj.isOverride)
            }
            case 0x0028 /*WM_NEXTDLGCTL*/ =>{=>
                let eObj:RgfEvNextDlgCtl = RgfEvNextDlgCtl(wParam,lParam)
                onNextDlgCtl(eObj)
                return (0,eObj.isOverride)
            }
            case 0x002B /*WM_DRAWITEM*/ =>{=>
                let eObj:RgfEvDrawItem = RgfEvDrawItem(wParam,lParam)
                let retv = onDrawItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x002C /*WM_MEASUREITEM*/ =>{=>
                let eObj:RgfEvMeasureItem = RgfEvMeasureItem(wParam,lParam)
                let retv = onMeasureItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x002D /*WM_DELETEITEM*/ =>{=>
                let eObj:RgfEvDeleteItem = RgfEvDeleteItem(wParam,lParam)
                let retv = onDeleteItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x002E /*WM_VKEYTOITEM*/ =>{=>
                let eObj:RgfEvVKeyToItem = RgfEvVKeyToItem(wParam,lParam)
                let retv = onVKeyToItem(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0030 /*WM_SETFONT*/ =>{=>
                let eObj:RgfEvSetFont = RgfEvSetFont(wParam,lParam)
                onSetFont(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0031 /*WM_GETFONT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0031,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onGetFont(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0032 /*WM_SETHOTKEY*/ =>{=>
                let eObj:RgfEvSetHotKey = RgfEvSetHotKey(wParam,lParam)
                let retv = onSetHotKey(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0033 /*WM_GETHOTKEY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0033,wParam,lParam)
                let retv = onGetHotKey(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0037 /*WM_QUERYDRAGICON*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0037,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onQueryDragIcon(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0039 /*WM_COMPAREITEM*/ =>{=>
                let eObj:RgfEvCompareItem = RgfEvCompareItem(wParam,lParam)
                let retv:Int64 = Int64(RgfEmCompare.e2Num(onCompareItem(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (retv,eObj.isOverride)
            }
            case 0x003D /*WM_GETOBJECT*/ =>{=>
                let eObj:RgfEvGetObject = RgfEvGetObject(wParam,lParam)
                let retv = onGetObject(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0041 /*WM_COMPACTING*/ =>{=>
                let eObj:RgfEvCompacting = RgfEvCompacting(wParam,lParam)
                onCompacting(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0046 /*WM_WINDOWPOSCHANGING*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0046, wParam,lParam)
                onWindowPosChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (0,eObj.isOverride)
            }
            case 0x0047 /*WM_WINDOWPOSCHANGED*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0047, wParam,lParam)
                onWindowPosChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x004A /*WM_COPYDATA*/ =>{=>
                let eObj:RgfEvCopyData = RgfEvCopyData(wParam,lParam)
                let retv = onCopyData(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x004E /*WM_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x004E,wParam,lParam)
                let retv = onNotify(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0050 /*WM_INPUTLANGCHANGEREQUEST*/ =>{=>
                let eObj:RgfEvInputLangChangeRequest = RgfEvInputLangChangeRequest(wParam,lParam)
                onInputLangChangeRequest(eObj)
                return (0,false/*eObj.isOverride*/) // <-- 作为通知，始终具备传递属性
            }
            case 0x0051 /*WM_INPUTLANGCHANGE*/ =>{=>
                let eObj:RgfEvInputLangChange = RgfEvInputLangChange(wParam,lParam)
                onInputLangChange(eObj)
                return (if(eObj.isOverride){1}else{0},eObj.isOverride)
            }
            case 0x0052 /*WM_TCARD*/ =>{=>
                let eObj:RgfEvTCard = RgfEvTCard(wParam,lParam)
                onTCard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0053 /*WM_HELP*/ =>{=>
                let eObj:RgfEvHelp = RgfEvHelp(wParam,lParam)
                onHelp(eObj)
                return (1,eObj.isOverride)
            }
            case 0x0055 /*WM_NOTIFYFORMAT*/ =>{=>
                let eObj:RgfEvNotifyFormat = RgfEvNotifyFormat(wParam,lParam)
                let retv:Int64 = Int64(RgfEmNotifyRtv.e2Num(onNotifyFormat(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x007B /*WM_CONTEXTMENU*/ =>{=>
                let eObj:RgfEvContextMenu = RgfEvContextMenu(wParam,lParam)
                onContextMenu(eObj)
                return (0,eObj.isOverride)
            }
            case 0x007C /*WM_STYLECHANGING*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007C,wParam,lParam)
                onStyleChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (0,eObj.isOverride)
            }
            case 0x007D /*WM_STYLECHANGED*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007D,wParam,lParam)
                onStyleChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x007E /*WM_DISPLAYCHANGE*/ =>{=>
                let eObj:RgfEvDisplayChange = RgfEvDisplayChange(wParam,lParam)
                onDisplayChange(eObj)
                return (0,false/*eObj.isOverride*/) // <-- 作为通知，始终具备传递属性
            }
            case 0x007F /*WM_GETICON*/ =>{=>
                let eObj:RgfEvGetIcon = RgfEvGetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onGetIcon(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0080 /*WM_SETICON*/ =>{=>
                let eObj:RgfEvSetIcon = RgfEvSetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onSetIcon(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0081 /*WM_NCCREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0081,wParam,lParam)
                let retv = onNCCreate(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0082 /*WM_NCDESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0082,wParam,lParam)
                onNCDestroy(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0083 /*WM_NCCALCSIZE*/ =>{=>
                // TODO 此处结构可以被优化
                let eObj:RgfEvCalcSize = RgfEvCalcSize(wParam,lParam)
                let retv = onCalcSize(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (retv,eObj.isOverride)
            }
            case 0x0084 /*WM_NCHITTEST*/ =>{=>
                let eObj:RgfEvNcHitTest = RgfEvNcHitTest(wParam,lParam)
                let retv = Int64(RgfEmHitTest.e2Num(onNcHitTest(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x0085 /*WM_NCPAINT*/ =>{=>
                let eObj:RgfEvNcPaint = RgfEvNcPaint(hwnd,wParam,lParam)
                onNcPaint(eObj)
                eObj.postProcess(hwnd)
                return (0,eObj.isOverride)
            }
            case 0x0086 /*WM_NCACTIVATE*/ =>{=>
                let eObj:RgfEvNcActivate = RgfEvNcActivate(wParam,lParam)
                let retv = onNcActivate(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0087 /*WM_GETDLGCODE*/ =>{=>
                let eObj:RgfEvGetDlgCode = RgfEvGetDlgCode(wParam,lParam)
                let retv = onGetDlgCode(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (retv,eObj.isOverride)
            }
            case 0x0088 /*WM_SYNCPAINT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0088,wParam,lParam)
                let retv = onSyncPaint(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x00A0 /*WM_NCMOUSEMOVE*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A0,wParam,lParam)
                onNcMouseMove(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A1 /*WM_NCLBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A1,wParam,lParam)
                onNcLButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A2 /*WM_NCLBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A2,wParam,lParam)
                onNcLButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A3 /*WM_NCLBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A3,wParam,lParam)
                onNcLButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A4 /*WM_NCRBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A4,wParam,lParam)
                onNcRButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A5 /*WM_NCRBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A5,wParam,lParam)
                onNcRButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A6 /*WM_NCRBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A6,wParam,lParam)
                onNcRButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A7 /*WM_NCMBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A7,wParam,lParam)
                onNcMButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A8 /*WM_NCMBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A8,wParam,lParam)
                onNcMButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00A9 /*WM_NCMBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A9,wParam,lParam)
                onNcMButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00AB /*WM_NCXBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AB,wParam,lParam)
                onNcXButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00AC /*WM_NCXBUTTONUP*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AC,wParam,lParam)
                onNcXButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00AD /*WM_NCXBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AD,wParam,lParam)
                onNcXButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00FE /*WM_INPUT_DEVICE_CHANGE*/ =>{=>
                let eObj:RgfEvInputDeviceChange = RgfEvInputDeviceChange(wParam,lParam)
                onInputDeviceChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x00FF /*WM_INPUT*/ =>{=>
                let eObj:RgfEvInput = RgfEvInput(wParam,lParam)
                onInput(eObj)
                return (0,false/*eObj.isOverride*/) // <-- 此事件要求始终传递，以便执行清理
            }
            case 0x0100 /*WM_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0100,wParam,lParam)
                onKeyDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0101 /*WM_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0101,wParam,lParam)
                onKeyUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0102 /*WM_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0102,wParam,lParam)
                onChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0103 /*WM_DEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0103,wParam,lParam)
                onDeadChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0104 /*WM_SYSKEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0104,wParam,lParam)
                onSysKeyDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0105 /*WM_SYSKEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0105,wParam,lParam)
                onSysKeyUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0106 /*WM_SYSCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0106,wParam,lParam)
                onSysChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0107 /*WM_SYSDEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0107,wParam,lParam)
                onSysDeadChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0109 /*WM_UNICHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0109,wParam,lParam)
                onUniChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x010D /*WM_IME_STARTCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010D,wParam,lParam)
                onImeStartComposition(eObj)
                return (0,eObj.isOverride)
            }
            case 0x010E /*WM_IME_ENDCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010E,wParam,lParam)
                onImeEndComposition(eObj)
                return (0,eObj.isOverride)
            }
            case 0x010F /*WM_IME_COMPOSITION*/ =>{=>
                let eObj:RgfEvImeComposition = RgfEvImeComposition(wParam,lParam)
                onImeComposition(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0110 /*WM_INITDIALOG*/ =>{=>
                let eObj:RgfEvInitDialog = RgfEvInitDialog(wParam,lParam)
                let retv = onInitDialog(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0111 /*WM_COMMAND*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0111,wParam,lParam)
                let retv = onCommand(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0112 /*WM_SYSCOMMAND*/ =>{=>
                let eObj:RgfEvSysCommand = RgfEvSysCommand(wParam,lParam)
                let retv = onSysCommand(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0113 /*WM_TIMER*/ =>{=>
                let eObj:RgfEvTimer = RgfEvTimer(wParam,lParam)
                onTimer(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0114 /*WM_HSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0114,wParam,lParam)
                onHScroll(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0115 /*WM_VSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0115,wParam,lParam)
                onVScroll(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0116 /*WM_INITMENU*/ =>{=>
                let eObj:RgfEvInitMenu = RgfEvInitMenu(wParam,lParam)
                onInitMenu(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0117 /*WM_INITMENUPOPUP*/ =>{=>
                let eObj:RgfEvInitMenuPopup = RgfEvInitMenuPopup(wParam,lParam)
                onInitMenuPopup(eObj)
                return (0,eObj.isOverride)
            }
            case 0x011F /*WM_MENUSELECT*/ =>{=>
                let eObj:RgfEvMenuSelect = RgfEvMenuSelect(wParam,lParam)
                onMenuSelect(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0119 /*WM_GESTURE*/ =>{=>
                let eObj:RgfEvGesture = RgfEvGesture(wParam,lParam)
                onGesture(eObj)
                return (0,eObj.isOverride)
            }
            case 0x011A /*WM_GESTURENOTIFY*/ =>{=>
                let eObj:RgfEvGestureNotify = RgfEvGestureNotify(wParam,lParam)
                onGestureNotify(eObj)
                return (0,false/*eObj.isOverride*/) // 本消息始终应该从 DefWindowProc 返回值
            }
            case 0x0120 /*WM_MENUCHAR*/ =>{=>
                let eObj:RgfEvMenuChar = RgfEvMenuChar(wParam,lParam)
                let retv = Int64(RgfEmMenuCharRet.e2Num(onMenuChar(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x0121 /*WM_ENTERIDLE*/ =>{=>
                let eObj:RgfEvEnterIdle = RgfEvEnterIdle(wParam,lParam)
                onEnterIdle(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0122 /*WM_MENURBUTTONUP*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0122, wParam,lParam)
                onMenuRButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0123 /*WM_MENUDRAG*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0123, wParam,lParam)
                let retv = Int64(RgfEmMenuDragRet.e2Num(onMenuDrag(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x0124 /*WM_MENUGETOBJECT*/ =>{=>
                let eObj:RgfEvMenuGetObject = RgfEvMenuGetObject(wParam,lParam)
                let retv = Int64(RgfEmMenuGetObjectRet.e2Num(onMenuGetObject(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (retv,eObj.isOverride)
            }
            case 0x0125 /*WM_UNINITMENUPOPUP*/ =>{=>
                let eObj:RgfEvUnInitMenuPopup = RgfEvUnInitMenuPopup(wParam,lParam)
                onUnInitMenuPopup(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0126 /*WM_MENUCOMMAND*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0126, wParam,lParam)
                onMenuCommand(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0127 /*WM_CHANGEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0127,wParam,lParam)
                onChangeUIState(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0128 /*WM_UPDATEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0128,wParam,lParam)
                onUpdateUIState(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0129 /*WM_QUERYUISTATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0129,wParam,lParam)
                let retv = onQueryUIState(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0132 /*WM_CTLCOLORMSGBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0132 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorMsgBox(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0133 /*WM_CTLCOLOREDIT*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0133 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorEdit(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0134 /*WM_CTLCOLORLISTBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0134 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorListBox(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0135 /*WM_CTLCOLORBTN*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0135 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorBtn(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0136 /*WM_CTLCOLORDLG*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0136 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorDlg(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0137 /*WM_CTLCOLORSCROLLBAR*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0137 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorScrollBar(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0138 /*WM_CTLCOLORSTATIC*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0138 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorStatic(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0200 /*WM_MOUSEMOVE*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0200,wParam,lParam)
                onMouseMove(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0201 /*WM_LBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0201,wParam,lParam)
                onLButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0202 /*WM_LBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0202,wParam,lParam)
                onLButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0203 /*WM_LBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0203,wParam,lParam)
                onLButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0204 /*WM_RBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0204,wParam,lParam)
                onRButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0205 /*WM_RBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0205,wParam,lParam)
                onRButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0206 /*WM_RBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0206,wParam,lParam)
                onRButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0207 /*WM_MBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0207,wParam,lParam)
                onMButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0208 /*WM_MBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0208,wParam,lParam)
                onMButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0209 /*WM_MBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0209,wParam,lParam)
                onMButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x020A /*WM_MOUSEWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020A,wParam,lParam)
                onMouseWheel(eObj)
                return (0,eObj.isOverride)
            }
            case 0x020B /*WM_XBUTTONDOWN*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020B,wParam,lParam)
                onXButtonDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x020C /*WM_XBUTTONUP*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020C,wParam,lParam)
                onXButtonUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x020D /*WM_XBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020D,wParam,lParam)
                onXButtonDblClk(eObj)
                return (0,eObj.isOverride)
            }
            case 0x020E /*WM_MOUSEHWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020E,wParam,lParam)
                onMouseHWheel(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0210 /*WM_PARENTNOTIFY*/ =>{=>
                let eObj:RgfEvParentNotify = RgfEvParentNotify(wParam,lParam)
                onParentNotify(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0211 /*WM_ENTERMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0211,wParam,lParam)
                onEnterMenuLoop(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0212 /*WM_EXITMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0212,wParam,lParam)
                onExitMenuLoop(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0213 /*WM_NEXTMENU*/ =>{=>
                let eObj:RgfEvNextMenu = RgfEvNextMenu(wParam,lParam)
                onNextMenu(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (0,eObj.isOverride)
            }
            case 0x0214 /*WM_SIZING*/ =>{=>
                let eObj:RgfEvSizing = RgfEvSizing(wParam,lParam)
                onSizing(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (1,eObj.isOverride)
            }
            case 0x0215 /*WM_CAPTURECHANGED*/ =>{=>
                let eObj:RgfEvCaptureChanged = RgfEvCaptureChanged(wParam,lParam)
                onCaptureChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0216 /*WM_MOVING*/ =>{=>
                let eObj:RgfEvMoving = RgfEvMoving(wParam,lParam)
                onMoving(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (1,eObj.isOverride)
            }
            case 0x0218 /*WM_POWERBROADCAST*/ =>{=>
                let eObj:RgfEvPowerBroadcast = RgfEvPowerBroadcast(wParam,lParam)
                onPowerBroadcast(eObj)
                return (1,eObj.isOverride)
            }
            case 0x0219 /*WM_DEVICECHANGE*/ =>{=>
                let eObj:RgfEvDeviceChange = RgfEvDeviceChange(wParam,lParam)
                let retv = onDeviceChange(eObj)
                return (if(retv){1}else{0x424D5144/*BROADCAST_QUERY_DENY*/},eObj.isOverride)
            }
            case 0x0220 /*WM_MDICREATE*/ =>{=>
                let eObj:RgfEvMDICreate = RgfEvMDICreate(wParam,lParam)
                let retv = onMDICreate(eObj)
                return if(retv){(1,false/*为真时向默认程序传递*/)}else{(0,true)}
            }
            case 0x0221 /*WM_MDIDESTROY*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0221,wParam,lParam)
                onMDIDestroy(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0222 /*WM_MDIACTIVATE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0222,wParam,lParam)
                onMDIActivate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0223 /*WM_MDIRESTORE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0223,wParam,lParam)
                onMDIRestore(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0224 /*WM_MDINEXT*/ =>{=>
                let eObj:RgfEvMDINext = RgfEvMDINext(wParam,lParam)
                onMDINext(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0225 /*WM_MDIMAXIMIZE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0225,wParam,lParam)
                onMDIMaximize(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0226 /*WM_MDITILE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0226,wParam,lParam)
                let retv = onMDITile(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0227 /*WM_MDICASCADE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0227,wParam,lParam)
                let retv = onMDICascade(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0228 /*WM_MDIICONARRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0228,wParam,lParam)
                onMDIIconArrange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0229 /*WM_MDIGETACTIVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0229,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDIGetActive(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x0230 /*WM_MDISETMENU*/ =>{=>
                let eObj:RgfEvMDISetMenu = RgfEvMDISetMenu(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDISetMenu(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x0231 /*WM_ENTERSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0231,wParam,lParam)
                onEnterSizeMove(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0232 /*WM_EXITSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0232,wParam,lParam)
                onExitSizeMove(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0233 /*WM_DROPFILES*/ =>{=>
                let eObj:RgfEvDropFiles = RgfEvDropFiles(wParam,lParam)
                onDropFiles(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0234 /*WM_MDIREFRESHMENU*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0234,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDIRefreshMenu(eObj).toUIntNative()))
                return (retv,eObj.isOverride)
            }
            case 0x238 /*WM_POINTERDEVICECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x238,wParam,lParam)
                onPointerDeviceChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x239 /*WM_POINTERDEVICEINRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x239,wParam,lParam)
                onPointerDeviceInRange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x23a /*WM_POINTERDEVICEOUTOFRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x23a,wParam,lParam)
                onPointerDeviceOutOfRange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0240 /*WM_TOUCH*/ =>{=>
                let eObj:RgfEvTouch = RgfEvTouch(wParam,lParam)
                onTouch(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0241 /*WM_NCPOINTERUPDATE*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0241,wParam,lParam)
                onNcPointerUpdate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0242 /*WM_NCPOINTERDOWN*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0242,wParam,lParam)
                onNcPointerDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0243 /*WM_NCPOINTERUP*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0243,wParam,lParam)
                onNcPointerUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0245 /*WM_POINTERUPDATE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0245,wParam,lParam)
                onPointerUpdate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0246 /*WM_POINTERDOWN*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0246,wParam,lParam)
                onPointerDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0247 /*WM_POINTERUP*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                onPointerUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0249 /*WM_POINTERENTER*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                onPointerEnter(eObj)
                return (0,eObj.isOverride)
            }
            case 0x024a /*WM_POINTERLEAVE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x024a,wParam,lParam)
                onPointerLeave(eObj)
                return (0,eObj.isOverride)
            }
            case 0x024b /*WM_POINTERACTIVATE*/ =>{=>
                let eObj:RgfEvPointerActivate = RgfEvPointerActivate(wParam,lParam)
                let retv = Int64(RgfEmPointerActivate.e2Num(onPointerActivate(eObj)))
                return (retv,eObj.isOverride)
            }
            case 0x024c /*WM_POINTERCAPTURECHANGED*/ =>{=>
                let eObj:RgfEvPointerCaptureChanged = RgfEvPointerCaptureChanged(wParam,lParam)
                onPointerCaptureChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x024d /*WM_TOUCHHITTESTING*/ =>{=>
                let eObj:RgfEvTouchHitTesting = RgfEvTouchHitTesting(wParam,lParam)
                let retv = onTouchHitTesting(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (retv,eObj.isOverride)
            }
            case 0x024e /*WM_POINTERWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024e,wParam,lParam)
                onPointerWheel(eObj)
                return (0,eObj.isOverride)
            }
            case 0x024f /*WM_POINTERHWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024f,wParam,lParam)
                onPointerHWheel(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0250 /*DM_POINTERHITTEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0250,wParam,lParam)
                onPointerHitTest(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0251 /*WM_POINTERROUTEDTO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0251,wParam,lParam)
                onPointerRoutedTo(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0252 /*WM_POINTERROUTEDAWAY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0252,wParam,lParam)
                onPointerRoutedAway(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0253 /*WM_POINTERROUTEDRELEASED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0253,wParam,lParam)
                onPointerRoutedReleased(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0281 /*WM_IME_SETCONTEXT*/ =>{=>
                let eObj:RgfEvImeSetContext = RgfEvImeSetContext(wParam,lParam)
                let retv = onImeSetContext(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0282 /*WM_IME_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0282,wParam,lParam)
                let retv = onImeNotify(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0283 /*WM_IME_CONTROL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0283,wParam,lParam)
                let retv = onImeControl(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0284 /*WM_IME_COMPOSITIONFULL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0284,wParam,lParam)
                onImeCompositionFull(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0285 /*WM_IME_SELECT*/ =>{=>
                let eObj:RgfEvImeSelect = RgfEvImeSelect(wParam,lParam)
                onImeSelect(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0286 /*WM_IME_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0286,wParam,lParam)
                onImeChar(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0288 /*WM_IME_REQUEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0288,wParam,lParam)
                let retv = onImeRequest(eObj)
                return (retv,eObj.isOverride)
            }
            case 0x0290 /*WM_IME_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0290,wParam,lParam)
                onImeKeyDown(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0291 /*WM_IME_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0291,wParam,lParam)
                onImeKeyUp(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02A1 /*WM_MOUSEHOVER*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x02A1,wParam,lParam)
                onMouseHover(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02A3 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A3,wParam,lParam)
                onMouseLeave(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02A0 /*WM_NCMOUSELEAVE*/ =>{=>
                let eObj:RgfEvNcMouseHit = RgfEvNcMouseHit(wParam,lParam)
                onNcMouseHover(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02A2 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A2,wParam,lParam)
                onNcMouseLeave(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02B1 /*WM_WTSSESSION_CHANGE*/ =>{=>
                let eObj:RgfEvWtsSessionChange = RgfEvWtsSessionChange(wParam,lParam)
                onWtsSessionChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02e0 /*WM_DPICHANGED*/ =>{=>
                let eObj:RgfEvDpiChanged = RgfEvDpiChanged(wParam,lParam)
                onDpiChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02e2 /*WM_DPICHANGED_BEFOREPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e2,wParam,lParam)
                onDpiChangedBeforeParent(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02e3 /*WM_DPICHANGED_AFTERPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e3,wParam,lParam)
                onDpiChangedAfterParent(eObj)
                return (0,eObj.isOverride)
            }
            case 0x02e4 /*WM_GETDPISCALEDSIZE*/ =>{=>
                let eObj:RgfEvGetDpiScaledSize = RgfEvGetDpiScaledSize(wParam,lParam)
                let retv = onGetDpiScaledSize(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0300 /*WM_CUT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                onCut(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0301 /*WM_COPY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                onCopy(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0302 /*WM_PASTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0302,wParam,lParam)
                onPaste(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0303 /*WM_CLEAR*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0303,wParam,lParam)
                onClear(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0304 /*WM_UNDO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0304,wParam,lParam)
                let retv = onUnDo(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0305 /*WM_RENDERFORMAT*/ =>{=>
                let eObj:RgfEvRenderFormat = RgfEvRenderFormat(wParam,lParam)
                onRenderFormat(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0306 /*WM_RENDERALLFORMATS*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0306,wParam,lParam)
                onRenderAllFormats(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0307 /*WM_DESTROYCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0307,wParam,lParam)
                onDestroyClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0308 /*WM_DRAWCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0308,wParam,lParam)
                onDrawClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0309 /*WM_PAINTCLIPBOARD*/ =>{=>
                let eObj:RgfEvPaintClipboard = RgfEvPaintClipboard(wParam,lParam)
                onPaintClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030A /*WM_VSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030A,wParam,lParam)
                onVScrollClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030E /*WM_HSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030E,wParam,lParam)
                onHScrollClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030B /*WM_SIZECLIPBOARD*/ =>{=>
                let eObj:RgfEvSizeClipboard = RgfEvSizeClipboard(wParam,lParam)
                onSizeClipboard(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030C /*WM_ASKCBFORMATNAME*/ =>{=>
                let eObj:RgfEvAskCbFormatName = RgfEvAskCbFormatName(wParam,lParam)
                onAskCbFormatName(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030D /*WM_CHANGECBCHAIN*/ =>{=>
                let eObj:RgfEvChangeCbChain = RgfEvChangeCbChain(wParam,lParam)
                onChangeCbChain(eObj)
                return (0,eObj.isOverride)
            }
            case 0x030F /*WM_QUERYNEWPALETTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x030F,wParam,lParam)
                let retv = onQueryNewPalette(eObj)
                return (if(retv){1}else{0},eObj.isOverride)
            }
            case 0x0310 /*WM_PALETTEISCHANGING*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0310,wParam,lParam)
                onPalletteIsChanging(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0311 /*WM_PALETTECHANGED*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0311,wParam,lParam)
                onPalletteChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0312 /*WM_HOTKEY*/ =>{=>
                let eObj:RgfEvHotKey = RgfEvHotKey(wParam,lParam)
                onHotKey(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0317 /*WM_PRINT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0317,wParam,lParam)
                onPrint(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0318 /*WM_PRINTCLIENT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0318,wParam,lParam)
                onPrintClient(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0319 /*WM_APPCOMMAND*/ =>{=>
                let eObj:RgfEvAppCommand = RgfEvAppCommand(wParam,lParam)
                onAppCommand(eObj)
                return (1,eObj.isOverride)
            }
            case 0x031A /*WM_THEMECHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031A,wParam,lParam)
                onThemeChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x031d /*WM_CLIPBOARDUPDATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031d,wParam,lParam)
                onClipboardUpdate(eObj)
                return (0,eObj.isOverride)
            }
            case 0x031e /*WM_DWMCOMPOSITIONCHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031e,wParam,lParam)
                onDwmCompositionChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x031f /*WM_DWMNCRENDERINGCHANGED*/ =>{=>
                let eObj:RgfEvDwmNcRenderingChanged = RgfEvDwmNcRenderingChanged(wParam,lParam)
                onDwmNcRenderingChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/ =>{=>
                let eObj:RgfEvDwmColorizationColorChanged = RgfEvDwmColorizationColorChanged(wParam,lParam)
                onDwmColorizationColorChanged(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/ =>{=>
                let eObj:RgfEvDwmWindowMaximizedChange = RgfEvDwmWindowMaximizedChange(wParam,lParam)
                onDwmWindowMaximizedChange(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/ =>{=>
                let eObj:RgfEvDwmSendIconicThumbnail = RgfEvDwmSendIconicThumbnail(wParam,lParam)
                onDwmSendIconicThumbnail(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0326 /*WM_DWMSENDICONICLIVEPREVIEWBITMAP*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0326,wParam,lParam)
                onDwmSendIconicLivePreviewBitmap(eObj)
                return (0,eObj.isOverride)
            }
            case 0x033f /*WM_GETTITLEBARINFOEX*/ =>{=>
                let eObj:RgfEvGetTitleBarInfoEx = RgfEvGetTitleBarInfoEx(wParam,lParam)
                onGetTitleBarInfoEx(eObj)
                return (0,eObj.isOverride)
            }

            case _ =>{=>
                return (0,false)
            }
        }()
        if(retvTmp[1]){
            return Some(retvTmp[0])
        }else{
            return Option<Int64>.None
        }
    }
    //0x0014 WM_ERASEBKGND 由窗口类接管
    //0x000F WM_PAINT      由窗口类接管
    //0x0012 WM_QUIT       不经过窗口处理过程
    //0x0026 WM_PAINTICON  在现代的 Windows 编程实践中，WM_PAINTICON 已经很少使用了，通常它被 WM_PAINT 消息结合其他方法来替代实现图标的绘制
    //0x0024 WM_ICONERASEBKGND 其使用已经大大减少，并且在现代Windows应用程序开发中很少见到，因为有更有效的绘图和更新机制
    //0x002A WM_SPOOLERSTATUS 在 Windows XP 后不支持WM_SPOOLERSTATUS消息。若要收到打印队列状态更改的通知，可以使用 FindFirstPrinterChangeNotification 和 FindNextPrinterChangeNotification
    //0x0044 WM_COMMNOTIFY 在Win32中，WM_COMMNOTIFY消息已经取消，系统不会产生该消息
    //0x0048 WM_POWER 消息已过时。 它仅用于与基于 16 位 Windows 的应用程序兼容
    //0x004B WM_CANCELJOURNAL Win11 起，本消息不再受支持
    //0x0054 WM_USERCHANGED 自 Windows Vista 起，不支持此消息
    //WM_KEYFIRST 和 WM_KEYLAST 用于类似 PeekMessage(&msg, NULL, WM_KEYFIRST, WM_KEYLAST, PM_REMOVE) 的方式获取键盘序列消息，无消息意义，仅为定界存在
    //WM_IME_KEYLAST 类似 WM_KEYLAST
    //WM_MOUSEFIRST 和 WM_MOUSELAST 同上
    //WM_TABLET_FIRST 和 WM_TABLET_LAST 同上

    // 窗口创建
    func onCreate(e:RgfEvCreate):Bool{
        e.isOverride = false
        return true;
    }
    // 窗口非客户区创建
    func onNCCreate(e:RgfEvCreate):Bool{
        e.isOverride = false
        return true;
    }
    // 窗口销毁
    func onDestroy(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 窗口非客户区销毁
    func onNCDestroy(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 窗口移动
    func onMove(e:RgfEvMove):Unit{
        e.isOverride = false
    }
    // 窗口尺寸调整
    func onSize(e:RgfEvSize):Unit{
        e.isOverride = false
    }
    // 窗口激活
    func onActivate(e:RgfEvActivate):Unit{
        e.isOverride = false
    }
    // 窗口获得焦点
    func onSetFocus(e:RgfEvSetFocus):Unit{
        e.isOverride = false
    }
    // 窗口失去焦点
    func onKillFocus(e:RgfEvKillFocus):Unit{
        e.isOverride = false
    }
    // 窗口启用或禁用
    func onEnable(e:RgfEvEnable):Unit{
        e.isOverride = false
    }
    // 窗口是否可重绘
    func onSetRedraw(e:RgfEvSetRedraw):Unit{
        e.isOverride = false
    }
    // 窗口设置文本
    func onSetText(e:RgfEvSetText):Bool{
        e.isOverride = false
        return true
    }
    // 获取窗口指定长度字符串
    func onGetText(e:RgfEvGetText):Int64{
        e.isOverride = false
        return 0
    }
    // 获取字符串长度
    func onGetTextlength(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 获取字符串长度
    func onCloss(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当用户选择结束会话或应用程序调用某个系统关闭函数时触发
    func onQueryEndSession(e:RgfEvQueryEndSession):Bool{
        e.isOverride = false
        // 出于尊重用户的选择，应该返回 true
        return true
    }
    // 当用户请求将窗口还原到其以前的大小和位置时，发送到图标
    func onQueryOpen(e:RgfEvCore):Bool{
        e.isOverride = false
        return true
    }
    // 系统处理onQueryEndSession的结果后，会将onEndSession发送到应用程序。 onEndSession消息通知应用程序会话是否已结束
    func onEndSession(e:RgfEvEndSession):Unit{
        e.isOverride = false
    }
    // 系统配色更改
    func onSysColorChange(e:RgfEvCore):Unit{
        //e.isOverride = false // <-- 作为通知，始终具备传递属性
    }
    // 窗口显示或隐藏
    func onShowWindow(e:RgfEvShow):Unit{
        e.isOverride = false
    }
    // 系统在参数设置更改时触发
    func onSettingChange(e:RgfEvSettingChange):Unit{
        e.isOverride = false
    }
    // 在用户更改设备模式设置时触发
    func onDevModeChange(e:RgfEvDevModeChange):Unit{
        e.isOverride = false
    }
    // 激活应用状态更改
    func onActivateApp(e:RgfEvActivateApp):Unit{
        e.isOverride = false
    }
    // 系统字体资源更改
    func onFontChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 系统时间被更改
    func onTimeChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发
    func onCancelMode(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 未捕获鼠标输入并且鼠标光标在窗口内移动
    func onSetCursor(e:RgfEvSetCursor):Unit{
        e.isOverride = false
    }
    // 鼠标激活窗口
    func onMouseActivate(e:RgfEvMouseActivate):RgfEmMouseActivate{
        e.isOverride = false
        return RgfEmMouseActivate.Activate
    }
    // 如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发
    func onChildActivate(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 由基于计算机的训练 (CBT) 应用程序发送触发
    func onQueueSync(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小
    func onGetMinMaxInfo(e:RgfEvGetMinMaxInfo):Unit{
        e.isOverride = false
    }
    // 发送到对话框过程，以将键盘焦点设置为对话框中的其他控件
    func onNextDlgCtl(e:RgfEvNextDlgCtl):Unit{
        e.isOverride = false
    }
    // 当按钮、组合框、列表框或菜单的可视方面发生更改时，发送到所有者绘制的按钮、组合框、列表框或菜单的父窗口
    func onDrawItem(e:RgfEvDrawItem):Bool{
        e.isOverride = false
        return true
    }
    // 通知系统所有者绘制的控件或菜单项的尺寸。 这允许系统正确处理用户与控件的交互
    func onMeasureItem(e:RgfEvMeasureItem):Bool{
        e.isOverride = false
        return true
    }
    // 框架调用此成员函数来告知所有者绘制列表框或组合框的所有者该列表框或组合框已销毁，或者项已经被销毁
    func onDeleteItem(e:RgfEvDeleteItem):Bool{
        e.isOverride = false
        return true
    }
    /**
     * 列表框发送给其所有者，以响应 KeyDown 事件
     * 返回值 -2 表示应用程序处理了选择项的所有方面并且不需要列表框的进一步操作。
     * 返回值 -1 表示列表框应执行默认操作来响应击键。
     * 不小于 0 的返回值指定列表框中项目的索引，且表示列表框应当为针对指定项目的击键执行默认操作
    */
    func onVKeyToItem(e:RgfEvVKeyToItem):Int64{
        e.isOverride = false
        return 0
    }
    // 设置控件在绘制文本时要使用的字体
    func onSetFont(e:RgfEvSetFont):Unit{
        e.isOverride = false
    }
    // 获取控件在绘制文本时要使用的字体
    func onGetFont(e:RgfEvCore):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    /**
     * 发送到窗口以将热键与窗口相关联。 当用户按下热键时，系统将激活窗口
     * 返回值 -1 函数不成功;热键无效。
     * 返回值 0 函数不成功;窗口无效。
     * 返回值 1 函数成功，并且没有其他窗口具有相同的热键。
     * 返回值 2 函数成功，但另一个窗口已具有相同的热键。
    */
    func onSetHotKey(e:RgfEvSetHotKey):Int64{
        e.isOverride = false
        return 1
    }
    /**
     * 发送确定与窗口关联的热键
     * 返回值 -1 函数不成功;热键无效。
     * 返回值 0 函数不成功;窗口无效。
     * 返回值 1 函数成功，并且没有其他窗口具有相同的热键。
     * 返回值 2 函数成功，但另一个窗口已具有相同的热键。
    */
    func onGetHotKey(e:RgfEvCore):Int64{
        e.isOverride = false
        return 1
    }
    /**
     * 发送到最小化 (图标) 窗口。 该窗口即将由用户拖动，但没有为其类定义图标。 
     * 应用程序可以将句柄返回到图标或光标。 当用户拖动图标时，系统将显示此光标或图标
     * 应用程序应返回光标或图标的句柄，系统将在用户拖动图标时显示该光标或图标。 
     * 该光标或图标必须与显示驱动程序的分辨率兼容。 
     * 如果应用程序返回 NULL，则系统将显示默认游标
    */ 
    func onQueryDragIcon(e:RgfEvCore):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 新项在已排序的所有者绘制子组合框或列表框中的相对位置计算方法
    func onCompareItem(e:RgfEvCompareItem):RgfEmCompare{
        e.isOverride = false
        return RgfEmCompare.Equal
    }
    // 请求获取对象
    func onGetObject(e:RgfEvGetObject):Int64{
        e.isOverride = false
        return 0
    }
    // 系统内存不足，当系统在 30 到 60 秒间隔内检测到超过 12.5% 的系统时间用于压缩内存时触发
    func onCompacting(e:RgfEvCompacting):Unit{
        e.isOverride = false
    }
    // 即将更改大小、位置或 Z 顺序时触发
    func onWindowPosChanging(e:RgfEvWindowPosChange):Unit{
        e.isOverride = false
    }
    // 更改大小、位置或 Z 顺序时触发
    func onWindowPosChanged(e:RgfEvWindowPosChange):Unit{
        e.isOverride = false
    }
    // 将数据从一个应用程序复制到另一个应用程序
    func onCopyData(e:RgfEvCopyData):Bool{
        e.isOverride = false
        return true
    }
    // 消息通知，当事件发生或控件需要一些信息时，由公共控件发送到其父窗口
    func onNotify(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 当用户选择新的输入语言时触发
    func onInputLangChangeRequest(e:RgfEvInputLangChangeRequest):Unit{
        //e.isOverride = false
        // WM_INPUTLANGCHANGEREQUEST 消息具备传递属性，始终传递
    }
    // 更改应用程序的输入语言后触发
    func onInputLangChange(e:RgfEvInputLangChange):Unit{
        e.isOverride = false
    }
    // 当用户单击可创作型按钮时触发
    func onTCard(e:RgfEvTCard):Unit{
        e.isOverride = false
    }
    // 用户按下 F1 打开帮助
    func onHelp(e:RgfEvHelp):Unit{
        e.isOverride = false
    }
    // 确定窗口是否接受 OnNotify 中的 ANSI 或 Unicode 结构
    func onNotifyFormat(e:RgfEvNotifyFormat):RgfEmNotifyRtv{
        e.isOverride = false
        return RgfEmNotifyRtv.Unicode
    }
    // 通知窗口用户希望显示上下文菜单。 用户可能单击了鼠标右键 (在窗口中右键单击) ，按下了 Shift+F10 或按下了应用程序键， (上下文菜单键) 某些键盘上可用
    func onContextMenu(e:RgfEvContextMenu):Unit{
        e.isOverride = false
    }
    // 将更改窗口的一个或多个样式时触发
    func onStyleChanging(e:RgfEvStyleChange):Unit{
        e.isOverride = false
    }
    // 窗口的一个或多个样式已更改时触发
    func onStyleChanged(e:RgfEvStyleChange):Unit{
        e.isOverride = false
    }
    // 系统显示分辨率更改
    func onDisplayChange(e:RgfEvDisplayChange):Unit{
        e.isOverride = false
    }
    // 获取图标
    func onGetIcon(e:RgfEvGetIcon):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 设置新图标
    func onSetIcon(e:RgfEvSetIcon):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在必须计算窗口工作区的大小和位置时触发
    /**
        当 e.calcValidRects 为 true 时，需要返回以下值之一或组合
        WVR_ALIGNTOP 0x0010 指定保留窗口的工作区，并与窗口新位置的顶部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
        WVR_ALIGNRIGHT 0x0080 指定保留窗口的工作区，并与窗口新位置的右侧对齐。 例如，若要将工作区与右下角对齐，请返回 WVR_ALIGNRIGHT 和WVR_ALIGNBOTTOM值。
        WVR_ALIGNLEFT 0x0020 指定保留窗口的工作区，并与窗口新位置的左侧对齐。 例如，若要将工作区与左下角对齐，请返回 WVR_ALIGNLEFT 和 WVR_ALIGNBOTTOM 值。
        WVR_ALIGNBOTTOM 0x0040 指定保留窗口的工作区，并与窗口新位置的底部对齐。 例如，若要将工作区与左上角对齐，请返回WVR_ALIGNTOP和 WVR_ALIGNLEFT 值。
        WVR_HREDRAW 0x0100 与除 WVR_VALIDRECTS以外的任何其他值结合使用，如果客户端矩形水平更改大小，则窗口将完全重新绘制。 此值类似于 CS_HREDRAW 类样式
        WVR_VREDRAW 0x0200 如果客户端矩形垂直更改大小，则与其他任何值（ WVR_VALIDRECTS除外）结合使用会导致完全重绘窗口。 此值类似于 CS_VREDRAW 类样式
        WVR_REDRAW 0x0300 此值会导致重新绘制整个窗口。 它是 WVR_HREDRAW 和 WVR_VREDRAW 值的组合。
        WVR_VALIDRECTS 0x0400 此值指示从WM_NCCALCSIZE返回时，由NCCALCSIZE_PARAMS结构的rgrc[1] 和 rgrc[2] 成员指定的矩形分别包含有效的目标矩形和源区域矩形。 系统将合并这些矩形，以计算要保留的窗口面积。 系统会复制源矩形内窗口图像的任何部分，并将图像剪辑到目标矩形。 这两个矩形都采用父相对坐标或屏幕相对坐标。 此标志不能与任何其他标志组合使用。
        此返回值允许应用程序实现更详细的工作区保留策略，例如居中或保留工作区的子集。
    */
    func onCalcSize(e:RgfEvCalcSize):Int64 {
        e.isOverride = false
        return 0
    }
    // 非客户区命中测试
    func onNcHitTest(e:RgfEvNcHitTest):RgfEmHitTest{
        e.isOverride = false
        return RgfEmHitTest.NowHere
    }
    // 绘制非客户区
    func onNcPaint(e:RgfEvNcPaint):Unit{
        e.isOverride = false
    }
    // 非客户区激活
    func onNcActivate(e:RgfEvNcActivate):Bool{
        e.isOverride = false
        return true
    }
    /**
        针对控件进行调用，以便控件可以自己处理箭头键和 TAB 键输入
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
        DLGC_WANTTAB 0x0002
    */
    func onGetDlgCode(e:RgfEvGetDlgCode):Int64{
        e.isOverride = false
        return 0
    }
    // 用于同步绘制，同时避免链接独立的 GUI 线程
    func onSyncPaint(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 非客户区光标移动
    func onNcMouseMove(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区按下鼠标左键
    func onNcLButtonDown(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区释放鼠标左键
    func onNcLButtonUp(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区双击鼠标左键
    func onNcLButtonDblClk(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区按下鼠标右键
    func onNcRButtonDown(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区释放鼠标右键
    func onNcRButtonUp(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区双击鼠标右键
    func onNcRButtonDblClk(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区按下鼠标中键
    func onNcMButtonDown(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区释放鼠标中键
    func onNcMButtonUp(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区双击鼠标中键
    func onNcMButtonDblClk(e:RgfEvNcMouse):Unit{
        e.isOverride = false
    }
    // 非客户区按下鼠标X键
    func onNcXButtonDown(e:RgfEvNcXMouse):Unit{
        e.isOverride = false
    }
    // 非客户区释放鼠标X键
    func onNcXButtonUp(e:RgfEvNcXMouse):Unit{
        e.isOverride = false
    }
    // 非客户区双击鼠标X键
    func onNcXButtonDblClk(e:RgfEvNcXMouse):Unit{
        e.isOverride = false
    }
    // 注册接收原始输入的窗口会触发此方法
    func onInputDeviceChange(e:RgfEvInputDeviceChange):Unit{
        e.isOverride = false
    }
    // 窗口正在获取原始输入
    func onInput(e:RgfEvInput):Unit{
        e.isOverride = false
    }
    // 键按下
    func onKeyDown(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // 键释放
    func onKeyUp(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // 字符输入
    func onChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // 死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）
    func onDeadChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // 系统键按下（当用户释放按住 Alt 键时按下的键）
    func onSysKeyDown(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // 系统键释放（当用户释放按住 Alt 键时按下的键）
    func onSysKeyUp(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // 系统字符输入
    func onSysChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // 系统死键字符输入（死键是与其他字符组合形成复合字符的键，例如变音符号（双点）字符。 例如：Ö 字符由死键、变音符号和 O 键组成）
    func onSysDeadChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // Unicode字符输入 UTF-32
    func onUniChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // 在输入法生成组合字符串之前立即触发
    func onImeStartComposition(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 在输入法生成组合字符串之后触发
    func onImeEndComposition(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当输入法因击键而更改组合状态时触发
    func onImeComposition(e:RgfEvImeComposition):Unit{
        e.isOverride = false
    }
    // 初始化对话框触发
    func onInitDialog(e:RgfEvInitDialog):Bool{
        e.isOverride = false
        return true
    }
    // 命令触发
    func onCommand(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 系统命令触发
    func onSysCommand(e:RgfEvSysCommand):Int64{
        e.isOverride = false
        return 0
    }
    // 时钟事件
    func onTimer(e:RgfEvTimer):Unit{
        e.isOverride = false
    }
    // 水平滚动条事件
    func onHScroll(e:RgfEvScroll):Unit{
        e.isOverride = false
    }
    // 垂直滚动条事件
    func onVScroll(e:RgfEvScroll):Unit{
        e.isOverride = false
    }
    // 当菜单即将变为活动状态时发送
    func onInitMenu(e:RgfEvInitMenu):Unit{
        e.isOverride = false
    }
    // 弹出菜单即将变为获得状态
    func onInitMenuPopup(e:RgfEvInitMenuPopup):Unit{
        e.isOverride = false
    }
    // 选择菜单
    func onMenuSelect(e:RgfEvMenuSelect):Unit{
        e.isOverride = false
    }
    // 手势触发
    func onGesture(e:RgfEvGesture):Unit{
        e.isOverride = false
    }
    // 本消息可设置手势配置
    func onGestureNotify(e:RgfEvGestureNotify):Unit{
        e.isOverride = false
    }
    // 当用户按下不与当前菜单中任何预定义助记键匹配的菜单助记键字符时触发
    func onMenuChar(e:RgfEvMenuChar):RgfEmMenuCharRet{
        e.isOverride = false
        return RgfEmMenuCharRet.Ignore
    }
    // 对话框或消息框进入空闲状态
    func onEnterIdle(e:RgfEvEnterIdle):Unit{
        e.isOverride = false
    }
    // 菜单上释放鼠标右键
    func onMenuRButtonUp(e:RgfEvMenuIdx):Unit{
        e.isOverride = false
    }
    // 当用户拖动菜单项时触发
    func onMenuDrag(e:RgfEvMenuIdx):RgfEmMenuDragRet{
        e.isOverride = false
        return RgfEmMenuDragRet.Continue
    }
    // 当鼠标光标进入菜单项或从项的中心移动到项的顶部或底部时触发
    func onMenuGetObject(e:RgfEvMenuGetObject):RgfEmMenuGetObjectRet{
        e.isOverride = false
        return RgfEmMenuGetObjectRet.NoInterface
    }
    // 在下拉菜单或子菜单已销毁时触发
    func onUnInitMenuPopup(e:RgfEvUnInitMenuPopup):Unit{
        e.isOverride = false
    }
    // 当用户从菜单进行选择时触发
    func onMenuCommand(e:RgfEvMenuIdx):Unit{
        e.isOverride = false
    }
    // 在应更改用户界面 (UI) 状态时触发
    func onChangeUIState(e:RgfEvUIState):Unit{
        e.isOverride = false
    }
    // 调用以更改指定窗口及其所有子窗口的用户界面 (UI) 状态
    func onUpdateUIState(e:RgfEvUIState):Unit{
        e.isOverride = false
    }
    /**
        调用以检索窗口的用户界面 (UI) 状态
        如果焦点指示器和键盘快捷键可见，则返回值为 0
        UISF_ACTIVE 0x4 应以用于活动控件的样式绘制控件。
        UISF_HIDEACCEL 0x2 键盘加速键已隐藏。
        UISF_HIDEFOCUS 0x1 焦点指示器已隐藏。
    */
    func onQueryUIState(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 在系统绘制消息框之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorMsgBox(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制编辑框之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorEdit(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制列表框之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorListBox(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制按钮之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorBtn(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制对话框之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorDlg(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制滚动条之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorScrollBar(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 在系统绘制静态控件之前发送到父窗口，用于修改色彩，返回画刷句柄
    func onCtlColorStatic(e:RgfEvCtlColor):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 客户区光标移动
    func onMouseMove(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区按下鼠标左键
    func onLButtonDown(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区释放鼠标左键
    func onLButtonUp(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区双击鼠标左键
    func onLButtonDblClk(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区按下鼠标右键
    func onRButtonDown(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区释放鼠标右键
    func onRButtonUp(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区双击鼠标右键
    func onRButtonDblClk(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区按下鼠标中键
    func onMButtonDown(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区释放鼠标中键
    func onMButtonUp(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 客户区双击鼠标中键
    func onMButtonDblClk(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 当鼠标滚轮倾斜或旋转时触发
    func onMouseWheel(e:RgfEvMouseWheel):Unit{
        e.isOverride = false
    }
    // 客户区按下鼠标X键
    func onXButtonDown(e:RgfEvXMouse):Unit{
        e.isOverride = false
    }
    // 客户区释放鼠标X键
    func onXButtonUp(e:RgfEvXMouse):Unit{
        e.isOverride = false
    }
    // 客户区双击鼠标X键
    func onXButtonDblClk(e:RgfEvXMouse):Unit{
        e.isOverride = false
    }
    // 当鼠标水平滚轮倾斜或旋转时触发
    func onMouseHWheel(e:RgfEvMouseWheel):Unit{
        e.isOverride = false
    }
    // 当创建或销毁父级的子窗口时，或者在光标位于子窗口上的情况下当用户单击鼠标按钮时触发
    func onParentNotify(e:RgfEvParentNotify):Unit{
        e.isOverride = false
    }
    // 进入菜单模式循环后触发
    func onEnterMenuLoop(e:RgfEvMenuLoop):Unit{
        e.isOverride = false
    }
    // 退出菜单模式循环后触发
    func onExitMenuLoop(e:RgfEvMenuLoop):Unit{
        e.isOverride = false
    }
    // 使用向右键或向左键在菜单栏和系统菜单之间切换时触发
    func onNextMenu(e:RgfEvNextMenu):Unit{
        e.isOverride = false
    }
    // 窗口正在调整尺寸中
    func onSizing(e:RgfEvSizing):Unit{
        e.isOverride = false
    }
    // 丢失鼠标捕获时触发
    func onCaptureChanged(e:RgfEvCaptureChanged):Unit{
        e.isOverride = false
    }
    // 窗口正在移动中
    func onMoving(e:RgfEvMoving):Unit{
        e.isOverride = false
    }
    // 通知应用程序发生了某个电源管理事件
    func onPowerBroadcast(e:RgfEvPowerBroadcast):Unit{
        e.isOverride = false
    }
    // 通知应用程序设备或计算机的硬件配置发生更改
    func onDeviceChange(e:RgfEvDeviceChange):Bool{
        e.isOverride = false
        return true
    }
    // MDI窗口创建
    func onMDICreate(e:RgfEvMDICreate):Bool{
        e.isOverride = false
        return true;
    }
    // MDI窗口销毁
    func onMDIDestroy(e:RgfEvMDIHwnd):Unit{
        e.isOverride = false
    }
    // MDI窗口激活
    func onMDIActivate(e:RgfEvMDIHwnd):Unit{
        e.isOverride = false
    }
    // MDI窗口恢复
    func onMDIRestore(e:RgfEvMDIHwnd):Unit{
        e.isOverride = false
    }
    // MDI激活下一个或上一个子窗口
    func onMDINext(e:RgfEvMDINext):Unit{
        e.isOverride = false
    }
    // MDI客户端窗口最大化 MDI 子窗口
    func onMDIMaximize(e:RgfEvMDIHwnd):Unit{
        e.isOverride = false
    }
    // MDI 子窗口平铺
    func onMDITile(e:RgfEvMDIDistributed):Bool{
        e.isOverride = false
        return true
    }
    // MDI 子窗口层叠
    func onMDICascade(e:RgfEvMDIDistributed):Bool{
        e.isOverride = false
        return true
    }
    // MDI 客户端窗口排列所有最小化的 MDI 子窗口
    func onMDIIconArrange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 检索活动 MDI 子窗口的句柄
    func onMDIGetActive(e:RgfEvCore):RgfHwnd{
        e.isOverride = false
        return 0
    }
    // MDI 客户端窗口来替换 MDI 框架窗口的整个菜单或框架窗口的窗口菜单
    func onMDISetMenu(e:RgfEvMDISetMenu):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 进入窗口移动或缩放周期
    func onEnterSizeMove(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 退出窗口移动或缩放周期
    func onExitSizeMove(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当用户在一个已将自身注册为所放置文件的接收方的窗口上释放鼠标左键时触发
    func onDropFiles(e:RgfEvDropFiles):Unit{
        e.isOverride = false
    }
    // 刷新MDI框架窗口菜单
    func onMDIRefreshMenu(e:RgfEvCore):CPointer<Unit>{
        e.isOverride = false
        return CPointer<Unit>()
    }
    // 当附加了数字化器的监视器的设置发生更改时触发
    func onPointerDeviceChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 在输入数字化器的监视器的范围内检测到指针设备时触发
    func onPointerDeviceInRange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当设备离开输入数字化器的监视器的范围时时触发
    func onPointerDeviceOutOfRange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 触屏事件
    func onTouch(e:RgfEvTouch):Unit{
        e.isOverride = false
    }
    // 当指针在窗口的非客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的非客户端区域上方时触发
    func onNcPointerUpdate(e:RgfEvNcPointer):Unit{
        e.isOverride = false
    }
    // 当指针在窗口的非工作区上触摸时触发
    func onNcPointerDown(e:RgfEvNcPointer):Unit{
        e.isOverride = false
    }
    // 在窗口的非客户端区域上进行触摸的指针断开触摸时触发
    func onNcPointerUp(e:RgfEvNcPointer):Unit{
        e.isOverride = false
    }
    // 当指针在窗口的客户端区域上产生接触，或悬停的未捕获到的触点移动到窗口的客户端区域上方时触发
    func onPointerUpdate(e:RgfEvPointer):Unit{
        e.isOverride = false
    }
    // 当指针在窗口的工作区上触摸时触发
    func onPointerDown(e:RgfEvPointer):Unit{
        e.isOverride = false
    }
    // 在窗口的客户端区域上进行触摸的指针断开触摸时触发
    func onPointerUp(e:RgfEvPointer):Unit{
        e.isOverride = false
    }
    // 当触摸点指针进入时触发
    func onPointerEnter(e:RgfEvPointer):Unit{
        e.isOverride = false
    }
    // 当触摸点指针离开时触发
    func onPointerLeave(e:RgfEvPointer):Unit{
        e.isOverride = false
    }
    // 当触摸点指针激活窗口时触发
    func onPointerActivate(e:RgfEvPointerActivate):RgfEmPointerActivate{
        e.isOverride = false
        return RgfEmPointerActivate.Activate
    }
    // 当触摸点指针被窗口捕获时触发
    func onPointerCaptureChanged(e:RgfEvPointerCaptureChanged):Unit{
        e.isOverride = false
    }
    // 向下发送到触摸的窗口，以确定最有可能的触摸目标
    func onTouchHitTesting(e:RgfEvTouchHitTesting):Int64{
        e.isOverride = false
        return 0
    }
    // 旋转滚轮时，使用前台键盘焦点发布到窗口
    func onPointerWheel(e:RgfEvPointerWheel):Unit{
        e.isOverride = false
    }
    // 在水平滚轮旋转时，使用前台键盘焦点发布到窗口
    func onPointerHWheel(e:RgfEvPointerWheel):Unit{
        e.isOverride = false
    }
    // 首次检测到指针输入时发送到窗口
    func onPointerHitTest(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 在正在进行的指针输入时发送，对于现有指针 ID，跨为跨进程链接配置的内容从一个进程转换到另一个进程。此消息将发送到当前未接收指针输入的进程
    func onPointerRoutedTo(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当指针输入从一个进程转换到另一个进程之间跨为跨进程链接配置的内容时触发
    func onPointerRoutedAway(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 在当前进程上收到 PointerUp 消息时，发送到所有进程
    func onPointerRoutedReleased(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 激活窗口时发送到输入法应用程序
    func onImeSetContext(e:RgfEvImeSetContext):Int64{
        e.isOverride = false
        return 0
    }
    // 通知其输入法窗口变动的消息
    func onImeNotify(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 指示 IME 窗口执行请求的命令
    func onImeControl(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 当 IME 窗口找不到用于扩展合成窗口区域的空间时触发
    func onImeCompositionFull(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当操作系统即将更改当前 IME 时触发
    func onImeSelect(e:RgfEvImeSelect):Unit{
        e.isOverride = false
    }
    // IME 字符输入
    func onImeChar(e:RgfEvChar):Unit{
        e.isOverride = false
    }
    // 提供 IME 命令和请求信息
    func onImeRequest(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // IME 键按下
    func onImeKeyDown(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // IME 键释放
    func onImeKeyUp(e:RgfEvKey):Unit{
        e.isOverride = false
    }
    // 当光标将鼠标悬停在窗口的工作区上时触发
    func onMouseHover(e:RgfEvMouse):Unit{
        e.isOverride = false
    }
    // 当光标离开指定注册的窗口工作区上时触发
    func onMouseLeave(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当光标将鼠标悬停在窗口的非工作区上时触发
    func onNcMouseHover(e:RgfEvNcMouseHit):Unit{
        e.isOverride = false
    }
    // 当光标离开指定注册的窗口非工作区上时触发
    func onNcMouseLeave(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 通知应用程序会话状态的更改
    func onWtsSessionChange(e:RgfEvWtsSessionChange):Unit{
        e.isOverride = false
    }
    // DPI 已更改
    func onDpiChanged(e:RgfEvDpiChanged):Unit{
        e.isOverride = false
    }
    // DPI 已更改前所有子组件触发
    func onDpiChangedBeforeParent(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // DPI 已更改后所有子组件触发
    func onDpiChangedAfterParent(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 操作系统告知窗口的大小将调整为默认值以外的其他尺寸
    func onGetDpiScaledSize(e:RgfEvGetDpiScaledSize):Bool{
        e.isOverride = false
        return false;
    }
    // 剪切到剪贴板
    func onCut(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 复制到剪贴板
    func onCopy(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 从剪贴板粘贴
    func onPaste(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 清除当前选择
    func onClear(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 撤销编辑控件的上一次操作
    func onUnDo(e:RgfEvCore):Bool{
        e.isOverride = false
        return true
    }
    // 呈现剪贴板触发
    func onRenderFormat(e:RgfEvRenderFormat):Unit{
        e.isOverride = false
    }
    // 如果剪贴板所有者延迟了呈现一种或多种剪贴板格式，在销毁剪贴板之前将其发送给剪贴板所有者
    func onRenderAllFormats(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当对 EmptyClipboard 函数的调用清空剪贴板时，发送给剪贴板所有者
    func onDestroyClipboard(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当剪贴板的内容发生更改时，发送到剪贴板查看器链中的第一个窗口
    func onDrawClipboard(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当剪贴板包含 OwnerDisplay 格式的数据并且剪贴板查看器的工作区需要重新绘制时触发
    func onPaintClipboard(e:RgfEvPaintClipboard):Unit{
        e.isOverride = false
    }
    // 剪贴板查看器垂直滚动条事件
    func onVScrollClipboard(e:RgfEvScrollClipboard):Unit{
        e.isOverride = false
    }
    // 剪贴板查看器尺寸更改
    func onSizeClipboard(e:RgfEvSizeClipboard):Unit{
        e.isOverride = false
    }
    // 剪贴板查看器窗口发送给剪贴板所有者
    func onAskCbFormatName(e:RgfEvAskCbFormatName):Unit{
        e.isOverride = false
    }
    // 从链中删除窗口时，发送到剪贴板查看器链中的第一个窗口
    func onChangeCbChain(e:RgfEvChangeCbChain):Unit{
        e.isOverride = false
    }
    // 剪贴板查看器水平滚动条事件
    func onHScrollClipboard(e:RgfEvScrollClipboard):Unit{
        e.isOverride = false
    }
    // 窗口即将接收键盘焦点，使窗口有机会在接收焦点时实现其逻辑调色板
    func onQueryNewPalette(e:RgfEvCore):Bool{
        e.isOverride = false
        return false
    }
    // 通知应用程序应用程序将实现其逻辑调色板
    func onPalletteIsChanging(e:RgfEvPallette):Unit{
        e.isOverride = false
    }
    // 在具有键盘焦点的窗口实现其逻辑调色板后，触发到所有顶级窗口和重叠窗口
    func onPalletteChanged(e:RgfEvPallette):Unit{
        e.isOverride = false
    }
    // 当用户按下注册的热键时触发
    func onHotKey(e:RgfEvHotKey):Unit{
        e.isOverride = false
    }
    // 请求它在指定的设备上下文（最常见的是打印机设备上下文）中绘制自身
    func onPrint(e:RgfEvPrint):Unit{
        e.isOverride = false
    }
    // 请求它在指定的设备上下文中绘制其工作区，最常见的是在打印机设备上下文中
    func onPrintClient(e:RgfEvPrint):Unit{
        e.isOverride = false
    }
    // 通知窗口用户生成应用程序命令事件
    func onAppCommand(e:RgfEvAppCommand):Unit{
        e.isOverride = false
    }
    // 在系统主题更改事件后触发
    func onThemeChanged(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 剪贴板的内容发生更改时触发
    func onClipboardUpdate(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 桌面窗口管理器 (DWM) 组合已启用或禁用时触发
    func onDwmCompositionChanged(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 桌面窗口管理器 (DWM) 组合已启用或禁用时触发
    func onDwmNcRenderingChanged(e:RgfEvDwmNcRenderingChanged):Unit{
        e.isOverride = false
    }
    // 通知所有顶级窗口着色颜色已更改
    func onDwmColorizationColorChanged(e:RgfEvDwmColorizationColorChanged):Unit{
        e.isOverride = false
    }
    // 当桌面窗口管理器 (DWM) 组合窗口最大化时发送
    func onDwmWindowMaximizedChange(e:RgfEvDwmWindowMaximizedChange):Unit{
        e.isOverride = false
    }
    // 指示窗口提供一个静态位图，用作该窗口的缩略图表示形式
    func onDwmSendIconicThumbnail(e:RgfEvDwmSendIconicThumbnail):Unit{
        e.isOverride = false
    }
    // 指示窗口提供静态位图，用作 实时预览 (也称为该窗口的 速览预览)
    func onDwmSendIconicLivePreviewBitmap(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 发送请求扩展标题栏信息
    func onGetTitleBarInfoEx(e:RgfEvGetTitleBarInfoEx):Unit{
        e.isOverride = false
    }
    
}