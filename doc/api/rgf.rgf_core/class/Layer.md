# 类

<h2 id="class-Layer">class Layer</h2>

图层
> 设备相关资源

- 代码

```cj
public open class Layer <: Image & IDraw
```
<h3 id="func-beginDraw">func beginDraw()</h3>


- 代码

```cj
public override func beginDraw(): Bool
```
<h3 id="func-clearFloat32Float32Float32Float32">func clear(Float32,Float32,Float32,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|r|Float32||
|g|Float32||
|b|Float32||
|a|Float32||
- 代码

```cj
public override func clear(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
<h3 id="func-clearColor">func clear(Color)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rgba|Color||
- 代码

```cj
public override func clear(rgba: Color): Bool
```
<h3 id="func-draw-Unit">func draw(()->Unit)</h3>

回调绘制方法
> 封装 beginDraw() 与 endDraw() 的流程，简化使用过程

- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->Unit||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func draw(callback:() -> Unit): Bool
```
<h3 id="func-drawBitmapFloat32Float32Float32Float32BitmapFloat32Float32Float32Float32Float32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32)</h3>


- 参数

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
- 代码

```cj
public override func drawBitmap(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, bitmap: Bitmap, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawBitmapFRectBitmapFRectFloat32">func drawBitmap(FRect,Bitmap,FRect,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|bitmap|Bitmap||
|srcRect|FRect||
|alpha|Float32||
- 代码

```cj
public override func drawBitmap(destRect: FRect, bitmap: Bitmap, srcRect: FRect, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawBitmapRectBitmapRectFloat32">func drawBitmap(Rect,Bitmap,Rect,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|bitmap|Bitmap||
|srcRect|Rect||
|alpha|Float32||
- 代码

```cj
public override func drawBitmap(destRect: Rect, bitmap: Bitmap, srcRect: Rect, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawBitmapFRectBitmapFloat32">func drawBitmap(FRect,Bitmap,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|bitmap|Bitmap||
|alpha|Float32||
- 代码

```cj
public override func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawBitmapRectBitmapFloat32">func drawBitmap(Rect,Bitmap,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|bitmap|Bitmap||
|alpha|Float32||
- 代码

```cj
public override func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawBitmapFloat32Float32Float32Float32BitmapFloat32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|bitmap|Bitmap||
|alpha|Float32||
- 代码

```cj
public override func drawBitmap(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, bitmap: Bitmap, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-drawEllipseFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawEllipse(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawEllipseFRectBrushOptionStrokeStyle">func drawEllipse(FRect,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipse(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawEllipseRectBrushOptionStrokeStyle">func drawEllipse(Rect,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipse(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawEllipseRadiusFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawEllipseRadius(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawEllipseRadiusFPointFloat32Float32BrushOptionStrokeStyle">func drawEllipseRadius(FPoint,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawEllipseRadiusPointFloat32Float32BrushOptionStrokeStyle">func drawEllipseRadius(Point,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawLineFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawLine(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x1|Float32||
|y1|Float32||
|x2|Float32||
|y2|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawLineFPointFPointBrushOptionStrokeStyle">func drawLine(FPoint,FPoint,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|pos1|FPoint||
|pos2|FPoint||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawLine(pos1: FPoint, pos2: FPoint, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawLinePointPointBrushOptionStrokeStyle">func drawLine(Point,Point,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|pos1|Point||
|pos2|Point||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawLine(pos1: Point, pos2: Point, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawPathPathBrushOptionStrokeStyle">func drawPath(Path,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|path|Path||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawPath(path: Path, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRectangleFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawRectangle(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRectangleFRectBrushOptionStrokeStyle">func drawRectangle(FRect,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawRectangle(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRectangleRectBrushOptionStrokeStyle">func drawRectangle(Rect,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawRectangle(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRoundedRectangleFloat32Float32Float32Float32Float32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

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
- 代码

```cj
public override func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRoundedRectangleFRectFloat32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(FRect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawRoundedRectangleRectFloat32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(Rect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
|pStrokeStyle|Option<StrokeStyle>||
- 代码

```cj
public override func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >= Option < StrokeStyle >.None): Bool
```
<h3 id="func-drawTextsTextCoreBrushTextLayoutFloat32Float32">func drawTexts(TextCore,Brush,TextLayout,Float32,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore||
|pBrush|Brush||
|pDwTxtLy|TextLayout||
|originX|Float32||
|originY|Float32||
- 代码

```cj
public override func drawTexts(pTcore: TextCore, pBrush: Brush, pDwTxtLy: TextLayout, originX!: Float32 = 0.0, originY!: Float32 = 0.0): Bool
```
<h3 id="func-endDraw">func endDraw()</h3>


- 代码

```cj
public override func endDraw(): Bool
```
<h3 id="func-fillEllipseFloat32Float32Float32Float32Brush">func fillEllipse(Float32,Float32,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseFRectBrush">func fillEllipse(FRect,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipse(rect: FRect, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRectBrush">func fillEllipse(Rect,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipse(rect: Rect, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusFloat32Float32Float32Float32Brush">func fillEllipseRadius(Float32,Float32,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusFPointFloat32Float32Brush">func fillEllipseRadius(FPoint,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|point|FPoint||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusPointFloat32Float32Brush">func fillEllipseRadius(Point,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|point|Point||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillOpacityMaskFloat32Float32Float32Float32ImageBrushFloat32Float32Float32Float32">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32)</h3>


- 参数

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
- 代码

```cj
public override func fillOpacityMask(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, mask: Image, brush: Brush, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32): Bool
```
<h3 id="func-fillOpacityMaskFRectImageBrushFRect">func fillOpacityMask(FRect,Image,Brush,FRect)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|mask|Image||
|brush|Brush||
|srcRect|FRect||
- 代码

```cj
public override func fillOpacityMask(destRect: FRect, mask: Image, brush: Brush, srcRect: FRect): Bool
```
<h3 id="func-fillOpacityMaskRectImageBrushRect">func fillOpacityMask(Rect,Image,Brush,Rect)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|mask|Image||
|brush|Brush||
|srcRect|Rect||
- 代码

```cj
public override func fillOpacityMask(destRect: Rect, mask: Image, brush: Brush, srcRect: Rect): Bool
```
<h3 id="func-fillOpacityMaskFRectImageBrush">func fillOpacityMask(FRect,Image,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|mask|Image||
|brush|Brush||
- 代码

```cj
public override func fillOpacityMask(rectDestSrc: FRect, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillOpacityMaskRectImageBrush">func fillOpacityMask(Rect,Image,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|mask|Image||
|brush|Brush||
- 代码

```cj
public override func fillOpacityMask(rectDestSrc: Rect, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillOpacityMaskFloat32Float32Float32Float32ImageBrush">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|mask|Image||
|brush|Brush||
- 代码

```cj
public override func fillOpacityMask(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillPathPathBrush">func fillPath(Path,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|path|Path||
|pBrush|Brush||
- 代码

```cj
public override func fillPath(path: Path, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleFloat32Float32Float32Float32Brush">func fillRectangle(Float32,Float32,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleFRectBrush">func fillRectangle(FRect,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|pBrush|Brush||
- 代码

```cj
public override func fillRectangle(rect: FRect, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleRectBrush">func fillRectangle(Rect,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|pBrush|Brush||
- 代码

```cj
public override func fillRectangle(rect: Rect, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleFloat32Float32Float32Float32Float32Float32Brush">func fillRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32||
|y|Float32||
|width|Float32||
|height|Float32||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleFRectFloat32Float32Brush">func fillRoundedRectangle(FRect,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleRectFloat32Float32Brush">func fillRoundedRectangle(Rect,Float32,Float32,Brush)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect||
|xRadius|Float32||
|yRadius|Float32||
|pBrush|Brush||
- 代码

```cj
public override func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-getAntialias">func getAntialias()</h3>


- 代码

```cj
public override func getAntialias(): Antialias
```
<h3 id="func-getDpiX">func getDpiX()</h3>


- 代码

```cj
public override func getDpiX(): Float32
```
<h3 id="func-getDpiY">func getDpiY()</h3>


- 代码

```cj
public override func getDpiY(): Float32
```
<h3 id="func-getHeight">func getHeight()</h3>


- 代码

```cj
public override func getHeight(): Float32
```
<h3 id="func-getTransformMatrix">func getTransform(Matrix)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|transform|Matrix||
- 代码

```cj
public override func getTransform(transform: Matrix): Unit
```
<h3 id="func-getWidth">func getWidth()</h3>


- 代码

```cj
public override func getWidth(): Float32
```
<h3 id="func-init">func init()</h3>

创建空图层实例
- 代码

```cj
public init()
```
<h3 id="func-pushLayerFloat32Float32Float32Float32LayerFloat32Float32Float32Float32Float32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32)</h3>


- 参数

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
- 代码

```cj
public override func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, pLayer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-pushLayerFRectLayerFRectFloat32">func pushLayer(FRect,Layer,FRect,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect||
|pLayer|Layer||
|srcRect|FRect||
|alpha|Float32||
- 代码

```cj
public override func pushLayer(destRect: FRect, pLayer: Layer, srcRect: FRect, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-pushLayerRectLayerRectFloat32">func pushLayer(Rect,Layer,Rect,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect||
|pLayer|Layer||
|srcRect|Rect||
|alpha|Float32||
- 代码

```cj
public override func pushLayer(destRect: Rect, pLayer: Layer, srcRect: Rect, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-pushLayerFRectLayerFloat32">func pushLayer(FRect,Layer,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect||
|pLayer|Layer||
|alpha|Float32||
- 代码

```cj
public override func pushLayer(rectDestSrc: FRect, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-pushLayerRectLayerFloat32">func pushLayer(Rect,Layer,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect||
|pLayer|Layer||
|alpha|Float32||
- 代码

```cj
public override func pushLayer(rectDestSrc: Rect, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-pushLayerFloat32Float32Float32Float32LayerFloat32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|pLayer|Layer||
|alpha|Float32||
- 代码

```cj
public override func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, pLayer: Layer, alpha!: Float32 = 1.0): Bool
```
<h3 id="func-setAntialiasAntialias">func setAntialias(Antialias)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|antialias|Antialias||
- 代码

```cj
public override func setAntialias(antialias: Antialias): Unit
```
<h3 id="func-setTransformMatrix">func setTransform(Matrix)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|transform|Matrix||
- 代码

```cj
public override func setTransform(transform: Matrix): Unit
```
<h3 id="func-toString">func toString()</h3>

转文本
- 返回

|描述|
|---|
|格式化文本对象本方法将内部内容转换为格式化字符串|
- 代码

```cj
public override open func toString(): String
```
