# 类
## class Rect
```cj
public class Rect <: IRect < LONG > & ToString
```
矩形值

### func \+\(Point\)
```cj
public operator func +(right: Point): Rect
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|Point||

### func \-\(Point\)
```cj
public operator func -(right: Point): Rect
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|Point||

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

### func init\(Point,LONG,LONG\)
```cj
public init(pos: Point, width: LONG, height: LONG)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point||
|width|LONG||
|height|LONG||

### func init\(Point,Size\)
```cj
public init(pos: Point, size: Size)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point||
|size|Size||

### func init\(Point,Point\)
```cj
public init(pos1: Point, pos2: Point)
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|Point||
|pos2|Point||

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


### prop point: Point
```cj
public prop point: Point
```


### prop right: LONG
```cj
public prop right: LONG
```


### prop size: Size
```cj
public prop size: Size
```


### prop top: LONG
```cj
public prop top: LONG
```


### prop width: LONG
```cj
public prop width: LONG
```


