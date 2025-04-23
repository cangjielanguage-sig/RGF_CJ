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
import std.binary.*

import std.collection.{ArrayList}
/*
    约定：方法名始终以 rgf 开头
    方法主要作用于或主要相关于窗口时，rgfWin+方法名
    方法主要作用于或主要相关于系统时，rgfSys+方法名
    方法主要作用于或主要相关于辅助时，rgfUtil+方法名
    定义辅助类时，Rgf + 辅助相关名 + Utils
    其余遵守仓颉命名规范
*/

// ---------- 以下为内部方法

internal func refTagRECT2FRect(c:RECT):FRect{
    return FRect(Float32(c.left),Float32(c.top),Float32(c.right),Float32(c.bottom))
}
internal func refFRect2TagREC(c:FRect):RECT{
    return RECT(Int32(c.left),Int32(c.top),Int32(c.right),Int32(c.bottom))
}

// 仓颉平台数值安全转UInt64(适用于 32/64平台)
// ! 将内存数据按照内存bit解释为另一种格式，符号位自动转换，自动进行原码、反码、补码转换
@When[debug]
internal func rgfUtilUIntNativeSafeToInt64(native:UIntNative):Int64{
    var uint64:UInt64 = UInt64(native)
    if(UInt64(UIntNative.Max) == UInt64.Max){
        // 64
        if(uint64 > UInt64(Int64.Max)){
            println(rgfMessageNote + rgfNegativeReinter + "\n")
            return -Int64((!uint64 & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) + 1)
        }
    }else{
        // 32
        if(uint64 > UInt64(Int32.Max)){
            println(rgfMessageNote + rgfNegativeReinter + "\n")
            return -Int64((!uint64 & 0b01111111_11111111_11111111_11111111) + 1)
        }
    }
    return Int64(uint64)
}
@When[debug]
internal func rgfUtilInt64SafeToUIntNative(i64:Int64):UIntNative{
    if(UInt64(UIntNative.Max) == UInt64.Max){
        // 64
        if(i64 < 0){
            println(rgfMessageNote + rgfNegativeReinter + "\n")
            return UIntNative(!(-i64 - 1) & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) +
                0b10000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000
        }
    } else{
        // 32
        if(i64 < 0){
            println(rgfMessageNote + rgfNegativeReinter + "\n")
            return UIntNative(!(-i64 - 1) & 0b01111111_11111111_11111111_11111111) +
                0b10000000_00000000_00000000_00000000
        }
    }
    return UIntNative(i64)
}
@When[!debug]
internal func rgfUtilUIntNativeSafeToInt64(native:UIntNative):Int64{
    var uint64:UInt64 = UInt64(native)
    if(UInt64(UIntNative.Max) == UInt64.Max){
        // 64
        if(uint64 > UInt64(Int64.Max)){
            return -Int64((!uint64 & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) + 1)
        }
    }else{
        // 32
        if(uint64 > UInt64(Int32.Max)){
            return -Int64((!uint64 & 0b01111111_11111111_11111111_11111111) + 1)
        }
    }
    return Int64(uint64)
}
@When[!debug]
internal func rgfUtilInt64SafeToUIntNative(i64:Int64):UIntNative{
    if(UInt64(UIntNative.Max) == UInt64.Max){
        // 64
        if(i64 < 0){
            return UIntNative(!(-i64 - 1) & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) +
                0b10000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000
        }
    } else{
        // 32
        if(i64 < 0){
            return UIntNative(!(-i64 - 1) & 0b01111111_11111111_11111111_11111111) +
                0b10000000_00000000_00000000_00000000
        }
    }
    return UIntNative(i64)
}
// 设置窗口为主窗口(主窗口退出则跳出消息循环)(私有方法，被封装)
internal func rgfWinSetMainWin(rgfWin:WinCore,isMainWin:Bool):Bool{
    if(rgfWin.gfState >= GFState.Initialized){
        unsafe { rApiGfClassSetMainWin(rgfWin.basePackage,isMainWin); }
        return true
    }
    return false
}
// 字符串编码转换与自动释放
public func rgfStrToCStr<T>(str:String,callback:(cStr:LPWSTR)->T){
    let cStr = rgfStrToWcharStr(str)
    let tmp:T = callback(cStr)
    rApiReleaseWcharStr(cStr)
    return tmp
}
// 自动创建CType内存，并且自动释放
public func rgfSafeCStruct<T,RT>(count:Int64,callback:(data:CPointer<T>)->RT) where T <: CType{
    let tmp = unsafe{ LibC.malloc<T>(count:count) }
    let retv:RT = callback(tmp)
    unsafe{ LibC.free<T>(tmp) }
    return retv
}

// ---------- 以下为公开方法
/**
 * DefWindowProc 包装函数
 */
public func rgfDefWindowProc(hWnd:RgfHwnd , uMsg:UInt32, wParam:UInt64, lParam:Int64){
    return winDefWindowProcW(rgfUtilRgfHwndToHwnd(hWnd),uMsg,wParam,lParam)
}
/**
*  @brief 从内存比特层面重解释数据值(类似C++的联合体类型)
*  @param T1 需要重解释的值
*  @return T2 重新解释后的值
*/
public func rgfUtilRedefBit<T1,T2>(v:T1):T2 where T1 <: LittleEndianOrder<T1> & CType,T2 <: LittleEndianOrder<T2> & CType{
    let minSize = Int64(max(Int64(sizeOf<T1>()),Int64(sizeOf<T2>())))
    let buffer: Array<Byte> = Array<Byte>(minSize,repeat:0)/*ArrayList<Byte>(minSize,{idx=>0}).toArray()*/ // <-- 此处是为了兼容 Cangjie 0.53.4 
    v.writeLittleEndian(buffer)
    return T2.readLittleEndian(buffer)
}
/*
public func rgfUtilInt64InterToUInt64(v:Int64):UInt64{
    if(v < 0){
        return UInt64(!(-v - 1) & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000
    }
    return UInt64(v)
}
public func rgfUtilUInt64InterToInt64(v:UInt64):Int64{
    if(v > UInt64(Int64.Max)){
        return -Int64((!v & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) + 1)
    }
    return Int64(v)
}
public func rgfUtilInt32InterToUInt32(v:Int32):UInt32{
    if(v < 0){
        return UInt32(!(-v - 1) & 0b01111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000
    }
    return UInt32(v)
}
public func rgfUtilUInt32InterToInt32(v:UInt32):Int32{
    if(v > UInt32(Int32.Max)){
        return -Int32((!v & 0b01111111_11111111_11111111_11111111) + 1)
    }
    return Int32(v)
}
public func rgfUtilInt16InterToUInt16(v:Int16):UInt16{
    if(v < 0){
        return UInt16(!(-v - 1) & 0b01111111_11111111) +
            0b10000000_00000000
    }
    return UInt16(v)
}
public func rgfUtilUInt16InterToInt16(v:UInt16):Int16{
    if(v > UInt16(Int16.Max)){
        return -Int16((!v & 0b01111111_11111111) + 1)
    }
    return Int16(v)
}
public func rgfUtilInt8InterToUInt8(v:Int8):UInt8{
    if(v < 0){
        return UInt8(!(-v - 1) & 0b01111111) +
            0b10000000
    }
    return UInt8(v)
}
public func rgfUtilUInt8InterToInt8(v:UInt8):Int8{
    if(v > UInt8(Int8.Max)){
        return -Int8((!v & 0b01111111) + 1)
    }
    return Int8(v)
}
*/


/**
*  @brief RgfHwnd 转 Win Hwnd
*  @param rgfHwnd  Rgf窗口句柄
*  @return windows Hwnd窗口句柄
*/
public func rgfUtilRgfHwndToHwnd(rgfHwnd:RgfHwnd):HWND{
    return HWND(rgfUll2Ptr(rgfHwnd))
}
/**
*  @brief RgfHdc 转 Win HDC
*  @param rgfHwnd  RgfHdc设备上下文
*  @return windows HDC设备上下文
*/
public func rgfUtilRgfHdcToHdc(rgfHdc:RgfHdc):HDC{
    return HDC(rgfUll2Ptr(rgfHdc))
}
/**
*  @brief 通过句柄获取窗口类
*  @param rgfHwnd  Rgf窗口句柄
*  @return 对应句柄的窗口类
*/
public func rgfGetRgfClass(rgfHwnd:RgfHwnd):Option<WinCore>{
    gfClassFromHandlePermanent(rgfHwnd)
}
/**
*  @brief 获取全局上下文
*  @return Context
*/
public func rgfGetContext():Option<Context>{
    return context
}

/**
*  @brief 获取鼠标光标在桌面坐标系下的位置
*  @return Point
*/
public func rgfGetCursorPos():Point{
    let pos:CPointer<POINT> = unsafe{ LibC.malloc<POINT>() }
    var retv:Option<Point> = Option<Point>.None
    if(winGetCursorPos(pos)){
        retv = Point.toClass(unsafe{ pos.read() })
    }
    unsafe{ LibC.free<POINT>(pos) }
    if(retv.isSome()){
        return retv.getOrThrow()
    }else{
        throw WinException(winGetLastError())
    }
}

/**
*  @brief 获取点所在的显示器工作区宽高
*  @param x  桌面坐标系下的X轴值
*  @param Y  桌面坐标系下的Y轴值
*  @return Rect
*/
public func rgfGetMonitorFromPoint(x:Int32,y:Int32):Rect{
    let rectPtr:CPointer<RECT> = unsafe{ LibC.malloc<RECT>() }
    unsafe{ rectPtr.write(Rect(x,y,0,0).toStruct()) }
    var retv:Option<Rect> = Option<Rect>.None
    if(winEnumDisplayMonitors(CPointer(), CPointer(), {hMonitor:HMONITOR, hdcMonitor:HDC, lprcMonitor:LPRECT, dwData:LPARAM=>
        let rectPtr:CPointer<RECT> = unsafe{ CPointer<RECT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(dwData))) }
        var rectTmp:RECT = unsafe{rectPtr.read()}
        if(winPtInRect(lprcMonitor,unsafe{Point(rectTmp.left,rectTmp.top).toStruct()})){
            let tmpMtr = unsafe{ LibC.malloc<MONITORINFO>() }
            var tmpC = MONITORINFO()
            tmpC.cbSize = 40
            unsafe{ tmpMtr.write(tmpC) }
            if (winGetMonitorInfoW(hMonitor, tmpMtr)) {
                tmpC = unsafe{ tmpMtr.read() }
                // 获取显示器的宽度和高度
                unsafe{ rectPtr.write(tmpC.rcWork) }
                return 1
            }
        }
        return 0
    }, rgfUtilUIntNativeSafeToInt64(rectPtr.toUIntNative()))){
        retv = Rect.toClass(unsafe{ rectPtr.read() })
    }
    unsafe{ LibC.free<RECT>(rectPtr) }
    if(retv.isSome()){
        return retv.getOrThrow()
    }else{
        throw WinException(winGetLastError())
    }
}
public func rgfGetMonitorFromPoint(pos:Point):Rect{
    return rgfGetMonitorFromPoint(pos.x,pos.y)
}
public func rgfGetMonitorFromPoint(pos:FPoint):Rect{
    return rgfGetMonitorFromPoint(Int32(pos.x),Int32(pos.y))
}

/**
*  @brief 判断窗口是否为主窗口
*  @param rgfWin  窗口类
*  @return 是否为主窗口
*/
public func rgfWinIsMainWin(rgfWin:WinCore):Bool{
    if(rgfWin.gfState >= GFState.Initialized){
        return unsafe { rApiGfClassGetMainWin(rgfWin.basePackage); }
    }
    return false
}
/**
*  @brief 判断窗口是否为主窗口
*  @param hWnd      窗口句柄
*  @return 是否为主窗口
*/
public func rgfWinIsMainWin(hWnd:RgfHwnd):Bool{
    return haveMainWin && hWnd == mainWinHwnd.toUIntNative()
}
/**
*  @brief 判断窗口是否为主窗口
*  @param rgfWin  窗口接口
*  @return 是否为主窗口
*/
public func rgfWinIsMainWin(rgfWin:IWinMethod):Bool{
    return rgfWinIsMainWin(rgfWin.hWnd)
}
/**
*  @brief 设置窗口Icon图标
*  @param hWnd      窗口句柄
*  @param iconPath    图标路径
*/
public func rgfWinSetIcon(hWnd:RgfHwnd,iconPath:String):Unit{
    let path:LPWSTR = unsafe{ rgfStrToWcharStr(iconPath) }
    let hIcon:HICON = unsafe{ HICON(
            winLoadImageW(
                CPointer<UNUSED>(),
                path,
                1/*IMAGE_ICON*/,
                0,0,
                0x0010/*LR_LOADFROMFILE*/ | 
                0x0040/*LR_DEFAULTSIZE*/ | 
                0x8000/*LR_SHARED*/
            )
        ) 
    }
    unsafe{ 
        rApiReleaseWcharStr(path)
        if(!hIcon.isNull()){
            let hwnd:HWND = HWND(rgfUll2Ptr(hWnd))
            // 设置大图标
            winSendMessageW(hwnd, 0x0080/*WM_SETICON*/, UInt64(1/*ICON_BIG*/), rgfUtilUIntNativeSafeToInt64(hIcon.toUIntNative()));
            // 设置小图标
            winSendMessageW(hwnd, 0x0080/*WM_SETICON*/, UInt64(0/*ICON_SMALL*/), rgfUtilUIntNativeSafeToInt64(hIcon.toUIntNative()));
        }
    }
}
/**
*  @brief 设置窗口Icon图标
*  @param rgfWin    窗口类
*  @param iconPath    图标路径
*/
public func rgfWinSetIcon(rgfWin:WinCore,iconPath:String):Unit{
    if(rgfWin.gfState >= GFState.Created){
        rgfWinSetIcon(rgfWin.hWnd,iconPath)
    }
    throw Exception(rgfErrorWinUncreated)
}
/**
*  @brief 设置窗口Icon图标
*  @param rgfWin      窗口接口
*  @param iconPath    图标路径
*/
public func rgfWinSetIcon(rgfWin:IWinMethod,iconPath:String):Unit{
    rgfWinSetIcon(rgfWin.hWnd,iconPath)
}
/**
*  @brief 设置一个定时器
*  @param callback    回调的@C Lambda表达式
*  @param parameter   回调函数的参数
*  @param dueTime     首次执行等待时间
*  @param period      每次间隔时间
*  @return 成功返回定时器句柄
*  @note 凡是本函数创建的定时器，都需要销毁
*/
public func rgfCreateSysTimer(callback:CFunc<(CPointer<Unit>, UInt8) -> Unit>,parameter:CPointer<Unit>,dueTime:UInt32,period:UInt32):RgfTimer{
    let phNewTimer:PHANDLE = unsafe{ LibC.malloc<HANDLE>() }
    var hde:?HANDLE = None
    let retv:Bool = winCreateTimerQueueTimer(
        phNewTimer,
        rgfUll2Ptr(0),
        callback,
        parameter,
        dueTime,
        period,
        0x00000000u32 /*WT_EXECUTEDEFAULT*/ |
        0x00000010u32 /*WT_EXECUTELONGFUNCTION*/
    ) != 0
    if(retv){
        hde = unsafe{ phNewTimer.read() }
    }
    unsafe{ LibC.free<HANDLE>(phNewTimer) }
    if(!retv){
        throw WinException(winGetLastError())
    }
    return hde.getOrThrow()
}
/**
* @brief 注销一个定时器
* @param timer    定时器句柄
*/
public func rgfDestroySysTimer(timer:RgfTimer):Unit{
    if(!winDeleteTimerQueueTimer(rgfUll2Ptr(0),timer,rgfUll2Ptr(0)) == 0){
        throw WinException(winGetLastError())
    }
}

// ---- 以下方法在窗口类中也存在


/**
*  @brief 捕获鼠标
*  @param hWnd      窗口句柄
*  @return 是否成功
*/
public func rgfCaptureMouse(hWnd:RgfHwnd):Bool{ 
    let ChWnd:HWND  = unsafe { winGetCapture() };
    let hwnd:HWND = rgfUtilRgfHwndToHwnd(hWnd)
    if (ChWnd.toUIntNative() != hwnd.toUIntNative()) {
        return unsafe{ winSetCapture(hwnd) } 
    }
    return false
}
/**
*  @brief 释放鼠标
*  @param hWnd      窗口句柄
*  @return 是否成功
*/
public func rgfReleaseMouse(hWnd:RgfHwnd):Bool{ 
    let ChWnd:HWND  = unsafe { winGetCapture() };
    let hwnd:HWND = rgfUtilRgfHwndToHwnd(hWnd)
    if (ChWnd.toUIntNative() == hwnd.toUIntNative()) {
        return unsafe{ winReleaseCapture(hwnd) } 
    }
    return false
}
/**
*  @brief 设置窗口获得焦点
*  @param hWnd      窗口句柄
*  @return 原持有焦点的窗口句柄
*/
public func rgfSetFocus(hWnd:RgfHwnd):RgfHwnd{ 
    unsafe{ winSetFocus(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
/**
*  @brief 获取当前持有焦点的窗口
*  @return 窗口句柄
*/
public func rgfGetFocus():RgfHwnd{ 
    unsafe{ winGetFocus().toUIntNative() } 
}
/**
*  @brief 设置窗口激活
*  @param hWnd      窗口句柄
*  @return 原激活窗口句柄
*/
public func rgfSetActiveWindow(hWnd:RgfHwnd):RgfHwnd{ 
    unsafe{ winSetActiveWindow(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
/**
*  @brief 获取当前激活的窗口句柄
*  @return 窗口句柄
*/
public func rgfGetActiveWindow():RgfHwnd{ 
    return unsafe{ winGetActiveWindow().toUIntNative() } 
}
/**
*  @brief 设置窗口是否可用
*  @param hWnd      窗口句柄
*  @param bEnable 是否可用
*/
public func rgfEnableWindow(hWnd:RgfHwnd,bEnable:Bool):Bool{ 
    unsafe{ winEnableWindow(rgfUtilRgfHwndToHwnd(hWnd),bEnable) } 
}
/**
*  @brief 获取窗口是否可用
*  @return 是否可用
*/
public func rgfIsWindowEnabled(hWnd:RgfHwnd):Bool{ 
    unsafe{ winIsWindowEnabled(rgfUtilRgfHwndToHwnd(hWnd)) } 
}
/**
*  @brief 移动窗口
*  @param hWnd      窗口句柄
*  @param x         左边
*  @param y         顶边
*  @param nWidth    宽度
*  @param nHeight   高度
*  @return 是否成功
*/
public func rgfMoveWindow(hWnd:RgfHwnd,x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool{
    return winMoveWindow(rgfUtilRgfHwndToHwnd(hWnd),x,y,nWidth,nHeight,true);
}
/**
*  @brief 移动窗口
*  @param hWnd      窗口句柄
*  @param rect 矩形
*  @return 是否成功
*/
public func rgfMoveWindow(hWnd:RgfHwnd,rect: Rect):Bool{
    return rgfMoveWindow(hWnd,rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
}
/**
*  @brief 移动窗口
*  @param hWnd      窗口句柄
*  @param rect 浮点矩形
*  @return 是否成功
*/
public func rgfMoveWindow(hWnd:RgfHwnd,rect: FRect):Bool{
    return rgfMoveWindow(hWnd,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top))
}
/**
*  @brief 设置窗口是否显示
*  @param hWnd      窗口句柄
*  @param show 是否显示
*/
public func rgfShowWindow(hWnd:RgfHwnd,show:Bool):Bool{
    return unsafe{ winShowWindow(rgfUtilRgfHwndToHwnd(hWnd),if(show){ 1/*SW_SHOWNORMAL*/ }else{ 0/*SW_HIDE*/ }) } 
}
/**
*  @brief 获取窗口是否显示
*  @param hWnd      窗口句柄
*  @return 是否显示
*/
public func rgfIsShowWindow(hWnd:RgfHwnd):Bool{
    return unsafe{ winIsWindowVisible(rgfUtilRgfHwndToHwnd(hWnd)) } 
}
/**
*  @brief 获取当前窗口的父窗口
*  @param hWnd      窗口句柄
*  @return 父窗口句柄
*/
public func rgfGetParent(hWnd:RgfHwnd):RgfHwnd{ 
    return unsafe{ winGetParent(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
/**
*  @brief 为窗口设置新父窗口
*  @param hWndChild      窗口句柄
*  @param hWndNewParent 父窗口句柄
*  @return 原父窗口句柄，失败则为 0
*/
public func rgfSetParent(hWndChild:RgfHwnd,hWndNewParent:RgfHwnd):RgfHwnd{ 
    return unsafe{ winSetParent(rgfUtilRgfHwndToHwnd(hWndChild),rgfUtilRgfHwndToHwnd(hWndNewParent)).toUIntNative() } 
}
/**
*  @brief 判断当前窗口是否为指定窗口的子窗口
*  @param hWndParent 父窗口句柄
*  @param hWnd 窗口句柄
*  @return 是否为子窗口
*/
public func rgfIsChild(hWndParent:RgfHwnd,hWnd:RgfHwnd):Bool{ 
    return unsafe{ winIsChild(rgfUtilRgfHwndToHwnd(hWndParent),rgfUtilRgfHwndToHwnd(hWnd)) } 
}
/**
*  @brief 获取客户区矩形
*  @param hWnd      窗口句柄
*  @return Rect
*/
public func rgfGetClientRect(hWnd:RgfHwnd):Rect{ 
    let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
    let retv:Bool = winGetClientRect(rgfUtilRgfHwndToHwnd(hWnd),lpRect)
    let retRect:RECT = unsafe{ lpRect.read() }
    unsafe{ LibC.free<RECT>(lpRect) }
    if(retv){
        return Rect.toClass(retRect)
    }else{
        throw WinException(winGetLastError())
    }
}
/**
*  @brief 获取窗口矩形
*  @param hWnd      窗口句柄
*  @return Rect
*/
public func rgfGetWindowRect(hWnd:RgfHwnd):Option<Rect>{
    let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
    let retv:Bool = winGetWindowRect(rgfUtilRgfHwndToHwnd(hWnd),lpRect)
    let retRect:RECT = unsafe{ lpRect.read() }
    unsafe{ LibC.free<RECT>(lpRect) }
    if(retv){
        return Rect.toClass(retRect)
    }else{
        return Option<Rect>.None
    }
}
/**
*  @brief 设置监听鼠标悬停
*  @param hWnd      窗口句柄
*  @param noNClient 是否为非客户区
*  @param hoverTime 悬停触发时间
*  @return 是否成功
*/
public func rgfMouseHover(hWnd:RgfHwnd,hoverTime: UInt32,noNClient!: Bool = false):Bool{
    // 悬停时间为0则取消悬停
    let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
    var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
    tmpObj.hwndTrack = rgfUtilRgfHwndToHwnd(hWnd)
    if(hoverTime == 0){
        tmpObj.dwFlags = 0x80000000/*TME_CANCEL*/ | 0x00000001/*TME_HOVER*/
        if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
        tmpObj.dwHoverTime = 0xFFFFFFFF/*HOVER_DEFAULT*/
    }else{
        tmpObj.dwFlags = 0x00000001/*TME_HOVER*/
        if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
        tmpObj.dwHoverTime = hoverTime
    }
    tmpObj.cbSize = 24
    unsafe{ tmp.write(tmpObj) }
    let retv = winTrackMouseEvent(tmp)
    unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
    return retv
}
/**
*  @brief 设置监听鼠标离开
*  @param hWnd      窗口句柄
*  @param use       是否监听
*  @param noNClient 是否为非客户区
*  @return 是否成功
*/
public func rgfMouseLeave(hWnd:RgfHwnd,use: Bool,noNClient!: Bool = false):Bool{
    // 悬停时间为0则取消悬停
    let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
    var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
    tmpObj.hwndTrack = rgfUtilRgfHwndToHwnd(hWnd)
    if(use){
        tmpObj.dwFlags = 0x00000002/*TME_LEAVE*/
        if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
    }else{
        tmpObj.dwFlags = 0x80000000/*TME_CANCEL*/ | 0x00000002/*TME_LEAVE*/
        if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
    }
    tmpObj.cbSize = 24
    unsafe{ tmp.write(tmpObj) }
    let retv = winTrackMouseEvent(tmp)
    unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
    return retv
}
/**
*  @brief 客户区转屏幕
*  将当前客户区坐标转换为屏幕坐标
*  @param hWnd      窗口句柄
*  @param point 点
*  @return 转换后点
*/
public func rgfClientToScreen(hWnd:RgfHwnd,point:Point):Option<Point>{ 
    let hwnd = rgfUtilRgfHwndToHwnd(hWnd)
    let ptr = unsafe{ LibC.malloc<POINT>() }
    unsafe{ ptr.write(point.toStruct()) }
    var retvPt:Option<Point> = Option<Point>.None
    if(winClientToScreen(hwnd,ptr)){
        retvPt = Point.toClass( unsafe{ ptr.read() } )
    }
    unsafe{ LibC.free(ptr) }
    return retvPt
}
/**
*  @brief 屏幕转客户区
*  将当前屏幕坐标转换为客户区坐标
*  @param hWnd      窗口句柄
*  @param point 点
*  @return 转换后点
*/
public func rgfScreenToClient(hWnd:RgfHwnd,point:Point):Option<Point>{ 
    let hwnd = rgfUtilRgfHwndToHwnd(hWnd)
    let ptr = unsafe{ LibC.malloc<POINT>() }
    unsafe{ ptr.write(point.toStruct()) }
    var retvPt:Option<Point> = Option<Point>.None
    if(winScreenToClient(hwnd,ptr)){
        retvPt = Point.toClass( unsafe{ ptr.read() } )
    }
    unsafe{ LibC.free(ptr) }
    return retvPt
}
/**
*  @brief 获取窗口DC
*  @param hWnd      窗口句柄
*  @return 窗口DC
*  @attention 凡是获取的窗口DC都一定要通过 hdcRelease 释放
*/
public func rgfHdcAcquire(hWnd:RgfHwnd):RgfHdc{
    return unsafe { winGetWindowDC (rgfUtilRgfHwndToHwnd(hWnd)) }.toUIntNative()
}
/**
*  @brief 释放窗口DC
*  @param hWnd      窗口句柄
*  @param 窗口DC
*/
public func rgfHdcRelease(hWnd:RgfHwnd,hdc:RgfHdc):Int32{
    return unsafe { winReleaseDC (rgfUtilRgfHwndToHwnd(hWnd),rgfUtilRgfHdcToHdc(hdc)) }
}


// ---------- 以下为矩形运算辅助函数


public class RectUtils {
    private init(){}
    /**
    *  @brief 转文本
    *  @return 格式化文本对象
    *  本方法将内部内容转换为格式化字符串
    */
    public static func toString<T>(rect:Rect){
        return "{L:" + rect.left.toString() + ",T:" + rect.top.toString() + ",R:" + rect.right.toString() + ",B:" + rect.bottom.toString() + "}"
    }

    /**
    *  @brief 检查两个矩形是否相交
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @return 返回相交部分
    */
    public static func intersect(rect1:Rect, rect2:Rect):Option<Rect> {
        var result:Rect = Rect(
            max(rect1.left, rect2.left),
            max(rect1.top, rect2.top),
            min(rect1.right, rect2.right),
            min(rect1.bottom, rect2.bottom)
        )

        if((result.left < result.right) && (result.top < result.bottom)){
            return result;
        }else{
            return Option<Rect>.None
        }
    }

    /**
    *  @brief 检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @return 0 无; 1;横向并列 2;总向并列
    */
    public static func abreast(rect1:Rect, rect2:Rect):Int8{
        if(rect1.top == rect2.top && rect1.bottom == rect2.bottom){
            return 1//横向并列
        }else if(rect1.left == rect2.left && rect1.right == rect2.right){
            return 2//纵向并列
        }
        return 0
    }

    /**
    *  @brief 计算两个RECT相减后的剩余区域矩形集合
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 返回减去后的矩形数组
    */
    public static func subtract(rect1:Rect, rect2:Rect, haveIntersect!:Option<Rect> = Option<Rect>.None): Array<Rect>{
        let result:ArrayList<Rect> = ArrayList<Rect>()
    
        // 检查两个矩形是否相交
        if (let Some(intersection) <- if(haveIntersect.isNone()){ intersect(rect1, rect2) }else{ haveIntersect.getOrThrow() }) {
            // 如果相交，计算四个可能的剩余区域
            var left:Rect = Rect();
            var top:Rect = Rect();
            var right:Rect = Rect();
            var bottom:Rect = Rect();
    
            // 上方区域
            if (intersection.top > rect1.top) {// 交集顶部大于矩形顶部
                result.add(Rect(
                    rect1.left,
                    rect1.top,
                    rect1.right,
                    intersection.top,
                ));
            }else if(intersection.top > rect2.top){
                result.add(Rect(
                    rect2.left,
                    rect2.top,
                    rect2.right,
                    intersection.top
                ));
            }
    
            // 左边区域
            if (intersection.left > rect1.left) {
                result.add(Rect(
                    rect1.left,
                    intersection.top,
                    intersection.left,
                    intersection.bottom
                ));
            }else if(intersection.left > rect2.left){
                result.add(Rect(
                    rect2.left,
                    intersection.top,
                    intersection.left,
                    intersection.bottom
                ));
            }
    
            // 右边区域
            if (intersection.right < rect1.right) {
                result.add(Rect(
                    intersection.right,
                    intersection.top,
                    rect1.right,
                    intersection.bottom
                ));
            }else if (intersection.right < rect2.right) {
                result.add(Rect(
                    intersection.right,
                    intersection.top,
                    rect2.right,
                    intersection.bottom
                ));
            }
    
            // 下方区域
            if (intersection.bottom < rect1.bottom) {// 交集顶部大于矩形顶部
                result.add(Rect(
                    rect1.left,
                    intersection.bottom,
                    rect1.right,
                    rect1.bottom
                ));
            }else if(intersection.bottom < rect2.bottom){
                result.add(Rect(
                    rect2.left,
                    intersection.bottom,
                    rect2.right,
                    rect2.bottom
                ));
            }
        } else {
            // 如果没有相交，则第一个矩形就是剩余区域
            result.add(rect1);
        }
        return result.toArray();
    }

    /**
    *  @brief 计算两个RECT相加的结果
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 成功则返回相加后的矩形
    */
    public static func addition(rect1:Rect, rect2:Rect, haveAbreast!:Option<Int8> = Option<Int8>.None):Option<Rect>{
        if(let Some(abreast) <- if(haveAbreast.isNone()){ abreast(rect1, rect2) }else{ haveAbreast }){
            if(abreast == 1 && min(rect1.right,rect2.right) > max(rect1.left,rect2.left)){//横向并列
                var result:Rect = Rect(
                    min(rect1.left,rect2.left),
                    rect1.top,
                    max(rect1.right,rect2.right),
                    rect1.bottom
                )
                return result
            }else if(abreast == 2 && min(rect1.bottom,rect2.bottom) > max(rect1.top,rect2.top)){//纵向并列
                var result:Rect = Rect(
                    rect1.left,
                    min(rect1.top,rect2.top),
                    rect1.right,
                    max(rect1.bottom,rect2.bottom)
                )
                return result
            }
        }
        return Option<Rect>.None
    }

    /**
    *  @brief 计算所有矩形的外接矩形
    *  @param arr 矩形数组
    *  @return 成功则返回相加后的矩形
    */
    public static func bounding(arr:Array<Rect>):Option<Rect>{
        if(arr.size < 0){ return Option<Rect>.None  }
        var left:Int32 = Int32.Max
        var top:Int32 = Int32.Max
        var right:Int32 = Int32.Min
        var bottom:Int32 = Int32.Min
        for(e in arr){
            left = min(left,e.left)
            top = min(top,e.top)
            right = max(right,e.right)
            bottom = max(bottom,e.bottom)
        }
        var result:Rect = Rect(left,top,right,bottom)
        return result
    }

    /**
    *  @brief 判断一个点是否在矩形内（包括边界情况）
    *  @param rect 矩形数组
    *  @param pos  坐标点
    *  @return 是否存在
    */
    public static func posInRect(rect:Rect,pos:Point):Bool{
        if(
            pos.x >= rect.left && pos.x <= rect.right &&
            pos.y >= rect.top && pos.y <= rect.bottom
        ){
            return true
        }
        return false
    }
}

// ---------- 以下为颜色运算辅助函数

public class ColorUtils {
    private init(){}

    /**
    *  @brief  色彩线性差值
    *  @param color1 色彩1
    *  @param color2 色彩2
    *  @param t      步值 [0,1]
    *  @return 插值后的浮点色彩值
    */
    public static func lerp(color1:Color, color2:Color, t:Float32):Color {
        // 确保 t 在 [0, 1] 范围内
        let tmpv = min(max(t, 0.0), 1.0);
        return Color(
            color1.r + (color2.r - color1.r) * t,
            color1.g + (color2.g - color1.g) * t,
            color1.b + (color2.b - color1.b) * t,
            color1.a + (color2.a - color1.a) * t
        );
    }
}
