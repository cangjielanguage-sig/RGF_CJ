# 函数

<h2 id="func-wimmassociatecontexthwndhimc">func wImmAssociateContext(HWND,HIMC)</h2>

```cj
public func wImmAssociateContext(hwnd: HWND, himc: HIMC): HIMC
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||

<h2 id="func-wimmassociatecontextexhwndhimcdword">func wImmAssociateContextEx(HWND,HIMC,DWORD)</h2>

```cj
public func wImmAssociateContextEx(hwnd: HWND, himc: HIMC, param: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||
|param|DWORD||

<h2 id="func-wimmconfigureimeahklhwnddwordlpvoid">func wImmConfigureIMEA(HKL,HWND,DWORD,LPVOID)</h2>

```cj
public func wImmConfigureIMEA(hkl: HKL, hwnd: HWND, param1: DWORD, param2: LPVOID): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|hwnd|HWND||
|param1|DWORD||
|param2|LPVOID||

<h2 id="func-wimmconfigureimewhklhwnddwordlpvoid">func wImmConfigureIMEW(HKL,HWND,DWORD,LPVOID)</h2>

```cj
public func wImmConfigureIMEW(hkl: HKL, hwnd: HWND, param1: DWORD, param2: LPVOID): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|hwnd|HWND||
|param1|DWORD||
|param2|LPVOID||

<h2 id="func-wimmcreatecontext">func wImmCreateContext()</h2>

```cj
public func wImmCreateContext(): HIMC
```


<h2 id="func-wimmdestroycontexthimc">func wImmDestroyContext(HIMC)</h2>

```cj
public func wImmDestroyContext(himc: HIMC): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||

<h2 id="func-wimmdisableimedword">func wImmDisableIME(DWORD)</h2>

```cj
public func wImmDisableIME(param: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|param|DWORD||

<h2 id="func-wimmdisabletextframeservicedword">func wImmDisableTextFrameService(DWORD)</h2>

```cj
public func wImmDisableTextFrameService(idThread: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||

<h2 id="func-wimmenuminputcontextdwordimcenumproclparam">func wImmEnumInputContext(DWORD,IMCENUMPROC,LPARAM)</h2>

```cj
public func wImmEnumInputContext(idThread: DWORD, lpfn: IMCENUMPROC, lParam: LPARAM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|idThread|DWORD||
|lpfn|IMCENUMPROC||
|lParam|LPARAM||

<h2 id="func-wimmenumregisterwordahklregisterwordenumprocalpcstrdwordlpcstrlpvoid">func wImmEnumRegisterWordA(HKL,REGISTERWORDENUMPROCA,LPCSTR,DWORD,LPCSTR,LPVOID)</h2>

```cj
public func wImmEnumRegisterWordA(hkl: HKL, param: REGISTERWORDENUMPROCA, lpszReading: LPCSTR, para1: DWORD, lpszRegister: LPCSTR, para2: LPVOID): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|REGISTERWORDENUMPROCA||
|lpszReading|LPCSTR||
|para1|DWORD||
|lpszRegister|LPCSTR||
|para2|LPVOID||

<h2 id="func-wimmenumregisterwordwhklregisterwordenumprocwlpcwstrdwordlpcwstrlpvoid">func wImmEnumRegisterWordW(HKL,REGISTERWORDENUMPROCW,LPCWSTR,DWORD,LPCWSTR,LPVOID)</h2>

```cj
public func wImmEnumRegisterWordW(hkl: HKL, param: REGISTERWORDENUMPROCW, lpszReading: LPCWSTR, para1: DWORD, lpszRegister: LPCWSTR, para2: LPVOID): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|REGISTERWORDENUMPROCW||
|lpszReading|LPCWSTR||
|para1|DWORD||
|lpszRegister|LPCWSTR||
|para2|LPVOID||

<h2 id="func-wimmescapeahklhimcuintlpvoid">func wImmEscapeA(HKL,HIMC,UINT,LPVOID)</h2>

```cj
public func wImmEscapeA(hkl: HKL, himc: HIMC, param1: UINT, param2: LPVOID): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|param1|UINT||
|param2|LPVOID||

<h2 id="func-wimmescapewhklhimcuintlpvoid">func wImmEscapeW(HKL,HIMC,UINT,LPVOID)</h2>

```cj
public func wImmEscapeW(hkl: HKL, himc: HIMC, param1: UINT, param2: LPVOID): LRESULT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|param1|UINT||
|param2|LPVOID||

<h2 id="func-wimmgetcandidatelistahimcdwordlpcandidatelistdword">func wImmGetCandidateListA(HIMC,DWORD,LPCANDIDATELIST,DWORD)</h2>

```cj
public func wImmGetCandidateListA(himc: HIMC, deIndex: DWORD, lpCandList: LPCANDIDATELIST, dwBufLen: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|deIndex|DWORD||
|lpCandList|LPCANDIDATELIST||
|dwBufLen|DWORD||

<h2 id="func-wimmgetcandidatelistcountahimclpdword">func wImmGetCandidateListCountA(HIMC,LPDWORD)</h2>

```cj
public func wImmGetCandidateListCountA(himc: HIMC, lpdwListCount: LPDWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpdwListCount|LPDWORD||

<h2 id="func-wimmgetcandidatelistcountwhimclpdword">func wImmGetCandidateListCountW(HIMC,LPDWORD)</h2>

```cj
public func wImmGetCandidateListCountW(himc: HIMC, lpdwListCount: LPDWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpdwListCount|LPDWORD||

<h2 id="func-wimmgetcandidatelistwhimcdwordlpcandidatelistdword">func wImmGetCandidateListW(HIMC,DWORD,LPCANDIDATELIST,DWORD)</h2>

```cj
public func wImmGetCandidateListW(himc: HIMC, deIndex: DWORD, lpCandList: LPCANDIDATELIST, dwBufLen: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|deIndex|DWORD||
|lpCandList|LPCANDIDATELIST||
|dwBufLen|DWORD||

<h2 id="func-wimmgetcandidatewindowhimcdwordlpcandidateform">func wImmGetCandidateWindow(HIMC,DWORD,LPCANDIDATEFORM)</h2>

```cj
public func wImmGetCandidateWindow(himc: HIMC, param: DWORD, lpCandidate: LPCANDIDATEFORM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpCandidate|LPCANDIDATEFORM||

<h2 id="func-wimmgetcompositionfontahimclplogfonta">func wImmGetCompositionFontA(HIMC,LPLOGFONTA)</h2>

```cj
public func wImmGetCompositionFontA(himc: HIMC, lplf: LPLOGFONTA): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTA||

<h2 id="func-wimmgetcompositionfontwhimclplogfontw">func wImmGetCompositionFontW(HIMC,LPLOGFONTW)</h2>

```cj
public func wImmGetCompositionFontW(himc: HIMC, lplf: LPLOGFONTW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTW||

<h2 id="func-wimmgetcompositionstringahimcdwordlpvoiddword">func wImmGetCompositionStringA(HIMC,DWORD,LPVOID,DWORD)</h2>

```cj
public func wImmGetCompositionStringA(himc: HIMC, param: DWORD, lpBuf: LPVOID, dwBufLen: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpBuf|LPVOID||
|dwBufLen|DWORD||

<h2 id="func-wimmgetcompositionstringwhimcdwordlpvoiddword">func wImmGetCompositionStringW(HIMC,DWORD,LPVOID,DWORD)</h2>

```cj
public func wImmGetCompositionStringW(himc: HIMC, param: DWORD, lpBuf: LPVOID, dwBufLen: DWORD): LONG
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|lpBuf|LPVOID||
|dwBufLen|DWORD||

<h2 id="func-wimmgetcompositionwindowhimclpcompositionform">func wImmGetCompositionWindow(HIMC,LPCOMPOSITIONFORM)</h2>

```cj
public func wImmGetCompositionWindow(himc: HIMC, lpCompForm: LPCOMPOSITIONFORM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCompForm|LPCOMPOSITIONFORM||

<h2 id="func-wimmgetcontexthwnd">func wImmGetContext(HWND)</h2>

```cj
public func wImmGetContext(hwnd: HWND): HIMC
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wimmgetconversionlistahklhimclpcstrlpcandidatelistdworduint">func wImmGetConversionListA(HKL,HIMC,LPCSTR,LPCANDIDATELIST,DWORD,UINT)</h2>

```cj
public func wImmGetConversionListA(hkl: HKL, himc: HIMC, lpSrc: LPCSTR, lpDst: LPCANDIDATELIST, dwBufLen: DWORD, uFlag: UINT): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|lpSrc|LPCSTR||
|lpDst|LPCANDIDATELIST||
|dwBufLen|DWORD||
|uFlag|UINT||

<h2 id="func-wimmgetconversionlistwhklhimclpcwstrpcandidatelistdworduint">func wImmGetConversionListW(HKL,HIMC,LPCWSTR,PCANDIDATELIST,DWORD,UINT)</h2>

```cj
public func wImmGetConversionListW(hkl: HKL, himc: HIMC, lpSrc: LPCWSTR, lpDst: PCANDIDATELIST, dwBufLen: DWORD, uFlag: UINT): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|himc|HIMC||
|lpSrc|LPCWSTR||
|lpDst|PCANDIDATELIST||
|dwBufLen|DWORD||
|uFlag|UINT||

<h2 id="func-wimmgetconversionstatushimclpdwordlpdword">func wImmGetConversionStatus(HIMC,LPDWORD,LPDWORD)</h2>

```cj
public func wImmGetConversionStatus(himc: HIMC, lpfdwConversion: LPDWORD, lpfdwSentence: LPDWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpfdwConversion|LPDWORD||
|lpfdwSentence|LPDWORD||

<h2 id="func-wimmgetdefaultimewndhwnd">func wImmGetDefaultIMEWnd(HWND)</h2>

```cj
public func wImmGetDefaultIMEWnd(hwnd: HWND): HWND
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wimmgetdescriptionahkllpstruint">func wImmGetDescriptionA(HKL,LPSTR,UINT)</h2>

```cj
public func wImmGetDescriptionA(hkl: HKL, str: LPSTR, uBufLen: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPSTR||
|uBufLen|UINT||

<h2 id="func-wimmgetdescriptionwhkllpwstruint">func wImmGetDescriptionW(HKL,LPWSTR,UINT)</h2>

```cj
public func wImmGetDescriptionW(hkl: HKL, str: LPWSTR, uBufLen: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPWSTR||
|uBufLen|UINT||

<h2 id="func-wimmgetguidelineahimcdwordlpstrdword">func wImmGetGuideLineA(HIMC,DWORD,LPSTR,DWORD)</h2>

```cj
public func wImmGetGuideLineA(himc: HIMC, dwIndex: DWORD, lpBuf: LPSTR, dwBufLen: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpBuf|LPSTR||
|dwBufLen|DWORD||

<h2 id="func-wimmgetguidelinewhimcdwordlpwstrdword">func wImmGetGuideLineW(HIMC,DWORD,LPWSTR,DWORD)</h2>

```cj
public func wImmGetGuideLineW(himc: HIMC, dwIndex: DWORD, lpBuf: LPWSTR, dwBufLen: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpBuf|LPWSTR||
|dwBufLen|DWORD||

<h2 id="func-wimmgetimefilenameahkllpstruint">func wImmGetIMEFileNameA(HKL,LPSTR,UINT)</h2>

```cj
public func wImmGetIMEFileNameA(hkl: HKL, str: LPSTR, uBufLen: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPSTR||
|uBufLen|UINT||

<h2 id="func-wimmgetimefilenamewhkllpwstruint">func wImmGetIMEFileNameW(HKL,LPWSTR,UINT)</h2>

```cj
public func wImmGetIMEFileNameW(hkl: HKL, str: LPWSTR, uBufLen: UINT): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|str|LPWSTR||
|uBufLen|UINT||

<h2 id="func-wimmgetimemenuitemsahimcdworddwordlpimemenuiteminfoalpimemenuiteminfoadword">func wImmGetImeMenuItemsA(HIMC,DWORD,DWORD,LPIMEMENUITEMINFOA,LPIMEMENUITEMINFOA,DWORD)</h2>

```cj
public func wImmGetImeMenuItemsA(himc: HIMC, param: DWORD, param1: DWORD, lpImeParentMenu: LPIMEMENUITEMINFOA, lpImeMenu: LPIMEMENUITEMINFOA, dwSize: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|param1|DWORD||
|lpImeParentMenu|LPIMEMENUITEMINFOA||
|lpImeMenu|LPIMEMENUITEMINFOA||
|dwSize|DWORD||

<h2 id="func-wimmgetimemenuitemswhimcdworddwordlpimemenuiteminfowlpimemenuiteminfowdword">func wImmGetImeMenuItemsW(HIMC,DWORD,DWORD,LPIMEMENUITEMINFOW,LPIMEMENUITEMINFOW,DWORD)</h2>

```cj
public func wImmGetImeMenuItemsW(himc: HIMC, param: DWORD, param1: DWORD, lpImeParentMenu: LPIMEMENUITEMINFOW, lpImeMenu: LPIMEMENUITEMINFOW, dwSize: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|DWORD||
|param1|DWORD||
|lpImeParentMenu|LPIMEMENUITEMINFOW||
|lpImeMenu|LPIMEMENUITEMINFOW||
|dwSize|DWORD||

<h2 id="func-wimmgetopenstatushimc">func wImmGetOpenStatus(HIMC)</h2>

```cj
public func wImmGetOpenStatus(himc: HIMC): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||

<h2 id="func-wimmgetpropertyhkldword">func wImmGetProperty(HKL,DWORD)</h2>

```cj
public func wImmGetProperty(hkl: HKL, param: DWORD): DWORD
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|param|DWORD||

<h2 id="func-wimmgetregisterwordstyleahkluintlpstylebufa">func wImmGetRegisterWordStyleA(HKL,UINT,LPSTYLEBUFA)</h2>

```cj
public func wImmGetRegisterWordStyleA(hkl: HKL, nItem: UINT, lpStyleBuf: LPSTYLEBUFA): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|nItem|UINT||
|lpStyleBuf|LPSTYLEBUFA||

<h2 id="func-wimmgetregisterwordstylewhkluintlpstylebufw">func wImmGetRegisterWordStyleW(HKL,UINT,LPSTYLEBUFW)</h2>

```cj
public func wImmGetRegisterWordStyleW(hkl: HKL, nItem: UINT, lpStyleBuf: LPSTYLEBUFW): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|nItem|UINT||
|lpStyleBuf|LPSTYLEBUFW||

<h2 id="func-wimmgetstatuswindowposhimclppoint">func wImmGetStatusWindowPos(HIMC,LPPOINT)</h2>

```cj
public func wImmGetStatusWindowPos(himc: HIMC, lpptPos: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpptPos|LPPOINT||

<h2 id="func-wimmgetvirtualkeyhwnd">func wImmGetVirtualKey(HWND)</h2>

```cj
public func wImmGetVirtualKey(hwnd: HWND): UINT
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||

<h2 id="func-wimminstallimealpcstrlpcstr">func wImmInstallIMEA(LPCSTR,LPCSTR)</h2>

```cj
public func wImmInstallIMEA(lpszIMEFileName: LPCSTR, lpszLayoutText: LPCSTR): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpszIMEFileName|LPCSTR||
|lpszLayoutText|LPCSTR||

<h2 id="func-wimminstallimewlpcwstrlpcwstr">func wImmInstallIMEW(LPCWSTR,LPCWSTR)</h2>

```cj
public func wImmInstallIMEW(lpszIMEFileName: LPCWSTR, lpszLayoutText: LPCWSTR): HKL
```


参数: 

|名称|类型|描述|
|---|---|---|
|lpszIMEFileName|LPCWSTR||
|lpszLayoutText|LPCWSTR||

<h2 id="func-wimmisimehkl">func wImmIsIME(HKL)</h2>

```cj
public func wImmIsIME(hkl: HKL): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||

<h2 id="func-wimmisuimessageahwnduintwparamlparam">func wImmIsUIMessageA(HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wImmIsUIMessageA(hwnd: HWND, msg: UINT, wParam: WPARAM, lParam: LPARAM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wimmisuimessagewhwnduintwparamlparam">func wImmIsUIMessageW(HWND,UINT,WPARAM,LPARAM)</h2>

```cj
public func wImmIsUIMessageW(hwnd: HWND, msg: UINT, wParam: WPARAM, lParam: LPARAM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|msg|UINT||
|wParam|WPARAM||
|lParam|LPARAM||

<h2 id="func-wimmnotifyimehimcdworddworddword">func wImmNotifyIME(HIMC,DWORD,DWORD,DWORD)</h2>

```cj
public func wImmNotifyIME(himc: HIMC, dwAction: DWORD, dwIndex: DWORD, dwValue: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwAction|DWORD||
|dwIndex|DWORD||
|dwValue|DWORD||

<h2 id="func-wimmregisterwordahkllpcstrdwordlpcstr">func wImmRegisterWordA(HKL,LPCSTR,DWORD,LPCSTR)</h2>

```cj
public func wImmRegisterWordA(hkl: HKL, lpszReading: LPCSTR, param: DWORD, lpszRegister: LPCSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCSTR||
|param|DWORD||
|lpszRegister|LPCSTR||

<h2 id="func-wimmregisterwordwhkllpcwstrdwordlpcwstr">func wImmRegisterWordW(HKL,LPCWSTR,DWORD,LPCWSTR)</h2>

```cj
public func wImmRegisterWordW(hkl: HKL, lpszReading: LPCWSTR, param: DWORD, lpszRegister: LPCWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCWSTR||
|param|DWORD||
|lpszRegister|LPCWSTR||

<h2 id="func-wimmreleasecontexthwndhimc">func wImmReleaseContext(HWND,HIMC)</h2>

```cj
public func wImmReleaseContext(hwnd: HWND, himc: HIMC): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|himc|HIMC||

<h2 id="func-wimmsetcandidatewindowhimclpcandidateform">func wImmSetCandidateWindow(HIMC,LPCANDIDATEFORM)</h2>

```cj
public func wImmSetCandidateWindow(himc: HIMC, lpCandidate: LPCANDIDATEFORM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCandidate|LPCANDIDATEFORM||

<h2 id="func-wimmsetcompositionfontahimclplogfonta">func wImmSetCompositionFontA(HIMC,LPLOGFONTA)</h2>

```cj
public func wImmSetCompositionFontA(himc: HIMC, lplf: LPLOGFONTA): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTA||

<h2 id="func-wimmsetcompositionfontwhimclplogfontw">func wImmSetCompositionFontW(HIMC,LPLOGFONTW)</h2>

```cj
public func wImmSetCompositionFontW(himc: HIMC, lplf: LPLOGFONTW): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lplf|LPLOGFONTW||

<h2 id="func-wimmsetcompositionstringahimcdwordlpvoiddwordlpvoiddword">func wImmSetCompositionStringA(HIMC,DWORD,LPVOID,DWORD,LPVOID,DWORD)</h2>

```cj
public func wImmSetCompositionStringA(himc: HIMC, dwIndex: DWORD, lpComp: LPVOID, param: DWORD, lpRead: LPVOID, dwReadLen: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpComp|LPVOID||
|param|DWORD||
|lpRead|LPVOID||
|dwReadLen|DWORD||

<h2 id="func-wimmsetcompositionstringwhimcdwordlpvoiddwordlpvoiddword">func wImmSetCompositionStringW(HIMC,DWORD,LPVOID,DWORD,LPVOID,DWORD)</h2>

```cj
public func wImmSetCompositionStringW(himc: HIMC, dwIndex: DWORD, lpComp: LPVOID, param: DWORD, lpRead: LPVOID, dwReadLen: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|dwIndex|DWORD||
|lpComp|LPVOID||
|param|DWORD||
|lpRead|LPVOID||
|dwReadLen|DWORD||

<h2 id="func-wimmsetcompositionwindowhimclpcompositionform">func wImmSetCompositionWindow(HIMC,LPCOMPOSITIONFORM)</h2>

```cj
public func wImmSetCompositionWindow(himc: HIMC, lpCompForm: LPCOMPOSITIONFORM): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpCompForm|LPCOMPOSITIONFORM||

<h2 id="func-wimmsetconversionstatushimcdworddword">func wImmSetConversionStatus(HIMC,DWORD,DWORD)</h2>

```cj
public func wImmSetConversionStatus(himc: HIMC, param1: DWORD, param2: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param1|DWORD||
|param2|DWORD||

<h2 id="func-wimmsetopenstatushimcbool">func wImmSetOpenStatus(HIMC,Bool)</h2>

```cj
public func wImmSetOpenStatus(himc: HIMC, param: Bool): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|param|Bool||

<h2 id="func-wimmsetstatuswindowposhimclppoint">func wImmSetStatusWindowPos(HIMC,LPPOINT)</h2>

```cj
public func wImmSetStatusWindowPos(himc: HIMC, lpptPos: LPPOINT): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|himc|HIMC||
|lpptPos|LPPOINT||

<h2 id="func-wimmsimulatehotkeyhwnddword">func wImmSimulateHotKey(HWND,DWORD)</h2>

```cj
public func wImmSimulateHotKey(hwnd: HWND, param: DWORD): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND||
|param|DWORD||

<h2 id="func-wimmunregisterwordahkllpcstrdwordlpcstr">func wImmUnregisterWordA(HKL,LPCSTR,DWORD,LPCSTR)</h2>

```cj
public func wImmUnregisterWordA(hkl: HKL, lpszReading: LPCSTR, param: DWORD, lpszUnregister: LPCSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCSTR||
|param|DWORD||
|lpszUnregister|LPCSTR||

<h2 id="func-wimmunregisterwordwhkllpcwstrdwordlpcwstr">func wImmUnregisterWordW(HKL,LPCWSTR,DWORD,LPCWSTR)</h2>

```cj
public func wImmUnregisterWordW(hkl: HKL, lpszReading: LPCWSTR, param: DWORD, lpszUnregister: LPCWSTR): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|hkl|HKL||
|lpszReading|LPCWSTR||
|param|DWORD||
|lpszUnregister|LPCWSTR||

