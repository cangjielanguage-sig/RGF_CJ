# 类
## class Layer
```cj
public open class Layer <: Image & IDraw
```
图层

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func beginDraw\(\)
```cj
public override func beginDraw(): Bool
```


### func clearClip\(\)
```cj
public override func clearClip(): Bool
```


### func clear\(Float32,Float32,Float32,Float32\)
```cj
public override func clear(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32||
|g|Float32||
|b|Float32||
|a|Float32||

### func clear\(Color\)
```cj
public override func clear(rgba: Color): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rgba|Color||

### func drawBitmap\(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32\)
```cj
@When[! debug]
public override func drawBitmap(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, bitmap: Bitmap, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|bitmap|Bitmap||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||
|alpha|Float32||

### func drawBitmap\(FRect,Bitmap,FRect,Float32\)
```cj
public override func drawBitmap(destRect: FRect, bitmap: Bitmap, srcRect: FRect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|bitmap|Bitmap||
|srcRect|FRect||
|alpha|Float32||

### func drawBitmap\(Rect,Bitmap,Rect,Float32\)
```cj
public override func drawBitmap(destRect: Rect, bitmap: Bitmap, srcRect: Rect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|bitmap|Bitmap||
|srcRect|Rect||
|alpha|Float32||

### func drawBitmap\(FRect,Bitmap,Float32\)
```cj
public override func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|bitmap|Bitmap||
|alpha|Float32||

### func drawBitmap\(Rect,Bitmap,Float32\)
```cj
public override func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|bitmap|Bitmap||
|alpha|Float32||

### func drawBitmap\(Float32,Float32,Float32,Float32,Bitmap,Float32\)
```cj
public override func drawBitmap(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|bitmap|Bitmap||
|alpha|Float32||

### func drawBitmap\(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32\)
```cj
@When[debug]
public func drawBitmap(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, bitmap: Bitmap, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|bitmap|Bitmap||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||
|alpha|Float32||

### func drawEllipseRadius\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipseRadius\(FPoint,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
public override func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipseRadius\(Point,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
public override func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipseRadius\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipse\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipse\(FRect,Brush,Option<StrokeStyle>\)
```cj
public override func drawEllipse(rect: FRect, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipse\(Rect,Brush,Option<StrokeStyle>\)
```cj
public override func drawEllipse(rect: Rect, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawEllipse\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawLine\(Point,Point,Brush,Option<StrokeStyle>\)
```cj
public override func drawLine(pos1: Point, pos2: Point, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|Point||
|pos2|Point||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawLine\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x1|Float32||
|y1|Float32||
|x2|Float32||
|y2|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawLine\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x1|Float32||
|y1|Float32||
|x2|Float32||
|y2|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawLine\(FPoint,FPoint,Brush,Option<StrokeStyle>\)
```cj
public override func drawLine(pos1: FPoint, pos2: FPoint, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|FPoint||
|pos2|FPoint||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawPath\(Path,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawPath(path: Path, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawPath\(Path,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawPath(path: Path, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRectangle\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRectangle\(FRect,Brush,Option<StrokeStyle>\)
```cj
public override func drawRectangle(rect: FRect, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRectangle\(Rect,Brush,Option<StrokeStyle>\)
```cj
public override func drawRectangle(rect: Rect, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRectangle\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[! debug]
public override func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRoundedRectangle\(FRect,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
public override func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRoundedRectangle\(Rect,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
public override func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
@When[debug]
public func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||
|strokeStyle|Option<StrokeStyle>||

### func drawTexts\(TextCore,Brush,TextLayout,Float32,Float32\)
```cj
@When[! debug]
public override func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, originX!: Float32 = 0.0, originY!: Float32 = 0.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|brush|Brush||
|dwTxtLy|TextLayout||
|originX|Float32||
|originY|Float32||

### func drawTexts\(TextCore,Brush,TextLayout,FPoint\)
```cj
public override func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, origin: FPoint): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|brush|Brush||
|dwTxtLy|TextLayout||
|origin|FPoint||

### func drawTexts\(TextCore,Brush,TextLayout,Point\)
```cj
public override func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, origin: Point): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|brush|Brush||
|dwTxtLy|TextLayout||
|origin|Point||

### func drawTexts\(TextCore,Brush,TextLayout,Float32,Float32\)
```cj
@When[debug]
public func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, originX!: Float32 = 0.0, originY!: Float32 = 0.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|brush|Brush||
|dwTxtLy|TextLayout||
|originX|Float32||
|originY|Float32||

### func endDraw\(\)
```cj
public override func endDraw(): Bool
```


### func fillEllipseRadius\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[! debug]
public override func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillEllipseRadius\(FPoint,Float32,Float32,Brush\)
```cj
public override func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillEllipseRadius\(Point,Float32,Float32,Brush\)
```cj
public override func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillEllipseRadius\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[debug]
public func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillEllipse\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[! debug]
public override func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||

### func fillEllipse\(FRect,Brush\)
```cj
public override func fillEllipse(rect: FRect, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|brush|Brush||

### func fillEllipse\(Rect,Brush\)
```cj
public override func fillEllipse(rect: Rect, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|brush|Brush||

### func fillEllipse\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[debug]
public func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||

### func fillOpacityMask\(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32\)
```cj
@When[! debug]
public override func fillOpacityMask(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, mask: Image, brush: Brush, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|mask|Image||
|brush|Brush||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||

### func fillOpacityMask\(FRect,Image,Brush,FRect\)
```cj
public override func fillOpacityMask(destRect: FRect, mask: Image, brush: Brush, srcRect: FRect): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|mask|Image||
|brush|Brush||
|srcRect|FRect||

### func fillOpacityMask\(Rect,Image,Brush,Rect\)
```cj
public override func fillOpacityMask(destRect: Rect, mask: Image, brush: Brush, srcRect: Rect): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|mask|Image||
|brush|Brush||
|srcRect|Rect||

### func fillOpacityMask\(FRect,Image,Brush\)
```cj
public override func fillOpacityMask(rectDestSrc: FRect, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|mask|Image||
|brush|Brush||

### func fillOpacityMask\(Rect,Image,Brush\)
```cj
public override func fillOpacityMask(rectDestSrc: Rect, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|mask|Image||
|brush|Brush||

### func fillOpacityMask\(Float32,Float32,Float32,Float32,Image,Brush\)
```cj
public override func fillOpacityMask(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, heightDestSrc: Float32, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|heightDestSrc|Float32||
|mask|Image||
|brush|Brush||

### func fillOpacityMask\(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32\)
```cj
@When[debug]
public func fillOpacityMask(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, mask: Image, brush: Brush, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|mask|Image||
|brush|Brush||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||

### func fillPath\(Path,Brush\)
```cj
@When[! debug]
public override func fillPath(path: Path, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|brush|Brush||

### func fillPath\(Path,Brush\)
```cj
@When[debug]
public func fillPath(path: Path, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|brush|Brush||

### func fillRadialGradient\(Float32,Float32,Float32,Float32,Color,Color\)
```cj
public override func fillRadialGradient(x: Float32, y: Float32, width: Float32, height: Float32, center: Color, side: Color): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|center|Color||
|side|Color||

### func fillRadialGradient\(FRect,Color,Color\)
```cj
public override func fillRadialGradient(rect: FRect, center: Color, side: Color): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|center|Color||
|side|Color||

### func fillRadialGradient\(Rect,Color,Color\)
```cj
public override func fillRadialGradient(rect: Rect, center: Color, side: Color): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|center|Color||
|side|Color||

### func fillRectangle\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[! debug]
public override func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||

### func fillRectangle\(FRect,Brush\)
```cj
public override func fillRectangle(rect: FRect, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|brush|Brush||

### func fillRectangle\(Rect,Brush\)
```cj
public override func fillRectangle(rect: Rect, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|brush|Brush||

### func fillRectangle\(Float32,Float32,Float32,Float32,Brush\)
```cj
@When[debug]
public func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|brush|Brush||

### func fillRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush\)
```cj
@When[! debug]
public override func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillRoundedRectangle\(FRect,Float32,Float32,Brush\)
```cj
public override func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillRoundedRectangle\(Rect,Float32,Float32,Brush\)
```cj
public override func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func fillRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush\)
```cj
@When[debug]
public func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|xRadius|Float32||
|yRadius|Float32||
|brush|Brush||

### func getAntialias\(\)
```cj
public override func getAntialias(): Antialias
```


### func getDpiX\(\)
```cj
public override func getDpiX(): Float32
```


### func getDpiY\(\)
```cj
public override func getDpiY(): Float32
```


### func getHeight\(\)
```cj
public override func getHeight(): Float32
```


### func getTransform\(Matrix\)
```cj
public override func getTransform(transform: Matrix): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix||

### func getWidth\(\)
```cj
public override func getWidth(): Float32
```


### func haveClip\(\)
```cj
public override func haveClip(): Bool
```


### func init\(\)
```cj
public init()
```
创建空图层实例

### func pushLayer\(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32\)
```cj
@When[! debug]
public override func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, layer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|layer|Layer||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||
|alpha|Float32||

### func pushLayer\(FRect,Layer,FRect,Float32\)
```cj
public override func pushLayer(destRect: FRect, layer: Layer, srcRect: FRect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|layer|Layer||
|srcRect|FRect||
|alpha|Float32||

### func pushLayer\(Rect,Layer,Rect,Float32\)
```cj
public override func pushLayer(destRect: Rect, layer: Layer, srcRect: Rect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|layer|Layer||
|srcRect|Rect||
|alpha|Float32||

### func pushLayer\(FRect,Layer,Float32\)
```cj
public override func pushLayer(rectDestSrc: FRect, layer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|layer|Layer||
|alpha|Float32||

### func pushLayer\(Rect,Layer,Float32\)
```cj
public override func pushLayer(rectDestSrc: Rect, layer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|layer|Layer||
|alpha|Float32||

### func pushLayer\(Float32,Float32,Float32,Float32,Layer,Float32\)
```cj
public override func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, layer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|layer|Layer||
|alpha|Float32||

### func pushLayer\(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32\)
```cj
@When[debug]
public func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, layer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|layer|Layer||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||
|alpha|Float32||

### func setAntialias\(Antialias\)
```cj
public override func setAntialias(antialias: Antialias): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|antialias|Antialias||

### func setClip\(Float32,Float32,Float32,Float32\)
```cj
public override func setClip(x: Float32, y: Float32, width: Float32, height: Float32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||

### func setClip\(FRect\)
```cj
public override func setClip(rect: FRect): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||

### func setClip\(Rect\)
```cj
public override func setClip(rect: Rect): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||

### func setTransform\(Matrix\)
```cj
public override func setTransform(transform: Matrix): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix||

### func toString\(\)
```cj
public override open func toString(): String
```
转文本

返回: 

- 格式化文本对象本方法将内部内容转换为格式化字符串

### prop antialias: Antialias
```cj
public mut prop antialias: Antialias
```


### prop transform: Matrix
```cj
public mut prop transform: Matrix
```


