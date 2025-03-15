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

// ----------------------------- 以下为缓动函数相关

public enum rgfTween {
    | Linear
    | InSine
    | OutSine
    | InOutSine
    | InQuad
    | OutQuad
    | InOutQuad
    | InCubic
    | OutCubic
    | InOutCubic
    | InQuart
    | OutQuart
    | InOutQuart
    | InQuint
    | OutQuint
    | InOutQuint
    | InExpo
    | OutExpo
    | InOutExpo
    | InCirc
    | OutCirc
    | InOutCirc
    | InBack
    | OutBack
    | InOutBack
    internal const static func e2Num(tk:rgfTween):UInt8{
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
    internal const static func num2e(num:UInt8):rgfTween{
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

public enum RgfBackGroundMod{
    // 自动绘制背景（出现背景擦除事件时，也调用onPaint）
	| CoverAutoDraw
    // 不自动绘制背景（默认）
	| CoverNotDraw
}
public enum RgfSubstrate{
    // 基于 Direct2D 技术栈
    | Direct2D
    // 基于 GDI/GDIPlua 技术栈
    | GdiPlus
    internal const static func e2Num(tk:RgfSubstrate):UInt8{
        return match (tk) {
            case Direct2D => 0u8
            case GdiPlus => 1u8
        }
    }
    internal const static func num2e(num:UInt8):RgfSubstrate{
        return match (num) {
            case 0u8 => Direct2D
            case _ => GdiPlus
        }
    }
    internal operator func ==(right:RgfSubstrate):Bool{
        return e2Num(this) == e2Num(right);
    }
    internal operator func !=(right:RgfSubstrate):Bool{
        return e2Num(this) != e2Num(right);
    }
}

// ----------------------------- 线段风格相关

public enum RgfCapStyle {
    |Flat               //扁平
    |Square             //方形
    |Round              //圆形
    |Triangle           //三角形

    internal const static func e2Num(tk:RgfCapStyle):UInt8{
        return match (tk) {
            case Flat => 0u8
            case Square => 1u8
            case Round => 2u8
            case Triangle => 3u8
        }
    }
    internal const static func num2e(num:UInt8):RgfCapStyle{
        return match (num) {
            case 0u8 => Flat
            case 1u8 => Square
            case 2u8 => Round
            case _ => Triangle
        }
    }
}
public enum RgfLineJoin {
    |Miter              //常规角
    |Bevel              //斜角
    |Round              //圆角
    |MiterOrBevel       //斜角和常规角

    internal const static func e2Num(tk:RgfLineJoin):UInt8{
        return match (tk) {
            case Miter => 0u8
            case Bevel => 1u8
            case Round => 2u8
            case MiterOrBevel => 3u8
        }
    }
    internal const static func num2e(num:UInt8):RgfLineJoin{
        return match (num) {
            case 0u8 => Miter
            case 1u8 => Bevel
            case 2u8 => Round
            case _ => MiterOrBevel
        }
    }
}
public enum RgfDashStyle {
    |Solid              //实线
    |Dash               //划线
    |Dot                //点
    |DashDot            //点划线
    |DashDotDot         //双点划线
    |Custom             //自定义

    internal const static func e2Num(tk:RgfDashStyle):UInt8{
        return match (tk) {
            case Solid => 0u8
            case Dash => 1u8
            case Dot => 2u8
            case DashDot => 3u8
            case DashDotDot => 4u8
            case Custom => 5u8
        }
    }
    internal const static func num2e(num:UInt8):RgfDashStyle{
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
public enum RgfFillMode {
    |Alternate     //交替
    |Winding       //环绕

    internal const static func e2Num(tk:RgfFillMode):UInt8{
        return match (tk) {
            case Alternate => 0u8
            case Winding => 1u8
        }
    }
    internal const static func num2e(num:UInt8):RgfFillMode{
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
public enum RgfFigureEnd {
    |Open    //开放
    |Closed  //闭合

    internal const static func e2Num(tk:RgfFigureEnd):UInt8{
        return match (tk) {
            case Open => 0u8
            case Closed => 1u8
        }
    }
    internal const static func num2e(num:UInt8):RgfFigureEnd{
        return match (num) {
            case 0u8 => Open
            case _ => Closed
        }
    }
}

// ----------------------------- 矩阵相关

public enum RgfMatrixOrder {
    |Prepend //新矩阵在左，原矩阵在右
    |Append  //新矩阵在右，原矩阵在左

    internal const static func e2Num(tk:RgfMatrixOrder):UInt8{
        return match (tk) {
            case Prepend => 0u8
            case Append => 1u8
        }
    }
    internal const static func num2e(num:UInt8):RgfMatrixOrder{
        return match (num) {
            case 0u8 => Prepend
            case _ => Append
        }
    }
}

// ----------------------------- 图像质量

public enum RgfAntialiasMode {
    |Unused             //未使用
    |HighQuality        //高质量

    internal const static func e2Num(tk:RgfAntialiasMode):UInt8{
        return match (tk) {
            case Unused => 0u8
            case HighQuality => 1u8
        }
    }
    internal const static func num2e(num:UInt8):RgfAntialiasMode{
        return match (num) {
            case 0u8 => Unused
            case _ => HighQuality
        }
    }
}

// ----------------------------- 文件格式


public enum RgfImgFormat {
    |Png
	|Jpeg
	|Gif
	|Bmp

    internal const static func e2Num(tk:RgfImgFormat):UInt8{
        return match (tk) {
            case Png => 0u8
            case Jpeg => 1u8
            case Gif => 2u8
            case Bmp => 3u8
        }
    }
    internal const static func num2e(num:UInt8):RgfImgFormat{
        return match (num) {
            case 1u8 => Jpeg
            case 2u8 => Gif
            case 3u8 => Bmp
            case _ => Png
        }
    }
}

// ----------------------------- 读写模式（图像锁）

public enum RgfImgLockMod {
    | Read
	| Write
	| ReadAndWrite

    internal const static func e2Num(tk:RgfImgLockMod):UInt8{
        return match (tk) {
            case Read => 1u8
            case Write => 2u8
            case ReadAndWrite => 3u8
        }
    }
    internal const static func num2e(num:UInt8):RgfImgLockMod{
        return match (num) {
            case 1u8 => Read
            case 2u8 => Write
            case 3u8 => ReadAndWrite
            case _ => Read
        }
    }
}


// --------------------------- 窗口样式

public enum RgfWinStyle {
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
    public const static func e2n(tk:RgfWinStyle):UInt32{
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
    public const static func n2e(num:UInt32):RgfWinStyle{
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
    public operator func |(right:RgfWinStyle):UInt32{
        return e2n(this) | e2n(right);
    }
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    public operator func &(right:RgfWinStyle):UInt32{
        return e2n(this) & e2n(right);
    }
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}

public enum RgfWinStyleEx {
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
    public const static func e2n(tk:RgfWinStyleEx):UInt32{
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
    public const static func n2e(num:UInt32):RgfWinStyleEx{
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
    public operator func |(right:RgfWinStyleEx):UInt32{
        return e2n(this) | e2n(right);
    }
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    public operator func &(right:RgfWinStyleEx):UInt32{
        return e2n(this) & e2n(right);
    }
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}

public enum RgfWinClassStyle {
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
    public const static func e2n(tk:RgfWinClassStyle):UInt32{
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
    public const static func n2e(num:UInt32):RgfWinClassStyle{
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
    public operator func |(right:RgfWinClassStyle):UInt32{
        return e2n(this) | e2n(right);
    }
    public operator func |(right:UInt32):UInt32{
        return e2n(this) | right;
    }
    public operator func &(right:RgfWinClassStyle):UInt32{
        return e2n(this) & e2n(right);
    }
    public operator func &(right:UInt32):UInt32{
        return e2n(this) & right;
    }
}
