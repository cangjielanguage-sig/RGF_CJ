# 类
## class Rect
```cj
public class Rect <: IRect < LONG > & ToString
```
矩形值

### func init\(\)
```cj
public init()
```


### func init\(LONG,LONG,LONG,LONG\)
```cj
public init(l: LONG, t: LONG, r: LONG, b: LONG)
```


参数: 

|名称|类型|描述|
|---|---|---|
|l|LONG||
|t|LONG||
|r|LONG||
|b|LONG||

### func init\(Point,LONG\)
```cj
public init(pos: Point, radius: LONG)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point||
|radius|LONG||

### func init\(FRect\)
```cj
public init(rect: FRect)
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||

### func toString\(\)
```cj
public override func toString(): String
```


### prop bottom: LONG
```cj
public prop bottom: LONG
```


### prop height: LONG
```cj
public prop height: LONG
```


### prop left: LONG
```cj
public prop left: LONG
```


### prop point: IPoint < LONG >
```cj
public prop point: IPoint < LONG >
```


### prop right: LONG
```cj
public prop right: LONG
```


### prop size: ISize < LONG >
```cj
public prop size: ISize < LONG >
```


### prop top: LONG
```cj
public prop top: LONG
```


### prop width: LONG
```cj
public prop width: LONG
```


