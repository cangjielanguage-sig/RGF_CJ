# 类

<h2 id="class-layer">class Layer</h2>

```cj
public open class Layer <: Image & IDraw
```
图层
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

<h3 id="func-begindraw">func beginDraw()</h3>

```cj
public override func beginDraw(): Bool
```


<h3 id="func-clearfloat32float32float32float32">func clear(Float32,Float32,Float32,Float32)</h3>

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

<h3 id="func-clearcolor">func clear(Color)</h3>

```cj
public override func clear(rgba: Color): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rgba|Color||

<h3 id="func-drawbitmapfloat32float32float32float32bitmapfloat32float32float32float32float32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32)</h3>

```cj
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

<h3 id="func-drawbitmapfrectbitmapfrectfloat32">func drawBitmap(FRect,Bitmap,FRect,Float32)</h3>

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

<h3 id="func-drawbitmaprectbitmaprectfloat32">func drawBitmap(Rect,Bitmap,Rect,Float32)</h3>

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

<h3 id="func-drawbitmapfrectbitmapfloat32">func drawBitmap(FRect,Bitmap,Float32)</h3>

```cj
public override func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|bitmap|Bitmap||
|alpha|Float32||

<h3 id="func-drawbitmaprectbitmapfloat32">func drawBitmap(Rect,Bitmap,Float32)</h3>

```cj
public override func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|bitmap|Bitmap||
|alpha|Float32||

<h3 id="func-drawbitmapfloat32float32float32float32bitmapfloat32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32)</h3>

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

<h3 id="func-drawellipseradiusfloat32float32float32float32brushoptionstrokestyle">func drawEllipseRadius(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawellipseradiusfpointfloat32float32brushoptionstrokestyle">func drawEllipseRadius(FPoint,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawellipseradiuspointfloat32float32brushoptionstrokestyle">func drawEllipseRadius(Point,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawellipsefloat32float32float32float32brushoptionstrokestyle">func drawEllipse(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawellipsefrectbrushoptionstrokestyle">func drawEllipse(FRect,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipse(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawellipserectbrushoptionstrokestyle">func drawEllipse(Rect,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawEllipse(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawlinefpointfpointbrushoptionstrokestyle">func drawLine(FPoint,FPoint,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawLine(pos1: FPoint, pos2: FPoint, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|FPoint||
|pos2|FPoint||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawlinepointpointbrushoptionstrokestyle">func drawLine(Point,Point,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawLine(pos1: Point, pos2: Point, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pos1|Point||
|pos2|Point||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawlinefloat32float32float32float32brushoptionstrokestyle">func drawLine(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x1|Float32||
|y1|Float32||
|x2|Float32||
|y2|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawpathpathbrushoptionstrokestyle">func drawPath(Path,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawPath(path: Path, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawrectanglefloat32float32float32float32brushoptionstrokestyle">func drawRectangle(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawrectanglefrectbrushoptionstrokestyle">func drawRectangle(FRect,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRectangle(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawrectanglerectbrushoptionstrokestyle">func drawRectangle(Rect,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRectangle(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawroundedrectanglefloat32float32float32float32float32float32brushoptionstrokestyle">func drawRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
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
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawroundedrectanglefrectfloat32float32brushoptionstrokestyle">func drawRoundedRectangle(FRect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawroundedrectanglerectfloat32float32brushoptionstrokestyle">func drawRoundedRectangle(Rect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
public override func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||

<h3 id="func-drawtextstextcorebrushtextlayoutfloat32float32">func drawTexts(TextCore,Brush,TextLayout,Float32,Float32)</h3>

```cj
public override func drawTexts(pTcore: TextCore, pBrush: Brush, pDwTxtLy: TextLayout, originX!: Float32 = 0.0, originY!: Float32 = 0.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|pBrush|Brush||
|pDwTxtLy|TextLayout||
|originX|Float32||
|originY|Float32||

<h3 id="func-draw-unit">func draw(()->Unit)</h3>

```cj
public func draw(callback:() -> Unit): Bool
```
回调绘制方法

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>封装 beginDraw() 与 endDraw() 的流程，简化使用过程</p>

参数: 

|名称|类型|描述|
|---|---|---|
|callback|()->Unit||

返回: 

- 是否成功

<h3 id="func-enddraw">func endDraw()</h3>

```cj
public override func endDraw(): Bool
```


<h3 id="func-fillellipseradiusfloat32float32float32float32brush">func fillEllipseRadius(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
public override func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||

<h3 id="func-fillellipseradiusfpointfloat32float32brush">func fillEllipseRadius(FPoint,Float32,Float32,Brush)</h3>

```cj
public override func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||

<h3 id="func-fillellipseradiuspointfloat32float32brush">func fillEllipseRadius(Point,Float32,Float32,Brush)</h3>

```cj
public override func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||

<h3 id="func-fillellipsefloat32float32float32float32brush">func fillEllipse(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
public override func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||

<h3 id="func-fillellipsefrectbrush">func fillEllipse(FRect,Brush)</h3>

```cj
public override func fillEllipse(rect: FRect, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||

<h3 id="func-fillellipserectbrush">func fillEllipse(Rect,Brush)</h3>

```cj
public override func fillEllipse(rect: Rect, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||

<h3 id="func-fillopacitymaskfloat32float32float32float32imagebrushfloat32float32float32float32">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32)</h3>

```cj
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

<h3 id="func-fillopacitymaskfrectimagebrushfrect">func fillOpacityMask(FRect,Image,Brush,FRect)</h3>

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

<h3 id="func-fillopacitymaskrectimagebrushrect">func fillOpacityMask(Rect,Image,Brush,Rect)</h3>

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

<h3 id="func-fillopacitymaskfrectimagebrush">func fillOpacityMask(FRect,Image,Brush)</h3>

```cj
public override func fillOpacityMask(rectDestSrc: FRect, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|mask|Image||
|brush|Brush||

<h3 id="func-fillopacitymaskrectimagebrush">func fillOpacityMask(Rect,Image,Brush)</h3>

```cj
public override func fillOpacityMask(rectDestSrc: Rect, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|mask|Image||
|brush|Brush||

<h3 id="func-fillopacitymaskfloat32float32float32float32imagebrush">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush)</h3>

```cj
public override func fillOpacityMask(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, mask: Image, brush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|mask|Image||
|brush|Brush||

<h3 id="func-fillpathpathbrush">func fillPath(Path,Brush)</h3>

```cj
public override func fillPath(path: Path, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|path|Path||
|pBrush|Brush||

<h3 id="func-fillrectanglefloat32float32float32float32brush">func fillRectangle(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
public override func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||

<h3 id="func-fillrectanglefrectbrush">func fillRectangle(FRect,Brush)</h3>

```cj
public override func fillRectangle(rect: FRect, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||

<h3 id="func-fillrectanglerectbrush">func fillRectangle(Rect,Brush)</h3>

```cj
public override func fillRectangle(rect: Rect, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||

<h3 id="func-fillroundedrectanglefloat32float32float32float32float32float32brush">func fillRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush)</h3>

```cj
public override func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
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
|pBrush|Brush||

<h3 id="func-fillroundedrectanglefrectfloat32float32brush">func fillRoundedRectangle(FRect,Float32,Float32,Brush)</h3>

```cj
public override func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||

<h3 id="func-fillroundedrectanglerectfloat32float32brush">func fillRoundedRectangle(Rect,Float32,Float32,Brush)</h3>

```cj
public override func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||

<h3 id="func-getantialias">func getAntialias()</h3>

```cj
public override func getAntialias(): Antialias
```


<h3 id="func-getdpix">func getDpiX()</h3>

```cj
public override func getDpiX(): Float32
```


<h3 id="func-getdpiy">func getDpiY()</h3>

```cj
public override func getDpiY(): Float32
```


<h3 id="func-getheight">func getHeight()</h3>

```cj
public override func getHeight(): Float32
```


<h3 id="func-gettransformmatrix">func getTransform(Matrix)</h3>

```cj
public override func getTransform(transform: Matrix): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix||

<h3 id="func-getwidth">func getWidth()</h3>

```cj
public override func getWidth(): Float32
```


<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空图层实例

<h3 id="func-pushlayerfloat32float32float32float32layerfloat32float32float32float32float32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32)</h3>

```cj
public override func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, pLayer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32||
|destY|Float32||
|destWidth|Float32||
|destHeight|Float32||
|pLayer|Layer||
|srcX|Float32||
|srcY|Float32||
|srcWidth|Float32||
|srcHeight|Float32||
|alpha|Float32||

<h3 id="func-pushlayerfrectlayerfrectfloat32">func pushLayer(FRect,Layer,FRect,Float32)</h3>

```cj
public override func pushLayer(destRect: FRect, pLayer: Layer, srcRect: FRect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|pLayer|Layer||
|srcRect|FRect||
|alpha|Float32||

<h3 id="func-pushlayerrectlayerrectfloat32">func pushLayer(Rect,Layer,Rect,Float32)</h3>

```cj
public override func pushLayer(destRect: Rect, pLayer: Layer, srcRect: Rect, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|pLayer|Layer||
|srcRect|Rect||
|alpha|Float32||

<h3 id="func-pushlayerfrectlayerfloat32">func pushLayer(FRect,Layer,Float32)</h3>

```cj
public override func pushLayer(rectDestSrc: FRect, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|pLayer|Layer||
|alpha|Float32||

<h3 id="func-pushlayerrectlayerfloat32">func pushLayer(Rect,Layer,Float32)</h3>

```cj
public override func pushLayer(rectDestSrc: Rect, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|pLayer|Layer||
|alpha|Float32||

<h3 id="func-pushlayerfloat32float32float32float32layerfloat32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32)</h3>

```cj
public override func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|pLayer|Layer||
|alpha|Float32||

<h3 id="func-setantialiasantialias">func setAntialias(Antialias)</h3>

```cj
public override func setAntialias(antialias: Antialias): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|antialias|Antialias||

<h3 id="func-settransformmatrix">func setTransform(Matrix)</h3>

```cj
public override func setTransform(transform: Matrix): Unit
```


参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix||

<h3 id="func-tostring">func toString()</h3>

```cj
public override open func toString(): String
```
转文本

返回: 

- 格式化文本对象本方法将内部内容转换为格式化字符串

