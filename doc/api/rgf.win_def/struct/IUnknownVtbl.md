# 结构体

<h2 id="struct-iunknownvtbl">struct IUnknownVtbl</h2>


- 代码

```cj
@C
public struct IUnknownVtbl
```
<h3 id="var-addref">var AddRef</h3>


- 代码

```cj
public var AddRef: CFunc <(CPointer < IUnknown >) -> ULONG >= CFunc <(CPointer < IUnknown >) -> ULONG >(CPointer < Unit >())
```
<h3 id="var-queryinterface">var QueryInterface</h3>


- 代码

```cj
public var QueryInterface: CFunc <(CPointer < IUnknown >, REFIID, CPointer < LPVOID >) -> HRESULT >= CFunc <(CPointer < IUnknown >, REFIID, CPointer < LPVOID >) -> HRESULT >(CPointer < Unit >())
```
<h3 id="var-release">var Release</h3>


- 代码

```cj
public var Release: CFunc <(CPointer < IUnknown >) -> ULONG >= CFunc <(CPointer < IUnknown >) -> ULONG >(CPointer < Unit >())
```
