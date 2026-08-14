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


/*
    约定：方法名始终以 r 开头
    方法主要作用于或主要相关于窗口时，rw(Win)+方法名
    方法主要作用于或主要相关于系统时，rs(Sys)+方法名
    方法主要作用于或主要相关于辅助时，ru(Util)+方法名
    定义辅助类时，辅助相关名 + Utils
    其余遵守仓颉命名规范
*/

// ---------- 以下为内部方法

protected func refTagRECT2FRect(c:RECT):FRect{
    return FRect(Float32(c.left),Float32(c.top),Float32(c.right),Float32(c.bottom))
}
protected func refFRect2TagREC(c:FRect):RECT{
    return RECT(Int32(c.left),Int32(c.top),Int32(c.right),Int32(c.bottom))
}

// 仓颉平台数值安全转UInt64(适用于 32/64平台)
// ! 将内存数据按照内存bit解释为另一种格式，符号位自动转换，自动进行原码、反码、补码转换
@When[debug]
protected func ruUIntNativeSafeToInt64(native:UIntNative):Int64{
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
protected func ruInt64SafeToUIntNative(i64:Int64):UIntNative{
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
protected func ruUIntNativeSafeToInt64(native:UIntNative):Int64{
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
protected func ruInt64SafeToUIntNative(i64:Int64):UIntNative{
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
protected func rwSetMainWin(rw:WinPure,isMainWin:Bool):Bool{
    if(rw.gfState >= GFState.Initialized){
        unsafe { rApiGfClassSetMainWin(rw.basePackage,isMainWin); }
        return true
    }
    return false
}

// ---------- 以下为公开方法

// @brief 字符串编码转换与自动释放
public func ruStrToCStr<T>(str:String,callback:(cStr:LPWSTR)->T){
    let cStr = ruStrToWStr(str)
    let tmp:T = callback(cStr)
    rApiReleaseWcharStr(cStr)
    return tmp
}
// @brief 自动创建CType内存，并且自动释放
public func ruSafeCStruct<T,RT>(count:Int64,callback:(data:CPointer<T>)->RT) where T <: CType{
    let tmp = unsafe{ LibC.malloc<T>(count:count) }
    let retv:RT = callback(tmp)
    unsafe{ LibC.free<T>(tmp) }
    return retv
}

/**
 * @brief DefWindowProc 包装函数
 */
public func rwDefWindowProc(hWnd:RgfHwnd , uMsg:UInt32, wParam:UInt64, lParam:Int64){
    return wDefWindowProcW(ruToHwnd(hWnd),uMsg,wParam,lParam)
}
/**
*  @brief 从内存比特层面重解释数据值(类似C++的联合体类型)
*  @param T1 需要重解释的值
*  @return T2 重新解释后的值
*/
public func ruRedefBit<T1,T2>(v:T1):T2 where T1 <: LittleEndianOrder<T1> & CType,T2 <: LittleEndianOrder<T2> & CType{
    let minSize = Int64(max(Int64(sizeOf<T1>()),Int64(sizeOf<T2>())))
    let buffer: Array<Byte> = Array<Byte>(minSize,repeat:0)/*ArrayList<Byte>(minSize,{idx=>0}).toArray()*/ // <-- 此处是为了兼容 Cangjie 0.53.4 
    v.writeLittleEndian(buffer)
    return T2.readLittleEndian(buffer)
}


/**
*  @brief RgfHwnd 转 Win Hwnd
*  @param rgfHwnd  Rgf窗口句柄
*  @return windows Hwnd窗口句柄
*/
public func ruToHwnd(rgfHwnd:RgfHwnd):HWND{
    return HWND(ruUllToPtr(rgfHwnd))
}
/**
*  @brief RgfHdc 转 Win HDC
*  @param rgfHwnd  RgfHdc设备上下文
*  @return windows HDC设备上下文
*/
public func ruToHdc(rgfHdc:RgfHdc):HDC{
    return HDC(ruUllToPtr(rgfHdc))
}
/**
*  @brief 通过句柄获取窗口类
*  @param rgfHwnd  Rgf窗口句柄
*  @return 对应句柄的窗口类
*/
public func rwGetRgfClass(rgfHwnd:RgfHwnd):Option<WinPure>{
    gfClassFromHandlePermanent(rgfHwnd)
}
/**
*  @brief 获取全局上下文
*  @return Context
*/
public func rsGetContext():Option<Context>{
    return context
}

/**
*  @brief 获取点所在的显示器工作区宽高
*  @param x  桌面坐标系下的X轴值
*  @param Y  桌面坐标系下的Y轴值
*  @return Rect
*/
public func rsGetMonitorFromPoint(x:Int32,y:Int32):Rect{
    let rectPtr:CPointer<RECT> = unsafe{ LibC.malloc<RECT>() }
    unsafe{ rectPtr.write(Rect(x,y,0,0).toStruct()) }
    var retv:Option<Rect> = Option<Rect>.None
    if(wEnumDisplayMonitors(CPointer(), CPointer(), {hMonitor:HMONITOR, hdcMonitor:HDC, lprcMonitor:LPRECT, dwData:LPARAM=>
        let rectPtr:CPointer<RECT> = unsafe{ CPointer<RECT>(ruUllToPtr(ruInt64SafeToUIntNative(dwData))) }
        var rectTmp:RECT = unsafe{rectPtr.read()}
        if(wPtInRect(lprcMonitor,unsafe{Point(rectTmp.left,rectTmp.top).toStruct()})){
            let tmpMtr = unsafe{ LibC.malloc<MONITORINFO>() }
            var tmpC = MONITORINFO()
            tmpC.cbSize = 40
            unsafe{ tmpMtr.write(tmpC) }
            if (wGetMonitorInfoW(hMonitor, tmpMtr)) {
                tmpC = unsafe{ tmpMtr.read() }
                // 获取显示器的宽度和高度
                unsafe{ rectPtr.write(tmpC.rcWork) }
                return 1
            }
        }
        return 0
    }, ruUIntNativeSafeToInt64(rectPtr.toUIntNative()))){
        retv = Rect.toClass(unsafe{ rectPtr.read() })
    }
    unsafe{ LibC.free<RECT>(rectPtr) }
    if(retv.isSome()){
        return retv.getOrThrow()
    }else{
        throw WinException(wGetLastError())
    }
}
/**
*  @brief 获取点所在的显示器工作区宽高
*  @param pos 位置
*  @return Rect
*/
public func rsGetMonitorFromPoint(pos:Point):Rect{
    return rsGetMonitorFromPoint(pos.x,pos.y)
}
/**
*  @brief 获取点所在的显示器工作区宽高
*  @param pos 浮点位置
*  @return Rect
*/
public func rsGetMonitorFromPoint(pos:FPoint):Rect{
    return rsGetMonitorFromPoint(Int32(pos.x),Int32(pos.y))
}

/**
*  @brief 判断窗口是否为主窗口
*  @param rw  窗口类
*  @return 是否为主窗口
*/
public func rwIsMainWin(rw:WinPure):Bool{
    if(rw.gfState >= GFState.Initialized){
        return unsafe { rApiGfClassGetMainWin(rw.basePackage); }
    }
    return false
}
/**
*  @brief 判断窗口是否为主窗口
*  @param hWnd      窗口句柄
*  @return 是否为主窗口
*/
public func rwIsMainWin(hWnd:RgfHwnd):Bool{
    return haveMainWin.load() && hWnd == mainWinHwnd.toUIntNative()
}
/**
*  @brief 判断窗口是否为主窗口
*  @param rw  窗口接口
*  @return 是否为主窗口
*/
public func rwIsMainWin(rw:IWinMethod):Bool{
    return rwIsMainWin(rw.hWnd)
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
public func rsCreateSysTimer(callback:CFunc<(CPointer<Unit>, UInt8) -> Unit>,parameter:CPointer<Unit>,dueTime:UInt32,period:UInt32):RgfTimer{
    let phNewTimer:PHANDLE = unsafe{ LibC.malloc<HANDLE>() }
    var hde:?HANDLE = None
    let retv:Bool = wCreateTimerQueueTimer(
        phNewTimer,
        ruUllToPtr(0),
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
        throw WinException(wGetLastError())
    }
    return hde.getOrThrow()
}
/**
* @brief 注销一个定时器
* @param timer    定时器句柄
*/
public func rsDestroySysTimer(timer:RgfTimer):Unit{
    if(!wDeleteTimerQueueTimer(ruUllToPtr(0),timer,ruUllToPtr(0)) == 0){
        throw WinException(wGetLastError())
    }
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:句柄;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func rwBatchMove(batch:Array<(RgfHwnd,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = wBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = wDeferWindowPos(hdwp, ruToHwnd(e[0]), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return wEndDeferWindowPos(hdwp)
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:窗口类;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func rwBatchMove(batch:Array<(WinPure,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = wBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = wDeferWindowPos(hdwp, ruToHwnd(e[0].hWnd), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return wEndDeferWindowPos(hdwp)
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:窗口接口;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func rwBatchMove(batch:Array<(IWinMethod,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = wBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = wDeferWindowPos(hdwp, ruToHwnd(e[0].hWnd), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return wEndDeferWindowPos(hdwp)
}

/**
* @brief 结束进程
* @param exitCode 进程退出码
*/
public func rsEnd(exitCode:UInt32):Unit{
    wExitProcess(exitCode)
}