# 类

<h2 id="class-Safe--T--where-T--IObjLink">class Safe < T > where T <: IObjLink</h2>

安全接管泛型类
> 使用此泛型包裹携带 IObjLink 接口的对象，则包裹对象会被GC接管（要求传入对象无其它引用）

- 代码

```cj
public class Safe < T > where T <: IObjLink
```
<h3 id="func-initT">func init(T)</h3>

初始化接管类
- 参数

|名称|类型|描述|
|---|---|---|
|obj|T||
- 代码

```cj
public init(obj: T)
```
<h3 id="let-value">let value</h3>

获取被安全接管的对象实例
- 代码

```cj
public let value: T
```
