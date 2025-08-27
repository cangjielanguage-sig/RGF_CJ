# 类

<h2 id="class-textformat">class TextFormat</h2>

```cj
public open class TextFormat <: SfcSubObjBase
```
文本格式
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

<h3 id="func-getflowdirection">func getFlowDirection()</h3>

```cj
public func getFlowDirection(): FlowDirection
```
获取文字流方向

返回: 

- 文字流方向

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getfontfamilyname">func getFontFamilyName()</h3>

```cj
public func getFontFamilyName(): String
```
获取字体族名

返回: 

- 文字流方向

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getfontsize">func getFontSize()</h3>

```cj
public func getFontSize(): Float32
```
获取字体尺寸(DPI单位)

返回: 

- 字体尺寸

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getfontstretch">func getFontStretch()</h3>

```cj
public func getFontStretch(): FontStretch
```
获取字体延展

返回: 

- 字体延展

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getfontstyle">func getFontStyle()</h3>

```cj
public func getFontStyle(): FontStyle
```
获取字体风格

返回: 

- 字体风格

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getfontweight">func getFontWeight()</h3>

```cj
public func getFontWeight(): FontWeight
```
获取字体权重

返回: 

- 字体权重

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getincrementaltabstop">func getIncrementalTabStop()</h3>

```cj
public func getIncrementalTabStop(): Float32
```
获取增量制表位值

返回: 

- 增量制表位值

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getlinespacing">func getLineSpacing()</h3>

```cj
public func getLineSpacing(): Option < LineSpacing >
```
获取行间距

返回: 

- 行间距

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getlocalename">func getLocaleName()</h3>

```cj
public func getLocaleName(): String
```
获取区域设置名

返回: 

- 区域设置名

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getparagraphalignment">func getParagraphAlignment()</h3>

```cj
public func getParagraphAlignment(): ParagraphAlignment
```
获取当前段落对齐选项

返回: 

- 段落对齐选项

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getreadingdirection">func getReadingDirection()</h3>

```cj
public func getReadingDirection(): ReadingDirection
```
获取阅读方向

返回: 

- 阅读方向

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-gettextalignment">func getTextAlignment()</h3>

```cj
public func getTextAlignment(): TextAlignment
```
获取文本对齐

返回: 

- 文本对齐

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-gettrimming">func getTrimming()</h3>

```cj
public func getTrimming(): Option < TrimmingPck >
```
获取行裁剪

返回: 

- 行裁剪

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getwordwrapping">func getWordWrapping()</h3>

```cj
public func getWordWrapping(): WordWrapping
```
获取换行选项

返回: 

- 换行选项

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空文本格式实例

<h3 id="func-setflowdirectionflowdirection">func setFlowDirection(FlowDirection)</h3>

```cj
public func setFlowDirection(flowDirection: FlowDirection): Bool
```
设置文字流方向

参数: 

|名称|类型|描述|
|---|---|---|
|flowDirection|FlowDirection|文字流方向|

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setincrementaltabstopfloat32">func setIncrementalTabStop(Float32)</h3>

```cj
public func setIncrementalTabStop(incrementalTabStop: Float32): Bool
```
设置增量制表位值

参数: 

|名称|类型|描述|
|---|---|---|
|incrementalTabStop|Float32||

返回: 

- 增量制表位值

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setlinespacinglinespacingmethodfloat32float32">func setLineSpacing(LineSpacingMethod,Float32,Float32)</h3>

```cj
public func setLineSpacing(lineSpacingMethod: LineSpacingMethod, lineSpacing: Float32, baseline: Float32): Bool
```
设置行间距

参数: 

|名称|类型|描述|
|---|---|---|
|lineSpacingMethod|LineSpacingMethod|行高确定模型|
|lineSpacing|Float32|基线间距|
|baseline|Float32|线条顶部至基线的距离|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setlinespacinglinespacing">func setLineSpacing(LineSpacing)</h3>

```cj
public func setLineSpacing(lineSpacin: LineSpacing): Bool
```
设置行间距

参数: 

|名称|类型|描述|
|---|---|---|
|lineSpacin|LineSpacing|行间距|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setparagraphalignmentparagraphalignment">func setParagraphAlignment(ParagraphAlignment)</h3>

```cj
public func setParagraphAlignment(paragraphAlignment: ParagraphAlignment): Bool
```
设置当前段落对齐选项

参数: 

|名称|类型|描述|
|---|---|---|
|paragraphAlignment|ParagraphAlignment|段落对齐选项|

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setreadingdirectionreadingdirection">func setReadingDirection(ReadingDirection)</h3>

```cj
public func setReadingDirection(readingDirection: ReadingDirection): Bool
```
设置阅读方向

参数: 

|名称|类型|描述|
|---|---|---|
|readingDirection|ReadingDirection|阅读方向|

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-settextalignmenttextalignment">func setTextAlignment(TextAlignment)</h3>

```cj
public func setTextAlignment(textAlignment: TextAlignment): Bool
```
设置文本对齐

参数: 

|名称|类型|描述|
|---|---|---|
|textAlignment|TextAlignment|文本对齐|

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-settrimmingtrimmingoptiontextinlineobj">func setTrimming(Trimming,Option<TextInlineObj>)</h3>

```cj
public func setTrimming(trimmingOptions: Trimming, trimmingSign: Option < TextInlineObj >): Bool
```
设置行裁剪
为溢出布局宽度的文本设置剪裁选项

参数: 

|名称|类型|描述|
|---|---|---|
|trimmingOptions|Trimming|裁剪选项|
|trimmingSign|Option<TextInlineObj>||

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-settrimmingtrimmingpck">func setTrimming(TrimmingPck)</h3>

```cj
public func setTrimming(trimming: TrimmingPck): Bool
```
设置行裁剪
为溢出布局宽度的文本设置剪裁选项

参数: 

|名称|类型|描述|
|---|---|---|
|trimming|TrimmingPck|行裁剪|

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-setwordwrappingwordwrapping">func setWordWrapping(WordWrapping)</h3>

```cj
public func setWordWrapping(wordWrapping: WordWrapping): Bool
```
设置换行选项

参数: 

|名称|类型|描述|
|---|---|---|
|wordWrapping|WordWrapping|换行选项|

异常: 

- 若请求时底层对象未创建，则抛出异常 

