# 类

<h2 id="class-textformat">class TextFormat</h2>

文本格式
> 设备相关资源

- 代码

```cj
public open class TextFormat <: SfcSubObjBase
```
<h3 id="func-getflowdirection">func getFlowDirection()</h3>

获取文字流方向
- 返回

|描述|
|---|
|文字流方向|
- 代码

```cj
public func getFlowDirection(): FlowDirection
```
<h3 id="func-getfontfamilyname">func getFontFamilyName()</h3>

获取字体族名
- 返回

|描述|
|---|
|文字流方向|
- 代码

```cj
public func getFontFamilyName(): String
```
<h3 id="func-getfontsize">func getFontSize()</h3>

获取字体尺寸(DPI单位)
- 返回

|描述|
|---|
|字体尺寸|
- 代码

```cj
public func getFontSize(): Float32
```
<h3 id="func-getfontstretch">func getFontStretch()</h3>

获取字体延展
- 返回

|描述|
|---|
|字体延展|
- 代码

```cj
public func getFontStretch(): FontStretch
```
<h3 id="func-getfontstyle">func getFontStyle()</h3>

获取字体风格
- 返回

|描述|
|---|
|字体风格|
- 代码

```cj
public func getFontStyle(): FontStyle
```
<h3 id="func-getfontweight">func getFontWeight()</h3>

获取字体权重
- 返回

|描述|
|---|
|字体权重|
- 代码

```cj
public func getFontWeight(): FontWeight
```
<h3 id="func-getincrementaltabstop">func getIncrementalTabStop()</h3>

获取增量制表位值
- 返回

|描述|
|---|
|增量制表位值|
- 代码

```cj
public func getIncrementalTabStop(): Float32
```
<h3 id="func-getlinespacing">func getLineSpacing()</h3>

获取行间距
- 返回

|描述|
|---|
|行间距|
- 代码

```cj
public func getLineSpacing(): Option < LineSpacing >
```
<h3 id="func-getlocalename">func getLocaleName()</h3>

获取区域设置名
- 返回

|描述|
|---|
|区域设置名|
- 代码

```cj
public func getLocaleName(): String
```
<h3 id="func-getparagraphalignment">func getParagraphAlignment()</h3>

获取当前段落对齐选项
- 返回

|描述|
|---|
|段落对齐选项|
- 代码

```cj
public func getParagraphAlignment(): ParagraphAlignment
```
<h3 id="func-getreadingdirection">func getReadingDirection()</h3>

获取阅读方向
- 返回

|描述|
|---|
|阅读方向|
- 代码

```cj
public func getReadingDirection(): ReadingDirection
```
<h3 id="func-gettextalignment">func getTextAlignment()</h3>

获取文本对齐
- 返回

|描述|
|---|
|文本对齐|
- 代码

```cj
public func getTextAlignment(): TextAlignment
```
<h3 id="func-gettrimming">func getTrimming()</h3>

获取行裁剪
- 返回

|描述|
|---|
|行裁剪|
- 代码

```cj
public func getTrimming(): Option < TrimmingPck >
```
<h3 id="func-getwordwrapping">func getWordWrapping()</h3>

获取换行选项
- 返回

|描述|
|---|
|换行选项|
- 代码

```cj
public func getWordWrapping(): WordWrapping
```
<h3 id="func-init">func init()</h3>

创建空文本格式实例
- 代码

```cj
public init()
```
<h3 id="func-setflowdirectionflowdirection">func setFlowDirection(FlowDirection)</h3>

设置文字流方向
- 参数

|名称|类型|描述|
|---|---|---|
|flowDirection|FlowDirection|文字流方向|
- 代码

```cj
public func setFlowDirection(flowDirection: FlowDirection): Bool
```
<h3 id="func-setincrementaltabstopfloat32">func setIncrementalTabStop(Float32)</h3>

设置增量制表位值
- 参数

|名称|类型|描述|
|---|---|---|
|incrementalTabStop|Float32||
- 返回

|描述|
|---|
|增量制表位值|
- 代码

```cj
public func setIncrementalTabStop(incrementalTabStop: Float32): Bool
```
<h3 id="func-setlinespacinglinespacingmethodfloat32float32">func setLineSpacing(LineSpacingMethod,Float32,Float32)</h3>

设置行间距
- 参数

|名称|类型|描述|
|---|---|---|
|lineSpacingMethod|LineSpacingMethod|行高确定模型|
|lineSpacing|Float32|基线间距|
|baseline|Float32|线条顶部至基线的距离|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setLineSpacing(lineSpacingMethod: LineSpacingMethod, lineSpacing: Float32, baseline: Float32): Bool
```
<h3 id="func-setlinespacinglinespacing">func setLineSpacing(LineSpacing)</h3>

设置行间距
- 参数

|名称|类型|描述|
|---|---|---|
|lineSpacin|LineSpacing|行间距|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setLineSpacing(lineSpacin: LineSpacing): Bool
```
<h3 id="func-setparagraphalignmentparagraphalignment">func setParagraphAlignment(ParagraphAlignment)</h3>

设置当前段落对齐选项
- 参数

|名称|类型|描述|
|---|---|---|
|paragraphAlignment|ParagraphAlignment|段落对齐选项|
- 代码

```cj
public func setParagraphAlignment(paragraphAlignment: ParagraphAlignment): Bool
```
<h3 id="func-setreadingdirectionreadingdirection">func setReadingDirection(ReadingDirection)</h3>

设置阅读方向
- 参数

|名称|类型|描述|
|---|---|---|
|readingDirection|ReadingDirection|阅读方向|
- 代码

```cj
public func setReadingDirection(readingDirection: ReadingDirection): Bool
```
<h3 id="func-settextalignmenttextalignment">func setTextAlignment(TextAlignment)</h3>

设置文本对齐
- 参数

|名称|类型|描述|
|---|---|---|
|textAlignment|TextAlignment|文本对齐|
- 代码

```cj
public func setTextAlignment(textAlignment: TextAlignment): Bool
```
<h3 id="func-settrimmingtrimmingoptiontextinlineobj">func setTrimming(Trimming,Option<TextInlineObj>)</h3>

设置行裁剪为溢出布局宽度的文本设置剪裁选项
- 参数

|名称|类型|描述|
|---|---|---|
|trimmingOptions|Trimming|裁剪选项|
|trimmingSign|Option<TextInlineObj>||
- 代码

```cj
public func setTrimming(trimmingOptions: Trimming, trimmingSign: Option < TextInlineObj >): Bool
```
<h3 id="func-settrimmingtrimmingpck">func setTrimming(TrimmingPck)</h3>

设置行裁剪为溢出布局宽度的文本设置剪裁选项
- 参数

|名称|类型|描述|
|---|---|---|
|trimming|TrimmingPck|行裁剪|
- 代码

```cj
public func setTrimming(trimming: TrimmingPck): Bool
```
<h3 id="func-setwordwrappingwordwrapping">func setWordWrapping(WordWrapping)</h3>

设置换行选项
- 参数

|名称|类型|描述|
|---|---|---|
|wordWrapping|WordWrapping|换行选项|
- 代码

```cj
public func setWordWrapping(wordWrapping: WordWrapping): Bool
```
