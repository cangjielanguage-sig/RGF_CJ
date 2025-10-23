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
/**
* @file 本文件存储于宏强相关的辅助方法
*/
protected package rgf.protected_utils
import std.ast.*

/**
* @biref 遍历所有声明节点，并找到目标类型声明进行处理
* @param decls 源
* @param callback 回调
*/
protected func traverseDecl<T>(decls:Array<Decl>,callback:(funDecl:T)->Unit):Unit{
    for (decl in decls) {
        if(let Some(funcDecl) <- (decl as T)){
            callback(funcDecl)
        }
    }
}

/**
* @biref 判断源节点中是否包含目标名称的声明，存在就执行处理函数，不存在就根据参数新增并处理
* @param src 源
* @param identifier 名称
* @param process 处理回调
* @param def 缺失默认新增值
* @return 是否成功处理声明
*/
protected func ensureExistDecl<Ts,Td>(src:ArrayList<Ts>,identifier:String,process!:?(Td)->Unit = None,def!:Option<Td> = Option<Td>.None):Bool where Ts <: Decl, Td <: Decl{
    for (e in src) {
        if(let Some(eTmp) <- (e as Td)){
            if(eTmp.identifier.value == identifier){
                if(let Some(callback) <- process){ callback(eTmp) }
                return true
            }
        }
    }
    if(let Some(defVal) <- def && let Some(eTmp) <- (defVal as Ts)){
        let tmp = defVal
        if(let Some(callback) <- process){ callback(tmp) }
        src.add(eTmp)
        return true
    }else{
        return false
    }
}
/**
* @biref 判断源节点中是否包含目标名称的RefType，存在就执行处理函数，不存在就根据参数新增并处理
* @param src 源
* @param identifier 名称
* @param process 处理回调
* @param def 缺失默认新增值
* @return 是否成功处理声明
*/
protected func ensureExistRefType<T>(src:ArrayList<T>,identifier:String,process!:?(RefType)->Unit = None,def!:Option<RefType> = Option<RefType>.None):Bool{
    for (e in src) {
        if(let Some(eTmp) <- (e as RefType)){
            if(eTmp.identifier.value == identifier){
                if(let Some(callback) <- process){ callback(eTmp) }
                return true
            }
        }
    }
    if(let Some(defVal) <- def && let Some(eTmp) <- (defVal as T)){
        let tmp = defVal
        if(let Some(callback) <- process){ callback(tmp) }
        src.add(eTmp)
        return true
    }else{
        return false
    }
}