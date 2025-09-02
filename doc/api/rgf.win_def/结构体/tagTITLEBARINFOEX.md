# 结构体
## struct tagTITLEBARINFOEX
```cj
@C
public struct tagTITLEBARINFOEX
```


### var cbSize
```cj
public var cbSize: DWORD = 0
```


### var rcTitleBar
```cj
public var rcTitleBar: RECT = RECT()
```


### var rgrect
```cj
public var rgrect: VArray < RECT, $6 >=[RECT(), RECT(), RECT(), RECT(), RECT(), RECT()]
```
[5/*CCHILDREN_TITLEBAR*/ + 1]

### var rgstate
```cj
public var rgstate: VArray < DWORD, $6 >=[0, 0, 0, 0, 0, 0]
```


