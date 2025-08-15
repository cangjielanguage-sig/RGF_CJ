# 类型别名

<h2 id="type-candidateform">type CANDIDATEFORM</h2>


- 代码

```cj
public type CANDIDATEFORM = tagCANDIDATEFORM
```
<h2 id="type-candidatelist">type CANDIDATELIST</h2>


- 代码

```cj
public type CANDIDATELIST = tagCANDIDATELIST
```
<h2 id="type-compositionform">type COMPOSITIONFORM</h2>


- 代码

```cj
public type COMPOSITIONFORM = tagCOMPOSITIONFORM
```
<h2 id="type-himc">type HIMC</h2>


- 代码

```cj
public type HIMC = HANDLE
```
<h2 id="type-himcc">type HIMCC</h2>


- 代码

```cj
public type HIMCC = HANDLE
```
<h2 id="type-imcenumproc">type IMCENUMPROC</h2>


- 代码

```cj
public type IMCENUMPROC = CFunc <(HIMC, LPARAM) -> WINBOOL >
```
<h2 id="type-imecharposition">type IMECHARPOSITION</h2>


- 代码

```cj
public type IMECHARPOSITION = tagIMECHARPOSITION
```
<h2 id="type-imemenuiteminfoa">type IMEMENUITEMINFOA</h2>


- 代码

```cj
public type IMEMENUITEMINFOA = tagIMEMENUITEMINFOA
```
<h2 id="type-imemenuiteminfow">type IMEMENUITEMINFOW</h2>


- 代码

```cj
public type IMEMENUITEMINFOW = tagIMEMENUITEMINFOW
```
<h2 id="type-logfonta">type LOGFONTA</h2>


- 代码

```cj
public type LOGFONTA = tagLOGFONTA
```
<h2 id="type-logfontw">type LOGFONTW</h2>


- 代码

```cj
public type LOGFONTW = tagLOGFONTW
```
<h2 id="type-lpcandidateform">type LPCANDIDATEFORM</h2>


- 代码

```cj
public type LPCANDIDATEFORM = CPointer < tagCANDIDATEFORM >
```
<h2 id="type-lpcandidatelist">type LPCANDIDATELIST</h2>


- 代码

```cj
public type LPCANDIDATELIST = CPointer < tagCANDIDATELIST >
```
<h2 id="type-lpcompositionform">type LPCOMPOSITIONFORM</h2>


- 代码

```cj
public type LPCOMPOSITIONFORM = CPointer < tagCOMPOSITIONFORM >
```
<h2 id="type-lphkl">type LPHKL</h2>


- 代码

```cj
public type LPHKL = CPointer < HKL >
```
<h2 id="type-lpimecharposition">type LPIMECHARPOSITION</h2>


- 代码

```cj
public type LPIMECHARPOSITION = CPointer < tagIMECHARPOSITION >
```
<h2 id="type-lpimemenuiteminfoa">type LPIMEMENUITEMINFOA</h2>


- 代码

```cj
public type LPIMEMENUITEMINFOA = CPointer < tagIMEMENUITEMINFOA >
```
<h2 id="type-lpimemenuiteminfow">type LPIMEMENUITEMINFOW</h2>


- 代码

```cj
public type LPIMEMENUITEMINFOW = CPointer < tagIMEMENUITEMINFOW >
```
<h2 id="type-lplogfonta">type LPLOGFONTA</h2>


- 代码

```cj
public type LPLOGFONTA = CPointer < tagLOGFONTA >
```
<h2 id="type-lplogfontw">type LPLOGFONTW</h2>


- 代码

```cj
public type LPLOGFONTW = CPointer < tagLOGFONTW >
```
<h2 id="type-lpreconvertstring">type LPRECONVERTSTRING</h2>


- 代码

```cj
public type LPRECONVERTSTRING = CPointer < tagRECONVERTSTRING >
```
<h2 id="type-lpregisterworda">type LPREGISTERWORDA</h2>


- 代码

```cj
public type LPREGISTERWORDA = CPointer < tagREGISTERWORDA >
```
<h2 id="type-lpregisterwordw">type LPREGISTERWORDW</h2>


- 代码

```cj
public type LPREGISTERWORDW = CPointer < tagREGISTERWORDW >
```
<h2 id="type-lpstylebufa">type LPSTYLEBUFA</h2>


- 代码

```cj
public type LPSTYLEBUFA = CPointer < tagSTYLEBUFA >
```
<h2 id="type-lpstylebufw">type LPSTYLEBUFW</h2>


- 代码

```cj
public type LPSTYLEBUFW = CPointer < tagSTYLEBUFW >
```
<h2 id="type-npcandidateform">type NPCANDIDATEFORM</h2>


- 代码

```cj
public type NPCANDIDATEFORM = CPointer < tagCANDIDATEFORM >
```
<h2 id="type-npcandidatelist">type NPCANDIDATELIST</h2>


- 代码

```cj
public type NPCANDIDATELIST = CPointer < tagCANDIDATELIST >
```
<h2 id="type-npcompositionform">type NPCOMPOSITIONFORM</h2>


- 代码

```cj
public type NPCOMPOSITIONFORM = CPointer < tagCOMPOSITIONFORM >
```
<h2 id="type-npimecharposition">type NPIMECHARPOSITION</h2>


- 代码

```cj
public type NPIMECHARPOSITION = CPointer < tagIMECHARPOSITION >
```
<h2 id="type-npimemenuiteminfoa">type NPIMEMENUITEMINFOA</h2>


- 代码

```cj
public type NPIMEMENUITEMINFOA = CPointer < tagIMEMENUITEMINFOA >
```
<h2 id="type-npimemenuiteminfow">type NPIMEMENUITEMINFOW</h2>


- 代码

```cj
public type NPIMEMENUITEMINFOW = CPointer < tagIMEMENUITEMINFOW >
```
<h2 id="type-nplogfonta">type NPLOGFONTA</h2>


- 代码

```cj
public type NPLOGFONTA = CPointer < tagLOGFONTA >
```
<h2 id="type-nplogfontw">type NPLOGFONTW</h2>


- 代码

```cj
public type NPLOGFONTW = CPointer < tagLOGFONTW >
```
<h2 id="type-npreconvertstring">type NPRECONVERTSTRING</h2>


- 代码

```cj
public type NPRECONVERTSTRING = CPointer < tagRECONVERTSTRING >
```
<h2 id="type-npregisterworda">type NPREGISTERWORDA</h2>


- 代码

```cj
public type NPREGISTERWORDA = CPointer < tagREGISTERWORDA >
```
<h2 id="type-npregisterwordw">type NPREGISTERWORDW</h2>


- 代码

```cj
public type NPREGISTERWORDW = CPointer < tagREGISTERWORDW >
```
<h2 id="type-npstylebufa">type NPSTYLEBUFA</h2>


- 代码

```cj
public type NPSTYLEBUFA = CPointer < tagSTYLEBUFA >
```
<h2 id="type-npstylebufw">type NPSTYLEBUFW</h2>


- 代码

```cj
public type NPSTYLEBUFW = CPointer < tagSTYLEBUFW >
```
<h2 id="type-pcandidateform">type PCANDIDATEFORM</h2>


- 代码

```cj
public type PCANDIDATEFORM = CPointer < tagCANDIDATEFORM >
```
<h2 id="type-pcandidatelist">type PCANDIDATELIST</h2>


- 代码

```cj
public type PCANDIDATELIST = CPointer < tagCANDIDATELIST >
```
<h2 id="type-pcompositionform">type PCOMPOSITIONFORM</h2>


- 代码

```cj
public type PCOMPOSITIONFORM = CPointer < tagCOMPOSITIONFORM >
```
<h2 id="type-pimecharposition">type PIMECHARPOSITION</h2>


- 代码

```cj
public type PIMECHARPOSITION = CPointer < tagIMECHARPOSITION >
```
<h2 id="type-pimemenuiteminfoa">type PIMEMENUITEMINFOA</h2>


- 代码

```cj
public type PIMEMENUITEMINFOA = CPointer < tagIMEMENUITEMINFOA >
```
<h2 id="type-pimemenuiteminfow">type PIMEMENUITEMINFOW</h2>


- 代码

```cj
public type PIMEMENUITEMINFOW = CPointer < tagIMEMENUITEMINFOW >
```
<h2 id="type-plogfonta">type PLOGFONTA</h2>


- 代码

```cj
public type PLOGFONTA = CPointer < tagLOGFONTA >
```
<h2 id="type-plogfontw">type PLOGFONTW</h2>


- 代码

```cj
public type PLOGFONTW = CPointer < tagLOGFONTW >
```
<h2 id="type-preconvertstring">type PRECONVERTSTRING</h2>


- 代码

```cj
public type PRECONVERTSTRING = CPointer < tagRECONVERTSTRING >
```
<h2 id="type-pregisterworda">type PREGISTERWORDA</h2>


- 代码

```cj
public type PREGISTERWORDA = CPointer < tagREGISTERWORDA >
```
<h2 id="type-pregisterwordw">type PREGISTERWORDW</h2>


- 代码

```cj
public type PREGISTERWORDW = CPointer < tagREGISTERWORDW >
```
<h2 id="type-pstylebufa">type PSTYLEBUFA</h2>


- 代码

```cj
public type PSTYLEBUFA = CPointer < tagSTYLEBUFA >
```
<h2 id="type-pstylebufw">type PSTYLEBUFW</h2>


- 代码

```cj
public type PSTYLEBUFW = CPointer < tagSTYLEBUFW >
```
<h2 id="type-reconvertstring">type RECONVERTSTRING</h2>


- 代码

```cj
public type RECONVERTSTRING = tagRECONVERTSTRING
```
<h2 id="type-registerworda">type REGISTERWORDA</h2>


- 代码

```cj
public type REGISTERWORDA = tagREGISTERWORDA
```
<h2 id="type-registerwordenumproca">type REGISTERWORDENUMPROCA</h2>


- 代码

```cj
public type REGISTERWORDENUMPROCA = CFunc <(LPCSTR, DWORD, LPCSTR, LPVOID) -> INT >
```
<h2 id="type-registerwordenumprocw">type REGISTERWORDENUMPROCW</h2>


- 代码

```cj
public type REGISTERWORDENUMPROCW = CFunc <(LPCWSTR, DWORD, LPCWSTR, LPVOID) -> INT >
```
<h2 id="type-registerwordw">type REGISTERWORDW</h2>


- 代码

```cj
public type REGISTERWORDW = tagREGISTERWORDW
```
<h2 id="type-stylebufa">type STYLEBUFA</h2>


- 代码

```cj
public type STYLEBUFA = tagSTYLEBUFA
```
<h2 id="type-stylebufw">type STYLEBUFW</h2>


- 代码

```cj
public type STYLEBUFW = tagSTYLEBUFW
```
