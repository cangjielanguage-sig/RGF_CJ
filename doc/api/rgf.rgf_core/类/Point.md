# 类
## class Point
```cj
public class Point <: IPoint < LONG > & ToString
```
位置值

### func \+\(Point\)
```cj
public operator func +(right: Point): Point
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|Point||

### func \-\(Point\)
```cj
public operator func -(right: Point): Point
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|Point||

### func init\(\)
```cj
public init()
```


### func init\(LONG,LONG\)
```cj
public init(x: LONG, y: LONG)
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|LONG||
|y|LONG||

### func init\(FPoint\)
```cj
public init(point: FPoint)
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint||

### func toString\(\)
```cj
public override func toString(): String
```


### prop x: LONG
```cj
public prop x: LONG
```


### prop y: LONG
```cj
public prop y: LONG
```


