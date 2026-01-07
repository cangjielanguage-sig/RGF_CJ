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


public const IGNORE:UInt32 = 0
public const INFINITE:UInt32 = 0xffffffff

public type HGLOBAL = HANDLE
public type HLOCAL = HANDLE

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalAlloc(uFlags:UINT,dwBytes:SIZE_T):HGLOBAL;
public func wGlobalAlloc(uFlags:UINT,dwBytes:SIZE_T):HGLOBAL{ unsafe{ GlobalAlloc(uFlags,dwBytes) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalReAlloc(hMem:HGLOBAL,dwBytes:SIZE_T,uFlags:UINT):HGLOBAL;
public func wGlobalReAlloc(hMem:HGLOBAL,dwBytes:SIZE_T,uFlags:UINT):HGLOBAL{ unsafe{ GlobalReAlloc(hMem,dwBytes,uFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalSize(hMem:HGLOBAL):SIZE_T;
public func wGlobalSize(hMem:HGLOBAL):SIZE_T{ unsafe{ GlobalSize(hMem) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalLock(hMem:HGLOBAL):LPVOID;
public func wGlobalLock(hMem:HGLOBAL):LPVOID{ unsafe{ GlobalLock(hMem) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalUnlock(hMem:HGLOBAL):WINBOOL;
public func wGlobalUnlock(hMem:HGLOBAL):Bool{ unsafe{ GlobalUnlock(hMem) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GlobalFree(hMem:HGLOBAL):HGLOBAL;
public func wGlobalFree(hMem:HGLOBAL):HGLOBAL{ unsafe{ GlobalFree(hMem) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func LocalReAlloc(hMem:HLOCAL, uBytes:SIZE_T, uFlags:UINT):HLOCAL;
public func wLocalReAlloc(hMem:HLOCAL, uBytes:SIZE_T, uFlags:UINT):HLOCAL{ unsafe{ LocalReAlloc(hMem,uBytes,uFlags) } }