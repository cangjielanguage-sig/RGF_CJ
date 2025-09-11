# 类
## class RectUtils
```cj
public class RectUtils
```
矩形运算工具类

### func abreast\(FRect,FRect\)
```cj
public static func abreast(rect1: FRect, rect2: FRect): Int8
```
检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|

返回: 

- 0 无; 1;横向并列 2;纵向并列

### func abreast\(Rect,Rect\)
```cj
public static func abreast(rect1: Rect, rect2: Rect): Int8
```
检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|

返回: 

- 0 无; 1;横向并列 2;纵向并列

### func addition\(FRect,FRect,Option<Int8>\)
```cj
public static func addition(rect1: FRect, rect2: FRect, haveAbreast!: Option < Int8 >= Option < Int8 >.None): Option < FRect >
```
计算两个RECT相加的结果

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|
|haveAbreast|Option<Int8>||

返回: 

- 成功则返回相加后的矩形

### func addition\(Rect,Rect,Option<Int8>\)
```cj
public static func addition(rect1: Rect, rect2: Rect, haveAbreast!: Option < Int8 >= Option < Int8 >.None): Option < Rect >
```
计算两个RECT相加的结果

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|
|haveAbreast|Option<Int8>||

返回: 

- 成功则返回相加后的矩形

### func bounding\(Array<FRect>\)
```cj
public static func bounding(arr: Array < FRect >): Option < FRect >
```
计算所有矩形的外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|arr|Array<FRect>|浮点矩形数组|

返回: 

- 成功则返回相加后的矩形

### func bounding\(Array<Rect>\)
```cj
public static func bounding(arr: Array < Rect >): Option < Rect >
```
计算所有矩形的外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|arr|Array<Rect>|矩形数组|

返回: 

- 成功则返回相加后的矩形

### func bounding\(Option<Rect>,Rect\)
```cj
public static func bounding(history: Option < Rect >, now: Rect): Rect
```
实时计算外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|history|Option<Rect>|历史外接矩形|
|now|Rect|新增矩形|

返回: 

- 成功则返回计算后的矩形

### func bounding\(Option<FRect>,FRect\)
```cj
public static func bounding(history: Option < FRect >, now: FRect): FRect
```
实时计算外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|history|Option<FRect>|历史外接浮点矩形|
|now|FRect|新增浮点矩形|

返回: 

- 成功则返回计算后的矩形

### func bounding\(Option<Rect>,Point\)
```cj
public static func bounding(history: Option < Rect >, now: Point): Rect
```
实时计算点位外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|history|Option<Rect>|历史外接矩形|
|now|Point|新增点位|

返回: 

- 成功则返回计算后的矩形

### func bounding\(Option<FRect>,FPoint\)
```cj
public static func bounding(history: Option < FRect >, now: FPoint): FRect
```
实时计算点位外接矩形

参数: 

|名称|类型|描述|
|---|---|---|
|history|Option<FRect>|历史外接浮点矩形|
|now|FPoint|新增浮点点位|

返回: 

- 成功则返回计算后的矩形

### func intersect\(FRect,FRect\)
```cj
public static func intersect(rect1: FRect, rect2: FRect): Option < FRect >
```
检查两个矩形是否相交

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|FRect|浮点矩形|
|rect2|FRect|浮点矩形|

返回: 

- 返回相交部分

### func intersect\(Rect,Rect\)
```cj
public static func intersect(rect1: Rect, rect2: Rect): Option < Rect >
```
检查两个矩形是否相交

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|Rect|矩形|
|rect2|Rect|矩形|

返回: 

- 返回相交部分

### func posInRect\(FRect,FPoint\)
```cj
public static func posInRect(rect: FRect, pos: FPoint): Bool
```
判断一个点是否在矩形内（包括边界情况）

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形数组|
|pos|FPoint|浮点坐标点|

返回: 

- 是否存在

### func posInRect\(Rect,Point\)
```cj
public static func posInRect(rect: Rect, pos: Point): Bool
```
判断一个点是否在矩形内（包括边界情况）

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形数组|
|pos|Point|坐标点|

返回: 

- 是否存在

### func subtract\(Option<FRect>,FRect,Option<FRect>\)
```cj
public static func subtract(rect1: Option < FRect >, rect2: FRect, haveIntersect!: Option < FRect >= Option < FRect >.None): Array < FRect >
```
计算两个RECT相减后的剩余区域矩形集合

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|Option<FRect>|浮点矩形|
|rect2|FRect|浮点矩形|
|haveIntersect|Option<FRect>|若已有相交部分则传入|

返回: 

- 返回减去后的矩形数组

### func subtract\(Option<Rect>,Rect,Option<Rect>\)
```cj
public static func subtract(rect1: Option < Rect >, rect2: Rect, haveIntersect!: Option < Rect >= Option < Rect >.None): Array < Rect >
```
计算两个RECT相减后的剩余区域矩形集合

参数: 

|名称|类型|描述|
|---|---|---|
|rect1|Option<Rect>|矩形|
|rect2|Rect|矩形|
|haveIntersect|Option<Rect>|若已有相交部分则传入|

返回: 

- 返回减去后的矩形数组

