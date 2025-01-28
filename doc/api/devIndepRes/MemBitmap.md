# MemBitmap

## 成员方法

### 从文件加载位图
```cangjie
/**
*  @param uri   文件路径
*/
public init(uri:String)
```

### 从文件加载位图
```cangjie
/**
*  @param uri   文件路径
*  @return 是否加载成功
*  @exception 若请求时底层对象未创建，则抛出异常
*/
public func loadFromFile (uri:String):Bool
```

### 从屏幕截取图像作为位图
```cangjie
/**
*  @return 是否加载成功
*  @exception 若请求时底层对象未创建，则抛出异常
*/
public func loadFromScreen ():Bool
```