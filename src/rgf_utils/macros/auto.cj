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
macro package rgf.rgf_utils.macros
import std.ast.*
import rgf.protected_utils.*

const MACRO_PARAM_MOD:String = "MOD"
const MACRO_PARAM_MOD_FAST:String = "FAST"
const MACRO_PARAM_MOD_SAFE:String = "SAFE"
/**
*  本宏 @AutoEq[] 会自动为类实现 Hashable & Equatable<T> 接口
*  @brief 为类自动实现 Hashable & Equatable<T> 接口
*  @param mod 可以取值：fast（快速模式，默认）、safe（安全模式）
*  @attention 当前宏依赖于 std.sync.AtomicInt64、std.collection.concurrent.ConcurrentLinkedQueue、rgf.rgf_utils.IAutoEqSafe、rgf.rgf_utils.IAutoEqFast，请确保引入
*/
public macro AutoEq(attr: Tokens,input: Tokens): Tokens {
    try {
        // 获取一个 Decl 声明节点
        let decl = parseDecl(input)
        // 确保获取到的是 Class 声明节点
        if(let Some(classDecl) <- (decl as ClassDecl)){
            var mod = true// 默认为 true:快速模式, false:安全模式

            // 如果类已经带有相关接口，则可以省略参数
            if(ensureExistRefType(classDecl.superTypes,"IAutoEqFast")){
                true
            }else if(ensureExistRefType(classDecl.superTypes,"IAutoEqSafe")){
                false
            }else{
                // 否则，获取参数判断模式
                let param = attrToMap(attr)
                if(param.contains(MACRO_PARAM_MOD)){
                    match(param.get(MACRO_PARAM_MOD).getOrThrow().value.toAsciiUpper()){
                        case "FAST" /*MACRO_PARAM_MOD_FAST*/ => 
                            mod = true
                            classDecl.superTypes.add(RefType(quote(IAutoEqFast<$(classDecl.identifier)>)))
                        case "SAFE" /*MACRO_PARAM_MOD_SAFE*/ => 
                            mod = false
                            classDecl.superTypes.add(RefType(quote(IAutoEqSafe<$(classDecl.identifier)>)))
                        case _ => diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect parameters",   "Mod only supports \"fast\" and \"safe\" modes")
                    }
                }else{
                    diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Missing parameter",   "Missing parameter \"mod\"")
                }
            }
            
            if(mod){
                // 快速模式
                classDecl.body.decls.add(VarDecl(quote(private var _hashCodeVal:Int64 = Int64.Min)))
                classDecl.body.decls.add(VarDecl(quote(private static var _globalCode:AtomicInt64 = AtomicInt64(Int64.Min))))
                classDecl.body.decls.add(PropDecl(quote(public mut prop hashCodeVal:Int64{ get(){_hashCodeVal} set(v){_hashCodeVal=v} })))
                classDecl.body.decls.add(PropDecl(quote(public static prop globalCode:AtomicInt64{ get(){_globalCode} })))
                
            }else{
                // 安全模式
                classDecl.body.decls.add(VarDecl(quote(private var _hashCodeVal:Int64 = Int64.Min)))
                classDecl.body.decls.add(VarDecl(quote(private static var _hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>) = (AtomicInt64(Int64.Min),ConcurrentLinkedQueue<Int64>()))))
                classDecl.body.decls.add(PropDecl(quote(public mut prop hashCodeVal:Int64{ get(){_hashCodeVal} set(v){_hashCodeVal=v} })))
                classDecl.body.decls.add(PropDecl(quote(public static prop hashCodeMgr:(AtomicInt64,ConcurrentLinkedQueue<Int64>){ get(){_hashCodeMgr} })))
                
            }
            return classDecl.toTokens()
        }else{
            diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect node declaration",   "Should be a class declaration")
            return Tokens()
        }
    }catch(e:Exception){
        return input
    }
    return input
}