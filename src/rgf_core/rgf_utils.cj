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
    约定：方法名始终以 r 开头
    方法主要作用于或主要相关于窗口时，rw(Win)+方法名
    方法主要作用于或主要相关于系统时，rs(Sys)+方法名
    方法主要作用于或主要相关于辅助时，ru(Util)+方法名
    定义辅助类时，辅助相关名 + Utils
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
internal func ruUIntNativeSafeToInt64(native:UIntNative):Int64{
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
internal func ruInt64SafeToUIntNative(i64:Int64):UIntNative{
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
internal func ruUIntNativeSafeToInt64(native:UIntNative):Int64{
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
internal func ruInt64SafeToUIntNative(i64:Int64):UIntNative{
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
internal func rwSetMainWin(rw:WinCore,isMainWin:Bool):Bool{
    if(rw.gfState >= GFState.Initialized){
        unsafe { rApiGfClassSetMainWin(rw.basePackage,isMainWin); }
        return true
    }
    return false
}
// 字符串编码转换与自动释放
public func ruStrToCStr<T>(str:String,callback:(cStr:LPWSTR)->T){
    let cStr = rgfStrToWcharStr(str)
    let tmp:T = callback(cStr)
    rApiReleaseWcharStr(cStr)
    return tmp
}
// 自动创建CType内存，并且自动释放
public func ruSafeCStruct<T,RT>(count:Int64,callback:(data:CPointer<T>)->RT) where T <: CType{
    let tmp = unsafe{ LibC.malloc<T>(count:count) }
    let retv:RT = callback(tmp)
    unsafe{ LibC.free<T>(tmp) }
    return retv
}

// ---------- 以下为公开方法
/**
 * DefWindowProc 包装函数
 */
public func rwDefWindowProc(hWnd:RgfHwnd , uMsg:UInt32, wParam:UInt64, lParam:Int64){
    return winDefWindowProc(ruToHwnd(hWnd),uMsg,wParam,lParam)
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
/*
public func ruInt64InterToUInt64(v:Int64):UInt64{
    if(v < 0){
        return UInt64(!(-v - 1) & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000
    }
    return UInt64(v)
}
public func ruUInt64InterToInt64(v:UInt64):Int64{
    if(v > UInt64(Int64.Max)){
        return -Int64((!v & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) + 1)
    }
    return Int64(v)
}
public func ruInt32InterToUInt32(v:Int32):UInt32{
    if(v < 0){
        return UInt32(!(-v - 1) & 0b01111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000
    }
    return UInt32(v)
}
public func ruUInt32InterToInt32(v:UInt32):Int32{
    if(v > UInt32(Int32.Max)){
        return -Int32((!v & 0b01111111_11111111_11111111_11111111) + 1)
    }
    return Int32(v)
}
public func ruInt16InterToUInt16(v:Int16):UInt16{
    if(v < 0){
        return UInt16(!(-v - 1) & 0b01111111_11111111) +
            0b10000000_00000000
    }
    return UInt16(v)
}
public func ruUInt16InterToInt16(v:UInt16):Int16{
    if(v > UInt16(Int16.Max)){
        return -Int16((!v & 0b01111111_11111111) + 1)
    }
    return Int16(v)
}
public func ruInt8InterToUInt8(v:Int8):UInt8{
    if(v < 0){
        return UInt8(!(-v - 1) & 0b01111111) +
            0b10000000
    }
    return UInt8(v)
}
public func ruUInt8InterToInt8(v:UInt8):Int8{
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
public func ruToHwnd(rgfHwnd:RgfHwnd):HWND{
    return HWND(rgfUll2Ptr(rgfHwnd))
}
/**
*  @brief RgfHdc 转 Win HDC
*  @param rgfHwnd  RgfHdc设备上下文
*  @return windows HDC设备上下文
*/
public func ruToHdc(rgfHdc:RgfHdc):HDC{
    return HDC(rgfUll2Ptr(rgfHdc))
}
/**
*  @brief 通过句柄获取窗口类
*  @param rgfHwnd  Rgf窗口句柄
*  @return 对应句柄的窗口类
*/
public func rwGetRgfClass(rgfHwnd:RgfHwnd):Option<WinCore>{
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
*  @brief 获取鼠标光标在桌面坐标系下的位置
*  @return Point
*  @deprecated 已弃用，请使用Cursor类处理
public func rsGetCursorPos():Point{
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
*/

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
    if(winEnumDisplayMonitors(CPointer(), CPointer(), {hMonitor:HMONITOR, hdcMonitor:HDC, lprcMonitor:LPRECT, dwData:LPARAM=>
        let rectPtr:CPointer<RECT> = unsafe{ CPointer<RECT>(rgfUll2Ptr(ruInt64SafeToUIntNative(dwData))) }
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
    }, ruUIntNativeSafeToInt64(rectPtr.toUIntNative()))){
        retv = Rect.toClass(unsafe{ rectPtr.read() })
    }
    unsafe{ LibC.free<RECT>(rectPtr) }
    if(retv.isSome()){
        return retv.getOrThrow()
    }else{
        throw WinException(winGetLastError())
    }
}
public func rsGetMonitorFromPoint(pos:Point):Rect{
    return rsGetMonitorFromPoint(pos.x,pos.y)
}
public func rsGetMonitorFromPoint(pos:FPoint):Rect{
    return rsGetMonitorFromPoint(Int32(pos.x),Int32(pos.y))
}

/**
*  @brief 判断窗口是否为主窗口
*  @param rw  窗口类
*  @return 是否为主窗口
*/
public func rwIsMainWin(rw:WinCore):Bool{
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
    return haveMainWin && hWnd == mainWinHwnd.toUIntNative()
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
*  @brief 设置窗口Icon图标
*  @param hWnd      窗口句柄
*  @param iconPath    图标路径
*/
public func rwSetIcon(hWnd:RgfHwnd,iconPath:String):Unit{
    let path:LPWSTR = unsafe{ rgfStrToWcharStr(iconPath) }
    let hIcon:HICON = unsafe{ HICON(
            winLoadImage(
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
            winSendMessage(hwnd, 0x0080/*WM_SETICON*/, UInt64(1/*ICON_BIG*/), ruUIntNativeSafeToInt64(hIcon.toUIntNative()));
            // 设置小图标
            winSendMessage(hwnd, 0x0080/*WM_SETICON*/, UInt64(0/*ICON_SMALL*/), ruUIntNativeSafeToInt64(hIcon.toUIntNative()));
        }
    }
}
/**
*  @brief 设置窗口Icon图标
*  @param rw    窗口类
*  @param iconPath    图标路径
*/
public func rwSetIcon(rw:WinCore,iconPath:String):Unit{
    if(rw.gfState >= GFState.Created){
        rwSetIcon(rw.hWnd,iconPath)
    }
    throw Exception(rgfErrorWinUncreated)
}
/**
*  @brief 设置窗口Icon图标
*  @param rw      窗口接口
*  @param iconPath    图标路径
*/
public func rwSetIcon(rw:IWinMethod,iconPath:String):Unit{
    rwSetIcon(rw.hWnd,iconPath)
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
public func rsDestroySysTimer(timer:RgfTimer):Unit{
    if(!winDeleteTimerQueueTimer(rgfUll2Ptr(0),timer,rgfUll2Ptr(0)) == 0){
        throw WinException(winGetLastError())
    }
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:句柄;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func batchMove(batch:Array<(RgfHwnd,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = winBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = winDeferWindowPos(hdwp, ruToHwnd(e[0]), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return winEndDeferWindowPos(hdwp)
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:窗口类;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func batchMove(batch:Array<(WinCore,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = winBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = winDeferWindowPos(hdwp, ruToHwnd(e[0].hWnd), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return winEndDeferWindowPos(hdwp)
}
/**
* @brief 批量移动窗口
* @param batch 移动对象信息数组 [0]:窗口接口;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度
* @return 返回是否成功
*/
public func batchMove(batch:Array<(IWinMethod,Int32,Int32,Int32,Int32)>):Bool{
    var hdwp = winBeginDeferWindowPos(Int32(batch.size))
    if(hdwp.isNull()){ return false }
    for(e in batch){
        hdwp = winDeferWindowPos(hdwp, ruToHwnd(e[0].hWnd), HWND(), e[1], e[2], e[3], e[4], SWP_NOZORDER | SWP_NOOWNERZORDER);
        if (hdwp.isNull()){ return false }
    }
    return winEndDeferWindowPos(hdwp)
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
