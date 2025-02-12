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
import rgf.rgf_core.win_def.*

/*
    约定：事件以 On 开头接具体含义
    事件相关的参数类命名时，RgfEv+具体含义
    事件相关的枚举命名时，RgfEm+具体含义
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
    public var hwndParent:RgfHwnd;
    public var cy:Int32;
    public var cx:Int32;
    public var y:Int32;
    public var x:Int32;
    public var style:Int32;
    public var lpszName:String;
    public var lpszClass:String;
    public var dwExStyle:UInt32;
    internal init (wParam:UInt64, lParam:Int64){
        super(0x0001 /*WM_CREATE*/,wParam,lParam)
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
    internal const static func e2Num(tk:RgfEmSize):UInt8{
        return match (tk) {
            case MaxHide => 4u8
            case Maximized => 2u8
            case MaxShow => 3u8
            case Minimized => 1u8
            case Restored => 0u8
        }
    }
    internal const static func num2e(num:UInt8):RgfEmSize{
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
    internal const static func e2Num(tk:RgfEmActivate):UInt8{
        return match (tk) {
            case InActive => 0u8
            case Active => 1u8
            case ClickActive => 2u8
        }
    }
    internal const static func num2e(num:UInt8):RgfEmActivate{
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
    internal func postProcess(input:Int64):Int64{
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
    internal const static func e2Num(tk:RgfEmShow):UInt8{
        return match (tk) {
            case OtherUnzoom => 4u8
            case OtherZoom => 2u8
            case ParentClosing => 1u8
            case ParentOpening => 3u8
            case Null => 0u8
        }
    }
    internal const static func num2e(num:UInt8):RgfEmShow{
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
public open class RgfEvSettingChange <: RgfEvCore{
    // 要检索或设置的系统范围参数，本值参考 
    // https://learn.microsoft.com/zh-cn/windows/win32/api/winuser/nf-winuser-systemparametersinfoa
    // https://learn.microsoft.com/zh-cn/windows/win32/winmsg/wm-settingchange
    // TODO 如果闲得慌可以把这里的常量封装为枚举
    public let flags:UInt64
    public let section:String
    @OverflowWrapping
    public init(wParam:UInt64, lParam:Int64) {
        super(0x001A /*WM_SETTINGCHANGE*/,wParam,lParam)
        let strPtr:LPWSTR = LPWSTR(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(lParam)))
        section = rgfWcharStrToCharStr(strPtr).toString()
        flags = wParam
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
    internal const static func e2Num(tk:RgfEmHitTest):Int8{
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
    internal const static func num2e(num:Int8):RgfEmHitTest{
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
    internal const static func e2Num(tk:RgfEmMouseActivate):UInt8{
        return match (tk) {
            case Activate => 1u8
            case ActivateAndEat => 2u8
            case NoActivate => 3u8
            case NoActivateAndEat => 4u8
        }
    }
    internal const static func num2e(num:UInt8):RgfEmMouseActivate{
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
    internal func postProcess(){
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
                let eObj:RgfEvCreate = RgfEvCreate(wParam,lParam)
                let retv:Int32 = OnCreate(eObj)
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0002 /*WM_DESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0002,wParam,lParam)
                OnDestroy(eObj)
                return (0,eObj.isOverride)
            }
            case 0x0003 /*WM_MOVE*/ =>{=>
                let eObj:RgfEvMove = RgfEvMove(wParam,lParam)
                OnMove(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0005 /*WM_SIZE*/ =>{=>
                let eObj:RgfEvSize = RgfEvSize(wParam,lParam)
                OnSize(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0006 /*WM_ACTIVATE*/ =>{=>
                let eObj:RgfEvActivate = RgfEvActivate(wParam,lParam)
                OnActivate(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0007 /*WM_SETFOCUS*/ =>{=>
                let eObj:RgfEvSetFocus = RgfEvSetFocus(wParam,lParam)
                OnSetFocus(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
                let eObj:RgfEvKillFocus = RgfEvKillFocus(wParam,lParam)
                OnKillFocus(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x000A /*WM_ENABLE*/ =>{=>
                let eObj:RgfEvEnable = RgfEvEnable(wParam,lParam)
                OnEnable(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x000B /*WM_SETREDRAW*/ =>{=>
                let eObj:RgfEvSetRedraw = RgfEvSetRedraw(wParam,lParam)
                OnSetRedraw(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x000C /*WM_SETTEXT*/ =>{=>
                let eObj:RgfEvSetText = RgfEvSetText(wParam,lParam)
                let retv:Bool = OnSetText(eObj)
                return (Int64(if(retv){1}else{0}),eObj.isOverride)
            }
            case 0x000D /*WM_GETTEXT*/ =>{=>
                let eObj:RgfEvGetText = RgfEvGetText(wParam,lParam)
                var retv:Int64 = OnGetText(eObj)
                if(eObj.isOverride){
                    retv = eObj.postProcess(retv)
                }
                return (retv,eObj.isOverride)
            }
            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x000E,wParam,lParam)
                let retv:Int64 = OnGetTextlength(eObj)
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0010 /*WM_CLOSE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0010,wParam,lParam)
                OnCloss(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
                let eObj:RgfEvQueryEndSession = RgfEvQueryEndSession(wParam,lParam)
                let retv:Int64 = if(OnQueryEndSession(eObj)){1}else{0}
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0013,wParam,lParam)
                let retv:Int64 = if(OnQueryOpen(eObj)){1}else{0}
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0016 /*WM_ENDSESSION*/ =>{=>
                let eObj:RgfEvEndSession = RgfEvEndSession(wParam,lParam)
                OnEndSession(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0015,wParam,lParam)
                OnSysColorChange(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
                let eObj:RgfEvShow = RgfEvShow(wParam,lParam)
                OnShowWindow(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
                let eObj:RgfEvSettingChange = RgfEvSettingChange(wParam,lParam)
                OnSettingChange(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
                let eObj:RgfEvDevModeChange = RgfEvDevModeChange(wParam,lParam)
                OnDevModeChange(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
                let eObj:RgfEvActivateApp = RgfEvActivateApp(wParam,lParam)
                OnActivateApp(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001D /*WM_FONTCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001D,wParam,lParam)
                OnFontChange(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001E /*WM_TIMECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001E,wParam,lParam)
                OnTimeChange(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x001F /*WM_CANCELMODE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001F,wParam,lParam)
                OnCancelMode(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0020 /*WM_SETCURSOR*/ =>{=>
                let eObj:RgfEvSetCursor = RgfEvSetCursor(wParam,lParam)
                OnSetCursor(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
                let eObj:RgfEvMouseActivate = RgfEvMouseActivate(wParam,lParam)
                let retv:UInt8 = RgfEmMouseActivate.e2Num(OnMouseActivate(eObj))
                return (Int64(retv),eObj.isOverride)
            }
            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0022,wParam,lParam)
                OnChildActivate(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0023,wParam,lParam)
                OnQueueSync(eObj)
                return (Int64(0),eObj.isOverride)
            }
            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
                let eObj:RgfEvGetMinMaxInfo = RgfEvGetMinMaxInfo(wParam,lParam)
                OnGetMinMaxInfo(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return (Int64(0),eObj.isOverride)
            }
            case 0x0028 /*NEXTDLGCTL*/ =>{=>
                let eObj:RgfEvNextDlgCtl = RgfEvNextDlgCtl(wParam,lParam)
                OnNextDlgCtl(eObj)
                return (Int64(0),eObj.isOverride)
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
    //0x0024 WM_ICONERASEBKGND 这消息的使用已经大大减少，并且在现代Windows应用程序开发中很少见到，因为有更有效的绘图和更新机制

    // 窗口创建
    func OnCreate(e:RgfEvCreate):Int32{
        e.isOverride = false
        return 0;
    }
    // 窗口销毁
    func OnDestroy(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 窗口移动
    func OnMove(e:RgfEvMove):Unit{
        e.isOverride = false
    }
    // 窗口尺寸调整
    func OnSize(e:RgfEvSize):Unit{
        e.isOverride = false
    }
    // 窗口激活
    func OnActivate(e:RgfEvActivate):Unit{
        e.isOverride = false
    }
    // 窗口获得焦点
    func OnSetFocus(e:RgfEvSetFocus):Unit{
        e.isOverride = false
    }
    // 窗口失去焦点
    func OnKillFocus(e:RgfEvKillFocus):Unit{
        e.isOverride = false
    }
    // 窗口启用或禁用
    func OnEnable(e:RgfEvEnable):Unit{
        e.isOverride = false
    }
    // 窗口是否可重绘
    func OnSetRedraw(e:RgfEvSetRedraw):Unit{
        e.isOverride = false
    }
    // 窗口设置文本
    func OnSetText(e:RgfEvSetText):Bool{
        e.isOverride = false
        return true
    }
    // 获取窗口指定长度字符串
    func OnGetText(e:RgfEvGetText):Int64{
        e.isOverride = false
        return 0
    }
    // 获取字符串长度
    func OnGetTextlength(e:RgfEvCore):Int64{
        e.isOverride = false
        return 0
    }
    // 获取字符串长度
    func OnCloss(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当用户选择结束会话或应用程序调用某个系统关闭函数时触发
    func OnQueryEndSession(e:RgfEvQueryEndSession):Bool{
        e.isOverride = false
        // 出于尊重用户的选择，应该返回 true
        return true
    }
    // 当用户请求将窗口还原到其以前的大小和位置时，发送到图标
    func OnQueryOpen(e:RgfEvCore):Bool{
        e.isOverride = false
        return true
    }
    // 系统处理OnQueryEndSession的结果后，会将OnEndSession发送到应用程序。 OnEndSession消息通知应用程序会话是否已结束
    func OnEndSession(e:RgfEvEndSession):Unit{
        e.isOverride = false
    }
    // 系统配色更改
    func OnSysColorChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 窗口显示或隐藏
    func OnShowWindow(e:RgfEvShow):Unit{
        e.isOverride = false
    }
    // 系统在参数设置更改时触发
    func OnSettingChange(e:RgfEvSettingChange):Unit{
        e.isOverride = false
    }
    // 在用户更改设备模式设置时触发
    func OnDevModeChange(e:RgfEvDevModeChange):Unit{
        e.isOverride = false
    }
    // 激活应用状态更改
    func OnActivateApp(e:RgfEvActivateApp):Unit{
        e.isOverride = false
    }
    // 系统字体资源更改
    func OnFontChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 系统时间被更改
    func OnTimeChange(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 取消某些模式，例如鼠标捕获。或当显示对话框或消息框时触发
    func OnCancelMode(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 未捕获鼠标输入并且鼠标光标在窗口内移动
    func OnSetCursor(e:RgfEvSetCursor):Unit{
        e.isOverride = false
    }
    // 鼠标激活窗口
    func OnMouseActivate(e:RgfEvMouseActivate):RgfEmMouseActivate{
        e.isOverride = false
        return RgfEmMouseActivate.Activate
    }
    // 如果窗口是多文档接口 (MDI) 子窗口，则当用户单击窗口的标题栏或者当激活、移动窗口或调整其大小时触发
    func OnChildActivate(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 由基于计算机的训练 (CBT) 应用程序发送触发
    func OnQueueSync(e:RgfEvCore):Unit{
        e.isOverride = false
    }
    // 当窗口的大小或位置即将更改时，发送到窗口。 应用程序可以使用此消息来替代窗口的默认最大大小和位置，或者其默认的最小或最大跟踪大小
    func OnGetMinMaxInfo(e:RgfEvGetMinMaxInfo):Unit{
        e.isOverride = false
    }
    func OnNextDlgCtl(e:RgfEvNextDlgCtl):Unit{
        e.isOverride = false
    }
}