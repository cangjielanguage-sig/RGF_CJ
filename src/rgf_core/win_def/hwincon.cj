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

/*
* 以下值仅做参考

public const CP_ACP:UInt32 = 0
public const CP_OEMCP:UInt32 = 1
public const CP_MACCP:UInt32 = 2
public const CP_THREAD_ACP:UInt32 = 3
public const CP_SYMBOL:UInt32 = 42
public const CP_UTF7:UInt32 = 65000
public const CP_UTF8:UInt32 = 65001
*/

@CallingConv[STDCALL]
foreign func SetConsoleOutputCP (wCodePageID:UINT):Bool;
public func winSetConsoleOutputCP (wCodePageID:UINT):Bool{ unsafe { SetConsoleOutputCP(wCodePageID) } }