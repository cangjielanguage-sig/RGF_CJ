# 类
## class Safe \< T \> where T \<\: IObjLink
```cj
public class Safe < T > where T <: IObjLink
```
安全接管泛型类

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>使用此泛型包裹携带 IObjLink 接口的对象，则包裹对象会被GC接管（要求传入对象无其它引用）</p>

### func init\(T\)
```cj
public init(obj: T)
```
初始化接管类

参数: 

|名称|类型|描述|
|---|---|---|
|obj|T||

### let value
```cj
public let value: T
```
获取被安全接管的对象实例

