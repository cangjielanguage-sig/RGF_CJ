# 类
## class FRect
```cj
public class FRect <: IRect < Float32 > & ToString
```
浮点矩形值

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

### func init\(Rect\)
```cj
public init(rect: Rect)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||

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


### prop point: IPoint < Float32 >
```cj
public prop point: IPoint < Float32 >
```


### prop right: Float32
```cj
public prop right: Float32
```


### prop size: ISize < Float32 >
```cj
public prop size: ISize < Float32 >
```


### prop top: Float32
```cj
public prop top: Float32
```


### prop width: Float32
```cj
public prop width: Float32
```


