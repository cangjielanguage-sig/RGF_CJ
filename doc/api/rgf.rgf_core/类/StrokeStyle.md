# 类
## class StrokeStyle
```cj
public open class StrokeStyle <: SfcSubObjBase
```
笔划风格

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func getDashCap\(\)
```cj
public func getDashCap(): CapStyle
```
获取虚线条帽样式

返回: 

- 线条帽样式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDashOffset\(\)
```cj
public func getDashOffset(): Float32
```
获取虚线偏移量

返回: 

- 偏移量

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDashStyle\(\)
```cj
public func getDashStyle(): DashStyle
```
获取虚线样式

返回: 

- 线条帽样式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDashesCount\(\)
```cj
public func getDashesCount(): Int64
```
获取虚线段段数

返回: 

- 虚线段数组长度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDashes\(\)
```cj
public func getDashes(): Array < Float32 >
```
获取虚线段定义数组

返回: 

- 数组

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getEndCap\(\)
```cj
public func getEndCap(): CapStyle
```
获取结束线条帽样式

返回: 

- 线条帽样式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getLineJoin\(\)
```cj
public func getLineJoin(): LineJoin
```
获取线条联接样式

返回: 

- 联接样式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getMiterLimit\(\)
```cj
public func getMiterLimit(): Float32
```
获取斜接长度

返回: 

- 长度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getStartCap\(\)
```cj
public func getStartCap(): CapStyle
```
获取开始线条帽样式

返回: 

- 线条帽样式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func init\(\)
```cj
public init()
```
创建空画刷实例

### func release\(\)
```cj
public override func release(): Bool
```


