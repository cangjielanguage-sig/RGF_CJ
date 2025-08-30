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

// 判断是否为设备无关资源
func isDeviceIndependentResources(declType:String):Bool{
    match(declType){
        case "MemBitmap" => true
        case "BindSurface" => true
        case "Matrix" => true
        case _ => false
    }
}
// 判断是否为设备相关资源
func isDeviceResources(declType:String):Bool{
    match(declType){
        case "Bitmap" => true
        case "BitmapBrush" => true
        case "LinearGradientBrush" => true
        case "SolidColorBrush" => true
        case "Brush" => true
        case "Image" => true
        case "Layer" => true
        case "Path" => true
        case "Surface" => true
        case "StrokeStyle" => true
        case "TextCore" => true
        case "TextInlineObj" => true
        case "TextFormat" => true
        case "TextLayout" => true
        case _ => false
    }
}
// 从类型声明中获取类型名
func getTypeNameFromVarDecl(varDecl:VarDecl):String{
    try{
        if(let Some(refTp) <- (varDecl.declType as RefType)){
            // 为自定义类型
            return refTp.identifier.value
        }else if(let Some(callFunc) <- (varDecl.expr as CallExpr)){
            if(let Some(refExpr) <- (callFunc.callFunc as RefExpr)){
                // 函数初始化携带的类型名
                return refExpr.identifier.value
            }
        }
    }catch(e:Exception){ }
    return ""
}
// 遍历所有声明节点，并且回调对应的内容
func traverseRes(decls:ArrayList<Decl>,callback:(varDecl:VarDecl,typeName:String,resTp:ResType)->Unit){
    for (decl in decls) {
        if(let Some(varDecl) <- (decl as VarDecl)){
            // 为变量则获取类型名
            var typeIdentifier = getTypeNameFromVarDecl(varDecl)
            if(typeIdentifier != ""){
                if(isDeviceResources(typeIdentifier)){
                    // 设备有关成员回调
                    callback(varDecl,typeIdentifier,ResType.Dependent)

                    // 判断设备相关资源是否存在默认初始化语句，没有则追加
                    if(varDecl.assign.kind != TokenKind.ASSIGN){
                        // 不存在赋值语句则自动补齐
                        varDecl.assign = Token(TokenKind.ASSIGN)
                        varDecl.expr = CallExpr(quote($(varDecl.declType)()))
                    }
                }else if(isDeviceIndependentResources(typeIdentifier)){
                    // 设备无关成员回调
                    callback(varDecl,typeIdentifier,ResType.Independent)
                }
            }
        }
    }
}
// 遍历所有声明节点，找出强关联回调事件的方法
// 本方法要求函数必须是 过程调用方法 模板的函数
func traverseFunc(decls:ArrayList<Decl>,callback:(funDecl:FuncDecl,param:String,ret:String)->Unit){
    for (decl in decls) {
        if(let Some(funcDecl) <- (decl as FuncDecl)){
            // 为函数则获取关键信息
            // 1. 要求事件方法不关联接口，通过 重载 判断
            // 2. 要求必须仅携带一个 非命名参数
            // 3. 函数名以 on 开头
            if(funcDecl.identifier.value.startsWith("on") && funcDecl.identifier.value.size > 2){
                var paramCount = 0
                for(e in funcDecl.funcParams){
                    if(e.not.value != "!"){
                        paramCount++
                    }
                }
                if(funcDecl.overloadOp.size == 0 && paramCount == 1){
                    // 获取返回值
                    var retTksTmp:Option<Tokens> = Option<Tokens>.None
                    try{
                        retTksTmp = funcDecl.declType.toTokens()
                    }catch (e:ASTException) {
                        // 无需报错
                        // diagReport(DiagReportLevel.WARNING, retTks, "[RGF]>> Invalid return type declaration",   "Return type is not declared")
                        // retType = ""
                    }finally{
                        if(let Some(retTks) <- retTksTmp){
                            var retType:String;
                            // 返回第一个Token，因为返回值不会有复杂的构成，都是基础类型
                            retType = retTks[0].value
                            // 获取参数类型
                            let paramTks = funcDecl.funcParams[0].paramType.toTokens()
                            if(paramTks.size != 0){
                                let paramType:String = paramTks[0].value
                                // 回调
                                callback(funcDecl,paramType,retType)
                            }
                        }
                    }
                }
            }
        }
    }
}
// 本方法要求属性必须是 过程调用方法 模板的属性
func traverseProp(decls:ArrayList<Decl>,callback:(propDecl:PropDecl,param:String,ret:String)->Unit){
    for (decl in decls) {
        if(let Some(propDecl) <- (decl as PropDecl)){
            // 为属性则获取关键信息
            // 1. 要求属性名称必须以 bind 开头
            // 2. 要求类型必须为Option<(一个参数)->返回类型> 或 ? (一个参数)->返回类型
            if(propDecl.identifier.value.startsWith("bind") && propDecl.identifier.value.size > 4){
                if(let Some(refType) <- (propDecl.declType as RefType) && 
                    refType.identifier.value == "Option" &&
                    refType.typeArguments.size == 1 &&
                    (
                        let Some(funType) <- (refType.typeArguments[0] as FuncType) &&
                        funType.types.size == 1 && let Some(param) <- (funType.types[0] as RefType) &&
                        let Some(retType) <- (funType.returnType as PrimitiveType)
                    )
                ){
                    callback(propDecl,param.identifier.value,retType.keyword.value)
                }else if(
                    let Some(preType) <- (propDecl.declType as PrefixType) &&
                    preType.prefixOps.size == 1 && preType.prefixOps[0].kind == TokenKind.QUEST &&
                    (
                        let Some(funType) <- (preType.baseType as FuncType) &&
                        funType.types.size == 1 && let Some(param) <- (funType.types[0] as RefType) &&
                        let Some(retType) <- (funType.returnType as PrimitiveType)
                    )
                ){
                    callback(propDecl,param.identifier.value,retType.keyword.value)
                }
            }
        }
    }
}
// 遍历所有声明节点
func traverseFuncAll(decls:ArrayList<Decl>,callback:(funDecl:FuncDecl)->Unit){
    for (decl in decls) {
        if(let Some(funcDecl) <- (decl as FuncDecl)){
            callback(funcDecl)
        }
    }
}

// 在类中确保始终存在指定的成员函数，并且对成员函数体进行操作
func ensureExistFunc(decls:ArrayList<Decl>,list:ArrayList<RegisterFunc>){
    for (decl in decls) {
        if(let Some(funcDecl) <- (decl as FuncDecl)){
            list.removeIf({rgFunc:RegisterFunc=>
                if(funcDecl.identifier.value == rgFunc.name){
                    rgFunc.callback(funcDecl.block)
                    return true
                }
                return false
            })
        }
    }
    for(rgFunc in list){
        let function:FuncDecl = FuncDecl(rgFunc.default)
        rgFunc.callback(function.block)
        decls.add(function)
    }
    list.clear()
}
// 尝试将值分析为16进制值
func parse16(hex:String):Option<UInt64>{
    var result:UInt64 = 0;
    let hexDigitMap:HashMap<Rune, UInt64> = HashMap<Rune, UInt64>([
        (r"0", 0), (r"1", 1), (r"2", 2),(r"3", 3), (r"4", 4), (r"5", 5),(r"6", 6), (r"7", 7), (r"8", 8),
        (r"9", 9), (r"A", 10), (r"B", 11),(r"C", 12), (r"D", 13), (r"E", 14),(r"F", 15),
        (r"a", 10), (r"b", 11),(r"c", 12), (r"d", 13), (r"e", 14),(r"f", 15)
    ])
    
    for(e in hex.toRuneArray()){
        let digit:Option<UInt64> = hexDigitMap.get(e)
        if (!digit.isNone()) {
            // 将当前字符转换为对应的数值，并累加到结果中
            result = result * 16 + digit.getOrThrow();
        } else {
            return Option<UInt64>.None;
        }
    }
    return result;
}
// 将宏入参转为Map
func attrToMap(attr: Tokens):HashMap<String, Token>{
    let retv = HashMap<String, Token>()
    let len = attr.size
    for(i in 0..len){
        if(attr[i].kind == TokenKind.IDENTIFIER && i+2 < len && attr[i+1].kind == TokenKind.ASSIGN){
            retv.add(attr[i].value.toAsciiUpper(),attr[i+2])
        }
    }
    return retv
}