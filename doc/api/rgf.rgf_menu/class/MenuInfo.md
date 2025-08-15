# 类

<h2 id="class-menuinfo">class MenuInfo</h2>

菜单信息类
- 代码

```cj
public class MenuInfo <: ToString
```
<h3 id="func-inithbrushuint32uint32uint32uint32uint64">func init(HBRUSH,UInt32,UInt32,UInt32,UInt32,UInt64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|hbrBack|HBRUSH||
|fMask|UInt32||
|dwStyle|UInt32||
|cyMax|UInt32||
|dwContextHelpID|UInt32||
|dwMenuData|UInt64||
- 代码

```cj
public init(hbrBack: HBRUSH, fMask: UInt32, dwStyle: UInt32, cyMax: UInt32, dwContextHelpID: UInt32, dwMenuData: UInt64)
```
<h3 id="func-tostring">func toString()</h3>


- 代码

```cj
public override func toString(): String
```
<h3 id="let-cymax">let cyMax</h3>


- 代码

```cj
public let cyMax: UInt32
```
<h3 id="let-dwcontexthelpid">let dwContextHelpID</h3>


- 代码

```cj
public let dwContextHelpID: UInt32
```
<h3 id="let-dwmenudata">let dwMenuData</h3>


- 代码

```cj
public let dwMenuData: UInt64
```
<h3 id="let-dwstyle">let dwStyle</h3>


- 代码

```cj
public let dwStyle: UInt32
```
<h3 id="let-fmask">let fMask</h3>


- 代码

```cj
public let fMask: UInt32
```
<h3 id="let-hbrback">let hbrBack</h3>


- 代码

```cj
public let hbrBack: HBRUSH
```
