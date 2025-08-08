# 接口

<h2 id="interface-IAutoEqFast--T--where-T--Hashable">interface IAutoEqFast < T > where T <: Hashable</h2>

自动化相等判断接口（速度优先，理论层面不绝对安全）
> 此接口会让类实例具备判断相等和不等的能力，需要在类初始化时调用 allocateCode()

- 代码

```cj
public interface IAutoEqFast < T > <: Hashable & Equatable < T > where T <: Hashable
```
<h3 id="func-=T">func !=(T)</h3>

窗口类不相等判断
- 参数

|名称|类型|描述|
|---|---|---|
|rhs|T||
- 返回

|描述|
|---|
|是否不同|
- 代码

```cj
operator func !=(rhs: T): Bool
```
<h3 id="func-==T">func ==(T)</h3>

窗口类相等判断
- 参数

|名称|类型|描述|
|---|---|---|
|rhs|T||
- 返回

|描述|
|---|
|是否相同|
- 代码

```cj
operator func ==(rhs: T): Bool
```
<h3 id="func-allocateCode">func allocateCode()</h3>

为当前实例分配唯一码（每个实例只执行一次）
- 代码

```cj
func allocateCode(): Unit
```
<h3 id="func-hashCode">func hashCode()</h3>

唯一哈希值
- 返回

|描述|
|---|
|唯一值|
- 代码

```cj
func hashCode(): Int64
```
<h3 id="prop-globalCode-Int64">prop globalCode: Int64</h3>

全局静态依赖
- 代码

```cj
static mut prop globalCode: Int64
```
<h3 id="prop-hashCodeVal-Int64">prop hashCodeVal: Int64</h3>

本类唯一码
- 代码

```cj
mut prop hashCodeVal: Int64
```
