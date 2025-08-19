# 类

<h2 id="class-safe-t-where-t-iobjlink">class Safe < T > where T <: IObjLink</h2>

```cj
public class Safe < T > where T <: IObjLink
```
安全接管泛型类
> 使用此泛型包裹携带 IObjLink 接口的对象，则包裹对象会被GC接管（要求传入对象无其它引用）

<h3 id="func-initt">func init(T)</h3>

```cj
public init(obj: T)
```
初始化接管类

参数: 

|名称|类型|描述|
|---|---|---|
|obj|T||

<h3 id="let-value">let value</h3>

```cj
public let value: T
```
获取被安全接管的对象实例
