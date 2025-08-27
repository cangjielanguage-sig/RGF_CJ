# 类

<h2 id="class-icon">class Icon</h2>

```cj
public open class Icon <: IObjLink
```
基础小图标
<h3 id="func-getint32">func get(Int32)</h3>

```cj
public func get(vType: Int32): Option < Any >
```
底层内部对象获取接口

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|vType|Int32||

返回: 

- 返回底层内部对象

<h3 id="func-inithandleicontype">func init(HANDLE,IconType)</h3>

```cj
public init(handle: HANDLE, tp: IconType)
```
从句柄加载句柄

参数: 

|名称|类型|描述|
|---|---|---|
|handle|HANDLE|图标句柄|
|tp|IconType|类型|

<h3 id="func-initstringicontype">func init(String,IconType)</h3>

```cj
public init(iconPath: String, tp: IconType)
```
从文件加载句柄

参数: 

|名称|类型|描述|
|---|---|---|
|iconPath|String|文件路径|
|tp|IconType|类型|

<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空图标实例

<h3 id="func-isvalid">func isValid()</h3>

```cj
public func isValid(): Bool
```
有效性验证

返回: 

- 是否有效

<h3 id="func-loadstringicontype">func load(String,IconType)</h3>

```cj
public func load(iconPath: String, tp: IconType): Bool
```
从指定文件加载图标

参数: 

|名称|类型|描述|
|---|---|---|
|iconPath|String|路径|
|tp|IconType|类型|

返回: 

- 是否成功

<h3 id="func-release">func release()</h3>

```cj
public func release(): Bool
```
对象释放

返回: 

- 是否释放成功

<h3 id="func-setcursor">func setCursor()</h3>

```cj
public func setCursor(): Option < Icon >
```
设置光标句柄

返回: 

- 旧光标句柄

<h3 id="func-setwiniconrgfhwnd">func setWinIcon(RgfHwnd)</h3>

```cj
public func setWinIcon(hWnd: RgfHwnd): Bool
```
设置窗口图标

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd|窗口句柄|

返回: 

- 是否成功

<h3 id="func-setwiniconwincore">func setWinIcon(WinCore)</h3>

```cj
public func setWinIcon(win: WinCore): Bool
```
设置窗口图标

参数: 

|名称|类型|描述|
|---|---|---|
|win|WinCore||

返回: 

- 是否成功

<h3 id="func-setwiniconiwinmethod">func setWinIcon(IWinMethod)</h3>

```cj
public func setWinIcon(win: IWinMethod): Bool
```
设置窗口图标

参数: 

|名称|类型|描述|
|---|---|---|
|win|IWinMethod||

返回: 

- 是否成功

<h3 id="func-setanyint32">func set(Any,Int32)</h3>

```cj
public func set(vAny: Any, vType: Int32): Bool
```
底层内部对象设置接口

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>在不了解内部构造的前请勿轻易使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|vAny|Any|传入的底层内部对象|
|vType|Int32||

返回: 

- 是否设置成功

