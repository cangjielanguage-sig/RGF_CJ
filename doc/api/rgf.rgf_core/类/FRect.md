# 类
## class FRect
```cj
public class FRect <: IRect < Float32 > & ToString
```
浮点矩形值

### func \+\(FPoint\)
```cj
public operator func +(right: FPoint): FRect
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|FPoint||

### func \-\(FPoint\)
```cj
public operator func -(right: FPoint): FRect
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|FPoint||

### func init\(\)
```cj
public init()
```


### func init\(Float32,Float32,Float32,Float32\)
```cj
public init(l: Float32, t: Float32, r: Float32, b: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|Float32||
|t|Float32||
|r|Float32||
|b|Float32||

### func init\(FPoint,Float32\)
```cj
public init(pos: FPoint, radius: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|FPoint||
|radius|Float32||

### func init\(FPoint,Float32,Float32\)
```cj
public init(pos: FPoint, width: Float32, height: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|FPoint||
|width|Float32||
|height|Float32||

### func init\(FPoint,FSize\)
```cj
public init(pos: FPoint, size: FSize)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|FPoint||
|size|FSize||

### func init\(FPoint,FPoint\)
```cj
public init(pos1: FPoint, pos2: FPoint)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|FPoint||
|pos2|FPoint||

### func init\(Rect\)
```cj
public init(rect: Rect)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||

### func init\(Rect,Int32\)
```cj
public init(rect: Rect, border: Int32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|border|Int32||

### func init\(FRect\)
```cj
public init(rect: FRect)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||

### func init\(FRect,Float32\)
```cj
public init(rect: FRect, border: Float32)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|border|Float32||

### func toString\(\)
```cj
public override func toString(): String
```


### prop bottom: Float32
```cj
public prop bottom: Float32
```


### prop height: Float32
```cj
public prop height: Float32
```


### prop left: Float32
```cj
public prop left: Float32
```


### prop point: FPoint
```cj
public prop point: FPoint
```


### prop right: Float32
```cj
public prop right: Float32
```


### prop size: FSize
```cj
public prop size: FSize
```


### prop top: Float32
```cj
public prop top: Float32
```


### prop width: Float32
```cj
public prop width: Float32
```


