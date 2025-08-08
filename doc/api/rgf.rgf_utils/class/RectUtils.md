# 类

<h2 id="class-RectUtils">class RectUtils</h2>

矩形运算工具类
- 代码

```cj
public class RectUtils
```
<h3 id="func-abreastFRectFRect">func abreast(FRect,FRect)</h3>

检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|
- 返回

|描述|
|---|
|0 无; 1;横向并列 2;纵向并列|
- 代码

```cj
public static func abreast(rect1: FRect, rect2: FRect): Int8
```
<h3 id="func-abreastRectRect">func abreast(Rect,Rect)</h3>

检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|
- 返回

|描述|
|---|
|0 无; 1;横向并列 2;纵向并列|
- 代码

```cj
public static func abreast(rect1: Rect, rect2: Rect): Int8
```
<h3 id="func-additionFRectFRectOptionInt8">func addition(FRect,FRect,Option<Int8>)</h3>

计算两个RECT相加的结果
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|
|haveAbreast|Option<Int8>||
- 返回

|描述|
|---|
|成功则返回相加后的矩形|
- 代码

```cj
public static func addition(rect1: FRect, rect2: FRect, haveAbreast!: Option < Int8 >= Option < Int8 >.None): Option < FRect >
```
<h3 id="func-additionRectRectOptionInt8">func addition(Rect,Rect,Option<Int8>)</h3>

计算两个RECT相加的结果
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|
|haveAbreast|Option<Int8>||
- 返回

|描述|
|---|
|成功则返回相加后的矩形|
- 代码

```cj
public static func addition(rect1: Rect, rect2: Rect, haveAbreast!: Option < Int8 >= Option < Int8 >.None): Option < Rect >
```
<h3 id="func-boundingArrayFRect">func bounding(Array<FRect>)</h3>

计算所有矩形的外接矩形
- 参数

|名称|类型|描述|
|---|---|---|
|arr|Array<FRect>|浮点矩形数组|
- 返回

|描述|
|---|
|成功则返回相加后的矩形|
- 代码

```cj
public static func bounding(arr: Array < FRect >): Option < FRect >
```
<h3 id="func-boundingArrayRect">func bounding(Array<Rect>)</h3>

计算所有矩形的外接矩形
- 参数

|名称|类型|描述|
|---|---|---|
|arr|Array<Rect>|矩形数组|
- 返回

|描述|
|---|
|成功则返回相加后的矩形|
- 代码

```cj
public static func bounding(arr: Array < Rect >): Option < Rect >
```
<h3 id="func-intersectFRectFRect">func intersect(FRect,FRect)</h3>

检查两个矩形是否相交
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|
- 返回

|描述|
|---|
|返回相交部分|
- 代码

```cj
public static func intersect(rect1: FRect, rect2: FRect): Option < FRect >
```
<h3 id="func-intersectRectRect">func intersect(Rect,Rect)</h3>

检查两个矩形是否相交
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|
- 返回

|描述|
|---|
|返回相交部分|
- 代码

```cj
public static func intersect(rect1: Rect, rect2: Rect): Option < Rect >
```
<h3 id="func-posInRectFRectFPoint">func posInRect(FRect,FPoint)</h3>

判断一个点是否在矩形内（包括边界情况）
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形数组|
|pos|FPoint|浮点坐标点|
- 返回

|描述|
|---|
|是否存在|
- 代码

```cj
public static func posInRect(rect: FRect, pos: FPoint): Bool
```
<h3 id="func-posInRectRectPoint">func posInRect(Rect,Point)</h3>

判断一个点是否在矩形内（包括边界情况）
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形数组|
|pos|Point|坐标点|
- 返回

|描述|
|---|
|是否存在|
- 代码

```cj
public static func posInRect(rect: Rect, pos: Point): Bool
```
<h3 id="func-subtractFRectFRectOptionFRect">func subtract(FRect,FRect,Option<FRect>)</h3>

计算两个RECT相减后的剩余区域矩形集合
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|
|haveIntersect|Option<FRect>|若已有相交部分则传入|
- 返回

|描述|
|---|
|返回减去后的矩形数组|
- 代码

```cj
public static func subtract(rect1: FRect, rect2: FRect, haveIntersect!: Option < FRect >= Option < FRect >.None): Array < FRect >
```
<h3 id="func-subtractRectRectOptionRect">func subtract(Rect,Rect,Option<Rect>)</h3>

计算两个RECT相减后的剩余区域矩形集合
- 参数

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|
|haveIntersect|Option<Rect>|若已有相交部分则传入|
- 返回

|描述|
|---|
|返回减去后的矩形数组|
- 代码

```cj
public static func subtract(rect1: Rect, rect2: Rect, haveIntersect!: Option < Rect >= Option < Rect >.None): Array < Rect >
```
