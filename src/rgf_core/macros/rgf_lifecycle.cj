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
import std.collection.{ ArrayList }
import rgf.protected_utils.*

const FLAG_SKIP:String = "Skip"

const FUNC_NAME_SKIP:String = "Skip"
const FUNC_NAME_LIFECYCLE:String = "LifeCycle"

/**
*  @brief 生命周期
*  本宏 @LifeCycle 会自动管理类内的设备相关资源生命周期，自动释放类内成员
*/
public macro LifeCycle(input: Tokens): Tokens {
    try {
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
                        resDependent.add(varDecl.identifier.value)
                    }()
                    case ResType.Independent => {=>
                        resIndependent.add(varDecl.identifier.value)
                    }()
                }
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
                registerFuncs.add(RegisterFunc(
                    "destroyDeviceResources",
                    quote(public func destroyDeviceResources():Bool{ return true; }),
                    {block:Block=>
                        for(e in resDependent){
                            block.nodes.add(parseExpr(
                                quote($(Token(TokenKind.IDENTIFIER,e)).release()$(Token(TokenKind.NL)))
                            ),at:0)
                        }
                    }
                ))
            }
            if(resIndependent.size > 0){
                // 向销毁函数内添加释放设备无关资源代码
                registerFuncs.add(RegisterFunc(
                    "beforeDestroy",
                    quote(public func beforeDestroy():Unit{}),
                    {block:Block=>
                        for(e in resIndependent){
                            block.nodes.add(parseExpr(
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
    }catch(e:Exception){
        return input
    }
    return input
}

/**
*  @brief 跳过
*  本宏 @Skip 会将标记的设备无关资源从自动释放中剔除，使得生命周期自动管理跳过释放指定的资源
*/
public macro Skip(input: Tokens): Tokens {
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

/**
*  @brief 替换 - 色彩字面量
*  本宏 @Abbr 会将关联的内容中 "#FFF" "#FFFF" "#FFFFFF" "#FFFFFFFF" 替换为 Color 对象
*/
public macro Abbr(input: Tokens): Tokens {
    let tmp = Tokens()
    for(e in input){
        if(e.kind == TokenKind.STRING_LITERAL){
            var strLen = e.value.size
            if(strLen > 0 && e.value.startsWith("#")){
                let tmpStr = e.value[1..strLen]
                strLen--
                var r:Option<Float32> = Option<Float32>.None
                var g:Option<Float32> = Option<Float32>.None
                var b:Option<Float32> = Option<Float32>.None
                var a:Option<Float32> = Option<Float32>.None
                if(strLen == 3){
                    //#FFF
                    r = if(let Some(val) <- parse16(tmpStr[0..1])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    g = if(let Some(val) <- parse16(tmpStr[1..2])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    b = if(let Some(val) <- parse16(tmpStr[2..3])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    a = 1.0
                }else if(strLen == 4){
                    //#FFFF
                    r = if(let Some(val) <- parse16(tmpStr[0..1])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    g = if(let Some(val) <- parse16(tmpStr[1..2])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    b = if(let Some(val) <- parse16(tmpStr[2..3])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                    a = if(let Some(val) <- parse16(tmpStr[3..4])){ Float32(val) / 15.0 }else{ Option<Float32>.None }
                }else if(strLen == 6){
                    //#FFFFFF
                    r = if(let Some(val) <- parse16(tmpStr[0..2])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    g = if(let Some(val) <- parse16(tmpStr[2..4])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    b = if(let Some(val) <- parse16(tmpStr[4..6])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    a = 1.0
                }else if(strLen == 8){
                    //#FFFFFFFF
                    r = if(let Some(val) <- parse16(tmpStr[0..2])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    g = if(let Some(val) <- parse16(tmpStr[2..4])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    b = if(let Some(val) <- parse16(tmpStr[4..6])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                    a = if(let Some(val) <- parse16(tmpStr[6..8])){ Float32(val) / 255.0 }else{ Option<Float32>.None }
                }else{
                    tmp.append(e)
                    continue
                }
                if(r.isSome() && g.isSome() && b.isSome() && a.isSome()){
                    tmp.append(quote(
                    Color(
                        $(Token(TokenKind.FLOAT_LITERAL,r.getOrThrow().toString() + "f32")),
                        $(Token(TokenKind.FLOAT_LITERAL,g.getOrThrow().toString() + "f32")),
                        $(Token(TokenKind.FLOAT_LITERAL,b.getOrThrow().toString() + "f32")),
                        $(Token(TokenKind.FLOAT_LITERAL,a.getOrThrow().toString() + "f32"))
                    )
                    ))
                    continue
                }else{
                    tmp.append(e)
                    continue
                }
            }else{
                tmp.append(e)
                continue
            }
        }else{
            tmp.append(e)
            continue
        }
    }
    return tmp
}