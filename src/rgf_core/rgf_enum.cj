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
package rgf.rgf_core

/**
*  @brief 缓动函数类型
*/
public enum Tween {
    /** @brief 线性 */
    | Linear
    /** @brief 正弦缓入（Sine） */
    | InSine
    /** @brief 正弦缓出（Sine） */
    | OutSine
    /** @brief 正弦缓入缓出（Sine） */
    | InOutSine
    /** @brief 二次缓入（Quad） */
    | InQuad
    /** @brief 二次缓出（Quad） */
    | OutQuad
    /** @brief 二次缓入缓出（Quad） */
    | InOutQuad
    /** @brief 三次缓入（Cubic） */
    | InCubic
    /** @brief 三次缓出（Cubic） */
    | OutCubic
    /** @brief 三次缓入缓出（Cubic） */
    | InOutCubic
    /** @brief 四次缓入（Quartic） */
    | InQuart
    /** @brief 四次缓出（Quartic） */
    | OutQuart
    /** @brief 四次缓入缓出（Quartic） */
    | InOutQuart
    /** @brief 五次缓入（Quintic） */
    | InQuint
    /** @brief 五次缓出（Quintic） */
    | OutQuint
    /** @brief 五次缓入缓出（Quintic） */
    | InOutQuint
    /** @brief 指数缓入（Exponential） */
    | InExpo
    /** @brief 指数缓出（Exponential） */
    | OutExpo
    /** @brief 指数缓入缓出（Exponential） */
    | InOutExpo
    /** @brief 圆形缓入（Circular） */
    | InCirc
    /** @brief 圆形缓出（Circular） */
    | OutCirc
    /** @brief 圆形缓入缓入缓出（Circular） */
    | InOutCirc
    /** @brief 回弹缓入（Back） */
    | InBack
    /** @brief 回弹缓出（Back） */
    | OutBack
    /** @brief 回弹缓入缓出（Back） */
    | InOutBack
    internal const static func e2Num(tk:Tween):UInt8{
        return match (tk) {
            case Linear => 0u8
            case InSine => 1u8
            case OutSine => 2u8
            case InOutSine => 3u8
            case InQuad => 4u8
            case OutQuad => 5u8
            case InOutQuad => 6u8
            case InCubic => 7u8
            case OutCubic => 8u8
            case InOutCubic => 9u8
            case InQuart => 10u8
            case OutQuart => 11u8
            case InOutQuart => 12u8
            case InQuint => 13u8
            case OutQuint => 14u8
            case InOutQuint => 15u8
            case InExpo => 16u8
            case OutExpo => 17u8
            case InOutExpo => 18u8
            case InCirc => 19u8
            case OutCirc => 20u8
            case InOutCirc => 21u8
            case InBack => 22u8
            case OutBack => 23u8
            case InOutBack => 24u8
        }
    }
    internal const static func num2e(num:UInt8):Tween{
        return match (num) {
            case 0u8 => Linear
            case 1u8 => InSine
            case 2u8 => OutSine
            case 3u8 => InOutSine
            case 4u8 => InQuad
            case 5u8 => OutQuad
            case 6u8 => InOutQuad
            case 7u8 => InCubic
            case 8u8 => OutCubic
            case 9u8 => InOutCubic
            case 10u8 => InQuart
            case 11u8 => OutQuart
            case 12u8 => InOutQuart
            case 13u8 => InQuint
            case 14u8 => OutQuint
            case 15u8 => InOutQuint
            case 16u8 => InExpo
            case 17u8 => OutExpo
            case 18u8 => InOutExpo
            case 19u8 => InCirc
            case 20u8 => OutCirc
            case 21u8 => InOutCirc
            case 22u8 => InBack
            case 23u8 => OutBack
            case _ => InOutBack
        }
    }
};

// ----------------------------- 窗口配置相关
/**
*  @brief 背景绘制模式
*/
public enum BackGroundMod{
    // 自动绘制背景（出现背景擦除事件时，也调用onPaint）
	| CoverAutoDraw
    // 不自动绘制背景（默认）
	| CoverNotDraw
}
/**
*  @brief 渲染后端技术栈
*/
public enum Substrate{
    // 基于 Direct2D 技术栈
    | Direct2D
    // 基于 GDI/GDIPlua 技术栈
    | GdiPlus
    internal const static func e2Num(tk:Substrate):UInt8{
        return match (tk) {
            case Direct2D => 0u8
            case GdiPlus => 1u8
        }
    }
    internal const static func num2e(num:UInt8):Substrate{
        return match (num) {
            case 0u8 => Direct2D
            case _ => GdiPlus
        }
    }
    internal operator func ==(right:Substrate):Bool{
        return e2Num(this) == e2Num(right);
    }
    internal operator func !=(right:Substrate):Bool{
        return e2Num(this) != e2Num(right);
    }
}

// ----------------------------- 线段风格相关
/**
*  @brief 线段风格
*/
public enum CapStyle {
    //扁平
    |Flat
    //方形
    |Square
    //圆形
    |Round
    //三角形
    |Triangle

    internal const static func e2Num(tk:CapStyle):UInt8{
        return match (tk) {
            case Flat => 0u8
            case Square => 1u8
            case Round => 2u8
            case Triangle => 3u8
        }
    }
    internal const static func num2e(num:UInt8):CapStyle{
        return match (num) {
            case 0u8 => Flat
            case 1u8 => Square
            case 2u8 => Round
            case _ => Triangle
        }
    }
}
/**
*  @brief 线条接合点样式
*/
public enum LineJoin {
    //常规角
    |Miter
    //斜角
    |Bevel
    //圆角
    |Round
    //斜角和常规角
    |MiterOrBevel

    internal const static func e2Num(tk:LineJoin):UInt8{
        return match (tk) {
            case Miter => 0u8
            case Bevel => 1u8
            case Round => 2u8
            case MiterOrBevel => 3u8
        }
    }
    internal const static func num2e(num:UInt8):LineJoin{
        return match (num) {
            case 0u8 => Miter
            case 1u8 => Bevel
            case 2u8 => Round
            case _ => MiterOrBevel
        }
    }
}
/**
*  @brief 线条线段样式
*/
public enum DashStyle {
    //实线
    |Solid              
    //划线
    |Dash               
    //点
    |Dot                
    //点划线
    |DashDot            
    //双点划线
    |DashDotDot         
    //自定义
    |Custom             

    internal const static func e2Num(tk:DashStyle):UInt8{
        return match (tk) {
            case Solid => 0u8
            case Dash => 1u8
            case Dot => 2u8
            case DashDot => 3u8
            case DashDotDot => 4u8
            case Custom => 5u8
        }
    }
    internal const static func num2e(num:UInt8):DashStyle{
        return match (num) {
            case 0u8 => Solid
            case 1u8 => Dash
            case 2u8 => Dot
            case 3u8 => DashDot
            case 4u8 => DashDotDot
            case _ => Custom
        }
    }
}
/**
*  @brief 填充模式
*/
public enum FillMode {
    //交替
    |Alternate
    //环绕
    |Winding

    internal const static func e2Num(tk:FillMode):UInt8{
        return match (tk) {
            case Alternate => 0u8
            case Winding => 1u8
        }
    }
    internal const static func num2e(num:UInt8):FillMode{
        return match (num) {
            case 0u8 => Alternate
            case _ => Winding
        }
    }
}
/*public enum RgfFIGURE_BEGIN {
    |FIGURE_BEGIN_FILLED//填充
    |FIGURE_BEGIN_HOLLOW //中空
}*/
/**
*  @brief 形状末端闭合模式
*/
public enum FigureEnd {
    //开放
    |Open
    //闭合
    |Closed

    internal const static func e2Num(tk:FigureEnd):UInt8{
        return match (tk) {
            case Open => 0u8
            case Closed => 1u8
        }
    }
    internal const static func num2e(num:UInt8):FigureEnd{
        return match (num) {
            case 0u8 => Open
            case _ => Closed
        }
    }
}

// ----------------------------- 矩阵相关
/**
*  @brief 矩阵运算次序
*/
public enum MatrixOrder {
    //新矩阵在左，原矩阵在右
    |Prepend
    //新矩阵在右，原矩阵在左
    |Append

    internal const static func e2Num(tk:MatrixOrder):UInt8{
        return match (tk) {
            case Prepend => 0u8
            case Append => 1u8
        }
    }
    internal const static func num2e(num:UInt8):MatrixOrder{
        return match (num) {
            case 0u8 => Prepend
            case _ => Append
        }
    }
}

// ----------------------------- 图像质量
/**
*  @brief 抗锯齿模式
*/
public enum Antialias {
    //未使用
    |Unused
    //高质量
    |HighQuality

    internal const static func e2Num(tk:Antialias):UInt8{
        return match (tk) {
            case Unused => 0u8
            case HighQuality => 1u8
        }
    }
    internal const static func num2e(num:UInt8):Antialias{
        return match (num) {
            case 0u8 => Unused
            case _ => HighQuality
        }
    }
}

// ----------------------------- 文件格式

/**
*  @brief 图像格式
*/
public enum ImgFormat {
    |Png
	|Jpeg
	|Gif
	|Bmp

    internal const static func e2Num(tk:ImgFormat):UInt8{
        return match (tk) {
            case Png => 0u8
            case Jpeg => 1u8
            case Gif => 2u8
            case Bmp => 3u8
        }
    }
    internal const static func num2e(num:UInt8):ImgFormat{
        return match (num) {
            case 1u8 => Jpeg
            case 2u8 => Gif
            case 3u8 => Bmp
            case _ => Png
        }
    }
}

// ----------------------------- 读写模式（图像锁）
/**
*  @brief 图像锁
*/
public enum ImgLock {
    // 只读
    | Read
    // 只写
	| Write
    // 可读可写
	| ReadAndWrite

    internal const static func e2Num(tk:ImgLock):UInt8{
        return match (tk) {
            case Read => 1u8
            case Write => 2u8
            case ReadAndWrite => 3u8
        }
    }
    internal const static func num2e(num:UInt8):ImgLock{
        return match (num) {
            case 1u8 => Read
            case 2u8 => Write
            case 3u8 => ReadAndWrite
            case _ => Read
        }
    }
}


// --------------------------- 窗口样式
/**
*  @brief 窗口风格
*  @note 与Win32窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-styles]
*/
public enum WinStyle {
    | Overlapped
    | Popup
    | Child
    | Minimize
    | Visible
    | Disabled
    | ClipSiblings
    | ClipChildren
    | Maximize
    | Caption
    | Border
    | DlgFrame
    | VScroll
    | HScroll
    | SysMenu
    | ThickFrame
    | GroupOrMinimizeBox
    | TabStopOrMaximizeBox
    
    | OverlappedWindow
    | PopupWindow
    /**
    *  @brief 枚举类型转数值
    *  @param tk 枚举值
    *  @return 数值
    */
    public const static func e2n(tk:WinStyle):UInt32{
        return match (tk) {
            case Overlapped => 0x00000000
            case Popup => 0x80000000
            case Child => 0x40000000
            case Minimize => 0x20000000
            case Visible => 0x10000000
            case Disabled => 0x08000000
            case ClipSiblings => 0x04000000
            case ClipChildren => 0x02000000
            case Maximize => 0x01000000
            case Caption => 0x00C00000
            case Border => 0x00800000
            case DlgFrame => 0x00400000
            case VScroll => 0x00200000
            case HScroll => 0x00100000
            case SysMenu => 0x00080000
            case ThickFrame => 0x00040000
            case GroupOrMinimizeBox => 0x00020000
            case TabStopOrMaximizeBox => 0x00010000

            case OverlappedWindow => 0x00CF0000
            case PopupWindow => 0x80880000
        }
    }
    /**
    *  @brief 数值转枚举类型
    *  @param num 数值
    *  @return 枚举值
    */
    public const static func n2e(num:UInt32):WinStyle{
        return match (num) {
            case 0x80000000 => Popup
            case 0x40000000 => Child
            case 0x20000000 => Minimize
            case 0x10000000 => Visible
            case 0x08000000 => Disabled
            case 0x04000000 => ClipSiblings
            case 0x02000000 => ClipChildren
            case 0x01000000 => Maximize
            case 0x00C00000 => Caption
            case 0x00800000 => Border
            case 0x00400000 => DlgFrame
            case 0x00200000 => VScroll
            case 0x00100000 => HScroll
            case 0x00080000 => SysMenu
            case 0x00040000 => ThickFrame
            case 0x00020000 => GroupOrMinimizeBox
            case 0x00010000 => TabStopOrMaximizeBox

            case 0x00CF0000 => OverlappedWindow
            case 0x80880000 => PopupWindow

            case _ => Overlapped
        }
    }
    /**
    *  @brief 或运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func |(right:WinStyle):UInt32{
        return e2n(this) | e2n(right);
    }
    /**
    *  @brief 或运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    /**
    *  @brief 与运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func &(right:WinStyle):UInt32{
        return e2n(this) & e2n(right);
    }
    /**
    *  @brief 与运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}
/**
*  @brief 扩展窗口风格
*  @note 与Win32扩展窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/extended-window-styles]
*/
public enum WinStyleEx {
    | Default
    | DlgModalFrame
    | NoParentNotify
    | TopMost
    | AcceptFiles
    | Transparent
    | MdiChild
    | ToolWindow
    | WindowEdge
    | ClientEdge
    | ContextHelp
    | Right
    | RtlReading
    | LeftScrollBar
    | ControlParent
    | StaticEdge
    | AppWindow

    | OverlappedWindow
    | PaletteWindow
    | Layered
    | NoInheritLayout
    | NoRedirectionBitmap
    | LayoutRtl
    | Composited
    | NoActivate
    /**
    *  @brief 枚举类型转数值
    *  @param tk 枚举值
    *  @return 数值
    */
    public const static func e2n(tk:WinStyleEx):UInt32{
        return match (tk) {
            case Default => 0
            case DlgModalFrame => 0x00000001
            case NoParentNotify => 0x00000004
            case TopMost => 0x00000008
            case AcceptFiles => 0x00000010
            case Transparent => 0x00000020
            case MdiChild => 0x00000040
            case ToolWindow => 0x00000080
            case WindowEdge => 0x00000100
            case ClientEdge => 0x00000200
            case ContextHelp => 0x00000400
            case Right => 0x00001000
            case RtlReading => 0x00002000
            case LeftScrollBar => 0x00004000
            case ControlParent => 0x00010000
            case StaticEdge => 0x00020000
            case AppWindow => 0x00040000

            case OverlappedWindow => 0x00000300
            case PaletteWindow => 0x00000188
            case Layered => 0x00080000
            case NoInheritLayout => 0x00100000
            case NoRedirectionBitmap => 0x00200000
            case LayoutRtl => 0x00400000
            case Composited => 0x02000000
            case NoActivate => 0x08000000
        }
    }
    /**
    *  @brief 数值转枚举类型
    *  @param num 数值
    *  @return 枚举值
    */
    public const static func n2e(num:UInt32):WinStyleEx{
        return match (num) {
            case 0x00000001 => DlgModalFrame
            case 0x00000004 => NoParentNotify
            case 0x00000008 => TopMost
            case 0x00000010 => AcceptFiles
            case 0x00000020 => Transparent
            case 0x00000040 => MdiChild
            case 0x00000080 => ToolWindow
            case 0x00000100 => WindowEdge
            case 0x00000200 => ClientEdge
            case 0x00000400 => ContextHelp
            case 0x00001000 => Right
            case 0x00002000 => RtlReading
            case 0x00004000 => LeftScrollBar
            case 0x00010000 => ControlParent
            case 0x00020000 => StaticEdge
            case 0x00040000 => AppWindow

            case 0x00000300 => OverlappedWindow
            case 0x00000188 => PaletteWindow
            case 0x00080000 => Layered
            case 0x00100000 => NoInheritLayout
            case 0x00200000 => NoRedirectionBitmap
            case 0x00400000 => LayoutRtl
            case 0x02000000 => Composited
            case 0x08000000 => NoActivate

            case _ => Default
        }
    }
    /**
    *  @brief 或运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func |(right:WinStyleEx):UInt32{
        return e2n(this) | e2n(right);
    }
    /**
    *  @brief 或运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    /**
    *  @brief 与运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func &(right:WinStyleEx):UInt32{
        return e2n(this) & e2n(right);
    }
    /**
    *  @brief 与运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}
/**
*  @brief 窗口类风格
*  @note 与Win32窗口类风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-class-styles]
*/
public enum WinClassStyle {
    | Default
    | VRedraw
    | HRedraw
    | DblClks
    | OwnDC
    | ClassDC
    | ParentDC
    | NoClose
    | SaveBits
    | ByteAlignClient
    | ByteAlignWindow
    | GlobalClass
    | Ime
    | DropShadow
    /**
    *  @brief 枚举类型转数值
    *  @param tk 枚举值
    *  @return 数值
    */
    public const static func e2n(tk:WinClassStyle):UInt32{
        return match (tk) {
            case VRedraw => 0x0001
            case HRedraw => 0x0002
            case DblClks => 0x0008
            case OwnDC => 0x0020
            case ClassDC => 0x0040
            case ParentDC => 0x0080
            case NoClose => 0x0200
            case SaveBits => 0x0800
            case ByteAlignClient => 0x1000
            case ByteAlignWindow => 0x2000
            case GlobalClass => 0x4000
            case Ime => 0x00010000
            case DropShadow => 0x00020000
            case Default => 0
        }
    }
    /**
    *  @brief 数值转枚举类型
    *  @param num 数值
    *  @return 枚举值
    */
    public const static func n2e(num:UInt32):WinClassStyle{
        return match (num) {
            case 0x0001 => VRedraw
            case 0x0002 => HRedraw
            case 0x0008 => DblClks
            case 0x0020 => OwnDC
            case 0x0040 => ClassDC
            case 0x0080 => ParentDC
            case 0x0200 => NoClose
            case 0x0800 => SaveBits
            case 0x1000 => ByteAlignClient
            case 0x2000 => ByteAlignWindow
            case 0x4000 => GlobalClass
            case 0x00010000 => Ime
            case 0x00020000 => DropShadow
            case _ => Default
        }
    }
    /**
    *  @brief 或运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func |(right:WinClassStyle):UInt32{
        return e2n(this) | e2n(right);
    }
    /**
    *  @brief 或运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    /**
    *  @brief 与运算
    *  @param right 枚举
    *  @return 结果
    */
    public operator func &(right:WinClassStyle):UInt32{
        return e2n(this) & e2n(right);
    }
    /**
    *  @brief 与运算
    *  @param right 数值
    *  @return 结果
    */
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}
