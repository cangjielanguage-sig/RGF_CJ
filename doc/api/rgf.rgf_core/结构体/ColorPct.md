# 结构体
## struct ColorPct
```cj
public struct ColorPct <: ToString
```
颜色及百分比值

### func init\(Color\,Float32\)
```cj
public init(color: Color, percentage: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|color|Color||
|percentage|Float32||

### func init\(Float32\,Float32\,Float32\,Float32\,Float32\)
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

### func toString\(\)
```cj
public override func toString(): String
```


### let color
```cj
public let color: Color
```


### let percentage
```cj
public let percentage: Float32
```


