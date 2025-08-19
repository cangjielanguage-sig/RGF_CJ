# 接口

<h2 id="interface-idraw">interface IDraw</h2>

```cj
public interface IDraw
```
绘制方法接口
<h3 id="func-begindraw">func beginDraw()</h3>

```cj
func beginDraw(): Bool
```
开始绘制

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行</div>
返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-clearfloat32float32float32float32">func clear(Float32,Float32,Float32,Float32)</h3>

```cj
func clear(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
清除画布

参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0红|
|g|Float32|0.0~1.0绿|
|b|Float32|0.0~1.0蓝|
|a|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-clearcolor">func clear(Color)</h3>

```cj
func clear(rgba: Color): Bool
```
清除画布

参数: 

|名称|类型|描述|
|---|---|---|
|rgba|Color|色彩值|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-draw-unit">func draw(()->Unit)</h3>

```cj
func draw(callback:() -> Unit): Bool
```
绘制内容

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>本方法内包含 beginDraw() 和 endDraw() 方法，直接在内部进行绘制操作即可</div>
参数: 

|名称|类型|描述|
|---|---|---|
|callback|()->Unit||

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmapfrectbitmapfrectfloat32">func drawBitmap(FRect,Bitmap,FRect,Float32)</h3>

```cj
func drawBitmap(destRect: FRect, bitmap: Bitmap, srcRect: FRect, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|bitmap|Bitmap|位图|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmaprectbitmaprectfloat32">func drawBitmap(Rect,Bitmap,Rect,Float32)</h3>

```cj
func drawBitmap(destRect: Rect, bitmap: Bitmap, srcRect: Rect, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|bitmap|Bitmap|位图|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmapfloat32float32float32float32bitmapfloat32float32float32float32float32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32)</h3>

```cj
func drawBitmap(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, bitmap: Bitmap, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32): Bool
```
绘制位图

参数: 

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

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmapfrectbitmapfloat32">func drawBitmap(FRect,Bitmap,Float32)</h3>

```cj
func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmaprectbitmapfloat32">func drawBitmap(Rect,Bitmap,Float32)</h3>

```cj
func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawbitmapfloat32float32float32float32bitmapfloat32">func drawBitmap(Float32,Float32,Float32,Float32,Bitmap,Float32)</h3>

```cj
func drawBitmap(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|HeightDestSrc|Float32|目标源高度|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipsefrectbrushoptionstrokestyle">func drawEllipse(FRect,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipse(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipserectbrushoptionstrokestyle">func drawEllipse(Rect,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipse(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipsefloat32float32float32float32brushoptionstrokestyle">func drawEllipse(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipseradiusfloat32float32float32float32brushoptionstrokestyle">func drawEllipseRadius(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipseradiusfpointfloat32float32brushoptionstrokestyle">func drawEllipseRadius(FPoint,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawellipseradiuspointfloat32float32brushoptionstrokestyle">func drawEllipseRadius(Point,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawlinefloat32float32float32float32brushoptionstrokestyle">func drawLine(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|x1|Float32|坐标x|
|y1|Float32|坐标y|
|x2|Float32|坐标x|
|y2|Float32|坐标y|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawlinefpointfpointbrushoptionstrokestyle">func drawLine(FPoint,FPoint,Brush,Option<StrokeStyle>)</h3>

```cj
func drawLine(pos1: FPoint, pos2: FPoint, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|pos1|FPoint|浮点坐标1|
|pos2|FPoint|浮点坐标2|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawlinepointpointbrushoptionstrokestyle">func drawLine(Point,Point,Brush,Option<StrokeStyle>)</h3>

```cj
func drawLine(pos1: Point, pos2: Point, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|pos1|Point|坐标1|
|pos2|Point|坐标2|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawpathpathbrushoptionstrokestyle">func drawPath(Path,Brush,Option<StrokeStyle>)</h3>

```cj
func drawPath(path: Path, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制路径

参数: 

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawrectanglefrectbrushoptionstrokestyle">func drawRectangle(FRect,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRectangle(rect: FRect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawrectanglerectbrushoptionstrokestyle">func drawRectangle(Rect,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRectangle(rect: Rect, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawrectanglefloat32float32float32float32brushoptionstrokestyle">func drawRectangle(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawroundedrectanglefrectfloat32float32brushoptionstrokestyle">func drawRoundedRectangle(FRect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawroundedrectanglerectfloat32float32brushoptionstrokestyle">func drawRoundedRectangle(Rect,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|
|pStrokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawroundedrectanglefloat32float32float32float32float32float32brushoptionstrokestyle">func drawRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>)</h3>

```cj
func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush, pStrokeStyle!: Option < StrokeStyle >): Bool
```
绘制圆角矩形

参数: 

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

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawtextstextcorebrushtextlayoutfloat32float32">func drawTexts(TextCore,Brush,TextLayout,Float32,Float32)</h3>

```cj
func drawTexts(pTcore: TextCore, pBrush: Brush, pDwTxtLy: TextLayout, originX!: Float32, originY!: Float32): Bool
```
绘制文本

参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore|文本核心|
|pBrush|Brush|画刷|
|pDwTxtLy|TextLayout|文本布局|
|originX|Float32|横向偏移|
|originY|Float32|纵向偏移|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-enddraw">func endDraw()</h3>

```cj
func endDraw(): Bool
```
结束绘制

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行</div>
返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipsefrectbrush">func fillEllipse(FRect,Brush)</h3>

```cj
func fillEllipse(rect: FRect, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipserectbrush">func fillEllipse(Rect,Brush)</h3>

```cj
func fillEllipse(rect: Rect, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipsefloat32float32float32float32brush">func fillEllipse(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipseradiusfloat32float32float32float32brush">func fillEllipseRadius(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipseradiusfpointfloat32float32brush">func fillEllipseRadius(FPoint,Float32,Float32,Brush)</h3>

```cj
func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillellipseradiuspointfloat32float32brush">func fillEllipseRadius(Point,Float32,Float32,Brush)</h3>

```cj
func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskfrectimagebrushfrect">func fillOpacityMask(FRect,Image,Brush,FRect)</h3>

```cj
func fillOpacityMask(destRect: FRect, mask: Image, brush: Brush, srcRect: FRect): Bool
```
蒙版绘图

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
|srcRect|FRect||

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskrectimagebrushrect">func fillOpacityMask(Rect,Image,Brush,Rect)</h3>

```cj
func fillOpacityMask(destRect: Rect, mask: Image, brush: Brush, srcRect: Rect): Bool
```
蒙版绘图

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|
|srcRect|Rect||

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskfloat32float32float32float32imagebrushfloat32float32float32float32">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32)</h3>

```cj
func fillOpacityMask(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, mask: Image, brush: Brush, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32): Bool
```
蒙版绘图

参数: 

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

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskfrectimagebrush">func fillOpacityMask(FRect,Image,Brush)</h3>

```cj
func fillOpacityMask(rectDestSrc: FRect, mask: Image, brush: Brush): Bool
```
蒙版绘图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskrectimagebrush">func fillOpacityMask(Rect,Image,Brush)</h3>

```cj
func fillOpacityMask(rectDestSrc: Rect, mask: Image, brush: Brush): Bool
```
蒙版绘图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|mask|Image|蒙版|
|brush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillopacitymaskfloat32float32float32float32imagebrush">func fillOpacityMask(Float32,Float32,Float32,Float32,Image,Brush)</h3>

```cj
func fillOpacityMask(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, mask: Image, brush: Brush): Bool
```
蒙版绘图

参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32||
|yDestSrc|Float32||
|widthDestSrc|Float32||
|HeightDestSrc|Float32||
|mask|Image|蒙版|
|brush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillpathpathbrush">func fillPath(Path,Brush)</h3>

```cj
func fillPath(path: Path, pBrush: Brush): Bool
```
填充路径

参数: 

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillrectanglefrectbrush">func fillRectangle(FRect,Brush)</h3>

```cj
func fillRectangle(rect: FRect, pBrush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillrectanglerectbrush">func fillRectangle(Rect,Brush)</h3>

```cj
func fillRectangle(rect: Rect, pBrush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillrectanglefloat32float32float32float32brush">func fillRectangle(Float32,Float32,Float32,Float32,Brush)</h3>

```cj
func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, pBrush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillroundedrectanglefrectfloat32float32brush">func fillRoundedRectangle(FRect,Float32,Float32,Brush)</h3>

```cj
func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillroundedrectanglerectfloat32float32brush">func fillRoundedRectangle(Rect,Float32,Float32,Brush)</h3>

```cj
func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-fillroundedrectanglefloat32float32float32float32float32float32brush">func fillRoundedRectangle(Float32,Float32,Float32,Float32,Float32,Float32,Brush)</h3>

```cj
func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, pBrush: Brush): Bool
```
填充圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|pBrush|Brush|画刷|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getantialias">func getAntialias()</h3>

```cj
func getAntialias(): Antialias
```
获取抗锯齿

返回: 

- 抗锯齿模式
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-gettransformmatrix">func getTransform(Matrix)</h3>

```cj
func getTransform(transform: Matrix): Unit
```
获取矩阵

参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵引用|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerfrectlayerfrectfloat32">func pushLayer(FRect,Layer,FRect,Float32)</h3>

```cj
func pushLayer(destRect: FRect, pLayer: Layer, srcRect: FRect, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|pLayer|Layer|图层|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerrectlayerrectfloat32">func pushLayer(Rect,Layer,Rect,Float32)</h3>

```cj
func pushLayer(destRect: Rect, pLayer: Layer, srcRect: Rect, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|pLayer|Layer|图层|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerfloat32float32float32float32layerfloat32float32float32float32float32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32)</h3>

```cj
func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, pLayer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32): Bool
```
绘制图层

参数: 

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

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerfrectlayerfloat32">func pushLayer(FRect,Layer,Float32)</h3>

```cj
func pushLayer(rectDestSrc: FRect, pLayer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerrectlayerfloat32">func pushLayer(Rect,Layer,Float32)</h3>

```cj
func pushLayer(rectDestSrc: Rect, pLayer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-pushlayerfloat32float32float32float32layerfloat32">func pushLayer(Float32,Float32,Float32,Float32,Layer,Float32)</h3>

```cj
func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, pLayer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|HeightDestSrc|Float32|目标源高度|
|pLayer|Layer|图层|
|alpha|Float32|0.0~1.0透明度|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-setantialiasantialias">func setAntialias(Antialias)</h3>

```cj
func setAntialias(antialias: Antialias): Unit
```
设置抗锯齿

参数: 

|名称|类型|描述|
|---|---|---|
|antialias|Antialias|抗锯齿模式|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-settransformmatrix">func setTransform(Matrix)</h3>

```cj
func setTransform(transform: Matrix): Unit
```
设置矩阵

参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵|

异常: 

-  若请求时底层对象未创建，则抛出异常 

