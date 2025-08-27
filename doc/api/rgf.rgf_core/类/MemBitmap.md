# 类

<h2 id="class-membitmap">class MemBitmap</h2>

```cj
public open class MemBitmap <: SfcSubObjBase
```
内存位图
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备无关资源</p>

<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空内存位图实例

<h3 id="func-initstring">func init(String)</h3>

```cj
public init(uri: String)
```
从文件加载位图

参数: 

|名称|类型|描述|
|---|---|---|
|uri|String|文件路径|

<h3 id="func-loadfromfilestring">func loadFromFile(String)</h3>

```cj
public func loadFromFile(uri: String): Bool
```
从文件加载位图

参数: 

|名称|类型|描述|
|---|---|---|
|uri|String|文件路径|

返回: 

- 是否加载成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-loadfromscreen">func loadFromScreen()</h3>

```cj
public func loadFromScreen(): Bool
```
从屏幕截取图像作为位图

返回: 

- 是否加载成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-savetofilestringimgformat">func saveToFile(String,ImgFormat)</h3>

```cj
public func saveToFile(uri: String, format: ImgFormat): Bool
```
将内存位图保存到文件中

参数: 

|名称|类型|描述|
|---|---|---|
|uri|String||
|format|ImgFormat||

返回: 

- 是否加载成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-traversepixelsuint32uint32uint32uint32imglockboxcolor-unit">func traversePixels(UInt32,UInt32,UInt32,UInt32,ImgLock,(Box<Color>)->Unit)</h3>

```cj
public func traversePixels(x: UInt32, y: UInt32, width: UInt32, height: UInt32, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
根据指定模式遍历像素

参数: 

|名称|类型|描述|
|---|---|---|
|x|UInt32|左边|
|y|UInt32|顶边|
|width|UInt32|宽度|
|height|UInt32|高度|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-traversepixelsrectimglockboxcolor-unit">func traversePixels(Rect,ImgLock,(Box<Color>)->Unit)</h3>

```cj
public func traversePixels(rect: Rect, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
根据指定模式遍历像素

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-traversepixelsfrectimglockboxcolor-unit">func traversePixels(FRect,ImgLock,(Box<Color>)->Unit)</h3>

```cj
public func traversePixels(rect: FRect, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
根据指定模式遍历像素

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

