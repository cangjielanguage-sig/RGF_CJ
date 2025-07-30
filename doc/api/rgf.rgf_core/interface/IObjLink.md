# 接口

<h2 id="interface-IObjLink">interface IObjLink</h2>

对象接口
- 代码

```cj
public interface IObjLink
```
<h3 id="func-getInt32">func get(Int32)</h3>

底层内部对象获取接口
- 参数

|名称|类型|描述|
|---|---|---|
|vType|Int32||
- 返回

|描述|
|---|
|返回底层内部对象|
- 代码

```cj
func get(vType: Int32): Option < Any >
```
<h3 id="func-isValid">func isValid()</h3>

有效性验证
- 返回

|描述|
|---|
|是否有效|
- 代码

```cj
func isValid(): Bool
```
<h3 id="func-release">func release()</h3>

对象释放
- 返回

|描述|
|---|
|是否释放成功|
- 代码

```cj
func release(): Bool
```
<h3 id="func-setAnyInt32">func set(Any,Int32)</h3>

底层内部对象设置接口
- 参数

|名称|类型|描述|
|---|---|---|
|vAny|Any|传入的底层内部对象|
|vType|Int32||
- 返回

|描述|
|---|
|是否设置成功|
- 代码

```cj
func set(vAny: Any, vType: Int32): Bool
```
