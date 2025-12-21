# 接口
## interface IDraw
```cj
public interface IDraw
```
绘制方法接口

### func beginDraw\(\)
```cj
func beginDraw(): Bool
```
开始绘制

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行</p>

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func clearClip\(\)
```cj
func clearClip(): Bool
```
清理裁剪区域

返回: 

- 是否需要清理并清理成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func clear\(Float32,Float32,Float32,Float32\)
```cj
func clear(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
清除画布

参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0 红|
|g|Float32|0.0~1.0 绿|
|b|Float32|0.0~1.0 蓝|
|a|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func clear\(Color\)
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

- 若请求时底层对象未创建，则抛出异常 

### func clip\(IRect<T>,\(\)\->Unit\)
```cj
func clip < T >(rect: IRect < T >, callback:() -> Unit): Bool
```
裁剪区域内操作

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>本方法内包含 setClip() 和 clearClip() 方法，直接在内部进行裁剪区域操作即可</p>

参数: 

|名称|类型|描述|
|---|---|---|
|rect|IRect<T>|裁剪区域|
|callback|()->Unit|回调函数|

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(FRect,Bitmap,FRect,Float32\)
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
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(Rect,Bitmap,Rect,Float32\)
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
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(Float32,Float32,Float32,Float32,Bitmap,Float32,Float32,Float32,Float32,Float32\)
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
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(FRect,Bitmap,Float32\)
```cj
func drawBitmap(rectDestSrc: FRect, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(Rect,Bitmap,Float32\)
```cj
func drawBitmap(rectDestSrc: Rect, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawBitmap\(Float32,Float32,Float32,Float32,Bitmap,Float32\)
```cj
func drawBitmap(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, heightDestSrc: Float32, bitmap: Bitmap, alpha!: Float32): Bool
```
绘制位图

参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|heightDestSrc|Float32||
|bitmap|Bitmap|位图|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawClip\(IRect<T>,\(\)\->Unit\)
```cj
func drawClip < T >(rect: IRect < T >, callback:() -> Unit): Bool
```
裁剪区域内进行绘制操作

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>本方法内包含 setClip() 和 clearClip() 方法，直接在内部进行裁剪区域操作即可</p>

参数: 

|名称|类型|描述|
|---|---|---|
|rect|IRect<T>|裁剪区域|
|callback|()->Unit|回调函数|

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipseRadius\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipseRadius\(FPoint,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipseRadius\(Point,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipse\(FRect,Brush,Option<StrokeStyle>\)
```cj
func drawEllipse(rect: FRect, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipse\(Rect,Brush,Option<StrokeStyle>\)
```cj
func drawEllipse(rect: Rect, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawEllipse\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawLine\(Point,Point,Brush,Option<StrokeStyle>\)
```cj
func drawLine(pos1: Point, pos2: Point, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|pos1|Point|坐标1|
|pos2|Point|坐标2|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawLine\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawLine(x1: Float32, y1: Float32, x2: Float32, y2: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|x1|Float32|坐标x|
|y1|Float32|坐标y|
|x2|Float32|坐标x|
|y2|Float32|坐标y|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawLine\(FPoint,FPoint,Brush,Option<StrokeStyle>\)
```cj
func drawLine(pos1: FPoint, pos2: FPoint, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制直线

参数: 

|名称|类型|描述|
|---|---|---|
|pos1|FPoint|浮点坐标1|
|pos2|FPoint|浮点坐标2|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawPath\(Path,Brush,Option<StrokeStyle>\)
```cj
func drawPath(path: Path, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制路径

参数: 

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRectangle\(FRect,Brush,Option<StrokeStyle>\)
```cj
func drawRectangle(rect: FRect, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRectangle\(Rect,Brush,Option<StrokeStyle>\)
```cj
func drawRectangle(rect: Rect, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRectangle\(Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制矩形

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRoundedRectangle\(FRect,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRoundedRectangle\(Rect,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
```
绘制圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush,Option<StrokeStyle>\)
```cj
func drawRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush, strokeStyle!: Option < StrokeStyle >): Bool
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
|brush|Brush|画刷|
|strokeStyle|Option<StrokeStyle>|样式|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawTexts\(TextCore,Brush,TextLayout,Float32,Float32\)
```cj
func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, originX!: Float32, originY!: Float32): Bool
```
绘制文本

参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore|文本核心|
|brush|Brush|画刷|
|dwTxtLy|TextLayout|文本布局|
|originX|Float32|横向偏移|
|originY|Float32|纵向偏移|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawTexts\(TextCore,Brush,TextLayout,FPoint\)
```cj
func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, origin: FPoint): Bool
```
绘制文本

参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore|文本核心|
|brush|Brush|画刷|
|dwTxtLy|TextLayout|文本布局|
|origin|FPoint|横纵浮点偏移量|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func drawTexts\(TextCore,Brush,TextLayout,Point\)
```cj
func drawTexts(pTcore: TextCore, brush: Brush, dwTxtLy: TextLayout, origin: Point): Bool
```
绘制文本

参数: 

|名称|类型|描述|
|---|---|---|
|pTcore|TextCore|文本核心|
|brush|Brush|画刷|
|dwTxtLy|TextLayout|文本布局|
|origin|Point|横纵偏移量|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func draw\(\(\)\->Unit\)
```cj
func draw(callback:() -> Unit): Bool
```
绘制内容

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>本方法内包含 beginDraw() 和 endDraw() 方法，直接在内部进行绘制操作即可</p>

参数: 

|名称|类型|描述|
|---|---|---|
|callback|()->Unit|回调函数|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func endDraw\(\)
```cj
func endDraw(): Bool
```
结束绘制

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行</p>

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipseRadius\(Float32,Float32,Float32,Float32,Brush\)
```cj
func fillEllipseRadius(x: Float32, y: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipseRadius\(FPoint,Float32,Float32,Brush\)
```cj
func fillEllipseRadius(point: FPoint, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|FPoint|浮点坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipseRadius\(Point,Float32,Float32,Brush\)
```cj
func fillEllipseRadius(point: Point, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|坐标点|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipse\(FRect,Brush\)
```cj
func fillEllipse(rect: FRect, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipse\(Rect,Brush\)
```cj
func fillEllipse(rect: Rect, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillEllipse\(Float32,Float32,Float32,Float32,Brush\)
```cj
func fillEllipse(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```
填充椭圆

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(FRect,Image,Brush,FRect\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(Rect,Image,Brush,Rect\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(Float32,Float32,Float32,Float32,Image,Brush,Float32,Float32,Float32,Float32\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(FRect,Image,Brush\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(Rect,Image,Brush\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillOpacityMask\(Float32,Float32,Float32,Float32,Image,Brush\)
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

- 若请求时底层对象未创建，则抛出异常 

### func fillPath\(Path,Brush\)
```cj
func fillPath(path: Path, brush: Brush): Bool
```
填充路径

参数: 

|名称|类型|描述|
|---|---|---|
|path|Path|路径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRadialGradient\(FRect,Color,Color\)
```cj
func fillRadialGradient(rect: FRect, center: Color, side: Color): Bool
```
填充径向渐变效果

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|center|Color|中心色彩画刷|
|side|Color|外侧色彩画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRadialGradient\(Rect,Color,Color\)
```cj
func fillRadialGradient(rect: Rect, center: Color, side: Color): Bool
```
填充径向渐变效果

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|center|Color|中心色彩画刷|
|side|Color|外侧色彩画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRadialGradient\(Float32,Float32,Float32,Float32,Color,Color\)
```cj
func fillRadialGradient(x: Float32, y: Float32, width: Float32, height: Float32, center: Color, side: Color): Bool
```
填充径向渐变效果

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|center|Color|中心色彩画刷|
|side|Color|外侧色彩画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRectangle\(FRect,Brush\)
```cj
func fillRectangle(rect: FRect, brush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRectangle\(Rect,Brush\)
```cj
func fillRectangle(rect: Rect, brush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRectangle\(Float32,Float32,Float32,Float32,Brush\)
```cj
func fillRectangle(x: Float32, y: Float32, width: Float32, height: Float32, brush: Brush): Bool
```
填充矩形

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRoundedRectangle\(FRect,Float32,Float32,Brush\)
```cj
func fillRoundedRectangle(rect: FRect, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```
填充圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRoundedRectangle\(Rect,Float32,Float32,Brush\)
```cj
func fillRoundedRectangle(rect: Rect, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
```
填充圆角矩形

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|xRadius|Float32|横向半径|
|yRadius|Float32|纵向半径|
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func fillRoundedRectangle\(Float32,Float32,Float32,Float32,Float32,Float32,Brush\)
```cj
func fillRoundedRectangle(x: Float32, y: Float32, width: Float32, height: Float32, xRadius: Float32, yRadius: Float32, brush: Brush): Bool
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
|brush|Brush|画刷|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getAntialias\(\)
```cj
func getAntialias(): Antialias
```
获取抗锯齿

返回: 

- 抗锯齿模式

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getTransform\(Matrix\)
```cj
func getTransform(transform: Matrix): Unit
```
获取矩阵

参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵引用|

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func haveClip\(\)
```cj
func haveClip(): Bool
```
是否存在裁剪区域

返回: 

- 是否存在裁剪区域

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(FRect,Layer,FRect,Float32\)
```cj
func pushLayer(destRect: FRect, layer: Layer, srcRect: FRect, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|layer|Layer|图层|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(Rect,Layer,Rect,Float32\)
```cj
func pushLayer(destRect: Rect, layer: Layer, srcRect: Rect, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|layer|Layer|图层|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(Float32,Float32,Float32,Float32,Layer,Float32,Float32,Float32,Float32,Float32\)
```cj
func pushLayer(destX: Float32, destY: Float32, destWidth: Float32, destHeight: Float32, layer: Layer, srcX: Float32, srcY: Float32, srcWidth: Float32, srcHeight: Float32, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|destX|Float32|目标左边|
|destY|Float32|目标顶边|
|destWidth|Float32|目标宽度|
|destHeight|Float32|目标高度|
|layer|Layer|图层|
|srcX|Float32|源左边|
|srcY|Float32|源顶边|
|srcWidth|Float32|源宽度|
|srcHeight|Float32|源高度|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(FRect,Layer,Float32\)
```cj
func pushLayer(rectDestSrc: FRect, layer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|FRect|目标源浮点矩形|
|layer|Layer|图层|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(Rect,Layer,Float32\)
```cj
func pushLayer(rectDestSrc: Rect, layer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|rectDestSrc|Rect|目标源矩形|
|layer|Layer|图层|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func pushLayer\(Float32,Float32,Float32,Float32,Layer,Float32\)
```cj
func pushLayer(xDestSrc: Float32, yDestSrc: Float32, widthDestSrc: Float32, HeightDestSrc: Float32, layer: Layer, alpha!: Float32): Bool
```
绘制图层

参数: 

|名称|类型|描述|
|---|---|---|
|xDestSrc|Float32|目标源左边|
|yDestSrc|Float32|目标源顶边|
|widthDestSrc|Float32|目标源宽度|
|HeightDestSrc|Float32|目标源高度|
|layer|Layer|图层|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setAntialias\(Antialias\)
```cj
func setAntialias(antialias: Antialias): Unit
```
设置抗锯齿

参数: 

|名称|类型|描述|
|---|---|---|
|antialias|Antialias|抗锯齿模式|

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setClip\(Float32,Float32,Float32,Float32\)
```cj
func setClip(x: Float32, y: Float32, width: Float32, height: Float32): Bool
```
设置裁剪区域

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|

返回: 

- 是否完成设置

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setClip\(FRect\)
```cj
func setClip(rect: FRect): Bool
```
设置裁剪区域

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点裁剪区域|

返回: 

- 是否完成设置

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setClip\(Rect\)
```cj
func setClip(rect: Rect): Bool
```
设置裁剪区域

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|裁剪区域|

返回: 

- 是否完成设置

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setTransform\(Matrix\)
```cj
func setTransform(transform: Matrix): Unit
```
设置矩阵

参数: 

|名称|类型|描述|
|---|---|---|
|transform|Matrix|矩阵|

异常: 

- 若请求时底层对象未创建，则抛出异常 

### prop antialias: Antialias
```cj
mut prop antialias: Antialias
```
抗锯齿模式属性

### prop transform: Matrix
```cj
mut prop transform: Matrix
```
矩阵属性

