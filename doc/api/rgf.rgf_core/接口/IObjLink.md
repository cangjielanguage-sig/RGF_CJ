# 接口
## interface IObjLink
```cj
public interface IObjLink
```
对象接口

### func get\(Int32\)
```cj
func get(vType: Int32): Option < Any >
```
底层内部对象获取接口

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|vType|Int32||

返回: 

- 返回底层内部对象

### func isValid\(\)
```cj
func isValid(): Bool
```
有效性验证

返回: 

- 是否有效

### func release\(\)
```cj
func release(): Bool
```
对象释放

返回: 

- 是否释放成功

### func set\(Any\,Int32\)
```cj
func set(vAny: Any, vType: Int32): Bool
```
底层内部对象设置接口

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|vAny|Any|传入的底层内部对象|
|vType|Int32||

返回: 

- 是否设置成功

