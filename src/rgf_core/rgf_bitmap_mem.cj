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

public open class MemBitmap <: RgfSfcSubObjBase{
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
}