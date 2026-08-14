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

// 全局唯一主窗口依据
var haveMainWin:AtomicBool = AtomicBool(false)
var mainWinHwnd:HWND = HWND();
// 以下为实现C类封装的映射机制
let staticRand: Random = Random()
let staticCacheMap:ConcurrentHashMap<UIntNative,WinPure> = ConcurrentHashMap()
let staticMap:ConcurrentHashMap<UIntNative,WinPure> = ConcurrentHashMap()
func gfClassGetCacheHandle():UIntNative{
    var tmp:UIntNative = UIntNative(staticRand.nextUInt32())
    while(staticCacheMap.contains(tmp)){
        tmp = UIntNative(staticRand.nextUInt32())
    }
    return tmp
}
func gfClassSetObjToCacheHandle(Obj:WinPure):UIntNative{
    let handle:UIntNative = gfClassGetCacheHandle()
    staticCacheMap.add(handle, Obj)
    return handle
}
func gfClassGetObjFromCacheHandle(handle:UIntNative):Option<WinPure>{
    if(staticCacheMap.contains(handle)){
        return staticCacheMap.get(handle)
    }
    return Option<WinPure>.None
}
func gfClassRmvObjFromCacheHandle(hwnd:UIntNative):Option<WinPure>{
    if(staticCacheMap.contains(hwnd)){
        return staticCacheMap.remove(hwnd)
    }
    return Option<WinPure>.None
}
func gfClassSetObjToHandle(hwnd:UIntNative,Obj:WinPure){
    staticMap.add(hwnd, Obj)
}
func gfClassFromHandlePermanent(hwnd:UIntNative):Option<WinPure>{
    if(staticMap.contains(hwnd)){
        return staticMap.get(hwnd)
    }
    return Option<WinPure>.None
}
func gfClassRmvObjFromHandle(hwnd:UIntNative):Option<WinPure>{
    if(staticMap.contains(hwnd)){
        return staticMap.remove(hwnd)
    }
    return Option<WinPure>.None
}
@C
internal struct GFBase {
    var rgfThisId:UIntNative
    var inCache:Bool
    init(obj:WinPure) {
        inCache = true
        rgfThisId = gfClassSetObjToCacheHandle(obj)
    }
    init(hwnd:UIntNative,obj:WinPure) {
        inCache = false
        rgfThisId = hwnd
        gfClassSetObjToHandle(rgfThisId,obj)
    }
    func release(){
        if(inCache){
            gfClassRmvObjFromCacheHandle(rgfThisId)
        }else{
            gfClassRmvObjFromHandle(rgfThisId)
        }
    }
    func getObj():Option<WinPure>{
        if(inCache){
            return gfClassGetObjFromCacheHandle(rgfThisId)
        }else{
            return gfClassFromHandlePermanent(rgfThisId)
        }
    }

    // 调用封装:
    func callWndProc(hwnd:HWND, uMsg:UInt32, wParam:WPARAM, lParam:LPARAM):Int64{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            let obj:WinPure = objOpt.getOrThrow()
            if(uMsg == 0x0081/*WM_NCCREATE*/){
                // 更新类状态为创建完成
                obj.gfState = GFState.Created
            }else if(uMsg == 0x000B /*WM_SETREDRAW*/){
                // 响应事件设置的可否渲染状态（仅渲染窗口有效）
                if(let Some(wc) <- (obj as WinCore)){
                    wc.allowRendering.store(wParam != 0);
                }
            }
            // 注册的绑定式事件优先与类自身，满足扩展修订类的需求
            var retv:LRESULT = 0
            if(let Some(v) <- obj.bindWndProc?(hwnd.toUIntNative(), uMsg, wParam, lParam)){ retv = v }else{
                retv = obj.wndProc(hwnd.toUIntNative(), uMsg, wParam, lParam);
            }
            // 内置窗口过程函数逻辑
            if(uMsg == 0x0082/*WM_NCDESTROY*/){
                if(obj.gfState == GFState.Created){
                    obj.gfState = GFState.Initialized
                }
            }
            return retv;
        }
        return wDefWindowProcW(hwnd,uMsg,wParam,lParam);
    }
    func callCreatedeviceResources():Bool{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            if(let Some(wc) <- (objOpt.getOrThrow() as WinCore) && wc.allowRendering.load()/*渲染条件满足*/){
                // 此处的顺序决定了设备相关资源的销毁顺序，应确保先创建的后销毁，后创建的先销毁
                var retv:Bool = true
                if(let Some(v) <- wc.bindCreateDeviceResources?()){ retv = v }else{
                    retv = wc.createDeviceResources();
                }
                return retv
            }
        }
        return false;
    }
    func callDestroyDeviceResources():Bool{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            if(let Some(wc) <- (objOpt.getOrThrow() as WinCore) && wc.allowRendering.load()/*渲染条件满足*/){
                // 此处的顺序决定了设备相关资源的销毁顺序，应确保先创建的后销毁，后创建的先销毁
                var retv:Bool = true
                if(let Some(v) <- wc.bindDestroyDeviceResources?()){ retv = v }else{
                    retv = wc.destroyDeviceResources();
                }
                return retv
            }
        }
        return false;
    }
    func callOnPaint(wRect:RECT):Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            if(let Some(wc) <- (objOpt.getOrThrow() as WinCore) && wc.allowRendering.load()/*渲染条件满足*/){
                let tmp:Rect = Rect(wRect.left,wRect.top,wRect.right,wRect.bottom)
                if(let Some(v) <- wc.bindOnPaint?(tmp)){  }else{
                    wc.onPaint(tmp);
                }
            }
        }
    }
    func callCreated(hwnd:HWND,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            let obj:WinPure = objOpt.getOrThrow()
            // 判断当前窗口是否为主窗口
            if(rwIsMainWin(obj)){
                mainWinHwnd = hwnd
            }
            if(let Some(v) <- obj.bindCreated?(hwnd.toUIntNative(),x,y,nWidth,nHeight)){ }else{
                obj.created(hwnd.toUIntNative(),x,y,nWidth,nHeight)
            }
            // 就绪后开始定时渲染（仅渲染窗口有效）
            if(let Some(wc) <- (obj as WinCore)){
                if(wc.refreshInterval > Duration.Zero && wc.autoRefresh.isNone()){
                    // 设备资源创建完成，则透明窗口预备开始定时刷新
                    wc.autoRefresh = RTimer.repeat(Duration.Zero,wc.refreshInterval,{=> if(wc.allowRendering.load()){ wc.draw() } },style:CatchupStyle.Skip,complete:{=> wc.autoRefresh = None })
                }
            }
        }
    }
    func callRendererCreated(cSfc:RgfSfc):Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            if(let Some(wc) <- (objOpt.getOrThrow() as WinCore)){
                // 内部渲染表面就绪
                wc.surface.objPtr = cSfc
                // 调用事件
                if(let Some(v) <- wc.bindRendererCreated?(wc.surface)){ }else{
                    wc.rendererCreated(wc.surface);
                }
                // 表面允许渲染
                wc.allowRendering.store(true);
            }
        }
    }
    func callRendererDestroy():Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            if(let Some(wc) <- (objOpt.getOrThrow() as WinCore)){
                // 释放前结束定时渲染
                if(let Some(autoRefresh) <- wc.autoRefresh){
                    // 设备资源销毁之前，则窗口及时停止定时刷新
                    autoRefresh.cancel()
                    while(wc.autoRefresh.isSome()){
                        sleep(Duration.Zero)
                    }
                }
                // 表面不允许渲染
                wc.allowRendering.store(false);
                // 调用事件
                if(let Some(v) <- wc.bindRendererDestroy?()){ }else{
                    wc.rendererDestroy();
                }
                // 内部渲染表面清除
                wc.surface.release()
            }
        }
    }
    func callBeforeCreate():Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            let obj:WinPure = objOpt.getOrThrow()
            if(let Some(v) <- obj.bindBeforeCreate?()){ }else{
                obj.beforeCreate();
            }
        }
    }
    func callBeforeDestroy():Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            let obj:WinPure = objOpt.getOrThrow()
            if(let Some(v) <- obj.bindBeforeDestroy?()){ }else{
                obj.beforeDestroy();
            }
        }
    }
    func callDeinitialization():Unit{
        let objOpt:Option<WinPure> = this.getObj()
        if(objOpt.isSome()){
            let obj:WinPure = objOpt.getOrThrow()
            // 此处自动释放主窗口标识
            if(rwIsMainWin(obj) && haveMainWin.compareAndSwap(true,false)){
                mainWinHwnd = HWND();
            }
            // 此处自动释放C++类是安全的
            obj.deinitialization()
            if(let Some(v) <- obj.bindDestroyed?()){ }else{
                obj.destroyed();
            }
        }
    }
}
internal enum GFState {
    // 未初始化
    | NotInitialized
    // 初始化
    | Initialized
    // 已创建窗口
    | Created

    internal const static func e2Num(tk:GFState):UInt8{
        return match (tk) {
            case NotInitialized => 0u8
            case Initialized => 1u8
            case Created => 2u8
        }
    }
    internal const static func num2e(num:UInt8):GFState{
        return match (num) {
            case 0u8 => NotInitialized
            case 1u8 => Initialized
            case _ => Created
        }
    }
    internal operator func ==(right:GFState):Bool{
        return e2Num(this) == e2Num(right);
    }
    internal operator func !=(right:GFState):Bool{
        return e2Num(this) != e2Num(right);
    }
    internal operator func >=(right:GFState):Bool{
        return e2Num(this) >= e2Num(right);
    }
    internal operator func <=(right:GFState):Bool{
        return e2Num(this) <= e2Num(right);
    }
}
// ---------------------------------------------------------------------------------------------------- 全局初始化机
internal class InitAutomaton{
    let contextPtr:ContextPtr;
    init() {
        // 初始化RGF绘制库
        contextPtr = rsInitialize()
    }
    ~init(){
        // 关闭初始化的资源
        // GC释放具有不确定性，以下部分大概率不会被执行
        // 显式释放是一个好习惯，不过为了让设备无关资源能更好的加载
        // 选择此处全局只使用一次的资源交由系统释放
        rsDestroy(contextPtr);
    }
}
let initAutomaton:InitAutomaton = InitAutomaton()
var context:Option<Context> = Option<Context>.None

// ---------------------------------------------------------------------------------------------------- 全基类
internal enum SfcSubObjType {
    | Brush
    | StrokeStyle
    | Bitmap
    | Path
    | Matrix
    | TextCore
    | TextInlineObj
    | TextFormat
    | TextLayout
    | MemBitmap
    | Layer

    //----------------- 以下内容调用Release后不会手动释放，因为已经被接管(会自动释放)
    | Unknow
    | Renderer
    | BindRenderer

    internal const static func e2Num(tk:SfcSubObjType):UInt8{
        return match (tk) {
            case Brush => 0u8
            case StrokeStyle => 1u8
            case Bitmap => 2u8
            case Path => 3u8
            case Matrix => 4u8
            case TextCore => 5u8
            case TextInlineObj => 6u8
            case TextFormat => 7u8
            case TextLayout => 8u8
            case MemBitmap => 9u8
            case Layer => 10u8

            //----------------- 以下内容调用Release后不会手动释放，因为已经被接管(会自动释放)
            //case Unknow => ???
            //case Renderer => ???
            //case BindRenderer => ???
            case _ => 255u8
        }
    }
    internal operator func ==(right:SfcSubObjType):Bool{
        return e2Num(this) == e2Num(right);
    }
    internal operator func !=(right:SfcSubObjType):Bool{
        return e2Num(this) != e2Num(right);
    }
    internal func toString():String{
        return match(this){
            case Brush => "Brush"
            case StrokeStyle => "StrokeStyle"
            case Bitmap => "Bitmap"
            case Path => "Path"
            case Matrix => "Matrix"
            case TextCore => "TextCore"
            case TextInlineObj => "TextInlineObj"
            case TextFormat => "TextFormat"
            case TextLayout => "TextLayout"
            case MemBitmap => "MemBitmap"
            case Renderer => "Renderer"
            case BindRenderer => "BindRenderer"
            case Layer => "Layer"
            case Unknow => "Unknow"
        }
    }
}
/**
*  @brief 对象接口
*/
public interface IObjLink{
    /**
    *  @brief 有效性验证
    *  @return 是否有效
    */
    func isValid():Bool
    /**
    *  @brief 对象释放
    *  @return 是否释放成功
    */
    func release():Bool
    /**
    *  @brief 底层内部对象获取接口
    *  @param vtype   获取ID
    *  @return 返回底层内部对象
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    func get(vType:Int32):Option<Any>
    /**
    *  @brief 底层内部对象设置接口
    *  @param vAny    传入的底层内部对象
    *  @param vtype   获取ID
    *  @return 是否设置成功
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    func set(vAny:Any,vType:Int32):Bool
}
sealed abstract class SfcSubObjBaseLink <: IObjLink & ToString{
    internal var objPtr:CPointer<Unit>;
    internal var objType:SfcSubObjType;
    init(oPtr:CPointer<Unit>,oType:SfcSubObjType) {
        objPtr = oPtr;  
        objType = oType;
    }
    /**
    *  @brief 有效性验证
    *  @return 是否有效
    */
    public open func isValid():Bool{
        return objPtr.isNotNull()
    }
    /**
    *  @brief 对象释放
    *  @return 是否释放成功
    */
    public open func release():Bool{
        if(isValid()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
        }
        return true
    }
    /**
    *  @brief 底层内部对象获取接口
    *  @param vtype   获取ID
    *  @return 返回底层内部对象
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    public open func get(vType:Int32):Option<Any>{
        if(vType == 0){
            return objPtr
        }else if(vType == 1){
            return objType
        }
        return Option<Any>.None
    }
    /**
    *  @brief 底层内部对象设置接口
    *  @param vAny    传入的底层内部对象
    *  @param vtype   获取ID
    *  @return 是否设置成功
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    public open func set(vAny:Any,vType:Int32):Bool{
        if(vType == 0){
            if(let Some(ptr) <- (vAny as CPointer<Unit>)){
                objPtr = ptr
                return true
            }
        }else if(vType == 1){
            if(let Some(tp) <- (vAny as SfcSubObjType)){
                objType = tp
                return true
            }
        }
        return false
    }
    /**
    *  @brief 转文本
    *  @return 格式化文本对象
    *  本方法将内部内容转换为格式化字符串
    */
    public override open func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"OBJ\":{\"ptr\":");
        builder.append(objPtr.toUIntNative());
        builder.append(",\"type\":\"");
        builder.append(objType.toString());
        builder.append("\"}");
        return builder.toString()
    }
}
sealed abstract class SfcSubObjBaseHash <: SfcSubObjBaseLink & IAutoEqSafe<SfcSubObjBaseHash>{
    init(oPtr:CPointer<Unit>,oType:SfcSubObjType) {
        super(oPtr,oType)
    }
    internal var _hashCodeVal:Int64 = Int64.Min
    public mut prop hashCodeVal:Int64{
        get(){_hashCodeVal} set(v){_hashCodeVal=v}
    }
    internal static var _hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>) = (AtomicInt64(Int64.Min),ConcurrentLinkedQueue<Int64>())
    public static prop hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>){
        get(){_hashCodeMgr}
    }
    
    /**
    *  @brief 对象释放
    *  @return 是否释放成功
    */
    public override open func release():Bool{
        if(super.release()){
            this.recycleCode()
            return true
        }else{
            return false
        }
    }
}
sealed /*仅包内继承*/ abstract /*抽象类*/ class SfcSubObjBase <: SfcSubObjBaseHash{
    init(oPtr:CPointer<Unit>,oType:SfcSubObjType) {
        super(oPtr,oType)
    }
}
// ---------------------------------------------------------------------------------------------------- WinCore(RGF库窗口核心)
/**
*  @brief 窗口渲染事件核心
*/
public interface IRenderEventCore{
    // 创建设备/渲染相关资源
    /**
    *  @brief 事件 - 创建设备相关/渲染相关资源
    *  @note 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放
    */
    func createDeviceResources():Bool
    /**
    *  @brief 事件 - 绘制
    *  @param wRect     需要重绘的矩形
    *  @note 当窗口需要重新绘制时，会通过本事件传递需要重绘的部分
    */
    func onPaint(wRect:Rect):Unit
    /**
    *  @brief 事件 - 销毁设备相关/渲染相关资源
    *  @note 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源
    */
    func destroyDeviceResources():Bool
}
/**
*  @brief 窗口渲染事件
*/
public interface IRenderEvent <: IRenderEventCore{
    /**
    *  @brief 事件 - 渲染表面已创建
    *  @param cSfc      渲染表面对象 (在后续事件中通过 surface 成员变量访问)
    *  @note 本事件触发在渲染表面创建后，但此时设备相关资源尚未创建
    */
    func rendererCreated(cSfc:Surface):Unit
    /**
    *  @brief 事件 - 窗口渲染表面将释放
    *  @note 本事件触发在渲染表面即将销毁前，此时设备相关资源已经释放
    */
    func rendererDestroy():Unit
}
/**
*  @brief 绑定式窗口渲染事件核心
*/
public interface IBindRenderEventCore{
    /** @brief 绑定式事件 - 创建设备相关/渲染相关资源 */
    mut prop bindCreateDeviceResources:Option<()->Bool>
    /** @brief 绑定式事件 - 绘制 */
    mut prop bindOnPaint:Option<(wRect:Rect)->Unit>
    /** @brief 绑定式事件 - 销毁设备相关/渲染相关资源 */
    mut prop bindDestroyDeviceResources:Option<()->Bool>
}
/**
*  @brief 绑定式窗口渲染事件
*/
public interface IBindRenderEvent <: IBindRenderEventCore{
    /** @brief 绑定式事件 - 渲染表面已创建 */
    mut prop bindRendererCreated:Option<(cSfc:Surface)->Unit>
    /** @brief 绑定式事件 - 窗口渲染表面将释放 */
    mut prop bindRendererDestroy:Option<()->Unit>
}
/**
*  以下为绑定式窗口事件的函数类型
*/
type BindEventBeforeCreate = ()->Unit
type BindEventRendererCreated = (sfc:Surface)->Unit
type BindEventCreateDeviceResources = ()->Bool
type BindEventOnPaint = (rect:Rect)->Unit
type BindEventDestroyDeviceResources = ()->Bool
type BindEventRendererDestroy = ()->Unit
type BindEventBeforeDestroy = ()->Unit
type BindEventDestroyed = ()->Unit
type BindEventCreated = (hwnd:RgfHwnd,x:Int32, y:Int32, wdth:Int32, height:Int32)->Unit
type BindEventWndProc = (hwnd:RgfHwnd, msg:UInt32, wParam:UInt64, lParam:Int64)->Int64
/**
*  @brief RGF窗口核心
*/
public open class WinPure <: ToString & Hashable & Equatable<WinPure> & IRenderEvent & IBindRenderEvent & IWinMethod{
    // Hash
    private static var globalCode:Int64 = Int64.Min
    private let hashCodeVal:Int64
    // Link C/C++
    internal   var basePtr:CPointer<GFBase>
    internal   var basePackage:PackageClass;
    internal   var gfState:GFState
    // 回调函数，返回值最后一个 Bool 表示是否执行类本身的对应方法
    private    var callbackBeforeCreate:?BindEventBeforeCreate = None
    private    var callbackRendererCreated:?BindEventRendererCreated = None
    private    var callbackCreateDeviceResources:?BindEventCreateDeviceResources = None
    private    var callbackOnPaint:?BindEventOnPaint = None
    private    var callbackDestroyDeviceResources:?BindEventDestroyDeviceResources = None
    private    var callbackRendererDestroy:?BindEventRendererDestroy = None
    private    var callbackBeforeDestroy:?BindEventBeforeDestroy = None
    // 安全释放内容（本部分在窗口销毁后调用，适合用于释放C++内部类或者其它需要确保释放的资源）
    // 本方法被执行时，C++底层对象已经被释放
    private    var callbackDestroyed:?BindEventDestroyed = None
    private    var callbackCreated:?BindEventCreated = None
    private    var callbackWndProc:?BindEventWndProc = None

    /**
    *  @brief 初始化类
    */
    public init (){
        basePtr = CPointer()
        basePackage = CPointer()
        // 未初始化
        gfState = GFState.NotInitialized
        // Hash （可预见不会有GUI应用程序不断创建累计数量超过 Int64 的数值范围，所以直接累加即可）
        hashCodeVal = globalCode
        globalCode++
    }
    // ---- 以下为渲染回调构造钩子（纯净窗口默认不注册渲染回调，渲染窗口覆写以提供真实回调）
    /** @brief 钩子 - 创建设备相关/渲染相关资源回调 */
    protected open func createRenderCDevRes():rgfClassCreateDeviceResources{ return CFunc<(cThis:CContext) -> Bool>(CPointer<Unit>()) }
    /** @brief 钩子 - 销毁设备相关/渲染相关资源回调 */
    protected open func createRenderDDevRes():rgfClassDestroyDeviceResources{ return CFunc<(cThis:CContext) -> Bool>(CPointer<Unit>()) }
    /** @brief 钩子 - 绘制回调 */
    protected open func createRenderOnPaint():rgfClassOnPaint{ return CFunc<(cThis:CContext,wRect:RECT) -> Unit>(CPointer<Unit>()) }
    /** @brief 钩子 - 渲染表面就绪回调 */
    protected open func createRenderRendrCtd():rgfClassRendererCreated{ return CFunc<(cThis:CContext,cSfc:RgfSfc) -> Unit>(CPointer<Unit>()) }
    /** @brief 钩子 - 渲染表面释放回调 */
    protected open func createRenderRendrDtd():rgfClassRendererDestroyed{ return CFunc<(cThis:CContext) -> Unit>(CPointer<Unit>()) }
    // 初始化
    internal func initialize():Bool{
        if(gfState == GFState.NotInitialized){
            // 以下开始初始化
            basePtr = unsafe { LibC.malloc<GFBase>() }
            basePackage = CPointer<Unit>()
            unsafe{ basePtr.write(GFBase(this)) }
            
            basePackage = unsafe { 
                rApiGfClassCreate(
                    // 窗口过程函数挂载
                    CPointer<Unit>(basePtr),
                    {cThis:CContext, hwnd:HWND, uMsg:UInt32, wParam:WPARAM, lParam:LPARAM=> 
                        return CPointer<GFBase>(cThis).read().callWndProc(hwnd,uMsg,wParam,lParam)
                    },
                    // 窗口创建完成函数挂载
                    {cThis:CContext, hwnd:HWND=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<WinPure> = tmp.getObj()
                        tmp.release()
                        if(objOpt.isSome()){
                            CPointer<GFBase>(cThis).write(GFBase(hwnd.toUIntNative(),objOpt.getOrThrow()))
                        }
                    },
                    // 设备创建函数挂载（钩子）
                    createRenderCDevRes(),
                    // 设备销毁函数挂载（钩子）
                    createRenderDDevRes(),
                    // 窗口绘制函数挂载（钩子）
                    createRenderOnPaint(),
                    // 窗口创建完成回调
                    {cThis:CContext,hwnd:HWND,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32 =>
                        return CPointer<GFBase>(cThis).read().callCreated(hwnd,x,y,nWidth,nHeight)
                    },
                    // 渲染表面就绪（钩子）
                    createRenderRendrCtd(),
                    // 渲染表面释放（钩子）
                    createRenderRendrDtd(),
                    // 生命周期伊始
                    {cThis:CContext=>
                        return CPointer<GFBase>(cThis).read().callBeforeCreate()
                    },
                    // 窗口销毁前
                    {cThis:CContext=>
                        return CPointer<GFBase>(cThis).read().callBeforeDestroy()
                    },
                    // 窗口已销毁
                    {cThis:CContext=>
                        return CPointer<GFBase>(cThis).read().callDeinitialization()
                    },
                )
            }
            // 初始化完成
            gfState = GFState.Initialized
            return true
        }
        return false
    }
    // 创建窗口前的钩子（默认无操作；渲染窗口可覆写以设置定时刷新间隔）
    protected open func beforeCreateWindow(interval:Duration):Unit{}
    // 创建窗口
    internal func create(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		hWndParent:HWND,
		dwExStyle:DWORD,
		dwStyle:DWORD,
		bgMod:BackGroundMod, 
		/*token:Context,*/
		sdog:Substrate,
        layered:Bool,
        interval:Duration
    ):HWND{
        //if(context.isNone()){ return HWND() } // 交由 createWin 中的卫语句处理
        if(gfState == GFState.Initialized){
            // 创建窗口前的钩子
            beforeCreateWindow(interval)
            let winName:LPWSTR = unsafe{ ruStrToWStr(lpWindowName) }
            // 若启动定时器定时渲染，则禁止系统渲染消息触发渲染
            //if(drawInterval > 0){ unsafe{ rApiGfClassDisableWinRenderEvent(basePackage,true) } }
            var tmp:HWND;
            if(layered){ unsafe { rApiGfClassSetDrawNCarea(basePackage,true)/*透明窗口包含非客户区(拓展画布，切换布局计算模式)*/ } }
            tmp = unsafe { 
                rApiGfClassCreateWin(
                    basePackage,
                    winCtxt.winClassCTxtPtr,
                    winName,
                    x,y,nWidth,nHeight,
                    hWndParent,
                    if(layered){ dwExStyle | 0x00080000/*WS_EX_LAYERED*/ }else{ dwExStyle },
                    dwStyle,
                    match(bgMod){
                        case BackGroundMod.CoverAutoDraw => 0
                        case _ => 1
                    },
                    context.getOrThrow().ctxtPtr,
                    match(sdog){
                        case Substrate.Direct2D => 0
                        case Substrate.GdiPlus => 1
                        case _ => 2//Pure 纯净窗口（无渲染能力）
                    }
                ); 
            }
            
            unsafe{ 
                rApiReleaseWcharStr(winName)
            }
            return tmp
        }
        return unsafe { CPointer() }
    }
    // 销毁窗口
    internal func destroy(){
        if(gfState == GFState.Created){
            gfState = GFState.Initialized
            unsafe { 
                rApiGfClassDestroyWin(basePackage)
            }
        }
        
    }
    // 去初始化
    internal func deinitialization(){
        if(gfState == GFState.Initialized){
            // 释放C++类
            if(unsafe { rApiGfClassRelease(basePackage) }){
                gfState = GFState.NotInitialized
                unsafe { 
                    
                    // 释放基础结构体
                    let tmp:GFBase = basePtr.read()
                    tmp.release()
                    LibC.free<GFBase>(basePtr) 
                    // 释放后清空指针
                    basePtr = CPointer<GFBase>()
                    basePackage = CPointer<Unit>()
                }
            }
        }
    }

    /**
    *  @brief 创建窗口
    *  @param winCtxt       窗口类上下文
    *  @param lpWindowName  窗口名
    *  @param x             左边
    *  @param y             顶边
    *  @param nWidth        宽度
    *  @param nHeight       高度
    *  @param hWndParent    父窗口句柄 (0 则为桌面)
    *  @param dwExStyle     窗口扩展风格
    *  @param dwStyle       窗口风格
    *  @param token         Rgf全局上下文(令牌)
    *  @param substrate     底层技术 (推荐:Direct2D)
    *  @param layered       窗口是否半透明
    *  @param bgMod         背景模式 (是否在擦除事件中也进行渲染，建议否)
    *  @param interval  绘制间隔 (控件填0, 游戏填写需要的间隔，单位毫秒)
    *  @return 窗口句柄
    */
    public func createWin(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		hWndParent:RgfHwnd,
		dwStyle:UInt32,
		/*token:Context,*/
        dwExStyle!:UInt32 = WinStyleEx.e2n(WinStyleEx.Default),
		substrate!:Substrate = Substrate.Direct2D,
        layered!:Bool = false,
        bgMod!:BackGroundMod = BackGroundMod.CoverNotDraw, 
        interval!:Duration = Duration.Zero
    ):RgfHwnd{
        if(context.isNone()){ return 0 }
        if(initialize()){
            rwSetMainWin(this,haveMainWin.compareAndSwap(false,true))
            return create(winCtxt,lpWindowName,x,y,nWidth,nHeight,HWND(ruUllToPtr(hWndParent)),dwExStyle,dwStyle,bgMod,substrate,layered,interval).toUIntNative()
        }
        return 0
    }
    /**
    *  @brief 销毁窗口
    *  @note 本方法用于程序主动触发销毁，当用户关闭窗口或是父窗口被销毁时，当前窗口都会自动销毁并且释放相关资源
    */
    public open func destroyWin(){
        destroy();
        //此处写不写deinitialization()都一样
        //窗口释放结束后，会自动释放C++类
        //deinitialization()
    }

    // ---- 以下为事件方法

    // 在事件方法中，所有涉及入参的尺寸定位信息，都关于渲染表面
    // (渲染普通窗口组件时，为客户区左上角；渲染分层透明窗口时，为窗口区左上角)
    // (尺寸始终为渲染区的尺寸)

    /**
    *  @brief 事件 - 窗口已创建
    *  @param hwnd      窗口句柄
    *  @param x         左边
    *  @param y         顶边
    *  @param nWidth    宽度
    *  @param nHeight   高度
    *  @note 当窗口创建完成后，会触发本事件
    */
    public open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{}
    /**
    *  @brief 事件 - 窗口主过程函数
    *  @param hwnd      窗口句柄
    *  @param uMsg      窗口消息
    *  @param wParam    参数
    *  @param lParam    参数
    *  @note 当窗口开始创建的那一刻，所有窗口相关消息都会触发本事件
    */
    public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        return unsafe{ rApiGfClassCallProc(basePackage,ruToHwnd(hwnd),uMsg,wParam,lParam); }
    }

    /**
    *  @brief 事件 - 创建之前
    *  @note 当调用 createWin 后，本事件最先触发，但此时渲染表面尚未创建
    */
    public open func beforeCreate():Unit{}
    /**
    *  @brief 事件 - 渲染表面已创建
    *  @param cSfc      渲染表面对象
    *  @note 纯净窗口无渲染表面，本事件为空实现；渲染窗口覆写
    */
    public open func rendererCreated(cSfc:Surface):Unit{}
    // 创建设备/渲染相关资源
    /**
    *  @brief 事件 - 创建设备相关/渲染相关资源
    *  @note 纯净窗口无渲染能力，本事件为空实现；渲染窗口覆写
    */
    public open func createDeviceResources():Bool{ return true; }
    /**
    *  @brief 事件 - 绘制
    *  @param wRect     需要重绘的矩形
    *  @note 纯净窗口无渲染能力，本事件为空实现；渲染窗口覆写
    */
    public open func onPaint(wRect:Rect):Unit{}
    /**
    *  @brief 事件 - 销毁设备相关/渲染相关资源
    *  @note 纯净窗口无渲染能力，本事件为空实现；渲染窗口覆写
    */
    public open func destroyDeviceResources():Bool{ return true; }
    /**
    *  @brief 事件 - 窗口渲染表面将释放
    *  @note 纯净窗口无渲染表面，本事件为空实现；渲染窗口覆写
    */
    public open func rendererDestroy():Unit{}
    /**
    *  @brief 事件 - 窗口销毁前
    *  @note 本事件触发在窗口即将销毁之前，此时渲染表面已经释放
    */
    public open func beforeDestroy():Unit{}
    /**
    *  @brief 事件 - 窗口已销毁
    *  @note 本事件为窗口生命周期的终结，此时窗口已被释放
    */
    public open func destroyed():Unit{}

    // ---- 以下为lambda事件回调注册

    /** @brief 绑定式事件 - 创建之前 */
    public mut prop bindBeforeCreate:?()->Unit{ get(){ callbackBeforeCreate }set(v){ callbackBeforeCreate = v } }
    /** @brief 绑定式事件 - 渲染表面已创建 */
    public mut prop bindRendererCreated:?(sfc:Surface)->Unit{ get(){ callbackRendererCreated }set(v){ callbackRendererCreated = v } }
    /** @brief 绑定式事件 - 创建设备相关/渲染相关资源 */
    public mut prop bindCreateDeviceResources:?()->Bool{ get(){ callbackCreateDeviceResources }set(v){ callbackCreateDeviceResources = v } }
    /** @brief 绑定式事件 - 绘制 */
    public mut prop bindOnPaint:?(rect:Rect)->Unit{ get(){ callbackOnPaint }set(v){ callbackOnPaint = v } }
    /** @brief 绑定式事件 - 销毁设备相关/渲染相关资源 */
    public mut prop bindDestroyDeviceResources:?()->Bool{ get(){ callbackDestroyDeviceResources }set(v){ callbackDestroyDeviceResources = v } }
    /** @brief 绑定式事件 - 窗口渲染表面将释放 */
    public mut prop bindRendererDestroy:?()->Unit{ get(){ callbackRendererDestroy }set(v){ callbackRendererDestroy = v } }
    /** @brief 绑定式事件 - 窗口销毁前 */
    public mut prop bindBeforeDestroy:?()->Unit{ get(){ callbackBeforeDestroy }set(v){ callbackBeforeDestroy = v } }
    /** @brief 绑定式事件 - 窗口已销毁 */
    public mut prop bindDestroyed:?()->Unit{ get(){ callbackDestroyed }set(v){ callbackDestroyed = v } }
    /** @brief 绑定式事件 - 窗口已创建 */
    public mut prop bindCreated:?(hwnd:RgfHwnd,x:Int32, y:Int32, width:Int32, height:Int32)->Unit{ get(){ callbackCreated }set(v){ callbackCreated = v } }
    /** @brief 绑定式事件 - 窗口主过程函数 */
    public mut prop bindWndProc:?(hwnd:RgfHwnd, msg:UInt32, wParam:UInt64, lParam:Int64)->Int64{ get(){ callbackWndProc }set(v){ callbackWndProc = v } }

    /**
    *  @brief 窗口句柄
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public prop hWnd:RgfHwnd{
        get() { 
            if(gfState >= GFState.Initialized){
                return unsafe { rApiGfClassGetHWND (basePackage).toUIntNative(); }
            }
            throw Exception(rgfErrorWinUncreated)
        }
    }
    /**
    *  @brief 窗口是否已经创建
    *  @return 是否创建
    */
    public func isCreated():Bool{ return gfState >= GFState.Created }
    /**
    *  @brief 转文本
    *  @return 格式化文本对象
    *  本方法将内部内容转换为格式化字符串
    */
    public override open func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"Win\":{\"hwnd\":");
        builder.append(hWnd);
        builder.append("}");
        return builder.toString()
    }
    /**
    *  @brief 窗口类哈希值
    *  @return 唯一值
    */
    public func hashCode(): Int64{
        return hashCodeVal
    }
    /**
    *  @brief 窗口类相等判断
    *  @return 是否相同
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public operator func ==(rhs: WinPure): Bool{
        return refEq(this,rhs)
    }
    /**
    *  @brief 窗口类不相等判断
    *  @return 是否不同
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public operator func !=(rhs: WinPure): Bool{
        return !refEq(this,rhs)
    }


    // ------------------------------------------------------------------------------------------------ 方法简化


    /**
    *  @brief 设置监听鼠标悬停
    *  @param hoverTime 悬停触发时间
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public func mouseHover(hoverTime: UInt32):Bool{
        return mouseHover(hoverTime,false)
    }
    /**
    *  @brief 设置监听鼠标离开
    *  @param use       是否监听
    *  @param noNClient 是否为非客户区
    *  @return 是否成功
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public func mouseLeave(use: Bool):Bool{
        return mouseLeave(use,false)
    }
    /**
    *  @brief 设置窗口是否显示
    *  @param show     是否显示
    *  @param activate 是否激活
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public func show(show:Bool,activate: Bool):Unit{
        this.show(if(show){ if(activate){5/*SW_SHOW*/}else{4/*SW_SHOWNOACTIVATE*/} }else{ 0/*SW_HIDE*/ })
    }
    /**
    *  @brief 设置窗口是否显示
    *  @param show     是否显示
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    public func show(show:Bool):Unit{
        this.show(show,true)
    }
    /**
    *  @brief 获取应该持有焦点的下一个窗口句柄
    *  @return 窗口句柄
    */
    public func getNextFocus():Option<RgfHwnd>{
        this.getNextFocus(false)
    }
}
// ---------------------------------------------------------------------------------------------------- WinCore(RGF库窗口核心,具备渲染能力)
/**
*  @brief RGF窗口核心（继承 WinPure，具备渲染能力）
*  @note 持有渲染表面与渲染相关成员，覆写 WinPure 的渲染接口事件提供真实渲染行为
*/
public open class WinCore <: WinPure{
    /**
    *  @brief 窗口渲染表面
    */
    public     let surface:Surface = Surface()
    internal   var allowRendering:AtomicBool = AtomicBool(false) // 是否允许渲染(类方法涉及到渲染事件时，应该通过此判断能否执行)
    // 0 表示不刷新，>0 自动按照间隔刷新
    internal    var refreshInterval:Duration = Duration.Zero;
    // 自动刷新时钟在窗口创建完成时启动，渲染表面销毁前停止
    internal    var autoRefresh:Option<RTimer> = None

    /**
    *  @brief 初始化类
    */
    public init (){
        super()
    }
    // ---- 覆写渲染回调构造钩子（提供真实渲染回调，替代基类的空回调）
    /** @brief 钩子 - 创建设备相关/渲染相关资源回调 */
    protected override func createRenderCDevRes():rgfClassCreateDeviceResources{
        return {cThis:CContext=>
            return unsafe{ CPointer<GFBase>(cThis).read().callCreatedeviceResources() }
        }
    }
    /** @brief 钩子 - 销毁设备相关/渲染相关资源回调 */
    protected override func createRenderDDevRes():rgfClassDestroyDeviceResources{
        return {cThis:CContext=>
            return unsafe{ CPointer<GFBase>(cThis).read().callDestroyDeviceResources() }
        }
    }
    /** @brief 钩子 - 绘制回调 */
    protected override func createRenderOnPaint():rgfClassOnPaint{
        return {cThis:CContext,wRect:RECT=>
            return unsafe{ CPointer<GFBase>(cThis).read().callOnPaint(wRect) }
        }
    }
    /** @brief 钩子 - 渲染表面就绪回调 */
    protected override func createRenderRendrCtd():rgfClassRendererCreated{
        return {cThis:CContext,cSfc:RgfSfc=>
            return unsafe{ CPointer<GFBase>(cThis).read().callRendererCreated(cSfc) }
        }
    }
    /** @brief 钩子 - 渲染表面释放回调 */
    protected override func createRenderRendrDtd():rgfClassRendererDestroyed{
        return {cThis:CContext=>
            return unsafe{ CPointer<GFBase>(cThis).read().callRendererDestroy() }
        }
    }
    // 创建窗口前的钩子（覆写：设置定时刷新间隔）
    protected override func beforeCreateWindow(interval:Duration):Unit{
        // 若启动定时器定时渲染，则禁止系统渲染消息触发渲染
        //if(drawInterval > 0){ unsafe{ rApiGfClassDisableWinRenderEvent(basePackage,true) } }
        refreshInterval = interval;
    }

    // ---- 以下为渲染接口事件覆写（继承自 WinPure 接口实现，此处提供真实渲染行为）

    /**
    *  @brief 事件 - 渲染表面已创建
    *  @param cSfc      渲染表面对象 (在后续事件中通过 surface 成员变量访问)
    *  @note 本事件触发在渲染表面创建后，但此时设备相关资源尚未创建
    */
    public override open func rendererCreated(cSfc:Surface):Unit{ surface.setAntialias(Antialias.HighQuality) }
    // 创建设备/渲染相关资源
    /**
    *  @brief 事件 - 创建设备相关/渲染相关资源
    *  @note 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放
    */
    public override open func createDeviceResources():Bool{ return true; }
    /**
    *  @brief 事件 - 绘制
    *  @param wRect     需要重绘的矩形
    *  @note 当窗口需要重新绘制时，会通过本事件传递需要重绘的部分
    */
    public override open func onPaint(wRect:Rect):Unit{}
    /**
    *  @brief 事件 - 销毁设备相关/渲染相关资源
    *  @note 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源
    */
    public override open func destroyDeviceResources():Bool{ return true; }
    /**
    *  @brief 事件 - 窗口渲染表面将释放
    *  @note 本事件触发在渲染表面即将销毁前，此时设备相关资源已经释放
    */
    public override open func rendererDestroy():Unit{}

    /**
    *  @brief 调用渲染
    *  @param wRect     需要重绘的矩形 (留空表示全量重绘)
    *  @return 是否成功调用
    *  @note 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    @When[debug]
    public func draw(wRect!:Option<Rect> = Option.None):Bool{
        if(gfState >= GFState.Created && allowRendering.load()){
            if(wRect.isNone()){
                unsafe { rApiGfClassCallPaint (basePackage,surface.getRectInner()); }
            }else{
                let tmp:Rect = wRect.getOrThrow()
                unsafe { rApiGfClassCallPaint (basePackage,RECT(tmp.left,tmp.top,tmp.right,tmp.bottom)); }
            }
            return true
        }
        throw Exception(rgfErrorWinUncreated + rgfWarningNote + rgfWarnValidRdObj)
        return false // 完整性补齐
    }
    /**
    *  @brief 调用渲染
    *  @param wRect     需要重绘的矩形 (留空表示全量重绘)
    *  @return 是否成功调用
    *  @note 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当并发渲染请求过多时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染
    */
    @When[!debug]
    public func draw(wRect!:Option<Rect> = Option.None):Bool{
        if(gfState >= GFState.Created && allowRendering.load()){
            if(wRect.isNone()){
                unsafe { rApiGfClassCallPaint (basePackage,surface.getRectInner()); }
            }else{
                unsafe { rApiGfClassCallPaint (basePackage,wRect.getOrThrow().toStruct()); }
            }
            return true
        }
        return false
    }
    /**
    *  @brief 调用渲染（异步）
    *  @param wRect     需要重绘的矩形 (留空表示全量重绘)
    *  @return 是否成功调用
    *  @note 本函数适合在其它系统线程触发UI线程窗口重绘时使用
    */
    public func drawAsyn(wRect!:Option<Rect> = Option.None):Bool{
        let rect = if(wRect.isNone()){
            surface.getRectInner()
        }else{
            wRect.getOrThrow().toStruct()
        }
        let hwnd = unsafe { rApiGfClassGetHWND (basePackage) }
        if(wInvalidateRect(hwnd, rect, true) && wUpdateWindow(hwnd)){
            return true;
        }else{
            return false;
        }
    }
    /**
    *  @brief 当前窗口是否允许渲染
    *  @return 是否允许渲染
    */
    public func isRenderingAllowed():Bool{ return allowRendering.load() }
}
// ---------------------------------------------------------------------------------------------------- 入口封装
/**
*  @brief 主函数执行模式
*/
public enum RunMode {
    // 新建系统线程，并且异步不阻塞
    | SysThreadAndAsyn
    // 新建系统线程，并等待执行结束
    | SysThreadAndWait
    // 直接基于仓颉主线程
    | CJMainThread

    internal const static func e2Num(tk:RunMode):UIntNative{
        return match (tk) {
            case SysThreadAndAsyn => 0
            case SysThreadAndWait => 1
            case CJMainThread => 2
        }
    }

    internal const static func num2e(num:UIntNative):RunMode{
        return match (num) {
            case 0 => SysThreadAndAsyn
            case 1 => SysThreadAndWait
            case _ => CJMainThread
        }
    }
}

// 仓颉主线程等待系统线程 - 实现方式{
    var inInner:AtomicBool = AtomicBool(false)
    func enterInner():Bool{ inInner.compareAndSwap(false, true) }
    func exitInner():Unit{ inInner.store(false) }
    func waitInnerThread():Unit{ while(inInner.load()){ sleep(Duration.second)/*时间过短会出现Debug不退出问题*/ } }
    func isInInner():Bool{ inInner.load() }
//}

internal var rgfCallBackCreate:Option<()->Unit> = Option<()->Unit>.None
internal var rgfCallBackDestroy:Option<()->Unit> = Option<()->Unit>.None
/** RGF创建调用 */
internal func rgfCreateFunc():Unit{
    rgfCallBackCreate?();
}
/** RGF销毁调用 */
internal func rsDestroyFunc():Unit{
    rgfCallBackDestroy?();
    // 开始善后
    
    // 清理所有记录在案，未被释放的窗口类
    rwClearAllWinClass()
}

@C
@CallingConv[CDECL]//@CallingConv[STDCALL]
internal func rsMainInner(lparam:CPointer<Unit>):UInt32{
    let mode = RunMode.num2e(lparam.toUIntNative())
    // 获取程序模块句柄
    let hInst:HINSTANCE = wGetModuleHandleW(LPCWSTR());
    // 消息缓存对象
    let msg:LPMSG = unsafe{ LibC.malloc<MSG>(); }
    // 初始化RGF绘制库
    let contextPtr:ContextPtr = if(match(mode){ case RunMode.CJMainThread => true; case _ => false }){
        initAutomaton.contextPtr
    }else{
        rsInitialize()
    }
    // 创建上下文对象
    context = Context(contextPtr,hInst)
    // --------------------------- 窗口相关资源创建{
    rgfCreateFunc()
    // --------------------------- }
    while(haveMainWin.load()){
        let bRet = wGetMessageW(msg,HWND(),0,0)
        // 错误处理
        if(bRet < 0){ throw WinException(wGetLastError());break;/*形式跳出*/ }
        // WM_QUIT
        else if(bRet == 0){ break; }
        // 过滤无效窗口消息
        if (unsafe{msg.read().hwnd.toUIntNative() == 0 || !wIsWindow(msg.read().hwnd)}) { continue; }
        // 对话框处理（本部分不由框架直接提供）
        //if (dlgWinHwnd && wIsDialogMessageW(dlgWinHwnd,msg)) { continue; }
        // 加速键翻译（本部分不由框架直接提供）
        //if (hAccelTable && TranslateAcceleratorW(msg.hwnd, hAccelTable, &msg)) { continue; }

        //转换键盘消息
        wTranslateMessage(msg);
        //将消息分发给窗口过程函数处理
        wDispatchMessageW(msg);
    }
    // --------------------------- 窗口相关资源销毁{
    rsDestroyFunc()
    // --------------------------- }
    // 释放上下文
    context = None
    // 释放RGF绘制库
    if(match(mode){ case RunMode.CJMainThread => true; case _ => false }){
        // 主线程情况下无需手动释放，交给GC处理
    }else{
        rsDestroy(contextPtr);
    }
    unsafe{ 
        // 销毁前方创建的消息资源
        LibC.free<MSG>(msg)
    }
    // 关闭初始化的资源(由全局初始化自动机接管)
    //rsDestroy(contextPtr);

    // 清理全局依赖
    rgfCallBackCreate = Option<()->Unit>.None
    rgfCallBackDestroy = Option<()->Unit>.None
    // 允许再次进入
    exitInner()
    return 0
}

/**
*  @brief RGF库主入口函数
*  @param create 用于创建窗口相关资源
*  @param destroy 用于释放窗口相关资源
*  @param mode 主函数运行模式， 默认阻塞当前线程；
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
public func rsMain(
    create:()->Unit,
    destroy:()->Unit,
    mode!:RunMode
):Unit{
    // 设置控制台为 UTF-8 输出模式，允许显示中文
    // 本部分交由开发者自己决定
    //wSetConsoleOutputCP(CP_UTF8)

    // 开始建立 UI 线程
    if(enterInner()){
        rgfCallBackCreate = create
        rgfCallBackDestroy = destroy

        if(match(mode){ case RunMode.CJMainThread => true; case _ => false }){
            // 依赖仓颉主线程，则直接在主线程上调用窗口相关逻辑
            unsafe{ rsMainInner(ruUllToPtr(RunMode.e2Num(mode))) }
        }else{
            // 创建专属于UI的UI线程
            let uiThread:HANDLE = wCreateThread(
                CPointer<SECURITY_ATTRIBUTES>(),
                0,
                rsMainInner,
                ruUllToPtr(RunMode.e2Num(mode)),
                0,
                CPointer<UInt32>()
            )

            if (uiThread.toUIntNative() != 0) {
                match(mode){
                    case RunMode.SysThreadAndWait =>{=>
                        // 等待线程结束
                        // （系统线程必须阻塞主线程，否则Cangjie侧部分功能表现异常）
                        waitInnerThread()
                        // 强制结束系统线程
                        wTerminateThread(uiThread,0);
                    }()
                    case _ => ()
                }
                // 关闭句柄
                wCloseHandle(uiThread);
            } else {
                // 创建线程失败
                throw WinException(wGetLastError())
            }
        }
    }else{
        // 主UI线程已被初始化
        throw Exception(rgfErrorMainUiThreadinited)
    }
}
/**
*  @brief RGF库主入口函数
*  @param create 用于创建窗口相关资源
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
@When[!debug]
public func rsMain(
    create:()->Unit
):Unit{
    rsMain(create,{=>},mode:RunMode.SysThreadAndWait)
}
/**
*  @brief RGF库主入口函数
*  @param create  用于创建窗口相关资源
*  @param destroy 用于销毁窗口相关资源
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
@When[!debug]
public func rsMain(
    create:()->Unit,
    destroy:()->Unit
):Unit{
    rsMain(create,destroy,mode:RunMode.SysThreadAndWait)
}
/**
*  @brief RGF库主入口函数
*  @param create 用于创建窗口相关资源
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
@When[debug]
public func rsMain(
    create:()->Unit
):Unit{
    rsMain(create,{=>},mode:RunMode.CJMainThread)
}
/**
*  @brief RGF库主入口函数
*  @param create  用于创建窗口相关资源
*  @param destroy 用于销毁窗口相关资源
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
@When[debug]
public func rsMain(
    create:()->Unit,
    destroy:()->Unit
):Unit{
    rsMain(create,destroy,mode:RunMode.CJMainThread)
}
/**
*  @brief RGF库主入口函数
*  @param create 用于创建窗口相关资源
*  @param mode 主函数运行模式， 默认阻塞当前线程；
*  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
*/
public func rsMain(
    create:()->Unit,
    mode!:RunMode
):Unit{
    rsMain(create,{=>},mode:mode)
}

/**
*  @brief 判断RGF库是否执行完成
*  @return false 正在执行;true 执行完成
*  @note 本函数一般用于 rsMain mode 为 SysThreadAndAsyn 的情况下，用于检查并阻塞其它线程
*/
public func ruFinished():Bool{
    return !isInInner()
}