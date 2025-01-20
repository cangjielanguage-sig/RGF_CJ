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