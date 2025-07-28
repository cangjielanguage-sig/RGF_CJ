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
*  @brief 线性渐变画刷
*  @note 设备相关资源
*/
public open class LinearGradientBrush <: Brush{
    /**
    *  @brief 创建空线性渐变实例
    */
    public init(){
        super(CPointer<Unit>())
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,)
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
        builder.append(",\"type\":\"LinearGradientBrush\"}");
        return builder.toString()
    }
    /**
    *  @brief 是否启用伽马校正
    *  @return 是否启用
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getGammaCorrection ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLinGdtBrhClassGetGammaCorrection(objPtr) }
    }
    /**
    *  @brief 获取矩形
    *  @return 矩形
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getRectangle ():FRect{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLinGdtBrhClassGetRectangle(objPtr) }.toClass()
    }
}