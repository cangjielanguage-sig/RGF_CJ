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
        let registerFuncs:ArrayList<RegisterFunc> = ArrayList<RegisterFunc>()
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
        registerFuncs.append(RegisterFunc(
            "destroyed",
            quote(public func destroyed():Unit{}),
            {block:Block=>
                for(e in resIndependent){
                    block.nodes.prepend(parseExpr(
                        quote($(Token(TokenKind.IDENTIFIER,e)).release()$(Token(TokenKind.NL)))
                    ))
                }
            }
        ))

        ensureExistFunc(classDecl.body.decls,registerFuncs)
        return classDecl.toTokens()
    }else{
        diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect node declaration",   "Should be a class declaration")
        return Tokens()
    }
    return input
}

/*
@deprecated
public macro dest(input: Tokens): Tokens {
    // 确保当前节点在外层宏中
    assertParentContext("lifeCycle")
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Class 声明节点
    if(let Some(varDecl) <- (decl as VarDecl)){
        // TODO 判断类型
        // 判断是否存在赋值语句
        var haveAssign = true
        if(varDecl.assign.kind != TokenKind.ASSIGN){
            // 不存在赋值语句则自动补齐
            varDecl.assign = Token(TokenKind.ASSIGN)
            varDecl.expr = CallExpr(quote($(varDecl.declType)()))
        }
        // 通知外层宏自动 release() 此对象
        setItem("release", varDecl.identifier.value)
        return varDecl.toTokens()
    }else{
        diagReport(DiagReportLevel.ERROR, input[0..1], "[RGF]>> Incorrect node declaration",   "Should be a var declaration")
        return Tokens()
    }
}
*/