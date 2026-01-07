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
import rgf.win_def.*
/**
*  @brief 文档流方向
*/
public enum FlowDirection{
    |TopToBottom
    |BottomToTop
    |LeftToRight
    |RightToLeft
    internal const static func num2e(num:UInt8):FlowDirection{
        return match (num) {
            case 0u8 => TopToBottom
            case 1u8 => BottomToTop
            case 2u8 => LeftToRight
            case _ => RightToLeft
        }
    }
    internal const static func e2Num(tk:FlowDirection):UInt8{
        return match (tk) {
            case TopToBottom => 0u8
            case BottomToTop => 1u8
            case LeftToRight => 2u8
            case RightToLeft => 3u8
        }
    }
}
/**
*  @brief 文本渲染模式
*/
public enum RenderingMode{
    |Default
    |Aliased
    |GdiClassic
    |GdiNatural
    |Natural
    |NaturalSymmetric
    |Outline
    internal const static func num2e(num:UInt8):RenderingMode{
        return match (num) {
            case 0u8 => Default
            case 1u8 => Aliased
            case 2u8 => GdiClassic
            case 3u8 => GdiNatural
            case 4u8 => Natural
            case 5u8 => NaturalSymmetric
            case _ => Outline
        }
    }
    internal const static func e2Num(tk:RenderingMode):UInt8{
        return match (tk) {
            case Default => 0u8
            case Aliased => 1u8
            case GdiClassic => 2u8
            case GdiNatural => 3u8
            case Natural => 4u8
            case NaturalSymmetric => 5u8
            case Outline => 6u8
        }
    }
}
/**
*  @brief 字体权重
*/
public enum FontWeight{
    |Thin
    |ExtraLight
    |Light
    |SemiLight
    |Normal
    |Medium
    |DemiBold
    |Bold
    |ExtraBold
    |Black
    |ExtraBlack
    internal const static func num2e(num:UInt16):FontWeight{
        return match (num) {
            case 100u16 => Thin
            case 200u16 => ExtraLight
            case 300u16 => Light
            case 350u16 => SemiLight
            case 400u16 => Normal
            case 500u16 => Medium
            case 600u16 => DemiBold
            case 700u16 => Bold
            case 800u16 => ExtraBold
            case 900u16 => Black
            case _ => ExtraBlack
        }
    }
    internal const static func e2Num(tk:FontWeight):UInt16{
        return match (tk) {
            case Thin => 100u16
            case ExtraLight => 200u16
            case Light => 300u16
            case SemiLight => 350u16
            case Normal => 400u16
            case Medium => 500u16
            case DemiBold => 600u16
            case Bold => 700u16
            case ExtraBold => 800u16
            case Black => 900u16
            case ExtraBlack => 950u16
        }
    }
}
/**
*  @brief 字体风格
*/
public enum FontStyle{
    |Normal
    |Oblique
    |Italic
    internal const static func num2e(num:UInt8):FontStyle{
        return match (num) {
            case 0u8 => Normal
            case 1u8 => Oblique
            case _ => Italic
        }
    }
    internal const static func e2Num(tk:FontStyle):UInt8{
        return match (tk) {
            case Normal => 0u8
            case Oblique => 1u8
            case Italic => 2u8
        }
    }
}
/**
*  @brief 文本拉伸
*/
public enum FontStretch{
    |Undefined
    |UltraCondensed
    |ExtraCondensed
    |Condensed
    |SemiCondensed
    |Normal
    |SemiExpanded
    |Expanded
    |ExtraExpanded
    |UltraExpanded
    internal const static func num2e(num:UInt8):FontStretch{
        return match (num) {
            case 0u8 => Undefined
            case 1u8 => UltraCondensed
            case 2u8 => ExtraCondensed
            case 3u8 => Condensed
            case 4u8 => SemiCondensed
            case 5u8 => Normal
            case 6u8 => SemiExpanded
            case 7u8 => Expanded
            case 8u8 => ExtraExpanded
            case _ => UltraExpanded
        }
    }
    internal const static func e2Num(tk:FontStretch):UInt8{
        return match (tk) {
            case Undefined => 0u8
            case UltraCondensed => 1u8
            case ExtraCondensed => 2u8
            case Condensed => 3u8
            case SemiCondensed => 4u8
            case Normal => 5u8
            case SemiExpanded => 6u8
            case Expanded => 7u8
            case ExtraExpanded => 8u8
            case UltraExpanded => 9u8
        }
    }
}
/**
*  @brief 行距模式
*/
public enum LineSpacingMethod{
    |Default
    |Uniform
    |Proportional
    internal const static func num2e(num:UInt8):LineSpacingMethod{
        return match (num) {
            case 0u8 => Default
            case 1u8 => Uniform
            case _ => Proportional
        }
    }
    internal const static func e2Num(tk:LineSpacingMethod):UInt8{
        return match (tk) {
            case Default => 0u8
            case Uniform => 1u8
            case Proportional => 2u8
        }
    }
}
/**
*  @brief 段落对齐
*/
public enum ParagraphAlignment{
    |Near
    |Far
    |Center
    internal const static func num2e(num:UInt8):ParagraphAlignment{
        return match (num) {
            case 0u8 => Near
            case 1u8 => Far
            case _ => Center
        }
    }
    internal const static func e2Num(tk:ParagraphAlignment):UInt8{
        return match (tk) {
            case Near => 0u8
            case Far => 1u8
            case Center => 2u8
        }
    }
}
/**
*  @brief 阅读方向
*/
public enum ReadingDirection{
    |LeftToRight
    |RightToLeft
    |TopToBottom
    |BottomToTop
    internal const static func num2e(num:UInt8):ReadingDirection{
        return match (num) {
            case 0u8 => LeftToRight
            case 1u8 => RightToLeft
            case 2u8 => TopToBottom
            case _ => BottomToTop
        }
    }
    internal const static func e2Num(tk:ReadingDirection):UInt8{
        return match (tk) {
            case LeftToRight => 0u8
            case RightToLeft => 1u8
            case TopToBottom => 2u8
            case BottomToTop => 3u8
        }
    }
}
/**
*  @brief 文本对齐
*/
public enum TextAlignment{
    |Leading
    |Trailing
    |Center
    |Justified
    internal const static func num2e(num:UInt8):TextAlignment{
        return match (num) {
            case 0u8 => Leading
            case 1u8 => Trailing
            case 2u8 => Center
            case _ => Justified
        }
    }
    internal const static func e2Num(tk:TextAlignment):UInt8{
        return match (tk) {
            case Leading => 0u8
            case Trailing => 1u8
            case Center => 2u8
            case Justified => 3u8
        }
    }
}
/**
*  @brief 自动换行模式
*/
public enum WordWrapping{
    |Wrap
    |NoWrap
    |EmergencyBreak
    |WholeWord
    |Character
    internal const static func num2e(num:UInt8):WordWrapping{
        return match (num) {
            case 0u8 => Wrap
            case 1u8 => NoWrap
            case 2u8 => EmergencyBreak
            case 3u8 => WholeWord
            case _ => Character
        }
    }
    internal const static func e2Num(tk:WordWrapping):UInt8{
        return match (tk) {
            case Wrap => 0u8
            case NoWrap => 1u8
            case EmergencyBreak => 2u8
            case WholeWord => 3u8
            case Character => 4u8
        }
    }
}
/**
*  @brief 溢出裁剪模式
*/
public enum TrimmingGranularity{
    |None
    |Character
    |Word
    internal const static func num2e(num:UInt8):TrimmingGranularity{
        return match (num) {
            case 0u8 => None
            case 1u8 => Character
            case _ => Word
        }
    }
    internal const static func e2Num(tk:TrimmingGranularity):UInt8{
        return match (tk) {
            case None => 0u8
            case Character => 1u8
            case Word => 2u8
        }
    }
}

@C
internal struct TextMetrics_{
    public var left:Float32;
    public var top:Float32;
    public var width:Float32;
    public var widthIncludingTrailingWhitespace:Float32;
    public var height:Float32;
    public var layoutWidth:Float32;
    public var layoutHeight:Float32;
    public var maxBidiReorderingDepth:UInt32;
    public var lineCount:UInt32;
    public init(
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        width!:Float32 = 0.0,
        widthIncludingTrailingWhitespace!:Float32 = 0.0,
        height!:Float32 = 0.0,
        layoutWidth!:Float32 = 0.0,
        layoutHeight!:Float32 = 0.0,
        maxBidiReorderingDepth!:UInt32 = 0,
        lineCount!:UInt32 = 0
    ) {
        this.left = left;
        this.top = top;
        this.width = width;
        this.widthIncludingTrailingWhitespace = widthIncludingTrailingWhitespace;
        this.height = height;
        this.layoutWidth = layoutWidth;
        this.layoutHeight = layoutHeight;
        this.maxBidiReorderingDepth = maxBidiReorderingDepth;
        this.lineCount = lineCount;
    }
    internal func toClass():TextMetrics{
        return TextMetrics(
            left:this.left,
            top:this.top,
            width:this.width,
            widthIncludingTrailingWhitespace:this.widthIncludingTrailingWhitespace,
            height:this.height,
            layoutWidth:this.layoutWidth,
            layoutHeight:this.layoutHeight,
            maxBidiReorderingDepth:this.maxBidiReorderingDepth,
            lineCount:this.lineCount
        )
    }
}
/**
*  @brief 文本度量结果
*/
public class TextMetrics{
    public let left:Float32;
    public let top:Float32;
    public let width:Float32;
    public let widthIncludingTrailingWhitespace:Float32;
    public let height:Float32;
    public let layoutWidth:Float32;
    public let layoutHeight:Float32;
    public let maxBidiReorderingDepth:UInt32;
    public let lineCount:UInt32;
    const public init(
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        width!:Float32 = 0.0,
        widthIncludingTrailingWhitespace!:Float32 = 0.0,
        height!:Float32 = 0.0,
        layoutWidth!:Float32 = 0.0,
        layoutHeight!:Float32 = 0.0,
        maxBidiReorderingDepth!:UInt32 = 0,
        lineCount!:UInt32 = 0
    ) {
        this.left = left;
        this.top = top;
        this.width = width;
        this.widthIncludingTrailingWhitespace = widthIncludingTrailingWhitespace;
        this.height = height;
        this.layoutWidth = layoutWidth;
        this.layoutHeight = layoutHeight;
        this.maxBidiReorderingDepth = maxBidiReorderingDepth;
        this.lineCount = lineCount;
    }
    internal func toStruct():TextMetrics_{
        return TextMetrics_(
            left:this.left,
            top:this.top,
            width:this.width,
            widthIncludingTrailingWhitespace:this.widthIncludingTrailingWhitespace,
            height:this.height,
            layoutWidth:this.layoutWidth,
            layoutHeight:this.layoutHeight,
            maxBidiReorderingDepth:this.maxBidiReorderingDepth,
            lineCount:this.lineCount
        )
    }

    public prop rect:FRect{
        get(){ FRect(left,top,left + width,top + height) }
    }
}
@C
internal struct ClusterMetrics_{
    public var width:Float32;
    public var length:UInt16;
    public var canWrapLineAfter:UInt16;
    public var isWhitespace:UInt16;
    public var isNewline:UInt16;
    public var isSoftHyphen:UInt16;
    public var isRightToLeft:UInt16;
    public var padding:UInt16;
    public init(
        width!:Float32 = 0.0,
        length!:UInt16 = 0,
        canWrapLineAfter!:UInt16 = 1,
        isWhitespace!:UInt16 = 1,
        isNewline!:UInt16 = 1,
        isSoftHyphen!:UInt16 = 1,
        isRightToLeft!:UInt16 = 1,
        padding!:UInt16 = 11
    ) {
        this.width = width;
        this.length = length;
        this.canWrapLineAfter = canWrapLineAfter;
        this.isWhitespace = isWhitespace;
        this.isNewline = isNewline;
        this.isSoftHyphen = isSoftHyphen;
        this.isRightToLeft = isRightToLeft;
        this.padding = padding;
    }
    internal func toClass():ClusterMetrics{
        return ClusterMetrics(
            width:this.width,
            length:this.length,
            canWrapLineAfter:this.canWrapLineAfter,
            isWhitespace:this.isWhitespace,
            isNewline:this.isNewline,
            isSoftHyphen:this.isSoftHyphen,
            isRightToLeft:this.isRightToLeft,
            padding:this.padding
        )
    }
}
/**
*  @brief 字形集群度量结果
*/
public class ClusterMetrics{
    public let width:Float32;
    public let length:UInt16;
    public let canWrapLineAfter:UInt16;
    public let isWhitespace:UInt16;
    public let isNewline:UInt16;
    public let isSoftHyphen:UInt16;
    public let isRightToLeft:UInt16;
    public let padding:UInt16;
    const public init(
        width!:Float32 = 0.0,
        length!:UInt16 = 0,
        canWrapLineAfter!:UInt16 = 1,
        isWhitespace!:UInt16 = 1,
        isNewline!:UInt16 = 1,
        isSoftHyphen!:UInt16 = 1,
        isRightToLeft!:UInt16 = 1,
        padding!:UInt16 = 11
    ) {
        this.width = width;
        this.length = length;
        this.canWrapLineAfter = canWrapLineAfter;
        this.isWhitespace = isWhitespace;
        this.isNewline = isNewline;
        this.isSoftHyphen = isSoftHyphen;
        this.isRightToLeft = isRightToLeft;
        this.padding = padding;
    }
    internal func toStruct():ClusterMetrics_{
        return ClusterMetrics_(
            width:this.width,
            length:this.length,
            canWrapLineAfter:this.canWrapLineAfter,
            isWhitespace:this.isWhitespace,
            isNewline:this.isNewline,
            isSoftHyphen:this.isSoftHyphen,
            isRightToLeft:this.isRightToLeft,
            padding:this.padding
        )
    }
}
@C
internal struct LineMetrics_{
    public var length:UInt32;
    public var trailingWhitespaceLength:UInt32;
    public var newlineLength:UInt32;
    public var height:Float32;
    public var baseline:Float32;
    public var isTrimmed:Int32;
    public init(
        length!:UInt32 = 0,
        trailingWhitespaceLength!:UInt32 = 0,
        newlineLength!:UInt32 = 0,
        height!:Float32 = 0.0,
        baseline!:Float32 = 0.0,
        isTrimmed!:Int32 = 0
    ) {
        this.length = length;
        this.trailingWhitespaceLength = trailingWhitespaceLength;
        this.newlineLength = newlineLength;
        this.height = height;
        this.baseline = baseline;
        this.isTrimmed = isTrimmed;
    }
    internal func toClass():LineMetrics{
        return LineMetrics(
            length:this.length,
            trailingWhitespaceLength:this.trailingWhitespaceLength,
            newlineLength:this.newlineLength,
            height:this.height,
            baseline:this.baseline,
            isTrimmed:this.isTrimmed,
        )
    }
}
/**
*  @brief 行度量结果
*/
public class LineMetrics{
    public let length:UInt32;
    public let trailingWhitespaceLength:UInt32;
    public let newlineLength:UInt32;
    public let height:Float32;
    public let baseline:Float32;
    public let isTrimmed:Int32;
    const public init(
        length!:UInt32 = 0,
        trailingWhitespaceLength!:UInt32 = 0,
        newlineLength!:UInt32 = 0,
        height!:Float32 = 0.0,
        baseline!:Float32 = 0.0,
        isTrimmed!:Int32 = 0
    ) {
        this.length = length;
        this.trailingWhitespaceLength = trailingWhitespaceLength;
        this.newlineLength = newlineLength;
        this.height = height;
        this.baseline = baseline;
        this.isTrimmed = isTrimmed;
    }
    internal func toStruct():LineMetrics_{
        return LineMetrics_(
            length:this.length,
            trailingWhitespaceLength:this.trailingWhitespaceLength,
            newlineLength:this.newlineLength,
            height:this.height,
            baseline:this.baseline,
            isTrimmed:this.isTrimmed,
        )
    }
}
@C
internal struct OverhangMetrics_{
    public var left:Float32;
    public var top:Float32;
    public var right:Float32;
    public var bottom:Float32;
    public init(
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        right!:Float32 = 0.0,
        bottom!:Float32 = 0.0
    ) {
        this.left = left;
        this.top = top;
        this.right = right;
        this.bottom = bottom;
    }
    internal func toClass():OverhangMetrics{
        return OverhangMetrics(
            left:this.left,
            top:this.top,
            right:this.right,
            bottom:this.bottom
        )
    }
}
/**
*  @brief 悬垂度量结果
*/
public class OverhangMetrics{
    public let left:Float32;
    public let top:Float32;
    public let right:Float32;
    public let bottom:Float32;
    const public init(
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        right!:Float32 = 0.0,
        bottom!:Float32 = 0.0
    ) {
        this.left = left;
        this.top = top;
        this.right = right;
        this.bottom = bottom;
    }
    internal func toStruct():OverhangMetrics_{
        return OverhangMetrics_(
            left:this.left,
            top:this.top,
            right:this.right,
            bottom:this.bottom
        )
    }

    public prop rect:FRect{
        get(){ FRect(left,top,right,bottom) }
    }
}
@C
internal struct TextRange_{
    public var startPosition:UInt32;
    public var length:UInt32;
    public init(
        startPosition!:UInt32 = 0,
        length!:UInt32 = 0
    ) {
        this.startPosition = startPosition;
        this.length = length;
    }
    internal func toClass():TextRange{
        return TextRange(
            startPosition:this.startPosition,
            length:this.length
        )
    }
}
/**
*  @brief 文本范围
*/
public class TextRange{
    public let startPosition:UInt32;
    public let length:UInt32;
    const public init(
        startPosition!:UInt32 = 0,
        length!:UInt32 = 0
    ) {
        this.startPosition = startPosition;
        this.length = length;
    }
    internal func toStruct():TextRange_{
        return TextRange_(
            startPosition:this.startPosition,
            length:this.length
        )
    }
}
@C
internal struct HitTestMetrics_{
    public var textPosition:UInt32;
    public var length:UInt32;
    public var left:Float32;
    public var top:Float32;
    public var width:Float32;
    public var height:Float32;
    public var bidiLevel:UInt32;
    public var isText:Int32;
    public var isTrimmed:Int32;
    public init(
        textPosition!:UInt32 = 0,
        length!:UInt32 = 0,
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        width!:Float32 = 0.0,
        height!:Float32 = 0.0,
        bidiLevel!:UInt32 = 0,
        isText!:Int32 = 0,
        isTrimmed!:Int32 = 0
    ) {
        this.textPosition = textPosition;
        this.length = length;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.bidiLevel = bidiLevel;
        this.isText = isText;
        this.isTrimmed = isTrimmed;
    }
    internal func toClass():HitTestMetrics{
        return HitTestMetrics(
            textPosition:this.textPosition,
            length:this.length,
            left:this.left,
            top:this.top,
            width:this.width,
            height:this.height,
            bidiLevel:this.bidiLevel,
            isText:this.isText,
            isTrimmed:this.isTrimmed
        )
    }
}
/**
*  @brief 命中测试度量结果
*/
public class HitTestMetrics{
    public let textPosition:UInt32;
    public let length:UInt32;
    public let left:Float32;
    public let top:Float32;
    public let width:Float32;
    public let height:Float32;
    public let bidiLevel:UInt32;
    public let isText:Int32;
    public let isTrimmed:Int32;
    const public init(
        textPosition!:UInt32 = 0,
        length!:UInt32 = 0,
        left!:Float32 = 0.0,
        top!:Float32 = 0.0,
        width!:Float32 = 0.0,
        height!:Float32 = 0.0,
        bidiLevel!:UInt32 = 0,
        isText!:Int32 = 0,
        isTrimmed!:Int32 = 0
    ) {
        this.textPosition = textPosition;
        this.length = length;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.bidiLevel = bidiLevel;
        this.isText = isText;
        this.isTrimmed = isTrimmed;
    }
    internal func toStruct():HitTestMetrics_{
        return HitTestMetrics_(
            textPosition:this.textPosition,
            length:this.length,
            left:this.left,
            top:this.top,
            width:this.width,
            height:this.height,
            bidiLevel:this.bidiLevel,
            isText:this.isText,
            isTrimmed:this.isTrimmed
        )
    }

    public prop rect:FRect{
        get(){ FRect(left,top,left + width,top + height) }
    }
}
@C
internal struct Trimming_{
    public var granularity:UInt32;
    public var delimiter:UInt32;
    public var delimiterCount:UInt32;
    public init(
        granularity!:UInt32 = 0,
        delimiter!:UInt32 = 0,
        delimiterCount!:UInt32 = 0
    ) {
        this.granularity = granularity;
        this.delimiter = delimiter;
        this.delimiterCount = delimiterCount;
    }
    internal func toClass():Trimming{
        return Trimming(
            granularity:TrimmingGranularity.num2e(UInt8(granularity)),
            delimiter:Rune(delimiter),
            delimiterCount:delimiterCount
        )
    }
}
/**
*  @brief 溢出布局框的文本的剪裁选项
*/
public class Trimming{
    public let granularity:TrimmingGranularity;
    public let delimiter:Rune;
    public let delimiterCount:UInt32;
    const public init(
        granularity!:TrimmingGranularity = TrimmingGranularity.None,
        delimiter!:Rune = r"\0",
        delimiterCount!:UInt32 = 0
    ) {
        this.granularity = granularity;
        this.delimiter = delimiter;
        this.delimiterCount = delimiterCount;
    }
    internal func toStruct():Trimming_{
        return Trimming_(
            granularity:UInt32(TrimmingGranularity.e2Num(granularity)),
            delimiter:UInt32(delimiter),
            delimiterCount:delimiterCount
        )
    }
}
public class TrimmingPck{
    public let trimmingOptions:Trimming
    public let trimmingSign:Option<TextInlineObj>
    const public init(
        trimmingOptions!:Trimming = Trimming(),
        trimmingSign!:Option<TextInlineObj> = Option<TextInlineObj>.None
    ) {
        this.trimmingOptions = trimmingOptions;
        this.trimmingSign = trimmingSign;
    }
}
/**
*  @brief 命中测试度量结果位置包装
*/
public class HitTestMetricsPosPck{
    public let hitInfo:HitTestMetrics;
    public let isTrailingHit:Bool;
    public let isInside:Bool;
    const public init(
        hitInfo!:HitTestMetrics = HitTestMetrics(),
        isTrailingHit!:Bool = false,
        isInside!:Bool = false
    ) {
        this.hitInfo = hitInfo;
        this.isTrailingHit = isTrailingHit;
        this.isInside = isInside;
    }
}
/**
*  @brief 命中测试度量结果文本包装
*/
public class HitTestMetricsTxtPck{
    public var hitInfo:HitTestMetrics;
    public var point:FPoint;
    public init(
        hitInfo!:HitTestMetrics = HitTestMetrics(),
        point!:FPoint = FPoint()
    ) {
        this.hitInfo = hitInfo;
        this.point = point;
    }
}
/**
*  @brief 行距
*/
public class LineSpacing{
    public var lineSpacingMethod:LineSpacingMethod
    public var lineSpacing:Float32
    public var baseline:Float32
    public init(
        lineSpacingMethod!:LineSpacingMethod = LineSpacingMethod.Default,
        lineSpacing!:Float32 = 0.0,
        baseline!:Float32 = 0.0
    ) {
        this.lineSpacingMethod = lineSpacingMethod;
        this.lineSpacing = lineSpacing;
        this.baseline = baseline;
    }
}

/**
*  @brief 局部字体权重
*/
public class RangeFontWeight{
    public var weight:FontWeight;
    public var range:TextRange;
    public init(
        weight!:FontWeight = FontWeight.Normal,
        range!:TextRange = TextRange()
    ) {
        this.weight = weight;
        this.range = range;
    }
}
/**
*  @brief 局部字体拉伸
*/
public class RangeFontStretch{
    public var stretch:FontStretch;
    public var range:TextRange;
    public init(
        stretch!:FontStretch = FontStretch.Normal,
        range!:TextRange = TextRange()
    ) {
        this.stretch = stretch;
        this.range = range;
    }
}
/**
*  @brief 局部字体风格
*/
public class RangeFontStyle{
    public var style:FontStyle;
    public var range:TextRange;
    public init(
        style!:FontStyle = FontStyle.Normal,
        range!:TextRange = TextRange()
    ) {
        this.style = style;
        this.range = range;
    }
}
/**
*  @brief 局部内联对象
*/
public class RangeInlineObj{
    public var obj:Option<TextInlineObj>;
    public var range:TextRange;
    public init(
        obj!:Option<TextInlineObj> = Option<TextInlineObj>.None,
        range!:TextRange = TextRange()
    ) {
        this.obj = obj;
        this.range = range;
    }
}
/**
*  @brief 局部区域名称
*/
public class RangeName{
    public var name:String;
    public var range:TextRange;
    public init(
        name!:String = "",
        range!:TextRange = TextRange()
    ) {
        this.name = name;
        this.range = range;
    }
}
/**
*  @brief 局部文本大小
*/
public class RangeTextSize{
    public var size:Float32;
    public var range:TextRange;
    public init(
        size!:Float32 = 0.0,
        range!:TextRange = TextRange()
    ) {
        this.size = size;
        this.range = range;
    }
}
// ------------------------------------------------------------------------------------------------------------------------------------ RGF-DW库 (IDWriteTextLayout) 文本布局对象

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetInlineObject(textLayoutClass:Layout,object:InlineObj,startPosition:UInt32,length:UInt32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMetrics(textLayoutClass:Layout,metrics:CPointer<TextMetrics_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutDetermineMinWidth(textLayoutClass:Layout,minWidth:CPointer<Float32>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetClusterMetrics(textLayoutClass:Layout,clusterMetrics:CPointer<ClusterMetrics_>,maxClusterCount:UInt32,actualClusterCount:CPointer<UInt32>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLineMetrics(textLayoutClass:Layout,lineMetrics:CPointer<LineMetrics_>,maxLineCount:UInt32,actualLineCount:CPointer<UInt32>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMaxWidth(textLayoutClass:Layout):Float32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMaxHeight(textLayoutClass:Layout):Float32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetMaxWidth(textLayoutClass:Layout,maxWidth:Float32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetMaxHeight(textLayoutClass:Layout,maxHeight:Float32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetOverhangMetrics(textLayoutClass:Layout,overhangs:CPointer<OverhangMetrics_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetStrikethrough(textLayoutClass:Layout,currentPosition:UInt32,hasStrikethrough:CPointer<Bool>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetUnderline(textLayoutClass:Layout,currentPosition:UInt32,hasUnderline:CPointer<Bool>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestPoint(textLayoutClass:Layout,pointX:Float32,pointY:Float32,isTrailingHit:CPointer<Bool>,isInside:CPointer<Bool>,hitTestMetrics:CPointer<HitTestMetrics_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestTextPosition(textLayoutClass:Layout,textPosition:UInt32,isTrailingHit:Bool,pointX:CPointer<Float32>,pointY:CPointer<Float32>,hitTestMetrics:CPointer<HitTestMetrics_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestTextRange(textLayoutClass:Layout,textPosition:UInt32,textLength:UInt32,originX:Float32,originY:Float32,hitTestMetrics:CPointer<HitTestMetrics_>,maxHitTestMetricsCount:UInt32,actualHitTestMetricsCount:CPointer<UInt32>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetStrikethrough(textLayoutClass:Layout,hasStrikethrough:Bool,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetUnderline(textLayoutClass:Layout,hasUnderline:Bool,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontFamilyName(textLayoutClass:Layout,currentPosition:UInt32,fontFamilyName:CPointer<WCHAR>,nameSize:UInt32,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontFamilyNameLength(textLayoutClass:Layout,currentPosition:UInt32,nameLength:CPointer<UInt32>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontSize(textLayoutClass:Layout,currentPosition:UInt32,fontSize:CPointer<Float32>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontStretch(textLayoutClass:Layout,currentPosition:UInt32,fontStretch:CPointer<UInt8>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontStyle(textLayoutClass:Layout,currentPosition:UInt32,fontStyle:CPointer<UInt8>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontWeight(textLayoutClass:Layout,currentPosition:UInt32,fontWeight:CPointer<UInt16>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetInlineObject(textLayoutClass:Layout,currentPosition:UInt32,inlineObject:CPointer<InlineObj>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLocaleName(textLayoutClass:Layout,currentPosition:UInt32,localeName:CPointer<WCHAR>,nameSize:UInt32,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLocaleNameLength(textLayoutClass:Layout,currentPosition:UInt32,nameLength:CPointer<UInt32>,textRange:CPointer<TextRange_>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontFamilyName(textLayoutClass:Layout,fontFamilyName:CPointer<WCHAR>,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontSize(textLayoutClass:Layout,fontSize:Float32,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontStretch(textLayoutClass:Layout,fontStretch:UInt8,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontStyle(textLayoutClass:Layout,fontStyle:UInt8,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontWeight(textLayoutClass:Layout,fontWeight:UInt16,textRange:TextRange_):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetLocaleName(textLayoutClass:Layout,localeName:CPointer<WCHAR>,textRange:TextRange_):Bool

// ------------------------------------------------------------------------------------------------------------------------------------ RGF-DW库 (IDWriteTextFormat) 文本版式对象

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFlowDirection(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontFamilyName(textFormatClass:Format,fontFamilyName:CPointer<WCHAR>,nameSize:UInt32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontFamilyNameLength(textFormatClass:Format):UInt32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontSize(textFormatClass:Format):Float32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontStretch(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontStyle(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontWeight(textFormatClass:Format):UInt16
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetIncrementalTabStop(textFormatClass:Format):Float32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLineSpacing(textFormatClass:Format,lineSpacingMethod:CPointer<UInt8>,lineSpacing:CPointer<Float32>,baseline:CPointer<Float32>):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLocaleName(textFormatClass:Format,localeName:CPointer<WCHAR>,nameSize:UInt32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLocaleNameLength(textFormatClass:Format):UInt32
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetParagraphAlignment(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetReadingDirection(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetTextAlignment(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetWordWrapping(textFormatClass:Format):UInt8
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetFlowDirection(textFormatClass:Format,flowDirection:UInt8):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetIncrementalTabStop(textFormatClass:Format,incrementalTabStop:Float32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetLineSpacing(textFormatClass:Format,lineSpacingMethod:UInt8,lineSpacing:Float32,baseline:Float32):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetParagraphAlignment(textFormatClass:Format,paragraphAlignment:UInt8):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetReadingDirection(textFormatClass:Format,readingDirection:UInt8):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetTextAlignment(textFormatClass:Format,textAlignment:UInt8):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetWordWrapping(textFormatClass:Format,wordWrapping:UInt8):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatSetTrimming(textFormatClass:Format,trimmingOptions:CPointer<Trimming_>,trimmingSign:InlineObj):Bool
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiTxtFormatGetTrimming(textFormatClass:Format,trimmingOptions:CPointer<Trimming_>,trimmingSign:CPointer<InlineObj>):Bool



