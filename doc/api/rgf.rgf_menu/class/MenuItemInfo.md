# 类

<h2 id="class-menuiteminfo">class MenuItemInfo</h2>

菜单项信息类
- 代码

```cj
public class MenuItemInfo <: ToString
```
<h3 id="func-inituintuintuintuinthmenuhbitmaphbitmapulong_ptrstringuinthbitmap">func init(UINT,UINT,UINT,UINT,HMENU,HBITMAP,HBITMAP,ULONG_PTR,String,UINT,HBITMAP)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|fMask|UINT||
|fType|UINT||
|fState|UINT||
|wID|UINT||
|hSubMenu|HMENU||
|hbmpChecked|HBITMAP||
|hbmpUnchecked|HBITMAP||
|dwItemData|ULONG_PTR||
|dwTypeData|String||
|cch|UINT||
|hbmpItem|HBITMAP||
- 代码

```cj
public init(fMask: UINT, fType: UINT, fState: UINT, wID: UINT, hSubMenu: HMENU, hbmpChecked: HBITMAP, hbmpUnchecked: HBITMAP, dwItemData: ULONG_PTR, dwTypeData: String, cch: UINT, hbmpItem: HBITMAP)
```
<h3 id="func-tostring">func toString()</h3>


- 代码

```cj
public override func toString(): String
```
<h3 id="let-cch">let cch</h3>


- 代码

```cj
public let cch: UINT
```
<h3 id="let-dwitemdata">let dwItemData</h3>


- 代码

```cj
public let dwItemData: ULONG_PTR
```
<h3 id="let-dwtypedata">let dwTypeData</h3>


- 代码

```cj
public let dwTypeData: String
```
<h3 id="let-fmask">let fMask</h3>


- 代码

```cj
public let fMask: UINT
```
<h3 id="let-fstate">let fState</h3>


- 代码

```cj
public let fState: UINT
```
<h3 id="let-ftype">let fType</h3>


- 代码

```cj
public let fType: UINT
```
<h3 id="let-hsubmenu">let hSubMenu</h3>


- 代码

```cj
public let hSubMenu: HMENU
```
<h3 id="let-hbmpchecked">let hbmpChecked</h3>


- 代码

```cj
public let hbmpChecked: HBITMAP
```
<h3 id="let-hbmpitem">let hbmpItem</h3>


- 代码

```cj
public let hbmpItem: HBITMAP
```
<h3 id="let-hbmpunchecked">let hbmpUnchecked</h3>


- 代码

```cj
public let hbmpUnchecked: HBITMAP
```
<h3 id="let-wid">let wID</h3>


- 代码

```cj
public let wID: UINT
```
