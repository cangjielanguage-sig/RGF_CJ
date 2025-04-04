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
import std.collection.{ HashMap,ArrayList }

let MACRO_PARAM_SKIP:String = "SKIP"
let MACRO_PARAM_DRAWER:String = "DRAWER"

let CODE_SKIP:String = "skip"
let CODE_DRAWER:String = "drawer"

let DEFAULT_DRAW_FUNC = "onPaint"

let FLAG_PAINT:String = "Paint"
let FLAG_PAINT_NOPARAM:String = "Paint_NParam"
let FUNC_NAME_PAINT:String = "Paint"
let FUNC_NAME_PAINTER:String = "Painter"

/**
*  @brief 绘制方法
*  本宏 @Paint 会自动为函数增加绘制所需的 begin-end
*  当 Paint[skip=false] 时，本宏要求函数必须为 Unit 返回类型或函数体内末尾包含返回语句
*  当 Paint[skip=true] 时，本宏会向函数形参尾部追加 skip:Bool ，并且自动处理内部绘制代码
*  skip 默认为: true
*  当 Paint[drawer=true] 时，本宏会向函数形参尾部追加 drawer:IDrawContent，允许开发者传入不同的绘制者
*  指定了 drawer=true 的函数，会阻止 skip 的自动接管，开发者应根据调用链配置是否跳过上锁（默认不跳过）
*  drawer 默认为: false
*  onPaint 函数添加 @Paint 为可选状态
*/
public macro Paint(attr: Tokens,input: Tokens): Tokens {
    // 确保当前节点在外层宏中
    assertParentContext(FUNC_NAME_PAINTER)

    // 获取参数判断
    let param = attrToMap(attr)
    var skipLock = true// 默认为 true, 包含跳过参数
    var drawer = true// 默认为 false, 不包含渲染对象指定参数
    if(param.contains(MACRO_PARAM_SKIP)){
        skipLock = param.get(MACRO_PARAM_SKIP).getOrThrow().value.toAsciiUpper() == "TRUE"
    }
    if(param.contains(MACRO_PARAM_DRAWER)){
        drawer = param.get(MACRO_PARAM_DRAWER).getOrThrow().value.toAsciiUpper() == "TRUE"
    }

    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Func 声明节点
    if(let Some(funcDecl) <- (decl as FuncDecl)){
        // 确保不是 onPaint 
        if(funcDecl.identifier.value == DEFAULT_DRAW_FUNC){
            // 是则忽略处理
            return input
        }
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
                    oldCode.add(funcDecl.block.nodes[i])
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
                oldCode.add(e)
            }
            funcDecl.block.nodes.clear()
        }
        var strCode = ""
        // 开始补齐 begin-end
        // 将默认结构加入到节点内部
        if(skipLock){
            if(!funParamAddSkip(funcDecl)){ return input }
            strCode = """
if(${CODE_SKIP} || rgfRenderer.beginDraw()){
    if(!${CODE_SKIP}){
        rgfRenderer.endDraw()
    }
}
"""
        }else{
            strCode = """
if(rgfRenderer.beginDraw()){
    rgfRenderer.endDraw()
}
"""
        }
        // 开始增加相关 drawer 参数
        if(drawer){
            if(!funParamAddDrawer(funcDecl)){ return input }
            strCode = strCode.replace("rgfRenderer","drawer")
        }

        // 将代码置入
        funcDecl.block.nodes.add(parseExpr(cangjieLex(strCode)))
        // 将默认的 {} 内代码替换回新增节点内部
        if(let Some(ifExpr) <- (funcDecl.block.nodes[0] as IfExpr)){
            oldCode.reverse()// 反转顺序
            for(e in oldCode){
                // 前向插入
                ifExpr.ifBlock.nodes.add(e,at:0)
            }
            if(let Some(ret) <- retCode){
                funcDecl.block.nodes.add(ret)
            }
        }
        // 成功则向外层宏提供绘制者方法名
        //   若为 可自定义绘制者 函数，则不自动接管 skip 参数，开发者需自行管理
        if(!drawer){
            if(skipLock){
                setItem(FLAG_PAINT, funcDecl.identifier.value)
            }else{
                setItem(FLAG_PAINT_NOPARAM, funcDecl.identifier.value)
            }
        }
        
        return funcDecl.toTokens()
    }
    return input
}

// 确保函数尾部存在 skip!:Bool = false 参数，不存在则补齐，格式不正确则报错
func funParamAddSkip(funcDecl:FuncDecl):Bool{
    var alreadyExists = false
    // 若开发者自己声明则不再添加
    for(e in funcDecl.funcParams){
        if(e.identifier.value == CODE_SKIP){
            
            if(
                /*
                // 出于兼容 Cangjie 0.53.4 的目的
                // 此处采用如此写法
                {=>
                    if(e.not.value != "!"){return false}
                    if((e.paramType as PrimitiveType).isNone()){ return false }
                    if((e.expr as LitConstExpr).isNone()){ return false }
                    let pmType = (e.paramType as PrimitiveType).getOrThrow()
                    let defVal = (e.expr as LitConstExpr).getOrThrow()
                    if(pmType.keyword.value != "Bool"){ return false }
                    if(defVal.literal.value != "false"){ return false }
                    return true
                }()
                */
                e.not.value == "!" && 
                let Some(pmType) <- (e.paramType as PrimitiveType) && pmType.keyword.value == "Bool" && 
                let Some(defVal) <- (e.expr as LitConstExpr) && defVal.literal.value == "false"
            ){
                alreadyExists = true
            }else{
                diagReport(DiagReportLevel.ERROR, Tokens([e.identifier]), "[RGF]>> Incorrectly defined parameter.",   "The customization of the \"skip\" parameter is not standardized. (skip!:Bool = false)")
                return false
            }
        }
    }
    if(!alreadyExists){
        // 添加跳过参数
        funcDecl.funcParams.add(FuncParam(cangjieLex("${CODE_SKIP}!:Bool = false")))
    }
    return true
}
// 确保函数尾部存在 drawer!:IDrawContent = rgfRenderer 参数，不存在则补齐，格式不正确则报错
func funParamAddDrawer(funcDecl:FuncDecl):Bool{
    var alreadyExists = false
    // 若开发者自己声明则不再添加
    for(e in funcDecl.funcParams){
        if(e.identifier.value == CODE_DRAWER){
            if(
                e.not.value == "!" && 
                let Some(pmType) <- (e.paramType as RefType) && pmType.identifier.value == "IDrawContent" && 
                let Some(defVal) <- (e.expr as RefExpr) && defVal.identifier.value == "rgfRenderer"
            ){
                alreadyExists = true
            }else{
                diagReport(DiagReportLevel.ERROR, Tokens([e.identifier]), "[RGF]>> Incorrectly defined parameter.",   "The customization of the \"drawer\" parameter is not standardized. (drawer!:IDrawContent = rgfRenderer)")
                return false
            }
        }
    }
    if(!alreadyExists){
        // 添加跳过参数
        funcDecl.funcParams.add(FuncParam(cangjieLex("${CODE_DRAWER}!:IDrawContent = rgfRenderer")))
    }
    return true
}




class PainterVisitor <: Visitor {
    let paintFuns: HashMap<String,Int8>
    let state:Int64
    public init(state:Int64,paintFuns: HashMap<String,Int8>){
        // 0:设置内部调用者 skip = true，用于 onPaint 或 Paint[]
        // 1:表示引用外层 Paint[] 的 skip 参数
        this.state = state
        this.paintFuns = paintFuns
    }
    public override func visit(callExpr: CallExpr) {
        // 尊重开发者自己的意愿，若手动设置 skip 值，则不处理
        for(e in callExpr.arguments){
            try{
                if(e.identifier.value == CODE_SKIP){
                    return
                }
            } catch (e:ASTException){ continue }
        }
        
        // 获取调用函数的函数名
        // 目前支持获取 直接调用的成员函数 以及 this 修饰的成员函数
        var callName = ""
        if(let Some(refExpr) <- (callExpr.callFunc as RefExpr)){
            callName = refExpr.identifier.value
        }else if(
            let Some(memAcc) <- (callExpr.callFunc as MemberAccess) &&
            let Some(refExpr) <- (memAcc.baseExpr as RefExpr) &&
            refExpr.identifier.kind == TokenKind.THIS
        ){
            callName = memAcc.field.value
        }
        if(state == 0 && paintFuns.contains(callName)){
            if(paintFuns.get(callName) == 0){
                let arg = Argument()
                arg.identifier = Token(TokenKind.IDENTIFIER,CODE_SKIP)
                arg.colon = Token(TokenKind.COLON,":")
                arg.expr = LitConstExpr(quote(true))
                callExpr.arguments.add(arg)
            }else{
                // 错误的调用关系，禁止在 'onPaint()'函数 或者被 '@Paint[]' 注解的函数中，调用被 '@Paint[skip=false]' 注解的函数
                diagReport(DiagReportLevel.ERROR, callExpr.toTokens(), "[RGF]>> Wrong calling relationship",   "It is prohibited to call functions annotated with \"@Paint[skip=false]\" within the \"onPaint()\" function or functions annotated with \"@paint[]\".")
            }
        }else if(state == 1 && paintFuns.contains(callName)){
            if(paintFuns.get(callName) == 0){
                let arg = Argument()
                arg.identifier = Token(TokenKind.IDENTIFIER,CODE_SKIP)
                arg.colon = Token(TokenKind.COLON,":")
                arg.expr = RefExpr(cangjieLex("${CODE_SKIP}"))
                callExpr.arguments.add(arg)
            }else{
                diagReport(DiagReportLevel.ERROR, callExpr.toTokens(), "[RGF]>> Wrong calling relationship",   "It is prohibited to call functions annotated with \"@Paint[skip=false]\" within the \"onPaint()\" function or functions annotated with \"@paint[]\".")
            }
        }
        breakTraverse() // 不会继续遍历 varDecl 的子节点
        return
    }
}
/**
*  @brief 绘制者
*  本宏 @Painter 应该置于类前
*/
public macro Painter(input: Tokens): Tokens{
    // 所有绘制方法
    let paintFuns: HashMap<String,Int8> = HashMap<String,Int8>()
    // 获取内部 Paint[] 的相关信息
    let paintMsg = getChildMessages(FUNC_NAME_PAINT)
    for (m in paintMsg) {
        if(m.hasItem(FLAG_PAINT)){
            let funcName = m.getString(FLAG_PAINT)
            paintFuns.add(funcName,0/*表示带参数的基础可跳过函数*/)
        }else if(m.hasItem(FLAG_PAINT_NOPARAM)){
            let funcName = m.getString(FLAG_PAINT_NOPARAM)
            paintFuns.add(funcName,1/*表示不带参数的不可跳过函数*/)
        }
        
    }

    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Class 声明节点
    if(let Some(classDecl) <- (decl as ClassDecl)){
        // 开始遍历方法
        traverseFuncAll(classDecl.body.decls,{funcDecl=>
            // 若是 onPaint 则内部调用的 Paint[] 方法都跳过上锁
            if(funcDecl.identifier.value == DEFAULT_DRAW_FUNC){
                let doObj = PainterVisitor(0,paintFuns)
                funcDecl.traverse(doObj)
            }else if(paintFuns.contains(funcDecl.identifier.value)){
                // 若不是则判断是否在 Paint[] 方法内，若在 Paint[] 方法内，都跳过上锁
                let doObj = PainterVisitor(0,paintFuns)
                funcDecl.traverse(doObj)
            }else{
                // 否则保持不变，即 Paint[] 方法默认上锁
            }
        })
        return classDecl.toTokens()
    }
    return input
}