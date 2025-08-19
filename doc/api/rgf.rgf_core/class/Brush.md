# 类

<h2 id="class-brush">class Brush</h2>

```cj
public open class Brush <: SfcSubObjBase
```
画刷父类
> 设备相关资源

<h3 id="func-getlinewidth">func getLineWidth()</h3>

```cj
public func getLineWidth(): Float32
```
获取画刷线宽

返回: 

- 线宽
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空画刷实例

<h3 id="func-setlinewidthfloat32">func setLineWidth(Float32)</h3>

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

-  若请求时底层对象未创建，则抛出异常 

