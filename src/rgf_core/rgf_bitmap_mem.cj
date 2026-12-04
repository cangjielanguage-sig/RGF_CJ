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
import std.collection.{HashMap,ArrayList}
/**
*  @brief 将 0.0 ~ 1.0 的色彩分量转换为 0 ~ 255 的字节值
*  @param v             色彩分量
*  @return 字节值
*  @note 1.2.1 编译器中，直接在 CFunc lambda 内调用泛型 min/max 会触发 ICE，故此处独立成函数
*/
private func colorChannelToByte(v:Float32):UInt8{
    let tmp:Float32 = v * 255.0
    if(tmp <= 0.0){ return 0 }
    if(tmp >= 255.0){ return 255 }
    return UInt8(tmp)
}
/**
*  @brief 内存位图
*  @note 设备无关资源
*/
public open class MemBitmap <: ImageInner{
    private static let callBackArr:HashMap<UInt64,(color:Box<Color>) -> Unit> = HashMap()
    private static let cacheIdx:ArrayList<UInt64> = ArrayList()
    private static func addElement(e:(color:Box<Color>) -> Unit){
        if(cacheIdx.size == 0){
            let idx = UInt64(MemBitmap.callBackArr.size)
            MemBitmap.callBackArr.add(idx,e)
            return idx
        }else{
            let idx = cacheIdx.remove(at:0)
            MemBitmap.callBackArr.add(idx,e)
            return idx
        }
    }
    private static func delElement(key:UInt64){
        MemBitmap.callBackArr.remove(key)
        cacheIdx.add(key)
    }
    /**
    *  @brief 创建空内存位图实例
    */
    public init(){
        super(unsafe{
            rApiMemBmpClassCreate()
        },SfcSubObjType.MemBitmap)
    }
    /**
    *  @brief 从文件加载位图
    *  @param uri   文件路径
    */
    public init(uri:String){
        super(CPointer<Unit>(),SfcSubObjType.MemBitmap)
        objPtr = unsafe{ rApiMemBmpClassCreate() }
        let uriPtr:LPWSTR = unsafe{ ruStrToWStr(uri) }
        unsafe{ rApiMemBmpClassLoadFromFile(objPtr,uriPtr) }
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
    }
    /**
    *  @brief 根据尺寸创建内存位图
    *  @param width         宽度
    *  @param height        高度
    */
    public init(width:UInt32, height:UInt32){
        super(CPointer<Unit>(),SfcSubObjType.MemBitmap)
        objPtr = unsafe{ rApiMemBmpClassCreate() }
        unsafe{ rApiMemBmpClassCreateBitmap(objPtr,width,height) }
    }
    /**
    *  @brief 从文件加载位图
    *  @param uri   文件路径
    *  @return 是否加载成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func loadFromFile (uri:String):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let uriPtr:LPWSTR = unsafe{ ruStrToWStr(uri) }
        let tmp:Bool = unsafe{ rApiMemBmpClassLoadFromFile(objPtr,uriPtr) }
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
        return tmp;
    }
    /**
    *  @brief 从屏幕截取图像作为位图
    *  @return 是否加载成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func loadFromScreen ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassLoadFromScreen(objPtr) }
    }
    /**
    *  @brief 根据尺寸创建内存位图
    *  @param width         宽度
    *  @param height        高度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func createBitmap (width:UInt32, height:UInt32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassCreateBitmap(objPtr,width,height) }
    }
    /**
    *  @brief 将内存位图保存到文件中
    *  @return 是否加载成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func saveToFile (uri:String, format:ImgFormat):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ ruStrToWStr(uri) }
        let tmp:Bool = unsafe{ rApiMemBmpClassSaveToFile(objPtr, str, ImgFormat.e2Num(format)) }
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    /**
    *  @brief 根据指定模式遍历像素
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param lockMod       访问模式
    *  @param callback      像素色彩回调函数
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func traversePixels(x:UInt32, y:UInt32, width:UInt32 , height:UInt32,lockMod:ImgLock,callback:(color:Box<Color>) -> Unit):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let thisIdx:UInt64 = MemBitmap.addElement(callback)
        
        let retv = unsafe{ rApiMemBmpClassTraversePixels (
            objPtr,
            x, y, width, height, 
            {r:CPointer<UInt8>,g:CPointer<UInt8>,b:CPointer<UInt8>,a:CPointer<UInt8>,other:UInt64=>
                var colorTmp = Color(
                    Float32(unsafe{ r.read() } / 255),
                    Float32(unsafe{ g.read() } / 255),
                    Float32(unsafe{ b.read() } / 255),
                    Float32(unsafe{ a.read() } / 255)
                )
                if(let Some(fun) <- MemBitmap.callBackArr.get(other)){
                    let boxTmp = Box<Color>(colorTmp)
                    fun(boxTmp)
                    colorTmp = boxTmp.value
                    unsafe{ 
                        r.write( colorChannelToByte(colorTmp.r) ) 
                        g.write( colorChannelToByte(colorTmp.g) )
                        b.write( colorChannelToByte(colorTmp.b) )
                        a.write( colorChannelToByte(colorTmp.a) )
                    }
                }
            },
            ImgLock.e2Num(lockMod),
            thisIdx
        ) }

        MemBitmap.delElement(thisIdx)

        return retv
    }
    /**
    *  @brief 根据指定模式遍历像素
    *  @param rect          矩形
    *  @param lockMod       访问模式
    *  @param callback      像素色彩回调函数
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func traversePixels(rect:Rect,lockMod:ImgLock,callback:(color:Box<Color>) -> Unit):Bool{
        return traversePixels(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),lockMod,callback)
    }
    /**
    *  @brief 根据指定模式遍历像素
    *  @param rect          浮点矩形
    *  @param lockMod       访问模式
    *  @param callback      像素色彩回调函数
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func traversePixels(rect:FRect,lockMod:ImgLock,callback:(color:Box<Color>) -> Unit):Bool{
        return traversePixels(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),lockMod,callback)
    }

    public func getWidth ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassGetWidth(objPtr) }
    }
    public func getHeight ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassGetHeight(objPtr) }
    }
    public func getDpiX ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassGetDpiX(objPtr) }
    }
    public func getDpiY ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassGetDpiY(objPtr) }
    }
    /**
    *  @brief 锁定内存区域
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param lockMod       访问模式
    *  @param cbuffer       返回数据缓冲区指针
    *  @param stride        返回扫描线的字节宽度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。
    */
    public func lock (x:UInt32, y:UInt32, width:UInt32 , height:UInt32,lockMod:ImgLock,cbuffer:Box<CPointer<UInt8>>,stride:Box<UINT>):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        var tmpCbuffer = cbuffer.value;
        var tmpStride = stride.value;
        let retv = unsafe{ rApiMemBmpClassLock(
            objPtr,
            x, y, width, height, 
            ImgLock.e2Num(lockMod),
            inout tmpCbuffer,
            inout tmpStride
        ) }
        cbuffer.value = tmpCbuffer
        stride.value = tmpStride
        return retv;

    }
    /**
    *  @brief 锁定内存区域
    *  @param rect          矩形
    *  @param lockMod       访问模式
    *  @param cbuffer       返回数据缓冲区指针
    *  @param stride        返回扫描线的字节宽度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。
    */
    public func lock (rect:Rect,lockMod:ImgLock,cbuffer:Box<CPointer<UInt8>>,stride:Box<UINT>):Bool{
        return lock(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),lockMod,cbuffer,stride)
    }
    /**
    *  @brief 锁定内存区域
    *  @param rect          浮点矩形
    *  @param lockMod       访问模式
    *  @param cbuffer       返回数据缓冲区指针
    *  @param stride        返回扫描线的字节宽度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。
    */
    public func lock (rect:FRect,lockMod:ImgLock,cbuffer:Box<CPointer<UInt8>>,stride:Box<UINT>):Bool{
        return lock(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),lockMod,cbuffer,stride)
    }
    /**
    *  @brief 锁定整张图片的内存区域
    *  @param lockMod       访问模式
    *  @param cbuffer       返回数据缓冲区指针
    *  @param stride        返回扫描线的字节宽度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。
    */
    public func lock (lockMod:ImgLock,cbuffer:Box<CPointer<UInt8>>,stride:Box<UINT>):Bool{
        return lock( getRect(),lockMod,cbuffer,stride )
    }
    /**
    *  @brief 解锁内存区域
    *  @exception 若请求时底层对象未创建，则抛出异常；
    *  @attention 此函数应该与 lock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。
    */
    public func unlock ():Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMemBmpClassUnlock(objPtr) }
    }
}