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
macro package rgf.rgf_core.macros
import std.ast.*

let FLAG_SKIP:String = "skip"

let FUNC_NAME_SKIP:String = "skip"
let FUNC_NAME_LIFECYCLE:String = "lifeCycle"

public macro lifeCycle(input: Tokens): Tokens {
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Class 声明节点
    if(let Some(classDecl) <- (decl as ClassDecl)){
        // 待释放的设备相关资源
        let resDependent: ArrayList<String> = ArrayList<String>()
        // 待释放的设备无关资源
        let resIndependent: ArrayList<String> = ArrayList<String>()
        // 获取所有资源
        traverseRes(classDecl.body.decls,{varDecl:VarDecl,typeName:String,resTp:ResType=>
            match(resTp){
                case ResType.Dependent => {=>
                    resDependent.append(varDecl.identifier.value)
                }
                case ResType.Independent => {=>
                    resIndependent.append(varDecl.identifier.value)
                }
            }()
        })
        // 获取需要跳过的内层宏
        let skipMsg = getChildMessages(FUNC_NAME_SKIP)
        for (m in skipMsg) {
            let identName = m.getString(FLAG_SKIP)
            resIndependent.removeIf({e:String=> return e == identName })
        }
        // 开始实现自动释放
        let registerFuncs:ArrayList<RegisterFunc> = ArrayList<RegisterFunc>()
        if(resDependent.size > 0){
            // 向销毁设备相关资源函数内添加释放代码
            registerFuncs.append(RegisterFunc(
                "destroyDeviceResources",
                quote(public func destroyDeviceResources():Bool{ return true; }),
                {block:Block=>
                    for(e in resDependent){
                        block.nodes.prepend(parseExpr(
                            quote($(Token(TokenKind.IDENTIFIER,e)).release()$(Token(TokenKind.NL)))
                        ))
                    }
                }
            ))
        }
        if(resIndependent.size > 0){
            // 向销毁函数内添加释放设备无关资源代码
            registerFuncs.append(RegisterFunc(
                "beforeDestroy",
                quote(public func beforeDestroy():Unit{}),
                {block:Block=>
                    for(e in resIndependent){
                        block.nodes.prepend(parseExpr(
                            quote($(Token(TokenKind.IDENTIFIER,e)).release()$(Token(TokenKind.NL)))
                        ))
                    }
                }
            ))
        }

        ensureExistFunc(classDecl.body.decls,registerFuncs)
        return classDecl.toTokens()
    }else{
        diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect node declaration",   "Should be a class declaration")
        return Tokens()
    }
    return input
}

public macro skip(input: Tokens): Tokens {
    // 确保当前节点在外层宏中
    assertParentContext(FUNC_NAME_LIFECYCLE)
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 VarDecl 声明节点
    if(let Some(varDecl) <- (decl as VarDecl)){
        // 为变量则获取类型名
        var typeIdentifier = getTypeNameFromVarDecl(varDecl)
        if(typeIdentifier != "" && isDeviceIndependentResources(typeIdentifier)){
            // 通知外层宏跳过自动 release() 此对象
            setItem(FLAG_SKIP, varDecl.identifier.value)
        }else{
            diagReport(DiagReportLevel.ERROR, input, "[RGF]>> '@Skip' can only skip device independent resources",   "Incorrect type")
        }
        return varDecl.toTokens()
    }else{
        diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect node declaration",   "Should be a var declaration")
        return Tokens()
    }
}