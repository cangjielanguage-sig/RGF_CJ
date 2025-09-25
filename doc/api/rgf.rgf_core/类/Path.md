# 类
## class Path
```cj
public open class Path <: SfcSubObjBase
```
路径

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func addBezier\(FPoint,FPoint,FPoint\)
```cj
public func addBezier(control1: FPoint, control2: FPoint, end: FPoint): Bool
```
添加贝塞尔曲线

参数: 

|名称|类型|描述|
|---|---|---|
|control1|FPoint|控制浮点坐标|
|control2|FPoint|控制浮点坐标|
|end|FPoint|终浮点坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func addBezier\(Point,Point,Point\)
```cj
public func addBezier(control1: Point, control2: Point, end: Point): Bool
```
添加贝塞尔曲线

参数: 

|名称|类型|描述|
|---|---|---|
|control1|Point|控制点坐标|
|control2|Point|控制点坐标|
|end|Point|终点坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func addBezier\(Float32,Float32,Float32,Float32,Float32,Float32\)
```cj
public func addBezier(cx1: Float32, cy1: Float32, cx2: Float32, cy2: Float32, ex: Float32, ey: Float32): Bool
```
添加贝塞尔曲线

参数: 

|名称|类型|描述|
|---|---|---|
|cx1|Float32|x控制点坐标|
|cy1|Float32|y控制点坐标|
|cx2|Float32|x控制点坐标|
|cy2|Float32|y控制点坐标|
|ex|Float32|终点坐标|
|ey|Float32|终点坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func addLine\(Float32,Float32\)
```cj
public func addLine(ex: Float32, ey: Float32): Bool
```
添加直线

参数: 

|名称|类型|描述|
|---|---|---|
|ex|Float32||
|ey|Float32||

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func addLine\(FPoint\)
```cj
public func addLine(pox: FPoint): Bool
```
添加直线

参数: 

|名称|类型|描述|
|---|---|---|
|pox|FPoint|浮点坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func addLine\(Point\)
```cj
public func addLine(pox: Point): Bool
```
添加直线

参数: 

|名称|类型|描述|
|---|---|---|
|pox|Point|坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func beginFigure\(Float32,Float32\)
```cj
public func beginFigure(sx: Float32, sy: Float32): Bool
```
开始描绘

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>beginFigure 和 endFigure 之间的绘制被视为一个路径主体</p>

参数: 

|名称|类型|描述|
|---|---|---|
|sx|Float32|x坐标|
|sy|Float32|y坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func beginFigure\(FPoint\)
```cj
public func beginFigure(pos: FPoint): Bool
```
开始描绘

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>beginFigure 和 endFigure 之间的绘制被视为一个路径主体</p>

参数: 

|名称|类型|描述|
|---|---|---|
|pos|FPoint|浮点坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func beginFigure\(Point\)
```cj
public func beginFigure(pos: Point): Bool
```
开始描绘

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>beginFigure 和 endFigure 之间的绘制被视为一个路径主体</p>

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point|坐标|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func bezierPoint\(Array<FPoint>,Float64\)
```cj
public static func bezierPoint(controlPoints: Array < FPoint >, t: Float64): FPoint
```
计算贝塞尔位置

参数: 

|名称|类型|描述|
|---|---|---|
|controlPoints|Array<FPoint>|控制点数组|
|t|Float64|计算点位置百分比 0.0~1.0|

返回: 

- 结果点位置

异常: 

- 若传入的数组长度超出 Int32.Max 则抛出溢出异常

### func close\(\)
```cj
public func close(): Bool
```
关闭

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>当所有路径主体都绘制完成后应该调用close关闭路径描绘</p>

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func endFigure\(FigureEnd\)
```cj
public func endFigure(figureEnd: FigureEnd): Bool
```
结束描绘

参数: 

|名称|类型|描述|
|---|---|---|
|figureEnd|FigureEnd|结束类型|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func init\(\)
```cj
public init()
```
创建空路径实例

### func setFillMode\(FillMode\)
```cj
public func setFillMode(mode: FillMode): Bool
```
设置填充模式

参数: 

|名称|类型|描述|
|---|---|---|
|mode|FillMode|填充模式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

