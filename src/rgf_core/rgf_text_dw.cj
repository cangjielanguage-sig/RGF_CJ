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
import rgf.rgf_core.win_def.*

public enum RgfTxtFlowDirection{
    |TopToBottom
    |BottomToTop
    |LeftToRight
    |RightToLeft
    internal const static func num2e(num:UInt8):RgfTxtFlowDirection{
        return match (num) {
            case 0u8 => TopToBottom
            case 1u8 => BottomToTop
            case 2u8 => LeftToRight
            case _ => RightToLeft
        }
    }
    internal const static func e2Num(tk:RgfTxtFlowDirection):UInt8{
        return match (tk) {
            case TopToBottom => 0u8
            case BottomToTop => 1u8
            case LeftToRight => 2u8
            case RightToLeft => 3u8
        }
    }
}
public enum RgfTxtRenderingMode{
    |Default
    |Aliased
    |GdiClassic
    |GdiNatural
    |Natural
    |NaturalSymmetric
    |Outline
    internal const static func num2e(num:UInt8):RgfTxtRenderingMode{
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
    internal const static func e2Num(tk:RgfTxtRenderingMode):UInt8{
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
public enum RgfTxtFontWeight{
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
    internal const static func num2e(num:UInt16):RgfTxtFontWeight{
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
    internal const static func e2Num(tk:RgfTxtFontWeight):UInt16{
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
public enum RgfTxtFontStyle{
    |Normal
    |Oblique
    |Italic
    internal const static func num2e(num:UInt8):RgfTxtFontStyle{
        return match (num) {
            case 0u8 => Normal
            case 1u8 => Oblique
            case _ => Italic
        }
    }
    internal const static func e2Num(tk:RgfTxtFontStyle):UInt8{
        return match (tk) {
            case Normal => 0u8
            case Oblique => 1u8
            case Italic => 2u8
        }
    }
}
public enum RgfTxtFontStretch{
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
    internal const static func num2e(num:UInt8):RgfTxtFontStretch{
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
    internal const static func e2Num(tk:RgfTxtFontStretch):UInt8{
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
public enum RgfTxtLineSpacingMethod{
    |Default
    |Uniform
    |Proportional
    internal const static func num2e(num:UInt8):RgfTxtLineSpacingMethod{
        return match (num) {
            case 0u8 => Default
            case 1u8 => Uniform
            case _ => Proportional
        }
    }
    internal const static func e2Num(tk:RgfTxtLineSpacingMethod):UInt8{
        return match (tk) {
            case Default => 0u8
            case Uniform => 1u8
            case Proportional => 2u8
        }
    }
}
public enum RgfTxtParagraphAlignment{
    |Near
    |Far
    |Center
    internal const static func num2e(num:UInt8):RgfTxtParagraphAlignment{
        return match (num) {
            case 0u8 => Near
            case 1u8 => Far
            case _ => Center
        }
    }
    internal const static func e2Num(tk:RgfTxtParagraphAlignment):UInt8{
        return match (tk) {
            case Near => 0u8
            case Far => 1u8
            case Center => 2u8
        }
    }
}
public enum RgfTxtReadingDirection{
    |LeftToRight
    |RightToLeft
    |TopToBottom
    |BottomToTop
    internal const static func num2e(num:UInt8):RgfTxtReadingDirection{
        return match (num) {
            case 0u8 => LeftToRight
            case 1u8 => RightToLeft
            case 2u8 => TopToBottom
            case _ => BottomToTop
        }
    }
    internal const static func e2Num(tk:RgfTxtReadingDirection):UInt8{
        return match (tk) {
            case LeftToRight => 0u8
            case RightToLeft => 1u8
            case TopToBottom => 2u8
            case BottomToTop => 3u8
        }
    }
}
public enum RgfTxtTextAlignment{
    |Leading
    |Trailing
    |Center
    |Justified
    internal const static func num2e(num:UInt8):RgfTxtTextAlignment{
        return match (num) {
            case 0u8 => Leading
            case 1u8 => Trailing
            case 2u8 => Center
            case _ => Justified
        }
    }
    internal const static func e2Num(tk:RgfTxtTextAlignment):UInt8{
        return match (tk) {
            case Leading => 0u8
            case Trailing => 1u8
            case Center => 2u8
            case Justified => 3u8
        }
    }
}
public enum RgfTxtWordWrapping{
    |Wrap
    |NoWrap
    |EmergencyBreak
    |WholeWord
    |Character
    internal const static func num2e(num:UInt8):RgfTxtWordWrapping{
        return match (num) {
            case 0u8 => Wrap
            case 1u8 => NoWrap
            case 2u8 => EmergencyBreak
            case 3u8 => WholeWord
            case _ => Character
        }
    }
    internal const static func e2Num(tk:RgfTxtWordWrapping):UInt8{
        return match (tk) {
            case Wrap => 0u8
            case NoWrap => 1u8
            case EmergencyBreak => 2u8
            case WholeWord => 3u8
            case Character => 4u8
        }
    }
}
public enum RgfTxtTrimmingGranularity{
    |None
    |Character
    |Word
    internal const static func num2e(num:UInt8):RgfTxtTrimmingGranularity{
        return match (num) {
            case 0u8 => None
            case 1u8 => Character
            case _ => Word
        }
    }
    internal const static func e2Num(tk:RgfTxtTrimmingGranularity):UInt8{
        return match (tk) {
            case None => 0u8
            case Character => 1u8
            case Word => 2u8
        }
    }
}

@C
internal struct RgfTxtTextMetrics_{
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
    internal func toClass():RgfTxtTextMetrics{
        return RgfTxtTextMetrics(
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
public class RgfTxtTextMetrics{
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
    internal func toStruct():RgfTxtTextMetrics_{
        return RgfTxtTextMetrics_(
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
@C
internal struct RgfTxtClusterMetrics_{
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
    internal func toClass():RgfTxtClusterMetrics{
        return RgfTxtClusterMetrics(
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
public class RgfTxtClusterMetrics{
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
    internal func toStruct():RgfTxtClusterMetrics_{
        return RgfTxtClusterMetrics_(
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
internal struct RgfTxtLineMetrics_{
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
    internal func toClass():RgfTxtLineMetrics{
        return RgfTxtLineMetrics(
            length:this.length,
            trailingWhitespaceLength:this.trailingWhitespaceLength,
            newlineLength:this.newlineLength,
            height:this.height,
            baseline:this.baseline,
            isTrimmed:this.isTrimmed,
        )
    }
}
public class RgfTxtLineMetrics{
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
    internal func toStruct():RgfTxtLineMetrics_{
        return RgfTxtLineMetrics_(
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
internal struct RgfTxtOverhangMetrics_{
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
    internal func toClass():RgfTxtOverhangMetrics{
        return RgfTxtOverhangMetrics(
            left:this.left,
            top:this.top,
            right:this.right,
            bottom:this.bottom
        )
    }
}
public class RgfTxtOverhangMetrics{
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
    internal func toStruct():RgfTxtOverhangMetrics_{
        return RgfTxtOverhangMetrics_(
            left:this.left,
            top:this.top,
            right:this.right,
            bottom:this.bottom
        )
    }
}
@C
internal struct RgfTxtTextRange_{
    public var startPosition:UInt32;
    public var length:UInt32;
    public init(
        startPosition!:UInt32 = 0,
        length!:UInt32 = 0
    ) {
        this.startPosition = startPosition;
        this.length = length;
    }
    internal func toClass():RgfTxtTextRange{
        return RgfTxtTextRange(
            startPosition:this.startPosition,
            length:this.length
        )
    }
}
public class RgfTxtTextRange{
    public let startPosition:UInt32;
    public let length:UInt32;
    const public init(
        startPosition!:UInt32 = 0,
        length!:UInt32 = 0
    ) {
        this.startPosition = startPosition;
        this.length = length;
    }
    internal func toStruct():RgfTxtTextRange_{
        return RgfTxtTextRange_(
            startPosition:this.startPosition,
            length:this.length
        )
    }
}
@C
internal struct RgfTxtHitTestMetrics_{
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
    internal func toClass():RgfTxtHitTestMetrics{
        return RgfTxtHitTestMetrics(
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
public class RgfTxtHitTestMetrics{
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
    internal func toStruct():RgfTxtHitTestMetrics_{
        return RgfTxtHitTestMetrics_(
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
@C
internal struct RgfTxtTrimming_{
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
    internal func toClass():RgfTxtTrimming{
        return RgfTxtTrimming(
            granularity:RgfTxtTrimmingGranularity.num2e(UInt8(granularity)),
            delimiter:Rune(delimiter),
            delimiterCount:delimiterCount
        )
    }
}
public class RgfTxtTrimming{
    public let granularity:RgfTxtTrimmingGranularity;
    public let delimiter:Rune;
    public let delimiterCount:UInt32;
    const public init(
        granularity!:RgfTxtTrimmingGranularity = RgfTxtTrimmingGranularity.None,
        delimiter!:Rune = r"\0",
        delimiterCount!:UInt32 = 0
    ) {
        this.granularity = granularity;
        this.delimiter = delimiter;
        this.delimiterCount = delimiterCount;
    }
    internal func toStruct():RgfTxtTrimming_{
        return RgfTxtTrimming_(
            granularity:UInt32(RgfTxtTrimmingGranularity.e2Num(granularity)),
            delimiter:UInt32(delimiter),
            delimiterCount:delimiterCount
        )
    }
}
public class RgfTxtTrimmingPck{
    public let trimmingOptions:RgfTxtTrimming
    public let trimmingSign:Option<TextInlineObj>
    const public init(
        trimmingOptions!:RgfTxtTrimming = RgfTxtTrimming(),
        trimmingSign!:Option<TextInlineObj> = Option<TextInlineObj>.None
    ) {
        this.trimmingOptions = trimmingOptions;
        this.trimmingSign = trimmingSign;
    }
}

public class RgfTxtHitTestMetricsPosPck{
    public let hitInfo:RgfTxtHitTestMetrics;
    public let isTrailingHit:Bool;
    public let isInside:Bool;
    const public init(
        hitInfo!:RgfTxtHitTestMetrics = RgfTxtHitTestMetrics(),
        isTrailingHit!:Bool = false,
        isInside!:Bool = false
    ) {
        this.hitInfo = hitInfo;
        this.isTrailingHit = isTrailingHit;
        this.isInside = isInside;
    }
}
public class RgfTxtHitTestMetricsTxtPck{
    public var hitInfo:RgfTxtHitTestMetrics;
    public var point:RgfFPoint;
    public init(
        hitInfo!:RgfTxtHitTestMetrics = RgfTxtHitTestMetrics(),
        point!:RgfFPoint = RgfFPoint()
    ) {
        this.hitInfo = hitInfo;
        this.point = point;
    }
}
public class RgfTxtLineSpacing{
    public var lineSpacingMethod:RgfTxtLineSpacingMethod
    public var lineSpacing:Float32
    public var baseline:Float32
    public init(
        lineSpacingMethod!:RgfTxtLineSpacingMethod = RgfTxtLineSpacingMethod.Default,
        lineSpacing!:Float32 = 0.0,
        baseline!:Float32 = 0.0
    ) {
        this.lineSpacingMethod = lineSpacingMethod;
        this.lineSpacing = lineSpacing;
        this.baseline = baseline;
    }
}


public class RgfTxtRangeFontWeight{
    public var weight:RgfTxtFontWeight;
    public var range:RgfTxtTextRange;
    public init(
        weight!:RgfTxtFontWeight = RgfTxtFontWeight.Normal,
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.weight = weight;
        this.range = range;
    }
}
public class RgfTxtRangeFontStretch{
    public var stretch:RgfTxtFontStretch;
    public var range:RgfTxtTextRange;
    public init(
        stretch!:RgfTxtFontStretch = RgfTxtFontStretch.Normal,
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.stretch = stretch;
        this.range = range;
    }
}
public class RgfTxtRangeFontStyle{
    public var style:RgfTxtFontStyle;
    public var range:RgfTxtTextRange;
    public init(
        style!:RgfTxtFontStyle = RgfTxtFontStyle.Normal,
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.style = style;
        this.range = range;
    }
}
public class RgfTxtRangeInlineObj{
    public var obj:Option<TextInlineObj>;
    public var range:RgfTxtTextRange;
    public init(
        obj!:Option<TextInlineObj> = Option<TextInlineObj>.None,
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.obj = obj;
        this.range = range;
    }
}
public class RgfTxtRangeName{
    public var name:String;
    public var range:RgfTxtTextRange;
    public init(
        name!:String = "",
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.name = name;
        this.range = range;
    }
}
public class RgfTxtRangeTextSize{
    public var size:Float32;
    public var range:RgfTxtTextRange;
    public init(
        size!:Float32 = 0.0,
        range!:RgfTxtTextRange = RgfTxtTextRange()
    ) {
        this.size = size;
        this.range = range;
    }
}
// ------------------------------------------------------------------------------------------------------------------------------------ RGF-DW库 (IDWriteTextLayout) 文本布局对象

@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetInlineObject(textLayoutClass:RgfTxtLayout,object:RgfTxtInlineObj,startPosition:UInt32,length:UInt32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMetrics(textLayoutClass:RgfTxtLayout,metrics:CPointer<RgfTxtTextMetrics_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutDetermineMinWidth(textLayoutClass:RgfTxtLayout,minWidth:CPointer<Float32>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetClusterMetrics(textLayoutClass:RgfTxtLayout,clusterMetrics:CPointer<RgfTxtClusterMetrics_>,maxClusterCount:UInt32,actualClusterCount:CPointer<UInt32>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLineMetrics(textLayoutClass:RgfTxtLayout,lineMetrics:CPointer<RgfTxtLineMetrics_>,maxLineCount:UInt32,actualLineCount:CPointer<UInt32>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMaxWidth(textLayoutClass:RgfTxtLayout):Float32
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetMaxHeight(textLayoutClass:RgfTxtLayout):Float32
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetMaxWidth(textLayoutClass:RgfTxtLayout,maxWidth:Float32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetMaxHeight(textLayoutClass:RgfTxtLayout,maxHeight:Float32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetOverhangMetrics(textLayoutClass:RgfTxtLayout,overhangs:CPointer<RgfTxtOverhangMetrics_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetStrikethrough(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,hasStrikethrough:CPointer<Bool>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetUnderline(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,hasUnderline:CPointer<Bool>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestPoint(textLayoutClass:RgfTxtLayout,pointX:Float32,pointY:Float32,isTrailingHit:CPointer<Bool>,isInside:CPointer<Bool>,hitTestMetrics:CPointer<RgfTxtHitTestMetrics_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestTextPosition(textLayoutClass:RgfTxtLayout,textPosition:UInt32,isTrailingHit:Bool,pointX:CPointer<Float32>,pointY:CPointer<Float32>,hitTestMetrics:CPointer<RgfTxtHitTestMetrics_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutHitTestTextRange(textLayoutClass:RgfTxtLayout,textPosition:UInt32,textLength:UInt32,originX:Float32,originY:Float32,hitTestMetrics:CPointer<RgfTxtHitTestMetrics_>,maxHitTestMetricsCount:UInt32,actualHitTestMetricsCount:CPointer<UInt32>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetStrikethrough(textLayoutClass:RgfTxtLayout,hasStrikethrough:Bool,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetUnderline(textLayoutClass:RgfTxtLayout,hasUnderline:Bool,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontFamilyName(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,fontFamilyName:CPointer<WCHAR>,nameSize:UInt32,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontFamilyNameLength(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,nameLength:CPointer<UInt32>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontSize(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,fontSize:CPointer<Float32>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontStretch(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,fontStretch:CPointer<UInt8>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontStyle(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,fontStyle:CPointer<UInt8>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetFontWeight(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,fontWeight:CPointer<UInt16>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetInlineObject(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,inlineObject:CPointer<RgfTxtInlineObj>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLocaleName(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,localeName:CPointer<WCHAR>,nameSize:UInt32,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutGetLocaleNameLength(textLayoutClass:RgfTxtLayout,currentPosition:UInt32,nameLength:CPointer<UInt32>,textRange:CPointer<RgfTxtTextRange_>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontFamilyName(textLayoutClass:RgfTxtLayout,fontFamilyName:CPointer<WCHAR>,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontSize(textLayoutClass:RgfTxtLayout,fontSize:Float32,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontStretch(textLayoutClass:RgfTxtLayout,fontStretch:UInt8,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontStyle(textLayoutClass:RgfTxtLayout,fontStyle:UInt8,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetFontWeight(textLayoutClass:RgfTxtLayout,fontWeight:UInt16,textRange:RgfTxtTextRange_):Bool
@CallingConv[STDCALL]
foreign func rApiTxtLayoutSetLocaleName(textLayoutClass:RgfTxtLayout,localeName:CPointer<WCHAR>,textRange:RgfTxtTextRange_):Bool

// ------------------------------------------------------------------------------------------------------------------------------------ RGF-DW库 (IDWriteTextFormat) 文本版式对象

@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFlowDirection(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontFamilyName(textFormatClass:RgfTxtFormat,fontFamilyName:CPointer<WCHAR>,nameSize:UInt32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontFamilyNameLength(textFormatClass:RgfTxtFormat):UInt32
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontSize(textFormatClass:RgfTxtFormat):Float32
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontStretch(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontStyle(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetFontWeight(textFormatClass:RgfTxtFormat):UInt16
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetIncrementalTabStop(textFormatClass:RgfTxtFormat):Float32
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLineSpacing(textFormatClass:RgfTxtFormat,lineSpacingMethod:CPointer<UInt8>,lineSpacing:CPointer<Float32>,baseline:CPointer<Float32>):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLocaleName(textFormatClass:RgfTxtFormat,localeName:CPointer<WCHAR>,nameSize:UInt32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetLocaleNameLength(textFormatClass:RgfTxtFormat):UInt32
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetParagraphAlignment(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetReadingDirection(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetTextAlignment(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetWordWrapping(textFormatClass:RgfTxtFormat):UInt8
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetFlowDirection(textFormatClass:RgfTxtFormat,flowDirection:UInt8):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetIncrementalTabStop(textFormatClass:RgfTxtFormat,incrementalTabStop:Float32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetLineSpacing(textFormatClass:RgfTxtFormat,lineSpacingMethod:UInt8,lineSpacing:Float32,baseline:Float32):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetParagraphAlignment(textFormatClass:RgfTxtFormat,paragraphAlignment:UInt8):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetReadingDirection(textFormatClass:RgfTxtFormat,readingDirection:UInt8):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetTextAlignment(textFormatClass:RgfTxtFormat,textAlignment:UInt8):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetWordWrapping(textFormatClass:RgfTxtFormat,wordWrapping:UInt8):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatSetTrimming(textFormatClass:RgfTxtFormat,trimmingOptions:CPointer<RgfTxtTrimming_>,trimmingSign:RgfTxtInlineObj):Bool
@CallingConv[STDCALL]
foreign func rApiTxtFormatGetTrimming(textFormatClass:RgfTxtFormat,trimmingOptions:CPointer<RgfTxtTrimming_>,trimmingSign:CPointer<RgfTxtInlineObj>):Bool



