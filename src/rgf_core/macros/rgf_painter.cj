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

let MACRO_PARAM_SKIP:String = "SKIP"

let CODE_SKIP:String = "skip"

// 本函数生成基础版本的 begin-end
func painterBase(input: Tokens): Tokens {
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Func 声明节点
    if(let Some(funcDecl) <- (decl as FuncDecl)){
        // 前置条件判断
        // 1.返回类型为 Unit
        let retTks = funcDecl.declType.toTokens()
        var retType:String;
        if(retTks.size == 0){
            diagReport(DiagReportLevel.ERROR, retTks, "[RGF]>> Invalid return type declaration",   "Return type is not \"Unit\" or not declared")
            return input
        }else{
            retType = retTks[0].value
        }
        let oldCode = ArrayList<Node>()
        var retCode:?Node = None
        if(retType != "Unit"){
            let last = funcDecl.block.nodes.size - 1
            if(funcDecl.block.nodes[last] is ReturnExpr){
                // 向其中增加 begin-end
                // 首先将节点都备份，并且清空原始节点
                for(i in 0..last){
                    oldCode.append(funcDecl.block.nodes[i])
                }
                retCode = funcDecl.block.nodes[last]
                funcDecl.block.nodes.clear()
            }else{
                diagReport(DiagReportLevel.ERROR, retTks, "[RGF]>> Invalid return type declaration",   "Return type is not \"Unit\" and the last expression in block is not \"ReturnExpr\"")
                return input
            }
        }else{
            // 向其中增加 begin-end
            // 首先将节点都备份，并且清空原始节点
            for(e in funcDecl.block.nodes){
                oldCode.append(e)
            }
            funcDecl.block.nodes.clear()
        }
        // 开始补齐 begin-end
        // 将默认结构加入到节点内部
        funcDecl.block.nodes.append(parseExpr(cangjieLex(
#"if(rgfRenderer.beginDraw()){
    rgfRenderer.endDraw()
}"#
        )))
        // 将默认的 {} 内代码替换回新增节点内部
        if(let Some(ifExpr) <- (funcDecl.block.nodes[0] as IfExpr)){
            oldCode.reverse()// 反转顺序
            for(e in oldCode){
                // 前向插入
                ifExpr.ifBlock.nodes.prepend(e)
            }
            if(let Some(ret) <- retCode){
                funcDecl.block.nodes.append(ret)
            }
        }
        return funcDecl.toTokens()
    }
    return input
}
// 本函数生成可跳过的 begin-end
func painterSkip(input: Tokens): Tokens {
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Func 声明节点
    if(let Some(funcDecl) <- (decl as FuncDecl)){
        funcDecl.funcParams.append(FuncParam(quote($(CODE_SKIP)!:Bool = false)))
    }
    return input
}
/**
*  @brief 绘制者
*  本宏 @Painter 会自动为函数增加绘制所需的 begin-end
*  本宏要求函数必须为 Unit 返回类型或函数体内末尾包含返回语句
*/
public macro Painter(attr: Tokens,input: Tokens): Tokens {
    let param = attrToMap(attr)
    var skipLock = false
    // 获取参数判断
    if(param.contains(MACRO_PARAM_SKIP)){
        skipLock = param.get(MACRO_PARAM_SKIP).getOrThrow().value.toAsciiUpper() == "TRUE"
    }

        // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Func 声明节点
    if(let Some(funcDecl) <- (decl as FuncDecl)){
        // 前置条件判断
        // 1.返回类型为 Unit
        let retTks = funcDecl.declType.toTokens()
        var retType:String;
        if(retTks.size == 0){
            diagReport(DiagReportLevel.ERROR, retTks, "[RGF]>> Invalid return type declaration",   "Return type is not \"Unit\" or not declared")
            return input
        }else{
            retType = retTks[0].value
        }
        let oldCode = ArrayList<Node>()
        var retCode:?Node = None
        if(retType != "Unit"){
            let last = funcDecl.block.nodes.size - 1
            if(funcDecl.block.nodes[last] is ReturnExpr){
                // 向其中增加 begin-end
                // 首先将节点都备份，并且清空原始节点
                for(i in 0..last){
                    oldCode.append(funcDecl.block.nodes[i])
                }
                retCode = funcDecl.block.nodes[last]
                funcDecl.block.nodes.clear()
            }else{
                diagReport(DiagReportLevel.ERROR, retTks, "[RGF]>> Invalid return type declaration",   "Return type is not \"Unit\" and the last expression in block is not \"ReturnExpr\"")
                return input
            }
        }else{
            // 向其中增加 begin-end
            // 首先将节点都备份，并且清空原始节点
            for(e in funcDecl.block.nodes){
                oldCode.append(e)
            }
            funcDecl.block.nodes.clear()
        }
        // 开始补齐 begin-end
        // 将默认结构加入到节点内部
        if(skipLock){
            // 添加跳过参数
            funcDecl.funcParams.append(FuncParam(cangjieLex("${CODE_SKIP}!:Bool = false")))
            funcDecl.block.nodes.append(parseExpr(cangjieLex("""
if(${CODE_SKIP} || rgfRenderer.beginDraw()){
    if(!${CODE_SKIP}){
        rgfRenderer.endDraw()
    }
}
            """)))
        }else{
            funcDecl.block.nodes.append(parseExpr(quote(
if(rgfRenderer.beginDraw()){
    rgfRenderer.endDraw()
}
            )))
        }

        // 将默认的 {} 内代码替换回新增节点内部
        if(let Some(ifExpr) <- (funcDecl.block.nodes[0] as IfExpr)){
            oldCode.reverse()// 反转顺序
            for(e in oldCode){
                // 前向插入
                ifExpr.ifBlock.nodes.prepend(e)
            }
            if(let Some(ret) <- retCode){
                funcDecl.block.nodes.append(ret)
            }
        }
        return funcDecl.toTokens()
    }
    return input
}