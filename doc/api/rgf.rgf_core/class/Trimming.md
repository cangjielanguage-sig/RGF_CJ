# 类

<h2 id="class-trimming">class Trimming</h2>

溢出布局框的文本的剪裁选项
- 代码

```cj
public class Trimming
```
<h3 id="func-inittrimminggranularityruneuint32">func init(TrimmingGranularity,Rune,UInt32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|granularity|TrimmingGranularity||
|delimiter|Rune||
|delimiterCount|UInt32||
- 代码

```cj
public init(granularity!: TrimmingGranularity = TrimmingGranularity.None, delimiter!: Rune = r"\0", delimiterCount!: UInt32 = 0)
```
<h3 id="let-delimiter">let delimiter</h3>


- 代码

```cj
public let delimiter: Rune
```
<h3 id="let-delimitercount">let delimiterCount</h3>


- 代码

```cj
public let delimiterCount: UInt32
```
<h3 id="let-granularity">let granularity</h3>


- 代码

```cj
public let granularity: TrimmingGranularity
```
