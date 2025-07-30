# 类

<h2 id="class-Brush">class Brush</h2>

画刷父类
> 设备相关资源

- 代码

```cj
public open class Brush <: SfcSubObjBase
```
<h3 id="func-getLineWidth">func getLineWidth()</h3>

获取画刷线宽
- 返回

|描述|
|---|
|线宽|
- 代码

```cj
public func getLineWidth(): Float32
```
<h3 id="func-init">func init()</h3>

创建空画刷实例
- 代码

```cj
public init()
```
<h3 id="func-setLineWidthFloat32">func setLineWidth(Float32)</h3>

设置画刷线宽
- 参数

|名称|类型|描述|
|---|---|---|
|width|Float32|线宽|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setLineWidth(width: Float32): Bool
```
