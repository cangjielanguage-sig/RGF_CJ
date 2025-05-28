# IWinMethod

## 成员属性

### 窗口句柄
```cangjie
public prop hWnd:RgfHwnd
```

## 成员方法

### 获取客户区矩形
```cangjie
/**
*  @return Rect
*  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
*/
func getClientRect():Rect
```

### 获取窗口矩形
```cangjie
/**
*  @return Rect
*  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
*/
func getWindowRect():Rect
```

### 判断当前窗口是否为指定窗口的子窗口
```cangjie
/**
*  @param parent 父窗口核心类
*  @return 是否为子窗口
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func isChild(parent:WinCore):Bool
```

### 判断当前窗口是否为指定窗口的子窗口
```cangjie
/**
*  @param parent 父窗口接口
*  @return 是否为子窗口
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func isChild(parent:IWinMethod):Bool
```

### 判断当前窗口是否为指定窗口的子窗口
```cangjie
/**
*  @param parent 父窗口句柄
*  @return 是否为子窗口
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func isChild(parent:RgfHwnd):Bool
```

### 获取当前窗口的父窗口
```cangjie
/**
*  @return 父窗口句柄
*  @exception 若请求时窗口未创建，则抛出异常
*/
func getParent():RgfHwnd
```

### 为窗口设置新父窗口
```cangjie
/**
*  @param parent 父窗口类
*  @return 原父窗口句柄，失败则为 0
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func setParent(parent:WinCore):RgfHwnd
```

### 为窗口设置新父窗口
```cangjie
/**
*  @param parent 父窗口接口
*  @return 原父窗口句柄，失败则为 0
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func setParent(parent:IWinMethod):RgfHwnd
```

### 为窗口设置新父窗口
```cangjie
/**
*  @param parent 父窗口句柄
*  @return 原父窗口句柄，失败则为 0
*  @exception 若请求时窗口或父窗口未创建，则抛出异常
*/
func setParent(parent:RgfHwnd):RgfHwnd
```

### 设置窗口获得焦点
```cangjie
/**
*  @return 原持有焦点的窗口句柄
*  @exception 若请求时窗口未创建，则抛出异常
*/
func setFocus():RgfHwnd
```

### 获取当前持有焦点的窗口
```cangjie
/**
*  @return 窗口句柄
*  @exception 若请求时窗口未创建，则抛出异常
*/
func getFocus():RgfHwnd
```

### 获取应该持有焦点的下一个窗口句柄
```cangjie
/**
*  @param previous 是否向前找
*  @return 窗口句柄
*  @exception 若请求时窗口未创建，则抛出异常
*/
func getNextFocus(previous:Bool):Option<RgfHwnd>
```

### 捕获鼠标
```cangjie
/**
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func mouseCapture():Bool
```

### 释放鼠标
```cangjie
/**
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func mouseRelease():Bool
```

### 设置监听鼠标悬停
```cangjie
/**
*  @param hoverTime 悬停触发时间
*  @param noNClient 是否为非客户区
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func mouseHover(hoverTime: UInt32):Bool
```

### 设置监听鼠标离开
```cangjie
/**
*  @brief 设置监听鼠标离开
*  @param use       是否监听
*  @param noNClient 是否为非客户区
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func mouseLeave(use: Bool,noNClient: Bool):Bool
```

### 设置窗口激活
```cangjie
/**
*  @return 原激活窗口句柄
*  @exception 若请求时窗口未创建，则抛出异常
*/
func setActiveWindow():RgfHwnd
```

### 获取当前激活的窗口句柄
```cangjie
/**
*  @return 窗口句柄
*/
func getActiveWindow():RgfHwnd
```

### 设置窗口置顶
```cangjie
/**
*  @param top 是否置顶
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func setWindowTop(top:Bool):Bool
```

### 设置窗口是否可用
```cangjie
/**
*  @param enable 是否可用
*  @exception 若请求时窗口未创建，则抛出异常
*/
func enable(enable:Bool):Unit
```

### 获取窗口是否可用
```cangjie
/**
*  @return 是否可用
*  @exception 若请求时窗口未创建，则抛出异常
*/
func isEnable():Bool
```

### 获取窗口是否可用
```cangjie
/**
*  @param show 是否显示
*  @param activate 是否激活
*  @exception 若请求时窗口未创建，则抛出异常
*/
func show(show:Bool,activate: Bool):Unit
```

### 获取窗口是否显示
```cangjie
/**
*  @return 是否显示
*  @exception 若请求时窗口未创建，则抛出异常
*/
func isShow():Bool
```

### 移动窗口
```cangjie
/**
*  @param x         左边
*  @param y         顶边
*  @param nWidth    宽度
*  @param nHeight   高度
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func move(x: Int32, y: Int32, nWidth: Int32, nHeight: Int32):Bool
```

### 移动窗口
```cangjie
/**
*  @param rect 矩形
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func move(rect: Rect):Bool
```

### 移动窗口
```cangjie
/**
*  @param rect 浮点矩形
*  @return 是否成功
*  @exception 若请求时窗口未创建，则抛出异常
*/
func move(rect: FRect):Bool
```

### 客户区转屏幕
```cangjie
/**
*  将当前客户区坐标转换为屏幕坐标
*  @param point 点
*  @return 转换后点
*  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
*/
func clientToScreen(point:Point):Point
```

### 屏幕转客户区
```cangjie
/**
*  将当前屏幕坐标转换为客户区坐标
*  @param point 点
*  @return 转换后点
*  @exception 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常
*/
func screenToClient(point:Point):Point
```

### 获取窗口DC
```cangjie
/**
*  @return 窗口DC
*  @attention 凡是获取的窗口DC都一定要通过 hdcRelease 释放
*  @exception 若请求时窗口未创建，则抛出异常
*/
func hdcAcquire():RgfHdc
```

### 释放窗口DC
```cangjie
/**
*  @param 窗口DC
*  @exception 若请求时窗口未创建，则抛出异常
*/
func hdcRelease(hdc:RgfHdc):Int32
```

### 创建一个窗口时钟
```cangjie
/**
*  @param id 时钟ID
*  @param elapse 时间间隔
*  @param lpTimerFunc 回调函数
*  @exception 若请求时窗口未创建，则抛出异常
*/
func setTimer(id:UInt64, elapse:UInt32, lpTimerFunc:Option<CFunc<(HWND, UINT, UINT_PTR, DWORD) -> Unit>>)
```

### 销毁一个窗口时钟
```cangjie
/**
*  @param id 时钟ID
*  @exception 若请求时窗口未创建，则抛出异常
*/
func killTimer(id:UInt64):Bool
```