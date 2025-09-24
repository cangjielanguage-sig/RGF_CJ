# 结构体
## struct \_NOTIFYICONDATAW
```cj
@C
public struct _NOTIFYICONDATAW
```


### func \_NOTIFYICONDATAW\(DWORD,HWND,UINT,UINT,UINT,HICON,VArray<WCHAR,$128>,DWORD,DWORD,VArray<WCHAR,$256>,UINT,VArray<WCHAR,$64>,DWORD,GUID,HICON\)
```cj
public _NOTIFYICONDATAW(let cbSize!: DWORD = UInt32(sizeOf < _NOTIFYICONDATAW >()), let hWnd!: HWND = HWND(), let uID!: UINT = 0, let uFlags!: UINT = 0, let uCallbackMessage!: UINT = 0, let hIcon!: HICON = HICON(), let szTip!: VArray < WCHAR, $128 >= VArray < WCHAR, $128 >(repeat: 0), let dwState!: DWORD = 0, let dwStateMask!: DWORD = 0, let szInfo!: VArray < WCHAR, $256 >= VArray < WCHAR, $256 >(repeat: 0), let unionU!: UINT = 0, let szInfoTitle!: VArray < WCHAR, $64 >= VArray < WCHAR, $64 >(repeat: 0), let dwInfoFlags!: DWORD = 0, let guidItem!: GUID = GUID(), let hBalloonIcon!: HICON = HICON())
```


参数: 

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

### prop uTimeout: UINT
```cj
public prop uTimeout: UINT
```
联合体

### prop uVersion: UINT
```cj
public prop uVersion: UINT
```


