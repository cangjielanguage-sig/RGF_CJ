# 类

<h2 id="class-Icon">class Icon</h2>

基础小图标
- 代码

```cj
public open class Icon <: IObjLink
```
<h3 id="func-getInt32">func get(Int32)</h3>

底层内部对象获取接口
- 参数

|名称|类型|描述|
|---|---|---|
|vType|Int32||
- 返回

|描述|
|---|
|返回底层内部对象|
- 代码

```cj
public func get(vType: Int32): Option < Any >
```
<h3 id="func-initHANDLEIconType">func init(HANDLE,IconType)</h3>

从句柄加载句柄
- 参数

|名称|类型|描述|
|---|---|---|
|handle|HANDLE|图标句柄|
|tp|IconType|类型|
- 代码

```cj
public init(handle: HANDLE, tp: IconType)
```
<h3 id="func-initStringIconType">func init(String,IconType)</h3>

从文件加载句柄
- 参数

|名称|类型|描述|
|---|---|---|
|iconPath|String|文件路径|
|tp|IconType|类型|
- 代码

```cj
public init(iconPath: String, tp: IconType)
```
<h3 id="func-init">func init()</h3>

创建空图标实例
- 代码

```cj
public init()
```
<h3 id="func-isValid">func isValid()</h3>

有效性验证
- 返回

|描述|
|---|
|是否有效|
- 代码

```cj
public func isValid(): Bool
```
<h3 id="func-loadStringIconType">func load(String,IconType)</h3>

从指定文件加载图标
- 参数

|名称|类型|描述|
|---|---|---|
|iconPath|String|路径|
|tp|IconType|类型|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func load(iconPath: String, tp: IconType): Bool
```
<h3 id="func-release">func release()</h3>

对象释放
- 返回

|描述|
|---|
|是否释放成功|
- 代码

```cj
public func release(): Bool
```
<h3 id="func-setAnyInt32">func set(Any,Int32)</h3>

底层内部对象设置接口
- 参数

|名称|类型|描述|
|---|---|---|
|vAny|Any|传入的底层内部对象|
|vType|Int32||
- 返回

|描述|
|---|
|是否设置成功|
- 代码

```cj
public func set(vAny: Any, vType: Int32): Bool
```
<h3 id="func-setCursor">func setCursor()</h3>

设置光标句柄
- 返回

|描述|
|---|
|旧光标句柄|
- 代码

```cj
public func setCursor(): Option < Icon >
```
<h3 id="func-setWinIconRgfHwnd">func setWinIcon(RgfHwnd)</h3>

设置窗口图标
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd|窗口句柄|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setWinIcon(hWnd: RgfHwnd): Bool
```
<h3 id="func-setWinIconWinCore">func setWinIcon(WinCore)</h3>

设置窗口图标
- 参数

|名称|类型|描述|
|---|---|---|
|win|WinCore||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setWinIcon(win: WinCore): Bool
```
<h3 id="func-setWinIconIWinMethod">func setWinIcon(IWinMethod)</h3>

设置窗口图标
- 参数

|名称|类型|描述|
|---|---|---|
|win|IWinMethod||
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setWinIcon(win: IWinMethod): Bool
```
