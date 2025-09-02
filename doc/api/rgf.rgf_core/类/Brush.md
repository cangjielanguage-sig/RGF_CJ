# 类
## class Brush
```cj
public open class Brush <: SfcSubObjBase
```
画刷父类

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func getLineWidth\(\)
```cj
public func getLineWidth(): Float32
```
获取画刷线宽

返回: 

- 线宽

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func init\(\)
```cj
public init()
```
创建空画刷实例

### func setLineWidth\(Float32\)
```cj
public func setLineWidth(width: Float32): Bool
```
设置画刷线宽

参数: 

|名称|类型|描述|
|---|---|---|
|width|Float32|线宽|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

