# 结构体

<h2 id="struct-colorpct">struct ColorPct</h2>

颜色及百分比值
- 代码

```cj
public struct ColorPct <: ToString
```
<h3 id="func-initcolorfloat32">func init(Color,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|color|Color||
|percentage|Float32||
- 代码

```cj
public init(color: Color, percentage: Float32)
```
<h3 id="func-initfloat32float32float32float32float32">func init(Float32,Float32,Float32,Float32,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|r|Float32||
|g|Float32||
|b|Float32||
|a|Float32||
|percentage|Float32||
- 代码

```cj
public init(r: Float32, g: Float32, b: Float32, a: Float32, percentage: Float32)
```
<h3 id="func-tostring">func toString()</h3>


- 代码

```cj
public override func toString(): String
```
<h3 id="let-color">let color</h3>


- 代码

```cj
public let color: Color
```
<h3 id="let-percentage">let percentage</h3>


- 代码

```cj
public let percentage: Float32
```
