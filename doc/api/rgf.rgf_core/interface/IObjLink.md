# 接口

<h2 id="interface-iobjlink">interface IObjLink</h2>

```cj
public interface IObjLink
```
对象接口
<h3 id="func-getint32">func get(Int32)</h3>

```cj
func get(vType: Int32): Option < Any >
```
底层内部对象获取接口

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</div>
参数: 

|名称|类型|描述|
|---|---|---|
|vType|Int32||

返回: 

- 返回底层内部对象
<h3 id="func-isvalid">func isValid()</h3>

```cj
func isValid(): Bool
```
有效性验证

返回: 

- 是否有效
<h3 id="func-release">func release()</h3>

```cj
func release(): Bool
```
对象释放

返回: 

- 是否释放成功
<h3 id="func-setanyint32">func set(Any,Int32)</h3>

```cj
func set(vAny: Any, vType: Int32): Bool
```
底层内部对象设置接口

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</div>
参数: 

|名称|类型|描述|
|---|---|---|
|vAny|Any|传入的底层内部对象|
|vType|Int32||

返回: 

- 是否设置成功
