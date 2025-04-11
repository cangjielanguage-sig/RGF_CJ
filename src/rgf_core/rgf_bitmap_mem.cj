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

public open class MemBitmap <: RgfSfcSubObjBase{
    private static let callBackArr:HashMap<UInt64,(color:Box<RgfFColor>) -> Unit> = HashMap()
    private static let cacheIdx:ArrayList<UInt64> = ArrayList()
    private static func addElement(e:(color:Box<RgfFColor>) -> Unit){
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
    public init(){
        super(unsafe{
            rApiMemBmpClassCreate()
        },RgfSfcSubObjType.MemBitmap)
    }

    /**
    *  @brief 从文件加载位图
    *  @param uri   文件路径
    */
    public init(uri:String){
        super(CPointer<Unit>(),RgfSfcSubObjType.MemBitmap)
        objPtr = unsafe{ rApiMemBmpClassCreate() }
        let uriPtr:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        unsafe{ rApiMemBmpClassLoadFromFile(objPtr,uriPtr) }
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
    }
    /**
    *  @brief 从文件加载位图
    *  @param uri   文件路径
    *  @return 是否加载成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func loadFromFile (uri:String):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let uriPtr:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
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
    *  @brief 将内存位图保存到文件中
    *  @return 是否加载成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func saveToFile (uri:String, format:RgfImgFormat):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        let tmp:Bool = unsafe{ rApiMemBmpClassSaveToFile(objPtr, str, RgfImgFormat.e2Num(format)) }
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
    public func traversePixels(x:UInt32, y:UInt32, width:UInt32 , height:UInt32,lockMod:RgfImgLockMod,callback:(color:Box<RgfFColor>) -> Unit):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let thisIdx:UInt64 = MemBitmap.addElement(callback)
        
        let retv = unsafe{ rApiMemBmpClassTraversePixels (
            objPtr,
            x, y, width, height, 
            {r:CPointer<UInt8>,g:CPointer<UInt8>,b:CPointer<UInt8>,a:CPointer<UInt8>,other:UInt64=>
                var colorTmp = RgfFColor(
                    Float32(unsafe{ r.read() } / 255),
                    Float32(unsafe{ g.read() } / 255),
                    Float32(unsafe{ b.read() } / 255),
                    Float32(unsafe{ a.read() } / 255)
                )
                if(let Some(fun) <- MemBitmap.callBackArr.get(other)){
                    let boxTmp = Box<RgfFColor>(colorTmp)
                    fun(boxTmp)
                    colorTmp = boxTmp.value
                    unsafe{ 
                        r.write( UInt8(min<Float32>(255.0,max<Float32>(0.0,colorTmp.r * 255.0))) ) 
                        g.write( UInt8(min<Float32>(255.0,max<Float32>(0.0,colorTmp.g * 255.0))) )
                        b.write( UInt8(min<Float32>(255.0,max<Float32>(0.0,colorTmp.b * 255.0))) )
                        a.write( UInt8(min<Float32>(255.0,max<Float32>(0.0,colorTmp.a * 255.0))) )
                    }
                }
            },
            RgfImgLockMod.e2Num(lockMod),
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
    public func traversePixels(rect:RgfRect,lockMod:RgfImgLockMod,callback:(color:Box<RgfFColor>) -> Unit):Bool{
        return traversePixels(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),callback,lockMod)
    }
    /**
    *  @brief 根据指定模式遍历像素
    *  @param rect          浮点矩形
    *  @param lockMod       访问模式
    *  @param callback      像素色彩回调函数
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func traversePixels(rect:RgfFRect,lockMod:RgfImgLockMod,callback:(color:Box<RgfFColor>) -> Unit):Bool{
        return traversePixels(UInt32(rect.left),UInt32(rect.top),UInt32(rect.right - rect.left),UInt32(rect.bottom - rect.top),callback,lockMod)
    }
}