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

// 判断是否为设备无关资源
func isDeviceIndependentResources(declType:String):Bool{
    match(declType){
        case "MemBitmap" => true
        case "RgfBindRenderer" => true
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
        case "Matrix" => true
        case "Path" => true
        case "RgfRenderer" => true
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
    if(let Some(refTp) <- (varDecl.declType as RefType)){
        // 为自定义类型
        return refTp.identifier.value
    }else if(let Some(callFunc) <- (varDecl.expr as CallExpr)){
        if(let Some(refExpr) <- (callFunc.callFunc as RefExpr)){
            // 函数初始化携带的类型名
            return refExpr.identifier.value
        }
    }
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
        decls.append(function)
    }
    list.clear()
}