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
/**
*  @brief 纯色画刷
*  @note 设备相关资源
*/
public open class SolidColorBrush <: Brush{
    /**
    *  @brief 创建空纯色画刷实例
    */
    public init(){
        super(CPointer<Unit>())
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr)
    }
    /**
    *  @brief 转文本
    *  @return 格式化文本对象
    *  本方法将内部内容转换为格式化字符串
    */
    public override open func toString():String{
        // 未被单独列举释放的子类需要覆盖 toString 以满足类型输出
        let builder:StringBuilder = StringBuilder();
        builder.append("\"OBJ\":{\"ptr\":");
        builder.append(objPtr.toUIntNative());
        builder.append(",\"type\":\"SolidColorBrush\"}");
        return builder.toString()
    }

    /**
    *  @brief 获取画刷颜色
    *  @return 颜色
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getColor ():Color{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSolidBrhClassGetColor(objPtr) }.toClass()
    }
    /**
    *  @brief 设置画刷颜色
    *  @param r 0.0~1.0 红色
    *  @param g 0.0~1.0 绿色
    *  @param b 0.0~1.0 蓝色
    *  @param a 0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setColor (r:Float32 , g:Float32, b:Float32, a:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSolidBrhClassSetColor(objPtr,r,g,b,a) }
    }
    /**
    *  @brief 设置画刷颜色
    *  @param color 颜色值
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setColor (color:Color):Bool{
        setColor(color.r,color.g,color.b,color.a);
    }
}