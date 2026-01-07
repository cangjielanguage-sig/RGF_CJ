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


public type HDROP = CPointer<UNUSED>
public const NIM_ADD:UInt32 = 0x00000000
public const NIM_MODIFY:UInt32 = 0x00000001
public const NIM_DELETE:UInt32 = 0x00000002
public const NIM_SETFOCUS:UInt32 = 0x00000003
public const NIM_SETVERSION:UInt32 = 0x00000004

public const NIF_MESSAGE:UInt32 = 0x00000001
public const NIF_ICON:UInt32 = 0x00000002
public const NIF_TIP:UInt32 = 0x00000004
public const NIF_STATE:UInt32 = 0x00000008
public const NIF_INFO:UInt32 = 0x00000010
public const NIF_GUID:UInt32 = 0x00000020
public const NIF_REALTIME:UInt32 = 0x00000040
public const NIF_SHOWTIP:UInt32 = 0x00000080

@C
public struct _NOTIFYICONDATAW {
    public _NOTIFYICONDATAW(
        let cbSize!:DWORD = UInt32(sizeOf<_NOTIFYICONDATAW>()),
        let hWnd!:HWND = HWND(),
        let uID!:UINT = 0,
        let uFlags!:UINT = 0,
        let uCallbackMessage!:UINT = 0,
        let hIcon!:HICON = HICON(),
        let szTip!:VArray<WCHAR,$128> = VArray<WCHAR, $128>(repeat: 0),
        let dwState!:DWORD = 0,
        let dwStateMask!:DWORD = 0,
        let szInfo!:VArray<WCHAR,$256> = VArray<WCHAR, $256>(repeat: 0),
        // 这是一个联合体
        let unionU!:UINT = 0,
        let szInfoTitle!:VArray<WCHAR,$64> = VArray<WCHAR, $64>(repeat: 0),
        let dwInfoFlags!:DWORD = 0,
        let guidItem!:GUID = GUID(),
        // 此成员要求 NTDDI_VERSION >= 0x06000000，即系统大于等于 Windows Vista
        let hBalloonIcon!:HICON = HICON()
    ){}
    // 联合体
    public prop uTimeout:UINT{
        get(){ unionU };
    }
    public prop uVersion:UINT{
        get(){ unionU };
    }
}
public type NOTIFYICONDATAW = _NOTIFYICONDATAW
public type PNOTIFYICONDATAW = CPointer<_NOTIFYICONDATAW>

@C
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func Shell_NotifyIconW ( dwMessage:DWORD,  lpData:PNOTIFYICONDATAW):WINBOOL;
public func wShell_NotifyIconW(dwMessage:DWORD,  data:NOTIFYICONDATAW):Bool{
    var tmp = data
    unsafe{ Shell_NotifyIconW(dwMessage,inout tmp) } != 0
}

public const NIIF_NONE:UInt32 = 0x00000000
public const NIIF_INFO:UInt32 = 0x00000001
public const NIIF_WARNING:UInt32 = 0x00000002
public const NIIF_ERROR:UInt32 = 0x00000003
public const NIIF_USER:UInt32 = 0x00000004
public const NIIF_ICON_MASK:UInt32 = 0x0000000f
public const NIIF_NOSOUND:UInt32 = 0x00000010
// 此成员要求 NTDDI_VERSION >= 0x06000000
public const NIIF_LARGE_ICON:UInt32 = 0x00000020
// 此成员要求 NTDDI_VERSION >= 0x06010000
public const NIIF_RESPECT_QUIET_TIME:UInt32 = 0x00000080