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
package rgf.win_imm
import rgf.win_def.*

/*
* 以下值仅做参考

public const  CFS_DEFAULT:UInt32 = 0x0000
public const  CFS_RECT:UInt32 =  0x0001
public const  CFS_POINT:UInt32 =  0x0002
public const  CFS_FORCE_POSITION:UInt32 =  0x0020
public const  CFS_CANDIDATEPOS:UInt32 =  0x0040
public const  CFS_EXCLUDE:UInt32 =  0x0080

public const GCS_COMPREADSTR:UInt32 = 0x0001
public const GCS_COMPREADATTR:UInt32 = 0x0002
public const GCS_COMPREADCLAUSE:UInt32 = 0x0004
public const GCS_COMPSTR:UInt32 = 0x0008
public const GCS_COMPATTR:UInt32 = 0x0010
public const GCS_COMPCLAUSE:UInt32 = 0x0020
public const GCS_CURSORPOS:UInt32 = 0x0080
public const GCS_DELTASTART:UInt32 = 0x0100
public const GCS_RESULTREADSTR:UInt32 = 0x0200
public const GCS_RESULTREADCLAUSE:UInt32 = 0x0400
public const GCS_RESULTSTR:UInt32 = 0x0800
public const GCS_RESULTCLAUSE:UInt32 = 0x1000
*/

public type HIMC = CPointer<UNUSED>
@C
public struct tagCOMPOSITIONFORM{
    public var dwStyle:DWORD;
    public var ptCurrentPos:POINT;
    public var rcArea:RECT;
    public init() {
        dwStyle = 0;
        ptCurrentPos = POINT();
        rcArea = RECT();
    }
}
public type COMPOSITIONFORM = tagCOMPOSITIONFORM
public type PCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>
public type NPCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>
public type LPCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>

@CallingConv[STDCALL]
foreign func ImmGetContext(hWnd:HWND):HIMC
public func winImmGetContext(hWnd:HWND):HIMC{ unsafe{ ImmGetContext(hWnd) } }
@CallingConv[STDCALL]
foreign func ImmSetCompositionWindow(himc:HIMC,cposf:LPCOMPOSITIONFORM):Bool
public func winImmSetCompositionWindow(himc:HIMC,cposf:LPCOMPOSITIONFORM):Bool{ unsafe{ ImmSetCompositionWindow(himc,cposf) } }
@CallingConv[STDCALL]
foreign func ImmReleaseContext(hWnd:HWND,himc:HIMC):Bool
public func winImmReleaseContext(hWnd:HWND,himc:HIMC):Bool{ unsafe{ ImmReleaseContext(hWnd,himc) } }
@CallingConv[STDCALL]
foreign func ImmCreateContext():HIMC
public func winImmCreateContext():HIMC{ unsafe{ ImmCreateContext() } }
@CallingConv[STDCALL]
foreign func ImmDestroyContext(himc:HIMC):Bool
public func winImmDestroyContext(himc:HIMC):Bool{ unsafe{ ImmDestroyContext(himc) } }
@CallingConv[STDCALL]
foreign func ImmAssociateContext(hWnd:HWND,himc:HIMC):HIMC
public func winImmAssociateContext(hWnd:HWND,himc:HIMC):HIMC{ unsafe{ ImmAssociateContext(hWnd,himc) } }
@CallingConv[STDCALL]
foreign func ImmGetCompositionWindow(himc:HIMC,cposf:LPCOMPOSITIONFORM):Bool
public func winImmGetCompositionWindow(himc:HIMC,cposf:LPCOMPOSITIONFORM):Bool{ unsafe{ ImmGetCompositionWindow(himc,cposf) } }
@CallingConv[STDCALL]
foreign func ImmGetCompositionStringW(himc:HIMC,dwIndex:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG
public func winImmGetCompositionStringW(himc:HIMC,dwIndex:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG{ unsafe{ ImmGetCompositionStringW(himc,dwIndex,lpBuf,dwBufLen) } }
@CallingConv[STDCALL]
foreign func ImmSetCompositionStringW(himc:HIMC,dwIndex:DWORD,lpComp:LPVOID,dwCompLen:DWORD,lpRead:LPVOID,dwReadLen:DWORD):Bool
public func winImmSetCompositionStringW(himc:HIMC,dwIndex:DWORD,lpComp:LPVOID,dwCompLen:DWORD,lpRead:LPVOID,dwReadLen:DWORD):Bool{ unsafe{ ImmSetCompositionStringW(himc,dwIndex,lpComp,dwCompLen,lpRead,dwReadLen) } }