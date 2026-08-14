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
import rgf.protected.timer.RTimer
import rgf.protected.auto.IAutoEqSafe
import std.collection.concurrent.{ConcurrentHashMap,ConcurrentLinkedQueue}
import std.random.*
import std.sync.*

// ---------------------------------------------------------------------------------------------------- WinBase(RGF库窗口类,携带窗口方法)
/**
*  @brief 窗口常用方法接口
*/
public interface IWinMethod {
    //  @brief 扩展实现 hWnd 时应该确保其中进行了窗口的有效性验证 例如：if(obj.gfState >= GFState.Created) 或 isCreated()
    prop hWnd:RgfHwnd

    // ---- 以下为功能函数

    /**
    *  @brief 获取客户区矩形
    *  @return Rect
    *  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
    */
    func getClientRect():Rect{ 
        let hwnd = ruToHwnd(hWnd)
        let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
        let retv:Bool = wGetClientRect(hwnd,lpRect)
        let retRect:RECT = unsafe{ lpRect.read() }
        unsafe{ LibC.free<RECT>(lpRect) }
        if(retv){
            return Rect.toClass(retRect)
        }else{
            throw WinException(wGetLastError())
        }
    }
    /**
    *  @brief 获取窗口矩形
    *  @return Rect
    *  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
    */
    func getWindowRect():Rect{
        let hwnd = ruToHwnd(hWnd)
        let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
        let retv:Bool = wGetWindowRect(hwnd,lpRect)
        let retRect:RECT = unsafe{ lpRect.read() }
        unsafe{ LibC.free<RECT>(lpRect) }
        if(retv){
            return Rect.toClass(retRect)
        }else{
            throw WinException(wGetLastError())
        }
    }
    /**
    *  @brief 判断当前窗口是否为指定窗口的子窗口
    *  @param parent 父窗口核心类
    *  @return 是否为子窗口
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func isChild(parent:WinPure):Bool{ 
        let hwnd = ruToHwnd(hWnd)
        if(parent.gfState >= GFState.Created){
            return unsafe{ wIsChild(hwnd,unsafe { rApiGfClassGetHWND (parent.basePackage) }) } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    /**
    *  @brief 判断当前窗口是否为指定窗口的子窗口
    *  @param parent 父窗口接口
    *  @return 是否为子窗口
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func isChild(parent:IWinMethod):Bool{ 
        return isChild(parent.hWnd)
    }
    /**
    *  @brief 判断当前窗口是否为指定窗口的子窗口
    *  @param parent 父窗口句柄
    *  @return 是否为子窗口
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func isChild(parent:RgfHwnd):Bool{ 
        return unsafe{ wIsChild(ruToHwnd(hWnd),ruToHwnd(parent)) } 
    }
    /**
    *  @brief 获取当前窗口的父窗口
    *  @return 父窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func getParent():RgfHwnd{ 
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ wGetParent(hwnd).toUIntNative() } 
    }
    /**
    *  @brief 为窗口设置新父窗口
    *  @param parent 父窗口类
    *  @return 原父窗口句柄，失败则为 0
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func setParent(parent:WinPure):RgfHwnd{ 
        let hwnd = ruToHwnd(hWnd)
        if(parent.gfState >= GFState.Created){
            return unsafe{ wSetParent(hwnd,unsafe { rApiGfClassGetHWND (parent.basePackage) }).toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    /**
    *  @brief 为窗口设置新父窗口
    *  @param parent 父窗口接口
    *  @return 原父窗口句柄，失败则为 0
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func setParent(parent:IWinMethod):RgfHwnd{ 
        return setParent(parent.hWnd)
    }
    /**
    *  @brief 为窗口设置新父窗口
    *  @param parent 父窗口句柄
    *  @return 原父窗口句柄，失败则为 0
    *  @exception 若请求时窗口或父窗口未创建，则抛出异常
    */
    func setParent(parent:RgfHwnd):RgfHwnd{ 
        return unsafe{ wSetParent(ruToHwnd(hWnd),unsafe { ruToHwnd (parent) }).toUIntNative() } 
    }
    /**
    *  @brief 设置窗口获得焦点
    *  @return 原持有焦点的窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func setFocus():RgfHwnd{ 
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ wSetFocus(hwnd).toUIntNative() } 
    }
    /**
    *  @brief 获取当前持有焦点的窗口
    *  @return 窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func getFocus():RgfHwnd{
        return unsafe{ wGetFocus().toUIntNative() } 
    }
    /**
    *  @brief 获取应该持有焦点的下一个窗口句柄
    *  @param previous 是否向前找
    *  @return 窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func getNextFocus(previous:Bool):Option<RgfHwnd>{
        let hwnd = ruToHwnd(hWnd)
        let phwnd = unsafe{ wGetParent(hwnd) } 
        if(phwnd.isNull()){
            return None
        }else{
            let next = wGetNextDlgTabItem(phwnd,hwnd,previous)
            if(next.isNull()){ return None }
            return next.toUIntNative()
        }
        
    }
    /**
    *  @brief 捕获鼠标
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func mouseCapture():Bool{ 
        let hwnd = ruToHwnd(hWnd)
        let ChWnd:HWND  = unsafe { wGetCapture() };
        if (ChWnd.toUIntNative() != hwnd.toUIntNative()) {
            return unsafe{ wSetCapture(hwnd) } 
        }
        return false
    }
    /**
    *  @brief 释放鼠标
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func mouseRelease():Bool{ 
        let hwnd = ruToHwnd(hWnd)
        let ChWnd:HWND  = unsafe { wGetCapture() };
        if (ChWnd.toUIntNative() == hwnd.toUIntNative()) {
            return unsafe{ wReleaseCapture(hwnd) } 
        }
        return false
    }
    /**
    *  @brief 设置监听鼠标悬停
    *  @param hoverTime 悬停触发时间
    *  @param noNClient 是否为非客户区
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func mouseHover(hoverTime: UInt32,noNClient: Bool):Bool{
        let hwnd = ruToHwnd(hWnd)
        // 悬停时间为0则取消悬停
        let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
        var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
        tmpObj.hwndTrack = hwnd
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
        let retv = wTrackMouseEvent(tmp)
        unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
        return retv
    }
    /**
    *  @brief 设置监听鼠标离开
    *  @param use       是否监听
    *  @param noNClient 是否为非客户区
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func mouseLeave(use: Bool,noNClient: Bool):Bool{
        let hwnd = ruToHwnd(hWnd)
        // 悬停时间为0则取消悬停
        let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
        var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
        tmpObj.hwndTrack = hwnd
        if(use){
            tmpObj.dwFlags = 0x00000002/*TME_LEAVE*/
            if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
        }else{
            tmpObj.dwFlags = 0x80000000/*TME_CANCEL*/ | 0x00000002/*TME_LEAVE*/
            if(noNClient){ tmpObj.dwFlags |= 0x00000010/*TME_NONCLIENT*/ }
        }
        tmpObj.cbSize = 24
        unsafe{ tmp.write(tmpObj) }
        let retv = wTrackMouseEvent(tmp)
        unsafe{ LibC.free<TRACKMOUSEEVENT>(tmp) }
        return retv
    }
    /**
    *  @brief 设置窗口激活
    *  @return 原激活窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func setActiveWindow():RgfHwnd{ 
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ wSetActiveWindow(hwnd).toUIntNative() } 
    }
    /**
    *  @brief 获取当前激活的窗口句柄
    *  @return 窗口句柄
    */
    func getActiveWindow():RgfHwnd{
        return unsafe{ wGetActiveWindow().toUIntNative() } 
    }
    /**
    *  @brief 设置窗口置顶
    *  @param top 是否置顶
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func setWindowTop(top:Bool):Bool{ 
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ 
            wSetWindowPos(
                hwnd,
                if(top){ HWND(ruLlToPtr(-1)) }else{ HWND(ruLlToPtr(-2)) },
                0,0,0,0,
                0x0002/*SWP_NOMOVE*/ | 0x0001/*SWP_NOSIZE*/
            ) 
        } 
    }
    /**
    *  @brief 设置窗口是否可用
    *  @param enable 是否可用
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func enable(enable:Bool):Unit{
        let hwnd = ruToHwnd(hWnd)
        unsafe{ wEnableWindow(hwnd,enable) } 
    }
    /**
    *  @brief 获取窗口是否可用
    *  @return 是否可用
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func isEnable():Bool{
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ wIsWindowEnabled(hwnd) } 
    }
    /**
    *  @brief 设置窗口是否显示
    *  @param cmd      显示窗口命令
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func show(cmd: UInt32):Unit{
        let hwnd = ruToHwnd(hWnd)
        unsafe{ wShowWindow(hwnd,cmd) } 
    }
    /**
    *  @brief 获取窗口是否显示
    *  @return 是否显示
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func isShow():Bool{
        let hwnd = ruToHwnd(hWnd)
        return unsafe{ wIsWindowVisible(hwnd) } 
    }
    /**
    *  @brief 移动窗口
    *  @param x         左边
    *  @param y         顶边
    *  @param nWidth    宽度
    *  @param nHeight   高度
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func move(x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool{
        let hwnd = ruToHwnd(hWnd)
        return wMoveWindow(hwnd,x,y,nWidth,nHeight,true);
    }
    /**
    *  @brief 移动窗口
    *  @param rect 矩形
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func move(rect: Rect):Bool{
        return move(rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
    }
    /**
    *  @brief 移动窗口
    *  @param rect 浮点矩形
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func move(rect: FRect):Bool{
        return move(Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top))
    }
    /**
    *  @brief 客户区转屏幕
    *  将当前客户区坐标转换为屏幕坐标
    *  @param point 点
    *  @return 转换后点
    *  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
    */
    func clientToScreen(point:Point):Point{ 
        let hwnd = ruToHwnd(hWnd)
        let ptr = unsafe{ LibC.malloc<POINT>() }
        unsafe{ ptr.write(point.toStruct()) }
        var retvPt:Option<Point> = Option<Point>.None
        if(wClientToScreen(hwnd,ptr)){
            retvPt = Point.toClass( unsafe{ ptr.read() } )
        }
        unsafe{ LibC.free(ptr) }
        if(retvPt.isSome()){
            return retvPt.getOrThrow()
        }else{
            throw WinException(wGetLastError())
        }
    }
    /**
    *  @brief 屏幕转客户区
    *  将当前屏幕坐标转换为客户区坐标
    *  @param point 点
    *  @return 转换后点
    *  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
    */
    func screenToClient(point:Point):Point{ 
        let hwnd = ruToHwnd(hWnd)
        let ptr = unsafe{ LibC.malloc<POINT>() }
        unsafe{ ptr.write(point.toStruct()) }
        var retvPt:Option<Point> = Option<Point>.None
        if(wScreenToClient(hwnd,ptr)){
            retvPt = Point.toClass( unsafe{ ptr.read() } )
        }
        unsafe{ LibC.free(ptr) }
        if(retvPt.isSome()){
            return retvPt.getOrThrow()
        }else{
            throw WinException(wGetLastError())
        }
    }
    /**
    *  @brief 获取窗口DC
    *  @return 窗口DC
    *  @attention 凡是获取的窗口DC都一定要通过 hdcRelease 释放
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func hdcAcquire():RgfHdc{
        let hwnd = ruToHwnd(hWnd)
        return unsafe { wGetWindowDC (hwnd) }.toUIntNative()
    }
    /**
    *  @brief 释放窗口DC
    *  @param 窗口DC
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func hdcRelease(hdc:RgfHdc):Int32{
        let hwnd = ruToHwnd(hWnd)
        return unsafe { wReleaseDC (hwnd,ruToHdc(hdc)) }
    }
    /**
    *  @brief 创建一个窗口时钟
    *  @param id 时钟ID
    *  @param elapse 时间间隔
    *  @param lpTimerFunc 回调函数
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func setTimer(id:UInt64, elapse:UInt32, lpTimerFunc:Option<CFunc<(HWND, UINT, UINT_PTR, DWORD) -> Unit>>){
        let hwnd = ruToHwnd(hWnd)
        if(let Some(callback) <- lpTimerFunc){
            return unsafe { wSetTimer (hwnd,id,elapse,callback) }
        }else{
            return unsafe { wSetTimer (hwnd,id,elapse,CFunc<(HWND, UINT, UINT_PTR, DWORD) -> Unit>(CPointer<Unit>())) }
        }
    }
    /**
    *  @brief 销毁一个窗口时钟
    *  @param id 时钟ID
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func killTimer(id:UInt64):Bool{
        let hwnd = ruToHwnd(hWnd)
        return unsafe { wKillTimer (hwnd,id) }
    }
}
/**
*  @brief 基础窗口类
*/
public open class WinBase <: WinCore & IEvent {
    public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        if(let Some(retv) <- callEvent(hwnd,uMsg,wParam,lParam)){
            return retv
        }else{
            return super.wndProc(hwnd,uMsg,wParam,lParam)
        }
    }
}