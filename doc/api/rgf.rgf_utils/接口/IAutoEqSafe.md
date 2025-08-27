# 接口

<h2 id="interface-iautoeqsafe-t-where-t-hashable">interface IAutoEqSafe < T > where T <: Hashable</h2>

```cj
public interface IAutoEqSafe < T > <: Hashable & Equatable < T > where T <: Hashable
```
自动化相等判断接口（绝对安全的自动化机制）
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>此接口会让类实例具备判断相等和不等的能力，需要在类初始化时调用 allocateCode()，释放时调用 recycleCode()</p>

<h3 id="func-=t">func !=(T)</h3>

```cj
operator func !=(rhs: T): Bool
```
窗口类不相等判断

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|T||

返回: 

- 是否不同

异常: 

- 若请求时窗口未创建，则抛出异常 

<h3 id="func-==t">func ==(T)</h3>

```cj
operator func ==(rhs: T): Bool
```
窗口类相等判断

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|T||

返回: 

- 是否相同

异常: 

- 若请求时窗口未创建，则抛出异常 

<h3 id="func-allocatecode">func allocateCode()</h3>

```cj
func allocateCode(): Unit
```
为当前实例分配唯一码（每个实例只执行一次）

<h3 id="func-hashcode">func hashCode()</h3>

```cj
func hashCode(): Int64
```
唯一哈希值

返回: 

- 唯一值

异常: 

- 若请求时窗口未创建，则抛出异常 

<h3 id="func-recyclecode">func recycleCode()</h3>

```cj
func recycleCode(): Unit
```
回收唯一码（每个实例只执行一次）

<h3 id="prop-hashcodemgrint64-arraylist-int64-">prop hashCodeMgr:(Int64, ArrayList < Int64 >)</h3>

```cj
static mut prop hashCodeMgr:(Int64, ArrayList < Int64 >)
```
全局静态依赖
<h3 id="prop-hashcodeval-int64">prop hashCodeVal: Int64</h3>

```cj
mut prop hashCodeVal: Int64
```
本类唯一码
