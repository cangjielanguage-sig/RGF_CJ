# 结构体

<h2 id="struct-tagtitlebarinfoex">struct tagTITLEBARINFOEX</h2>

```cj
@C
public struct tagTITLEBARINFOEX
```

<h3 id="var-cbsize">var cbSize</h3>

```cj
public var cbSize: DWORD = 0
```

<h3 id="var-rctitlebar">var rcTitleBar</h3>

```cj
public var rcTitleBar: RECT = RECT()
```

<h3 id="var-rgrect">var rgrect</h3>

```cj
public var rgrect: VArray < RECT, $6 >=[RECT(), RECT(), RECT(), RECT(), RECT(), RECT()]
```
[5/*CCHILDREN_TITLEBAR*/ + 1]
<h3 id="var-rgstate">var rgstate</h3>

```cj
public var rgstate: VArray < DWORD, $6 >=[0, 0, 0, 0, 0, 0]
```

