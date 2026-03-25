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
protected package rgf.protected.auto
import std.sync.AtomicInt64
import std.collection.concurrent.ConcurrentLinkedQueue

/**
* @brief 自动化相等判断接口（安全的自动化机制）
* @note 此接口会让类实例具备判断相等和不等的能力，需要在类释放时调用 recycleCode()
* @example IAutoEqSafe使用示例
private var _hashCodeVal:Int64 = Int64.Min
public mut prop hashCodeVal:Int64{
    get(){_hashCodeVal} set(v){_hashCodeVal=v}
}
private static var _hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>) = (AtomicInt64(Int64.Min),ConcurrentLinkedQueue<Int64>())
public static prop hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>){
    get(){_hashCodeMgr}
}
*/
public interface IAutoEqSafe<T> <: Hashable & Equatable<T> where T <: Hashable {
    /**
    *  @brief 本类唯一码（初始值应为Int64.Min）
    */
    mut prop hashCodeVal:Int64
    /**
    *  @brief 全局静态依赖
    */
    static prop hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>)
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
    @OverflowThrowing
    func hashCode(): Int64{ 
        if(hashCodeVal == Int64.Min){
            if(let Some(v) <- hashCodeMgr[1].remove()){
                hashCodeVal = v
            }else{
                hashCodeVal = hashCodeMgr[0].fetchAdd(1) + 1
            }
            hashCodeVal
        }else{
            hashCodeVal
        }
    }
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

/**
* @brief 自动化相等判断接口（速度优先，理论层面不绝对安全）
* @note 此接口会让类实例具备判断相等和不等的能力
* @example IAutoEqSafe使用示例
private var _hashCodeVal:Int64 = Int64.Min
public mut prop hashCodeVal:Int64{
    get(){_hashCodeVal} set(v){_hashCodeVal=v}
}
private static var _globalCode:Int64 = AtomicInt64(Int64.Min)
public static prop globalCode:AtomicInt64{
    get(){_globalCode}
}
*/
public interface IAutoEqFast<T> <: Hashable & Equatable<T> where T <: Hashable {
    /**
    *  @brief 本类唯一码（初始值应为Int64.Min）
    */
    mut prop hashCodeVal:Int64
    /**
    *  @brief 全局静态依赖
    */
    static prop globalCode:AtomicInt64
    /**
    *  @brief 唯一哈希值
    *  @return 唯一值
    *  @exception 若请求时窗口未创建，则抛出异常
    */
    @OverflowThrowing
    func hashCode(): Int64{
        if(hashCodeVal == Int64.Min){
            hashCodeVal = globalCode.fetchAdd(1) + 1
            hashCodeVal
        }else{
            hashCodeVal
        }
    }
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