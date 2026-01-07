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
package rgf.rgf_utils

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTween (percentage:Float32, StartValue:Float32, TargetValue:Float32, CurveType:UInt8):Float32;

/**
*  @brief 缓动函数类型
*/
enum TweenType {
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
    internal const static func e2Num(tk:TweenType):UInt8{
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
    internal const static func num2e(num:UInt8):TweenType{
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
/**
*  @brief 缓动函数计算类
*/
public class Tween {
    /**
    *  @brief 线性
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func linear (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.Linear)) }
    }
    /**
    *  @brief 正弦缓入（Sine）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inSine (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InSine)) }
    }
    /**
    *  @brief 正弦缓出（Sine）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outSine (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutSine)) }
    }
    /**
    *  @brief 正弦缓入缓出（Sine）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutSine (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutSine)) }
    }
    /**
    *  @brief 二次缓入（Quad）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inQuad (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InQuad)) }
    }
    /**
    *  @brief 二次缓出（Quad）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outQuad (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutQuad)) }
    }
    /**
    *  @brief 二次缓入缓出（Quad）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutQuad (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutQuad)) }
    }
    /**
    *  @brief 三次缓入（Cubic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inCubic (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InCubic)) }
    }
    /**
    *  @brief 三次缓出（Cubic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outCubic (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutCubic)) }
    }
    /**
    *  @brief 三次缓入缓出（Cubic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutCubic (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutCubic)) }
    }
    /**
    *  @brief 四次缓入（Quartic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inQuart (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InQuart)) }
    }
    /**
    *  @brief 四次缓出（Quartic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outQuart (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutQuart)) }
    }
    /**
    *  @brief 四次缓入缓出（Quartic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutQuart (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutQuart)) }
    }
    /**
    *  @brief 五次缓入（Quintic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inQuint (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InQuint)) }
    }
    /**
    *  @brief 五次缓出（Quintic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outQuint (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutQuint)) }
    }
    /**
    *  @brief 五次缓入缓出（Quintic）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutQuint (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutQuint)) }
    }
    /**
    *  @brief 指数缓入（Exponential）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inExpo (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InExpo)) }
    }
    /**
    *  @brief 指数缓出（Exponential）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outExpo (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutExpo)) }
    }
    /**
    *  @brief 指数缓入缓出（Exponential）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutExpo (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutExpo)) }
    }
    /**
    *  @brief 圆形缓入（Circular）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inCirc (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InCirc)) }
    }
    /**
    *  @brief 圆形缓出（Circular）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outCirc (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutCirc)) }
    }
    /**
    *  @brief 圆形缓入缓入缓出（Circular）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutCirc (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutCirc)) }
    }
    /**
    *  @brief 回弹缓入（Back）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inBack (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InBack)) }
    }
    /**
    *  @brief 回弹缓出（Back）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func outBack (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.OutBack)) }
    }
    /**
    *  @brief 回弹缓入缓出（Back）
    *  @param percentage  百分比(0.~1.)
    *  @param startValue  起始值
    *  @param targetValue 目标值
    *  @return 数值
    */
    public static func inOutBack (percentage:Float32, startValue:Float32, targetValue:Float32):Float32{
        unsafe{ rApiTween(percentage,startValue,targetValue,TweenType.e2Num(TweenType.InOutBack)) }
    }
}