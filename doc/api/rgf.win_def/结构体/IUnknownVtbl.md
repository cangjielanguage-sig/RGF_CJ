# 结构体
## struct IUnknownVtbl
```cj
@C
public struct IUnknownVtbl
```


### var AddRef
```cj
public var AddRef: CFunc <(CPointer < IUnknown >) -> ULONG >= CFunc <(CPointer < IUnknown >) -> ULONG >(CPointer < Unit >())
```


### var QueryInterface
```cj
public var QueryInterface: CFunc <(CPointer < IUnknown >, REFIID, CPointer < LPVOID >) -> HRESULT >= CFunc <(CPointer < IUnknown >, REFIID, CPointer < LPVOID >) -> HRESULT >(CPointer < Unit >())
```


### var Release
```cj
public var Release: CFunc <(CPointer < IUnknown >) -> ULONG >= CFunc <(CPointer < IUnknown >) -> ULONG >(CPointer < Unit >())
```


