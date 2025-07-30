# 类

<h2 id="class-TextLayout">class TextLayout</h2>

文本布局
> 设备相关资源

- 代码

```cj
public open class TextLayout <: TextFormat
```
<h3 id="func-determineMinWidth">func determineMinWidth()</h3>

获取布局可以设置的最小宽度
- 返回

|描述|
|---|
|最小宽度|
- 代码

```cj
public func determineMinWidth(): Option < Float32 >
```
<h3 id="func-getClusterMetrics">func getClusterMetrics()</h3>

获取每个字符的测量数据
- 返回

|描述|
|---|
|字符测量数据|
- 代码

```cj
public func getClusterMetrics(): Option < Array < ClusterMetrics >>
```
<h3 id="func-getFontFamilyNameUInt32">func getFontFamilyName(UInt32)</h3>

获取字体族名
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|字体族名|
- 代码

```cj
public func getFontFamilyName(currentPosition: UInt32): Option < RangeName >
```
<h3 id="func-getFontSizeUInt32">func getFontSize(UInt32)</h3>

获取字号
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|字号|
- 代码

```cj
public func getFontSize(currentPosition: UInt32): Option < RangeTextSize >
```
<h3 id="func-getFontStretchUInt32">func getFontStretch(UInt32)</h3>

获取字体延展
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|字体延展|
- 代码

```cj
public func getFontStretch(currentPosition: UInt32): Option < RangeFontStretch >
```
<h3 id="func-getFontStyleUInt32">func getFontStyle(UInt32)</h3>

获取字体风格
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|字体风格|
- 代码

```cj
public func getFontStyle(currentPosition: UInt32): Option < RangeFontStyle >
```
<h3 id="func-getFontWeightUInt32">func getFontWeight(UInt32)</h3>

获取字体权重
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|字体权重|
- 代码

```cj
public func getFontWeight(currentPosition: UInt32): Option < RangeFontWeight >
```
<h3 id="func-getInlineObjectUInt32">func getInlineObject(UInt32)</h3>

获取行内对象
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|行内对象|
- 代码

```cj
public func getInlineObject(currentPosition: UInt32): Option < RangeInlineObj >
```
<h3 id="func-getLineMetrics">func getLineMetrics()</h3>

获取每一行的测量数据
- 返回

|描述|
|---|
|行测量数据|
- 代码

```cj
public func getLineMetrics(): Option < Array < LineMetrics >>
```
<h3 id="func-getLocaleNameUInt32">func getLocaleName(UInt32)</h3>

获取区域名
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|区域名|
- 代码

```cj
public func getLocaleName(currentPosition: UInt32): Option < RangeName >
```
<h3 id="func-getMaxHeight">func getMaxHeight()</h3>

获取最大高度
- 返回

|描述|
|---|
|最大高度|
- 代码

```cj
public func getMaxHeight(): Float32
```
<h3 id="func-getMaxWidth">func getMaxWidth()</h3>

获取最大宽度
- 返回

|描述|
|---|
|最大宽度|
- 代码

```cj
public func getMaxWidth(): Float32
```
<h3 id="func-getMetrics">func getMetrics()</h3>

获取测量数据
- 返回

|描述|
|---|
|文本测量数据|
- 代码

```cj
public func getMetrics(): Option < TextMetrics >
```
<h3 id="func-getOverhangMetrics">func getOverhangMetrics()</h3>

获取布局及其包含的所有对象的悬垂获取布局及其包含的所有对象的悬垂（以设备独立像素，DIPs 为单位），包括文本字形和内联对象。
> 悬垂 (Overhangs)：指的是对象超出其指定边界框的部分。在文本渲染中，某些字符可能会有部分区域延伸到它们的主要边界之外。

- 返回

|描述|
|---|
|悬垂|
- 代码

```cj
public func getOverhangMetrics(): Option < OverhangMetrics >
```
<h3 id="func-getStrikethroughUInt32">func getStrikethrough(UInt32)</h3>

获取删除线
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|删除线|
- 代码

```cj
public func getStrikethrough(currentPosition: UInt32): Option < TextRange >
```
<h3 id="func-getUnderlineUInt32">func getUnderline(UInt32)</h3>

获取下划线
- 参数

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|
- 返回

|描述|
|---|
|下划线|
- 代码

```cj
public func getUnderline(currentPosition: UInt32): Option < TextRange >
```
<h3 id="func-hitTestPointFloat32Float32">func hitTestPoint(Float32,Float32)</h3>

测试坐标应用程序调用此函数传入相对于布局框左上角位置的特定像素位置，并获取发生命中测试的文本字符串的对应命中测试指标的信息
- 参数

|名称|类型|描述|
|---|---|---|
|pointX|Float32|x轴位置|
|pointY|Float32|y轴位置|
- 返回

|描述|
|---|
|测试结果|
- 代码

```cj
public func hitTestPoint(pointX: Float32, pointY: Float32): Option < HitTestMetricsPosPck >
```
<h3 id="func-hitTestTextPositionUInt32Bool">func hitTestTextPosition(UInt32,Bool)</h3>

测试文本位置应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）
- 参数

|名称|类型|描述|
|---|---|---|
|textPosition|UInt32|文本位置|
|isTrailingHit|Bool|尾|
- 返回

|描述|
|---|
|测试结果|
- 代码

```cj
public func hitTestTextPosition(textPosition: UInt32, isTrailingHit: Bool): Option < HitTestMetricsTxtPck >
```
<h3 id="func-hitTestTextRangeUInt32UInt32Float32Float32">func hitTestTextRange(UInt32,UInt32,Float32,Float32)</h3>

测试文本范围应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）
- 参数

|名称|类型|描述|
|---|---|---|
|textPosition|UInt32|文本位置|
|textLength|UInt32|文本长度|
|originX|Float32|x轴偏移量|
|originY|Float32|x轴偏移量|
- 返回

|描述|
|---|
|测试结果|
- 代码

```cj
public func hitTestTextRange(textPosition: UInt32, textLength: UInt32, originX: Float32, originY: Float32): Option < Array < HitTestMetrics >>
```
<h3 id="func-init">func init()</h3>


- 代码

```cj
public init()
```
<h3 id="func-setFontFamilyNameStringTextRange">func setFontFamilyName(String,TextRange)</h3>

设置字体族名
- 参数

|名称|类型|描述|
|---|---|---|
|fontFamilyName|String|字体族名|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setFontFamilyName(fontFamilyName: String, textRange: TextRange): Bool
```
<h3 id="func-setFontSizeFloat32TextRange">func setFontSize(Float32,TextRange)</h3>

设置字号
- 参数

|名称|类型|描述|
|---|---|---|
|fontSize|Float32|字号|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setFontSize(fontSize: Float32, textRange: TextRange): Bool
```
<h3 id="func-setFontStretchFontStretchTextRange">func setFontStretch(FontStretch,TextRange)</h3>

设置字体延展
- 参数

|名称|类型|描述|
|---|---|---|
|fontStretch|FontStretch|字体延展|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setFontStretch(fontStretch: FontStretch, textRange: TextRange): Bool
```
<h3 id="func-setFontStyleFontStyleTextRange">func setFontStyle(FontStyle,TextRange)</h3>

设置字体风格
- 参数

|名称|类型|描述|
|---|---|---|
|fontStyle|FontStyle|字体风格|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setFontStyle(fontStyle: FontStyle, textRange: TextRange): Bool
```
<h3 id="func-setFontWeightFontWeightTextRange">func setFontWeight(FontWeight,TextRange)</h3>

设置字体权重
- 参数

|名称|类型|描述|
|---|---|---|
|fontWeight|FontWeight|字体权重|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setFontWeight(fontWeight: FontWeight, textRange: TextRange): Bool
```
<h3 id="func-setInlineObjectTextInlineObjUInt32UInt32">func setInlineObject(TextInlineObj,UInt32,UInt32)</h3>

设置行内对象
- 参数

|名称|类型|描述|
|---|---|---|
|object|TextInlineObj|行内对象|
|startPosition|UInt32||
|length|UInt32||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setInlineObject(object: TextInlineObj, startPosition: UInt32, length: UInt32): Bool
```
<h3 id="func-setInlineObjectTextInlineObjTextRange">func setInlineObject(TextInlineObj,TextRange)</h3>

设置行内对象
- 参数

|名称|类型|描述|
|---|---|---|
|object|TextInlineObj|行内对象|
|textRange|TextRange||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setInlineObject(object: TextInlineObj, textRange: TextRange): Bool
```
<h3 id="func-setLocaleNameStringTextRange">func setLocaleName(String,TextRange)</h3>

设置区域名
- 参数

|名称|类型|描述|
|---|---|---|
|localeName|String|区域名|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setLocaleName(localeName: String, textRange: TextRange): Bool
```
<h3 id="func-setMaxHeightFloat32">func setMaxHeight(Float32)</h3>

设置最大高度
- 参数

|名称|类型|描述|
|---|---|---|
|maxHeight|Float32||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setMaxHeight(maxHeight: Float32): Bool
```
<h3 id="func-setMaxWidthFloat32">func setMaxWidth(Float32)</h3>

设置最大宽度
- 参数

|名称|类型|描述|
|---|---|---|
|maxWidth|Float32|最大宽度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setMaxWidth(maxWidth: Float32): Bool
```
<h3 id="func-setStrikethroughBoolTextRange">func setStrikethrough(Bool,TextRange)</h3>

设置删除线
- 参数

|名称|类型|描述|
|---|---|---|
|hasStrikethrough|Bool|是否启用|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setStrikethrough(hasStrikethrough: Bool, textRange: TextRange): Bool
```
<h3 id="func-setStrikethroughBoolUInt32UInt32">func setStrikethrough(Bool,UInt32,UInt32)</h3>

设置删除线
- 参数

|名称|类型|描述|
|---|---|---|
|hasStrikethrough|Bool|是否启用|
|startPosition|UInt32|开始位置|
|length|UInt32|长度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setStrikethrough(hasStrikethrough: Bool, startPosition: UInt32, length: UInt32): Bool
```
<h3 id="func-setUnderlineBoolTextRange">func setUnderline(Bool,TextRange)</h3>

设置下划线
- 参数

|名称|类型|描述|
|---|---|---|
|hasUnderline|Bool|是否启用|
|textRange|TextRange|文本范围|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setUnderline(hasUnderline: Bool, textRange: TextRange): Bool
```
<h3 id="func-setUnderlineBoolUInt32UInt32">func setUnderline(Bool,UInt32,UInt32)</h3>

设置下划线
- 参数

|名称|类型|描述|
|---|---|---|
|hasUnderline|Bool|是否启用|
|startPosition|UInt32|开始位置|
|length|UInt32|长度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setUnderline(hasUnderline: Bool, startPosition: UInt32, length: UInt32): Bool
```
