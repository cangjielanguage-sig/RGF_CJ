# 类
## class TextLayout
```cj
public open class TextLayout <: TextFormat
```
文本布局

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func determineMinWidth\(\)
```cj
public func determineMinWidth(): Option < Float32 >
```
获取布局可以设置的最小宽度

返回: 

- 最小宽度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getClusterMetrics\(\)
```cj
public func getClusterMetrics(): Option < Array < ClusterMetrics >>
```
获取每个字符的测量数据

返回: 

- 字符测量数据

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getFontFamilyName\(UInt32\)
```cj
public func getFontFamilyName(currentPosition: UInt32): Option < RangeName >
```
获取字体族名

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 字体族名

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getFontSize\(UInt32\)
```cj
public func getFontSize(currentPosition: UInt32): Option < RangeTextSize >
```
获取字号

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 字号

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getFontStretch\(UInt32\)
```cj
public func getFontStretch(currentPosition: UInt32): Option < RangeFontStretch >
```
获取字体延展

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 字体延展

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getFontStyle\(UInt32\)
```cj
public func getFontStyle(currentPosition: UInt32): Option < RangeFontStyle >
```
获取字体风格

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 字体风格

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getFontWeight\(UInt32\)
```cj
public func getFontWeight(currentPosition: UInt32): Option < RangeFontWeight >
```
获取字体权重

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 字体权重

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getInlineObject\(UInt32\)
```cj
public func getInlineObject(currentPosition: UInt32): Option < RangeInlineObj >
```
获取行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 行内对象

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getLineMetrics\(\)
```cj
public func getLineMetrics(): Option < Array < LineMetrics >>
```
获取每一行的测量数据

返回: 

- 行测量数据

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getLocaleName\(UInt32\)
```cj
public func getLocaleName(currentPosition: UInt32): Option < RangeName >
```
获取区域名

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 区域名

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getMaxHeight\(\)
```cj
public func getMaxHeight(): Float32
```
获取最大高度

返回: 

- 最大高度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getMaxWidth\(\)
```cj
public func getMaxWidth(): Float32
```
获取最大宽度

返回: 

- 最大宽度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getMetrics\(\)
```cj
public func getMetrics(): Option < TextMetrics >
```
获取测量数据

返回: 

- 文本测量数据

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getOverhangMetrics\(\)
```cj
public func getOverhangMetrics(): Option < OverhangMetrics >
```
获取布局及其包含的所有对象的悬垂
获取布局及其包含的所有对象的悬垂（以设备独立像素，DIPs 为单位），包括文本字形和内联对象。

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>悬垂 (Overhangs)：指的是对象超出其指定边界框的部分。在文本渲染中，某些字符可能会有部分区域延伸到它们的主要边界之外。</p>

返回: 

- 悬垂

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getStrikethrough\(UInt32\)
```cj
public func getStrikethrough(currentPosition: UInt32): Option < TextRange >
```
获取删除线

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 删除线

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getUnderline\(UInt32\)
```cj
public func getUnderline(currentPosition: UInt32): Option < TextRange >
```
获取下划线

参数: 

|名称|类型|描述|
|---|---|---|
|currentPosition|UInt32|当前位置|

返回: 

- 下划线

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func hitTestPoint\(Float32,Float32\)
```cj
public func hitTestPoint(pointX: Float32, pointY: Float32): Option < HitTestMetricsPosPck >
```
测试坐标
应用程序调用此函数传入相对于布局框左上角位置的特定像素位置，并获取发生命中测试的文本字符串的对应命中测试指标的信息

参数: 

|名称|类型|描述|
|---|---|---|
|pointX|Float32|x轴位置|
|pointY|Float32|y轴位置|

返回: 

- 测试结果

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func hitTestTextPosition\(UInt32,Bool\)
```cj
public func hitTestTextPosition(textPosition: UInt32, isTrailingHit: Bool): Option < HitTestMetricsTxtPck >
```
测试文本位置
应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）

参数: 

|名称|类型|描述|
|---|---|---|
|textPosition|UInt32|文本位置|
|isTrailingHit|Bool|尾|

返回: 

- 测试结果

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func hitTestTextRange\(UInt32,UInt32,Float32,Float32\)
```cj
public func hitTestTextRange(textPosition: UInt32, textLength: UInt32, originX: Float32, originY: Float32): Option < Array < HitTestMetrics >>
```
测试文本范围
应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）

参数: 

|名称|类型|描述|
|---|---|---|
|textPosition|UInt32|文本位置|
|textLength|UInt32|文本长度|
|originX|Float32|x轴偏移量|
|originY|Float32|x轴偏移量|

返回: 

- 测试结果

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func init\(\)
```cj
public init()
```


### func setFontFamilyName\(String,TextRange\)
```cj
public func setFontFamilyName(fontFamilyName: String, textRange: TextRange): Bool
```
设置字体族名

参数: 

|名称|类型|描述|
|---|---|---|
|fontFamilyName|String|字体族名|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setFontSize\(Float32,TextRange\)
```cj
public func setFontSize(fontSize: Float32, textRange: TextRange): Bool
```
设置字号

参数: 

|名称|类型|描述|
|---|---|---|
|fontSize|Float32|字号|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setFontStretch\(FontStretch,TextRange\)
```cj
public func setFontStretch(fontStretch: FontStretch, textRange: TextRange): Bool
```
设置字体延展

参数: 

|名称|类型|描述|
|---|---|---|
|fontStretch|FontStretch|字体延展|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setFontStyle\(FontStyle,TextRange\)
```cj
public func setFontStyle(fontStyle: FontStyle, textRange: TextRange): Bool
```
设置字体风格

参数: 

|名称|类型|描述|
|---|---|---|
|fontStyle|FontStyle|字体风格|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setFontWeight\(FontWeight,TextRange\)
```cj
public func setFontWeight(fontWeight: FontWeight, textRange: TextRange): Bool
```
设置字体权重

参数: 

|名称|类型|描述|
|---|---|---|
|fontWeight|FontWeight|字体权重|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setInlineObject\(TextInlineObj,UInt32,UInt32\)
```cj
public func setInlineObject(object: TextInlineObj, startPosition: UInt32, length: UInt32): Bool
```
设置行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|object|TextInlineObj|行内对象|
|startPosition|UInt32||
|length|UInt32||

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setInlineObject\(TextInlineObj,TextRange\)
```cj
public func setInlineObject(object: TextInlineObj, textRange: TextRange): Bool
```
设置行内对象

参数: 

|名称|类型|描述|
|---|---|---|
|object|TextInlineObj|行内对象|
|textRange|TextRange||

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setLocaleName\(String,TextRange\)
```cj
public func setLocaleName(localeName: String, textRange: TextRange): Bool
```
设置区域名

参数: 

|名称|类型|描述|
|---|---|---|
|localeName|String|区域名|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setMaxHeight\(Float32\)
```cj
public func setMaxHeight(maxHeight: Float32): Bool
```
设置最大高度

参数: 

|名称|类型|描述|
|---|---|---|
|maxHeight|Float32||

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setMaxWidth\(Float32\)
```cj
public func setMaxWidth(maxWidth: Float32): Bool
```
设置最大宽度

参数: 

|名称|类型|描述|
|---|---|---|
|maxWidth|Float32|最大宽度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setStrikethrough\(Bool,TextRange\)
```cj
public func setStrikethrough(hasStrikethrough: Bool, textRange: TextRange): Bool
```
设置删除线

参数: 

|名称|类型|描述|
|---|---|---|
|hasStrikethrough|Bool|是否启用|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setStrikethrough\(Bool,UInt32,UInt32\)
```cj
public func setStrikethrough(hasStrikethrough: Bool, startPosition: UInt32, length: UInt32): Bool
```
设置删除线

参数: 

|名称|类型|描述|
|---|---|---|
|hasStrikethrough|Bool|是否启用|
|startPosition|UInt32|开始位置|
|length|UInt32|长度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setUnderline\(Bool,TextRange\)
```cj
public func setUnderline(hasUnderline: Bool, textRange: TextRange): Bool
```
设置下划线

参数: 

|名称|类型|描述|
|---|---|---|
|hasUnderline|Bool|是否启用|
|textRange|TextRange|文本范围|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setUnderline\(Bool,UInt32,UInt32\)
```cj
public func setUnderline(hasUnderline: Bool, startPosition: UInt32, length: UInt32): Bool
```
设置下划线

参数: 

|名称|类型|描述|
|---|---|---|
|hasUnderline|Bool|是否启用|
|startPosition|UInt32|开始位置|
|length|UInt32|长度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### prop content: String
```cj
public prop content: String
```
获取被布局的文本内容

### prop lins: Int64
```cj
public prop lins: Int64
```
获取被布局文本内容的行数

