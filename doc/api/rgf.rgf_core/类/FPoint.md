# 类
## class FPoint
```cj
public class FPoint <: IPoint < Float32 > & ToString
```
浮点位置值

### func \+\(FPoint\)
```cj
public operator func +(right: FPoint): FPoint
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|FPoint||

### func \-\(FPoint\)
```cj
public operator func -(right: FPoint): FPoint
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|FPoint||

### func init\(\)
```cj
public init()
```


### func init\(Float32,Float32\)
```cj
public init(x: Float32, y: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||

### func init\(Point\)
```cj
public init(point: Point)
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|Point||

### func toString\(\)
```cj
public override func toString(): String
```


### prop x: Float32
```cj
public prop x: Float32
```


### prop y: Float32
```cj
public prop y: Float32
```


