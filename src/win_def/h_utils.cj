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
package rgf.win_def

/**
*  将 T类型 转换为 指针
*  (目前仓颉仅64位运行时，T类型一般就是Int64等)
*/
public func uNumToPtr<T,R>(int:T):CPointer<R> where T <: CType, R <: CType{
    unsafe{
        // 申请一个 CType 类型的内存空间
        let pI = LibC.malloc<T>()
        // 将值写入内存
        pI.write(int)
        // 指针强制类型转换到目标类型
        let retv = CPointer<CPointer<R>>(pI).read()
        LibC.free(pI)
        return retv
    }
}

foreign func MultiByteToWideChar ( CodePage:UINT,  dwFlags:DWORD,  lpMultiByteStr:CString, cbMultiByte:INT, lpWideCharStr:CString, cchWideChar:INT):INT;
foreign func WideCharToMultiByte ( CodePage:UINT,  dwFlags:DWORD,  lpWideCharStr:CString, cchWideChar:INT, lpMultiByteStr:CString, cbMultiByte:INT, lpDefaultChar:CString, lpUsedDefaultChar:LPBOOL):INT;


public func uFixLenStrToUTF16Ptr(content:String):(CPointer<WCHAR>,Int32){
    let utf8Content = unsafe{ LibC.malloc<UCHAR>(count:content.size + 1) }
    let arr = content.toArray()
    for(i in 0..arr.size){
        unsafe{ (utf8Content + i).write(arr[i]) }
    }
    unsafe{ (utf8Content + arr.size).write(0) }
    // 计算所需的宽字符数（缓冲区所需的大小）
    var len:INT = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, CString(utf8Content), Int32(content.size + 1), CString(CPointer()), 0) }
    if (len == 0) { unsafe{ 
        return (CPointer<WCHAR>(),0)
    }}

    // 分配足够的内存来存储宽字符字符串
    let wcstr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(len + 1)) }

    // 将多字节字符串转换为宽字符字符串
    len = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, CString(utf8Content), Int32(content.size), CString(CPointer<UInt8>(wcstr)), len + 1) }
    if (len == 0) { unsafe{
        LibC.free(utf8Content)
        LibC.free(wcstr)
        return (CPointer<WCHAR>(),0)
    }}
    unsafe{ (wcstr + Int64(len)).write(0) }
    unsafe{ LibC.free(utf8Content) }
    return (wcstr,len)
}
public func uStrToUTF16PtrAndLen(content:String):(CPointer<WCHAR>,Int32){
    let utf8Content = unsafe{ LibC.mallocCString(content) }
    // 计算所需的宽字符数（包括终止符）
    var len:INT = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, utf8Content, -1, CString(CPointer()), 0) }
    if (len == 0) { unsafe{ 
        return (CPointer<WCHAR>(),0)
    }}

    // 分配足够的内存来存储宽字符字符串
    let wcstr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(len)) }

    // 将多字节字符串转换为宽字符字符串
    len = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, utf8Content, -1, CString(CPointer<UInt8>(wcstr)), len) }
    if (len == 0) { unsafe{
        LibC.free(utf8Content)
        LibC.free(wcstr)
        return (CPointer<WCHAR>(),0)
    }}

    unsafe{ LibC.free(utf8Content) }
    return (wcstr,len)
}
public func uStrToUTF16Ptr(content:String):CPointer<WCHAR>{
    uStrToUTF16PtrAndLen(content)[0]
}
public func uStrToUTF16(content:String):CString{
    let ptr = uStrToUTF16Ptr(content)
    if(ptr.isNotNull()){
        return CString(CPointer<UInt8>(ptr))
    }else{
        return unsafe{ LibC.mallocCString("") }
    }
}

public func uUTF16ToStrAndLen(wcstr:CString):(String,Int32) {
    // 计算所需的多字节数（包括终止符）
    var len:INT = unsafe{ WideCharToMultiByte(65001/*CP_UTF8*/, 0, wcstr, -1, CString(CPointer()), 0, CString(CPointer()), CPointer()) }
    if (len == 0) {
        return ("",0)
    }

    // 分配足够的内存来存储多字节字符串
    let mbstr:CPointer<CHAR> = unsafe{ LibC.malloc<CHAR>(count: Int64(len)) }

    // 将宽字符字符串转换为多字节字符串
    len = unsafe{ WideCharToMultiByte(65001/*CP_UTF8*/, 0, wcstr, -1, CString(CPointer<UInt8>(mbstr)), len, CString(CPointer()), CPointer()); }
    if (len == 0) { unsafe{
        LibC.free(mbstr)
        return ("",0)
    }}

    return (CString(CPointer<UInt8>(mbstr)).toString(),len);
}
public func uUTF16ToStr(wcstr:CString):String {
    uUTF16ToStrAndLen(wcstr)[0]
}
public func uUTF16ToStr(wcstr:CPointer<UInt8>):String {
    uUTF16ToStr(CString(wcstr))
}
public func uUTF16ToStr(wcstr:CPointer<WCHAR>):String {
    uUTF16ToStr(CPointer<UInt8>(wcstr))
}

// 字符串编码转换与自动释放
public func uStrToCStr<T>(str:String,callback:(cStr:CString)->T){
    let cStr = uStrToUTF16(str)
    let tmp:T = callback(cStr)
    unsafe { LibC.free(cStr) }
    return tmp
}
public func uStrToCStr<T>(str:String,callback:(cStr:CPointer<WCHAR>)->T){
    let cStr = uStrToUTF16Ptr(str)
    let tmp:T = callback(cStr)
    unsafe { LibC.free(cStr) }
    return tmp
}