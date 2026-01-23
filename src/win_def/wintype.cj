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

public type VOID = Unit
public type LPARAM = Int64
public type WPARAM = UInt64
public type LRESULT = Int64
public type INT = Int32
public type WINBOOL = Int32
public type BOOL = Int32
public type BOOLEAN = BYTE
public type UINT = UInt32
public type UINT_PTR = UInt64
public type DWORD = UInt32
public type LONG = Int32
public type ULONG = UInt32
public type CHAR = UInt8
public type WCHAR = Int16
public type LONG_PTR = Int64
public type ULONG_PTR = UInt64
public type DWORD_PTR = UInt64
public type BYTE = UInt8
public type WORD = UInt16
public type LPDWORD = CPointer<DWORD>
public type LPCWSTR = CPointer<WCHAR>
public type LPCTSTR = CPointer<WCHAR>
public type LPCSTR = CPointer<CHAR>
public type LPSTR = CPointer<CHAR>
public type LPWSTR = CPointer<WCHAR>
public type HANDLE = CPointer<VOID>
public type PHANDLE = CPointer<HANDLE>
public type LPUINT = CPointer<UINT>
public type WAITORTIMERCALLBACKFUNC = CFunc<(PVOID,BOOLEAN)->VOID>
public type WAITORTIMERCALLBACK = WAITORTIMERCALLBACKFUNC
public type LPBOOL = CPointer<WINBOOL>