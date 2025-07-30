# 函数

<h2 id="func-tagCANDIDATEFORMDWORDDWORDPOINTRECT">func tagCANDIDATEFORM(DWORD,DWORD,POINT,RECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwIndex|DWORD||
|dwStyle|DWORD||
|ptCurrentPos|POINT||
|rcArea|RECT||
- 代码

```cj
public tagCANDIDATEFORM(let dwIndex!: DWORD = 0, let dwStyle!: DWORD = 0, let ptCurrentPos!: POINT = POINT(), let rcArea!: RECT = RECT())
```
<h2 id="func-tagCANDIDATELISTDWORDDWORDDWORDDWORDDWORDDWORDCPointerDWORD">func tagCANDIDATELIST(DWORD,DWORD,DWORD,DWORD,DWORD,DWORD,CPointer<DWORD>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwSize|DWORD||
|dwStyle|DWORD||
|dwCount|DWORD||
|dwSelection|DWORD||
|dwPageStart|DWORD||
|dwPageSize|DWORD||
|dwOffset|CPointer<DWORD>||
- 代码

```cj
public tagCANDIDATELIST(let dwSize!: DWORD = 0, let dwStyle!: DWORD = 0, let dwCount!: DWORD = 0, let dwSelection!: DWORD = 0, let dwPageStart!: DWORD = 0, let dwPageSize!: DWORD = 0, let dwOffset!: CPointer < DWORD >= CPointer < DWORD >())
```
<h2 id="func-tagCOMPOSITIONFORMDWORDPOINTRECT">func tagCOMPOSITIONFORM(DWORD,POINT,RECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwStyle|DWORD||
|ptCurrentPos|POINT||
|rcArea|RECT||
- 代码

```cj
public tagCOMPOSITIONFORM(let dwStyle!: DWORD = 0, let ptCurrentPos!: POINT = POINT(), let rcArea!: RECT = RECT())
```
<h2 id="func-tagIMECHARPOSITIONDWORDDWORDPOINTUINTRECT">func tagIMECHARPOSITION(DWORD,DWORD,POINT,UINT,RECT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwSize|DWORD||
|dwCharPos|DWORD||
|pt|POINT||
|cLineHeight|UINT||
|rcDocument|RECT||
- 代码

```cj
public tagIMECHARPOSITION(let dwSize!: DWORD = 0, let dwCharPos!: DWORD = 0, let pt!: POINT = POINT(), let cLineHeight!: UINT = 0, let rcDocument!: RECT = RECT())
```
<h2 id="func-tagIMEMENUITEMINFOAUINTUINTUINTUINTHBITMAPHBITMAPDWORDVArrayCHAR80HBITMAP">func tagIMEMENUITEMINFOA(UINT,UINT,UINT,UINT,HBITMAP,HBITMAP,DWORD,VArray<CHAR,$80>,HBITMAP)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|cbSize|UINT||
|fType|UINT||
|fState|UINT||
|wID|UINT||
|hbmpChecked|HBITMAP||
|hbmpUnchecked|HBITMAP||
|dwItemData|DWORD||
|szString|VArray<CHAR,$80>||
|hbmpItem|HBITMAP||
- 代码

```cj
public tagIMEMENUITEMINFOA(let cbSize!: UINT = 0, let fType!: UINT = 0, let fState!: UINT = 0, let wID!: UINT = 0, let hbmpChecked!: HBITMAP = HBITMAP(), let hbmpUnchecked!: HBITMAP = HBITMAP(), let dwItemData!: DWORD = 0, let szString!: VArray < CHAR, $80 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], let hbmpItem!: HBITMAP = HBITMAP())
```
<h2 id="func-tagIMEMENUITEMINFOWUINTUINTUINTUINTHBITMAPHBITMAPDWORDVArrayCHAR80HBITMAP">func tagIMEMENUITEMINFOW(UINT,UINT,UINT,UINT,HBITMAP,HBITMAP,DWORD,VArray<CHAR,$80>,HBITMAP)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|cbSize|UINT||
|fType|UINT||
|fState|UINT||
|wID|UINT||
|hbmpChecked|HBITMAP||
|hbmpUnchecked|HBITMAP||
|dwItemData|DWORD||
|szString|VArray<CHAR,$80>||
|hbmpItem|HBITMAP||
- 代码

```cj
public tagIMEMENUITEMINFOW(let cbSize!: UINT = 0, let fType!: UINT = 0, let fState!: UINT = 0, let wID!: UINT = 0, let hbmpChecked!: HBITMAP = HBITMAP(), let hbmpUnchecked!: HBITMAP = HBITMAP(), let dwItemData!: DWORD = 0, let szString!: VArray < CHAR, $80 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], let hbmpItem!: HBITMAP = HBITMAP())
```
<h2 id="func-tagLOGFONTALONGLONGLONGLONGLONGBYTEBYTEBYTEBYTEBYTEBYTEBYTEBYTEVArrayCHAR32">func tagLOGFONTA(LONG,LONG,LONG,LONG,LONG,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,VArray<CHAR,$32>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lfHeight|LONG||
|lfWidth|LONG||
|lfEscapement|LONG||
|lfOrientation|LONG||
|lfWeight|LONG||
|lfItalic|BYTE||
|lfUnderline|BYTE||
|lfStrikeOut|BYTE||
|lfCharSet|BYTE||
|lfOutPrecision|BYTE||
|lfClipPrecision|BYTE||
|lfQuality|BYTE||
|lfPitchAndFamily|BYTE||
|lfFaceName|VArray<CHAR,$32>||
- 代码

```cj
public tagLOGFONTA(let lfHeight!: LONG = 0, let lfWidth!: LONG = 0, let lfEscapement!: LONG = 0, let lfOrientation!: LONG = 0, let lfWeight!: LONG = 0, let lfItalic!: BYTE = 0, let lfUnderline!: BYTE = 0, let lfStrikeOut!: BYTE = 0, let lfCharSet!: BYTE = 0, let lfOutPrecision!: BYTE = 0, let lfClipPrecision!: BYTE = 0, let lfQuality!: BYTE = 0, let lfPitchAndFamily!: BYTE = 0, let lfFaceName!: VArray < CHAR, $32 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
```
<h2 id="func-tagLOGFONTWLONGLONGLONGLONGLONGBYTEBYTEBYTEBYTEBYTEBYTEBYTEBYTEVArrayWCHAR32">func tagLOGFONTW(LONG,LONG,LONG,LONG,LONG,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,BYTE,VArray<WCHAR,$32>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lfHeight|LONG||
|lfWidth|LONG||
|lfEscapement|LONG||
|lfOrientation|LONG||
|lfWeight|LONG||
|lfItalic|BYTE||
|lfUnderline|BYTE||
|lfStrikeOut|BYTE||
|lfCharSet|BYTE||
|lfOutPrecision|BYTE||
|lfClipPrecision|BYTE||
|lfQuality|BYTE||
|lfPitchAndFamily|BYTE||
|lfFaceName|VArray<WCHAR,$32>||
- 代码

```cj
public tagLOGFONTW(let lfHeight!: LONG = 0, let lfWidth!: LONG = 0, let lfEscapement!: LONG = 0, let lfOrientation!: LONG = 0, let lfWeight!: LONG = 0, let lfItalic!: BYTE = 0, let lfUnderline!: BYTE = 0, let lfStrikeOut!: BYTE = 0, let lfCharSet!: BYTE = 0, let lfOutPrecision!: BYTE = 0, let lfClipPrecision!: BYTE = 0, let lfQuality!: BYTE = 0, let lfPitchAndFamily!: BYTE = 0, let lfFaceName!: VArray < WCHAR, $32 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
```
<h2 id="func-tagRECONVERTSTRINGDWORDDWORDDWORDDWORDDWORDDWORDDWORDDWORD">func tagRECONVERTSTRING(DWORD,DWORD,DWORD,DWORD,DWORD,DWORD,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwSize|DWORD||
|dwVersion|DWORD||
|dwStrLen|DWORD||
|dwStrOffset|DWORD||
|dwCompStrLen|DWORD||
|dwCompStrOffset|DWORD||
|dwTargetStrLen|DWORD||
|dwTargetStrOffset|DWORD||
- 代码

```cj
public tagRECONVERTSTRING(let dwSize!: DWORD = 0, let dwVersion!: DWORD = 0, let dwStrLen!: DWORD = 0, let dwStrOffset!: DWORD = 0, let dwCompStrLen!: DWORD = 0, let dwCompStrOffset!: DWORD = 0, let dwTargetStrLen!: DWORD = 0, let dwTargetStrOffset!: DWORD = 0)
```
<h2 id="func-tagREGISTERWORDALPSTRLPSTR">func tagREGISTERWORDA(LPSTR,LPSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpReading|LPSTR||
|lpWord|LPSTR||
- 代码

```cj
public tagREGISTERWORDA(let lpReading!: LPSTR = LPSTR(), let lpWord!: LPSTR = LPSTR())
```
<h2 id="func-tagREGISTERWORDWLPWSTRLPWSTR">func tagREGISTERWORDW(LPWSTR,LPWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpReading|LPWSTR||
|lpWord|LPWSTR||
- 代码

```cj
public tagREGISTERWORDW(let lpReading!: LPWSTR = LPWSTR(), let lpWord!: LPWSTR = LPWSTR())
```
<h2 id="func-tagSTYLEBUFADWORDVArrayCHAR32">func tagSTYLEBUFA(DWORD,VArray<CHAR,$32>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwStyle|DWORD||
|szDescription|VArray<CHAR,$32>||
- 代码

```cj
public tagSTYLEBUFA(let dwStyle!: DWORD = 0, let szDescription!: VArray < CHAR, $32 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
```
<h2 id="func-tagSTYLEBUFWDWORDVArrayWCHAR32">func tagSTYLEBUFW(DWORD,VArray<WCHAR,$32>)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|dwStyle|DWORD||
|szDescription|VArray<WCHAR,$32>||
- 代码

```cj
public tagSTYLEBUFW(let dwStyle!: DWORD = 0, let szDescription!: VArray < WCHAR, $32 >=[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
```
<h2 id="func-wImmAssociateContextHWNDHIMC">func wImmAssociateContext(HWND,HIMC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||
- 代码

```cj
public func wImmAssociateContext(hwnd: HWND, himc: HIMC): HIMC
```
<h2 id="func-wImmAssociateContextExHWNDHIMCDWORD">func wImmAssociateContextEx(HWND,HIMC,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||
|param|DWORD||
- 代码

```cj
public func wImmAssociateContextEx(hwnd: HWND, himc: HIMC, param: DWORD): Bool
```
<h2 id="func-wImmConfigureIMEAHKLHWNDDWORDLPVOID">func wImmConfigureIMEA(HKL,HWND,DWORD,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|hwnd|HWND||
|param1|DWORD||
|param2|LPVOID||
- 代码

```cj
public func wImmConfigureIMEA(hkl: HKL, hwnd: HWND, param1: DWORD, param2: LPVOID): Bool
```
<h2 id="func-wImmConfigureIMEWHKLHWNDDWORDLPVOID">func wImmConfigureIMEW(HKL,HWND,DWORD,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|hwnd|HWND||
|param1|DWORD||
|param2|LPVOID||
- 代码

```cj
public func wImmConfigureIMEW(hkl: HKL, hwnd: HWND, param1: DWORD, param2: LPVOID): Bool
```
<h2 id="func-wImmCreateContext">func wImmCreateContext()</h2>


- 代码

```cj
public func wImmCreateContext(): HIMC
```
<h2 id="func-wImmDestroyContextHIMC">func wImmDestroyContext(HIMC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
- 代码

```cj
public func wImmDestroyContext(himc: HIMC): Bool
```
<h2 id="func-wImmDisableIMEDWORD">func wImmDisableIME(DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|param|DWORD||
- 代码

```cj
public func wImmDisableIME(param: DWORD): Bool
```
<h2 id="func-wImmDisableTextFrameServiceDWORD">func wImmDisableTextFrameService(DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||
- 代码

```cj
public func wImmDisableTextFrameService(idThread: DWORD): Bool
```
<h2 id="func-wImmEnumInputContextDWORDIMCENUMPROCLPARAM">func wImmEnumInputContext(DWORD,IMCENUMPROC,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||
|lpfn|IMCENUMPROC||
|lParam|LPARAM||
- 代码

```cj
public func wImmEnumInputContext(idThread: DWORD, lpfn: IMCENUMPROC, lParam: LPARAM): Bool
```
<h2 id="func-wImmEnumRegisterWordAHKLREGISTERWORDENUMPROCALPCSTRDWORDLPCSTRLPVOID">func wImmEnumRegisterWordA(HKL,REGISTERWORDENUMPROCA,LPCSTR,DWORD,LPCSTR,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|REGISTERWORDENUMPROCA||
|lpszReading|LPCSTR||
|para1|DWORD||
|lpszRegister|LPCSTR||
|para2|LPVOID||
- 代码

```cj
public func wImmEnumRegisterWordA(hkl: HKL, param: REGISTERWORDENUMPROCA, lpszReading: LPCSTR, para1: DWORD, lpszRegister: LPCSTR, para2: LPVOID): UINT
```
<h2 id="func-wImmEnumRegisterWordWHKLREGISTERWORDENUMPROCWLPCWSTRDWORDLPCWSTRLPVOID">func wImmEnumRegisterWordW(HKL,REGISTERWORDENUMPROCW,LPCWSTR,DWORD,LPCWSTR,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|REGISTERWORDENUMPROCW||
|lpszReading|LPCWSTR||
|para1|DWORD||
|lpszRegister|LPCWSTR||
|para2|LPVOID||
- 代码

```cj
public func wImmEnumRegisterWordW(hkl: HKL, param: REGISTERWORDENUMPROCW, lpszReading: LPCWSTR, para1: DWORD, lpszRegister: LPCWSTR, para2: LPVOID): UINT
```
<h2 id="func-wImmEscapeAHKLHIMCUINTLPVOID">func wImmEscapeA(HKL,HIMC,UINT,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|param1|UINT||
|param2|LPVOID||
- 代码

```cj
public func wImmEscapeA(hkl: HKL, himc: HIMC, param1: UINT, param2: LPVOID): LRESULT
```
<h2 id="func-wImmEscapeWHKLHIMCUINTLPVOID">func wImmEscapeW(HKL,HIMC,UINT,LPVOID)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|param1|UINT||
|param2|LPVOID||
- 代码

```cj
public func wImmEscapeW(hkl: HKL, himc: HIMC, param1: UINT, param2: LPVOID): LRESULT
```
<h2 id="func-wImmGetCandidateListAHIMCDWORDLPCANDIDATELISTDWORD">func wImmGetCandidateListA(HIMC,DWORD,LPCANDIDATELIST,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|deIndex|DWORD||
|lpCandList|LPCANDIDATELIST||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetCandidateListA(himc: HIMC, deIndex: DWORD, lpCandList: LPCANDIDATELIST, dwBufLen: DWORD): DWORD
```
<h2 id="func-wImmGetCandidateListCountAHIMCLPDWORD">func wImmGetCandidateListCountA(HIMC,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpdwListCount|LPDWORD||
- 代码

```cj
public func wImmGetCandidateListCountA(himc: HIMC, lpdwListCount: LPDWORD): DWORD
```
<h2 id="func-wImmGetCandidateListCountWHIMCLPDWORD">func wImmGetCandidateListCountW(HIMC,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpdwListCount|LPDWORD||
- 代码

```cj
public func wImmGetCandidateListCountW(himc: HIMC, lpdwListCount: LPDWORD): DWORD
```
<h2 id="func-wImmGetCandidateListWHIMCDWORDLPCANDIDATELISTDWORD">func wImmGetCandidateListW(HIMC,DWORD,LPCANDIDATELIST,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|deIndex|DWORD||
|lpCandList|LPCANDIDATELIST||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetCandidateListW(himc: HIMC, deIndex: DWORD, lpCandList: LPCANDIDATELIST, dwBufLen: DWORD): DWORD
```
<h2 id="func-wImmGetCandidateWindowHIMCDWORDLPCANDIDATEFORM">func wImmGetCandidateWindow(HIMC,DWORD,LPCANDIDATEFORM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpCandidate|LPCANDIDATEFORM||
- 代码

```cj
public func wImmGetCandidateWindow(himc: HIMC, param: DWORD, lpCandidate: LPCANDIDATEFORM): Bool
```
<h2 id="func-wImmGetCompositionFontAHIMCLPLOGFONTA">func wImmGetCompositionFontA(HIMC,LPLOGFONTA)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTA||
- 代码

```cj
public func wImmGetCompositionFontA(himc: HIMC, lplf: LPLOGFONTA): Bool
```
<h2 id="func-wImmGetCompositionFontWHIMCLPLOGFONTW">func wImmGetCompositionFontW(HIMC,LPLOGFONTW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTW||
- 代码

```cj
public func wImmGetCompositionFontW(himc: HIMC, lplf: LPLOGFONTW): Bool
```
<h2 id="func-wImmGetCompositionStringAHIMCDWORDLPVOIDDWORD">func wImmGetCompositionStringA(HIMC,DWORD,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpBuf|LPVOID||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetCompositionStringA(himc: HIMC, param: DWORD, lpBuf: LPVOID, dwBufLen: DWORD): LONG
```
<h2 id="func-wImmGetCompositionStringWHIMCDWORDLPVOIDDWORD">func wImmGetCompositionStringW(HIMC,DWORD,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpBuf|LPVOID||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetCompositionStringW(himc: HIMC, param: DWORD, lpBuf: LPVOID, dwBufLen: DWORD): LONG
```
<h2 id="func-wImmGetCompositionWindowHIMCLPCOMPOSITIONFORM">func wImmGetCompositionWindow(HIMC,LPCOMPOSITIONFORM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCompForm|LPCOMPOSITIONFORM||
- 代码

```cj
public func wImmGetCompositionWindow(himc: HIMC, lpCompForm: LPCOMPOSITIONFORM): Bool
```
<h2 id="func-wImmGetContextHWND">func wImmGetContext(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wImmGetContext(hwnd: HWND): HIMC
```
<h2 id="func-wImmGetConversionListAHKLHIMCLPCSTRLPCANDIDATELISTDWORDUINT">func wImmGetConversionListA(HKL,HIMC,LPCSTR,LPCANDIDATELIST,DWORD,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|lpSrc|LPCSTR||
|lpDst|LPCANDIDATELIST||
|dwBufLen|DWORD||
|uFlag|UINT||
- 代码

```cj
public func wImmGetConversionListA(hkl: HKL, himc: HIMC, lpSrc: LPCSTR, lpDst: LPCANDIDATELIST, dwBufLen: DWORD, uFlag: UINT): DWORD
```
<h2 id="func-wImmGetConversionListWHKLHIMCLPCWSTRPCANDIDATELISTDWORDUINT">func wImmGetConversionListW(HKL,HIMC,LPCWSTR,PCANDIDATELIST,DWORD,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|lpSrc|LPCWSTR||
|lpDst|PCANDIDATELIST||
|dwBufLen|DWORD||
|uFlag|UINT||
- 代码

```cj
public func wImmGetConversionListW(hkl: HKL, himc: HIMC, lpSrc: LPCWSTR, lpDst: PCANDIDATELIST, dwBufLen: DWORD, uFlag: UINT): DWORD
```
<h2 id="func-wImmGetConversionStatusHIMCLPDWORDLPDWORD">func wImmGetConversionStatus(HIMC,LPDWORD,LPDWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpfdwConversion|LPDWORD||
|lpfdwSentence|LPDWORD||
- 代码

```cj
public func wImmGetConversionStatus(himc: HIMC, lpfdwConversion: LPDWORD, lpfdwSentence: LPDWORD): Bool
```
<h2 id="func-wImmGetDefaultIMEWndHWND">func wImmGetDefaultIMEWnd(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wImmGetDefaultIMEWnd(hwnd: HWND): HWND
```
<h2 id="func-wImmGetDescriptionAHKLLPSTRUINT">func wImmGetDescriptionA(HKL,LPSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPSTR||
|uBufLen|UINT||
- 代码

```cj
public func wImmGetDescriptionA(hkl: HKL, str: LPSTR, uBufLen: UINT): UINT
```
<h2 id="func-wImmGetDescriptionWHKLLPWSTRUINT">func wImmGetDescriptionW(HKL,LPWSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPWSTR||
|uBufLen|UINT||
- 代码

```cj
public func wImmGetDescriptionW(hkl: HKL, str: LPWSTR, uBufLen: UINT): UINT
```
<h2 id="func-wImmGetGuideLineAHIMCDWORDLPSTRDWORD">func wImmGetGuideLineA(HIMC,DWORD,LPSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpBuf|LPSTR||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetGuideLineA(himc: HIMC, dwIndex: DWORD, lpBuf: LPSTR, dwBufLen: DWORD): DWORD
```
<h2 id="func-wImmGetGuideLineWHIMCDWORDLPWSTRDWORD">func wImmGetGuideLineW(HIMC,DWORD,LPWSTR,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpBuf|LPWSTR||
|dwBufLen|DWORD||
- 代码

```cj
public func wImmGetGuideLineW(himc: HIMC, dwIndex: DWORD, lpBuf: LPWSTR, dwBufLen: DWORD): DWORD
```
<h2 id="func-wImmGetIMEFileNameAHKLLPSTRUINT">func wImmGetIMEFileNameA(HKL,LPSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPSTR||
|uBufLen|UINT||
- 代码

```cj
public func wImmGetIMEFileNameA(hkl: HKL, str: LPSTR, uBufLen: UINT): UINT
```
<h2 id="func-wImmGetIMEFileNameWHKLLPWSTRUINT">func wImmGetIMEFileNameW(HKL,LPWSTR,UINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPWSTR||
|uBufLen|UINT||
- 代码

```cj
public func wImmGetIMEFileNameW(hkl: HKL, str: LPWSTR, uBufLen: UINT): UINT
```
<h2 id="func-wImmGetImeMenuItemsAHIMCDWORDDWORDLPIMEMENUITEMINFOALPIMEMENUITEMINFOADWORD">func wImmGetImeMenuItemsA(HIMC,DWORD,DWORD,LPIMEMENUITEMINFOA,LPIMEMENUITEMINFOA,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|param1|DWORD||
|lpImeParentMenu|LPIMEMENUITEMINFOA||
|lpImeMenu|LPIMEMENUITEMINFOA||
|dwSize|DWORD||
- 代码

```cj
public func wImmGetImeMenuItemsA(himc: HIMC, param: DWORD, param1: DWORD, lpImeParentMenu: LPIMEMENUITEMINFOA, lpImeMenu: LPIMEMENUITEMINFOA, dwSize: DWORD): DWORD
```
<h2 id="func-wImmGetImeMenuItemsWHIMCDWORDDWORDLPIMEMENUITEMINFOWLPIMEMENUITEMINFOWDWORD">func wImmGetImeMenuItemsW(HIMC,DWORD,DWORD,LPIMEMENUITEMINFOW,LPIMEMENUITEMINFOW,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|param1|DWORD||
|lpImeParentMenu|LPIMEMENUITEMINFOW||
|lpImeMenu|LPIMEMENUITEMINFOW||
|dwSize|DWORD||
- 代码

```cj
public func wImmGetImeMenuItemsW(himc: HIMC, param: DWORD, param1: DWORD, lpImeParentMenu: LPIMEMENUITEMINFOW, lpImeMenu: LPIMEMENUITEMINFOW, dwSize: DWORD): DWORD
```
<h2 id="func-wImmGetOpenStatusHIMC">func wImmGetOpenStatus(HIMC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
- 代码

```cj
public func wImmGetOpenStatus(himc: HIMC): Bool
```
<h2 id="func-wImmGetPropertyHKLDWORD">func wImmGetProperty(HKL,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|DWORD||
- 代码

```cj
public func wImmGetProperty(hkl: HKL, param: DWORD): DWORD
```
<h2 id="func-wImmGetRegisterWordStyleAHKLUINTLPSTYLEBUFA">func wImmGetRegisterWordStyleA(HKL,UINT,LPSTYLEBUFA)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|nItem|UINT||
|lpStyleBuf|LPSTYLEBUFA||
- 代码

```cj
public func wImmGetRegisterWordStyleA(hkl: HKL, nItem: UINT, lpStyleBuf: LPSTYLEBUFA): UINT
```
<h2 id="func-wImmGetRegisterWordStyleWHKLUINTLPSTYLEBUFW">func wImmGetRegisterWordStyleW(HKL,UINT,LPSTYLEBUFW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|nItem|UINT||
|lpStyleBuf|LPSTYLEBUFW||
- 代码

```cj
public func wImmGetRegisterWordStyleW(hkl: HKL, nItem: UINT, lpStyleBuf: LPSTYLEBUFW): UINT
```
<h2 id="func-wImmGetStatusWindowPosHIMCLPPOINT">func wImmGetStatusWindowPos(HIMC,LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpptPos|LPPOINT||
- 代码

```cj
public func wImmGetStatusWindowPos(himc: HIMC, lpptPos: LPPOINT): Bool
```
<h2 id="func-wImmGetVirtualKeyHWND">func wImmGetVirtualKey(HWND)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
- 代码

```cj
public func wImmGetVirtualKey(hwnd: HWND): UINT
```
<h2 id="func-wImmInstallIMEALPCSTRLPCSTR">func wImmInstallIMEA(LPCSTR,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpszIMEFileName|LPCSTR||
|lpszLayoutText|LPCSTR||
- 代码

```cj
public func wImmInstallIMEA(lpszIMEFileName: LPCSTR, lpszLayoutText: LPCSTR): HKL
```
<h2 id="func-wImmInstallIMEWLPCWSTRLPCWSTR">func wImmInstallIMEW(LPCWSTR,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|lpszIMEFileName|LPCWSTR||
|lpszLayoutText|LPCWSTR||
- 代码

```cj
public func wImmInstallIMEW(lpszIMEFileName: LPCWSTR, lpszLayoutText: LPCWSTR): HKL
```
<h2 id="func-wImmIsIMEHKL">func wImmIsIME(HKL)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
- 代码

```cj
public func wImmIsIME(hkl: HKL): Bool
```
<h2 id="func-wImmIsUIMessageAHWNDUINTWPARAMLPARAM">func wImmIsUIMessageA(HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wImmIsUIMessageA(hwnd: HWND, msg: UINT, wParam: WPARAM, lParam: LPARAM): Bool
```
<h2 id="func-wImmIsUIMessageWHWNDUINTWPARAMLPARAM">func wImmIsUIMessageW(HWND,UINT,WPARAM,LPARAM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||
- 代码

```cj
public func wImmIsUIMessageW(hwnd: HWND, msg: UINT, wParam: WPARAM, lParam: LPARAM): Bool
```
<h2 id="func-wImmNotifyIMEHIMCDWORDDWORDDWORD">func wImmNotifyIME(HIMC,DWORD,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwAction|DWORD||
|dwIndex|DWORD||
|dwValue|DWORD||
- 代码

```cj
public func wImmNotifyIME(himc: HIMC, dwAction: DWORD, dwIndex: DWORD, dwValue: DWORD): Bool
```
<h2 id="func-wImmRegisterWordAHKLLPCSTRDWORDLPCSTR">func wImmRegisterWordA(HKL,LPCSTR,DWORD,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCSTR||
|param|DWORD||
|lpszRegister|LPCSTR||
- 代码

```cj
public func wImmRegisterWordA(hkl: HKL, lpszReading: LPCSTR, param: DWORD, lpszRegister: LPCSTR): Bool
```
<h2 id="func-wImmRegisterWordWHKLLPCWSTRDWORDLPCWSTR">func wImmRegisterWordW(HKL,LPCWSTR,DWORD,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCWSTR||
|param|DWORD||
|lpszRegister|LPCWSTR||
- 代码

```cj
public func wImmRegisterWordW(hkl: HKL, lpszReading: LPCWSTR, param: DWORD, lpszRegister: LPCWSTR): Bool
```
<h2 id="func-wImmReleaseContextHWNDHIMC">func wImmReleaseContext(HWND,HIMC)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||
- 代码

```cj
public func wImmReleaseContext(hwnd: HWND, himc: HIMC): Bool
```
<h2 id="func-wImmSetCandidateWindowHIMCLPCANDIDATEFORM">func wImmSetCandidateWindow(HIMC,LPCANDIDATEFORM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCandidate|LPCANDIDATEFORM||
- 代码

```cj
public func wImmSetCandidateWindow(himc: HIMC, lpCandidate: LPCANDIDATEFORM): Bool
```
<h2 id="func-wImmSetCompositionFontAHIMCLPLOGFONTA">func wImmSetCompositionFontA(HIMC,LPLOGFONTA)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTA||
- 代码

```cj
public func wImmSetCompositionFontA(himc: HIMC, lplf: LPLOGFONTA): Bool
```
<h2 id="func-wImmSetCompositionFontWHIMCLPLOGFONTW">func wImmSetCompositionFontW(HIMC,LPLOGFONTW)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTW||
- 代码

```cj
public func wImmSetCompositionFontW(himc: HIMC, lplf: LPLOGFONTW): Bool
```
<h2 id="func-wImmSetCompositionStringAHIMCDWORDLPVOIDDWORDLPVOIDDWORD">func wImmSetCompositionStringA(HIMC,DWORD,LPVOID,DWORD,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpComp|LPVOID||
|param|DWORD||
|lpRead|LPVOID||
|dwReadLen|DWORD||
- 代码

```cj
public func wImmSetCompositionStringA(himc: HIMC, dwIndex: DWORD, lpComp: LPVOID, param: DWORD, lpRead: LPVOID, dwReadLen: DWORD): Bool
```
<h2 id="func-wImmSetCompositionStringWHIMCDWORDLPVOIDDWORDLPVOIDDWORD">func wImmSetCompositionStringW(HIMC,DWORD,LPVOID,DWORD,LPVOID,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpComp|LPVOID||
|param|DWORD||
|lpRead|LPVOID||
|dwReadLen|DWORD||
- 代码

```cj
public func wImmSetCompositionStringW(himc: HIMC, dwIndex: DWORD, lpComp: LPVOID, param: DWORD, lpRead: LPVOID, dwReadLen: DWORD): Bool
```
<h2 id="func-wImmSetCompositionWindowHIMCLPCOMPOSITIONFORM">func wImmSetCompositionWindow(HIMC,LPCOMPOSITIONFORM)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCompForm|LPCOMPOSITIONFORM||
- 代码

```cj
public func wImmSetCompositionWindow(himc: HIMC, lpCompForm: LPCOMPOSITIONFORM): Bool
```
<h2 id="func-wImmSetConversionStatusHIMCDWORDDWORD">func wImmSetConversionStatus(HIMC,DWORD,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param1|DWORD||
|param2|DWORD||
- 代码

```cj
public func wImmSetConversionStatus(himc: HIMC, param1: DWORD, param2: DWORD): Bool
```
<h2 id="func-wImmSetOpenStatusHIMCBool">func wImmSetOpenStatus(HIMC,Bool)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|Bool||
- 代码

```cj
public func wImmSetOpenStatus(himc: HIMC, param: Bool): Bool
```
<h2 id="func-wImmSetStatusWindowPosHIMCLPPOINT">func wImmSetStatusWindowPos(HIMC,LPPOINT)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpptPos|LPPOINT||
- 代码

```cj
public func wImmSetStatusWindowPos(himc: HIMC, lpptPos: LPPOINT): Bool
```
<h2 id="func-wImmSimulateHotKeyHWNDDWORD">func wImmSimulateHotKey(HWND,DWORD)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|param|DWORD||
- 代码

```cj
public func wImmSimulateHotKey(hwnd: HWND, param: DWORD): Bool
```
<h2 id="func-wImmUnregisterWordAHKLLPCSTRDWORDLPCSTR">func wImmUnregisterWordA(HKL,LPCSTR,DWORD,LPCSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCSTR||
|param|DWORD||
|lpszUnregister|LPCSTR||
- 代码

```cj
public func wImmUnregisterWordA(hkl: HKL, lpszReading: LPCSTR, param: DWORD, lpszUnregister: LPCSTR): Bool
```
<h2 id="func-wImmUnregisterWordWHKLLPCWSTRDWORDLPCWSTR">func wImmUnregisterWordW(HKL,LPCWSTR,DWORD,LPCWSTR)</h2>


- 参数

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCWSTR||
|param|DWORD||
|lpszUnregister|LPCWSTR||
- 代码

```cj
public func wImmUnregisterWordW(hkl: HKL, lpszReading: LPCWSTR, param: DWORD, lpszUnregister: LPCWSTR): Bool
```
