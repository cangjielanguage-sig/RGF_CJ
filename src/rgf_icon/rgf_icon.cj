/**
 * Copyright 2025 RaoZiJun
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package rgf.rgf_icon
import rgf.rgf_core.*
import rgf.win_def.*
/**
*  @brief 图标类型
*/
public enum IconType{
    | Icon
    | Cursor
}

/**
*  @brief 基础小图标
*/
public open class Icon <: IObjLink {
    private var handle:HANDLE
    private var tp:IconType
    /**
    *  @brief 从句柄加载句柄
    *  @param handle 图标句柄
    *  @param tp         类型
    */
    public init(handle:HANDLE,tp:IconType){
        this.tp = tp
        this.handle = handle
    }
    /**
    *  @brief 从文件加载句柄
    *  @param iconPath 文件路径
    *  @param tp         类型
    */
    public init(iconPath:String,tp:IconType){
        this.tp = tp
        this.handle = ruStrToCStr(iconPath) {wstr=>
            unsafe{
                wLoadImageW(
                    wGetModuleHandleW(CPointer<Int16>()),
                    wstr,
                    match(tp){
                        case Icon => 1/*IMAGE_ICON*/
                        case Cursor => 2/*IMAGE_CURSOR*/
                    }
                    ,
                    0,0,
                    0x0010/*LR_LOADFROMFILE*/ | 
                    0x0040/*LR_DEFAULTSIZE*/ | 
                    0x8000/*LR_SHARED*/
                )
            }
        }
    }
    /**
    *  @brief 创建空图标实例
    */
    public init(){
        this.handle = HANDLE()
        this.tp = IconType.Icon
    }
    /**
    *  @brief 从指定文件加载图标
    *  @param iconPath  路径
    *  @param tp        类型
    *  @return 是否成功
    */
    public func load(iconPath:String,tp:IconType):Bool{
        this.release()
        this.handle = ruStrToCStr(iconPath) {wstr=>
            unsafe{
                wLoadImageW(
                    wGetModuleHandleW(CPointer<Int16>()),
                    wstr,
                    match(tp){
                        case Icon => 1/*IMAGE_ICON*/
                        case Cursor => 2/*IMAGE_CURSOR*/
                    }
                    ,
                    0,0,
                    0x0010/*LR_LOADFROMFILE*/ | 
                    0x0040/*LR_DEFAULTSIZE*/ | 
                    0x8000/*LR_SHARED*/
                )
            }
        }
        if(this.handle.isNotNull()){
            this.tp = tp
            return true
        }else{
            return false
        }
    }
    /**
    *  @brief 设置窗口图标
    *  @param hWnd  窗口句柄
    *  @return 是否成功
    */
    public func setWinIcon(hWnd:RgfHwnd):Bool{
        if(isValid() && match(tp){
            case IconType.Icon => true
            case _=> false
        }){
            let hwnd:HWND = HWND(ruUllToPtr(hWnd))
            // 设置大图标
            wSendMessageW(hwnd, 0x0080/*WM_SETICON*/, UInt64(1/*ICON_BIG*/), ruUIntNativeSafeToInt64(handle.toUIntNative()));
            // 设置小图标
            wSendMessageW(hwnd, 0x0080/*WM_SETICON*/, UInt64(0/*ICON_SMALL*/), ruUIntNativeSafeToInt64(handle.toUIntNative()));
            return true
        }
        return false
    }
    /**
    *  @brief 设置窗口图标
    *  @param rw    窗口类
    *  @return 是否成功
    */
    public func setWinIcon(win:WinPure):Bool{
        setWinIcon(win.hWnd)
    }
    /**
    *  @brief 设置窗口图标
    *  @param rw    窗口接口
    *  @return 是否成功
    */
    public func setWinIcon(win:IWinMethod):Bool{
        setWinIcon(win.hWnd)
    }
    /**
    *  @brief 设置光标句柄
    *  @param h 新光标句柄
    *  @return 旧光标句柄
    */
    public func setCursor():Option<Icon>{
        if(isValid() && match(tp){
            case IconType.Cursor => true
            case _=> false
        }){
            Icon(HANDLE(wSetCursor(HCURSOR(ruUllToPtr(this.handle.toUIntNative())))),IconType.Cursor)
        }
        return None
    }

    /**
    *  @brief 有效性验证
    *  @return 是否有效
    */
    public func isValid():Bool{
        handle.isNotNull()
    }
    /**
    *  @brief 对象释放
    *  @return 是否释放成功
    */
    public func release():Bool{
        if(isValid()){
            match(this.tp){
                case Icon =>
                    return wDestroyIcon(HICON(handle))
                case Cursor =>
                    return wDestroyCursor(HCURSOR(handle))
            }
        }
        return false
    }
    /**
    *  @brief 底层内部对象获取接口
    *  @param vtype   获取ID
    *  @return 返回底层内部对象
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    public func get(vType:Int32):Option<Any>{
        if(vType == 0){
            return this.handle
        }
        return None
    }
    /**
    *  @brief 底层内部对象设置接口
    *  @param vAny    传入的底层内部对象
    *  @param vtype   获取ID
    *  @return 是否设置成功
    *  @attention 在不了解内部构造的前请勿轻易使用
    */
    public func set(vAny:Any,vType:Int32):Bool{
        if(vType == 0 && vAny is CPointer<Unit>){
            this.handle = (vAny as  CPointer<Unit>).getOrThrow()
            return true
        }else if(vType == 1 && vAny is IconType){
            this.tp = (vAny as  IconType).getOrThrow()
            return true
        }
        return false
    }
}