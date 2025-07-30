# 函数

<h2 id="func-FLASHWINFOUINTHWNDDWORDUINTDWORD">func FLASHWINFO(UINT,HWND,DWORD,UINT,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|cbSize|UINT||
|hwnd|HWND||
|dwFlags|DWORD||
|uCount|UINT||
|dwTimeout|DWORD||
- 代码

```cj
public FLASHWINFO(let cbSize!: UINT = UInt32(sizeOf < FLASHWINFO >()), let hwnd!: HWND = HWND(), let dwFlags!: DWORD = 0, let uCount!: UINT = 0, let dwTimeout!: DWORD = 0)
```
<h2 id="func-HIBYTEUInt32">func HIBYTE(UInt32)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|w|UInt32||
- 代码

```cj
public func HIBYTE(w: UInt32): UInt8
```
<h2 id="func-HIWORDUInt64">func HIWORD(UInt64)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|l|UInt64||
- 代码

```cj
public func HIWORD(l: UInt64): UInt16
```
<h2 id="func-LOBYTEUInt32">func LOBYTE(UInt32)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|w|UInt32||
- 代码

```cj
public func LOBYTE(w: UInt32): UInt8
```
<h2 id="func-LOWORDUInt64">func LOWORD(UInt64)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|l|UInt64||
- 代码

```cj
public func LOWORD(l: UInt64): UInt16
```
<h2 id="func-MAKELONGUInt32UInt32">func MAKELONG(UInt32,UInt32)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|a|UInt32||
|b|UInt32||
- 代码

```cj
public func MAKELONG(a: UInt32, b: UInt32): UInt32
```
<h2 id="func-MAKEWORDUInt32UInt32">func MAKEWORD(UInt32,UInt32)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|a|UInt32||
|b|UInt32||
- 代码

```cj
public func MAKEWORD(a: UInt32, b: UInt32): UInt32
```
<h2 id="func-_ACLBYTEBYTEWORDWORDWORD">func _ACL(BYTE,BYTE,WORD,WORD,WORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|AclRevision|BYTE||
|Sbz1|BYTE||
|AclSize|WORD||
|AceCount|WORD||
|Sbz2|WORD||
- 代码

```cj
public _ACL(let AclRevision!: BYTE = 0, let Sbz1!: BYTE = 0, let AclSize!: WORD = 0, let AceCount!: WORD = 0, let Sbz2!: WORD = 0)
```
<h2 id="func-_FILETIMEDWORDDWORD">func _FILETIME(DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwLowDateTime|DWORD||
|dwHighDateTime|DWORD||
- 代码

```cj
public _FILETIME(let dwLowDateTime!: DWORD = 0, let dwHighDateTime!: DWORD = 0)
```
<h2 id="func-_NOTIFYICONDATAWDWORDHWNDUINTUINTUINTHICONVArrayWCHAR128DWORDDWORDVArrayWCHAR256UINTVArrayWCHAR64DWORDGUIDHICON">func _NOTIFYICONDATAW(DWORD,HWND,UINT,UINT,UINT,HICON,VArray<WCHAR,$128>,DWORD,DWORD,VArray<WCHAR,$256>,UINT,VArray<WCHAR,$64>,DWORD,GUID,HICON)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|cbSize|DWORD||
|hWnd|HWND||
|uID|UINT||
|uFlags|UINT||
|uCallbackMessage|UINT||
|hIcon|HICON||
|szTip|VArray<WCHAR,$128>||
|dwState|DWORD||
|dwStateMask|DWORD||
|szInfo|VArray<WCHAR,$256>||
|unionU|UINT||
|szInfoTitle|VArray<WCHAR,$64>||
|dwInfoFlags|DWORD||
|guidItem|GUID||
|hBalloonIcon|HICON||
- 代码

```cj
public _NOTIFYICONDATAW(let cbSize!: DWORD = UInt32(sizeOf < _NOTIFYICONDATAW >()), let hWnd!: HWND = HWND(), let uID!: UINT = 0, let uFlags!: UINT = 0, let uCallbackMessage!: UINT = 0, let hIcon!: HICON = HICON(), let szTip!: VArray < WCHAR, $128 >= VArray < WCHAR, $128 >(repeat: 0), let dwState!: DWORD = 0, let dwStateMask!: DWORD = 0, let szInfo!: VArray < WCHAR, $256 >= VArray < WCHAR, $256 >(repeat: 0), let unionU!: UINT = 0, let szInfoTitle!: VArray < WCHAR, $64 >= VArray < WCHAR, $64 >(repeat: 0), let dwInfoFlags!: DWORD = 0, let guidItem!: GUID = GUID(), let hBalloonIcon!: HICON = HICON())
```
<h2 id="func-_SECURITY_DESCRIPTORBYTEBYTESECURITY_DESCRIPTOR_CONTROLPSIDPSIDPACLPACL">func _SECURITY_DESCRIPTOR(BYTE,BYTE,SECURITY_DESCRIPTOR_CONTROL,PSID,PSID,PACL,PACL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|Revision|BYTE||
|Sbz1|BYTE||
|Control|SECURITY_DESCRIPTOR_CONTROL||
|Owner|PSID||
|Group|PSID||
|Sacl|PACL||
|Dacl|PACL||
- 代码

```cj
public _SECURITY_DESCRIPTOR(let Revision!: BYTE = 0, let Sbz1!: BYTE = 0, let Control!: SECURITY_DESCRIPTOR_CONTROL = 0, let Owner!: PSID = PSID(), let Group!: PSID = PSID(), let Sacl!: PACL = PACL(), let Dacl!: PACL = PACL())
```
<h2 id="func-provider_infoPQUERYHANDLERPQUERYHANDLERPQUERYHANDLERPQUERYHANDLERDWORDLPVOID">func provider_info(PQUERYHANDLER,PQUERYHANDLER,PQUERYHANDLER,PQUERYHANDLER,DWORD,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pi_R0_1val|PQUERYHANDLER||
|pi_R0_allvals|PQUERYHANDLER||
|pi_R3_1val|PQUERYHANDLER||
|pi_R3_allvals|PQUERYHANDLER||
|pi_flags|DWORD||
|pi_key_context|LPVOID||
- 代码

```cj
public provider_info(let pi_R0_1val!: PQUERYHANDLER = PQUERYHANDLER(), let pi_R0_allvals!: PQUERYHANDLER = PQUERYHANDLER(), let pi_R3_1val!: PQUERYHANDLER = PQUERYHANDLER(), let pi_R3_allvals!: PQUERYHANDLER = PQUERYHANDLER(), let pi_flags!: DWORD = 0, let pi_key_context!: LPVOID = LPVOID())
```
<h2 id="func-pvalueALPSTRINTLPVOIDDWORD">func pvalueA(LPSTR,INT,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pv_valuename|LPSTR||
|pv_valuelen|INT||
|pv_value_context|LPVOID||
|pv_type|DWORD||
- 代码

```cj
public pvalueA(let pv_valuename!: LPSTR = LPSTR(), let pv_valuelen!: INT = 0, let pv_value_context!: LPVOID = LPVOID(), let pv_type!: DWORD = 0)
```
<h2 id="func-pvalueWLPWSTRINTLPVOIDDWORD">func pvalueW(LPWSTR,INT,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pv_valuename|LPWSTR||
|pv_valuelen|INT||
|pv_value_context|LPVOID||
|pv_type|DWORD||
- 代码

```cj
public pvalueW(let pv_valuename!: LPWSTR = LPWSTR(), let pv_valuelen!: INT = 0, let pv_value_context!: LPVOID = LPVOID(), let pv_type!: DWORD = 0)
```
<h2 id="func-tagACCELBYTEWORDWORD">func tagACCEL(BYTE,WORD,WORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|fVirt|BYTE||
|key|WORD||
|cmd|WORD||
- 代码

```cj
public tagACCEL(let fVirt: BYTE, let key: WORD, let cmd: WORD)
```
<h2 id="func-val_contextINTLPVOIDLPVOID">func val_context(INT,LPVOID,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|valuelen|INT||
|value_context|LPVOID||
|val_buff_ptr|LPVOID||
- 代码

```cj
public val_context(let valuelen!: INT = 0, let value_context!: LPVOID = LPVOID(), let val_buff_ptr!: LPVOID = LPVOID())
```
<h2 id="func-value_entALPSTRDWORDDWORD_PTRDWORD">func value_entA(LPSTR,DWORD,DWORD_PTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|ve_valuename|LPSTR||
|ve_valuelen|DWORD||
|ve_valueptr|DWORD_PTR||
|ve_type|DWORD||
- 代码

```cj
public value_entA(let ve_valuename!: LPSTR = LPSTR(), let ve_valuelen!: DWORD = 0, let ve_valueptr!: DWORD_PTR = 0, let ve_type!: DWORD = 0)
```
<h2 id="func-value_entWLPWSTRDWORDDWORD_PTRDWORD">func value_entW(LPWSTR,DWORD,DWORD_PTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|ve_valuename|LPWSTR||
|ve_valuelen|DWORD||
|ve_valueptr|DWORD_PTR||
|ve_type|DWORD||
- 代码

```cj
public value_entW(let ve_valuename!: LPWSTR = LPWSTR(), let ve_valuelen!: DWORD = 0, let ve_valueptr!: DWORD_PTR = 0, let ve_type!: DWORD = 0)
```
<h2 id="func-wAbortSystemShutdownALPSTR">func wAbortSystemShutdownA(LPSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
- 代码

```cj
public func wAbortSystemShutdownA(lpMachineName: LPSTR): Bool
```
<h2 id="func-wAbortSystemShutdownWLPWSTR">func wAbortSystemShutdownW(LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
- 代码

```cj
public func wAbortSystemShutdownW(lpMachineName: LPWSTR): Bool
```
<h2 id="func-wActivateKeyboardLayoutHKLUINT">func wActivateKeyboardLayout(HKL,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|Flags|UINT||
- 代码

```cj
public func wActivateKeyboardLayout(hkl: HKL, Flags: UINT): HKL
```
<h2 id="func-wAddClipboardFormatListenerHWND">func wAddClipboardFormatListener(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wAddClipboardFormatListener(hwnd: HWND): Bool
```
<h2 id="func-wAppendMenuHMENUUINTUINT_PTRLPWSTR">func wAppendMenu(HMENU,UINT,UINT_PTR,LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||
- 代码

```cj
public func wAppendMenu(hMenu: HMENU, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```
<h2 id="func-wBeginDeferWindowPosINT">func wBeginDeferWindowPos(INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nNumWindows|INT||
- 代码

```cj
public func wBeginDeferWindowPos(nNumWindows: INT): HDWP
```
<h2 id="func-wCallNextHookExHHOOKINTWPARAMLPARAM">func wCallNextHookEx(HHOOK,INT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hhk|HHOOK||
|nCode|INT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wCallNextHookEx(hhk: HHOOK, nCode: INT, wParam: WPARAM, lParam: LPARAM): LRESULT
```
<h2 id="func-wCallWindowProcWNDPROCHWNDUINTWPARAMLPARAM">func wCallWindowProc(WNDPROC,HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpPrevWndFunc|WNDPROC||
|hWnd|HWND||
|Msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wCallWindowProc(lpPrevWndFunc: WNDPROC, hWnd: HWND, Msg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```
<h2 id="func-wChangeClipboardChainHWNDHWND">func wChangeClipboardChain(HWND,HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndRemove|HWND||
|hWndNewNext|HWND||
- 代码

```cj
public func wChangeClipboardChain(hWndRemove: HWND, hWndNewNext: HWND): Bool
```
<h2 id="func-wChangeMenuHMENUUINTLPWSTRUINTUINT">func wChangeMenu(HMENU,UINT,LPWSTR,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|cmd|UINT||
|lpszNewItem|LPWSTR||
|cmdInsert|UINT||
|flags|UINT||
- 代码

```cj
public func wChangeMenu(hMenu: HMENU, cmd: UINT, lpszNewItem: LPWSTR, cmdInsert: UINT, flags: UINT): Bool
```
<h2 id="func-wCheckForHiberbootPBOOLEANBOOLEAN">func wCheckForHiberboot(PBOOLEAN,BOOLEAN)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pHiberboot|PBOOLEAN||
|bClearFlag|BOOLEAN||
- 代码

```cj
public func wCheckForHiberboot(pHiberboot: PBOOLEAN, bClearFlag: BOOLEAN): DWORD
```
<h2 id="func-wCheckMenuItemHMENUUINTUINT">func wCheckMenuItem(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDCheckItem|UINT||
|uCheck|UINT||
- 代码

```cj
public func wCheckMenuItem(hMenu: HMENU, uIDCheckItem: UINT, uCheck: UINT): DWORD
```
<h2 id="func-wChildWindowFromPointHWNDPOINT">func wChildWindowFromPoint(HWND,POINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndParent|HWND||
|point|POINT||
- 代码

```cj
public func wChildWindowFromPoint(hWndParent: HWND, point: POINT): HWND
```
<h2 id="func-wChildWindowFromPointExHWNDPOINTUINT">func wChildWindowFromPointEx(HWND,POINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|pt|POINT||
|flags|UINT||
- 代码

```cj
public func wChildWindowFromPointEx(hwnd: HWND, pt: POINT, flags: UINT): HWND
```
<h2 id="func-wClientToScreenHWNDLPPOINT">func wClientToScreen(HWND,LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpPoint|LPPOINT||
- 代码

```cj
public func wClientToScreen(hWnd: HWND, lpPoint: LPPOINT): Bool
```
<h2 id="func-wClipCursorLPRECT">func wClipCursor(LPRECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|rECT|LPRECT||
- 代码

```cj
public func wClipCursor(rECT: LPRECT): Bool
```
<h2 id="func-wCloseClipboard">func wCloseClipboard()</h2>


- 代码

```cj
public func wCloseClipboard(): Bool
```
<h2 id="func-wCloseHandleHANDLE">func wCloseHandle(HANDLE)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hObject|HANDLE||
- 代码

```cj
public func wCloseHandle(hObject: HANDLE): Bool
```
<h2 id="func-wCountClipboardFormats">func wCountClipboardFormats()</h2>


- 代码

```cj
public func wCountClipboardFormats(): INT
```
<h2 id="func-wCreateAcceleratorTableLPACCELINT">func wCreateAcceleratorTable(LPACCEL,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|paccel|LPACCEL||
|cAccel|INT||
- 代码

```cj
public func wCreateAcceleratorTable(paccel: LPACCEL, cAccel: INT): HACCEL
```
<h2 id="func-wCreateCaretHWNDHBITMAPINTINT">func wCreateCaret(HWND,HBITMAP,INT,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hBitmap|HBITMAP||
|nWidth|INT||
|nHeight|INT||
- 代码

```cj
public func wCreateCaret(hWnd: HWND, hBitmap: HBITMAP, nWidth: INT, nHeight: INT): Bool
```
<h2 id="func-wCreateMenu">func wCreateMenu()</h2>


- 代码

```cj
public func wCreateMenu(): HMENU
```
<h2 id="func-wCreatePopupMenu">func wCreatePopupMenu()</h2>


- 代码

```cj
public func wCreatePopupMenu(): HMENU
```
<h2 id="func-wCreateThreadLPSECURITY_ATTRIBUTESSIZE_TLPTHREAD_START_ROUTINELPVOIDDWORDLPDWORD">func wCreateThread(LPSECURITY_ATTRIBUTES,SIZE_T,LPTHREAD_START_ROUTINE,LPVOID,DWORD,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpThreadAttributes|LPSECURITY_ATTRIBUTES||
|dwStackSize|SIZE_T||
|lpStartAddress|LPTHREAD_START_ROUTINE||
|lpParameter|LPVOID||
|dwCreationFlags|DWORD||
|lpThreadId|LPDWORD||
- 代码

```cj
public func wCreateThread(lpThreadAttributes: LPSECURITY_ATTRIBUTES, dwStackSize: SIZE_T, lpStartAddress: LPTHREAD_START_ROUTINE, lpParameter: LPVOID, dwCreationFlags: DWORD, lpThreadId: LPDWORD): HANDLE
```
<h2 id="func-wCreateTimerQueueTimerPHANDLEHANDLEWAITORTIMERCALLBACKPVOIDDWORDDWORDULONG">func wCreateTimerQueueTimer(PHANDLE,HANDLE,WAITORTIMERCALLBACK,PVOID,DWORD,DWORD,ULONG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|phNewTimer|PHANDLE||
|TimerQueue|HANDLE||
|Callback|WAITORTIMERCALLBACK||
|Parameter|PVOID||
|DueTime|DWORD||
|Period|DWORD||
|Flags|ULONG||
- 代码

```cj
public func wCreateTimerQueueTimer(phNewTimer: PHANDLE, TimerQueue: HANDLE, Callback: WAITORTIMERCALLBACK, Parameter: PVOID, DueTime: DWORD, Period: DWORD, Flags: ULONG): WINBOOL
```
<h2 id="func-wDefHookProcINTWPARAMLPARAMCPointerHHOOK">func wDefHookProc(INT,WPARAM,LPARAM,CPointer<HHOOK>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nCode|INT||
|wParam|WPARAM||
|lParam|LPARAM||
|phhk|CPointer<HHOOK>||
- 代码

```cj
public func wDefHookProc(nCode: INT, wParam: WPARAM, lParam: LPARAM, phhk: CPointer < HHOOK >): LRESULT
```
<h2 id="func-wDefWindowProcHWNDUINTWPARAMLPARAM">func wDefWindowProc(HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wDefWindowProc(hWnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```
<h2 id="func-wDeferWindowPosHDWPHWNDHWNDINTINTINTINTUINT">func wDeferWindowPos(HDWP,HWND,HWND,INT,INT,INT,INT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWinPosInfo|HDWP||
|hWnd|HWND||
|hWndInsertAfter|HWND||
|x|INT||
|y|INT||
|cx|INT||
|cy|INT||
|uFlags|UINT||
- 代码

```cj
public func wDeferWindowPos(hWinPosInfo: HDWP, hWnd: HWND, hWndInsertAfter: HWND, x: INT, y: INT, cx: INT, cy: INT, uFlags: UINT): HDWP
```
<h2 id="func-wDeleteMenuHMENUUINTUINT">func wDeleteMenu(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
- 代码

```cj
public func wDeleteMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT): Bool
```
<h2 id="func-wDeleteTimerQueueTimerHANDLEHANDLEHANDLE">func wDeleteTimerQueueTimer(HANDLE,HANDLE,HANDLE)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|TimerQueue|HANDLE||
|Timer|HANDLE||
|CompletionEvent|HANDLE||
- 代码

```cj
public func wDeleteTimerQueueTimer(TimerQueue: HANDLE, Timer: HANDLE, CompletionEvent: HANDLE): WINBOOL
```
<h2 id="func-wDestroyAcceleratorTableHACCEL">func wDestroyAcceleratorTable(HACCEL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hAccel|HACCEL||
- 代码

```cj
public func wDestroyAcceleratorTable(hAccel: HACCEL): Bool
```
<h2 id="func-wDestroyCaret">func wDestroyCaret()</h2>


- 代码

```cj
public func wDestroyCaret(): Bool
```
<h2 id="func-wDestroyCursorHCURSOR">func wDestroyCursor(HCURSOR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hCursor|HCURSOR||
- 代码

```cj
public func wDestroyCursor(hCursor: HCURSOR): Bool
```
<h2 id="func-wDestroyIconHICON">func wDestroyIcon(HICON)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hIcon|HICON||
- 代码

```cj
public func wDestroyIcon(hIcon: HICON): Bool
```
<h2 id="func-wDestroyMenuHMENU">func wDestroyMenu(HMENU)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
- 代码

```cj
public func wDestroyMenu(hMenu: HMENU): Bool
```
<h2 id="func-wDestroyWindowHWND">func wDestroyWindow(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wDestroyWindow(hWnd: HWND): Bool
```
<h2 id="func-wDispatchMessageLPMSG">func wDispatchMessage(LPMSG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
- 代码

```cj
public func wDispatchMessage(lpMsg: LPMSG): Bool
```
<h2 id="func-wDrawMenuBarHWND">func wDrawMenuBar(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wDrawMenuBar(hWnd: HWND): Bool
```
<h2 id="func-wEmptyClipboard">func wEmptyClipboard()</h2>


- 代码

```cj
public func wEmptyClipboard(): Bool
```
<h2 id="func-wEnableMenuItemHMENUUINTUINT">func wEnableMenuItem(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDEnableItem|UINT||
|uEnable|UINT||
- 代码

```cj
public func wEnableMenuItem(hMenu: HMENU, uIDEnableItem: UINT, uEnable: UINT): Bool
```
<h2 id="func-wEnableWindowHWNDBool">func wEnableWindow(HWND,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bEnable|Bool||
- 代码

```cj
public func wEnableWindow(hWnd: HWND, bEnable: Bool): Bool
```
<h2 id="func-wEndDeferWindowPosHDWP">func wEndDeferWindowPos(HDWP)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWinPosInfo|HDWP||
- 代码

```cj
public func wEndDeferWindowPos(hWinPosInfo: HDWP): Bool
```
<h2 id="func-wEndMenu">func wEndMenu()</h2>


- 代码

```cj
public func wEndMenu(): Bool
```
<h2 id="func-wEnumClipboardFormatsUINT">func wEnumClipboardFormats(UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|format|UINT||
- 代码

```cj
public func wEnumClipboardFormats(format: UINT): UINT
```
<h2 id="func-wEnumDisplayMonitorsHDCLPCRECTCFuncHMONITORHDCLPRECTLPARAM-WINBOOLLPARAM">func wEnumDisplayMonitors(HDC,LPCRECT,CFunc<(HMONITOR,HDC,LPRECT,LPARAM)->WINBOOL>,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hdc|HDC||
|lprcClip|LPCRECT||
|lpfnEnum|CFunc<(HMONITOR,HDC,LPRECT,LPARAM)->WINBOOL>||
|dwData|LPARAM||
- 代码

```cj
public func wEnumDisplayMonitors(hdc: HDC, lprcClip: LPCRECT, lpfnEnum: CFunc <(HMONITOR, HDC, LPRECT, LPARAM) -> WINBOOL >, dwData: LPARAM): Bool
```
<h2 id="func-wExitThreadDWORD">func wExitThread(DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwExitCode|DWORD||
- 代码

```cj
public func wExitThread(dwExitCode: DWORD): Unit
```
<h2 id="func-wFlashWindowHWNDBool">func wFlashWindow(HWND,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bInvert|Bool||
- 代码

```cj
public func wFlashWindow(hWnd: HWND, bInvert: Bool): Bool
```
<h2 id="func-wFlashWindowExFLASHWINFO">func wFlashWindowEx(FLASHWINFO)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pfwi|FLASHWINFO||
- 代码

```cj
public func wFlashWindowEx(pfwi: FLASHWINFO): Bool
```
<h2 id="func-wGetActiveWindow">func wGetActiveWindow()</h2>


- 代码

```cj
public func wGetActiveWindow(): HWND
```
<h2 id="func-wGetAsyncKeyStateINT">func wGetAsyncKeyState(INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|vKey|INT||
- 代码

```cj
public func wGetAsyncKeyState(vKey: INT): SHORT
```
<h2 id="func-wGetCapture">func wGetCapture()</h2>


- 代码

```cj
public func wGetCapture(): HWND
```
<h2 id="func-wGetCaretBlinkTime">func wGetCaretBlinkTime()</h2>


- 代码

```cj
public func wGetCaretBlinkTime(): UINT
```
<h2 id="func-wGetCaretPosLPPOINT">func wGetCaretPos(LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpPoint|LPPOINT||
- 代码

```cj
public func wGetCaretPos(lpPoint: LPPOINT): Bool
```
<h2 id="func-wGetClassInfoExHINSTANCELPCWSTRLPWNDCLASSEXW">func wGetClassInfoEx(HINSTANCE,LPCWSTR,LPWNDCLASSEXW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hInstance|HINSTANCE||
|lpszClass|LPCWSTR||
|lpwcx|LPWNDCLASSEXW||
- 代码

```cj
public func wGetClassInfoEx(hInstance: HINSTANCE, lpszClass: LPCWSTR, lpwcx: LPWNDCLASSEXW): Bool
```
<h2 id="func-wGetClassLongHWNDINT">func wGetClassLong(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetClassLong(hWnd: HWND, nIndex: INT): DWORD
```
<h2 id="func-wGetClassLongPtrHWNDINT">func wGetClassLongPtr(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetClassLongPtr(hWnd: HWND, nIndex: INT): ULONG_PTR
```
<h2 id="func-wGetClassWordHWNDINT">func wGetClassWord(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetClassWord(hWnd: HWND, nIndex: INT): WORD
```
<h2 id="func-wGetClientRectHWNDLPRECT">func wGetClientRect(HWND,LPRECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpRect|LPRECT||
- 代码

```cj
public func wGetClientRect(hWnd: HWND, lpRect: LPRECT): Bool
```
<h2 id="func-wGetClipCursorLPRECT">func wGetClipCursor(LPRECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpRect|LPRECT||
- 代码

```cj
public func wGetClipCursor(lpRect: LPRECT): Bool
```
<h2 id="func-wGetClipboardDataUINT">func wGetClipboardData(UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|uFormat|UINT||
- 代码

```cj
public func wGetClipboardData(uFormat: UINT): HANDLE
```
<h2 id="func-wGetClipboardFormatNameWUINTLPWSTRINT">func wGetClipboardFormatNameW(UINT,LPWSTR,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|format|UINT||
|lpszFormatName|LPWSTR||
|cchMaxCount|INT||
- 代码

```cj
public func wGetClipboardFormatNameW(format: UINT, lpszFormatName: LPWSTR, cchMaxCount: INT): INT
```
<h2 id="func-wGetClipboardOwner">func wGetClipboardOwner()</h2>


- 代码

```cj
public func wGetClipboardOwner(): HWND
```
<h2 id="func-wGetClipboardSequenceNumber">func wGetClipboardSequenceNumber()</h2>


- 代码

```cj
public func wGetClipboardSequenceNumber(): DWORD
```
<h2 id="func-wGetClipboardViewer">func wGetClipboardViewer()</h2>


- 代码

```cj
public func wGetClipboardViewer(): HWND
```
<h2 id="func-wGetConsoleWindow">func wGetConsoleWindow()</h2>


- 代码

```cj
public func wGetConsoleWindow(): HWND
```
<h2 id="func-wGetCurrentProcess">func wGetCurrentProcess()</h2>


- 代码

```cj
public func wGetCurrentProcess(): HANDLE
```
<h2 id="func-wGetCurrentProcessId">func wGetCurrentProcessId()</h2>


- 代码

```cj
public func wGetCurrentProcessId(): DWORD
```
<h2 id="func-wGetCurrentThread">func wGetCurrentThread()</h2>


- 代码

```cj
public func wGetCurrentThread(): HANDLE
```
<h2 id="func-wGetCurrentThreadId">func wGetCurrentThreadId()</h2>


- 代码

```cj
public func wGetCurrentThreadId(): DWORD
```
<h2 id="func-wGetCursor">func wGetCursor()</h2>


- 代码

```cj
public func wGetCursor(): HCURSOR
```
<h2 id="func-wGetCursorPosLPPOINT">func wGetCursorPos(LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpPoint|LPPOINT||
- 代码

```cj
public func wGetCursorPos(lpPoint: LPPOINT): Bool
```
<h2 id="func-wGetDCExHWNDHRGNDWORD">func wGetDCEx(HWND,HRGN,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hrgnClip|HRGN||
|flags|DWORD||
- 代码

```cj
public func wGetDCEx(hWnd: HWND, hrgnClip: HRGN, flags: DWORD): HDC
```
<h2 id="func-wGetDesktopWindow">func wGetDesktopWindow()</h2>


- 代码

```cj
public func wGetDesktopWindow(): HWND
```
<h2 id="func-wGetFileAttributesLPCWSTR">func wGetFileAttributes(LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpFileName|LPCWSTR||
- 代码

```cj
public func wGetFileAttributes(lpFileName: LPCWSTR): DWORD
```
<h2 id="func-wGetFocus">func wGetFocus()</h2>


- 代码

```cj
public func wGetFocus(): HWND
```
<h2 id="func-wGetKeyStateINT">func wGetKeyState(INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nVirtKey|INT||
- 代码

```cj
public func wGetKeyState(nVirtKey: INT): SHORT
```
<h2 id="func-wGetKeyboardLayoutDWORD">func wGetKeyboardLayout(DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||
- 代码

```cj
public func wGetKeyboardLayout(idThread: DWORD): HKL
```
<h2 id="func-wGetKeyboardLayoutListINTCPointerHKL">func wGetKeyboardLayoutList(INT,CPointer<HKL>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nBuff|INT||
|lpList|CPointer<HKL>||
- 代码

```cj
public func wGetKeyboardLayoutList(nBuff: INT, lpList: CPointer < HKL >): INT
```
<h2 id="func-wGetKeyboardLayoutNameALPSTR">func wGetKeyboardLayoutNameA(LPSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPSTR||
- 代码

```cj
public func wGetKeyboardLayoutNameA(pwszKLID: LPSTR): Bool
```
<h2 id="func-wGetKeyboardLayoutNameWLPWSTR">func wGetKeyboardLayoutNameW(LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPWSTR||
- 代码

```cj
public func wGetKeyboardLayoutNameW(pwszKLID: LPWSTR): Bool
```
<h2 id="func-wGetKeyboardStatePBYTE">func wGetKeyboardState(PBYTE)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpKeyState|PBYTE||
- 代码

```cj
public func wGetKeyboardState(lpKeyState: PBYTE): Bool
```
<h2 id="func-wGetLParamXInt64">func wGetLParamX(Int64)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|l|Int64||
- 代码

```cj
public func wGetLParamX(l: Int64): Int32
```
<h2 id="func-wGetLParamYInt64">func wGetLParamY(Int64)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|l|Int64||
- 代码

```cj
public func wGetLParamY(l: Int64): Int32
```
<h2 id="func-wGetLastError">func wGetLastError()</h2>


- 代码

```cj
public func wGetLastError(): UInt32
```
<h2 id="func-wGetMenuHWND">func wGetMenu(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wGetMenu(hWnd: HWND): HMENU
```
<h2 id="func-wGetMenuCheckMarkDimensions">func wGetMenuCheckMarkDimensions()</h2>


- 代码

```cj
public func wGetMenuCheckMarkDimensions(): LONG
```
<h2 id="func-wGetMenuDefaultItemHMENUUINTUINT">func wGetMenuDefaultItem(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|fByPos|UINT||
|gmdiFlags|UINT||
- 代码

```cj
public func wGetMenuDefaultItem(hMenu: HMENU, fByPos: UINT, gmdiFlags: UINT): UINT
```
<h2 id="func-wGetMenuInfoHMENULPMENUINFO">func wGetMenuInfo(HMENU,LPMENUINFO)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|unnamedParam1|HMENU||
|unnamedParam2|LPMENUINFO||
- 代码

```cj
public func wGetMenuInfo(unnamedParam1: HMENU, unnamedParam2: LPMENUINFO): Bool
```
<h2 id="func-wGetMenuItemCountHMENU">func wGetMenuItemCount(HMENU)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
- 代码

```cj
public func wGetMenuItemCount(hMenu: HMENU): INT
```
<h2 id="func-wGetMenuItemIDHMENUINT">func wGetMenuItemID(HMENU,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|nPos|INT||
- 代码

```cj
public func wGetMenuItemID(hMenu: HMENU, nPos: INT): UINT
```
<h2 id="func-wGetMenuItemInfoHMENUUINTInt32LPMENUITEMINFOW">func wGetMenuItemInfo(HMENU,UINT,Int32,LPMENUITEMINFOW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPosition|Int32||
|lpmii|LPMENUITEMINFOW||
- 代码

```cj
public func wGetMenuItemInfo(hmenu: HMENU, item: UINT, fByPosition: Int32, lpmii: LPMENUITEMINFOW): Bool
```
<h2 id="func-wGetMenuItemRectHWNDHMENUUINTLPRECT">func wGetMenuItemRect(HWND,HMENU,UINT,LPRECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|uItem|UINT||
|lprcItem|LPRECT||
- 代码

```cj
public func wGetMenuItemRect(hWnd: HWND, hMenu: HMENU, uItem: UINT, lprcItem: LPRECT): Bool
```
<h2 id="func-wGetMenuStateHMENUUINTUINT">func wGetMenuState(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uId|UINT||
|uFlags|UINT||
- 代码

```cj
public func wGetMenuState(hMenu: HMENU, uId: UINT, uFlags: UINT): UINT
```
<h2 id="func-wGetMenuStringHMENUUINTLPWSTRINTUINT">func wGetMenuString(HMENU,UINT,LPWSTR,INT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDItem|UINT||
|lpString|LPWSTR||
|cchMax|INT||
|flags|UINT||
- 代码

```cj
public func wGetMenuString(hMenu: HMENU, uIDItem: UINT, lpString: LPWSTR, cchMax: INT, flags: UINT): INT
```
<h2 id="func-wGetMessageLPMSGHWNDUINTUINT">func wGetMessage(LPMSG,HWND,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
|hWnd|HWND||
|wMsgFilterMin|UINT||
|wMsgFilterMax|UINT||
- 代码

```cj
public func wGetMessage(lpMsg: LPMSG, hWnd: HWND, wMsgFilterMin: UINT, wMsgFilterMax: UINT): Int32
```
<h2 id="func-wGetModuleHandleWLPCWSTR">func wGetModuleHandleW(LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpModuleName|LPCWSTR||
- 代码

```cj
public func wGetModuleHandleW(lpModuleName: LPCWSTR): HMODULE
```
<h2 id="func-wGetMonitorInfoWHMONITORLPMONITORINFO">func wGetMonitorInfoW(HMONITOR,LPMONITORINFO)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMonitor|HMONITOR||
|lpmi|LPMONITORINFO||
- 代码

```cj
public func wGetMonitorInfoW(hMonitor: HMONITOR, lpmi: LPMONITORINFO): Bool
```
<h2 id="func-wGetNextDlgGroupItemHWNDHWNDBool">func wGetNextDlgGroupItem(HWND,HWND,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|hCtl|HWND||
|bPrevious|Bool||
- 代码

```cj
public func wGetNextDlgGroupItem(hDlg: HWND, hCtl: HWND, bPrevious: Bool): HWND
```
<h2 id="func-wGetNextDlgTabItemHWNDHWNDBool">func wGetNextDlgTabItem(HWND,HWND,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|hCtl|HWND||
|bPrevious|Bool||
- 代码

```cj
public func wGetNextDlgTabItem(hDlg: HWND, hCtl: HWND, bPrevious: Bool): HWND
```
<h2 id="func-wGetOpenClipboardWindow">func wGetOpenClipboardWindow()</h2>


- 代码

```cj
public func wGetOpenClipboardWindow(): HWND
```
<h2 id="func-wGetParentHWND">func wGetParent(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wGetParent(hWnd: HWND): HWND
```
<h2 id="func-wGetPriorityClipboardFormatCPointerUINTINT">func wGetPriorityClipboardFormat(CPointer<UINT>,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|paFormatPriorityList|CPointer<UINT>||
|cFormats|INT||
- 代码

```cj
public func wGetPriorityClipboardFormat(paFormatPriorityList: CPointer < UINT >, cFormats: INT): INT
```
<h2 id="func-wGetSubMenuHMENUINT">func wGetSubMenu(HMENU,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|nPos|INT||
- 代码

```cj
public func wGetSubMenu(hMenu: HMENU, nPos: INT): HMENU
```
<h2 id="func-wGetSystemMenuHWNDBool">func wGetSystemMenu(HWND,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bRevert|Bool||
- 代码

```cj
public func wGetSystemMenu(hWnd: HWND, bRevert: Bool): HMENU
```
<h2 id="func-wGetUpdatedClipboardFormatsPUINTUINTPUINT">func wGetUpdatedClipboardFormats(PUINT,UINT,PUINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpuiFormats|PUINT||
|cFormats|UINT||
|pcFormatsOut|PUINT||
- 代码

```cj
public func wGetUpdatedClipboardFormats(lpuiFormats: PUINT, cFormats: UINT, pcFormatsOut: PUINT): Bool
```
<h2 id="func-wGetWindowDCHWND">func wGetWindowDC(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wGetWindowDC(hWnd: HWND): HDC
```
<h2 id="func-wGetWindowLongHWNDINT">func wGetWindowLong(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetWindowLong(hWnd: HWND, nIndex: INT): LONG
```
<h2 id="func-wGetWindowLongPtrHWNDINT">func wGetWindowLongPtr(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetWindowLongPtr(hWnd: HWND, nIndex: INT): LONG_PTR
```
<h2 id="func-wGetWindowRectHWNDLPRECT">func wGetWindowRect(HWND,LPRECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpRect|LPRECT||
- 代码

```cj
public func wGetWindowRect(hWnd: HWND, lpRect: LPRECT): Bool
```
<h2 id="func-wGetWindowWordHWNDINT">func wGetWindowWord(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
- 代码

```cj
public func wGetWindowWord(hWnd: HWND, nIndex: INT): WORD
```
<h2 id="func-wGlobalAllocUINTSIZE_T">func wGlobalAlloc(UINT,SIZE_T)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|uFlags|UINT||
|dwBytes|SIZE_T||
- 代码

```cj
public func wGlobalAlloc(uFlags: UINT, dwBytes: SIZE_T): HGLOBAL
```
<h2 id="func-wGlobalFreeHGLOBAL">func wGlobalFree(HGLOBAL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
- 代码

```cj
public func wGlobalFree(hMem: HGLOBAL): HGLOBAL
```
<h2 id="func-wGlobalLockHGLOBAL">func wGlobalLock(HGLOBAL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
- 代码

```cj
public func wGlobalLock(hMem: HGLOBAL): LPVOID
```
<h2 id="func-wGlobalReAllocHGLOBALSIZE_TUINT">func wGlobalReAlloc(HGLOBAL,SIZE_T,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
|dwBytes|SIZE_T||
|uFlags|UINT||
- 代码

```cj
public func wGlobalReAlloc(hMem: HGLOBAL, dwBytes: SIZE_T, uFlags: UINT): HGLOBAL
```
<h2 id="func-wGlobalSizeHGLOBAL">func wGlobalSize(HGLOBAL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
- 代码

```cj
public func wGlobalSize(hMem: HGLOBAL): SIZE_T
```
<h2 id="func-wGlobalUnlockHGLOBAL">func wGlobalUnlock(HGLOBAL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
- 代码

```cj
public func wGlobalUnlock(hMem: HGLOBAL): Bool
```
<h2 id="func-wHideCaretHWND">func wHideCaret(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wHideCaret(hWnd: HWND): Bool
```
<h2 id="func-wHiliteMenuItemHWNDHMENUUINTUINT">func wHiliteMenuItem(HWND,HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|uIDHiliteItem|UINT||
|uHilite|UINT||
- 代码

```cj
public func wHiliteMenuItem(hWnd: HWND, hMenu: HMENU, uIDHiliteItem: UINT, uHilite: UINT): Bool
```
<h2 id="func-wInitiateShutdownALPSTRLPSTRDWORDDWORDDWORD">func wInitiateShutdownA(LPSTR,LPSTR,DWORD,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwGracePeriod|DWORD||
|dwShutdownFlags|DWORD||
|dwReason|DWORD||
- 代码

```cj
public func wInitiateShutdownA(lpMachineName: LPSTR, lpMessage: LPSTR, dwGracePeriod: DWORD, dwShutdownFlags: DWORD, dwReason: DWORD): DWORD
```
<h2 id="func-wInitiateShutdownWLPWSTRLPWSTRDWORDDWORDDWORD">func wInitiateShutdownW(LPWSTR,LPWSTR,DWORD,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwGracePeriod|DWORD||
|dwShutdownFlags|DWORD||
|dwReason|DWORD||
- 代码

```cj
public func wInitiateShutdownW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwGracePeriod: DWORD, dwShutdownFlags: DWORD, dwReason: DWORD): DWORD
```
<h2 id="func-wInitiateSystemShutdownALPSTRLPSTRDWORDBoolBool">func wInitiateSystemShutdownA(LPSTR,LPSTR,DWORD,Bool,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
- 代码

```cj
public func wInitiateSystemShutdownA(lpMachineName: LPSTR, lpMessage: LPSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool): Bool
```
<h2 id="func-wInitiateSystemShutdownExALPSTRLPSTRDWORDBoolBoolDWORD">func wInitiateSystemShutdownExA(LPSTR,LPSTR,DWORD,Bool,Bool,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
|dwReason|DWORD||
- 代码

```cj
public func wInitiateSystemShutdownExA(lpMachineName: LPSTR, lpMessage: LPSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool, dwReason: DWORD): Bool
```
<h2 id="func-wInitiateSystemShutdownExWLPWSTRLPWSTRDWORDBoolBoolDWORD">func wInitiateSystemShutdownExW(LPWSTR,LPWSTR,DWORD,Bool,Bool,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
|dwReason|DWORD||
- 代码

```cj
public func wInitiateSystemShutdownExW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool, dwReason: DWORD): Bool
```
<h2 id="func-wInitiateSystemShutdownWLPWSTRLPWSTRDWORDBoolBool">func wInitiateSystemShutdownW(LPWSTR,LPWSTR,DWORD,Bool,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
- 代码

```cj
public func wInitiateSystemShutdownW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool): Bool
```
<h2 id="func-wInsertMenuHMENUUINTUINTUINT_PTRLPWSTR">func wInsertMenu(HMENU,UINT,UINT,UINT_PTR,LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||
- 代码

```cj
public func wInsertMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```
<h2 id="func-wInsertMenuItemHMENUUINTInt32LPCMENUITEMINFOW">func wInsertMenuItem(HMENU,UINT,Int32,LPCMENUITEMINFOW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPosition|Int32||
|lpmi|LPCMENUITEMINFOW||
- 代码

```cj
public func wInsertMenuItem(hmenu: HMENU, item: UINT, fByPosition: Int32, lpmi: LPCMENUITEMINFOW): Bool
```
<h2 id="func-wIsChildHWNDHWND">func wIsChild(HWND,HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndParent|HWND||
|hWnd|HWND||
- 代码

```cj
public func wIsChild(hWndParent: HWND, hWnd: HWND): Bool
```
<h2 id="func-wIsClipboardFormatAvailableUINT">func wIsClipboardFormatAvailable(UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|format|UINT||
- 代码

```cj
public func wIsClipboardFormatAvailable(format: UINT): Bool
```
<h2 id="func-wIsDialogMessageHWNDLPMSG">func wIsDialogMessage(HWND,LPMSG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|lpMsg|LPMSG||
- 代码

```cj
public func wIsDialogMessage(hDlg: HWND, lpMsg: LPMSG): Bool
```
<h2 id="func-wIsWindowHWND">func wIsWindow(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wIsWindow(hwnd: HWND): Bool
```
<h2 id="func-wIsWindowEnabledHWND">func wIsWindowEnabled(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wIsWindowEnabled(hWnd: HWND): Bool
```
<h2 id="func-wIsWindowVisibleHWND">func wIsWindowVisible(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wIsWindowVisible(hWnd: HWND): Bool
```
<h2 id="func-wKillTimerHWNDUINT_PTR">func wKillTimer(HWND,UINT_PTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|uIDEvent|UINT_PTR||
- 代码

```cj
public func wKillTimer(hWnd: HWND, uIDEvent: UINT_PTR): Bool
```
<h2 id="func-wLoadImageHINSTANCELPCWSTRUINTINTINTUINT">func wLoadImage(HINSTANCE,LPCWSTR,UINT,INT,INT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hInst|HINSTANCE||
|name|LPCWSTR||
|typeVal|UINT||
|cx|INT||
|cy|INT||
|fuLoad|UINT||
- 代码

```cj
public func wLoadImage(hInst: HINSTANCE, name: LPCWSTR, typeVal: UINT, cx: INT, cy: INT, fuLoad: UINT): HANDLE
```
<h2 id="func-wLoadKeyboardLayoutALPCSTRUINT">func wLoadKeyboardLayoutA(LPCSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPCSTR||
|Flags|UINT||
- 代码

```cj
public func wLoadKeyboardLayoutA(pwszKLID: LPCSTR, Flags: UINT): HKL
```
<h2 id="func-wLoadKeyboardLayoutWLPCWSTRUINT">func wLoadKeyboardLayoutW(LPCWSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPCWSTR||
|Flags|UINT||
- 代码

```cj
public func wLoadKeyboardLayoutW(pwszKLID: LPCWSTR, Flags: UINT): HKL
```
<h2 id="func-wLocalReAllocHLOCALSIZE_TUINT">func wLocalReAlloc(HLOCAL,SIZE_T,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMem|HLOCAL||
|uBytes|SIZE_T||
|uFlags|UINT||
- 代码

```cj
public func wLocalReAlloc(hMem: HLOCAL, uBytes: SIZE_T, uFlags: UINT): HLOCAL
```
<h2 id="func-wMapWindowPointsHWNDHWNDLPPOINTUINT">func wMapWindowPoints(HWND,HWND,LPPOINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndFrom|HWND||
|hWndTo|HWND||
|lpPoints|LPPOINT||
|cPoints|UINT||
- 代码

```cj
public func wMapWindowPoints(hWndFrom: HWND, hWndTo: HWND, lpPoints: LPPOINT, cPoints: UINT): INT
```
<h2 id="func-wMemcpyCPointerUnitCPointerUnitSIZE_T">func wMemcpy(CPointer<Unit>,CPointer<Unit>,SIZE_T)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Src|CPointer<Unit>||
|_Size|SIZE_T||
- 代码

```cj
public func wMemcpy(_Dst: CPointer < Unit >, _Src: CPointer < Unit >, _Size: SIZE_T): CPointer < Unit >
```
<h2 id="func-wMemmoveCPointerUnitCPointerUnitSIZE_T">func wMemmove(CPointer<Unit>,CPointer<Unit>,SIZE_T)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Src|CPointer<Unit>||
|_Size|SIZE_T||
- 代码

```cj
public func wMemmove(_Dst: CPointer < Unit >, _Src: CPointer < Unit >, _Size: SIZE_T): CPointer < Unit >
```
<h2 id="func-wMemsetCPointerUnitINTSIZE_T">func wMemset(CPointer<Unit>,INT,SIZE_T)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Val|INT||
|_Size|SIZE_T||
- 代码

```cj
public func wMemset(_Dst: CPointer < Unit >, _Val: INT, _Size: SIZE_T): CPointer < Unit >
```
<h2 id="func-wMenuItemFromPointHWNDHMENUPOINT">func wMenuItemFromPoint(HWND,HMENU,POINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|ptScreen|POINT||
- 代码

```cj
public func wMenuItemFromPoint(hWnd: HWND, hMenu: HMENU, ptScreen: POINT): INT
```
<h2 id="func-wModifyMenuHMENUUINTUINTUINT_PTRLPWSTR">func wModifyMenu(HMENU,UINT,UINT,UINT_PTR,LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMnu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||
- 代码

```cj
public func wModifyMenu(hMnu: HMENU, uPosition: UINT, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```
<h2 id="func-wMoveWindowHWNDINTINTINTINTBool">func wMoveWindow(HWND,INT,INT,INT,INT,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|x|INT||
|y|INT||
|nWidth|INT||
|nHeight|INT||
|bRepaint|Bool||
- 代码

```cj
public func wMoveWindow(hWnd: HWND, x: INT, y: INT, nWidth: INT, nHeight: INT, bRepaint: Bool): Bool
```
<h2 id="func-wOpenClipboardHWND">func wOpenClipboard(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndNewOwner|HWND||
- 代码

```cj
public func wOpenClipboard(hWndNewOwner: HWND): Bool
```
<h2 id="func-wPeekMessageLPMSGHWNDUINTUINTUINT">func wPeekMessage(LPMSG,HWND,UINT,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
|hWnd|HWND||
|wMsgFilterMin|UINT||
|wMsgFilterMax|UINT||
|wRemoveMsg|UINT||
- 代码

```cj
public func wPeekMessage(lpMsg: LPMSG, hWnd: HWND, wMsgFilterMin: UINT, wMsgFilterMax: UINT, wRemoveMsg: UINT): Bool
```
<h2 id="func-wPostMessageWHWNDUINTWPARAMLPARAM">func wPostMessageW(HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wPostMessageW(hwnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```
<h2 id="func-wPtInRectLPCRECTPOINT">func wPtInRect(LPCRECT,POINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lprc|LPCRECT||
|pt|POINT||
- 代码

```cj
public func wPtInRect(lprc: LPCRECT, pt: POINT): Bool
```
<h2 id="func-wRegCloseKeyHKEY">func wRegCloseKey(HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
- 代码

```cj
public func wRegCloseKey(hKey: HKEY): LONG
```
<h2 id="func-wRegConnectRegistryALPCSTRHKEYPHKEY">func wRegConnectRegistryA(LPCSTR,HKEY,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCSTR||
|hKey|HKEY||
|phkResult|PHKEY||
- 代码

```cj
public func wRegConnectRegistryA(lpMachineName: LPCSTR, hKey: HKEY, phkResult: PHKEY): LONG
```
<h2 id="func-wRegConnectRegistryExALPCSTRHKEYULONGPHKEY">func wRegConnectRegistryExA(LPCSTR,HKEY,ULONG,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCSTR||
|hKey|HKEY||
|Flags|ULONG||
|phkResult|PHKEY||
- 代码

```cj
public func wRegConnectRegistryExA(lpMachineName: LPCSTR, hKey: HKEY, Flags: ULONG, phkResult: PHKEY): LONG
```
<h2 id="func-wRegConnectRegistryExWLPCWSTRHKEYULONGPHKEY">func wRegConnectRegistryExW(LPCWSTR,HKEY,ULONG,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCWSTR||
|hKey|HKEY||
|Flags|ULONG||
|phkResult|PHKEY||
- 代码

```cj
public func wRegConnectRegistryExW(lpMachineName: LPCWSTR, hKey: HKEY, Flags: ULONG, phkResult: PHKEY): LONG
```
<h2 id="func-wRegConnectRegistryWLPCWSTRHKEYPHKEY">func wRegConnectRegistryW(LPCWSTR,HKEY,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCWSTR||
|hKey|HKEY||
|phkResult|PHKEY||
- 代码

```cj
public func wRegConnectRegistryW(lpMachineName: LPCWSTR, hKey: HKEY, phkResult: PHKEY): LONG
```
<h2 id="func-wRegCopyTreeAHKEYLPCSTRHKEY">func wRegCopyTreeA(HKEY,LPCSTR,HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKeySrc|HKEY||
|lpSubKey|LPCSTR||
|hKeyDest|HKEY||
- 代码

```cj
public func wRegCopyTreeA(hKeySrc: HKEY, lpSubKey: LPCSTR, hKeyDest: HKEY): LONG
```
<h2 id="func-wRegCopyTreeWHKEYLPCWSTRHKEY">func wRegCopyTreeW(HKEY,LPCWSTR,HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKeySrc|HKEY||
|lpSubKey|LPCWSTR||
|hKeyDest|HKEY||
- 代码

```cj
public func wRegCopyTreeW(hKeySrc: HKEY, lpSubKey: LPCWSTR, hKeyDest: HKEY): LONG
```
<h2 id="func-wRegCreateKeyAHKEYLPCSTRPHKEY">func wRegCreateKeyA(HKEY,LPCSTR,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|phkResult|PHKEY||
- 代码

```cj
public func wRegCreateKeyA(hKey: HKEY, lpSubKey: LPCSTR, phkResult: PHKEY): LONG
```
<h2 id="func-wRegCreateKeyExAHKEYLPCSTRDWORDLPSTRDWORDREGSAMLPSECURITY_ATTRIBUTESPHKEYLPDWORD">func wRegCreateKeyExA(HKEY,LPCSTR,DWORD,LPSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|Reserved|DWORD||
|lpClass|LPSTR||
|dwOptions|DWORD||
|samDesired|REGSAM||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|phkResult|PHKEY||
|lpdwDisposition|LPDWORD||
- 代码

```cj
public func wRegCreateKeyExA(hKey: HKEY, lpSubKey: LPCSTR, Reserved: DWORD, lpClass: LPSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD): LONG
```
<h2 id="func-wRegCreateKeyExWHKEYLPCWSTRDWORDLPWSTRDWORDREGSAMLPSECURITY_ATTRIBUTESPHKEYLPDWORD">func wRegCreateKeyExW(HKEY,LPCWSTR,DWORD,LPWSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|Reserved|DWORD||
|lpClass|LPWSTR||
|dwOptions|DWORD||
|samDesired|REGSAM||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|phkResult|PHKEY||
|lpdwDisposition|LPDWORD||
- 代码

```cj
public func wRegCreateKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, Reserved: DWORD, lpClass: LPWSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD): LONG
```
<h2 id="func-wRegCreateKeyTransactedAHKEYLPCSTRDWORDLPSTRDWORDREGSAMLPSECURITY_ATTRIBUTESPHKEYLPDWORDHANDLEPVOID">func wRegCreateKeyTransactedA(HKEY,LPCSTR,DWORD,LPSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|Reserved|DWORD||
|lpClass|LPSTR||
|dwOptions|DWORD||
|samDesired|REGSAM||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|phkResult|PHKEY||
|lpdwDisposition|LPDWORD||
|hTransaction|HANDLE||
|pExtendedParemeter|PVOID||
- 代码

```cj
public func wRegCreateKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, Reserved: DWORD, lpClass: LPSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD, hTransaction: HANDLE, pExtendedParemeter: PVOID): LONG
```
<h2 id="func-wRegCreateKeyTransactedWHKEYLPCWSTRDWORDLPWSTRDWORDREGSAMLPSECURITY_ATTRIBUTESPHKEYLPDWORDHANDLEPVOID">func wRegCreateKeyTransactedW(HKEY,LPCWSTR,DWORD,LPWSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|Reserved|DWORD||
|lpClass|LPWSTR||
|dwOptions|DWORD||
|samDesired|REGSAM||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|phkResult|PHKEY||
|lpdwDisposition|LPDWORD||
|hTransaction|HANDLE||
|pExtendedParemeter|PVOID||
- 代码

```cj
public func wRegCreateKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, Reserved: DWORD, lpClass: LPWSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD, hTransaction: HANDLE, pExtendedParemeter: PVOID): LONG
```
<h2 id="func-wRegCreateKeyWHKEYLPCWSTRPHKEY">func wRegCreateKeyW(HKEY,LPCWSTR,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|phkResult|PHKEY||
- 代码

```cj
public func wRegCreateKeyW(hKey: HKEY, lpSubKey: LPCWSTR, phkResult: PHKEY): LONG
```
<h2 id="func-wRegDeleteKeyAHKEYLPCSTR">func wRegDeleteKeyA(HKEY,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
- 代码

```cj
public func wRegDeleteKeyA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```
<h2 id="func-wRegDeleteKeyExAHKEYLPCSTRREGSAMDWORD">func wRegDeleteKeyExA(HKEY,LPCSTR,REGSAM,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
- 代码

```cj
public func wRegDeleteKeyExA(hKey: HKEY, lpSubKey: LPCSTR, samDesired: REGSAM, Reserved: DWORD): LONG
```
<h2 id="func-wRegDeleteKeyExWHKEYLPCWSTRREGSAMDWORD">func wRegDeleteKeyExW(HKEY,LPCWSTR,REGSAM,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
- 代码

```cj
public func wRegDeleteKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, samDesired: REGSAM, Reserved: DWORD): LONG
```
<h2 id="func-wRegDeleteKeyTransactedAHKEYLPCSTRREGSAMDWORDHANDLEPVOID">func wRegDeleteKeyTransactedA(HKEY,LPCSTR,REGSAM,DWORD,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||
- 代码

```cj
public func wRegDeleteKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, samDesired: REGSAM, Reserved: DWORD, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```
<h2 id="func-wRegDeleteKeyTransactedWHKEYLPCWSTRREGSAMDWORDHANDLEPVOID">func wRegDeleteKeyTransactedW(HKEY,LPCWSTR,REGSAM,DWORD,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||
- 代码

```cj
public func wRegDeleteKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, samDesired: REGSAM, Reserved: DWORD, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```
<h2 id="func-wRegDeleteKeyValueAHKEYLPCSTRLPCSTR">func wRegDeleteKeyValueA(HKEY,LPCSTR,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpValueName|LPCSTR||
- 代码

```cj
public func wRegDeleteKeyValueA(hKey: HKEY, lpSubKey: LPCSTR, lpValueName: LPCSTR): LONG
```
<h2 id="func-wRegDeleteKeyValueWHKEYLPCWSTRLPCWSTR">func wRegDeleteKeyValueW(HKEY,LPCWSTR,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpValueName|LPCWSTR||
- 代码

```cj
public func wRegDeleteKeyValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpValueName: LPCWSTR): LONG
```
<h2 id="func-wRegDeleteKeyWHKEYLPCWSTR">func wRegDeleteKeyW(HKEY,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
- 代码

```cj
public func wRegDeleteKeyW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```
<h2 id="func-wRegDeleteTreeAHKEYLPCSTR">func wRegDeleteTreeA(HKEY,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
- 代码

```cj
public func wRegDeleteTreeA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```
<h2 id="func-wRegDeleteTreeWHKEYLPCWSTR">func wRegDeleteTreeW(HKEY,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
- 代码

```cj
public func wRegDeleteTreeW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```
<h2 id="func-wRegDeleteValueAHKEYLPCSTR">func wRegDeleteValueA(HKEY,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||
- 代码

```cj
public func wRegDeleteValueA(hKey: HKEY, lpValueName: LPCSTR): LONG
```
<h2 id="func-wRegDeleteValueWHKEYLPCWSTR">func wRegDeleteValueW(HKEY,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||
- 代码

```cj
public func wRegDeleteValueW(hKey: HKEY, lpValueName: LPCWSTR): LONG
```
<h2 id="func-wRegDisablePredefinedCache">func wRegDisablePredefinedCache()</h2>


- 代码

```cj
public func wRegDisablePredefinedCache(): LONG
```
<h2 id="func-wRegDisablePredefinedCacheEx">func wRegDisablePredefinedCacheEx()</h2>


- 代码

```cj
public func wRegDisablePredefinedCacheEx(): LONG
```
<h2 id="func-wRegDisableReflectionKeyHKEY">func wRegDisableReflectionKey(HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||
- 代码

```cj
public func wRegDisableReflectionKey(hBase: HKEY): LONG
```
<h2 id="func-wRegEnableReflectionKeyHKEY">func wRegEnableReflectionKey(HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||
- 代码

```cj
public func wRegEnableReflectionKey(hBase: HKEY): LONG
```
<h2 id="func-wRegEnumKeyAHKEYDWORDLPSTRDWORD">func wRegEnumKeyA(HKEY,DWORD,LPSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPSTR||
|cchName|DWORD||
- 代码

```cj
public func wRegEnumKeyA(hKey: HKEY, dwIndex: DWORD, lpName: LPSTR, cchName: DWORD): LONG
```
<h2 id="func-wRegEnumKeyExAHKEYDWORDLPSTRLPDWORDLPDWORDLPSTRLPDWORDPFILETIME">func wRegEnumKeyExA(HKEY,DWORD,LPSTR,LPDWORD,LPDWORD,LPSTR,LPDWORD,PFILETIME)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPSTR||
|lpcchName|LPDWORD||
|lpReserved|LPDWORD||
|lpClass|LPSTR||
|lpcchClass|LPDWORD||
|lpftLastWriteTime|PFILETIME||
- 代码

```cj
public func wRegEnumKeyExA(hKey: HKEY, dwIndex: DWORD, lpName: LPSTR, lpcchName: LPDWORD, lpReserved: LPDWORD, lpClass: LPSTR, lpcchClass: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```
<h2 id="func-wRegEnumKeyExWHKEYDWORDLPWSTRLPDWORDLPDWORDLPWSTRLPDWORDPFILETIME">func wRegEnumKeyExW(HKEY,DWORD,LPWSTR,LPDWORD,LPDWORD,LPWSTR,LPDWORD,PFILETIME)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPWSTR||
|lpcchName|LPDWORD||
|lpReserved|LPDWORD||
|lpClass|LPWSTR||
|lpcchClass|LPDWORD||
|lpftLastWriteTime|PFILETIME||
- 代码

```cj
public func wRegEnumKeyExW(hKey: HKEY, dwIndex: DWORD, lpName: LPWSTR, lpcchName: LPDWORD, lpReserved: LPDWORD, lpClass: LPWSTR, lpcchClass: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```
<h2 id="func-wRegEnumKeyWHKEYDWORDLPWSTRDWORD">func wRegEnumKeyW(HKEY,DWORD,LPWSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPWSTR||
|cchName|DWORD||
- 代码

```cj
public func wRegEnumKeyW(hKey: HKEY, dwIndex: DWORD, lpName: LPWSTR, cchName: DWORD): LONG
```
<h2 id="func-wRegEnumValueAHKEYDWORDLPSTRLPDWORDLPDWORDLPDWORDLPBYTELPDWORD">func wRegEnumValueA(HKEY,DWORD,LPSTR,LPDWORD,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpValueName|LPSTR||
|lpcchValueName|LPDWORD||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||
- 代码

```cj
public func wRegEnumValueA(hKey: HKEY, dwIndex: DWORD, lpValueName: LPSTR, lpcchValueName: LPDWORD, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```
<h2 id="func-wRegEnumValueWHKEYDWORDLPWSTRLPDWORDLPDWORDLPDWORDLPBYTELPDWORD">func wRegEnumValueW(HKEY,DWORD,LPWSTR,LPDWORD,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpValueName|LPWSTR||
|lpcchValueName|LPDWORD||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||
- 代码

```cj
public func wRegEnumValueW(hKey: HKEY, dwIndex: DWORD, lpValueName: LPWSTR, lpcchValueName: LPDWORD, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```
<h2 id="func-wRegFlushKeyHKEY">func wRegFlushKey(HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
- 代码

```cj
public func wRegFlushKey(hKey: HKEY): LONG
```
<h2 id="func-wRegGetKeySecurityHKEYSECURITY_INFORMATIONPSECURITY_DESCRIPTORLPDWORD">func wRegGetKeySecurity(HKEY,SECURITY_INFORMATION,PSECURITY_DESCRIPTOR,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|SecurityInformation|SECURITY_INFORMATION||
|pSecurityDescriptor|PSECURITY_DESCRIPTOR||
|lpcbSecurityDescriptor|LPDWORD||
- 代码

```cj
public func wRegGetKeySecurity(hKey: HKEY, SecurityInformation: SECURITY_INFORMATION, pSecurityDescriptor: PSECURITY_DESCRIPTOR, lpcbSecurityDescriptor: LPDWORD): LONG
```
<h2 id="func-wRegGetValueAHKEYLPCSTRLPCSTRDWORDLPDWORDPVOIDLPDWORD">func wRegGetValueA(HKEY,LPCSTR,LPCSTR,DWORD,LPDWORD,PVOID,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkey|HKEY||
|lpSubKey|LPCSTR||
|lpValue|LPCSTR||
|dwFlags|DWORD||
|pdwType|LPDWORD||
|pvData|PVOID||
|pcbData|LPDWORD||
- 代码

```cj
public func wRegGetValueA(hkey: HKEY, lpSubKey: LPCSTR, lpValue: LPCSTR, dwFlags: DWORD, pdwType: LPDWORD, pvData: PVOID, pcbData: LPDWORD): LONG
```
<h2 id="func-wRegGetValueWHKEYLPCWSTRLPCWSTRDWORDLPDWORDPVOIDLPDWORD">func wRegGetValueW(HKEY,LPCWSTR,LPCWSTR,DWORD,LPDWORD,PVOID,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkey|HKEY||
|lpSubKey|LPCWSTR||
|lpValue|LPCWSTR||
|dwFlags|DWORD||
|pdwType|LPDWORD||
|pvData|PVOID||
|pcbData|LPDWORD||
- 代码

```cj
public func wRegGetValueW(hkey: HKEY, lpSubKey: LPCWSTR, lpValue: LPCWSTR, dwFlags: DWORD, pdwType: LPDWORD, pvData: PVOID, pcbData: LPDWORD): LONG
```
<h2 id="func-wRegLoadAppKeyALPCSTRPHKEYREGSAMDWORDDWORD">func wRegLoadAppKeyA(LPCSTR,PHKEY,REGSAM,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpFile|LPCSTR||
|phkResult|PHKEY||
|samDesired|REGSAM||
|dwOptions|DWORD||
|Reserved|DWORD||
- 代码

```cj
public func wRegLoadAppKeyA(lpFile: LPCSTR, phkResult: PHKEY, samDesired: REGSAM, dwOptions: DWORD, Reserved: DWORD): LONG
```
<h2 id="func-wRegLoadAppKeyWLPCWSTRPHKEYREGSAMDWORDDWORD">func wRegLoadAppKeyW(LPCWSTR,PHKEY,REGSAM,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpFile|LPCWSTR||
|phkResult|PHKEY||
|samDesired|REGSAM||
|dwOptions|DWORD||
|Reserved|DWORD||
- 代码

```cj
public func wRegLoadAppKeyW(lpFile: LPCWSTR, phkResult: PHKEY, samDesired: REGSAM, dwOptions: DWORD, Reserved: DWORD): LONG
```
<h2 id="func-wRegLoadKeyAHKEYLPCSTRLPCSTR">func wRegLoadKeyA(HKEY,LPCSTR,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpFile|LPCSTR||
- 代码

```cj
public func wRegLoadKeyA(hKey: HKEY, lpSubKey: LPCSTR, lpFile: LPCSTR): LONG
```
<h2 id="func-wRegLoadKeyWHKEYLPCWSTRLPCWSTR">func wRegLoadKeyW(HKEY,LPCWSTR,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpFile|LPCWSTR||
- 代码

```cj
public func wRegLoadKeyW(hKey: HKEY, lpSubKey: LPCWSTR, lpFile: LPCWSTR): LONG
```
<h2 id="func-wRegLoadMUIStringAHKEYLPCSTRLPSTRDWORDLPDWORDDWORDLPCSTR">func wRegLoadMUIStringA(HKEY,LPCSTR,LPSTR,DWORD,LPDWORD,DWORD,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|pszValue|LPCSTR||
|pszOutBuf|LPSTR||
|cbOutBuf|DWORD||
|pcbData|LPDWORD||
|Flags|DWORD||
|pszDirectory|LPCSTR||
- 代码

```cj
public func wRegLoadMUIStringA(hKey: HKEY, pszValue: LPCSTR, pszOutBuf: LPSTR, cbOutBuf: DWORD, pcbData: LPDWORD, Flags: DWORD, pszDirectory: LPCSTR): LONG
```
<h2 id="func-wRegLoadMUIStringWHKEYLPCWSTRLPWSTRDWORDLPDWORDDWORDLPCWSTR">func wRegLoadMUIStringW(HKEY,LPCWSTR,LPWSTR,DWORD,LPDWORD,DWORD,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|pszValue|LPCWSTR||
|pszOutBuf|LPWSTR||
|cbOutBuf|DWORD||
|pcbData|LPDWORD||
|Flags|DWORD||
|pszDirectory|LPCWSTR||
- 代码

```cj
public func wRegLoadMUIStringW(hKey: HKEY, pszValue: LPCWSTR, pszOutBuf: LPWSTR, cbOutBuf: DWORD, pcbData: LPDWORD, Flags: DWORD, pszDirectory: LPCWSTR): LONG
```
<h2 id="func-wRegNotifyChangeKeyValueHKEYBoolDWORDHANDLEBool">func wRegNotifyChangeKeyValue(HKEY,Bool,DWORD,HANDLE,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|bWatchSubtree|Bool||
|dwNotifyFilter|DWORD||
|hEvent|HANDLE||
|fAsynchronous|Bool||
- 代码

```cj
public func wRegNotifyChangeKeyValue(hKey: HKEY, bWatchSubtree: Bool, dwNotifyFilter: DWORD, hEvent: HANDLE, fAsynchronous: Bool): LONG
```
<h2 id="func-wRegOpenCurrentUserREGSAMPHKEY">func wRegOpenCurrentUser(REGSAM,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|samDesired|REGSAM||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenCurrentUser(samDesired: REGSAM, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOpenKeyAHKEYLPCSTRPHKEY">func wRegOpenKeyA(HKEY,LPCSTR,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenKeyA(hKey: HKEY, lpSubKey: LPCSTR, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOpenKeyExAHKEYLPCSTRDWORDREGSAMPHKEY">func wRegOpenKeyExA(HKEY,LPCSTR,DWORD,REGSAM,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenKeyExA(hKey: HKEY, lpSubKey: LPCSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOpenKeyExWHKEYLPCWSTRDWORDREGSAMPHKEY">func wRegOpenKeyExW(HKEY,LPCWSTR,DWORD,REGSAM,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOpenKeyTransactedAHKEYLPCSTRDWORDREGSAMPHKEYHANDLEPVOID">func wRegOpenKeyTransactedA(HKEY,LPCSTR,DWORD,REGSAM,PHKEY,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||
- 代码

```cj
public func wRegOpenKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```
<h2 id="func-wRegOpenKeyTransactedWHKEYLPCWSTRDWORDREGSAMPHKEYHANDLEPVOID">func wRegOpenKeyTransactedW(HKEY,LPCWSTR,DWORD,REGSAM,PHKEY,HANDLE,PVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||
- 代码

```cj
public func wRegOpenKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```
<h2 id="func-wRegOpenKeyWHKEYLPCWSTRPHKEY">func wRegOpenKeyW(HKEY,LPCWSTR,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenKeyW(hKey: HKEY, lpSubKey: LPCWSTR, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOpenUserClassesRootHANDLEDWORDREGSAMPHKEY">func wRegOpenUserClassesRoot(HANDLE,DWORD,REGSAM,PHKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hToken|HANDLE||
|dwOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
- 代码

```cj
public func wRegOpenUserClassesRoot(hToken: HANDLE, dwOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```
<h2 id="func-wRegOverridePredefKeyHKEYHKEY">func wRegOverridePredefKey(HKEY,HKEY)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|hNewHKey|HKEY||
- 代码

```cj
public func wRegOverridePredefKey(hKey: HKEY, hNewHKey: HKEY): LONG
```
<h2 id="func-wRegQueryInfoKeyAHKEYLPSTRLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDPFILETIME">func wRegQueryInfoKeyA(HKEY,LPSTR,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,PFILETIME)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpClass|LPSTR||
|lpcchClass|LPDWORD||
|lpReserved|LPDWORD||
|lpcSubKeys|LPDWORD||
|lpcbMaxSubKeyLen|LPDWORD||
|lpcbMaxClassLen|LPDWORD||
|lpcValues|LPDWORD||
|lpcbMaxValueNameLen|LPDWORD||
|lpcbMaxValueLen|LPDWORD||
|lpcbSecurityDescriptor|LPDWORD||
|lpftLastWriteTime|PFILETIME||
- 代码

```cj
public func wRegQueryInfoKeyA(hKey: HKEY, lpClass: LPSTR, lpcchClass: LPDWORD, lpReserved: LPDWORD, lpcSubKeys: LPDWORD, lpcbMaxSubKeyLen: LPDWORD, lpcbMaxClassLen: LPDWORD, lpcValues: LPDWORD, lpcbMaxValueNameLen: LPDWORD, lpcbMaxValueLen: LPDWORD, lpcbSecurityDescriptor: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```
<h2 id="func-wRegQueryInfoKeyWHKEYLPWSTRLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDLPDWORDPFILETIME">func wRegQueryInfoKeyW(HKEY,LPWSTR,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,PFILETIME)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpClass|LPWSTR||
|lpcchClass|LPDWORD||
|lpReserved|LPDWORD||
|lpcSubKeys|LPDWORD||
|lpcbMaxSubKeyLen|LPDWORD||
|lpcbMaxClassLen|LPDWORD||
|lpcValues|LPDWORD||
|lpcbMaxValueNameLen|LPDWORD||
|lpcbMaxValueLen|LPDWORD||
|lpcbSecurityDescriptor|LPDWORD||
|lpftLastWriteTime|PFILETIME||
- 代码

```cj
public func wRegQueryInfoKeyW(hKey: HKEY, lpClass: LPWSTR, lpcchClass: LPDWORD, lpReserved: LPDWORD, lpcSubKeys: LPDWORD, lpcbMaxSubKeyLen: LPDWORD, lpcbMaxClassLen: LPDWORD, lpcValues: LPDWORD, lpcbMaxValueNameLen: LPDWORD, lpcbMaxValueLen: LPDWORD, lpcbSecurityDescriptor: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```
<h2 id="func-wRegQueryMultipleValuesAHKEYPVALENTADWORDLPSTRLPDWORD">func wRegQueryMultipleValuesA(HKEY,PVALENTA,DWORD,LPSTR,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|val_list|PVALENTA||
|num_vals|DWORD||
|lpValueBuf|LPSTR||
|ldwTotsize|LPDWORD||
- 代码

```cj
public func wRegQueryMultipleValuesA(hKey: HKEY, val_list: PVALENTA, num_vals: DWORD, lpValueBuf: LPSTR, ldwTotsize: LPDWORD): LONG
```
<h2 id="func-wRegQueryMultipleValuesWHKEYPVALENTWDWORDLPWSTRLPDWORD">func wRegQueryMultipleValuesW(HKEY,PVALENTW,DWORD,LPWSTR,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|val_list|PVALENTW||
|num_vals|DWORD||
|lpValueBuf|LPWSTR||
|ldwTotsize|LPDWORD||
- 代码

```cj
public func wRegQueryMultipleValuesW(hKey: HKEY, val_list: PVALENTW, num_vals: DWORD, lpValueBuf: LPWSTR, ldwTotsize: LPDWORD): LONG
```
<h2 id="func-wRegQueryReflectionKeyHKEYBoxBool">func wRegQueryReflectionKey(HKEY,Box<Bool>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||
|bIsReflectionDisabled|Box<Bool>||
- 代码

```cj
public func wRegQueryReflectionKey(hBase: HKEY, bIsReflectionDisabled: Box < Bool >): LONG
```
<h2 id="func-wRegQueryValueAHKEYLPCSTRLPSTRPLONG">func wRegQueryValueA(HKEY,LPCSTR,LPSTR,PLONG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpData|LPSTR||
|lpcbData|PLONG||
- 代码

```cj
public func wRegQueryValueA(hKey: HKEY, lpSubKey: LPCSTR, lpData: LPSTR, lpcbData: PLONG): LONG
```
<h2 id="func-wRegQueryValueExAHKEYLPCSTRLPDWORDLPDWORDLPBYTELPDWORD">func wRegQueryValueExA(HKEY,LPCSTR,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||
- 代码

```cj
public func wRegQueryValueExA(hKey: HKEY, lpValueName: LPCSTR, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```
<h2 id="func-wRegQueryValueExWHKEYLPCWSTRLPDWORDLPDWORDLPBYTELPDWORD">func wRegQueryValueExW(HKEY,LPCWSTR,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||
- 代码

```cj
public func wRegQueryValueExW(hKey: HKEY, lpValueName: LPCWSTR, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```
<h2 id="func-wRegQueryValueWHKEYLPCWSTRLPWSTRPLONG">func wRegQueryValueW(HKEY,LPCWSTR,LPWSTR,PLONG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpData|LPWSTR||
|lpcbData|PLONG||
- 代码

```cj
public func wRegQueryValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpData: LPWSTR, lpcbData: PLONG): LONG
```
<h2 id="func-wRegRenameKeyHKEYLPCWSTRLPCWSTR">func wRegRenameKey(HKEY,LPCWSTR,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKeyName|LPCWSTR||
|lpNewKeyName|LPCWSTR||
- 代码

```cj
public func wRegRenameKey(hKey: HKEY, lpSubKeyName: LPCWSTR, lpNewKeyName: LPCWSTR): LONG
```
<h2 id="func-wRegReplaceKeyAHKEYLPCSTRLPCSTRLPCSTR">func wRegReplaceKeyA(HKEY,LPCSTR,LPCSTR,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpNewFile|LPCSTR||
|lpOldFile|LPCSTR||
- 代码

```cj
public func wRegReplaceKeyA(hKey: HKEY, lpSubKey: LPCSTR, lpNewFile: LPCSTR, lpOldFile: LPCSTR): LONG
```
<h2 id="func-wRegReplaceKeyWHKEYLPCWSTRLPCWSTRLPCWSTR">func wRegReplaceKeyW(HKEY,LPCWSTR,LPCWSTR,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpNewFile|LPCWSTR||
|lpOldFile|LPCWSTR||
- 代码

```cj
public func wRegReplaceKeyW(hKey: HKEY, lpSubKey: LPCWSTR, lpNewFile: LPCWSTR, lpOldFile: LPCWSTR): LONG
```
<h2 id="func-wRegRestoreKeyAHKEYLPCSTRDWORD">func wRegRestoreKeyA(HKEY,LPCSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|dwFlags|DWORD||
- 代码

```cj
public func wRegRestoreKeyA(hKey: HKEY, lpFile: LPCSTR, dwFlags: DWORD): LONG
```
<h2 id="func-wRegRestoreKeyWHKEYLPCWSTRDWORD">func wRegRestoreKeyW(HKEY,LPCWSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|dwFlags|DWORD||
- 代码

```cj
public func wRegRestoreKeyW(hKey: HKEY, lpFile: LPCWSTR, dwFlags: DWORD): LONG
```
<h2 id="func-wRegSaveKeyAHKEYLPCSTRLPSECURITY_ATTRIBUTES">func wRegSaveKeyA(HKEY,LPCSTR,LPSECURITY_ATTRIBUTES)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
- 代码

```cj
public func wRegSaveKeyA(hKey: HKEY, lpFile: LPCSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES): LONG
```
<h2 id="func-wRegSaveKeyExAHKEYLPCSTRLPSECURITY_ATTRIBUTESDWORD">func wRegSaveKeyExA(HKEY,LPCSTR,LPSECURITY_ATTRIBUTES,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|Flags|DWORD||
- 代码

```cj
public func wRegSaveKeyExA(hKey: HKEY, lpFile: LPCSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, Flags: DWORD): LONG
```
<h2 id="func-wRegSaveKeyExWHKEYLPCWSTRLPSECURITY_ATTRIBUTESDWORD">func wRegSaveKeyExW(HKEY,LPCWSTR,LPSECURITY_ATTRIBUTES,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|Flags|DWORD||
- 代码

```cj
public func wRegSaveKeyExW(hKey: HKEY, lpFile: LPCWSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, Flags: DWORD): LONG
```
<h2 id="func-wRegSaveKeyWHKEYLPCWSTRLPSECURITY_ATTRIBUTES">func wRegSaveKeyW(HKEY,LPCWSTR,LPSECURITY_ATTRIBUTES)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
- 代码

```cj
public func wRegSaveKeyW(hKey: HKEY, lpFile: LPCWSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES): LONG
```
<h2 id="func-wRegSetKeySecurityHKEYSECURITY_INFORMATIONPSECURITY_DESCRIPTOR">func wRegSetKeySecurity(HKEY,SECURITY_INFORMATION,PSECURITY_DESCRIPTOR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|SecurityInformation|SECURITY_INFORMATION||
|pSecurityDescriptor|PSECURITY_DESCRIPTOR||
- 代码

```cj
public func wRegSetKeySecurity(hKey: HKEY, SecurityInformation: SECURITY_INFORMATION, pSecurityDescriptor: PSECURITY_DESCRIPTOR): LONG
```
<h2 id="func-wRegSetKeyValueAHKEYLPCSTRLPCSTRDWORDLPCVOIDDWORD">func wRegSetKeyValueA(HKEY,LPCSTR,LPCSTR,DWORD,LPCVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpValueName|LPCSTR||
|dwType|DWORD||
|lpData|LPCVOID||
|cbData|DWORD||
- 代码

```cj
public func wRegSetKeyValueA(hKey: HKEY, lpSubKey: LPCSTR, lpValueName: LPCSTR, dwType: DWORD, lpData: LPCVOID, cbData: DWORD): LONG
```
<h2 id="func-wRegSetKeyValueWHKEYLPCWSTRLPCWSTRDWORDLPCVOIDDWORD">func wRegSetKeyValueW(HKEY,LPCWSTR,LPCWSTR,DWORD,LPCVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpValueName|LPCWSTR||
|dwType|DWORD||
|lpData|LPCVOID||
|cbData|DWORD||
- 代码

```cj
public func wRegSetKeyValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpValueName: LPCWSTR, dwType: DWORD, lpData: LPCVOID, cbData: DWORD): LONG
```
<h2 id="func-wRegSetValueAHKEYLPCSTRDWORDLPCSTRDWORD">func wRegSetValueA(HKEY,LPCSTR,DWORD,LPCSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|dwType|DWORD||
|lpData|LPCSTR||
|cbData|DWORD||
- 代码

```cj
public func wRegSetValueA(hKey: HKEY, lpSubKey: LPCSTR, dwType: DWORD, lpData: LPCSTR, cbData: DWORD): LONG
```
<h2 id="func-wRegSetValueExAHKEYLPCSTRDWORDDWORDCPointerBYTEDWORD">func wRegSetValueExA(HKEY,LPCSTR,DWORD,DWORD,CPointer<BYTE>,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||
|Reserved|DWORD||
|dwType|DWORD||
|lpData|CPointer<BYTE>||
|cbData|DWORD||
- 代码

```cj
public func wRegSetValueExA(hKey: HKEY, lpValueName: LPCSTR, Reserved: DWORD, dwType: DWORD, lpData: CPointer < BYTE >, cbData: DWORD): LONG
```
<h2 id="func-wRegSetValueExWHKEYLPCWSTRDWORDDWORDCPointerBYTEDWORD">func wRegSetValueExW(HKEY,LPCWSTR,DWORD,DWORD,CPointer<BYTE>,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||
|Reserved|DWORD||
|dwType|DWORD||
|lpData|CPointer<BYTE>||
|cbData|DWORD||
- 代码

```cj
public func wRegSetValueExW(hKey: HKEY, lpValueName: LPCWSTR, Reserved: DWORD, dwType: DWORD, lpData: CPointer < BYTE >, cbData: DWORD): LONG
```
<h2 id="func-wRegSetValueWHKEYLPCWSTRDWORDLPCWSTRDWORD">func wRegSetValueW(HKEY,LPCWSTR,DWORD,LPCWSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|dwType|DWORD||
|lpData|LPCWSTR||
|cbData|DWORD||
- 代码

```cj
public func wRegSetValueW(hKey: HKEY, lpSubKey: LPCWSTR, dwType: DWORD, lpData: LPCWSTR, cbData: DWORD): LONG
```
<h2 id="func-wRegUnLoadKeyAHKEYLPCSTR">func wRegUnLoadKeyA(HKEY,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
- 代码

```cj
public func wRegUnLoadKeyA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```
<h2 id="func-wRegUnLoadKeyWHKEYLPCWSTR">func wRegUnLoadKeyW(HKEY,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
- 代码

```cj
public func wRegUnLoadKeyW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```
<h2 id="func-wRegisterClassExWCPointerWNDCLASSEXW">func wRegisterClassExW(CPointer<WNDCLASSEXW>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|unnamedParam1|CPointer<WNDCLASSEXW>||
- 代码

```cj
public func wRegisterClassExW(unnamedParam1: CPointer < WNDCLASSEXW >): ATOM
```
<h2 id="func-wRegisterClipboardFormatLPCWSTR">func wRegisterClipboardFormat(LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpszFormat|LPCWSTR||
- 代码

```cj
public func wRegisterClipboardFormat(lpszFormat: LPCWSTR): UINT
```
<h2 id="func-wRegisterHotKeyHWNDINTUINTUINT">func wRegisterHotKey(HWND,INT,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|id|INT||
|fsModifiers|UINT||
|vk|UINT||
- 代码

```cj
public func wRegisterHotKey(hWnd: HWND, id: INT, fsModifiers: UINT, vk: UINT): Bool
```
<h2 id="func-wReleaseCaptureHWND">func wReleaseCapture(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wReleaseCapture(hWnd: HWND): Bool
```
<h2 id="func-wReleaseDCHWNDHDC">func wReleaseDC(HWND,HDC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hDC|HDC||
- 代码

```cj
public func wReleaseDC(hWnd: HWND, hDC: HDC): INT
```
<h2 id="func-wRemoveClipboardFormatListenerHWND">func wRemoveClipboardFormatListener(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wRemoveClipboardFormatListener(hwnd: HWND): Bool
```
<h2 id="func-wRemoveMenuHMENUUINTUINT">func wRemoveMenu(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
- 代码

```cj
public func wRemoveMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT): Bool
```
<h2 id="func-wScreenToClientHWNDLPPOINT">func wScreenToClient(HWND,LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpPoint|LPPOINT||
- 代码

```cj
public func wScreenToClient(hWnd: HWND, lpPoint: LPPOINT): Bool
```
<h2 id="func-wSendMessageHWNDUINTWPARAMLPARAM">func wSendMessage(HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wSendMessage(hwnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```
<h2 id="func-wSetActiveWindowHWND">func wSetActiveWindow(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wSetActiveWindow(hWnd: HWND): HWND
```
<h2 id="func-wSetCaptureHWND">func wSetCapture(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wSetCapture(hWnd: HWND): Bool
```
<h2 id="func-wSetCaretBlinkTimeUINT">func wSetCaretBlinkTime(UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|uMSeconds|UINT||
- 代码

```cj
public func wSetCaretBlinkTime(uMSeconds: UINT): Bool
```
<h2 id="func-wSetCaretPosINTINT">func wSetCaretPos(INT,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|x|INT||
|y|INT||
- 代码

```cj
public func wSetCaretPos(x: INT, y: INT): Bool
```
<h2 id="func-wSetClassLongPtrHWNDINTLONG_PTR">func wSetClassLongPtr(HWND,INT,LONG_PTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG_PTR||
- 代码

```cj
public func wSetClassLongPtr(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): ULONG_PTR
```
<h2 id="func-wSetClassWordHWNDINTWORD">func wSetClassWord(HWND,INT,WORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|wNewWord|WORD||
- 代码

```cj
public func wSetClassWord(hWnd: HWND, nIndex: INT, wNewWord: WORD): WORD
```
<h2 id="func-wSetClassWordHWNDINTLONG">func wSetClassWord(HWND,INT,LONG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG||
- 代码

```cj
public func wSetClassWord(hWnd: HWND, nIndex: INT, dwNewLong: LONG): DWORD
```
<h2 id="func-wSetClipboardDataUINTHANDLE">func wSetClipboardData(UINT,HANDLE)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|uFormat|UINT||
|hMem|HANDLE||
- 代码

```cj
public func wSetClipboardData(uFormat: UINT, hMem: HANDLE): HANDLE
```
<h2 id="func-wSetClipboardViewerHWND">func wSetClipboardViewer(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndNewViewer|HWND||
- 代码

```cj
public func wSetClipboardViewer(hWndNewViewer: HWND): HWND
```
<h2 id="func-wSetConsoleOutputCPUINT">func wSetConsoleOutputCP(UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|wCodePageID|UINT||
- 代码

```cj
public func wSetConsoleOutputCP(wCodePageID: UINT): Bool
```
<h2 id="func-wSetCursorHCURSOR">func wSetCursor(HCURSOR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hCursor|HCURSOR||
- 代码

```cj
public func wSetCursor(hCursor: HCURSOR): HCURSOR
```
<h2 id="func-wSetCursorPosINTINT">func wSetCursorPos(INT,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|x|INT||
|y|INT||
- 代码

```cj
public func wSetCursorPos(x: INT, y: INT): Bool
```
<h2 id="func-wSetFileAttributesLPCWSTRDWORD">func wSetFileAttributes(LPCWSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpFileName|LPCWSTR||
|dwFileAttributes|DWORD||
- 代码

```cj
public func wSetFileAttributes(lpFileName: LPCWSTR, dwFileAttributes: DWORD): Bool
```
<h2 id="func-wSetFocusHWND">func wSetFocus(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wSetFocus(hWnd: HWND): HWND
```
<h2 id="func-wSetKeyboardStateLPBYTE">func wSetKeyboardState(LPBYTE)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpKeyState|LPBYTE||
- 代码

```cj
public func wSetKeyboardState(lpKeyState: LPBYTE): Bool
```
<h2 id="func-wSetMenuHWNDHMENU">func wSetMenu(HWND,HMENU)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
- 代码

```cj
public func wSetMenu(hWnd: HWND, hMenu: HMENU): Bool
```
<h2 id="func-wSetMenuDefaultItemHMENUUINTUINT">func wSetMenuDefaultItem(HMENU,UINT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uItem|UINT||
|fByPos|UINT||
- 代码

```cj
public func wSetMenuDefaultItem(hMenu: HMENU, uItem: UINT, fByPos: UINT): Bool
```
<h2 id="func-wSetMenuInfoHMENULPMENUINFO">func wSetMenuInfo(HMENU,LPMENUINFO)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|unnamedParam1|HMENU||
|unnamedParam2|LPMENUINFO||
- 代码

```cj
public func wSetMenuInfo(unnamedParam1: HMENU, unnamedParam2: LPMENUINFO): Bool
```
<h2 id="func-wSetMenuItemBitmapsHMENUUINTUINTHBITMAPHBITMAP">func wSetMenuItemBitmaps(HMENU,UINT,UINT,HBITMAP,HBITMAP)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|hBitmapUnchecked|HBITMAP||
|hBitmapChecked|HBITMAP||
- 代码

```cj
public func wSetMenuItemBitmaps(hMenu: HMENU, uPosition: UINT, uFlags: UINT, hBitmapUnchecked: HBITMAP, hBitmapChecked: HBITMAP): Bool
```
<h2 id="func-wSetMenuItemInfoHMENUUINTInt32LPCMENUITEMINFOW">func wSetMenuItemInfo(HMENU,UINT,Int32,LPCMENUITEMINFOW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPositon|Int32||
|lpmii|LPCMENUITEMINFOW||
- 代码

```cj
public func wSetMenuItemInfo(hmenu: HMENU, item: UINT, fByPositon: Int32, lpmii: LPCMENUITEMINFOW): Bool
```
<h2 id="func-wSetParentHWNDHWND">func wSetParent(HWND,HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWndChild|HWND||
|hWndNewParent|HWND||
- 代码

```cj
public func wSetParent(hWndChild: HWND, hWndNewParent: HWND): HWND
```
<h2 id="func-wSetSystemCursorHCURSORDWORD">func wSetSystemCursor(HCURSOR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hcur|HCURSOR||
|id|DWORD||
- 代码

```cj
public func wSetSystemCursor(hcur: HCURSOR, id: DWORD): Bool
```
<h2 id="func-wSetTimerHWNDUINT_PTRUINTTIMERPROC">func wSetTimer(HWND,UINT_PTR,UINT,TIMERPROC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIDEvent|UINT_PTR||
|uElapse|UINT||
|lpTimerFunc|TIMERPROC||
- 代码

```cj
public func wSetTimer(hWnd: HWND, nIDEvent: UINT_PTR, uElapse: UINT, lpTimerFunc: TIMERPROC): UINT_PTR
```
<h2 id="func-wSetWindowLongHWNDINTLONG">func wSetWindowLong(HWND,INT,LONG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG||
- 代码

```cj
public func wSetWindowLong(hWnd: HWND, nIndex: INT, dwNewLong: LONG): LONG
```
<h2 id="func-wSetWindowPosHWNDHWNDINTINTINTINTUINT">func wSetWindowPos(HWND,HWND,INT,INT,INT,INT,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hWndInsertAfter|HWND||
|x|INT||
|y|INT||
|cx|INT||
|cy|INT||
|uFlags|UINT||
- 代码

```cj
public func wSetWindowPos(hWnd: HWND, hWndInsertAfter: HWND, x: INT, y: INT, cx: INT, cy: INT, uFlags: UINT): Bool
```
<h2 id="func-wSetWindowWordHWNDINTWORD">func wSetWindowWord(HWND,INT,WORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|wNewWord|WORD||
- 代码

```cj
public func wSetWindowWord(hWnd: HWND, nIndex: INT, wNewWord: WORD): WORD
```
<h2 id="func-wSetWindowWordHWNDINTLONG_PTR">func wSetWindowWord(HWND,INT,LONG_PTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG_PTR||
- 代码

```cj
public func wSetWindowWord(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): LONG_PTR
```
<h2 id="func-wSetWindowsHookAINTHOOKPROC">func wSetWindowsHookA(INT,HOOKPROC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nFilterType|INT||
|pfnFilterProc|HOOKPROC||
- 代码

```cj
public func wSetWindowsHookA(nFilterType: INT, pfnFilterProc: HOOKPROC): HHOOK
```
<h2 id="func-wSetWindowsHookExAINTHOOKPROCHINSTANCEDWORD">func wSetWindowsHookExA(INT,HOOKPROC,HINSTANCE,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|idHook|INT||
|lpfn|HOOKPROC||
|hmod|HINSTANCE||
|dwThreadId|DWORD||
- 代码

```cj
public func wSetWindowsHookExA(idHook: INT, lpfn: HOOKPROC, hmod: HINSTANCE, dwThreadId: DWORD): HHOOK
```
<h2 id="func-wSetWindowsHookExWINTHOOKPROCHINSTANCEDWORD">func wSetWindowsHookExW(INT,HOOKPROC,HINSTANCE,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|idHook|INT||
|lpfn|HOOKPROC||
|hmod|HINSTANCE||
|dwThreadId|DWORD||
- 代码

```cj
public func wSetWindowsHookExW(idHook: INT, lpfn: HOOKPROC, hmod: HINSTANCE, dwThreadId: DWORD): HHOOK
```
<h2 id="func-wSetWindowsHookWINTHOOKPROC">func wSetWindowsHookW(INT,HOOKPROC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nFilterType|INT||
|pfnFilterProc|HOOKPROC||
- 代码

```cj
public func wSetWindowsHookW(nFilterType: INT, pfnFilterProc: HOOKPROC): HHOOK
```
<h2 id="func-wShell_NotifyIconDWORDNOTIFYICONDATAW">func wShell_NotifyIcon(DWORD,NOTIFYICONDATAW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwMessage|DWORD||
|data|NOTIFYICONDATAW||
- 代码

```cj
public func wShell_NotifyIcon(dwMessage: DWORD, data: NOTIFYICONDATAW): Bool
```
<h2 id="func-wShowCaretHWND">func wShowCaret(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
- 代码

```cj
public func wShowCaret(hWnd: HWND): Bool
```
<h2 id="func-wShowCursorBool">func wShowCursor(Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|bShow|Bool||
- 代码

```cj
public func wShowCursor(bShow: Bool): INT
```
<h2 id="func-wShowWindowHWNDUInt32">func wShowWindow(HWND,UInt32)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|nCmdShow|UInt32||
- 代码

```cj
public func wShowWindow(hwnd: HWND, nCmdShow: UInt32): Bool
```
<h2 id="func-wTerminateThreadHANDLEDWORD">func wTerminateThread(HANDLE,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hThread|HANDLE||
|dwExitCode|DWORD||
- 代码

```cj
public func wTerminateThread(hThread: HANDLE, dwExitCode: DWORD): Bool
```
<h2 id="func-wToUnicodeExUINTUINTCPointerBYTELPWSTRINTUINTHKL">func wToUnicodeEx(UINT,UINT,CPointer<BYTE>,LPWSTR,INT,UINT,HKL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|wVirtKey|UINT||
|wScanCode|UINT||
|lpKeyState|CPointer<BYTE>||
|pwszBuff|LPWSTR||
|cchBuff|INT||
|wFlags|UINT||
|dwhkl|HKL||
- 代码

```cj
public func wToUnicodeEx(wVirtKey: UINT, wScanCode: UINT, lpKeyState: CPointer < BYTE >, pwszBuff: LPWSTR, cchBuff: INT, wFlags: UINT, dwhkl: HKL): INT
```
<h2 id="func-wTrackMouseEventLPTRACKMOUSEEVENT">func wTrackMouseEvent(LPTRACKMOUSEEVENT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpEventTrack|LPTRACKMOUSEEVENT||
- 代码

```cj
public func wTrackMouseEvent(lpEventTrack: LPTRACKMOUSEEVENT): Bool
```
<h2 id="func-wTrackPopupMenuHMENUUINTINTINTINTHWNDRECT">func wTrackPopupMenu(HMENU,UINT,INT,INT,INT,HWND,RECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|x|INT||
|y|INT||
|nReserved|INT||
|hWnd|HWND||
|prcRect|RECT||
- 代码

```cj
public func wTrackPopupMenu(hMenu: HMENU, uFlags: UINT, x: INT, y: INT, nReserved: INT, hWnd: HWND, prcRect: RECT): Bool
```
<h2 id="func-wTrackPopupMenuExHMENUUINTINTINTHWNDLPTPMPARAMS">func wTrackPopupMenuEx(HMENU,UINT,INT,INT,HWND,LPTPMPARAMS)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|x|INT||
|y|INT||
|hWnd|HWND||
|lptpm|LPTPMPARAMS||
- 代码

```cj
public func wTrackPopupMenuEx(hMenu: HMENU, uFlags: UINT, x: INT, y: INT, hWnd: HWND, lptpm: LPTPMPARAMS): Bool
```
<h2 id="func-wTranslateAcceleratorHWNDHACCELLPMSG">func wTranslateAccelerator(HWND,HACCEL,LPMSG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hAccTable|HACCEL||
|lpMsg|LPMSG||
- 代码

```cj
public func wTranslateAccelerator(hWnd: HWND, hAccTable: HACCEL, lpMsg: LPMSG): INT
```
<h2 id="func-wTranslateMessageLPMSG">func wTranslateMessage(LPMSG)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
- 代码

```cj
public func wTranslateMessage(lpMsg: LPMSG): Bool
```
<h2 id="func-wUnhookWindowsHookINTHOOKPROC">func wUnhookWindowsHook(INT,HOOKPROC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|nCode|INT||
|pfnFilterProc|HOOKPROC||
- 代码

```cj
public func wUnhookWindowsHook(nCode: INT, pfnFilterProc: HOOKPROC): Bool
```
<h2 id="func-wUnhookWindowsHookExHHOOK">func wUnhookWindowsHookEx(HHOOK)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hhk|HHOOK||
- 代码

```cj
public func wUnhookWindowsHookEx(hhk: HHOOK): Bool
```
<h2 id="func-wUnloadKeyboardLayoutHKL">func wUnloadKeyboardLayout(HKL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
- 代码

```cj
public func wUnloadKeyboardLayout(hkl: HKL): Bool
```
<h2 id="func-wUnregisterHotKeyHWNDINT">func wUnregisterHotKey(HWND,INT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|id|INT||
- 代码

```cj
public func wUnregisterHotKey(hWnd: HWND, id: INT): Bool
```
<h2 id="func-wWaitForSingleObjectHANDLEDWORD">func wWaitForSingleObject(HANDLE,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hHandle|HANDLE||
|dwMilliseconds|DWORD||
- 代码

```cj
public func wWaitForSingleObject(hHandle: HANDLE, dwMilliseconds: DWORD): DWORD
```
<h2 id="func-wWindowFromPointPOINT">func wWindowFromPoint(POINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|point|POINT||
- 代码

```cj
public func wWindowFromPoint(point: POINT): HWND
```
