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
import std.collection.ArrayList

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

/**
* @brief 自动化相等判断接口
* @note 此接口会让类实例具备判断相等和不等的能力
* @example
private var _hashCodeVal:Int64 = 0
public mut prop hashCodeVal:Int64{
    get(){_hashCodeVal} set(v){_hashCodeVal=v}
}
private static var _hashCodeMgr:(Int64,ArrayList<Int64>) = (Int64.Min,ArrayList<Int64>())
public static mut prop hashCodeMgr:(Int64,ArrayList<Int64>){
    get(){_hashCodeMgr} set(v){_hashCodeMgr=v}
}
*/
public interface IAutoEquatable<T> <: Hashable & Equatable<T> where T <: Hashable {
    /**
    *  @brief 本类唯一码
    */
    mut prop hashCodeVal:Int64
    /**
    *  @brief 全局静态依赖
    */
    static mut prop hashCodeMgr:(Int64,ArrayList<Int64>)

    /**
    *  @brief 为当前实例分配唯一码（每个实例只执行一次）
    */
    func allocateCode():Unit{
        if(hashCodeMgr[1].size == 0){
            hashCodeVal = hashCodeMgr[0] + 1
            hashCodeMgr = (hashCodeMgr[0] + 1,hashCodeMgr[1])
        }else{
            hashCodeVal = hashCodeMgr[1][0]
            hashCodeMgr[1].remove(at:0)
        }
    }
    /**
    *  @brief 回收唯一码（每个实例只执行一次）
    */
    func recycleCode():Unit{
        hashCodeMgr[1].add(hashCodeVal)
    }
    /**
    *  @brief 唯一哈希值
    *  @return 唯一值
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    func hashCode(): Int64{ hashCodeVal }
    /**
    *  @brief 窗口类相等判断
    *  @return 是否相同
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    operator func ==(rhs: T): Bool{
        return hashCode() == rhs.hashCode()
    }
    /**
    *  @brief 窗口类不相等判断
    *  @return 是否不同
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    operator func !=(rhs: T): Bool{
        return hashCode() != rhs.hashCode()
    }
}