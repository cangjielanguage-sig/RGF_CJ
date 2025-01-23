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
import std.collection.{ArrayList}
/*
    约定：方法名始终以 rgf 开头
    方法主要作用于或主要相关于窗口时，方法名+Win
    方法主要作用于或主要相关于系统时，方法名+Sys
    辅助相关方法名 + Util
*/

// ---------- 以下为内部方法

internal func refTagRECT2FRect(c:RECT):RgfFRect{
    return RgfFRect(Float32(c.left),Float32(c.top),Float32(c.right),Float32(c.bottom))
}
internal func refFRect2TagREC(c:RgfFRect):RECT{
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
internal func rgfWinSetMainWin(rgfWin:RgfCore,isMainWin:Bool):Bool{
    if(rgfWin.gfState >= GFState.Initialized){
        unsafe { rApiGfClassSetMainWin(rgfWin.basePackage,isMainWin); }
        return true
    }
    return false
}

// ---------- 以下为公开方法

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
public func rgfGetRgfClass(rgfHwnd:RgfHwnd):Option<RgfCore>{
    gfClassFromHandlePermanent(rgfHwnd)
}
/**
 *  @brief 获取全局上下文
 *  @return RgfContext
 */
public func rgfGetContext():Option<RgfContext>{
    return context
}

/**
 *  @brief 获取鼠标光标在桌面坐标系下的位置
 *  @return RgfPoint
 */
public func rgfGetCursorPos():RgfPoint{
    let pos:CPointer<POINT> = unsafe{ LibC.malloc<POINT>() }
    var retv:Option<RgfPoint> = Option<RgfPoint>.None
    if(winGetCursorPos(pos)){
        retv = RgfPoint.toClass(unsafe{ pos.read() })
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
 *  @return RgfRect
 */
public func rgfGetMonitorFromPoint(x:Int32,y:Int32):RgfRect{
    let rectPtr:CPointer<RECT> = unsafe{ LibC.malloc<RECT>() }
    unsafe{ rectPtr.write(RgfRect(x,y,0,0).toStruct()) }
    var retv:Option<RgfRect> = Option<RgfRect>.None
    if(winEnumDisplayMonitors(CPointer(), CPointer(), {hMonitor:HMONITOR, hdcMonitor:HDC, lprcMonitor:LPRECT, dwData:LPARAM=>
        let rectPtr:CPointer<RECT> = unsafe{ CPointer<RECT>(rgfUll2Ptr(rgfUtilInt64SafeToUIntNative(dwData))) }
        var rectTmp:RECT = unsafe{rectPtr.read()}
        if(winPtInRect(lprcMonitor,unsafe{RgfPoint(rectTmp.left,rectTmp.top).toStruct()})){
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
        retv = RgfRect.toClass(unsafe{ rectPtr.read() })
    }
    unsafe{ LibC.free<RECT>(rectPtr) }
    if(retv.isSome()){
        return retv.getOrThrow()
    }else{
        throw WinException(winGetLastError())
    }
}
public func rgfGetMonitorFromPoint(pos:RgfPoint):RgfRect{
    return rgfGetMonitorFromPoint(pos.x,pos.y)
}
public func rgfGetMonitorFromPoint(pos:RgfFPoint):RgfRect{
    return rgfGetMonitorFromPoint(Int32(pos.x),Int32(pos.y))
}

/**
 *  @brief 判断窗口是否为主窗口
 *  @param rgfWin  窗口类
 *  @return 是否为主窗口
 */
public func rgfWinIsMainWin(rgfWin:RgfCore):Bool{
    if(rgfWin.gfState >= GFState.Initialized){
        return unsafe { rApiGfClassGetMainWin(rgfWin.basePackage); }
    }
    return false
}
/**
 *  @brief 判断窗口是否为主窗口
 *  @param rgfWinHwnd  窗口句柄
 *  @return 是否为主窗口
 */
public func rgfWinIsMainWin(rgfWinHwnd:RgfHwnd):Bool{
    return haveMainWin && rgfWinHwnd == mainWinHwnd.toUIntNative()
}
/**
 *  @brief 判断窗口是否为主窗口
 *  @param rgfWin  窗口接口
 *  @return 是否为主窗口
 */
public func rgfWinIsMainWin(rgfWin:RgfBaseMethod):Bool{
    return haveMainWin && rgfWin.hWnd == mainWinHwnd.toUIntNative()
}

// ---- 以下方法在窗口类中也存在

// 设置窗口Icon图标
public func rgfWinSetIcon(rgfWinHwnd:RgfHwnd,iconPath:String):Unit{
    let path:LPWSTR = unsafe{ rgfStrToWcharStr(iconPath) }
    let hIcon:HICON = unsafe{ HICON(
            winLoadImageW(
                CPointer<UNUSED>(),
                path,
                IMAGE_ICON,
                0,0,
                LR_LOADFROMFILE | LR_DEFAULTSIZE | LR_SHARED
            )
        ) 
    }
    unsafe{ 
        rApiReleaseWcharStr(path)
        if(!hIcon.isNull()){
            let hwnd:HWND = HWND(rgfUll2Ptr(rgfWinHwnd))
            // 设置大图标
            winSendMessageW(hwnd, WM_SETICON, UInt64(ICON_BIG), rgfUtilUIntNativeSafeToInt64(hIcon.toUIntNative()));
            // 设置小图标
            winSendMessageW(hwnd, WM_SETICON, UInt64(ICON_SMALL), rgfUtilUIntNativeSafeToInt64(hIcon.toUIntNative()));
        }
    }
}
public func rgfWinSetIcon(rgfWin:RgfCore,iconPath:String):Unit{
    if(rgfWin.gfState >= GFState.Created){
        rgfWinSetIcon(rgfWin.getHwnd(),iconPath)
    }
    throw Exception(rgfErrorWinUncreated)
}
// 捕获/释放鼠标
public func rgfCaptureMouse(rgfWinHwnd:RgfHwnd):Bool{ 
    let ChWnd:HWND  = unsafe { winGetCapture() };
    let hwnd:HWND = rgfUtilRgfHwndToHwnd(rgfWinHwnd)
    if (ChWnd.toUIntNative() != hwnd.toUIntNative()) {
        return unsafe{ winSetCapture(hwnd) } 
    }
    return false
}
public func rgfCaptureMouse(rgfWin:RgfCore):Bool{ 
    if(rgfWin.gfState >= GFState.Created){
        let ChWnd:HWND  = unsafe { winGetCapture() };
        let hwnd:HWND = unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }
        if (ChWnd.toUIntNative() != hwnd.toUIntNative()) {
            return unsafe{ winSetCapture(hwnd) } 
        }
        return false
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfReleaseMouse(rgfWinHwnd:RgfHwnd):Bool{ 
    let ChWnd:HWND  = unsafe { winGetCapture() };
    let hwnd:HWND = rgfUtilRgfHwndToHwnd(rgfWinHwnd)
    if (ChWnd.toUIntNative() == hwnd.toUIntNative()) {
        return unsafe{ winReleaseCapture(hwnd) } 
    }
    return false
}
public func rgfReleaseMouse(rgfWin:RgfCore):Bool{ 
    if(rgfWin.gfState >= GFState.Created){
        let ChWnd:HWND  = unsafe { winGetCapture() };
        let hwnd:HWND = unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }
        if (ChWnd.toUIntNative() == hwnd.toUIntNative()) {
            return unsafe{ winReleaseCapture(hwnd) } 
        }
        return false
    }
    throw Exception(rgfErrorWinUncreated)
}
// 设置/获取焦点
public func rgfSetFocus(hWnd:RgfHwnd):RgfHwnd{ 
    unsafe{ winSetFocus(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
public func rgfSetFocus(rgfWin:RgfCore):RgfHwnd{ 
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winSetFocus(unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }).toUIntNative() } 
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfGetFocus():RgfHwnd{ 
    unsafe{ winGetFocus().toUIntNative() } 
}
// 激活窗口
public func rgfSetActiveWindow(hWnd:RgfHwnd):RgfHwnd{ 
    unsafe{ winSetActiveWindow(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
public func rgfSetActiveWindow(rgfWin:RgfCore):RgfHwnd{ 
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winSetActiveWindow(unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }).toUIntNative() } 
    }
    throw Exception(rgfErrorWinUncreated)
}
// 设置/获取窗口是否可用
public func rgfEnableWindow(hWnd:RgfHwnd,bEnable:Bool):Bool{ 
    unsafe{ winEnableWindow(rgfUtilRgfHwndToHwnd(hWnd),bEnable) } 
}
public func rgfEnableWindow(rgfWin:RgfCore,bEnable:Bool):Bool{ 
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winEnableWindow(unsafe { rApiGfClassGetHWND(rgfWin.basePackage) },bEnable) } 
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfIsWindowEnabled(hWnd:RgfHwnd):Bool{ 
    unsafe{ winIsWindowEnabled(rgfUtilRgfHwndToHwnd(hWnd)) } 
}
public func rgfIsWindowEnabled(rgfWin:RgfCore):Bool{ 
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winIsWindowEnabled(unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }) } 
    }
    throw Exception(rgfErrorWinUncreated)
}
// 移动窗口
public func rgfMoveWindow(hWnd:RgfHwnd,x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool{
    return winMoveWindow(rgfUtilRgfHwndToHwnd(hWnd),x,y,nWidth,nHeight,true);
}
public func rgfMoveWindow(hWnd:RgfHwnd,rect: RgfRect):Bool{
    return rgfMoveWindow(hWnd,rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
}
public func rgfMoveWindow(hWnd:RgfHwnd,rect: RgfFRect):Bool{
    return rgfMoveWindow(hWnd,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top))
}
public func rgfMoveWindow(rgfWin:RgfCore,x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool{
    if(rgfWin.gfState >= GFState.Created){
        return winMoveWindow(unsafe { rApiGfClassGetHWND(rgfWin.basePackage) },x,y,nWidth,nHeight,true);
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfMoveWindow(rgfWin:RgfCore,rect: RgfRect):Bool{
    return rgfMoveWindow(rgfWin,rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
}
public func rgfMoveWindow(rgfWin:RgfCore,rect: RgfFRect):Bool{
    return rgfMoveWindow(rgfWin,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top))
}
// 设置显示/隐藏窗口
public func rgfShowWindow(hWnd:RgfHwnd,show:Bool):Bool{
    return unsafe{ winShowWindow(rgfUtilRgfHwndToHwnd(hWnd),if(show){ SW_SHOWNORMAL }else{ SW_HIDE }) } 
}
public func rgfShowWindow(rgfWin:RgfCore,show:Bool):Bool{
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winShowWindow(unsafe { rApiGfClassGetHWND (rgfWin.basePackage) },if(show){ SW_SHOWNORMAL }else{ SW_HIDE }) } 
    }
    throw Exception(rgfErrorWinUncreated)
}
// 获取/设置父窗口
public func rgfGetParent(hWnd:RgfHwnd):RgfHwnd{ 
    return unsafe{ winGetParent(rgfUtilRgfHwndToHwnd(hWnd)).toUIntNative() } 
}
public func rgfGetParent(rgfWin:RgfCore):RgfHwnd{ 
    if(rgfWin.gfState >= GFState.Created){
        return unsafe{ winGetParent(unsafe { rApiGfClassGetHWND (rgfWin.basePackage) }).toUIntNative() } 
    }
    throw Exception(rgfErrorWinUncreated)
    
}
public func rgfSetParent(hWndChild:RgfHwnd,hWndNewParent:RgfHwnd):RgfHwnd{ 
    return unsafe{ winSetParent(rgfUtilRgfHwndToHwnd(hWndChild),rgfUtilRgfHwndToHwnd(hWndNewParent)).toUIntNative() } 
}
public func rgfSetParent(hWndChild:RgfCore,hWndNewParent:RgfCore):RgfHwnd{ 
    if(hWndChild.gfState >= GFState.Created && hWndNewParent.gfState >= GFState.Created){
        return unsafe{ winSetParent(unsafe { rApiGfClassGetHWND (hWndChild.basePackage) },unsafe { rApiGfClassGetHWND (hWndNewParent.basePackage) }).toUIntNative() } 
    }
    throw Exception(rgfErrorWinUncreated)
}
// 是否为指定窗口的子窗口
public func rgfIsChild(hWndParent:RgfHwnd,hWnd:RgfHwnd):Bool{ 
    return unsafe{ winIsChild(rgfUtilRgfHwndToHwnd(hWndParent),rgfUtilRgfHwndToHwnd(hWnd)) } 
}
public func rgfIsChild(hWndParent:RgfCore,hWnd:RgfCore):Bool{ 
    if(hWndParent.gfState >= GFState.Created && hWnd.gfState >= GFState.Created){
        return unsafe{ winIsChild(unsafe { rApiGfClassGetHWND (hWndParent.basePackage) },unsafe { rApiGfClassGetHWND (hWnd.basePackage) }) } 
    }
    throw Exception(rgfErrorWinUncreated)
}
// 获取激活的窗口
public func rgfGetActiveWindow():RgfHwnd{ 
    return unsafe{ winGetActiveWindow().toUIntNative() } 
}
// 获取客户区矩形
public func rgfGetClientRect(hWnd:RgfHwnd):RgfRect{ 
    let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
    let retv:Bool = winGetClientRect(rgfUtilRgfHwndToHwnd(hWnd),lpRect)
    let retRect:RECT = unsafe{ lpRect.read() }
    unsafe{ LibC.free<RECT>(lpRect) }
    if(retv){
        return RgfRect.toClass(retRect)
    }else{
        throw WinException(winGetLastError())
    }
}
public func rgfGetClientRect(rgfWin:RgfCore):RgfRect{ 
    if(rgfWin.gfState >= GFState.Created){
        let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
        let retv:Bool = winGetClientRect(unsafe { rApiGfClassGetHWND (rgfWin.basePackage) },lpRect)
        let retRect:RECT = unsafe{ lpRect.read() }
        unsafe{ LibC.free<RECT>(lpRect) }
        if(retv){
            return RgfRect.toClass(retRect)
        }else{
            throw WinException(winGetLastError())
        }
    }
    throw Exception(rgfErrorWinUncreated)
}
// 获取窗口矩形
public func rgfGetWindowRect(hWnd:RgfHwnd):Option<RgfRect>{
    let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
    let retv:Bool = winGetWindowRect(rgfUtilRgfHwndToHwnd(hWnd),lpRect)
    let retRect:RECT = unsafe{ lpRect.read() }
    unsafe{ LibC.free<RECT>(lpRect) }
    if(retv){
        return RgfRect.toClass(retRect)
    }else{
        return Option<RgfRect>.None
    }
}
public func rgfGetWindowRect(rgfWin:RgfCore):Option<RgfRect>{
    if(rgfWin.gfState >= GFState.Created){
        let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
        let retv:Bool = winGetWindowRect(unsafe { rApiGfClassGetHWND (rgfWin.basePackage) },lpRect)
        let retRect:RECT = unsafe{ lpRect.read() }
        unsafe{ LibC.free<RECT>(lpRect) }
        if(retv){
            return RgfRect.toClass(retRect)
        }else{
            return Option<RgfRect>.None
        }
    }
    throw Exception(rgfErrorWinUncreated)
}
// 鼠标悬停
public func rgfMouseHover(hWnd:RgfHwnd,hoverTime: UInt32):Bool{
    // 悬停时间为0则取消悬停
    let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
    var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
    tmpObj.hwndTrack = rgfUtilRgfHwndToHwnd(hWnd)
    if(hoverTime == 0){
        tmpObj.dwFlags = TME_CANCEL | TME_HOVER
        tmpObj.dwHoverTime = HOVER_DEFAULT
    }else{
        tmpObj.dwFlags = TME_HOVER
        tmpObj.dwHoverTime = hoverTime
    }
    tmpObj.cbSize = 24
    unsafe{ tmp.write(tmpObj) }
    let retv = winTrackMouseEvent(tmp)
    unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
    return retv
}
public func rgfMouseHover(rgfWin:RgfCore,hoverTime: UInt32):Bool{
    if(rgfWin.gfState >= GFState.Created){
        // 悬停时间为0则取消悬停
        let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
        var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
        tmpObj.hwndTrack = unsafe { rApiGfClassGetHWND(rgfWin.basePackage) }
        if(hoverTime == 0){
            tmpObj.dwFlags = TME_CANCEL | TME_HOVER
            tmpObj.dwHoverTime = HOVER_DEFAULT
        }else{
            tmpObj.dwFlags = TME_HOVER
            tmpObj.dwHoverTime = hoverTime
        }
        tmpObj.cbSize = 24
        unsafe{ tmp.write(tmpObj) }
        let retv = winTrackMouseEvent(tmp)
        unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
        return retv
    }
    throw Exception(rgfErrorWinUncreated)
}
// 坐标转换
public func rgfClientToScreen(hWnd:RgfHwnd,point:RgfPoint):Option<RgfPoint>{ 
    let hwnd = rgfUtilRgfHwndToHwnd(hWnd)
    let ptr = unsafe{ LibC.malloc<POINT>() }
    unsafe{ ptr.write(point.toStruct()) }
    var retvPt:Option<RgfPoint> = Option<RgfPoint>.None
    if(winClientToScreen(hwnd,ptr)){
        retvPt = RgfPoint.toClass( unsafe{ ptr.read() } )
    }
    unsafe{ LibC.free(ptr) }
    return retvPt
}
public func rgfClientToScreen(rgfWin:RgfCore,point:RgfPoint):Option<RgfPoint>{ 
    if(rgfWin.gfState >= GFState.Created){
        let hwnd = unsafe { rApiGfClassGetHWND (rgfWin.basePackage) }
        let ptr = unsafe{ LibC.malloc<POINT>() }
        unsafe{ ptr.write(point.toStruct()) }
        var retvPt:Option<RgfPoint> = Option<RgfPoint>.None
        if(winClientToScreen(hwnd,ptr)){
            retvPt = RgfPoint.toClass( unsafe{ ptr.read() } )
        }
        unsafe{ LibC.free(ptr) }
        return retvPt
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfScreenToClient(hWnd:RgfHwnd,point:RgfPoint):Option<RgfPoint>{ 
    let hwnd = rgfUtilRgfHwndToHwnd(hWnd)
    let ptr = unsafe{ LibC.malloc<POINT>() }
    unsafe{ ptr.write(point.toStruct()) }
    var retvPt:Option<RgfPoint> = Option<RgfPoint>.None
    if(winScreenToClient(hwnd,ptr)){
        retvPt = RgfPoint.toClass( unsafe{ ptr.read() } )
    }
    unsafe{ LibC.free(ptr) }
    return retvPt
}
public func rgfScreenToClient(rgfWin:RgfCore,point:RgfPoint):Option<RgfPoint>{ 
    if(rgfWin.gfState >= GFState.Created){
        let hwnd = unsafe { rApiGfClassGetHWND (rgfWin.basePackage) }
        let ptr = unsafe{ LibC.malloc<POINT>() }
        unsafe{ ptr.write(point.toStruct()) }
        var retvPt:Option<RgfPoint> = Option<RgfPoint>.None
        if(winScreenToClient(hwnd,ptr)){
            retvPt = RgfPoint.toClass( unsafe{ ptr.read() } )
        }
        unsafe{ LibC.free(ptr) }
        return retvPt
    }
    throw Exception(rgfErrorWinUncreated)
}
// 获取/释放窗口DC
public func rgfHdcAcquire(hWnd:RgfHwnd):RgfHdc{
    return unsafe { winGetWindowDC (rgfUtilRgfHwndToHwnd(hWnd)) }.toUIntNative()
}
public func rgfHdcAcquire(rgfWin:RgfCore):RgfHdc{
    if(rgfWin.gfState >= GFState.Created){
        return unsafe { winGetWindowDC (unsafe { rApiGfClassGetHWND (rgfWin.basePackage) }) }.toUIntNative()
    }
    throw Exception(rgfErrorWinUncreated)
}
public func rgfHdcRelease(hWnd:RgfHwnd,hdc:RgfHdc):Int32{
    return unsafe { winReleaseDC (rgfUtilRgfHwndToHwnd(hWnd),rgfUtilRgfHdcToHdc(hdc)) }
}
public func rgfHdcRelease(rgfWin:RgfCore,hdc:RgfHdc):Int32{
    if(rgfWin.gfState >= GFState.Created){
        return unsafe { winReleaseDC (unsafe { rApiGfClassGetHWND (rgfWin.basePackage) },rgfUtilRgfHdcToHdc(hdc)) }
    }
    throw Exception(rgfErrorWinUncreated)
}


// ---------- 以下为矩形运算辅助函数


public class RgfRectUtils {
    private init(){}

    public static func toString<T>(rect:RgfRect){
        return "{L:" + rect.left.toString() + ",T:" + rect.top.toString() + ",R:" + rect.right.toString() + ",B:" + rect.bottom.toString() + "}"
    }

    // 检查两个矩形是否相交
    public static func intersect(rect1:RgfRect, rect2:RgfRect):Option<RgfRect> {
        var result:RgfRect = RgfRect(
            max(rect1.left, rect2.left),
            max(rect1.top, rect2.top),
            min(rect1.right, rect2.right),
            min(rect1.bottom, rect2.bottom)
        )

        if((result.left < result.right) && (result.top < result.bottom)){
            return result;
        }else{
            return Option<RgfRect>.None
        }
    }

    // 检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
    public static func abreast(rect1:RgfRect, rect2:RgfRect):Int8{
        if(rect1.top == rect2.top && rect1.bottom == rect2.bottom){
            return 1//横向并列
        }else if(rect1.left == rect2.left && rect1.right == rect2.right){
            return 2//纵向并列
        }
        return 0
    }

    // 计算两个RECT相减后的剩余区域矩形集合
    public static func subtract(rect1:RgfRect, rect2:RgfRect, haveIntersect!:Option<RgfRect> = Option<RgfRect>.None): Array<RgfRect>{
        let result:ArrayList<RgfRect> = ArrayList<RgfRect>()
    
        // 检查两个矩形是否相交
        if (let Some(intersection) <- if(haveIntersect.isNone()){ intersect(rect1, rect2) }else{ haveIntersect.getOrThrow() }) {
            // 如果相交，计算四个可能的剩余区域
            var left:RgfRect = RgfRect();
            var top:RgfRect = RgfRect();
            var right:RgfRect = RgfRect();
            var bottom:RgfRect = RgfRect();
    
            // 上方区域
            if (intersection.top > rect1.top) {// 交集顶部大于矩形顶部
                result.append(RgfRect(
                    rect1.left,
                    rect1.top,
                    rect1.right,
                    intersection.top,
                ));
            }else if(intersection.top > rect2.top){
                result.append(RgfRect(
                    rect2.left,
                    rect2.top,
                    rect2.right,
                    intersection.top
                ));
            }
    
            // 左边区域
            if (intersection.left > rect1.left) {
                result.append(RgfRect(
                    rect1.left,
                    intersection.top,
                    intersection.left,
                    intersection.bottom
                ));
            }else if(intersection.left > rect2.left){
                result.append(RgfRect(
                    rect2.left,
                    intersection.top,
                    intersection.left,
                    intersection.bottom
                ));
            }
    
            // 右边区域
            if (intersection.right < rect1.right) {
                result.append(RgfRect(
                    intersection.right,
                    intersection.top,
                    rect1.right,
                    intersection.bottom
                ));
            }else if (intersection.right < rect2.right) {
                result.append(RgfRect(
                    intersection.right,
                    intersection.top,
                    rect2.right,
                    intersection.bottom
                ));
            }
    
            // 下方区域
            if (intersection.bottom < rect1.bottom) {// 交集顶部大于矩形顶部
                result.append(RgfRect(
                    rect1.left,
                    intersection.bottom,
                    rect1.right,
                    rect1.bottom
                ));
            }else if(intersection.bottom < rect2.bottom){
                result.append(RgfRect(
                    rect2.left,
                    intersection.bottom,
                    rect2.right,
                    rect2.bottom
                ));
            }
        } else {
            // 如果没有相交，则第一个矩形就是剩余区域
            result.append(rect1);
        }
        return result.toArray();
    }

    // 计算两个RECT相加的结果
    public static func addition(rect1:RgfRect, rect2:RgfRect, haveAbreast!:Option<Int8> = Option<Int8>.None):Option<RgfRect>{
        if(let Some(abreast) <- if(haveAbreast.isNone()){ abreast(rect1, rect2) }else{ haveAbreast }){
            if(abreast == 1 && min(rect1.right,rect2.right) > max(rect1.left,rect2.left)){//横向并列
                var result:RgfRect = RgfRect(
                    min(rect1.left,rect2.left),
                    rect1.top,
                    max(rect1.right,rect2.right),
                    rect1.bottom
                )
                return result
            }else if(abreast == 2 && min(rect1.bottom,rect2.bottom) > max(rect1.top,rect2.top)){//纵向并列
                var result:RgfRect = RgfRect(
                    rect1.left,
                    min(rect1.top,rect2.top),
                    rect1.right,
                    max(rect1.bottom,rect2.bottom)
                )
                return result
            }
        }
        return Option<RgfRect>.None
    }

    // 计算多个矩形的外接矩形
    public static func bounding(arr:Array<RgfRect>):Option<RgfRect>{
        if(arr.size < 0){ return Option<RgfRect>.None  }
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
        var result:RgfRect = RgfRect(left,top,right,bottom)
        return result
    }

    // 判断一个点是否在矩形内（包括边界情况）
    public static func posInRect(rect:RgfRect,pos:RgfPoint){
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

public class RgfColorUtils {
    private init(){}

    // 色彩线性差值 t=[0,1]
    public static func lerp(color1:RgfFColor, color2:RgfFColor, t:Float32):RgfFColor {
        // 确保 t 在 [0, 1] 范围内
        let tmpv = min(max(t, 0.0), 1.0);
        return RgfFColor(
            color1.r + (color2.r - color1.r) * t,
            color1.g + (color2.g - color1.g) * t,
            color1.b + (color2.b - color1.b) * t,
            color1.a + (color2.a - color1.a) * t
        );
    }
}
