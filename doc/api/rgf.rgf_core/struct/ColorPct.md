# 结构体

<h2 id="struct-colorpct">struct ColorPct</h2>

```cj
public struct ColorPct <: ToString
```
颜色及百分比值
<h3 id="func-initcolorfloat32">func init(Color,Float32)</h3>

```cj
public init(color: Color, percentage: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|color|Color||
|percentage|Float32||

<h3 id="func-initfloat32float32float32float32float32">func init(Float32,Float32,Float32,Float32,Float32)</h3>

```cj
public init(r: Float32, g: Float32, b: Float32, a: Float32, percentage: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32||
|g|Float32||
|b|Float32||
|a|Float32||
|percentage|Float32||

<h3 id="func-tostring">func toString()</h3>

```cj
public override func toString(): String
```


<h3 id="let-color">let color</h3>

```cj
public let color: Color
```

<h3 id="let-percentage">let percentage</h3>

```cj
public let percentage: Float32
```

