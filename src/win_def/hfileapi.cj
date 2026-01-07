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

public const FILE_ATTRIBUTE_READONLY:UInt32 = 0x00000001
public const FILE_ATTRIBUTE_HIDDEN:UInt32 = 0x00000002
public const FILE_ATTRIBUTE_SYSTEM:UInt32 = 0x00000004
public const FILE_ATTRIBUTE_DIRECTORY:UInt32 = 0x00000010
public const FILE_ATTRIBUTE_ARCHIVE:UInt32 = 0x00000020
public const FILE_ATTRIBUTE_DEVICE:UInt32 = 0x00000040
public const FILE_ATTRIBUTE_NORMAL:UInt32 = 0x00000080
public const FILE_ATTRIBUTE_TEMPORARY:UInt32 = 0x00000100
public const FILE_ATTRIBUTE_SPARSE_FILE:UInt32 = 0x00000200
public const FILE_ATTRIBUTE_REPARSE_POINT:UInt32 = 0x00000400
public const FILE_ATTRIBUTE_COMPRESSED:UInt32 = 0x00000800
public const FILE_ATTRIBUTE_OFFLINE:UInt32 = 0x00001000
public const FILE_ATTRIBUTE_NOT_CONTENT_INDEXED:UInt32 = 0x00002000
public const FILE_ATTRIBUTE_ENCRYPTED:UInt32 = 0x00004000
public const FILE_ATTRIBUTE_INTEGRITY_STREAM:UInt32 = 0x00008000
public const FILE_ATTRIBUTE_VIRTUAL:UInt32 = 0x00010000
public const FILE_ATTRIBUTE_NO_SCRUB_DATA:UInt32 = 0x00020000
public const FILE_ATTRIBUTE_EA:UInt32 = 0x00040000
public const FILE_ATTRIBUTE_PINNED:UInt32 = 0x00080000
public const FILE_ATTRIBUTE_UNPINNED:UInt32 = 0x00100000
public const FILE_ATTRIBUTE_RECALL_ON_OPEN:UInt32 = 0x00040000
public const FILE_ATTRIBUTE_RECALL_ON_DATA_ACCESS:UInt32 = 0x00400000

public const INVALID_FILE_ATTRIBUTES:UInt32 = 0xFFFFFFFF

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetFileAttributesW (lpFileName:LPCWSTR, dwFileAttributes:DWORD):WINBOOL;
public func wSetFileAttributesW (lpFileName:LPCWSTR, dwFileAttributes:DWORD):Bool{ unsafe{ SetFileAttributesW(lpFileName, dwFileAttributes) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func  GetFileAttributesW ( lpFileName:LPCWSTR):DWORD ;
public func wGetFileAttributesW (lpFileName:LPCWSTR):DWORD{ unsafe{ GetFileAttributesW(lpFileName) } }