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
import std.collection.{ ArrayList,HashMap }

/**
*  @HookProc 事件钩子宏
*  本宏可实现在Rgf窗口类不扩展接口 IEvent 的同时按需扩展所需的事件方法
*/
public macro HookProc(input: Tokens): Tokens {
    // 获取一个 Decl 声明节点
    let decl = parseDecl(input)
    // 确保获取到的是 Class 声明节点
    if(let Some(classDecl) <- (decl as ClassDecl)){
        var haveIEventTmp:Bool = false
        var haveIBindEventTmp:Bool = false
        for(e in classDecl.superTypes){
            if(let Some(t) <- (e as RefType)){
                if(t.identifier.value == "IEvent"){
                    haveIEventTmp = true
                }else if(t.identifier.value == "IBindEvent"){
                    haveIBindEventTmp = true
                }
            }
        }
        let haveIEvent:Bool = haveIEventTmp
        let haveIBindEvent:Bool = haveIBindEventTmp
        // 待追加 case 的代码
        let matchCase: ArrayList<String> = ArrayList<String>()
        let record: HashMap<String,Bool> = HashMap<String,Bool>()
        if(!haveIEvent){
            traverseFunc(classDecl.body.decls,{funDecl,param,ret=>
                // 获取一致标识名（排除开头的on）
                let arr = funDecl.identifier.value.toRuneArray()
                let strB = StringBuilder()
                strB.append(arr.slice(2,arr.size - 2))
                let name = strB.toString()
                record.add(name,true)
                // 获取函数名
                let funName = funDecl.identifier.value
                // 判断能否构成某个回调函数
                let caseCode = canConstituteEvent(funName,param,ret)
                // 如果返回值非空，则代表当前函数为可挂接代码
                if(caseCode != ""){
                    matchCase.add(caseCode)
                }
            })
        }
        if(!haveIBindEvent){
            traverseProp(classDecl.body.decls,{propDecl,param,ret=>
                // 获取一致标识名（排除开头的on）
                let arr = propDecl.identifier.value.toRuneArray()
                let strB = StringBuilder()
                strB.append(arr.slice(4,arr.size - 4))
                let name = strB.toString()
                if(record.contains(name)){ diagReport(DiagReportLevel.ERROR, propDecl.toTokens(), "[RGF]>> There are duplicate event handling logic named '${name}' in member functions and member properties!",   "Incorrect type") }
                // 获取函数名
                let funName = propDecl.identifier.value
                // 判断能否构成某个回调函数
                let caseCode = canConstituteBindEvent(funName,param,ret)
                // 如果返回值非空，则代表当前函数为可挂接代码
                if(caseCode != ""){
                    matchCase.add(caseCode)
                }
            })
        }
        
        if(!haveIEvent || !haveIBindEvent){
            // 将所有 case 代码置入窗口类的 wndProc 方法
            ensureExistFunc(classDecl.body.decls,ArrayList<RegisterFunc>([
                RegisterFunc(
                    "wndProc",
                    quote(public override open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{ return super.wndProc(hwnd,uMsg,wParam,lParam); }),
                    {block:Block=>
                        // 首先将节点都备份，并且清空原始节点
                        let oldCode = StringBuilder()
                        for(e in block.nodes){
                            oldCode.append(e.toTokens().toString())
                            oldCode.append(r";")
                        }
                        let old = oldCode.toString()
                        block.nodes.clear()
                        // 构建默认 match
                        var codeAppend = if(matchCase.size==0){""}else{"return (match (uMsg) {"}
                        if(matchCase.size>0){
                            for(e in matchCase){
                                codeAppend += e+""
                            }
                            codeAppend += "\ncase _ =>{=> "
                        }

                        if(haveIEvent){
                            codeAppend += """
                            if(let Some(retv) <- callEvent(hwnd,uMsg,wParam,lParam)){
                                return retv;
                            }else{
                                ${if(old==""){"return super.wndProc(hwnd,uMsg,wParam,lParam);"}else{old}}
                            }
                            """
                        }else if(haveIBindEvent){
                            codeAppend += """
                            if(let Some(retv) <- callBind(hwnd,uMsg,wParam,lParam)){
                                return retv;
                            }else{
                                ${if(old==""){"return super.wndProc(hwnd,uMsg,wParam,lParam);"}else{old}}
                            }
                            """
                        }else{
                            codeAppend += if(old==""){"return super.wndProc(hwnd,uMsg,wParam,lParam);"}else{old}
                        }
                        if(matchCase.size>0){
                            codeAppend += "}})()\n"
                        }
                        // 将代码加入到节点内部
                        block.nodes.add(parseExpr(cangjieLex(codeAppend)))
                    }
                )
            ]))
        }else{
            // 将所有 case 代码置入窗口类的 wndProc 方法
            ensureExistFunc(classDecl.body.decls,ArrayList<RegisterFunc>([
                RegisterFunc(
                    "wndProc",
                    quote(public override open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{ return super.wndProc(hwnd,uMsg,wParam,lParam); }),
                    {block:Block=>
                        // 首先将节点都备份，并且清空原始节点
                        let oldCode = StringBuilder()
                        for(e in block.nodes){
                            oldCode.append(e.toTokens().toString())
                            oldCode.append(r";")
                        }
                        let old = oldCode.toString()
                        block.nodes.clear()
                        // 构建默认 match
                        var codeAppend = """
                        if(let Some(retv) <- callBind(hwnd,uMsg,wParam,lParam)){
                            return retv;
                        }else if(let Some(retv) <- callEvent(hwnd,uMsg,wParam,lParam)){
                            return retv;
                        }else{
                            ${if(old==""){"return super.wndProc(hwnd,uMsg,wParam,lParam);"}else{old}}
                        }"""
                        // 将代码加入到节点内部
                        block.nodes.add(parseExpr(cangjieLex(codeAppend)))
                    }
                )
            ]))
        }
        return classDecl.toTokens()
    }
    return input
}