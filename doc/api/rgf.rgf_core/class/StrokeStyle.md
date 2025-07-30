# 类

<h2 id="class-StrokeStyle">class StrokeStyle</h2>

笔划风格
> 设备相关资源

- 代码

```cj
public open class StrokeStyle <: SfcSubObjBase
```
<h3 id="func-getDashCap">func getDashCap()</h3>

获取虚线条帽样式
- 返回

|描述|
|---|
|线条帽样式|
- 代码

```cj
public func getDashCap(): CapStyle
```
<h3 id="func-getDashOffset">func getDashOffset()</h3>

获取虚线偏移量
- 返回

|描述|
|---|
|偏移量|
- 代码

```cj
public func getDashOffset(): Float32
```
<h3 id="func-getDashStyle">func getDashStyle()</h3>

获取虚线样式
- 返回

|描述|
|---|
|线条帽样式|
- 代码

```cj
public func getDashStyle(): DashStyle
```
<h3 id="func-getDashes">func getDashes()</h3>

获取虚线段定义数组
- 返回

|描述|
|---|
|数组|
- 代码

```cj
public func getDashes(): Array < Float32 >
```
<h3 id="func-getDashesCount">func getDashesCount()</h3>

获取虚线段段数
- 返回

|描述|
|---|
|虚线段数组长度|
- 代码

```cj
public func getDashesCount(): Int64
```
<h3 id="func-getEndCap">func getEndCap()</h3>

获取结束线条帽样式
- 返回

|描述|
|---|
|线条帽样式|
- 代码

```cj
public func getEndCap(): CapStyle
```
<h3 id="func-getLineJoin">func getLineJoin()</h3>

获取线条联接样式
- 返回

|描述|
|---|
|联接样式|
- 代码

```cj
public func getLineJoin(): LineJoin
```
<h3 id="func-getMiterLimit">func getMiterLimit()</h3>

获取斜接长度
- 返回

|描述|
|---|
|长度|
- 代码

```cj
public func getMiterLimit(): Float32
```
<h3 id="func-getStartCap">func getStartCap()</h3>

获取开始线条帽样式
- 返回

|描述|
|---|
|线条帽样式|
- 代码

```cj
public func getStartCap(): CapStyle
```
<h3 id="func-init">func init()</h3>

创建空画刷实例
- 代码

```cj
public init()
```
<h3 id="func-release">func release()</h3>


- 代码

```cj
public override func release(): Bool
```
