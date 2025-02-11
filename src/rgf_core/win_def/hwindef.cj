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
package rgf.rgf_core.win_def

@C
public struct tagSIZE {
    public var cx:LONG;
    public var cy:LONG;
    public init() { 
        cx = 0
        cy = 0
    }
    public init(w:LONG,h:LONG) { 
        cx = w
        cy = h
    }
}
public type SIZE = tagSIZE
public type LPSIZE = CPointer<tagSIZE>
@C
public struct tagRECT {
    public var left:LONG;
    public var top:LONG;
    public var right:LONG;
    public var bottom:LONG;
    public init() { 
        left = 0
        top = 0
        right = 0
        bottom = 0
    }
    public init(l:LONG,t:LONG,r:LONG,b:LONG) {
        left = l
        top = t
        right = r
        bottom = b
    }
}
public type RECT = tagRECT
public type LPRECT = CPointer<RECT>
public type LPCRECT = CPointer<RECT>
@C
public struct UNUSED {
    public var unused:Int32 = 0;
}
public type LPVOID = CPointer<Unit>
public type HWND = CPointer<UNUSED>
public type HMODULE = CPointer<UNUSED>
public type HINSTANCE = CPointer<UNUSED>
public type HHOOK = CPointer<UNUSED>
public type HEVENT = CPointer<UNUSED>
public type HACCEL = CPointer<UNUSED>
public type HBITMAP = CPointer<UNUSED>
public type HBRUSH = CPointer<UNUSED>
public type HCOLORSPACE = CPointer<UNUSED>
public type HDC = CPointer<UNUSED>
public type HGLRC = CPointer<UNUSED>
public type HDESK = CPointer<UNUSED>
public type HENHMETAFILE = CPointer<UNUSED>
public type HFONT = CPointer<UNUSED>
public type HICON = CPointer<UNUSED>
public type HCURSOR = HICON
public type HMENU = CPointer<UNUSED>
public type HPALETTE = CPointer<UNUSED>
public type HPEN = CPointer<UNUSED>
public type HMONITOR = CPointer<UNUSED>
public type HWINEVENTHOOK = CPointer<UNUSED>
public type HUMPD = CPointer<UNUSED>
@C
public struct tagPOINT {
    public var x:LONG = 0;
    public var y:LONG = 0;
    public init() { 
        x = 0
        y = 0
    }
    public init(x:LONG,y:LONG) {
        this.x = x
        this.y = y
    }
}
public type POINT = tagPOINT
public type PPOINT = CPointer<tagPOINT>
public type NPPOINT = CPointer<tagPOINT>
public type LPPOINT = CPointer<tagPOINT>

public func MAKEWORD(a:UInt32, b:UInt32):UInt32{
    UInt32(UInt16(UInt8(UInt64(a) & 0xff)) | UInt16(UInt8(UInt64(b) & 0xff)) << 8)
}
public func MAKELONG(a:UInt32, b:UInt32):UInt32{
    UInt32(UInt32(UInt64(a) & 0xffff) | UInt32(UInt16(UInt64(b) & 0xffff)) << 16)
}
public func LOWORD(l:UInt64):UInt16{
    UInt16(UInt64(l) & 0xffff)
}
@OverflowWrapping
public func LOWORD(l:Int64):Int32{
    Int32(l & 0xffff)
}
public func HIWORD(l:UInt64):UInt16{
    UInt16((UInt64(l) >> 16) & 0xffff)
}
@OverflowWrapping
public func HIWORD(l:Int64):Int32{
    Int32((l >> 16) & 0xffff)
}
public func LOBYTE(w:UInt32):UInt8{
    UInt8(UInt64(w) & 0xff)
}
public func HIBYTE(w:UInt32):UInt8{
    UInt8((UInt64(w) >> 8) & 0xff)
}

// 以下为适配的工具方法

public func winUtilInt64InterToUInt64(v:Int64):UInt64{
    if(v < 0){
        return UInt64(!(-v - 1) & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000_00000000_00000000_00000000_00000000
    }
    return UInt64(v)
}
public func winUtilUInt64InterToInt64(v:UInt64):Int64{
    if(v > UInt64(Int64.Max)){
        return -Int64((!v & 0b01111111_11111111_11111111_11111111_11111111_11111111_11111111_11111111) + 1)
    }
    return Int64(v)
}

public func winUtilInt32InterToUInt32(v:Int32):UInt32{
    if(v < 0){
        return UInt32(!(-v - 1) & 0b01111111_11111111_11111111_11111111) +
            0b10000000_00000000_00000000_00000000
    }
    return UInt32(v)
}
public func winUtilUInt32InterToInt32(v:UInt32):Int32{
    if(v > UInt32(Int32.Max)){
        return -Int32((!v & 0b01111111_11111111_11111111_11111111) + 1)
    }
    return Int32(v)
}

public func winUtilInt16InterToUInt16(v:Int16):UInt16{
    if(v < 0){
        return UInt16(!(-v - 1) & 0b01111111_11111111) +
            0b10000000_00000000
    }
    return UInt16(v)
}
public func winUtilUInt16InterToInt16(v:UInt16):Int16{
    if(v > UInt16(Int16.Max)){
        return -Int16((!v & 0b01111111_11111111) + 1)
    }
    return Int16(v)
}

public func winUtilInt8InterToUInt8(v:Int8):UInt8{
    if(v < 0){
        return UInt8(!(-v - 1) & 0b01111111) +
            0b10000000
    }
    return UInt8(v)
}
public func winUtilUInt8InterToInt8(v:UInt8):Int8{
    if(v > UInt8(Int8.Max)){
        return -Int8((!v & 0b01111111) + 1)
    }
    return Int8(v)
}