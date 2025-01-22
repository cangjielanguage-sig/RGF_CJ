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

import std.collection.{HashMap}
import std.random.*
import std.sync.{ Timer,CatchupStyle,AtomicBool }


// 全局唯一主窗口依据
var haveMainWin:Bool = false;
var mainWinHwnd:HWND = HWND();
// 以下为实现C类封装的映射机制
let staticRand: Random = Random()
let staticCacheMap:HashMap<UIntNative,RgfCore> = HashMap()
let staticMap:HashMap<UIntNative,RgfCore> = HashMap()
func gfClassGetCacheHandle():UIntNative{
    var tmp:UIntNative = UIntNative(staticRand.nextUInt32())
    while(staticCacheMap.contains(tmp)){
        tmp = UIntNative(staticRand.nextUInt32())
    }
    return tmp
}
func gfClassSetObjToCacheHandle(Obj:RgfCore):UIntNative{
    let handle:UIntNative = gfClassGetCacheHandle()
    staticCacheMap.put(handle, Obj)
    return handle
}
func gfClassGetObjFromCacheHandle(handle:UIntNative):Option<RgfCore>{
    if(staticCacheMap.contains(handle)){
        return staticCacheMap.get(handle)
    }
    return Option<RgfCore>.None
}
func gfClassRmvObjFromCacheHandle(hwnd:UIntNative):Option<RgfCore>{
    if(staticCacheMap.contains(hwnd)){
        return staticCacheMap.remove(hwnd)
    }
    return Option<RgfCore>.None
}
func gfClassSetObjToHandle(hwnd:UIntNative,Obj:RgfCore){
    staticMap.put(hwnd, Obj)
}
func gfClassFromHandlePermanent(hwnd:UIntNative):Option<RgfCore>{
    if(staticMap.contains(hwnd)){
        return staticMap.get(hwnd)
    }
    return Option<RgfCore>.None
}
func gfClassRmvObjFromHandle(hwnd:UIntNative):Option<RgfCore>{
    if(staticMap.contains(hwnd)){
        return staticMap.remove(hwnd)
    }
    return Option<RgfCore>.None
}
@C
internal struct GFBase {
    var rgfThisId:UIntNative
    var inCache:Bool
    init(obj:RgfCore) {
        inCache = true
        rgfThisId = gfClassSetObjToCacheHandle(obj)
    }
    init(hwnd:UIntNative,obj:RgfCore) {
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
    func getObj():Option<RgfCore>{
        if(inCache){
            return gfClassGetObjFromCacheHandle(rgfThisId)
        }else{
            return gfClassFromHandlePermanent(rgfThisId)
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
internal class RgfInitAutomaton{
    public let contextPtr:RgfContextPtr;
    init() {
        // 初始化RGF绘制库
        contextPtr = rgfInitialize()
    }
    ~init(){
        // 关闭初始化的资源
        rgfDestroy(contextPtr);
    }
}
let initAutomaton:RgfInitAutomaton = RgfInitAutomaton()
var context:Option<RgfContext> = Option<RgfContext>.None

// ---------------------------------------------------------------------------------------------------- 全基类
internal enum RgfSfcSubObjType {
    | Brush
    | StrokeStyle
    | Image
    | Path
    | Matrix
    | TextCore
    | TextInlineObj
    | TextFormat
    | TextLayout
    | MemBitmap

    //----------------- 以下内容调用Release后不会手动释放，因为已经被接管(会自动释放)
    | Unknow
    | Renderer
    | BindRenderer

    internal const static func e2Num(tk:RgfSfcSubObjType):UInt8{
        return match (tk) {
            case Brush => 0u8
            case StrokeStyle => 1u8
            case Image => 2u8
            case Path => 3u8
            case Matrix => 4u8
            case TextCore => 5u8
            case TextInlineObj => 6u8
            case TextFormat => 7u8
            case TextLayout => 8u8
            case MemBitmap => 9u8

            //----------------- 以下内容调用Release后不会手动释放，因为已经被接管(会自动释放)
            //case Unknow => ???
            //case Renderer => ???
            //case BindRenderer => ???
            case _ => 255u8
        }
    }
    internal func toString():String{
        return match(this){
            case Brush => "Brush"
            case StrokeStyle => "StrokeStyle"
            case Image => "Image"
            case Path => "Path"
            case Matrix => "Matrix"
            case TextCore => "TextCore"
            case TextInlineObj => "TextInlineObj"
            case TextFormat => "TextFormat"
            case TextLayout => "TextLayout"
            case MemBitmap => "MemBitmap"
            case Renderer => "Renderer"
            case BindRenderer => "BindRenderer"
            case Unknow => "Unknow"
        }
    }
}
sealed /*仅包内继承*/ abstract /*抽象类*/ class RgfSfcSubObjBase <: ToString{
    internal var objPtr:CPointer<Unit>;
    internal var objType:RgfSfcSubObjType;
    init(oPtr:CPointer<Unit>,oType:RgfSfcSubObjType) {
        objPtr = oPtr;  
        objType = oType;
    }
    public open func isValid():Bool{
        return objPtr.isNotNull()
    }
    public open func release():Bool{
        if(isValid()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,RgfSfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
        }
        return true
    }
    public open func get(vtype:Int32):Option<Any>{
        if(vtype == 0){
            return objPtr
        }else if(vtype == 1){
            return objType
        }
        return Option<Any>.None
    }
    public open func set(vAny:Any,vtype:Int32):Bool{
        if(vtype == 0){
            objPtr = vAny as CPointer<Unit> ?? CPointer<Unit>()
        }else if(vtype == 1){
            objType = vAny as RgfSfcSubObjType ?? RgfSfcSubObjType.Unknow
        }
        return false
    }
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
// ---------------------------------------------------------------------------------------------------- RgfCore(RGF库窗口核心)
public open class RgfCore <: ToString {
    internal   var basePtr:CPointer<GFBase>
    internal   var basePackage:PackageClass;
    internal   var gfState:GFState
    public     let rgfRenderer:RgfRenderer = RgfRenderer()
    private    var allowRendering:AtomicBool = AtomicBool(false) // 是否允许渲染(类方法涉及到渲染事件时，应该通过此判断能否执行)
    // 0 表示不刷新，>0 自动按照间隔刷新
    private    var refreshInterval:UInt32 = 0;
    // 自动刷新时钟在窗口创建完成时启动，渲染表面销毁前停止
    private    var autoRefresh:Option<Timer> = Option<Timer>.None
    // 回调函数，返回值最后一个 Bool 表示是否执行类本身的对应方法
    private    var callbackBeforeCreate:Option<()->Bool> = Option<()->Bool>.None
    private    var callbackRendererCreated:Option<(cSfc:RgfRenderer)->Bool> = Option<(cSfc:RgfRenderer)->Bool>.None
    private    var callbackCreateDeviceResources:Option<()->(Bool,Bool)> = Option<()->(Bool,Bool)>.None
    private    var callbackOnPaint:Option<(wRect:RgfRect)->Bool> = Option<(wRect:RgfRect)->Bool>.None
    private    var callbackDestroyDeviceResources:Option<()->(Bool,Bool)> = Option<()->(Bool,Bool)>.None
    private    var callbackRendererDestroyed:Option<()->Bool> = Option<()->Bool>.None
    private    var callbackBeforeDestroy:Option<()->Bool> = Option<()->Bool>.None
    // 安全释放内容（本部分在窗口销毁后调用，适合用于释放C++内部类或者其它需要确保释放的资源）
    // 本方法被执行时，C++底层对象已经被释放
    private    var callbackDestroyed:Option<()->Bool> = Option<()->Bool>.None
    private    var callbackCreated:Option<(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32)->Bool> = Option<(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32)->Bool>.None
    private    var callbackWndProc:Option<(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64)->(Int64,Bool)> = Option<(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64)->(Int64,Bool)>.None

    public init (){
        basePtr = CPointer()
        basePackage = CPointer()
        // 未初始化
        gfState = GFState.NotInitialized
    }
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
                        let tmp:GFBase = CPointer<GFBase>(cThis).read()
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(uMsg == 0x0081/*WM_NCCREATE*/){
                                // 更新类状态为创建完成
                                obj.gfState = GFState.Created
                            }
                            // 注册的监听事件优先与类自身，满足扩展修订类的需求
                            let preRet:(Int64,Bool) = obj.callbackWndProc?(hwnd.toUIntNative(), uMsg, wParam, lParam) ?? (0,true);
                            var retv:LRESULT = 0
                            if(preRet[1]){
                                retv = obj.wndProc(hwnd.toUIntNative(), uMsg, wParam, lParam);
                            }else{
                                retv = preRet[0]
                            }
                            // 内置窗口过程函数逻辑
                            if(uMsg == 0x0082/*WM_NCDESTROY*/){
                                obj.destroy()
                            }
                            return retv;
                        }
                        return winDefWindowProcW(hwnd,uMsg,wParam,lParam);
                    },
                    // 窗口创建完成函数挂载
                    {cThis:CContext, hwnd:HWND=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        tmp.release()
                        if(objOpt.isSome()){
                            CPointer<GFBase>(cThis).write(GFBase(hwnd.toUIntNative(),objOpt.getOrThrow()))
                        }
                    },
                    // 设备创建函数挂载
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(obj.allowRendering.load()/*渲染条件满足*/){
                                // 此处的顺序决定了设备相关资源的销毁顺序，应确保先创建的后销毁，后创建的先销毁
                                let preRet:(Bool,Bool) = obj.callbackCreateDeviceResources?() ?? (true,true);
                                var retv:Bool = true
                                if(preRet[1]){
                                    retv = obj.createDeviceResources();
                                }else{
                                    retv = preRet[0]
                                }
                                return retv
                            }
                        }
                        return false;
                    },
                    // 设备销毁函数挂载
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(obj.allowRendering.load()/*渲染条件满足*/){
                                // 此处的顺序决定了设备相关资源的销毁顺序，应确保先创建的后销毁，后创建的先销毁
                                let preRet:(Bool,Bool) = obj.callbackDestroyDeviceResources?() ?? (true,true);
                                var retv:Bool = true
                                if(preRet[1]){
                                    retv = obj.destroyDeviceResources();
                                }else{
                                    retv = preRet[0]
                                }
                                return retv
                            }
                        }
                        return false;
                    },
                    // 窗口绘制函数挂载
                    {cThis:CContext,wRect:RECT=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(obj.allowRendering.load()/*渲染条件满足*/){
                                let tmp:RgfRect = RgfRect(wRect.left,wRect.top,wRect.right,wRect.bottom)
                                if(obj.callbackOnPaint?(tmp) ?? true){
                                    obj.onPaint(tmp)
                                }
                            }
                        }
                    },
                    // 窗口创建完成回调
                    {cThis:CContext,hwnd:HWND,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32 =>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            // 判断当前窗口是否为主窗口
                            if(rgfWinIsMainWin(obj)){
                                mainWinHwnd = hwnd
                            }
                            if(obj.callbackCreated?(hwnd.toUIntNative(),x,y,nWidth,nHeight) ?? true){
                                obj.created(hwnd.toUIntNative(),x,y,nWidth,nHeight)
                            }
                            // 就绪后开始定时渲染
                            if(obj.refreshInterval > 0 && obj.autoRefresh.isNone()){
                                // 设备资源创建完成，则透明窗口预备开始定时刷新
                                obj.autoRefresh = Timer.repeat(Duration.Zero,Duration.millisecond * Int64(obj.refreshInterval),{=> obj.draw() },style:CatchupStyle.Skip)
                            }
                        }
                    },
                    // 渲染表面就绪
                    {cThis:CContext,cSfc:RgfSfc=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            // 内部渲染表面就绪
                            obj.rgfRenderer.objPtr = cSfc
                            // 调用事件
                            if(obj.callbackRendererCreated?(obj.rgfRenderer) ?? true){
                                obj.rendererCreated(obj.rgfRenderer);
                            }
                            // 表面允许渲染
                            obj.allowRendering.store(true);
                        }
                    },
                    // 渲染表面释放
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            // 释放前结束定时渲染
                            if(!obj.autoRefresh.isNone()){
                                // 设备资源销毁之前，则窗口及时停止定时刷新
                                obj.autoRefresh.getOrThrow().cancel()
                            }
                            // 表面不允许渲染
                            obj.allowRendering.store(false);
                            // 调用事件
                            if(obj.callbackRendererDestroyed?() ?? true){
                                obj.rendererDestroyed();
                            }
                            // 内部渲染表面清除
                            obj.rgfRenderer.release()
                        }
                    },
                    // 生命周期伊始
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(obj.callbackBeforeCreate?() ?? true){
                                obj.beforeCreate();
                            }
                        }
                    },
                    // 窗口销毁前
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            if(obj.callbackBeforeDestroy?() ?? true){
                                obj.beforeDestroy();
                            }
                        }
                    },
                    // 窗口已销毁
                    {cThis:CContext=>
                        let tmp:GFBase = CPointer<GFBase>(cThis).read();
                        let objOpt:Option<RgfCore> = tmp.getObj()
                        if(objOpt.isSome()){
                            let obj:RgfCore = objOpt.getOrThrow()
                            // 此处自动释放主窗口标识
                            if(rgfWinIsMainWin(obj) && haveMainWin){
                                haveMainWin = false;
                                mainWinHwnd = HWND();
                            }
                            // 此处自动释放C++类是安全的
                            obj.deinitialization()
                            if(obj.callbackDestroyed?() ?? true){
                                obj.destroyed();
                            }
                        }
                    },
                )
            }
            // 初始化完成
            gfState = GFState.Initialized
            return true
        }
        return false
    }
    // 创建窗口
    internal func create(
        winCtxt:RgfWinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		hWndParent:HWND,
		dwExStyle:DWORD,
		dwStyle:DWORD,
		bgMod:RgfBackGroundMod, 
		token:RgfContext, 
		sdog:RgfSubstrate,
        layered:Bool,
        drawInterval:UInt32
    ):HWND{
        if(gfState == GFState.Initialized){
            let winName:LPWSTR = unsafe{ rgfStrToWcharStr(lpWindowName) }
            // 若启动定时器定时渲染，则禁止系统渲染消息触发渲染
            //if(drawInterval > 0){ unsafe{ rApiGfClassDisableWinRenderEvent(basePackage,true) } }
            refreshInterval = drawInterval;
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
                        case RgfBackGroundMod.CoverAutoDraw => 0
                        case _ => 1
                    },
                    token.ctxtPtr,
                    match(sdog){
                        case RgfSubstrate.Direct2D => 0
                        case _ => 1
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
    /*internal func createLayered(
        winCtxt:RgfWinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		hWndParent:HWND,
		dwExStyle:DWORD,
		dwStyle:DWORD,
		bgMod:RgfBackGroundMod, 
		token:RgfContext,
        sdog:RgfSubstrate,
        drawInterval:UInt32
    ):HWND{
        if(gfState == GFState.Initialized){
            let winName:LPWSTR = unsafe{ rgfStrToWcharStr(lpWindowName) }
            // 若启动定时器定时渲染，则禁止系统渲染消息触发渲染
            //if(drawInterval > 0){ unsafe{ rApiGfClassDisableWinRenderEvent(basePackage,true) } }
            refreshInterval = drawInterval;
            let tmp:HWND = unsafe { 
                rApiGfClassCreateLayeredWin(
                    basePackage,
                    winCtxt.winClassCTxtPtr,
                    winName,
                    x,y,nWidth,nHeight,
                    hWndParent,
                    dwExStyle,
                    dwStyle,
                    match(bgMod){
                        case RgfBackGroundMod.CoverAutoDraw => 0
                        case _ => 1
                    },
                    token.ctxtPtr,
                    match(sdog){
                        case RgfSubstrate.Direct2D => 0
                        case _ => 1
                    }
                ); 
            }
            unsafe{ 
                rApiReleaseWcharStr(winName)
            }
            return tmp
        }
        return unsafe { CPointer() }
    }*/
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

    // 创建窗口
    public open func createWin(
        winCtxt:RgfWinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		hWndParent:RgfHwnd,
		dwExStyle:DWORD,
		dwStyle:DWORD,
		token:RgfContext, 
		substrate!:RgfSubstrate,
        layered!:Bool,
        bgMod!:RgfBackGroundMod, 
        drawInterval!:UInt32
    ):RgfHwnd{
        if(initialize()){
            if(rgfWinSetMainWin(this,!haveMainWin)){ 
                if(!haveMainWin){
                    haveMainWin = true
                } 
            }
            return create(winCtxt,lpWindowName,x,y,nWidth,nHeight,HWND(rgfUll2Ptr(hWndParent)),dwExStyle,dwStyle,bgMod,token,substrate,layered,drawInterval).toUIntNative()
        }
        return 0
    }
    // 销毁窗口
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

    // 窗口已创建完成
    public open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{}
    // 窗口主过程函数
    public open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        return unsafe{ rApiGfClassCallProc(basePackage,rgfUtilRgfHwndToHwnd(hwnd),uMsg,wParam,lParam); }
    }

    // 创建之前
    public open func beforeCreate():Unit{}
    // 窗口渲染表面已创建
    public open func rendererCreated(cSfc:RgfRenderer):Unit{ rgfRenderer.setAntialiasMode(RgfAntialiasMode.HighQuality) }
    // 创建设备/渲染相关资源
    public open func createDeviceResources():Bool{ return true; }
    // 绘制窗口
    public open func onPaint(wRect:RgfRect):Unit{}
    // 销毁设备/渲染相关资源
    public open func destroyDeviceResources():Bool{ return true; }
    // 窗口渲染表面将释放
    public open func rendererDestroyed():Unit{}
    // 窗口销毁之前
    public open func beforeDestroy():Unit{}
    // 窗口已销毁
    public open func destroyed():Unit{}

    // ---- 以下为lambda事件回调注册

    public func listenBeforeCreate(callback:()->Bool){callbackBeforeCreate = callback}
    public func listenRendererCreated(callback:(cSfc:RgfRenderer)->Bool){callbackRendererCreated = callback}
    public func listenCreateDeviceResources(callback:()->(Bool,Bool)){callbackCreateDeviceResources = callback}
    public func listenOnPaint(callback:(wRect:RgfRect)->Bool){callbackOnPaint = callback}
    public func listenDestroyDeviceResources(callback:()->(Bool,Bool)){callbackDestroyDeviceResources = callback}
    public func listenRendererDestroyed(callback:()->Bool){callbackRendererDestroyed = callback}
    public func listenBeforeDestroy(callback:()->Bool){callbackBeforeDestroy = callback}
    public func listenDestroyed(callback:()->Bool){callbackDestroyed = callback}
    public func listenCreated(callback:(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32)->Bool){callbackCreated = callback}
    public func listenWndProc(callback:(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64)->(Int64,Bool)){callbackWndProc = callback}
    // wndProc 不设立lambda回调，以确保控件的实现中始终以类继承的形式扩展

    // 调用渲染
    @When[debug]
    public func draw(wRect!:Option<RgfRect> = Option.None):Bool{
        if(gfState >= GFState.Created && allowRendering.load()){
            if(wRect.isNone()){
                unsafe { rApiGfClassCallPaint (basePackage,rgfRenderer.getRectInner()); }
            }else{
                let tmp:RgfRect = wRect.getOrThrow()
                unsafe { rApiGfClassCallPaint (basePackage,RECT(tmp.left,tmp.top,tmp.right,tmp.bottom)); }
            }
            return true
        }
        throw Exception(rgfErrorWinUncreated + rgfWarningNote + rgfWarnValidRdObj)
        return false // 完整性补齐
    }
    @When[!debug]
    public func draw(wRect!:Option<RgfRect> = Option.None):Bool{
        if(gfState >= GFState.Created && allowRendering.load()){
            if(wRect.isNone()){
                unsafe { rApiGfClassCallPaint (basePackage,rgfRenderer.getRectInner()); }
            }else{
                let tmp:RgfRect = wRect.getOrThrow()
                unsafe { rApiGfClassCallPaint (basePackage,RECT(tmp.left,tmp.top,tmp.right,tmp.bottom)); }
            }
            return true
        }
        return false
    }
    // 获取窗口句柄
    public func getHwnd():RgfHwnd{ 
        if(gfState >= GFState.Initialized){
            return unsafe { rApiGfClassGetHWND (basePackage).toUIntNative(); }
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 窗口是否已经创建
    public func isCreated():Bool{ return gfState >= GFState.Created }
    // 窗口是否允许渲染
    public func isRenderingAllowed():Bool{ return allowRendering.load() }
    // 输出类相关信息
    public override open func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"Win\":{\"hwnd\":");
        builder.append(getHwnd());
        builder.append("}");
        return builder.toString()
    }
}
// ---------------------------------------------------------------------------------------------------- RgfWinBase(RGF库窗口类,携带窗口方法)
public open class RgfBase <: RgfCore {
    // ---- 以下为功能函数
    // 获取客户区矩形
    public func getClientRect():Option<RgfRect>{ 
        if(gfState >= GFState.Created){
            let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
            let retv:Bool = winGetClientRect(unsafe { rApiGfClassGetHWND (basePackage) },lpRect)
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
    // 获取窗口矩形
    public func getWindowRect():Option<RgfRect>{
        if(gfState >= GFState.Created){
            let lpRect:LPRECT = unsafe{ LibC.malloc<RECT>() }
            let retv:Bool = winGetWindowRect(unsafe { rApiGfClassGetHWND (basePackage) },lpRect)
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
    // 是否为指定窗口的子窗口
    public func isChild(parent:RgfCore):Bool{ 
        if(gfState >= GFState.Created && parent.gfState >= GFState.Created){
            return unsafe{ winIsChild(unsafe { rApiGfClassGetHWND (basePackage) },unsafe { rApiGfClassGetHWND (parent.basePackage) }) } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 获取窗口父窗口
    public func getParent():RgfHwnd{ 
        if(gfState >= GFState.Created){
            return unsafe{ winGetParent(unsafe { rApiGfClassGetHWND (basePackage) }).toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 设置窗口新父窗口
    public func setParent(hWndNewParent:RgfCore):RgfHwnd{ 
        if(gfState >= GFState.Created && hWndNewParent.gfState >= GFState.Created){
            return unsafe{ winSetParent(unsafe { rApiGfClassGetHWND (basePackage) },unsafe { rApiGfClassGetHWND (hWndNewParent.basePackage) }).toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 设置窗口获得焦点
    public func setFocus():RgfHwnd{ 
        if(gfState >= GFState.Created){
            return unsafe{ winSetFocus(unsafe { rApiGfClassGetHWND(basePackage) }).toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 获取获得焦点的窗口
    public func getFocus():RgfHwnd{ 
        if(gfState >= GFState.Created){
            return unsafe{ winGetFocus().toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 鼠标捕获
    public func mouseCapture():Bool{ 
        if(gfState >= GFState.Created){
            let ChWnd:HWND  = unsafe { winGetCapture() };
            let hwnd:HWND = unsafe { rApiGfClassGetHWND(basePackage) }
            if (ChWnd.toUIntNative() != hwnd.toUIntNative()) {
                return unsafe{ winSetCapture(hwnd) } 
            }
            return false
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 鼠标释放
    public func mouseRelease():Bool{ 
        if(gfState >= GFState.Created){
            let ChWnd:HWND  = unsafe { winGetCapture() };
            let hwnd:HWND = unsafe { rApiGfClassGetHWND(basePackage) }
            if (ChWnd.toUIntNative() == hwnd.toUIntNative()) {
                return unsafe{ winReleaseCapture(hwnd) } 
            }
            return false
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 鼠标悬停
    public func mouseHover(hoverTime: UInt32):Bool{
        if(gfState >= GFState.Created){
            // 悬停时间为0则取消悬停
            let tmp:LPTRACKMOUSEEVENT = unsafe{ LibC.malloc<TRACKMOUSEEVENT>() }
            var tmpObj:TRACKMOUSEEVENT = TRACKMOUSEEVENT()
            tmpObj.hwndTrack = unsafe { rApiGfClassGetHWND(basePackage) }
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
    // 设置窗口激活
    public func setActiveWindow():RgfHwnd{ 
        if(gfState >= GFState.Created){
            return unsafe{ winSetActiveWindow(unsafe { rApiGfClassGetHWND(basePackage) }).toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 获取激活的窗口
    public func getActiveWindow():RgfHwnd{ 
        if(gfState >= GFState.Created){
            return unsafe{ winGetActiveWindow().toUIntNative() } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 设置窗口激活
    public func setWindowTop(top:Bool):Bool{ 
        if(gfState >= GFState.Created){
            return unsafe{ 
                winSetWindowPos(
                    unsafe { rApiGfClassGetHWND(basePackage) },
                    if(top){ HWND(rgfll2Ptr(-1)) }else{ HWND(rgfll2Ptr(-2)) },
                    0,0,0,0,
                    SWP_NOMOVE | SWP_NOSIZE
                ) 
            } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 设置窗口是否可用
    public func enable(enable:Bool):Unit{
        if(gfState >= GFState.Created){
            unsafe{ winEnableWindow(unsafe { rApiGfClassGetHWND (basePackage) },enable) } 
            return
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 获取窗口是否可用
    public func isEnable():Bool{
        if(gfState >= GFState.Created){
            return unsafe{ winIsWindowEnabled(unsafe { rApiGfClassGetHWND (basePackage) }) } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 设置窗口是否显示
    public func show(show:Bool):Unit{
        if(gfState >= GFState.Created){
            unsafe{ winShowWindow(unsafe { rApiGfClassGetHWND (basePackage) },if(show){ SW_SHOWNORMAL }else{ SW_HIDE }) } 
            return
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 获取窗口是否显示
    public func isShow():Bool{
        if(gfState >= GFState.Created){
            return unsafe{ winIsWindowVisible(unsafe { rApiGfClassGetHWND (basePackage) }) } 
        }
        throw Exception(rgfErrorWinUncreated)
    }
    // 移动窗口
    public func move(x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool{
        if(gfState >= GFState.Created){
            return winMoveWindow(unsafe { rApiGfClassGetHWND (basePackage) },x,y,nWidth,nHeight,true);
        }
        throw Exception(rgfErrorWinUncreated)
    }
    public func move(rect: RgfRect):Bool{
        return move(rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
    }
    public func move(rect: RgfFRect):Bool{
        return move(Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top))
    }
    // 坐标转换
    public func clientToScreen(point:RgfPoint):Option<RgfPoint>{ 
        if(gfState >= GFState.Created){
            let hwnd = unsafe { rApiGfClassGetHWND (basePackage) }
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
    public func screenToClient(point:RgfPoint):Option<RgfPoint>{ 
        if(gfState >= GFState.Created){
            let hwnd = unsafe { rApiGfClassGetHWND (basePackage) }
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
    public func hdcAcquire():RgfHdc{
        if(gfState >= GFState.Created){
            return unsafe { winGetWindowDC (unsafe { rApiGfClassGetHWND (basePackage) }) }.toUIntNative()
        }
        throw Exception(rgfErrorWinUncreated)
    }
    public func hdcRelease(hdc:RgfHdc):Int32{
        if(gfState >= GFState.Created){
            return unsafe { winReleaseDC (unsafe { rApiGfClassGetHWND (basePackage) },rgfUtilRgfHdcToHdc(hdc)) }
        }
        throw Exception(rgfErrorWinUncreated)
    }
}

// ---------------------------------------------------------------------------------------------------- 入口封装

/**
 *  @brief RGF库主入口函数
 *  @param create 用于创建窗口相关资源
 *  @param destroy 用于释放窗口相关资源
 *  @note 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现
 */
public func rgfMain(
    create:(context:RgfContext)->Unit,
    destroy:(context:RgfContext)->Unit
):Unit{
    // 设置控制台为 UTF-8 输出模式，允许显示中文
    winSetConsoleOutputCP(CP_UTF8)
    // 获取程序模块句柄
    let hInst:HINSTANCE = winGetModuleHandleW(LPCWSTR());
    // 消息缓存对象
    let msg:LPMSG = unsafe{ LibC.malloc<MSG>(); }
    // 初始化RGF绘制库(由全局初始化自动机接管)
    //let contextPtr:RgfContextPtr = rgfInitialize()
    // 创建上下文对象
    context = RgfContext(initAutomaton.contextPtr,hInst)
    // --------------------------- 窗口相关资源创建{
    create(context.getOrThrow());
    // --------------------------- }
    while(haveMainWin && winGetMessageW(msg,HWND(),0,0)){
        if(!winIsDialogMessageW(mainWinHwnd,msg)){
            //转换键盘消息
            winTranslateMessage(msg);
            //将消息分发给窗口过程函数处理
            winDispatchMessageW(msg);
        }
    }
    // --------------------------- 窗口相关资源销毁{
    destroy(context.getOrThrow());
    // --------------------------- }
    unsafe{ 
        // 销毁前方创建的消息资源
        LibC.free<MSG>(msg)
    }
    // 关闭初始化的资源(由全局初始化自动机接管)
    //rgfDestroy(contextPtr);
}