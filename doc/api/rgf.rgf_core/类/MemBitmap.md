# 类
## class MemBitmap
```cj
public open class MemBitmap <: ImageInner
```
内存位图

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备无关资源</p>

### func createBitmap\(UInt32,UInt32\)
```cj
public func createBitmap(width: UInt32, height: UInt32): Bool
```
根据尺寸创建内存位图

参数: 

|名称|类型|描述|
|---|---|---|
|width|UInt32|宽度|
|height|UInt32|高度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDpiX\(\)
```cj
public func getDpiX(): Float32
```


### func getDpiY\(\)
```cj
public func getDpiY(): Float32
```


### func getHeight\(\)
```cj
public func getHeight(): Float32
```


### func getWidth\(\)
```cj
public func getWidth(): Float32
```


### func init\(\)
```cj
public init()
```
创建空内存位图实例

### func init\(String\)
```cj
public init(uri: String)
```
从文件加载位图

参数: 

|名称|类型|描述|
|---|---|---|
|uri|String|文件路径|

### func init\(UInt32,UInt32\)
```cj
public init(width: UInt32, height: UInt32)
```
根据尺寸创建内存位图

参数: 

|名称|类型|描述|
|---|---|---|
|width|UInt32|宽度|
|height|UInt32|高度|

### func loadFromFile\(String\)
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

### func loadFromScreen\(\)
```cj
public func loadFromScreen(): Bool
```
从屏幕截取图像作为位图

返回: 

- 是否加载成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func lock\(UInt32,UInt32,UInt32,UInt32,ImgLock,Box<CPointer<UInt8>>,Box<UINT>\)
```cj
public func lock(x: UInt32, y: UInt32, width: UInt32, height: UInt32, lockMod: ImgLock, cbuffer: Box < CPointer < UInt8 >>, stride: Box < UINT >): Bool
```
锁定内存区域

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|x|UInt32|左边|
|y|UInt32|顶边|
|width|UInt32|宽度|
|height|UInt32|高度|
|lockMod|ImgLock|访问模式|
|cbuffer|Box<CPointer<UInt8>>|返回数据缓冲区指针|
|stride|Box<UINT>|返回扫描线的字节宽度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func lock\(Rect,ImgLock,Box<CPointer<UInt8>>,Box<UINT>\)
```cj
public func lock(rect: Rect, lockMod: ImgLock, cbuffer: Box < CPointer < UInt8 >>, stride: Box < UINT >): Bool
```
锁定内存区域

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|lockMod|ImgLock|访问模式|
|cbuffer|Box<CPointer<UInt8>>|返回数据缓冲区指针|
|stride|Box<UINT>|返回扫描线的字节宽度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func lock\(FRect,ImgLock,Box<CPointer<UInt8>>,Box<UINT>\)
```cj
public func lock(rect: FRect, lockMod: ImgLock, cbuffer: Box < CPointer < UInt8 >>, stride: Box < UINT >): Bool
```
锁定内存区域

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|lockMod|ImgLock|访问模式|
|cbuffer|Box<CPointer<UInt8>>|返回数据缓冲区指针|
|stride|Box<UINT>|返回扫描线的字节宽度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func lock\(ImgLock,Box<CPointer<UInt8>>,Box<UINT>\)
```cj
public func lock(lockMod: ImgLock, cbuffer: Box < CPointer < UInt8 >>, stride: Box < UINT >): Bool
```
锁定整张图片的内存区域

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>此函数应该与 unlock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。</p>

参数: 

|名称|类型|描述|
|---|---|---|
|lockMod|ImgLock|访问模式|
|cbuffer|Box<CPointer<UInt8>>|返回数据缓冲区指针|
|stride|Box<UINT>|返回扫描线的字节宽度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func saveToFile\(String,ImgFormat\)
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

### func traversePixels\(UInt32,UInt32,UInt32,UInt32,ImgLock,\(Box<Color>\)\->Unit\)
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

### func traversePixels\(Rect,ImgLock,\(Box<Color>\)\->Unit\)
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

### func traversePixels\(FRect,ImgLock,\(Box<Color>\)\->Unit\)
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

### func unlock\(\)
```cj
public func unlock(): Unit
```
解锁内存区域

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>此函数应该与 lock() 函数配合使用。在 lock-unlock 之间可以通过仓颉用户态多线程向指针中写入或读取值。</p>

异常: 

- 若请求时底层对象未创建，则抛出异常； 

