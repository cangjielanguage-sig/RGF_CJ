# 结构体

<h2 id="struct-tagTITLEBARINFOEX">struct tagTITLEBARINFOEX</h2>


- 代码

```cj
@C
public struct tagTITLEBARINFOEX
```
<h3 id="var-cbSize">var cbSize</h3>


- 代码

```cj
public var cbSize: DWORD = 0
```
<h3 id="var-rcTitleBar">var rcTitleBar</h3>


- 代码

```cj
public var rcTitleBar: RECT = RECT()
```
<h3 id="var-rgrect">var rgrect</h3>

[5/*CCHILDREN_TITLEBAR*/ + 1]
- 代码

```cj
public var rgrect: VArray < RECT, $6 >=[RECT(), RECT(), RECT(), RECT(), RECT(), RECT()]
```
<h3 id="var-rgstate">var rgstate</h3>


- 代码

```cj
public var rgstate: VArray < DWORD, $6 >=[0, 0, 0, 0, 0, 0]
```
