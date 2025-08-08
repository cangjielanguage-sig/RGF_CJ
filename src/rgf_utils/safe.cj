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
package rgf.rgf_utils
import rgf.rgf_core.IObjLink

/**
* @brief 安全接管泛型类
* @note 使用此泛型包裹携带 IObjLink 接口的对象，则包裹对象会被GC接管（要求传入对象无其它引用）
*/
public class Safe<T> where T <: IObjLink{
    /** @brief 获取被安全接管的对象实例 */
    public let value:T
    /**
    * @brief 初始化接管类
    */
    public init(obj:T){
        this.value = obj
    }
    ~init() {
        this.value.release()
    }
}