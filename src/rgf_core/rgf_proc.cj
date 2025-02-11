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
    public var lpCreateParams:LPVOID;
    public var hInstance:HINSTANCE;
    public var hMenu:HMENU;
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
            this.lpCreateParams = stu.lpCreateParams
            this.hInstance = stu.hInstance
            this.hMenu = stu.hMenu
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
            this.lpCreateParams = LPVOID();
            this.hInstance = HINSTANCE();
            this.hMenu = HMENU();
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
    | restored //窗口已调整大小，但 Minimized 和 Maximized 值都不适用。
    internal const static func e2Num(tk:RgfEmSize):UInt8{
        return match (tk) {
            case MaxHide => 4u8
            case Maximized => 2u8
            case MaxShow => 3u8
            case Minimized => 1u8
            case restored => 0u8
        }
    }
    internal const static func num2e(num:UInt8):RgfEmSize{
        return match (num) {
            case 4u8 => MaxHide
            case 2u8 => Maximized
            case 3u8 => MaxShow
            case 1u8 => Minimized
            case 0u8 => restored
            case _ => restored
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
        super(0x0003 /*WM_MOVE*/,wParam,lParam)
        state = RgfEmSize.num2e(UInt8(wParam))
        width = LOWORD(lParam)
        height = HIWORD(lParam)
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
    func callEvent(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):(Int64,Bool){
        return match (uMsg) {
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
            case _ =>{=>
                return (0,false)
            }
        }()
    }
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
}