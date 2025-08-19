# 接口

<h2 id="interface-icreater">interface ICreater</h2>

```cj
public interface ICreater
```
设备相关资源创建者接口
<h3 id="func-createbitmapint32int32">func createBitmap(Int32,Int32)</h3>

```cj
func createBitmap(width: Int32, height: Int32): Bitmap
```
创建位图

参数: 

|名称|类型|描述|
|---|---|---|
|width|Int32|宽度|
|height|Int32|高度|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapsize">func createBitmap(Size)</h3>

```cj
func createBitmap(size: Size): Bitmap
```
创建位图

参数: 

|名称|类型|描述|
|---|---|---|
|size|Size|尺寸|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapbitmapint32int32">func createBitmap(Bitmap,Int32,Int32)</h3>

```cj
func createBitmap(ref: Bitmap, width: Int32, height: Int32): ICreater
```
创建位图

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Bitmap|对象引用|
|width|Int32|宽度|
|height|Int32|高度|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapbitmapsize">func createBitmap(Bitmap,Size)</h3>

```cj
func createBitmap(ref: Bitmap, size: Size): ICreater
```
创建位图

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Bitmap||
|size|Size|尺寸|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapbrushimage">func createBitmapBrush(Image)</h3>

```cj
func createBitmapBrush(img: Image): BitmapBrush
```
创建位图画刷

参数: 

|名称|类型|描述|
|---|---|---|
|img|Image|位图|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapbrushbitmapbrushimage">func createBitmapBrush(BitmapBrush,Image)</h3>

```cj
func createBitmapBrush(ref: BitmapBrush, img: Image): ICreater
```
创建位图画刷

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|BitmapBrush|对象引用|
|img|Image|位图|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapfromfilestring">func createBitmapFromFile(String)</h3>

```cj
func createBitmapFromFile(uri: String): Bitmap
```
创建位图(从文件)

参数: 

|名称|类型|描述|
|---|---|---|
|uri|String|路径字符串|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapfromfilebitmapstring">func createBitmapFromFile(Bitmap,String)</h3>

```cj
func createBitmapFromFile(ref: Bitmap, uri: String): ICreater
```
创建位图(从文件)

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Bitmap|对象引用|
|uri|String|路径字符串|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapfrommemorymembitmap">func createBitmapFromMemory(MemBitmap)</h3>

```cj
func createBitmapFromMemory(pMemBmp: MemBitmap): Bitmap
```
创建位图(从内存位图)

参数: 

|名称|类型|描述|
|---|---|---|
|pMemBmp|MemBitmap|内存位图|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createbitmapfrommemorybitmapmembitmap">func createBitmapFromMemory(Bitmap,MemBitmap)</h3>

```cj
func createBitmapFromMemory(ref: Bitmap, pMemBmp: MemBitmap): ICreater
```
创建位图(从内存位图)

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Bitmap|对象引用|
|pMemBmp|MemBitmap|内存位图|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlayerint32int32">func createLayer(Int32,Int32)</h3>

```cj
func createLayer(width: Int32, height: Int32): Layer
```
创建图层

参数: 

|名称|类型|描述|
|---|---|---|
|width|Int32|宽度|
|height|Int32|高度|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlayersize">func createLayer(Size)</h3>

```cj
func createLayer(size: Size): Layer
```
创建图层

参数: 

|名称|类型|描述|
|---|---|---|
|size|Size|尺寸|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlayerlayerint32int32">func createLayer(Layer,Int32,Int32)</h3>

```cj
func createLayer(ref: Layer, width: Int32, height: Int32): ICreater
```
创建图层

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Layer|对象引用|
|width|Int32|宽度|
|height|Int32|高度|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlayerlayersize">func createLayer(Layer,Size)</h3>

```cj
func createLayer(ref: Layer, size: Size): ICreater
```
创建图层

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Layer|对象引用|
|size|Size|尺寸|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlineargradientbrushcolorcolorfpointfpointarraycolorpctbool">func createLinearGradientBrush(Color,Color,FPoint,FPoint,Array<ColorPct>,Bool)</h3>

```cj
func createLinearGradientBrush(startColor: Color, endColor: Color, startPoint: FPoint, endPoint: FPoint, midPctColor!: Array < ColorPct >, useGammaCorrection!: Bool): LinearGradientBrush
```
创建线性渐变画刷

参数: 

|名称|类型|描述|
|---|---|---|
|startColor|Color|开始颜色|
|endColor|Color|结束颜色|
|startPoint|FPoint|开始点|
|endPoint|FPoint|结束点|
|midPctColor|Array<ColorPct>|中间点与颜色|
|useGammaCorrection|Bool|是否启用伽马校正|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createlineargradientbrushlineargradientbrushcolorcolorfpointfpointarraycolorpctbool">func createLinearGradientBrush(LinearGradientBrush,Color,Color,FPoint,FPoint,Array<ColorPct>,Bool)</h3>

```cj
func createLinearGradientBrush(ref: LinearGradientBrush, startColor: Color, endColor: Color, startPoint: FPoint, endPoint: FPoint, midPctColor!: Array < ColorPct >, useGammaCorrection!: Bool): ICreater
```
创建线性渐变画刷

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|LinearGradientBrush|对象引用|
|startColor|Color|开始颜色|
|endColor|Color|结束颜色|
|startPoint|FPoint|开始点|
|endPoint|FPoint|结束点|
|midPctColor|Array<ColorPct>|中间点与颜色|
|useGammaCorrection|Bool|是否启用伽马校正|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createpath">func createPath()</h3>

```cj
func createPath(): Path
```
创建路径

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createpathpath">func createPath(Path)</h3>

```cj
func createPath(ref: Path): ICreater
```
创建路径

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|Path|对象引用|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createsolidcolorbrushfloat32float32float32float32float32">func createSolidColorBrush(Float32,Float32,Float32,Float32,Float32)</h3>

```cj
func createSolidColorBrush(r: Float32, g: Float32, b: Float32, a: Float32, width: Float32): SolidColorBrush
```
创建纯色画刷

参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0红|
|g|Float32|0.0~1.0绿|
|b|Float32|0.0~1.0蓝|
|a|Float32|0.0~1.0透明度|
|width|Float32|线宽|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createsolidcolorbrushcolorfloat32">func createSolidColorBrush(Color,Float32)</h3>

```cj
func createSolidColorBrush(color: Color, width: Float32): SolidColorBrush
```
创建纯色画刷

参数: 

|名称|类型|描述|
|---|---|---|
|color|Color||
|width|Float32|线宽|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createsolidcolorbrushsolidcolorbrushfloat32float32float32float32float32">func createSolidColorBrush(SolidColorBrush,Float32,Float32,Float32,Float32,Float32)</h3>

```cj
func createSolidColorBrush(ref: SolidColorBrush, r: Float32, g: Float32, b: Float32, a: Float32, width: Float32): ICreater
```
创建纯色画刷

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|SolidColorBrush|对象引用|
|r|Float32|0.0~1.0红|
|g|Float32|0.0~1.0绿|
|b|Float32|0.0~1.0蓝|
|a|Float32|0.0~1.0透明度|
|width|Float32|线宽|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createsolidcolorbrushsolidcolorbrushcolorfloat32">func createSolidColorBrush(SolidColorBrush,Color,Float32)</h3>

```cj
func createSolidColorBrush(ref: SolidColorBrush, color: Color, width: Float32): ICreater
```
创建纯色画刷

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|SolidColorBrush|对象引用|
|color|Color||
|width|Float32|线宽|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createstrokestylecapstylecapstylecapstylelinejoinfloat32dashstylefloat32arrayfloat32">func createStrokeStyle(CapStyle,CapStyle,CapStyle,LineJoin,Float32,DashStyle,Float32,Array<Float32>)</h3>

```cj
func createStrokeStyle(startCap!: CapStyle, endCap!: CapStyle, dashCap!: CapStyle, lineJoin!: LineJoin, miterLimit!: Float32, dashStyle!: DashStyle, dashOffset!: Float32, dashes!: Array < Float32 >): StrokeStyle
```
创建线段风格

参数: 

|名称|类型|描述|
|---|---|---|
|startCap|CapStyle|开始线条帽样式|
|endCap|CapStyle|结束线条帽样式|
|dashCap|CapStyle|虚线条帽样式|
|lineJoin|LineJoin|线条联接样式|
|miterLimit|Float32|斜接长度|
|dashStyle|DashStyle|虚线样式|
|dashOffset|Float32|虚线偏移量|
|dashes|Array<Float32>|虚线段定义数组|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createstrokestylestrokestylecapstylecapstylecapstylelinejoinfloat32dashstylefloat32arrayfloat32">func createStrokeStyle(StrokeStyle,CapStyle,CapStyle,CapStyle,LineJoin,Float32,DashStyle,Float32,Array<Float32>)</h3>

```cj
func createStrokeStyle(ref: StrokeStyle, startCap!: CapStyle, endCap!: CapStyle, dashCap!: CapStyle, lineJoin!: LineJoin, miterLimit!: Float32, dashStyle!: DashStyle, dashOffset!: Float32, dashes!: Array < Float32 >): ICreater
```
创建线段风格

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|StrokeStyle|对象引用|
|startCap|CapStyle|开始线条帽样式|
|endCap|CapStyle|结束线条帽样式|
|dashCap|CapStyle|虚线条帽样式|
|lineJoin|LineJoin|线条联接样式|
|miterLimit|Float32|斜接长度|
|dashStyle|DashStyle|虚线样式|
|dashOffset|Float32|虚线偏移量|
|dashes|Array<Float32>|虚线段定义数组|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextcorefloat32float32float32renderingmode">func createTextCore(Float32,Float32,Float32,RenderingMode)</h3>

```cj
func createTextCore(gamma!: Float32, enhancedContrast!: Float32, clearTypeLevel!: Float32, renderingMode!: RenderingMode): TextCore
```
创建文本核心

参数: 

|名称|类型|描述|
|---|---|---|
|gamma|Float32|伽马值|
|enhancedContrast|Float32|增强对比度0.0~1.0|
|clearTypeLevel|Float32|清晰度级别(字体平滑)0.0~1.0|
|renderingMode|RenderingMode|渲染模式|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextcoretextcorefloat32float32float32renderingmode">func createTextCore(TextCore,Float32,Float32,Float32,RenderingMode)</h3>

```cj
func createTextCore(ref: TextCore, gamma!: Float32, enhancedContrast!: Float32, clearTypeLevel!: Float32, renderingMode!: RenderingMode): ICreater
```
创建文本核心

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextCore|对象引用|
|gamma|Float32|伽马值|
|enhancedContrast|Float32|增强对比度0.0~1.0|
|clearTypeLevel|Float32|清晰度级别(字体平滑)0.0~1.0|
|renderingMode|RenderingMode|渲染模式|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextformatfloat32stringstringfontweightfontstylefontstretch">func createTextFormat(Float32,String,String,FontWeight,FontStyle,FontStretch)</h3>

```cj
func createTextFormat(size: Float32, familyName!: String, locale!: String, weight!: FontWeight, style!: FontStyle, stretch!: FontStretch): TextFormat
```
创建文本格式

参数: 

|名称|类型|描述|
|---|---|---|
|size|Float32|尺寸|
|familyName|String|字体族|
|locale|String|区域设置名称|
|weight|FontWeight|字体粗细|
|style|FontStyle|字体样式|
|stretch|FontStretch|字体拉伸|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextformattextformatfloat32stringstringfontweightfontstylefontstretch">func createTextFormat(TextFormat,Float32,String,String,FontWeight,FontStyle,FontStretch)</h3>

```cj
func createTextFormat(ref: TextFormat, size: Float32, familyName!: String, locale!: String, weight!: FontWeight, style!: FontStyle, stretch!: FontStretch): ICreater
```
创建文本格式

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextFormat|对象引用|
|size|Float32|尺寸|
|familyName|String|字体族|
|locale|String|区域设置名称|
|weight|FontWeight|字体粗细|
|style|FontStyle|字体样式|
|stretch|FontStretch|字体拉伸|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjectfloat32float32float32float32image">func createTextInlineObject(Float32,Float32,Float32,Float32,Image)</h3>

```cj
func createTextInlineObject(x: Float32, y: Float32, width: Float32, height: Float32, img: Image): TextInlineObj
```
创建文本行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|img|Image|图像|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjectfrectimage">func createTextInlineObject(FRect,Image)</h3>

```cj
func createTextInlineObject(rect: FRect, img: Image): TextInlineObj
```
创建文本行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|img|Image|图像|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjectrectimage">func createTextInlineObject(Rect,Image)</h3>

```cj
func createTextInlineObject(rect: Rect, img: Image): TextInlineObj
```
创建文本行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|img|Image|图像|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjecttextinlineobjfloat32float32float32float32image">func createTextInlineObject(TextInlineObj,Float32,Float32,Float32,Float32,Image)</h3>

```cj
func createTextInlineObject(ref: TextInlineObj, x: Float32, y: Float32, width: Float32, height: Float32, img: Image): ICreater
```
创建文本行内对象

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextInlineObj|对象引用|
|x|Float32|左边|
|y|Float32|顶边|
|width|Float32|宽度|
|height|Float32|高度|
|img|Image|图像|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjecttextinlineobjfrectimage">func createTextInlineObject(TextInlineObj,FRect,Image)</h3>

```cj
func createTextInlineObject(ref: TextInlineObj, rect: FRect, img: Image): ICreater
```
创建文本行内对象

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextInlineObj|对象引用|
|rect|FRect|浮点矩形|
|img|Image|图像|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextinlineobjecttextinlineobjrectimage">func createTextInlineObject(TextInlineObj,Rect,Image)</h3>

```cj
func createTextInlineObject(ref: TextInlineObj, rect: Rect, img: Image): ICreater
```
创建文本行内对象

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextInlineObj|对象引用|
|rect|Rect|矩形|
|img|Image|图像|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextlayoutstringtextformatfloat32float32">func createTextLayout(String,TextFormat,Float32,Float32)</h3>

```cj
func createTextLayout(string: String, format: TextFormat, maxWidth: Float32, maxHeight: Float32): TextLayout
```
创建文本布局

参数: 

|名称|类型|描述|
|---|---|---|
|string|String|字符串内容|
|format|TextFormat|文本格式|
|maxWidth|Float32|最大宽度|
|maxHeight|Float32|最大高度|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextlayoutstringtextformatsize">func createTextLayout(String,TextFormat,Size)</h3>

```cj
func createTextLayout(string: String, format: TextFormat, maxSize: Size): TextLayout
```
创建文本布局

参数: 

|名称|类型|描述|
|---|---|---|
|string|String|字符串内容|
|format|TextFormat|文本格式|
|maxSize|Size|最大尺寸|

返回: 

- 返回对象
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextlayouttextlayoutstringtextformatfloat32float32">func createTextLayout(TextLayout,String,TextFormat,Float32,Float32)</h3>

```cj
func createTextLayout(ref: TextLayout, string: String, format: TextFormat, maxWidth: Float32, maxHeight: Float32): ICreater
```
创建文本布局

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextLayout|对象引用|
|string|String|字符串内容|
|format|TextFormat|文本格式|
|maxWidth|Float32|最大宽度|
|maxHeight|Float32|最大高度|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-createtextlayouttextlayoutstringtextformatsize">func createTextLayout(TextLayout,String,TextFormat,Size)</h3>

```cj
func createTextLayout(ref: TextLayout, string: String, format: TextFormat, maxSize: Size): ICreater
```
创建文本布局

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>引用式创建(本方式创建会自动释放原对象，修改对象指向)</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ref|TextLayout|对象引用|
|string|String|字符串内容|
|format|TextFormat|文本格式|
|maxSize|Size|最大尺寸|

异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-resetlayersizelayerint32int32bool">func resetLayerSize(Layer,Int32,Int32,Bool)</h3>

```cj
func resetLayerSize(layer: Layer, width: Int32, height: Int32, copyBitmap!: Bool): Bool
```
重置图层尺寸

参数: 

|名称|类型|描述|
|---|---|---|
|layer|Layer|图层对象|
|width|Int32|宽度|
|height|Int32|高度|
|copyBitmap|Bool|是否拷贝源位图内容|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-resetlayersizelayersizebool">func resetLayerSize(Layer,Size,Bool)</h3>

```cj
func resetLayerSize(layer: Layer, size: Size, copyBitmap!: Bool): Bool
```
重置图层尺寸

参数: 

|名称|类型|描述|
|---|---|---|
|layer|Layer|图层对象|
|size|Size|尺寸|
|copyBitmap|Bool|是否拷贝源位图内容|

返回: 

- 是否成功
异常: 

-  若请求时底层对象未创建，则抛出异常 

