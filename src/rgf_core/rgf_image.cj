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

internal abstract class ImageInner <: SfcSubObjBase{
    internal init(oType:SfcSubObjType){
        super(CPointer<Unit>(),oType)
    }
    internal init(oPtr:CPointer<Unit>,oType:SfcSubObjType){
        super(oPtr,oType)
    }

    internal func getRectInner():RECT{
        return RECT(
            0,0,
            Int32(getWidth()),Int32(getHeight())
        )
    }
    /**
    *  @brief 获取图像矩形
    *  @return 矩形
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getRect():Rect{
        return Rect.toClass(getRectInner())
    }
    /**
    *  @brief 获取图像尺寸
    *  @return 尺寸
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getSize():Size{
        return Size(Int32(getWidth()),Int32(getHeight()))
    }

    /**
    *  @brief 获取图像宽度
    *  @return 宽度
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public open func getWidth ():Float32
    /**
    *  @brief 获取图像高度
    *  @return 高度
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public open func getHeight ():Float32
    /**
    *  @brief 获取图像横向DPI
    *  @return DPI
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public open func getDpiX ():Float32
    /**
    *  @brief 获取图像纵向DPI
    *  @return DPI
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public open func getDpiY ():Float32
}
/**
*  @brief 图像父类
*  @note 设备相关资源
*/
public abstract class Image <: ImageInner {
    @When[debug]/* 创建者 */
    internal var creatorHash:Int64 = 0;
    internal init(oType:SfcSubObjType){
        super(CPointer<Unit>(),oType)
    }
    internal init(oPtr:CPointer<Unit>,oType:SfcSubObjType){
        super(oPtr,oType)
    }
}