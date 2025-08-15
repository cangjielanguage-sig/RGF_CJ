# 结构体

<h2 id="struct-_guid">struct _GUID</h2>


- 代码

```cj
@C
public struct _GUID
```
<h3 id="func-init">func init()</h3>


- 代码

```cj
public const init()
```
<h3 id="func-inituint32uint16uint16ucharucharucharucharucharucharucharuchar">func init(UINT32,UINT16,UINT16,UCHAR,UCHAR,UCHAR,UCHAR,UCHAR,UCHAR,UCHAR,UCHAR)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|l|UINT32||
|w1|UINT16||
|w2|UINT16||
|b1|UCHAR||
|b2|UCHAR||
|b3|UCHAR||
|b4|UCHAR||
|b5|UCHAR||
|b6|UCHAR||
|b7|UCHAR||
|b8|UCHAR||
- 代码

```cj
public const init(l: UINT32, w1: UINT16, w2: UINT16, b1: UCHAR, b2: UCHAR, b3: UCHAR, b4: UCHAR, b5: UCHAR, b6: UCHAR, b7: UCHAR, b8: UCHAR)
```
<h3 id="let-data1">let Data1</h3>


- 代码

```cj
public let Data1: UINT32
```
<h3 id="let-data2">let Data2</h3>


- 代码

```cj
public let Data2: UINT16
```
<h3 id="let-data3">let Data3</h3>


- 代码

```cj
public let Data3: UINT16
```
<h3 id="let-data4">let Data4</h3>


- 代码

```cj
public let Data4: VArray < UCHAR, $8 >
```
