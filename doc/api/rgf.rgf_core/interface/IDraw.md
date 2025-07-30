# 接口

<h2 id="interface-IDraw">interface IDraw</h2>

绘制方法接口
- 代码

```cj
public interface IDraw
```
<h3 id="func-beginDraw">func beginDraw()</h3>

开始绘制
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func beginDraw(): Bool
```
<h3 id="func-clearFloat32Float32Float32Float32">func clear(Float32,Float32,Float32,Float32)</h3>

清除画布
- 参数

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0红|
|g|Float32|0.0~1.0绿|
|b|Float32|0.0~1.0蓝|
|a|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func clear(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
<h3 id="func-clearColor">func clear(Color)</h3>

清除画布
- 参数

|名称|类型|描述|
|---|---|---|
|rgba|Color|色彩值|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func clear(rgba: Color): Bool
```
<h3 id="func-draw-Unit">func draw(()->Unit)</h3>

绘制内容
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
func draw(callback:() -> Unit): Bool
```
<h3 id="func-drawBitmapFRectBitmapFRectFloat32">func drawBitmap(FRect,Bitmap,FRect,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|bitmap|Bitmap|位图|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(destRect: FRect, bitmap: Bitmap, srcRect: FRect, alpha!: Float32): Bool
```
<h3 id="func-drawBitmapRectBitmapRectFloat32">func drawBitmap(Rect,Bitmap,Rect,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|bitmap|Bitmap|位图|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(destRect: Rect, bitmap: Bitmap, srcRect: Rect, alpha!: Float32): Bool
```
<h3 id="func-drawBitmapFloat32Float32Float32Float32BitmapFloat32Float32Float32Float32Float32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|destX|Float32|目标左边|
|destY|Float32|目标顶边|
|destWidth|Float32|目标宽度|
|destHeight|Float32|目标高度|
|bitmap|Bitmap|位图|
|srcX|Float32|源左边|
|srcY|Float32|源顶边|
|srcWidth|Float32|源宽度|
|srcHeight|Float32|源高度|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, bitmap: Bitmap, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32): Bool
```
<h3 id="func-drawBitmapFRectBitmapFloat32">func drawBitmap(FRect,Bitmap,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32): Bool
```
<h3 id="func-drawBitmapRectBitmapFloat32">func drawBitmap(Rect,Bitmap,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32): Bool
```
<h3 id="func-drawBitmapFloat32Float32Float32Float32BitmapFloat32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32)</h3>

绘制位图
- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|HeightDestSrc|Float32|目标源高度|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawBitmap(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, bitmap: Bitmap, alpha!: Float32): Bool
```
<h3 id="func-drawEllipseFRectBrushOptionStrokeStyle">func drawEllipse(FRect,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipse(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawEllipseRectBrushOptionStrokeStyle">func drawEllipse(Rect,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipse(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawEllipseFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawEllipse(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawEllipseRadiusFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawEllipseRadius(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawEllipseRadiusFPointFloat32Float32BrushOptionStrokeStyle">func drawEllipseRadius(FPoint,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawEllipseRadiusPointFloat32Float32BrushOptionStrokeStyle">func drawEllipseRadius(Point,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawLineFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawLine(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制直线
- 参数

|名称|类型|描述|
|---|---|---|
|x1|Float32|坐标x|
|y1|Float32|坐标y|
|x2|Float32|坐标x|
|y2|Float32|坐标y|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawLineFPointFPointBrushOptionStrokeStyle">func drawLine(FPoint,FPoint,Brush,Option<StrokeStyle>)</h3>

绘制直线
- 参数

|名称|类型|描述|
|---|---|---|
|pos1|FPoint|浮点坐标1|
|pos2|FPoint|浮点坐标2|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawLine(pos1: FPoint, pos2: FPoint, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawLinePointPointBrushOptionStrokeStyle">func drawLine(Point,Point,Brush,Option<StrokeStyle>)</h3>

绘制直线
- 参数

|名称|类型|描述|
|---|---|---|
|pos1|Point|坐标1|
|pos2|Point|坐标2|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawLine(pos1: Point, pos2: Point, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawPathPathBrushOptionStrokeStyle">func drawPath(Path,Brush,Option<StrokeStyle>)</h3>

绘制路径
- 参数

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawPath(path: Path, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRectangleFRectBrushOptionStrokeStyle">func drawRectangle(FRect,Brush,Option<StrokeStyle>)</h3>

绘制矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRectangle(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRectangleRectBrushOptionStrokeStyle">func drawRectangle(Rect,Brush,Option<StrokeStyle>)</h3>

绘制矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRectangle(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRectangleFloat32Float32Float32Float32BrushOptionStrokeStyle">func drawRectangle(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制矩形
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRoundedRectangleFRectFloat32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(FRect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRoundedRectangleRectFloat32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(Rect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawRoundedRectangleFloat32Float32Float32Float32Float32Float32BrushOptionStrokeStyle">func drawRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

绘制圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
<h3 id="func-drawTextsTextCoreBrushTextLayoutFloat32Float32">func drawTexts(TextCore,Brush,TextLayout,Float32,Float32)</h3>

绘制文本
- 参数

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore|文本核心|
|pBrush|Brush|画刷|
|pDwTxtLy|TextLayout|文本布局|
|originX|Float32|横向偏移|
|originY|Float32|纵向偏移|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func drawTexts(pTcore: TextCore, pBrush: Brush, pDwTxtLy: TextLayout, originX!: Float32, originY!: Float32): Bool
```
<h3 id="func-endDraw">func endDraw()</h3>

结束绘制
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func endDraw(): Bool
```
<h3 id="func-fillEllipseFRectBrush">func fillEllipse(FRect,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipse(rect: FRect, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRectBrush">func fillEllipse(Rect,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipse(rect: Rect, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseFloat32Float32Float32Float32Brush">func fillEllipse(Float32,Float32,Float32,Float32,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusFloat32Float32Float32Float32Brush">func fillEllipseRadius(Float32,Float32,Float32,Float32,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusFPointFloat32Float32Brush">func fillEllipseRadius(FPoint,Float32,Float32,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillEllipseRadiusPointFloat32Float32Brush">func fillEllipseRadius(Point,Float32,Float32,Brush)</h3>

填充椭圆
- 参数

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillOpacityMaskFRectImageBrushFRect">func fillOpacityMask(FRect,Image,Brush,FRect)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
|srcRect|FRect||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(destRect: FRect, mask: Image, brush: Brush, srcRect: FRect): Bool
```
<h3 id="func-fillOpacityMaskRectImageBrushRect">func fillOpacityMask(Rect,Image,Brush,Rect)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
|srcRect|Rect||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(destRect: Rect, mask: Image, brush: Brush, srcRect: Rect): Bool
```
<h3 id="func-fillOpacityMaskFloat32Float32Float32Float32ImageBrushFloat32Float32Float32Float32">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|destX|Float32|目标左边|
|destY|Float32|目标顶边|
|destWidth|Float32|目标宽度|
|destHeight|Float32|目标高度|
|mask|Image|蒙版|
|brush|Brush|画刷|
|srcX|Float32|源左边|
|srcY|Float32|源顶边|
|srcWidth|Float32|源宽度|
|srcHeight|Float32|源高度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, mask: Image, brush: Brush, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32): Bool
```
<h3 id="func-fillOpacityMaskFRectImageBrush">func fillOpacityMask(FRect,Image,Brush)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(rectDestSrc: FRect, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillOpacityMaskRectImageBrush">func fillOpacityMask(Rect,Image,Brush)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(rectDestSrc: Rect, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillOpacityMaskFloat32Float32Float32Float32ImageBrush">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush)</h3>

蒙版绘图
- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|mask|Image|蒙版|
|brush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillOpacityMask(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, mask: Image, brush: Brush): Bool
```
<h3 id="func-fillPathPathBrush">func fillPath(Path,Brush)</h3>

填充路径
- 参数

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillPath(path: Path, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleFRectBrush">func fillRectangle(FRect,Brush)</h3>

填充矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRectangle(rect: FRect, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleRectBrush">func fillRectangle(Rect,Brush)</h3>

填充矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRectangle(rect: Rect, pBrush: Brush): Bool
```
<h3 id="func-fillRectangleFloat32Float32Float32Float32Brush">func fillRectangle(Float32,Float32,Float32,Float32,Brush)</h3>

填充矩形
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleFRectFloat32Float32Brush">func fillRoundedRectangle(FRect,Float32,Float32,Brush)</h3>

填充圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleRectFloat32Float32Brush">func fillRoundedRectangle(Rect,Float32,Float32,Brush)</h3>

填充圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-fillRoundedRectangleFloat32Float32Float32Float32Float32Float32Brush">func fillRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush)</h3>

填充圆角矩形
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
<h3 id="func-getAntialias">func getAntialias()</h3>

获取抗锯齿
- 返回

|描述|
|---|
|抗锯齿模式|
- 代码

```cj
func getAntialias(): Antialias
```
<h3 id="func-getTransformMatrix">func getTransform(Matrix)</h3>

获取矩阵
- 参数

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵引用|
- 代码

```cj
func getTransform(transform: Matrix): Unit
```
<h3 id="func-pushLayerFRectLayerFRectFloat32">func pushLayer(FRect,Layer,FRect,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|pLayer|Layer|图层|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(destRect: FRect, pLayer: Layer, srcRect: FRect, alpha!: Float32): Bool
```
<h3 id="func-pushLayerRectLayerRectFloat32">func pushLayer(Rect,Layer,Rect,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|pLayer|Layer|图层|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(destRect: Rect, pLayer: Layer, srcRect: Rect, alpha!: Float32): Bool
```
<h3 id="func-pushLayerFloat32Float32Float32Float32LayerFloat32Float32Float32Float32Float32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|destX|Float32|目标左边|
|destY|Float32|目标顶边|
|destWidth|Float32|目标宽度|
|destHeight|Float32|目标高度|
|pLayer|Layer|图层|
|srcX|Float32|源左边|
|srcY|Float32|源顶边|
|srcWidth|Float32|源宽度|
|srcHeight|Float32|源高度|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, pLayer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32): Bool
```
<h3 id="func-pushLayerFRectLayerFloat32">func pushLayer(FRect,Layer,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(rectDestSrc: FRect, pLayer: Layer, alpha!: Float32): Bool
```
<h3 id="func-pushLayerRectLayerFloat32">func pushLayer(Rect,Layer,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(rectDestSrc: Rect, pLayer: Layer, alpha!: Float32): Bool
```
<h3 id="func-pushLayerFloat32Float32Float32Float32LayerFloat32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32)</h3>

绘制图层
- 参数

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|HeightDestSrc|Float32|目标源高度|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, pLayer: Layer, alpha!: Float32): Bool
```
<h3 id="func-setAntialiasAntialias">func setAntialias(Antialias)</h3>

设置抗锯齿
- 参数

|名称|类型|描述|
|---|---|---|
|antialias|Antialias|抗锯齿模式|
- 代码

```cj
func setAntialias(antialias: Antialias): Unit
```
<h3 id="func-setTransformMatrix">func setTransform(Matrix)</h3>

设置矩阵
- 参数

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵|
- 代码

```cj
func setTransform(transform: Matrix): Unit
```
