# 函数

<h2 id="func-hibyteuint32">func HIBYTE(UInt32)</h2>

```cj
public func HIBYTE(w: UInt32): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|w|UInt32||

<h2 id="func-hiworduint64">func HIWORD(UInt64)</h2>

```cj
public func HIWORD(l: UInt64): UInt16
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|UInt64||

<h2 id="func-lobyteuint32">func LOBYTE(UInt32)</h2>

```cj
public func LOBYTE(w: UInt32): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|w|UInt32||

<h2 id="func-loworduint64">func LOWORD(UInt64)</h2>

```cj
public func LOWORD(l: UInt64): UInt16
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|UInt64||

<h2 id="func-makelonguint32uint32">func MAKELONG(UInt32,UInt32)</h2>

```cj
public func MAKELONG(a: UInt32, b: UInt32): UInt32
```


参数: 

|名称|类型|描述|
|---|---|---|
|a|UInt32||
|b|UInt32||

<h2 id="func-makeworduint32uint32">func MAKEWORD(UInt32,UInt32)</h2>

```cj
public func MAKEWORD(a: UInt32, b: UInt32): UInt32
```


参数: 

|名称|类型|描述|
|---|---|---|
|a|UInt32||
|b|UInt32||

<h2 id="func-wabortsystemshutdownalpstr">func wAbortSystemShutdownA(LPSTR)</h2>

```cj
public func wAbortSystemShutdownA(lpMachineName: LPSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||

<h2 id="func-wabortsystemshutdownwlpwstr">func wAbortSystemShutdownW(LPWSTR)</h2>

```cj
public func wAbortSystemShutdownW(lpMachineName: LPWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||

<h2 id="func-wactivatekeyboardlayouthkluint">func wActivateKeyboardLayout(HKL,UINT)</h2>

```cj
public func wActivateKeyboardLayout(hkl: HKL, Flags: UINT): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|Flags|UINT||

<h2 id="func-waddclipboardformatlistenerhwnd">func wAddClipboardFormatListener(HWND)</h2>

```cj
public func wAddClipboardFormatListener(hwnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wappendmenuhmenuuintuint_ptrlpwstr">func wAppendMenu(HMENU,UINT,UINT_PTR,LPWSTR)</h2>

```cj
public func wAppendMenu(hMenu: HMENU, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||

<h2 id="func-wbegindeferwindowposint">func wBeginDeferWindowPos(INT)</h2>

```cj
public func wBeginDeferWindowPos(nNumWindows: INT): HDWP
```


参数: 

|名称|类型|描述|
|---|---|---|
|nNumWindows|INT||

<h2 id="func-wcallnexthookexhhookintwparamlparam">func wCallNextHookEx(HHOOK,INT,WPARAM,LPARAM)</h2>

```cj
public func wCallNextHookEx(hhk: HHOOK, nCode: INT, wParam: WPARAM, lParam: LPARAM): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hhk|HHOOK||
|nCode|INT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wcallwindowprocwndprochwnduintwparamlparam">func wCallWindowProc(WNDPROC,HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wCallWindowProc(lpPrevWndFunc: WNDPROC, hWnd: HWND, Msg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpPrevWndFunc|WNDPROC||
|hWnd|HWND||
|Msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wchangeclipboardchainhwndhwnd">func wChangeClipboardChain(HWND,HWND)</h2>

```cj
public func wChangeClipboardChain(hWndRemove: HWND, hWndNewNext: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndRemove|HWND||
|hWndNewNext|HWND||

<h2 id="func-wchangemenuhmenuuintlpwstruintuint">func wChangeMenu(HMENU,UINT,LPWSTR,UINT,UINT)</h2>

```cj
public func wChangeMenu(hMenu: HMENU, cmd: UINT, lpszNewItem: LPWSTR, cmdInsert: UINT, flags: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|cmd|UINT||
|lpszNewItem|LPWSTR||
|cmdInsert|UINT||
|flags|UINT||

<h2 id="func-wcheckforhiberbootpbooleanboolean">func wCheckForHiberboot(PBOOLEAN,BOOLEAN)</h2>

```cj
public func wCheckForHiberboot(pHiberboot: PBOOLEAN, bClearFlag: BOOLEAN): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|pHiberboot|PBOOLEAN||
|bClearFlag|BOOLEAN||

<h2 id="func-wcheckmenuitemhmenuuintuint">func wCheckMenuItem(HMENU,UINT,UINT)</h2>

```cj
public func wCheckMenuItem(hMenu: HMENU, uIDCheckItem: UINT, uCheck: UINT): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDCheckItem|UINT||
|uCheck|UINT||

<h2 id="func-wchildwindowfrompointhwndpoint">func wChildWindowFromPoint(HWND,POINT)</h2>

```cj
public func wChildWindowFromPoint(hWndParent: HWND, point: POINT): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndParent|HWND||
|point|POINT||

<h2 id="func-wchildwindowfrompointexhwndpointuint">func wChildWindowFromPointEx(HWND,POINT,UINT)</h2>

```cj
public func wChildWindowFromPointEx(hwnd: HWND, pt: POINT, flags: UINT): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|pt|POINT||
|flags|UINT||

<h2 id="func-wclienttoscreenhwndlppoint">func wClientToScreen(HWND,LPPOINT)</h2>

```cj
public func wClientToScreen(hWnd: HWND, lpPoint: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpPoint|LPPOINT||

<h2 id="func-wclipcursorlprect">func wClipCursor(LPRECT)</h2>

```cj
public func wClipCursor(rECT: LPRECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rECT|LPRECT||

<h2 id="func-wcloseclipboard">func wCloseClipboard()</h2>

```cj
public func wCloseClipboard(): Bool
```


<h2 id="func-wclosehandlehandle">func wCloseHandle(HANDLE)</h2>

```cj
public func wCloseHandle(hObject: HANDLE): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hObject|HANDLE||

<h2 id="func-wcountclipboardformats">func wCountClipboardFormats()</h2>

```cj
public func wCountClipboardFormats(): INT
```


<h2 id="func-wcreateacceleratortablelpaccelint">func wCreateAcceleratorTable(LPACCEL,INT)</h2>

```cj
public func wCreateAcceleratorTable(paccel: LPACCEL, cAccel: INT): HACCEL
```


参数: 

|名称|类型|描述|
|---|---|---|
|paccel|LPACCEL||
|cAccel|INT||

<h2 id="func-wcreatecarethwndhbitmapintint">func wCreateCaret(HWND,HBITMAP,INT,INT)</h2>

```cj
public func wCreateCaret(hWnd: HWND, hBitmap: HBITMAP, nWidth: INT, nHeight: INT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hBitmap|HBITMAP||
|nWidth|INT||
|nHeight|INT||

<h2 id="func-wcreatemenu">func wCreateMenu()</h2>

```cj
public func wCreateMenu(): HMENU
```


<h2 id="func-wcreatepopupmenu">func wCreatePopupMenu()</h2>

```cj
public func wCreatePopupMenu(): HMENU
```


<h2 id="func-wcreatethreadlpsecurity_attributessize_tlpthread_start_routinelpvoiddwordlpdword">func wCreateThread(LPSECURITY_ATTRIBUTES,SIZE_T,LPTHREAD_START_ROUTINE,LPVOID,DWORD,LPDWORD)</h2>

```cj
public func wCreateThread(lpThreadAttributes: LPSECURITY_ATTRIBUTES, dwStackSize: SIZE_T, lpStartAddress: LPTHREAD_START_ROUTINE, lpParameter: LPVOID, dwCreationFlags: DWORD, lpThreadId: LPDWORD): HANDLE
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpThreadAttributes|LPSECURITY_ATTRIBUTES||
|dwStackSize|SIZE_T||
|lpStartAddress|LPTHREAD_START_ROUTINE||
|lpParameter|LPVOID||
|dwCreationFlags|DWORD||
|lpThreadId|LPDWORD||

<h2 id="func-wcreatetimerqueuetimerphandlehandlewaitortimercallbackpvoiddworddwordulong">func wCreateTimerQueueTimer(PHANDLE,HANDLE,WAITORTIMERCALLBACK,PVOID,DWORD,DWORD,ULONG)</h2>

```cj
public func wCreateTimerQueueTimer(phNewTimer: PHANDLE, TimerQueue: HANDLE, Callback: WAITORTIMERCALLBACK, Parameter: PVOID, DueTime: DWORD, Period: DWORD, Flags: ULONG): WINBOOL
```


参数: 

|名称|类型|描述|
|---|---|---|
|phNewTimer|PHANDLE||
|TimerQueue|HANDLE||
|Callback|WAITORTIMERCALLBACK||
|Parameter|PVOID||
|DueTime|DWORD||
|Period|DWORD||
|Flags|ULONG||

<h2 id="func-wdefhookprocintwparamlparamcpointerhhook">func wDefHookProc(INT,WPARAM,LPARAM,CPointer<HHOOK>)</h2>

```cj
public func wDefHookProc(nCode: INT, wParam: WPARAM, lParam: LPARAM, phhk: CPointer < HHOOK >): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|nCode|INT||
|wParam|WPARAM||
|lParam|LPARAM||
|phhk|CPointer<HHOOK>||

<h2 id="func-wdefwindowprochwnduintwparamlparam">func wDefWindowProc(HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wDefWindowProc(hWnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wdeferwindowposhdwphwndhwndintintintintuint">func wDeferWindowPos(HDWP,HWND,HWND,INT,INT,INT,INT,UINT)</h2>

```cj
public func wDeferWindowPos(hWinPosInfo: HDWP, hWnd: HWND, hWndInsertAfter: HWND, x: INT, y: INT, cx: INT, cy: INT, uFlags: UINT): HDWP
```


参数: 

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

<h2 id="func-wdeletemenuhmenuuintuint">func wDeleteMenu(HMENU,UINT,UINT)</h2>

```cj
public func wDeleteMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||

<h2 id="func-wdeletetimerqueuetimerhandlehandlehandle">func wDeleteTimerQueueTimer(HANDLE,HANDLE,HANDLE)</h2>

```cj
public func wDeleteTimerQueueTimer(TimerQueue: HANDLE, Timer: HANDLE, CompletionEvent: HANDLE): WINBOOL
```


参数: 

|名称|类型|描述|
|---|---|---|
|TimerQueue|HANDLE||
|Timer|HANDLE||
|CompletionEvent|HANDLE||

<h2 id="func-wdestroyacceleratortablehaccel">func wDestroyAcceleratorTable(HACCEL)</h2>

```cj
public func wDestroyAcceleratorTable(hAccel: HACCEL): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hAccel|HACCEL||

<h2 id="func-wdestroycaret">func wDestroyCaret()</h2>

```cj
public func wDestroyCaret(): Bool
```


<h2 id="func-wdestroycursorhcursor">func wDestroyCursor(HCURSOR)</h2>

```cj
public func wDestroyCursor(hCursor: HCURSOR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hCursor|HCURSOR||

<h2 id="func-wdestroyiconhicon">func wDestroyIcon(HICON)</h2>

```cj
public func wDestroyIcon(hIcon: HICON): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hIcon|HICON||

<h2 id="func-wdestroymenuhmenu">func wDestroyMenu(HMENU)</h2>

```cj
public func wDestroyMenu(hMenu: HMENU): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||

<h2 id="func-wdestroywindowhwnd">func wDestroyWindow(HWND)</h2>

```cj
public func wDestroyWindow(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wdispatchmessagelpmsg">func wDispatchMessage(LPMSG)</h2>

```cj
public func wDispatchMessage(lpMsg: LPMSG): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||

<h2 id="func-wdrawmenubarhwnd">func wDrawMenuBar(HWND)</h2>

```cj
public func wDrawMenuBar(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wemptyclipboard">func wEmptyClipboard()</h2>

```cj
public func wEmptyClipboard(): Bool
```


<h2 id="func-wenablemenuitemhmenuuintuint">func wEnableMenuItem(HMENU,UINT,UINT)</h2>

```cj
public func wEnableMenuItem(hMenu: HMENU, uIDEnableItem: UINT, uEnable: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDEnableItem|UINT||
|uEnable|UINT||

<h2 id="func-wenablewindowhwndbool">func wEnableWindow(HWND,Bool)</h2>

```cj
public func wEnableWindow(hWnd: HWND, bEnable: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bEnable|Bool||

<h2 id="func-wenddeferwindowposhdwp">func wEndDeferWindowPos(HDWP)</h2>

```cj
public func wEndDeferWindowPos(hWinPosInfo: HDWP): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWinPosInfo|HDWP||

<h2 id="func-wendmenu">func wEndMenu()</h2>

```cj
public func wEndMenu(): Bool
```


<h2 id="func-wenumclipboardformatsuint">func wEnumClipboardFormats(UINT)</h2>

```cj
public func wEnumClipboardFormats(format: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|format|UINT||

<h2 id="func-wenumdisplaymonitorshdclpcrectcfunchmonitorhdclprectlparam-winboollparam">func wEnumDisplayMonitors(HDC,LPCRECT,CFunc<(HMONITOR,HDC,LPRECT,LPARAM)->WINBOOL>,LPARAM)</h2>

```cj
public func wEnumDisplayMonitors(hdc: HDC, lprcClip: LPCRECT, lpfnEnum: CFunc <(HMONITOR, HDC, LPRECT, LPARAM) -> WINBOOL >, dwData: LPARAM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hdc|HDC||
|lprcClip|LPCRECT||
|lpfnEnum|CFunc<(HMONITOR,HDC,LPRECT,LPARAM)->WINBOOL>||
|dwData|LPARAM||

<h2 id="func-wexitthreaddword">func wExitThread(DWORD)</h2>

```cj
public func wExitThread(dwExitCode: DWORD): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|dwExitCode|DWORD||

<h2 id="func-wflashwindowhwndbool">func wFlashWindow(HWND,Bool)</h2>

```cj
public func wFlashWindow(hWnd: HWND, bInvert: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bInvert|Bool||

<h2 id="func-wflashwindowexflashwinfo">func wFlashWindowEx(FLASHWINFO)</h2>

```cj
public func wFlashWindowEx(pfwi: FLASHWINFO): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pfwi|FLASHWINFO||

<h2 id="func-wgetactivewindow">func wGetActiveWindow()</h2>

```cj
public func wGetActiveWindow(): HWND
```


<h2 id="func-wgetasynckeystateint">func wGetAsyncKeyState(INT)</h2>

```cj
public func wGetAsyncKeyState(vKey: INT): SHORT
```


参数: 

|名称|类型|描述|
|---|---|---|
|vKey|INT||

<h2 id="func-wgetcapture">func wGetCapture()</h2>

```cj
public func wGetCapture(): HWND
```


<h2 id="func-wgetcaretblinktime">func wGetCaretBlinkTime()</h2>

```cj
public func wGetCaretBlinkTime(): UINT
```


<h2 id="func-wgetcaretposlppoint">func wGetCaretPos(LPPOINT)</h2>

```cj
public func wGetCaretPos(lpPoint: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpPoint|LPPOINT||

<h2 id="func-wgetclassinfoexhinstancelpcwstrlpwndclassexw">func wGetClassInfoEx(HINSTANCE,LPCWSTR,LPWNDCLASSEXW)</h2>

```cj
public func wGetClassInfoEx(hInstance: HINSTANCE, lpszClass: LPCWSTR, lpwcx: LPWNDCLASSEXW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hInstance|HINSTANCE||
|lpszClass|LPCWSTR||
|lpwcx|LPWNDCLASSEXW||

<h2 id="func-wgetclasslonghwndint">func wGetClassLong(HWND,INT)</h2>

```cj
public func wGetClassLong(hWnd: HWND, nIndex: INT): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wgetclasslongptrhwndint">func wGetClassLongPtr(HWND,INT)</h2>

```cj
public func wGetClassLongPtr(hWnd: HWND, nIndex: INT): ULONG_PTR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wgetclasswordhwndint">func wGetClassWord(HWND,INT)</h2>

```cj
public func wGetClassWord(hWnd: HWND, nIndex: INT): WORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wgetclientrecthwndlprect">func wGetClientRect(HWND,LPRECT)</h2>

```cj
public func wGetClientRect(hWnd: HWND, lpRect: LPRECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpRect|LPRECT||

<h2 id="func-wgetclipcursorlprect">func wGetClipCursor(LPRECT)</h2>

```cj
public func wGetClipCursor(lpRect: LPRECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpRect|LPRECT||

<h2 id="func-wgetclipboarddatauint">func wGetClipboardData(UINT)</h2>

```cj
public func wGetClipboardData(uFormat: UINT): HANDLE
```


参数: 

|名称|类型|描述|
|---|---|---|
|uFormat|UINT||

<h2 id="func-wgetclipboardformatnamewuintlpwstrint">func wGetClipboardFormatNameW(UINT,LPWSTR,INT)</h2>

```cj
public func wGetClipboardFormatNameW(format: UINT, lpszFormatName: LPWSTR, cchMaxCount: INT): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|format|UINT||
|lpszFormatName|LPWSTR||
|cchMaxCount|INT||

<h2 id="func-wgetclipboardowner">func wGetClipboardOwner()</h2>

```cj
public func wGetClipboardOwner(): HWND
```


<h2 id="func-wgetclipboardsequencenumber">func wGetClipboardSequenceNumber()</h2>

```cj
public func wGetClipboardSequenceNumber(): DWORD
```


<h2 id="func-wgetclipboardviewer">func wGetClipboardViewer()</h2>

```cj
public func wGetClipboardViewer(): HWND
```


<h2 id="func-wgetconsolewindow">func wGetConsoleWindow()</h2>

```cj
public func wGetConsoleWindow(): HWND
```


<h2 id="func-wgetcurrentprocess">func wGetCurrentProcess()</h2>

```cj
public func wGetCurrentProcess(): HANDLE
```


<h2 id="func-wgetcurrentprocessid">func wGetCurrentProcessId()</h2>

```cj
public func wGetCurrentProcessId(): DWORD
```


<h2 id="func-wgetcurrentthread">func wGetCurrentThread()</h2>

```cj
public func wGetCurrentThread(): HANDLE
```


<h2 id="func-wgetcurrentthreadid">func wGetCurrentThreadId()</h2>

```cj
public func wGetCurrentThreadId(): DWORD
```


<h2 id="func-wgetcursor">func wGetCursor()</h2>

```cj
public func wGetCursor(): HCURSOR
```


<h2 id="func-wgetcursorposlppoint">func wGetCursorPos(LPPOINT)</h2>

```cj
public func wGetCursorPos(lpPoint: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpPoint|LPPOINT||

<h2 id="func-wgetdcexhwndhrgndword">func wGetDCEx(HWND,HRGN,DWORD)</h2>

```cj
public func wGetDCEx(hWnd: HWND, hrgnClip: HRGN, flags: DWORD): HDC
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hrgnClip|HRGN||
|flags|DWORD||

<h2 id="func-wgetdesktopwindow">func wGetDesktopWindow()</h2>

```cj
public func wGetDesktopWindow(): HWND
```


<h2 id="func-wgetfileattributeslpcwstr">func wGetFileAttributes(LPCWSTR)</h2>

```cj
public func wGetFileAttributes(lpFileName: LPCWSTR): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpFileName|LPCWSTR||

<h2 id="func-wgetfocus">func wGetFocus()</h2>

```cj
public func wGetFocus(): HWND
```


<h2 id="func-wgetkeystateint">func wGetKeyState(INT)</h2>

```cj
public func wGetKeyState(nVirtKey: INT): SHORT
```


参数: 

|名称|类型|描述|
|---|---|---|
|nVirtKey|INT||

<h2 id="func-wgetkeyboardlayoutdword">func wGetKeyboardLayout(DWORD)</h2>

```cj
public func wGetKeyboardLayout(idThread: DWORD): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||

<h2 id="func-wgetkeyboardlayoutlistintcpointerhkl">func wGetKeyboardLayoutList(INT,CPointer<HKL>)</h2>

```cj
public func wGetKeyboardLayoutList(nBuff: INT, lpList: CPointer < HKL >): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|nBuff|INT||
|lpList|CPointer<HKL>||

<h2 id="func-wgetkeyboardlayoutnamealpstr">func wGetKeyboardLayoutNameA(LPSTR)</h2>

```cj
public func wGetKeyboardLayoutNameA(pwszKLID: LPSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPSTR||

<h2 id="func-wgetkeyboardlayoutnamewlpwstr">func wGetKeyboardLayoutNameW(LPWSTR)</h2>

```cj
public func wGetKeyboardLayoutNameW(pwszKLID: LPWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPWSTR||

<h2 id="func-wgetkeyboardstatepbyte">func wGetKeyboardState(PBYTE)</h2>

```cj
public func wGetKeyboardState(lpKeyState: PBYTE): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpKeyState|PBYTE||

<h2 id="func-wgetlparamxint64">func wGetLParamX(Int64)</h2>

```cj
public func wGetLParamX(l: Int64): Int32
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|Int64||

<h2 id="func-wgetlparamyint64">func wGetLParamY(Int64)</h2>

```cj
public func wGetLParamY(l: Int64): Int32
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|Int64||

<h2 id="func-wgetlasterror">func wGetLastError()</h2>

```cj
public func wGetLastError(): UInt32
```


<h2 id="func-wgetmenuhwnd">func wGetMenu(HWND)</h2>

```cj
public func wGetMenu(hWnd: HWND): HMENU
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wgetmenucheckmarkdimensions">func wGetMenuCheckMarkDimensions()</h2>

```cj
public func wGetMenuCheckMarkDimensions(): LONG
```


<h2 id="func-wgetmenudefaultitemhmenuuintuint">func wGetMenuDefaultItem(HMENU,UINT,UINT)</h2>

```cj
public func wGetMenuDefaultItem(hMenu: HMENU, fByPos: UINT, gmdiFlags: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|fByPos|UINT||
|gmdiFlags|UINT||

<h2 id="func-wgetmenuinfohmenulpmenuinfo">func wGetMenuInfo(HMENU,LPMENUINFO)</h2>

```cj
public func wGetMenuInfo(unnamedParam1: HMENU, unnamedParam2: LPMENUINFO): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|unnamedParam1|HMENU||
|unnamedParam2|LPMENUINFO||

<h2 id="func-wgetmenuitemcounthmenu">func wGetMenuItemCount(HMENU)</h2>

```cj
public func wGetMenuItemCount(hMenu: HMENU): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||

<h2 id="func-wgetmenuitemidhmenuint">func wGetMenuItemID(HMENU,INT)</h2>

```cj
public func wGetMenuItemID(hMenu: HMENU, nPos: INT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|nPos|INT||

<h2 id="func-wgetmenuiteminfohmenuuintint32lpmenuiteminfow">func wGetMenuItemInfo(HMENU,UINT,Int32,LPMENUITEMINFOW)</h2>

```cj
public func wGetMenuItemInfo(hmenu: HMENU, item: UINT, fByPosition: Int32, lpmii: LPMENUITEMINFOW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPosition|Int32||
|lpmii|LPMENUITEMINFOW||

<h2 id="func-wgetmenuitemrecthwndhmenuuintlprect">func wGetMenuItemRect(HWND,HMENU,UINT,LPRECT)</h2>

```cj
public func wGetMenuItemRect(hWnd: HWND, hMenu: HMENU, uItem: UINT, lprcItem: LPRECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|uItem|UINT||
|lprcItem|LPRECT||

<h2 id="func-wgetmenustatehmenuuintuint">func wGetMenuState(HMENU,UINT,UINT)</h2>

```cj
public func wGetMenuState(hMenu: HMENU, uId: UINT, uFlags: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uId|UINT||
|uFlags|UINT||

<h2 id="func-wgetmenustringhmenuuintlpwstrintuint">func wGetMenuString(HMENU,UINT,LPWSTR,INT,UINT)</h2>

```cj
public func wGetMenuString(hMenu: HMENU, uIDItem: UINT, lpString: LPWSTR, cchMax: INT, flags: UINT): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uIDItem|UINT||
|lpString|LPWSTR||
|cchMax|INT||
|flags|UINT||

<h2 id="func-wgetmessagelpmsghwnduintuint">func wGetMessage(LPMSG,HWND,UINT,UINT)</h2>

```cj
public func wGetMessage(lpMsg: LPMSG, hWnd: HWND, wMsgFilterMin: UINT, wMsgFilterMax: UINT): Int32
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
|hWnd|HWND||
|wMsgFilterMin|UINT||
|wMsgFilterMax|UINT||

<h2 id="func-wgetmodulehandlewlpcwstr">func wGetModuleHandleW(LPCWSTR)</h2>

```cj
public func wGetModuleHandleW(lpModuleName: LPCWSTR): HMODULE
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpModuleName|LPCWSTR||

<h2 id="func-wgetmonitorinfowhmonitorlpmonitorinfo">func wGetMonitorInfoW(HMONITOR,LPMONITORINFO)</h2>

```cj
public func wGetMonitorInfoW(hMonitor: HMONITOR, lpmi: LPMONITORINFO): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMonitor|HMONITOR||
|lpmi|LPMONITORINFO||

<h2 id="func-wgetnextdlggroupitemhwndhwndbool">func wGetNextDlgGroupItem(HWND,HWND,Bool)</h2>

```cj
public func wGetNextDlgGroupItem(hDlg: HWND, hCtl: HWND, bPrevious: Bool): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|hCtl|HWND||
|bPrevious|Bool||

<h2 id="func-wgetnextdlgtabitemhwndhwndbool">func wGetNextDlgTabItem(HWND,HWND,Bool)</h2>

```cj
public func wGetNextDlgTabItem(hDlg: HWND, hCtl: HWND, bPrevious: Bool): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|hCtl|HWND||
|bPrevious|Bool||

<h2 id="func-wgetopenclipboardwindow">func wGetOpenClipboardWindow()</h2>

```cj
public func wGetOpenClipboardWindow(): HWND
```


<h2 id="func-wgetparenthwnd">func wGetParent(HWND)</h2>

```cj
public func wGetParent(hWnd: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wgetpriorityclipboardformatcpointeruintint">func wGetPriorityClipboardFormat(CPointer<UINT>,INT)</h2>

```cj
public func wGetPriorityClipboardFormat(paFormatPriorityList: CPointer < UINT >, cFormats: INT): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|paFormatPriorityList|CPointer<UINT>||
|cFormats|INT||

<h2 id="func-wgetsubmenuhmenuint">func wGetSubMenu(HMENU,INT)</h2>

```cj
public func wGetSubMenu(hMenu: HMENU, nPos: INT): HMENU
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|nPos|INT||

<h2 id="func-wgetsystemmenuhwndbool">func wGetSystemMenu(HWND,Bool)</h2>

```cj
public func wGetSystemMenu(hWnd: HWND, bRevert: Bool): HMENU
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|bRevert|Bool||

<h2 id="func-wgetupdatedclipboardformatspuintuintpuint">func wGetUpdatedClipboardFormats(PUINT,UINT,PUINT)</h2>

```cj
public func wGetUpdatedClipboardFormats(lpuiFormats: PUINT, cFormats: UINT, pcFormatsOut: PUINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpuiFormats|PUINT||
|cFormats|UINT||
|pcFormatsOut|PUINT||

<h2 id="func-wgetwindowdchwnd">func wGetWindowDC(HWND)</h2>

```cj
public func wGetWindowDC(hWnd: HWND): HDC
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wgetwindowlonghwndint">func wGetWindowLong(HWND,INT)</h2>

```cj
public func wGetWindowLong(hWnd: HWND, nIndex: INT): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wgetwindowlongptrhwndint">func wGetWindowLongPtr(HWND,INT)</h2>

```cj
public func wGetWindowLongPtr(hWnd: HWND, nIndex: INT): LONG_PTR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wgetwindowrecthwndlprect">func wGetWindowRect(HWND,LPRECT)</h2>

```cj
public func wGetWindowRect(hWnd: HWND, lpRect: LPRECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpRect|LPRECT||

<h2 id="func-wgetwindowwordhwndint">func wGetWindowWord(HWND,INT)</h2>

```cj
public func wGetWindowWord(hWnd: HWND, nIndex: INT): WORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||

<h2 id="func-wglobalallocuintsize_t">func wGlobalAlloc(UINT,SIZE_T)</h2>

```cj
public func wGlobalAlloc(uFlags: UINT, dwBytes: SIZE_T): HGLOBAL
```


参数: 

|名称|类型|描述|
|---|---|---|
|uFlags|UINT||
|dwBytes|SIZE_T||

<h2 id="func-wglobalfreehglobal">func wGlobalFree(HGLOBAL)</h2>

```cj
public func wGlobalFree(hMem: HGLOBAL): HGLOBAL
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||

<h2 id="func-wgloballockhglobal">func wGlobalLock(HGLOBAL)</h2>

```cj
public func wGlobalLock(hMem: HGLOBAL): LPVOID
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||

<h2 id="func-wglobalreallochglobalsize_tuint">func wGlobalReAlloc(HGLOBAL,SIZE_T,UINT)</h2>

```cj
public func wGlobalReAlloc(hMem: HGLOBAL, dwBytes: SIZE_T, uFlags: UINT): HGLOBAL
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||
|dwBytes|SIZE_T||
|uFlags|UINT||

<h2 id="func-wglobalsizehglobal">func wGlobalSize(HGLOBAL)</h2>

```cj
public func wGlobalSize(hMem: HGLOBAL): SIZE_T
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||

<h2 id="func-wglobalunlockhglobal">func wGlobalUnlock(HGLOBAL)</h2>

```cj
public func wGlobalUnlock(hMem: HGLOBAL): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HGLOBAL||

<h2 id="func-whidecarethwnd">func wHideCaret(HWND)</h2>

```cj
public func wHideCaret(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-whilitemenuitemhwndhmenuuintuint">func wHiliteMenuItem(HWND,HMENU,UINT,UINT)</h2>

```cj
public func wHiliteMenuItem(hWnd: HWND, hMenu: HMENU, uIDHiliteItem: UINT, uHilite: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|uIDHiliteItem|UINT||
|uHilite|UINT||

<h2 id="func-winitiateshutdownalpstrlpstrdworddworddword">func wInitiateShutdownA(LPSTR,LPSTR,DWORD,DWORD,DWORD)</h2>

```cj
public func wInitiateShutdownA(lpMachineName: LPSTR, lpMessage: LPSTR, dwGracePeriod: DWORD, dwShutdownFlags: DWORD, dwReason: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwGracePeriod|DWORD||
|dwShutdownFlags|DWORD||
|dwReason|DWORD||

<h2 id="func-winitiateshutdownwlpwstrlpwstrdworddworddword">func wInitiateShutdownW(LPWSTR,LPWSTR,DWORD,DWORD,DWORD)</h2>

```cj
public func wInitiateShutdownW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwGracePeriod: DWORD, dwShutdownFlags: DWORD, dwReason: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwGracePeriod|DWORD||
|dwShutdownFlags|DWORD||
|dwReason|DWORD||

<h2 id="func-winitiatesystemshutdownalpstrlpstrdwordboolbool">func wInitiateSystemShutdownA(LPSTR,LPSTR,DWORD,Bool,Bool)</h2>

```cj
public func wInitiateSystemShutdownA(lpMachineName: LPSTR, lpMessage: LPSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||

<h2 id="func-winitiatesystemshutdownexalpstrlpstrdwordboolbooldword">func wInitiateSystemShutdownExA(LPSTR,LPSTR,DWORD,Bool,Bool,DWORD)</h2>

```cj
public func wInitiateSystemShutdownExA(lpMachineName: LPSTR, lpMessage: LPSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool, dwReason: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPSTR||
|lpMessage|LPSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
|dwReason|DWORD||

<h2 id="func-winitiatesystemshutdownexwlpwstrlpwstrdwordboolbooldword">func wInitiateSystemShutdownExW(LPWSTR,LPWSTR,DWORD,Bool,Bool,DWORD)</h2>

```cj
public func wInitiateSystemShutdownExW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool, dwReason: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||
|dwReason|DWORD||

<h2 id="func-winitiatesystemshutdownwlpwstrlpwstrdwordboolbool">func wInitiateSystemShutdownW(LPWSTR,LPWSTR,DWORD,Bool,Bool)</h2>

```cj
public func wInitiateSystemShutdownW(lpMachineName: LPWSTR, lpMessage: LPWSTR, dwTimeout: DWORD, bForceAppsClosed: Bool, bRebootAfterShutdown: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPWSTR||
|lpMessage|LPWSTR||
|dwTimeout|DWORD||
|bForceAppsClosed|Bool||
|bRebootAfterShutdown|Bool||

<h2 id="func-winsertmenuhmenuuintuintuint_ptrlpwstr">func wInsertMenu(HMENU,UINT,UINT,UINT_PTR,LPWSTR)</h2>

```cj
public func wInsertMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||

<h2 id="func-winsertmenuitemhmenuuintint32lpcmenuiteminfow">func wInsertMenuItem(HMENU,UINT,Int32,LPCMENUITEMINFOW)</h2>

```cj
public func wInsertMenuItem(hmenu: HMENU, item: UINT, fByPosition: Int32, lpmi: LPCMENUITEMINFOW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPosition|Int32||
|lpmi|LPCMENUITEMINFOW||

<h2 id="func-wischildhwndhwnd">func wIsChild(HWND,HWND)</h2>

```cj
public func wIsChild(hWndParent: HWND, hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndParent|HWND||
|hWnd|HWND||

<h2 id="func-wisclipboardformatavailableuint">func wIsClipboardFormatAvailable(UINT)</h2>

```cj
public func wIsClipboardFormatAvailable(format: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|format|UINT||

<h2 id="func-wisdialogmessagehwndlpmsg">func wIsDialogMessage(HWND,LPMSG)</h2>

```cj
public func wIsDialogMessage(hDlg: HWND, lpMsg: LPMSG): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hDlg|HWND||
|lpMsg|LPMSG||

<h2 id="func-wiswindowhwnd">func wIsWindow(HWND)</h2>

```cj
public func wIsWindow(hwnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wiswindowenabledhwnd">func wIsWindowEnabled(HWND)</h2>

```cj
public func wIsWindowEnabled(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wiswindowvisiblehwnd">func wIsWindowVisible(HWND)</h2>

```cj
public func wIsWindowVisible(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wkilltimerhwnduint_ptr">func wKillTimer(HWND,UINT_PTR)</h2>

```cj
public func wKillTimer(hWnd: HWND, uIDEvent: UINT_PTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|uIDEvent|UINT_PTR||

<h2 id="func-wloadimagehinstancelpcwstruintintintuint">func wLoadImage(HINSTANCE,LPCWSTR,UINT,INT,INT,UINT)</h2>

```cj
public func wLoadImage(hInst: HINSTANCE, name: LPCWSTR, typeVal: UINT, cx: INT, cy: INT, fuLoad: UINT): HANDLE
```


参数: 

|名称|类型|描述|
|---|---|---|
|hInst|HINSTANCE||
|name|LPCWSTR||
|typeVal|UINT||
|cx|INT||
|cy|INT||
|fuLoad|UINT||

<h2 id="func-wloadkeyboardlayoutalpcstruint">func wLoadKeyboardLayoutA(LPCSTR,UINT)</h2>

```cj
public func wLoadKeyboardLayoutA(pwszKLID: LPCSTR, Flags: UINT): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPCSTR||
|Flags|UINT||

<h2 id="func-wloadkeyboardlayoutwlpcwstruint">func wLoadKeyboardLayoutW(LPCWSTR,UINT)</h2>

```cj
public func wLoadKeyboardLayoutW(pwszKLID: LPCWSTR, Flags: UINT): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|pwszKLID|LPCWSTR||
|Flags|UINT||

<h2 id="func-wlocalreallochlocalsize_tuint">func wLocalReAlloc(HLOCAL,SIZE_T,UINT)</h2>

```cj
public func wLocalReAlloc(hMem: HLOCAL, uBytes: SIZE_T, uFlags: UINT): HLOCAL
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMem|HLOCAL||
|uBytes|SIZE_T||
|uFlags|UINT||

<h2 id="func-wmapwindowpointshwndhwndlppointuint">func wMapWindowPoints(HWND,HWND,LPPOINT,UINT)</h2>

```cj
public func wMapWindowPoints(hWndFrom: HWND, hWndTo: HWND, lpPoints: LPPOINT, cPoints: UINT): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndFrom|HWND||
|hWndTo|HWND||
|lpPoints|LPPOINT||
|cPoints|UINT||

<h2 id="func-wmemcpycpointerunitcpointerunitsize_t">func wMemcpy(CPointer<Unit>,CPointer<Unit>,SIZE_T)</h2>

```cj
public func wMemcpy(_Dst: CPointer < Unit >, _Src: CPointer < Unit >, _Size: SIZE_T): CPointer < Unit >
```


参数: 

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Src|CPointer<Unit>||
|_Size|SIZE_T||

<h2 id="func-wmemmovecpointerunitcpointerunitsize_t">func wMemmove(CPointer<Unit>,CPointer<Unit>,SIZE_T)</h2>

```cj
public func wMemmove(_Dst: CPointer < Unit >, _Src: CPointer < Unit >, _Size: SIZE_T): CPointer < Unit >
```


参数: 

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Src|CPointer<Unit>||
|_Size|SIZE_T||

<h2 id="func-wmemsetcpointerunitintsize_t">func wMemset(CPointer<Unit>,INT,SIZE_T)</h2>

```cj
public func wMemset(_Dst: CPointer < Unit >, _Val: INT, _Size: SIZE_T): CPointer < Unit >
```


参数: 

|名称|类型|描述|
|---|---|---|
|_Dst|CPointer<Unit>||
|_Val|INT||
|_Size|SIZE_T||

<h2 id="func-wmenuitemfrompointhwndhmenupoint">func wMenuItemFromPoint(HWND,HMENU,POINT)</h2>

```cj
public func wMenuItemFromPoint(hWnd: HWND, hMenu: HMENU, ptScreen: POINT): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||
|ptScreen|POINT||

<h2 id="func-wmodifymenuhmenuuintuintuint_ptrlpwstr">func wModifyMenu(HMENU,UINT,UINT,UINT_PTR,LPWSTR)</h2>

```cj
public func wModifyMenu(hMnu: HMENU, uPosition: UINT, uFlags: UINT, uIDNewItem: UINT_PTR, lpNewItem: LPWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMnu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|uIDNewItem|UINT_PTR||
|lpNewItem|LPWSTR||

<h2 id="func-wmovewindowhwndintintintintbool">func wMoveWindow(HWND,INT,INT,INT,INT,Bool)</h2>

```cj
public func wMoveWindow(hWnd: HWND, x: INT, y: INT, nWidth: INT, nHeight: INT, bRepaint: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|x|INT||
|y|INT||
|nWidth|INT||
|nHeight|INT||
|bRepaint|Bool||

<h2 id="func-wopenclipboardhwnd">func wOpenClipboard(HWND)</h2>

```cj
public func wOpenClipboard(hWndNewOwner: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndNewOwner|HWND||

<h2 id="func-wpeekmessagelpmsghwnduintuintuint">func wPeekMessage(LPMSG,HWND,UINT,UINT,UINT)</h2>

```cj
public func wPeekMessage(lpMsg: LPMSG, hWnd: HWND, wMsgFilterMin: UINT, wMsgFilterMax: UINT, wRemoveMsg: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||
|hWnd|HWND||
|wMsgFilterMin|UINT||
|wMsgFilterMax|UINT||
|wRemoveMsg|UINT||

<h2 id="func-wpostmessagewhwnduintwparamlparam">func wPostMessageW(HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wPostMessageW(hwnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wptinrectlpcrectpoint">func wPtInRect(LPCRECT,POINT)</h2>

```cj
public func wPtInRect(lprc: LPCRECT, pt: POINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lprc|LPCRECT||
|pt|POINT||

<h2 id="func-wregclosekeyhkey">func wRegCloseKey(HKEY)</h2>

```cj
public func wRegCloseKey(hKey: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||

<h2 id="func-wregconnectregistryalpcstrhkeyphkey">func wRegConnectRegistryA(LPCSTR,HKEY,PHKEY)</h2>

```cj
public func wRegConnectRegistryA(lpMachineName: LPCSTR, hKey: HKEY, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCSTR||
|hKey|HKEY||
|phkResult|PHKEY||

<h2 id="func-wregconnectregistryexalpcstrhkeyulongphkey">func wRegConnectRegistryExA(LPCSTR,HKEY,ULONG,PHKEY)</h2>

```cj
public func wRegConnectRegistryExA(lpMachineName: LPCSTR, hKey: HKEY, Flags: ULONG, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCSTR||
|hKey|HKEY||
|Flags|ULONG||
|phkResult|PHKEY||

<h2 id="func-wregconnectregistryexwlpcwstrhkeyulongphkey">func wRegConnectRegistryExW(LPCWSTR,HKEY,ULONG,PHKEY)</h2>

```cj
public func wRegConnectRegistryExW(lpMachineName: LPCWSTR, hKey: HKEY, Flags: ULONG, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCWSTR||
|hKey|HKEY||
|Flags|ULONG||
|phkResult|PHKEY||

<h2 id="func-wregconnectregistrywlpcwstrhkeyphkey">func wRegConnectRegistryW(LPCWSTR,HKEY,PHKEY)</h2>

```cj
public func wRegConnectRegistryW(lpMachineName: LPCWSTR, hKey: HKEY, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMachineName|LPCWSTR||
|hKey|HKEY||
|phkResult|PHKEY||

<h2 id="func-wregcopytreeahkeylpcstrhkey">func wRegCopyTreeA(HKEY,LPCSTR,HKEY)</h2>

```cj
public func wRegCopyTreeA(hKeySrc: HKEY, lpSubKey: LPCSTR, hKeyDest: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKeySrc|HKEY||
|lpSubKey|LPCSTR||
|hKeyDest|HKEY||

<h2 id="func-wregcopytreewhkeylpcwstrhkey">func wRegCopyTreeW(HKEY,LPCWSTR,HKEY)</h2>

```cj
public func wRegCopyTreeW(hKeySrc: HKEY, lpSubKey: LPCWSTR, hKeyDest: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKeySrc|HKEY||
|lpSubKey|LPCWSTR||
|hKeyDest|HKEY||

<h2 id="func-wregcreatekeyahkeylpcstrphkey">func wRegCreateKeyA(HKEY,LPCSTR,PHKEY)</h2>

```cj
public func wRegCreateKeyA(hKey: HKEY, lpSubKey: LPCSTR, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|phkResult|PHKEY||

<h2 id="func-wregcreatekeyexahkeylpcstrdwordlpstrdwordregsamlpsecurity_attributesphkeylpdword">func wRegCreateKeyExA(HKEY,LPCSTR,DWORD,LPSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD)</h2>

```cj
public func wRegCreateKeyExA(hKey: HKEY, lpSubKey: LPCSTR, Reserved: DWORD, lpClass: LPSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD): LONG
```


参数: 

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

<h2 id="func-wregcreatekeyexwhkeylpcwstrdwordlpwstrdwordregsamlpsecurity_attributesphkeylpdword">func wRegCreateKeyExW(HKEY,LPCWSTR,DWORD,LPWSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD)</h2>

```cj
public func wRegCreateKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, Reserved: DWORD, lpClass: LPWSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD): LONG
```


参数: 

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

<h2 id="func-wregcreatekeytransactedahkeylpcstrdwordlpstrdwordregsamlpsecurity_attributesphkeylpdwordhandlepvoid">func wRegCreateKeyTransactedA(HKEY,LPCSTR,DWORD,LPSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD,HANDLE,PVOID)</h2>

```cj
public func wRegCreateKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, Reserved: DWORD, lpClass: LPSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD, hTransaction: HANDLE, pExtendedParemeter: PVOID): LONG
```


参数: 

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

<h2 id="func-wregcreatekeytransactedwhkeylpcwstrdwordlpwstrdwordregsamlpsecurity_attributesphkeylpdwordhandlepvoid">func wRegCreateKeyTransactedW(HKEY,LPCWSTR,DWORD,LPWSTR,DWORD,REGSAM,LPSECURITY_ATTRIBUTES,PHKEY,LPDWORD,HANDLE,PVOID)</h2>

```cj
public func wRegCreateKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, Reserved: DWORD, lpClass: LPWSTR, dwOptions: DWORD, samDesired: REGSAM, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, phkResult: PHKEY, lpdwDisposition: LPDWORD, hTransaction: HANDLE, pExtendedParemeter: PVOID): LONG
```


参数: 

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

<h2 id="func-wregcreatekeywhkeylpcwstrphkey">func wRegCreateKeyW(HKEY,LPCWSTR,PHKEY)</h2>

```cj
public func wRegCreateKeyW(hKey: HKEY, lpSubKey: LPCWSTR, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|phkResult|PHKEY||

<h2 id="func-wregdeletekeyahkeylpcstr">func wRegDeleteKeyA(HKEY,LPCSTR)</h2>

```cj
public func wRegDeleteKeyA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||

<h2 id="func-wregdeletekeyexahkeylpcstrregsamdword">func wRegDeleteKeyExA(HKEY,LPCSTR,REGSAM,DWORD)</h2>

```cj
public func wRegDeleteKeyExA(hKey: HKEY, lpSubKey: LPCSTR, samDesired: REGSAM, Reserved: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|samDesired|REGSAM||
|Reserved|DWORD||

<h2 id="func-wregdeletekeyexwhkeylpcwstrregsamdword">func wRegDeleteKeyExW(HKEY,LPCWSTR,REGSAM,DWORD)</h2>

```cj
public func wRegDeleteKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, samDesired: REGSAM, Reserved: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|samDesired|REGSAM||
|Reserved|DWORD||

<h2 id="func-wregdeletekeytransactedahkeylpcstrregsamdwordhandlepvoid">func wRegDeleteKeyTransactedA(HKEY,LPCSTR,REGSAM,DWORD,HANDLE,PVOID)</h2>

```cj
public func wRegDeleteKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, samDesired: REGSAM, Reserved: DWORD, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||

<h2 id="func-wregdeletekeytransactedwhkeylpcwstrregsamdwordhandlepvoid">func wRegDeleteKeyTransactedW(HKEY,LPCWSTR,REGSAM,DWORD,HANDLE,PVOID)</h2>

```cj
public func wRegDeleteKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, samDesired: REGSAM, Reserved: DWORD, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|samDesired|REGSAM||
|Reserved|DWORD||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||

<h2 id="func-wregdeletekeyvalueahkeylpcstrlpcstr">func wRegDeleteKeyValueA(HKEY,LPCSTR,LPCSTR)</h2>

```cj
public func wRegDeleteKeyValueA(hKey: HKEY, lpSubKey: LPCSTR, lpValueName: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpValueName|LPCSTR||

<h2 id="func-wregdeletekeyvaluewhkeylpcwstrlpcwstr">func wRegDeleteKeyValueW(HKEY,LPCWSTR,LPCWSTR)</h2>

```cj
public func wRegDeleteKeyValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpValueName: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpValueName|LPCWSTR||

<h2 id="func-wregdeletekeywhkeylpcwstr">func wRegDeleteKeyW(HKEY,LPCWSTR)</h2>

```cj
public func wRegDeleteKeyW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||

<h2 id="func-wregdeletetreeahkeylpcstr">func wRegDeleteTreeA(HKEY,LPCSTR)</h2>

```cj
public func wRegDeleteTreeA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||

<h2 id="func-wregdeletetreewhkeylpcwstr">func wRegDeleteTreeW(HKEY,LPCWSTR)</h2>

```cj
public func wRegDeleteTreeW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||

<h2 id="func-wregdeletevalueahkeylpcstr">func wRegDeleteValueA(HKEY,LPCSTR)</h2>

```cj
public func wRegDeleteValueA(hKey: HKEY, lpValueName: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||

<h2 id="func-wregdeletevaluewhkeylpcwstr">func wRegDeleteValueW(HKEY,LPCWSTR)</h2>

```cj
public func wRegDeleteValueW(hKey: HKEY, lpValueName: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||

<h2 id="func-wregdisablepredefinedcache">func wRegDisablePredefinedCache()</h2>

```cj
public func wRegDisablePredefinedCache(): LONG
```


<h2 id="func-wregdisablepredefinedcacheex">func wRegDisablePredefinedCacheEx()</h2>

```cj
public func wRegDisablePredefinedCacheEx(): LONG
```


<h2 id="func-wregdisablereflectionkeyhkey">func wRegDisableReflectionKey(HKEY)</h2>

```cj
public func wRegDisableReflectionKey(hBase: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||

<h2 id="func-wregenablereflectionkeyhkey">func wRegEnableReflectionKey(HKEY)</h2>

```cj
public func wRegEnableReflectionKey(hBase: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||

<h2 id="func-wregenumkeyahkeydwordlpstrdword">func wRegEnumKeyA(HKEY,DWORD,LPSTR,DWORD)</h2>

```cj
public func wRegEnumKeyA(hKey: HKEY, dwIndex: DWORD, lpName: LPSTR, cchName: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPSTR||
|cchName|DWORD||

<h2 id="func-wregenumkeyexahkeydwordlpstrlpdwordlpdwordlpstrlpdwordpfiletime">func wRegEnumKeyExA(HKEY,DWORD,LPSTR,LPDWORD,LPDWORD,LPSTR,LPDWORD,PFILETIME)</h2>

```cj
public func wRegEnumKeyExA(hKey: HKEY, dwIndex: DWORD, lpName: LPSTR, lpcchName: LPDWORD, lpReserved: LPDWORD, lpClass: LPSTR, lpcchClass: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```


参数: 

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

<h2 id="func-wregenumkeyexwhkeydwordlpwstrlpdwordlpdwordlpwstrlpdwordpfiletime">func wRegEnumKeyExW(HKEY,DWORD,LPWSTR,LPDWORD,LPDWORD,LPWSTR,LPDWORD,PFILETIME)</h2>

```cj
public func wRegEnumKeyExW(hKey: HKEY, dwIndex: DWORD, lpName: LPWSTR, lpcchName: LPDWORD, lpReserved: LPDWORD, lpClass: LPWSTR, lpcchClass: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```


参数: 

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

<h2 id="func-wregenumkeywhkeydwordlpwstrdword">func wRegEnumKeyW(HKEY,DWORD,LPWSTR,DWORD)</h2>

```cj
public func wRegEnumKeyW(hKey: HKEY, dwIndex: DWORD, lpName: LPWSTR, cchName: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|dwIndex|DWORD||
|lpName|LPWSTR||
|cchName|DWORD||

<h2 id="func-wregenumvalueahkeydwordlpstrlpdwordlpdwordlpdwordlpbytelpdword">func wRegEnumValueA(HKEY,DWORD,LPSTR,LPDWORD,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>

```cj
public func wRegEnumValueA(hKey: HKEY, dwIndex: DWORD, lpValueName: LPSTR, lpcchValueName: LPDWORD, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```


参数: 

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

<h2 id="func-wregenumvaluewhkeydwordlpwstrlpdwordlpdwordlpdwordlpbytelpdword">func wRegEnumValueW(HKEY,DWORD,LPWSTR,LPDWORD,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>

```cj
public func wRegEnumValueW(hKey: HKEY, dwIndex: DWORD, lpValueName: LPWSTR, lpcchValueName: LPDWORD, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```


参数: 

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

<h2 id="func-wregflushkeyhkey">func wRegFlushKey(HKEY)</h2>

```cj
public func wRegFlushKey(hKey: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||

<h2 id="func-wreggetkeysecurityhkeysecurity_informationpsecurity_descriptorlpdword">func wRegGetKeySecurity(HKEY,SECURITY_INFORMATION,PSECURITY_DESCRIPTOR,LPDWORD)</h2>

```cj
public func wRegGetKeySecurity(hKey: HKEY, SecurityInformation: SECURITY_INFORMATION, pSecurityDescriptor: PSECURITY_DESCRIPTOR, lpcbSecurityDescriptor: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|SecurityInformation|SECURITY_INFORMATION||
|pSecurityDescriptor|PSECURITY_DESCRIPTOR||
|lpcbSecurityDescriptor|LPDWORD||

<h2 id="func-wreggetvalueahkeylpcstrlpcstrdwordlpdwordpvoidlpdword">func wRegGetValueA(HKEY,LPCSTR,LPCSTR,DWORD,LPDWORD,PVOID,LPDWORD)</h2>

```cj
public func wRegGetValueA(hkey: HKEY, lpSubKey: LPCSTR, lpValue: LPCSTR, dwFlags: DWORD, pdwType: LPDWORD, pvData: PVOID, pcbData: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkey|HKEY||
|lpSubKey|LPCSTR||
|lpValue|LPCSTR||
|dwFlags|DWORD||
|pdwType|LPDWORD||
|pvData|PVOID||
|pcbData|LPDWORD||

<h2 id="func-wreggetvaluewhkeylpcwstrlpcwstrdwordlpdwordpvoidlpdword">func wRegGetValueW(HKEY,LPCWSTR,LPCWSTR,DWORD,LPDWORD,PVOID,LPDWORD)</h2>

```cj
public func wRegGetValueW(hkey: HKEY, lpSubKey: LPCWSTR, lpValue: LPCWSTR, dwFlags: DWORD, pdwType: LPDWORD, pvData: PVOID, pcbData: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkey|HKEY||
|lpSubKey|LPCWSTR||
|lpValue|LPCWSTR||
|dwFlags|DWORD||
|pdwType|LPDWORD||
|pvData|PVOID||
|pcbData|LPDWORD||

<h2 id="func-wregloadappkeyalpcstrphkeyregsamdworddword">func wRegLoadAppKeyA(LPCSTR,PHKEY,REGSAM,DWORD,DWORD)</h2>

```cj
public func wRegLoadAppKeyA(lpFile: LPCSTR, phkResult: PHKEY, samDesired: REGSAM, dwOptions: DWORD, Reserved: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpFile|LPCSTR||
|phkResult|PHKEY||
|samDesired|REGSAM||
|dwOptions|DWORD||
|Reserved|DWORD||

<h2 id="func-wregloadappkeywlpcwstrphkeyregsamdworddword">func wRegLoadAppKeyW(LPCWSTR,PHKEY,REGSAM,DWORD,DWORD)</h2>

```cj
public func wRegLoadAppKeyW(lpFile: LPCWSTR, phkResult: PHKEY, samDesired: REGSAM, dwOptions: DWORD, Reserved: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpFile|LPCWSTR||
|phkResult|PHKEY||
|samDesired|REGSAM||
|dwOptions|DWORD||
|Reserved|DWORD||

<h2 id="func-wregloadkeyahkeylpcstrlpcstr">func wRegLoadKeyA(HKEY,LPCSTR,LPCSTR)</h2>

```cj
public func wRegLoadKeyA(hKey: HKEY, lpSubKey: LPCSTR, lpFile: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpFile|LPCSTR||

<h2 id="func-wregloadkeywhkeylpcwstrlpcwstr">func wRegLoadKeyW(HKEY,LPCWSTR,LPCWSTR)</h2>

```cj
public func wRegLoadKeyW(hKey: HKEY, lpSubKey: LPCWSTR, lpFile: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpFile|LPCWSTR||

<h2 id="func-wregloadmuistringahkeylpcstrlpstrdwordlpdworddwordlpcstr">func wRegLoadMUIStringA(HKEY,LPCSTR,LPSTR,DWORD,LPDWORD,DWORD,LPCSTR)</h2>

```cj
public func wRegLoadMUIStringA(hKey: HKEY, pszValue: LPCSTR, pszOutBuf: LPSTR, cbOutBuf: DWORD, pcbData: LPDWORD, Flags: DWORD, pszDirectory: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|pszValue|LPCSTR||
|pszOutBuf|LPSTR||
|cbOutBuf|DWORD||
|pcbData|LPDWORD||
|Flags|DWORD||
|pszDirectory|LPCSTR||

<h2 id="func-wregloadmuistringwhkeylpcwstrlpwstrdwordlpdworddwordlpcwstr">func wRegLoadMUIStringW(HKEY,LPCWSTR,LPWSTR,DWORD,LPDWORD,DWORD,LPCWSTR)</h2>

```cj
public func wRegLoadMUIStringW(hKey: HKEY, pszValue: LPCWSTR, pszOutBuf: LPWSTR, cbOutBuf: DWORD, pcbData: LPDWORD, Flags: DWORD, pszDirectory: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|pszValue|LPCWSTR||
|pszOutBuf|LPWSTR||
|cbOutBuf|DWORD||
|pcbData|LPDWORD||
|Flags|DWORD||
|pszDirectory|LPCWSTR||

<h2 id="func-wregnotifychangekeyvaluehkeybooldwordhandlebool">func wRegNotifyChangeKeyValue(HKEY,Bool,DWORD,HANDLE,Bool)</h2>

```cj
public func wRegNotifyChangeKeyValue(hKey: HKEY, bWatchSubtree: Bool, dwNotifyFilter: DWORD, hEvent: HANDLE, fAsynchronous: Bool): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|bWatchSubtree|Bool||
|dwNotifyFilter|DWORD||
|hEvent|HANDLE||
|fAsynchronous|Bool||

<h2 id="func-wregopencurrentuserregsamphkey">func wRegOpenCurrentUser(REGSAM,PHKEY)</h2>

```cj
public func wRegOpenCurrentUser(samDesired: REGSAM, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|samDesired|REGSAM||
|phkResult|PHKEY||

<h2 id="func-wregopenkeyahkeylpcstrphkey">func wRegOpenKeyA(HKEY,LPCSTR,PHKEY)</h2>

```cj
public func wRegOpenKeyA(hKey: HKEY, lpSubKey: LPCSTR, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|phkResult|PHKEY||

<h2 id="func-wregopenkeyexahkeylpcstrdwordregsamphkey">func wRegOpenKeyExA(HKEY,LPCSTR,DWORD,REGSAM,PHKEY)</h2>

```cj
public func wRegOpenKeyExA(hKey: HKEY, lpSubKey: LPCSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||

<h2 id="func-wregopenkeyexwhkeylpcwstrdwordregsamphkey">func wRegOpenKeyExW(HKEY,LPCWSTR,DWORD,REGSAM,PHKEY)</h2>

```cj
public func wRegOpenKeyExW(hKey: HKEY, lpSubKey: LPCWSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||

<h2 id="func-wregopenkeytransactedahkeylpcstrdwordregsamphkeyhandlepvoid">func wRegOpenKeyTransactedA(HKEY,LPCSTR,DWORD,REGSAM,PHKEY,HANDLE,PVOID)</h2>

```cj
public func wRegOpenKeyTransactedA(hKey: HKEY, lpSubKey: LPCSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||

<h2 id="func-wregopenkeytransactedwhkeylpcwstrdwordregsamphkeyhandlepvoid">func wRegOpenKeyTransactedW(HKEY,LPCWSTR,DWORD,REGSAM,PHKEY,HANDLE,PVOID)</h2>

```cj
public func wRegOpenKeyTransactedW(hKey: HKEY, lpSubKey: LPCWSTR, ulOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY, hTransaction: HANDLE, pExtendedParameter: PVOID): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|ulOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||
|hTransaction|HANDLE||
|pExtendedParameter|PVOID||

<h2 id="func-wregopenkeywhkeylpcwstrphkey">func wRegOpenKeyW(HKEY,LPCWSTR,PHKEY)</h2>

```cj
public func wRegOpenKeyW(hKey: HKEY, lpSubKey: LPCWSTR, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|phkResult|PHKEY||

<h2 id="func-wregopenuserclassesroothandledwordregsamphkey">func wRegOpenUserClassesRoot(HANDLE,DWORD,REGSAM,PHKEY)</h2>

```cj
public func wRegOpenUserClassesRoot(hToken: HANDLE, dwOptions: DWORD, samDesired: REGSAM, phkResult: PHKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hToken|HANDLE||
|dwOptions|DWORD||
|samDesired|REGSAM||
|phkResult|PHKEY||

<h2 id="func-wregoverridepredefkeyhkeyhkey">func wRegOverridePredefKey(HKEY,HKEY)</h2>

```cj
public func wRegOverridePredefKey(hKey: HKEY, hNewHKey: HKEY): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|hNewHKey|HKEY||

<h2 id="func-wregqueryinfokeyahkeylpstrlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordpfiletime">func wRegQueryInfoKeyA(HKEY,LPSTR,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,PFILETIME)</h2>

```cj
public func wRegQueryInfoKeyA(hKey: HKEY, lpClass: LPSTR, lpcchClass: LPDWORD, lpReserved: LPDWORD, lpcSubKeys: LPDWORD, lpcbMaxSubKeyLen: LPDWORD, lpcbMaxClassLen: LPDWORD, lpcValues: LPDWORD, lpcbMaxValueNameLen: LPDWORD, lpcbMaxValueLen: LPDWORD, lpcbSecurityDescriptor: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```


参数: 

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

<h2 id="func-wregqueryinfokeywhkeylpwstrlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordlpdwordpfiletime">func wRegQueryInfoKeyW(HKEY,LPWSTR,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,LPDWORD,PFILETIME)</h2>

```cj
public func wRegQueryInfoKeyW(hKey: HKEY, lpClass: LPWSTR, lpcchClass: LPDWORD, lpReserved: LPDWORD, lpcSubKeys: LPDWORD, lpcbMaxSubKeyLen: LPDWORD, lpcbMaxClassLen: LPDWORD, lpcValues: LPDWORD, lpcbMaxValueNameLen: LPDWORD, lpcbMaxValueLen: LPDWORD, lpcbSecurityDescriptor: LPDWORD, lpftLastWriteTime: PFILETIME): LONG
```


参数: 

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

<h2 id="func-wregquerymultiplevaluesahkeypvalentadwordlpstrlpdword">func wRegQueryMultipleValuesA(HKEY,PVALENTA,DWORD,LPSTR,LPDWORD)</h2>

```cj
public func wRegQueryMultipleValuesA(hKey: HKEY, val_list: PVALENTA, num_vals: DWORD, lpValueBuf: LPSTR, ldwTotsize: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|val_list|PVALENTA||
|num_vals|DWORD||
|lpValueBuf|LPSTR||
|ldwTotsize|LPDWORD||

<h2 id="func-wregquerymultiplevalueswhkeypvalentwdwordlpwstrlpdword">func wRegQueryMultipleValuesW(HKEY,PVALENTW,DWORD,LPWSTR,LPDWORD)</h2>

```cj
public func wRegQueryMultipleValuesW(hKey: HKEY, val_list: PVALENTW, num_vals: DWORD, lpValueBuf: LPWSTR, ldwTotsize: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|val_list|PVALENTW||
|num_vals|DWORD||
|lpValueBuf|LPWSTR||
|ldwTotsize|LPDWORD||

<h2 id="func-wregqueryreflectionkeyhkeyboxbool">func wRegQueryReflectionKey(HKEY,Box<Bool>)</h2>

```cj
public func wRegQueryReflectionKey(hBase: HKEY, bIsReflectionDisabled: Box < Bool >): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hBase|HKEY||
|bIsReflectionDisabled|Box<Bool>||

<h2 id="func-wregqueryvalueahkeylpcstrlpstrplong">func wRegQueryValueA(HKEY,LPCSTR,LPSTR,PLONG)</h2>

```cj
public func wRegQueryValueA(hKey: HKEY, lpSubKey: LPCSTR, lpData: LPSTR, lpcbData: PLONG): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpData|LPSTR||
|lpcbData|PLONG||

<h2 id="func-wregqueryvalueexahkeylpcstrlpdwordlpdwordlpbytelpdword">func wRegQueryValueExA(HKEY,LPCSTR,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>

```cj
public func wRegQueryValueExA(hKey: HKEY, lpValueName: LPCSTR, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||

<h2 id="func-wregqueryvalueexwhkeylpcwstrlpdwordlpdwordlpbytelpdword">func wRegQueryValueExW(HKEY,LPCWSTR,LPDWORD,LPDWORD,LPBYTE,LPDWORD)</h2>

```cj
public func wRegQueryValueExW(hKey: HKEY, lpValueName: LPCWSTR, lpReserved: LPDWORD, lpType: LPDWORD, lpData: LPBYTE, lpcbData: LPDWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||
|lpReserved|LPDWORD||
|lpType|LPDWORD||
|lpData|LPBYTE||
|lpcbData|LPDWORD||

<h2 id="func-wregqueryvaluewhkeylpcwstrlpwstrplong">func wRegQueryValueW(HKEY,LPCWSTR,LPWSTR,PLONG)</h2>

```cj
public func wRegQueryValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpData: LPWSTR, lpcbData: PLONG): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpData|LPWSTR||
|lpcbData|PLONG||

<h2 id="func-wregrenamekeyhkeylpcwstrlpcwstr">func wRegRenameKey(HKEY,LPCWSTR,LPCWSTR)</h2>

```cj
public func wRegRenameKey(hKey: HKEY, lpSubKeyName: LPCWSTR, lpNewKeyName: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKeyName|LPCWSTR||
|lpNewKeyName|LPCWSTR||

<h2 id="func-wregreplacekeyahkeylpcstrlpcstrlpcstr">func wRegReplaceKeyA(HKEY,LPCSTR,LPCSTR,LPCSTR)</h2>

```cj
public func wRegReplaceKeyA(hKey: HKEY, lpSubKey: LPCSTR, lpNewFile: LPCSTR, lpOldFile: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpNewFile|LPCSTR||
|lpOldFile|LPCSTR||

<h2 id="func-wregreplacekeywhkeylpcwstrlpcwstrlpcwstr">func wRegReplaceKeyW(HKEY,LPCWSTR,LPCWSTR,LPCWSTR)</h2>

```cj
public func wRegReplaceKeyW(hKey: HKEY, lpSubKey: LPCWSTR, lpNewFile: LPCWSTR, lpOldFile: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpNewFile|LPCWSTR||
|lpOldFile|LPCWSTR||

<h2 id="func-wregrestorekeyahkeylpcstrdword">func wRegRestoreKeyA(HKEY,LPCSTR,DWORD)</h2>

```cj
public func wRegRestoreKeyA(hKey: HKEY, lpFile: LPCSTR, dwFlags: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|dwFlags|DWORD||

<h2 id="func-wregrestorekeywhkeylpcwstrdword">func wRegRestoreKeyW(HKEY,LPCWSTR,DWORD)</h2>

```cj
public func wRegRestoreKeyW(hKey: HKEY, lpFile: LPCWSTR, dwFlags: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|dwFlags|DWORD||

<h2 id="func-wregsavekeyahkeylpcstrlpsecurity_attributes">func wRegSaveKeyA(HKEY,LPCSTR,LPSECURITY_ATTRIBUTES)</h2>

```cj
public func wRegSaveKeyA(hKey: HKEY, lpFile: LPCSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||

<h2 id="func-wregsavekeyexahkeylpcstrlpsecurity_attributesdword">func wRegSaveKeyExA(HKEY,LPCSTR,LPSECURITY_ATTRIBUTES,DWORD)</h2>

```cj
public func wRegSaveKeyExA(hKey: HKEY, lpFile: LPCSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, Flags: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|Flags|DWORD||

<h2 id="func-wregsavekeyexwhkeylpcwstrlpsecurity_attributesdword">func wRegSaveKeyExW(HKEY,LPCWSTR,LPSECURITY_ATTRIBUTES,DWORD)</h2>

```cj
public func wRegSaveKeyExW(hKey: HKEY, lpFile: LPCWSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES, Flags: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||
|Flags|DWORD||

<h2 id="func-wregsavekeywhkeylpcwstrlpsecurity_attributes">func wRegSaveKeyW(HKEY,LPCWSTR,LPSECURITY_ATTRIBUTES)</h2>

```cj
public func wRegSaveKeyW(hKey: HKEY, lpFile: LPCWSTR, lpSecurityAttributes: LPSECURITY_ATTRIBUTES): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpFile|LPCWSTR||
|lpSecurityAttributes|LPSECURITY_ATTRIBUTES||

<h2 id="func-wregsetkeysecurityhkeysecurity_informationpsecurity_descriptor">func wRegSetKeySecurity(HKEY,SECURITY_INFORMATION,PSECURITY_DESCRIPTOR)</h2>

```cj
public func wRegSetKeySecurity(hKey: HKEY, SecurityInformation: SECURITY_INFORMATION, pSecurityDescriptor: PSECURITY_DESCRIPTOR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|SecurityInformation|SECURITY_INFORMATION||
|pSecurityDescriptor|PSECURITY_DESCRIPTOR||

<h2 id="func-wregsetkeyvalueahkeylpcstrlpcstrdwordlpcvoiddword">func wRegSetKeyValueA(HKEY,LPCSTR,LPCSTR,DWORD,LPCVOID,DWORD)</h2>

```cj
public func wRegSetKeyValueA(hKey: HKEY, lpSubKey: LPCSTR, lpValueName: LPCSTR, dwType: DWORD, lpData: LPCVOID, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|lpValueName|LPCSTR||
|dwType|DWORD||
|lpData|LPCVOID||
|cbData|DWORD||

<h2 id="func-wregsetkeyvaluewhkeylpcwstrlpcwstrdwordlpcvoiddword">func wRegSetKeyValueW(HKEY,LPCWSTR,LPCWSTR,DWORD,LPCVOID,DWORD)</h2>

```cj
public func wRegSetKeyValueW(hKey: HKEY, lpSubKey: LPCWSTR, lpValueName: LPCWSTR, dwType: DWORD, lpData: LPCVOID, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|lpValueName|LPCWSTR||
|dwType|DWORD||
|lpData|LPCVOID||
|cbData|DWORD||

<h2 id="func-wregsetvalueahkeylpcstrdwordlpcstrdword">func wRegSetValueA(HKEY,LPCSTR,DWORD,LPCSTR,DWORD)</h2>

```cj
public func wRegSetValueA(hKey: HKEY, lpSubKey: LPCSTR, dwType: DWORD, lpData: LPCSTR, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||
|dwType|DWORD||
|lpData|LPCSTR||
|cbData|DWORD||

<h2 id="func-wregsetvalueexahkeylpcstrdworddwordcpointerbytedword">func wRegSetValueExA(HKEY,LPCSTR,DWORD,DWORD,CPointer<BYTE>,DWORD)</h2>

```cj
public func wRegSetValueExA(hKey: HKEY, lpValueName: LPCSTR, Reserved: DWORD, dwType: DWORD, lpData: CPointer < BYTE >, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCSTR||
|Reserved|DWORD||
|dwType|DWORD||
|lpData|CPointer<BYTE>||
|cbData|DWORD||

<h2 id="func-wregsetvalueexwhkeylpcwstrdworddwordcpointerbytedword">func wRegSetValueExW(HKEY,LPCWSTR,DWORD,DWORD,CPointer<BYTE>,DWORD)</h2>

```cj
public func wRegSetValueExW(hKey: HKEY, lpValueName: LPCWSTR, Reserved: DWORD, dwType: DWORD, lpData: CPointer < BYTE >, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpValueName|LPCWSTR||
|Reserved|DWORD||
|dwType|DWORD||
|lpData|CPointer<BYTE>||
|cbData|DWORD||

<h2 id="func-wregsetvaluewhkeylpcwstrdwordlpcwstrdword">func wRegSetValueW(HKEY,LPCWSTR,DWORD,LPCWSTR,DWORD)</h2>

```cj
public func wRegSetValueW(hKey: HKEY, lpSubKey: LPCWSTR, dwType: DWORD, lpData: LPCWSTR, cbData: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||
|dwType|DWORD||
|lpData|LPCWSTR||
|cbData|DWORD||

<h2 id="func-wregunloadkeyahkeylpcstr">func wRegUnLoadKeyA(HKEY,LPCSTR)</h2>

```cj
public func wRegUnLoadKeyA(hKey: HKEY, lpSubKey: LPCSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCSTR||

<h2 id="func-wregunloadkeywhkeylpcwstr">func wRegUnLoadKeyW(HKEY,LPCWSTR)</h2>

```cj
public func wRegUnLoadKeyW(hKey: HKEY, lpSubKey: LPCWSTR): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hKey|HKEY||
|lpSubKey|LPCWSTR||

<h2 id="func-wregisterclassexwcpointerwndclassexw">func wRegisterClassExW(CPointer<WNDCLASSEXW>)</h2>

```cj
public func wRegisterClassExW(unnamedParam1: CPointer < WNDCLASSEXW >): ATOM
```


参数: 

|名称|类型|描述|
|---|---|---|
|unnamedParam1|CPointer<WNDCLASSEXW>||

<h2 id="func-wregisterclipboardformatlpcwstr">func wRegisterClipboardFormat(LPCWSTR)</h2>

```cj
public func wRegisterClipboardFormat(lpszFormat: LPCWSTR): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpszFormat|LPCWSTR||

<h2 id="func-wregisterhotkeyhwndintuintuint">func wRegisterHotKey(HWND,INT,UINT,UINT)</h2>

```cj
public func wRegisterHotKey(hWnd: HWND, id: INT, fsModifiers: UINT, vk: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|id|INT||
|fsModifiers|UINT||
|vk|UINT||

<h2 id="func-wreleasecapturehwnd">func wReleaseCapture(HWND)</h2>

```cj
public func wReleaseCapture(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wreleasedchwndhdc">func wReleaseDC(HWND,HDC)</h2>

```cj
public func wReleaseDC(hWnd: HWND, hDC: HDC): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hDC|HDC||

<h2 id="func-wremoveclipboardformatlistenerhwnd">func wRemoveClipboardFormatListener(HWND)</h2>

```cj
public func wRemoveClipboardFormatListener(hwnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wremovemenuhmenuuintuint">func wRemoveMenu(HMENU,UINT,UINT)</h2>

```cj
public func wRemoveMenu(hMenu: HMENU, uPosition: UINT, uFlags: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||

<h2 id="func-wscreentoclienthwndlppoint">func wScreenToClient(HWND,LPPOINT)</h2>

```cj
public func wScreenToClient(hWnd: HWND, lpPoint: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|lpPoint|LPPOINT||

<h2 id="func-wsendmessagehwnduintwparamlparam">func wSendMessage(HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wSendMessage(hwnd: HWND, uMsg: UINT, wParam: WPARAM, lParam: LPARAM): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|uMsg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wsetactivewindowhwnd">func wSetActiveWindow(HWND)</h2>

```cj
public func wSetActiveWindow(hWnd: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wsetcapturehwnd">func wSetCapture(HWND)</h2>

```cj
public func wSetCapture(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wsetcaretblinktimeuint">func wSetCaretBlinkTime(UINT)</h2>

```cj
public func wSetCaretBlinkTime(uMSeconds: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMSeconds|UINT||

<h2 id="func-wsetcaretposintint">func wSetCaretPos(INT,INT)</h2>

```cj
public func wSetCaretPos(x: INT, y: INT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|INT||
|y|INT||

<h2 id="func-wsetclasslongptrhwndintlong_ptr">func wSetClassLongPtr(HWND,INT,LONG_PTR)</h2>

```cj
public func wSetClassLongPtr(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): ULONG_PTR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG_PTR||

<h2 id="func-wsetclasswordhwndintword">func wSetClassWord(HWND,INT,WORD)</h2>

```cj
public func wSetClassWord(hWnd: HWND, nIndex: INT, wNewWord: WORD): WORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|wNewWord|WORD||

<h2 id="func-wsetclasswordhwndintlong">func wSetClassWord(HWND,INT,LONG)</h2>

```cj
public func wSetClassWord(hWnd: HWND, nIndex: INT, dwNewLong: LONG): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG||

<h2 id="func-wsetclipboarddatauinthandle">func wSetClipboardData(UINT,HANDLE)</h2>

```cj
public func wSetClipboardData(uFormat: UINT, hMem: HANDLE): HANDLE
```


参数: 

|名称|类型|描述|
|---|---|---|
|uFormat|UINT||
|hMem|HANDLE||

<h2 id="func-wsetclipboardviewerhwnd">func wSetClipboardViewer(HWND)</h2>

```cj
public func wSetClipboardViewer(hWndNewViewer: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndNewViewer|HWND||

<h2 id="func-wsetconsoleoutputcpuint">func wSetConsoleOutputCP(UINT)</h2>

```cj
public func wSetConsoleOutputCP(wCodePageID: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|wCodePageID|UINT||

<h2 id="func-wsetcursorhcursor">func wSetCursor(HCURSOR)</h2>

```cj
public func wSetCursor(hCursor: HCURSOR): HCURSOR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hCursor|HCURSOR||

<h2 id="func-wsetcursorposintint">func wSetCursorPos(INT,INT)</h2>

```cj
public func wSetCursorPos(x: INT, y: INT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|INT||
|y|INT||

<h2 id="func-wsetfileattributeslpcwstrdword">func wSetFileAttributes(LPCWSTR,DWORD)</h2>

```cj
public func wSetFileAttributes(lpFileName: LPCWSTR, dwFileAttributes: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpFileName|LPCWSTR||
|dwFileAttributes|DWORD||

<h2 id="func-wsetfocushwnd">func wSetFocus(HWND)</h2>

```cj
public func wSetFocus(hWnd: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wsetkeyboardstatelpbyte">func wSetKeyboardState(LPBYTE)</h2>

```cj
public func wSetKeyboardState(lpKeyState: LPBYTE): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpKeyState|LPBYTE||

<h2 id="func-wsetmenuhwndhmenu">func wSetMenu(HWND,HMENU)</h2>

```cj
public func wSetMenu(hWnd: HWND, hMenu: HMENU): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hMenu|HMENU||

<h2 id="func-wsetmenudefaultitemhmenuuintuint">func wSetMenuDefaultItem(HMENU,UINT,UINT)</h2>

```cj
public func wSetMenuDefaultItem(hMenu: HMENU, uItem: UINT, fByPos: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uItem|UINT||
|fByPos|UINT||

<h2 id="func-wsetmenuinfohmenulpmenuinfo">func wSetMenuInfo(HMENU,LPMENUINFO)</h2>

```cj
public func wSetMenuInfo(unnamedParam1: HMENU, unnamedParam2: LPMENUINFO): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|unnamedParam1|HMENU||
|unnamedParam2|LPMENUINFO||

<h2 id="func-wsetmenuitembitmapshmenuuintuinthbitmaphbitmap">func wSetMenuItemBitmaps(HMENU,UINT,UINT,HBITMAP,HBITMAP)</h2>

```cj
public func wSetMenuItemBitmaps(hMenu: HMENU, uPosition: UINT, uFlags: UINT, hBitmapUnchecked: HBITMAP, hBitmapChecked: HBITMAP): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uPosition|UINT||
|uFlags|UINT||
|hBitmapUnchecked|HBITMAP||
|hBitmapChecked|HBITMAP||

<h2 id="func-wsetmenuiteminfohmenuuintint32lpcmenuiteminfow">func wSetMenuItemInfo(HMENU,UINT,Int32,LPCMENUITEMINFOW)</h2>

```cj
public func wSetMenuItemInfo(hmenu: HMENU, item: UINT, fByPositon: Int32, lpmii: LPCMENUITEMINFOW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hmenu|HMENU||
|item|UINT||
|fByPositon|Int32||
|lpmii|LPCMENUITEMINFOW||

<h2 id="func-wsetparenthwndhwnd">func wSetParent(HWND,HWND)</h2>

```cj
public func wSetParent(hWndChild: HWND, hWndNewParent: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWndChild|HWND||
|hWndNewParent|HWND||

<h2 id="func-wsetsystemcursorhcursordword">func wSetSystemCursor(HCURSOR,DWORD)</h2>

```cj
public func wSetSystemCursor(hcur: HCURSOR, id: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hcur|HCURSOR||
|id|DWORD||

<h2 id="func-wsettimerhwnduint_ptruinttimerproc">func wSetTimer(HWND,UINT_PTR,UINT,TIMERPROC)</h2>

```cj
public func wSetTimer(hWnd: HWND, nIDEvent: UINT_PTR, uElapse: UINT, lpTimerFunc: TIMERPROC): UINT_PTR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIDEvent|UINT_PTR||
|uElapse|UINT||
|lpTimerFunc|TIMERPROC||

<h2 id="func-wsetwindowlonghwndintlong">func wSetWindowLong(HWND,INT,LONG)</h2>

```cj
public func wSetWindowLong(hWnd: HWND, nIndex: INT, dwNewLong: LONG): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG||

<h2 id="func-wsetwindowposhwndhwndintintintintuint">func wSetWindowPos(HWND,HWND,INT,INT,INT,INT,UINT)</h2>

```cj
public func wSetWindowPos(hWnd: HWND, hWndInsertAfter: HWND, x: INT, y: INT, cx: INT, cy: INT, uFlags: UINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hWndInsertAfter|HWND||
|x|INT||
|y|INT||
|cx|INT||
|cy|INT||
|uFlags|UINT||

<h2 id="func-wsetwindowwordhwndintword">func wSetWindowWord(HWND,INT,WORD)</h2>

```cj
public func wSetWindowWord(hWnd: HWND, nIndex: INT, wNewWord: WORD): WORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|wNewWord|WORD||

<h2 id="func-wsetwindowwordhwndintlong_ptr">func wSetWindowWord(HWND,INT,LONG_PTR)</h2>

```cj
public func wSetWindowWord(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): LONG_PTR
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|nIndex|INT||
|dwNewLong|LONG_PTR||

<h2 id="func-wsetwindowshookainthookproc">func wSetWindowsHookA(INT,HOOKPROC)</h2>

```cj
public func wSetWindowsHookA(nFilterType: INT, pfnFilterProc: HOOKPROC): HHOOK
```


参数: 

|名称|类型|描述|
|---|---|---|
|nFilterType|INT||
|pfnFilterProc|HOOKPROC||

<h2 id="func-wsetwindowshookexainthookprochinstancedword">func wSetWindowsHookExA(INT,HOOKPROC,HINSTANCE,DWORD)</h2>

```cj
public func wSetWindowsHookExA(idHook: INT, lpfn: HOOKPROC, hmod: HINSTANCE, dwThreadId: DWORD): HHOOK
```


参数: 

|名称|类型|描述|
|---|---|---|
|idHook|INT||
|lpfn|HOOKPROC||
|hmod|HINSTANCE||
|dwThreadId|DWORD||

<h2 id="func-wsetwindowshookexwinthookprochinstancedword">func wSetWindowsHookExW(INT,HOOKPROC,HINSTANCE,DWORD)</h2>

```cj
public func wSetWindowsHookExW(idHook: INT, lpfn: HOOKPROC, hmod: HINSTANCE, dwThreadId: DWORD): HHOOK
```


参数: 

|名称|类型|描述|
|---|---|---|
|idHook|INT||
|lpfn|HOOKPROC||
|hmod|HINSTANCE||
|dwThreadId|DWORD||

<h2 id="func-wsetwindowshookwinthookproc">func wSetWindowsHookW(INT,HOOKPROC)</h2>

```cj
public func wSetWindowsHookW(nFilterType: INT, pfnFilterProc: HOOKPROC): HHOOK
```


参数: 

|名称|类型|描述|
|---|---|---|
|nFilterType|INT||
|pfnFilterProc|HOOKPROC||

<h2 id="func-wshell_notifyicondwordnotifyicondataw">func wShell_NotifyIcon(DWORD,NOTIFYICONDATAW)</h2>

```cj
public func wShell_NotifyIcon(dwMessage: DWORD, data: NOTIFYICONDATAW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|dwMessage|DWORD||
|data|NOTIFYICONDATAW||

<h2 id="func-wshowcarethwnd">func wShowCaret(HWND)</h2>

```cj
public func wShowCaret(hWnd: HWND): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||

<h2 id="func-wshowcursorbool">func wShowCursor(Bool)</h2>

```cj
public func wShowCursor(bShow: Bool): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|bShow|Bool||

<h2 id="func-wshowwindowhwnduint32">func wShowWindow(HWND,UInt32)</h2>

```cj
public func wShowWindow(hwnd: HWND, nCmdShow: UInt32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|nCmdShow|UInt32||

<h2 id="func-wterminatethreadhandledword">func wTerminateThread(HANDLE,DWORD)</h2>

```cj
public func wTerminateThread(hThread: HANDLE, dwExitCode: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hThread|HANDLE||
|dwExitCode|DWORD||

<h2 id="func-wtounicodeexuintuintcpointerbytelpwstrintuinthkl">func wToUnicodeEx(UINT,UINT,CPointer<BYTE>,LPWSTR,INT,UINT,HKL)</h2>

```cj
public func wToUnicodeEx(wVirtKey: UINT, wScanCode: UINT, lpKeyState: CPointer < BYTE >, pwszBuff: LPWSTR, cchBuff: INT, wFlags: UINT, dwhkl: HKL): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|wVirtKey|UINT||
|wScanCode|UINT||
|lpKeyState|CPointer<BYTE>||
|pwszBuff|LPWSTR||
|cchBuff|INT||
|wFlags|UINT||
|dwhkl|HKL||

<h2 id="func-wtrackmouseeventlptrackmouseevent">func wTrackMouseEvent(LPTRACKMOUSEEVENT)</h2>

```cj
public func wTrackMouseEvent(lpEventTrack: LPTRACKMOUSEEVENT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpEventTrack|LPTRACKMOUSEEVENT||

<h2 id="func-wtrackpopupmenuhmenuuintintintinthwndrect">func wTrackPopupMenu(HMENU,UINT,INT,INT,INT,HWND,RECT)</h2>

```cj
public func wTrackPopupMenu(hMenu: HMENU, uFlags: UINT, x: INT, y: INT, nReserved: INT, hWnd: HWND, prcRect: RECT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|x|INT||
|y|INT||
|nReserved|INT||
|hWnd|HWND||
|prcRect|RECT||

<h2 id="func-wtrackpopupmenuexhmenuuintintinthwndlptpmparams">func wTrackPopupMenuEx(HMENU,UINT,INT,INT,HWND,LPTPMPARAMS)</h2>

```cj
public func wTrackPopupMenuEx(hMenu: HMENU, uFlags: UINT, x: INT, y: INT, hWnd: HWND, lptpm: LPTPMPARAMS): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hMenu|HMENU||
|uFlags|UINT||
|x|INT||
|y|INT||
|hWnd|HWND||
|lptpm|LPTPMPARAMS||

<h2 id="func-wtranslateacceleratorhwndhaccellpmsg">func wTranslateAccelerator(HWND,HACCEL,LPMSG)</h2>

```cj
public func wTranslateAccelerator(hWnd: HWND, hAccTable: HACCEL, lpMsg: LPMSG): INT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|hAccTable|HACCEL||
|lpMsg|LPMSG||

<h2 id="func-wtranslatemessagelpmsg">func wTranslateMessage(LPMSG)</h2>

```cj
public func wTranslateMessage(lpMsg: LPMSG): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpMsg|LPMSG||

<h2 id="func-wunhookwindowshookinthookproc">func wUnhookWindowsHook(INT,HOOKPROC)</h2>

```cj
public func wUnhookWindowsHook(nCode: INT, pfnFilterProc: HOOKPROC): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|nCode|INT||
|pfnFilterProc|HOOKPROC||

<h2 id="func-wunhookwindowshookexhhook">func wUnhookWindowsHookEx(HHOOK)</h2>

```cj
public func wUnhookWindowsHookEx(hhk: HHOOK): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hhk|HHOOK||

<h2 id="func-wunloadkeyboardlayouthkl">func wUnloadKeyboardLayout(HKL)</h2>

```cj
public func wUnloadKeyboardLayout(hkl: HKL): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||

<h2 id="func-wunregisterhotkeyhwndint">func wUnregisterHotKey(HWND,INT)</h2>

```cj
public func wUnregisterHotKey(hWnd: HWND, id: INT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|id|INT||

<h2 id="func-wwaitforsingleobjecthandledword">func wWaitForSingleObject(HANDLE,DWORD)</h2>

```cj
public func wWaitForSingleObject(hHandle: HANDLE, dwMilliseconds: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hHandle|HANDLE||
|dwMilliseconds|DWORD||

<h2 id="func-wwindowfrompointpoint">func wWindowFromPoint(POINT)</h2>

```cj
public func wWindowFromPoint(point: POINT): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|POINT||

