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
import std.collection.{ArrayList}

public open class TextCore <: RgfSfcSubObjBase{
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.TextCore)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.TextCore)
    }
}
public open class TextInlineObj <: RgfSfcSubObjBase{
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.TextInlineObj)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.TextInlineObj)
    }
}
public open class TextFormat <: RgfSfcSubObjBase{
    internal var inlineObj:Option<TextInlineObj> = Option.None
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.TextFormat)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.TextFormat)
    }
    internal init(oPtr:CPointer<Unit>,oType:RgfSfcSubObjType){
        super(oPtr,oType)
    }
    // 获取/设置文字流方向
    public func getFlowDirection():RgfTxtFlowDirection{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ RgfTxtFlowDirection.num2e(rApiTxtFormatGetFlowDirection(objPtr)) } 
    }
    public func setFlowDirection(flowDirection:RgfTxtFlowDirection):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetFlowDirection(objPtr,RgfTxtFlowDirection.e2Num(flowDirection)) } 
    }
    // 获取字体族名
    public func getFontFamilyName():String{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let stringLen:UInt32 = unsafe{ rApiTxtFormatGetFontFamilyNameLength(objPtr) }
        if(stringLen > 0){
            let wcharStr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(stringLen)) }
            unsafe{ rApiTxtFormatGetFontFamilyName(objPtr,wcharStr,stringLen) }
            unsafe{ wcharStr.write(Int64(stringLen - 1),0) }
            let retv:String = unsafe{ rgfWcharStrToCharStr(wcharStr) } 
            unsafe{ LibC.free<WCHAR>(wcharStr) }
            return retv
        }else{
            return ""
        }
    }
    // 获取字体尺寸(DPI单位)
    public func getFontSize():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatGetFontSize(objPtr) } 
    }
    // 获取字体延展
    public func getFontStretch():RgfTxtFontStretch{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtFontStretch.num2e(unsafe{ rApiTxtFormatGetFontStretch(objPtr) } )  
    }
    // 获取字体风格
    public func getFontStyle():RgfTxtFontStyle{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtFontStyle.num2e(unsafe{ rApiTxtFormatGetFontStyle(objPtr) } )
    }
    // 获取字体权重
    public func getFontWeight():RgfTxtFontWeight{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtFontWeight.num2e(unsafe{ rApiTxtFormatGetFontWeight(objPtr) })
    }
    // 获取/设置增量制表位值
    public func getIncrementalTabStop():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatGetIncrementalTabStop(objPtr) } 
    }
    public func setIncrementalTabStop(incrementalTabStop:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetIncrementalTabStop(objPtr,incrementalTabStop) } 
    }
    // 获取/设置行间距
    public func getLineSpacing():Option<RgfTxtLineSpacing>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let lineSpacingMethod:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let lineSpacing:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let baseline:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        if(unsafe{ rApiTxtFormatGetLineSpacing(objPtr,lineSpacingMethod,lineSpacing,baseline) }){
            let retv:RgfTxtLineSpacing = RgfTxtLineSpacing(
                lineSpacingMethod:RgfTxtLineSpacingMethod.num2e(unsafe{ lineSpacingMethod.read() }),
                lineSpacing:unsafe{ lineSpacing.read() },
                baseline:unsafe{ baseline.read() }
            )
            unsafe{ 
                LibC.free(lineSpacingMethod)
                LibC.free(lineSpacing)
                LibC.free(baseline)
            }
            return retv
        }else{
            unsafe{ 
                LibC.free(lineSpacingMethod)
                LibC.free(lineSpacing)
                LibC.free(baseline)
            }
            return Option<RgfTxtLineSpacing>.None
        }
    }
    public func setLineSpacing(lineSpacingMethod:RgfTxtLineSpacingMethod,lineSpacing:Float32,baseline:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetLineSpacing(objPtr,RgfTxtLineSpacingMethod.e2Num(lineSpacingMethod),lineSpacing,baseline) } 
    }
    public func setLineSpacing(lineSpacin:RgfTxtLineSpacing):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetLineSpacing(objPtr,RgfTxtLineSpacingMethod.e2Num(lineSpacin.lineSpacingMethod),lineSpacin.lineSpacing,lineSpacin.baseline) } 
    }
    // 获取区域设置名
    public func getLocaleName():String{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let stringLen:UInt32 = unsafe{ rApiTxtFormatGetLocaleNameLength(objPtr) } + 1
        if(stringLen > 0){
            let wcharStr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(stringLen)) }
            unsafe{ rApiTxtFormatGetLocaleName(objPtr,wcharStr,stringLen) }
            unsafe{ wcharStr.write(Int64(stringLen - 1),0) }
            let retv:String = unsafe{ rgfWcharStrToCharStr(wcharStr) } 
            unsafe{ LibC.free<WCHAR>(wcharStr) }
            return retv
        }else{
            return ""
        }
    }
    // 获取/设置当前段落对齐选项
    public func getParagraphAlignment():RgfTxtParagraphAlignment{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtParagraphAlignment.num2e(unsafe{ rApiTxtFormatGetParagraphAlignment(objPtr) } ) 
    }
    public func setParagraphAlignment(paragraphAlignment:RgfTxtParagraphAlignment):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetParagraphAlignment(objPtr,RgfTxtParagraphAlignment.e2Num(paragraphAlignment)) }
    }
    // 获取/设置阅读方向
    public func getReadingDirection():RgfTxtReadingDirection{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtReadingDirection.num2e(unsafe{ rApiTxtFormatGetReadingDirection(objPtr) })
    }
    public func setReadingDirection(readingDirection:RgfTxtReadingDirection):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetReadingDirection(objPtr,RgfTxtReadingDirection.e2Num(readingDirection)) }
    }
    // 获取/设置文本对齐
    public func getTextAlignment():RgfTxtTextAlignment{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtTextAlignment.num2e(unsafe{ rApiTxtFormatGetTextAlignment(objPtr) })
    }
    public func setTextAlignment(textAlignment:RgfTxtTextAlignment):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetTextAlignment(objPtr,RgfTxtTextAlignment.e2Num(textAlignment)) }
    }
    // 获取/设置换行选项
    public func getWordWrapping():RgfTxtWordWrapping{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfTxtWordWrapping.num2e(unsafe{ rApiTxtFormatGetWordWrapping(objPtr) })
    }
    public func setWordWrapping(wordWrapping:RgfTxtWordWrapping):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiTxtFormatSetWordWrapping(objPtr,RgfTxtWordWrapping.e2Num(wordWrapping)) }
    }
    // 获取/设置行修整内联对象
    public func setTrimming(trimmingOptions:RgfTxtTrimming,trimmingSign:Option<TextInlineObj>):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTrimming_> = unsafe{ LibC.malloc<RgfTxtTrimming_>() }
        unsafe { cache.write(trimmingOptions.toStruct()) }
        if(unsafe{ rApiTxtFormatSetTrimming(objPtr,cache,if(trimmingSign.isSome()){ trimmingSign.getOrThrow().objPtr }else{ RgfTxtInlineObj() }) }){
            inlineObj = trimmingSign
            unsafe{ 
                LibC.free(cache)
            }
            return true
        }else{
            unsafe{ 
                LibC.free(cache)
            }
            return false
        }
    }
    public func setTrimming(trimming:RgfTxtTrimmingPck):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTrimming_> = unsafe{ LibC.malloc<RgfTxtTrimming_>() }
        unsafe { cache.write(trimming.trimmingOptions.toStruct()) }
        if(unsafe{ rApiTxtFormatSetTrimming(objPtr,cache,if(trimming.trimmingSign.isSome()){ trimming.trimmingSign.getOrThrow().objPtr }else{ RgfTxtInlineObj() }) }){
            inlineObj = trimming.trimmingSign
            unsafe{ 
                LibC.free(cache)
            }
            return true
        }else{
            unsafe{ 
                LibC.free(cache)
            }
            return false
        }
    }
    public func getTrimming():Option<RgfTxtTrimmingPck>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTrimming_> = unsafe{ LibC.malloc<RgfTxtTrimming_>() }
        let sign:CPointer<RgfTxtInlineObj> = unsafe{ LibC.malloc<RgfTxtInlineObj>() }
        if(unsafe{ rApiTxtFormatGetTrimming(objPtr,cache,sign) }){
            let inlineObj:RgfTxtInlineObj = unsafe { sign.read() }
            let retv:RgfTxtTrimmingPck = RgfTxtTrimmingPck(
                trimmingOptions:unsafe{ cache.read().toClass() },
                trimmingSign:if(inlineObj.isNull()){ Option<TextInlineObj>.None } else { TextInlineObj(inlineObj) }
            )
            unsafe{ 
                LibC.free(cache)
                LibC.free(sign)
            }
            return retv
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(sign)
            }
            return Option<RgfTxtTrimmingPck>.None
        }
    }
}
public open class TextLayout <: TextFormat{
    var content:String
    var lins:Int64
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.TextLayout)
        content = ""
        lins = 0
    }
    internal func initCall(str:String){
        content = str
        // 计算行数
        lins = content.count("\n") + 1;
    }
    internal init(oPtr:CPointer<Unit>,str:String){
        super(oPtr,RgfSfcSubObjType.TextLayout)
        content = str
        // 计算行数
        lins = content.count("\n") + 1;
    }
    // 获取/设置字体权重
    public func getFontWeight(currentPosition:UInt32):Option<RgfTxtRangeFontWeight>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontWeight:CPointer<UInt16> = unsafe{ LibC.malloc<UInt16>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontWeight(objPtr,currentPosition,fontWeight,textRange) }){
            let retv:RgfTxtRangeFontWeight = RgfTxtRangeFontWeight(
                weight:RgfTxtFontWeight.num2e(unsafe{fontWeight.read()}),
                range:unsafe{textRange.read()}.toClass()
            )
            unsafe{
                LibC.free(fontWeight)
                LibC.free(textRange)
            }
            return retv
        }else{
            unsafe{
                LibC.free(fontWeight)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeFontWeight>.None
        }
    }
    public func setFontWeight(fontWeight:RgfTxtFontWeight,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontWeight(objPtr,RgfTxtFontWeight.e2Num(fontWeight),textRange.toStruct()) } 
    }
    // 获取/设置区域名
    public func getLocaleName(currentPosition:UInt32):Option<RgfTxtRangeName>{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let nameLength:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(!unsafe{ rApiTxtLayoutGetLocaleNameLength(objPtr,currentPosition,nameLength,textRange) }){
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeName>.None
        }
        if(unsafe{nameLength.read() > 0}){
            let nameSize:UInt32 = unsafe{nameLength.read()} + 1
            let localeName:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(nameSize)) }
            if(unsafe{ rApiTxtLayoutGetLocaleName(objPtr,currentPosition,localeName,nameSize,textRange) }){
                unsafe{ localeName.write(Int64(nameSize - 1),0) }
                let retv:RgfTxtRangeName = RgfTxtRangeName(
                    name:unsafe{ rgfWcharStrToCharStr(localeName) },
                    range:unsafe{ textRange.read() }.toClass()
                )
                unsafe{
                    LibC.free(nameLength)
                    LibC.free(textRange)
                    LibC.free(localeName)
                }
                return retv
            }else{
                unsafe{
                    LibC.free(nameLength)
                    LibC.free(textRange)
                    LibC.free(localeName)
                }
                return Option<RgfTxtRangeName>.None
            }
        }else{
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeName>.None
        }
    }
    public func setLocaleName(localeName:String,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let localeNameC:CPointer<WCHAR> = unsafe{ rgfStrToWcharStr(localeName) }
        let retv:Bool = unsafe{ rApiTxtLayoutSetLocaleName(objPtr,localeNameC,textRange.toStruct()) } 
        unsafe{
            rgfFree(CPointer<Unit>(localeNameC))
        }
        return retv
    }
    // 获取/设置字体族名
    public func getFontFamilyName(currentPosition:UInt32):Option<RgfTxtRangeName>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let nameLength:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(!unsafe{ rApiTxtLayoutGetFontFamilyNameLength(objPtr,currentPosition,nameLength,textRange) }){
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeName>.None
        }
        if(unsafe{nameLength.read() > 0}){
            let nameSize:UInt32 = unsafe{nameLength.read()} + 1
            let fontFamilyName:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(nameSize)) }
            if(unsafe{ rApiTxtLayoutGetFontFamilyName(objPtr,currentPosition,fontFamilyName,nameSize,textRange) }){
                unsafe{ fontFamilyName.write(Int64(nameSize - 1),0) }
                let retv:RgfTxtRangeName = RgfTxtRangeName(
                    name:unsafe{ rgfWcharStrToCharStr(fontFamilyName) },
                    range:unsafe{ textRange.read() }.toClass()
                )
                unsafe{
                    LibC.free(nameLength)
                    LibC.free(textRange)
                    LibC.free(fontFamilyName)
                }
                return retv
            }else{
                unsafe{
                    LibC.free(nameLength)
                    LibC.free(textRange)
                    LibC.free(fontFamilyName)
                }
                return Option<RgfTxtRangeName>.None
            }
        }else{
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeName>.None
        }
    }
    public func setFontFamilyName(fontFamilyName:String,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontFamilyNameC:CPointer<WCHAR> = unsafe{ rgfStrToWcharStr(fontFamilyName) }
        let retv:Bool = unsafe{ rApiTxtLayoutSetFontFamilyName(objPtr,fontFamilyNameC,textRange.toStruct()) } 
        unsafe{
            rgfFree(CPointer<Unit>(fontFamilyNameC))
        }
        return retv
    }
    // 获取/设置 字号
    public func setFontSize(fontSize:Float32,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontSize(objPtr,fontSize,textRange.toStruct()) } 
    }
    public func getFontSize(currentPosition:UInt32):Option<RgfTxtRangeTextSize>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontSize:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontSize(objPtr,currentPosition,fontSize,textRange) }){
            let retv:RgfTxtRangeTextSize = RgfTxtRangeTextSize(
                size:unsafe{fontSize.read()},
                range:unsafe{textRange.read()}.toClass()
            )
            unsafe{
                LibC.free(fontSize)
                LibC.free(textRange)
            }
            return retv
        }else{
            unsafe{
                LibC.free(fontSize)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeTextSize>.None
        }
    }
    // 获取/设置 字体延展
    public func setFontStretch(fontStretch:RgfTxtFontStretch,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontStretch(objPtr,RgfTxtFontStretch.e2Num(fontStretch),textRange.toStruct()) } 
    }
    public func getFontStretch(currentPosition:UInt32):Option<RgfTxtRangeFontStretch>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontStretch:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontStretch(objPtr,currentPosition,fontStretch,textRange) }){
            let retv:RgfTxtRangeFontStretch = RgfTxtRangeFontStretch(
                stretch:RgfTxtFontStretch.num2e(unsafe{fontStretch.read()}),
                range:unsafe{textRange.read()}.toClass()
            )
            unsafe{
                LibC.free(fontStretch)
                LibC.free(textRange)
            }
            return retv
        }else{
            unsafe{
                LibC.free(fontStretch)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeFontStretch>.None
        }
    }
    // 获取/设置 字体风格
    public func setFontStyle(fontStyle:RgfTxtFontStyle,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontStyle(objPtr, RgfTxtFontStyle.e2Num(fontStyle),textRange.toStruct()) } 
    }
    public func getFontStyle(currentPosition:UInt32):Option<RgfTxtRangeFontStyle>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontStyle:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontStyle(objPtr,currentPosition,fontStyle,textRange) }){
            let retv:RgfTxtRangeFontStyle = RgfTxtRangeFontStyle(
                style:RgfTxtFontStyle.num2e(unsafe{fontStyle.read()}),
                range:unsafe{textRange.read()}.toClass()
            )
            unsafe{
                LibC.free(fontStyle)
                LibC.free(textRange)
            }
            return retv
        }else{
            unsafe{
                LibC.free(fontStyle)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeFontStyle>.None
        }
    }
    // 获取布局可以设置的最小宽度
    public func determineMinWidth():Option<Float32>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        if(unsafe{ rApiTxtLayoutDetermineMinWidth(objPtr,cache) }){
            let retv:Float32 = unsafe{ cache.read() }
            unsafe{ LibC.free(cache) }
            return retv
        }else{
            unsafe{ LibC.free(cache) }
            return Option<Float32>.None
        }
    }
    // 获取测量数据
    public func getMetrics():Option<RgfTxtTextMetrics>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTextMetrics_> = unsafe{ LibC.malloc<RgfTxtTextMetrics_>() }
        if(unsafe{ rApiTxtLayoutGetMetrics(objPtr,cache) }){
            let retv:RgfTxtTextMetrics_ = unsafe{ cache.read() }
            unsafe{ LibC.free(cache) }
            return retv.toClass()
        }else{
            unsafe{ LibC.free(cache) }
            return Option<RgfTxtTextMetrics>.None
        }
    }
    // 获取每个字符的测量数据
    public func getClusterMetrics():Option<Array<RgfTxtClusterMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtClusterMetrics_> = unsafe{ LibC.malloc<RgfTxtClusterMetrics_>(count:content.size) }
        let retLen:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutGetClusterMetrics(objPtr,cache,UInt32(content.size),retLen) }){
            let len:Int64 = Int64(unsafe{ retLen.read() })
            let retArr:ArrayList<RgfTxtClusterMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.append(unsafe{ cache.read(i) }.toClass())
            }
            unsafe{ 
                LibC.free(cache)
                LibC.free(retLen)
            }
            return retArr.toArray()
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(retLen)
            }
            return Option<Array<RgfTxtClusterMetrics>>.None
        }
    }
    // 获取每一行的测量数据
    public func getLineMetrics():Option<Array<RgfTxtLineMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtLineMetrics_> = unsafe{ LibC.malloc<RgfTxtLineMetrics_>(count:lins) }
        let retLen:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutGetLineMetrics(objPtr,cache,UInt32(lins),retLen) }){
            let len:Int64 = Int64(unsafe{ retLen.read() })
            let retArr:ArrayList<RgfTxtLineMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.append(unsafe{ cache.read(i) }.toClass())
            }
            unsafe{ 
                LibC.free(cache)
                LibC.free(retLen)
            }
            return retArr.toArray()
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(retLen)
            }
            return Option<Array<RgfTxtLineMetrics>>.None
        }
    }
    // 获取/设置最大宽度
    public func getMaxWidth():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutGetMaxWidth(objPtr) } 
    }
    public func setMaxWidth(maxWidth:Float32):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetMaxWidth(objPtr,maxWidth) }
    }
    // 获取/设置最大高度
    public func getMaxHeight():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutGetMaxHeight(objPtr) }
    }
    public func setMaxHeight(maxHeight:Float32):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetMaxWidth(objPtr,maxHeight) }
    }
    // 获取布局及其包含的所有对象的悬垂（以设备独立像素，DIPs 为单位），包括文本字形和内联对象。
    // 悬垂 (Overhangs)：指的是对象超出其指定边界框的部分。在文本渲染中，某些字符可能会有部分区域延伸到它们的主要边界之外。
    public func getOverhangMetrics():Option<RgfTxtOverhangMetrics>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtOverhangMetrics_> = unsafe{ LibC.malloc<RgfTxtOverhangMetrics_>() }
        if(unsafe{ rApiTxtLayoutGetOverhangMetrics(objPtr,cache) }){
            let retv:RgfTxtOverhangMetrics_ = unsafe{ cache.read() }
            unsafe{ LibC.free(cache) }
            return retv.toClass()
        }else{
            unsafe{ LibC.free(cache) }
            return Option<RgfTxtOverhangMetrics>.None
        }
    }
    // 获取删除线
    public func getStrikethrough(currentPosition:UInt32):Option<RgfTxtTextRange>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        let has:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutGetStrikethrough(objPtr,currentPosition,has,cache) } && unsafe{ has.read() }){
            let retv:RgfTxtTextRange_ = unsafe{ cache.read() }
            unsafe{ 
                LibC.free(cache)
                LibC.free(has)
            }
            return retv.toClass()
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(has)
            }
            return Option<RgfTxtTextRange>.None
        }
    }
    // 获取下划线
    public func getUnderline(currentPosition:UInt32):Option<RgfTxtTextRange>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        let has:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutGetUnderline(objPtr,currentPosition,has,cache) } && unsafe{ has.read() }){
            let retv:RgfTxtTextRange_ = unsafe{ cache.read() }
            unsafe{ 
                LibC.free(cache)
                LibC.free(has)
            }
            return retv.toClass()
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(has)
            }
            return Option<RgfTxtTextRange>.None
        }
    }
    //应用程序调用此函数传入相对于布局框左上角位置的特定像素位置，并获取发生命中测试的文本字符串的对应命中测试指标的信息
    public func hitTestPoint(pointX:Float32,pointY:Float32):Option<RgfTxtHitTestMetricsPosPck>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtHitTestMetrics_> = unsafe{ LibC.malloc<RgfTxtHitTestMetrics_>() }
        let isTrailingHit:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        let isInside:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutHitTestPoint(objPtr,pointX,pointY,isTrailingHit,isInside,cache) }){
            let retv:RgfTxtHitTestMetricsPosPck = RgfTxtHitTestMetricsPosPck(
                hitInfo:unsafe{ cache.read() }.toClass(),
                isTrailingHit:unsafe{ isTrailingHit.read() },
                isInside:unsafe{ isInside.read() }
            )
            unsafe{ 
                LibC.free(cache)
                LibC.free(isTrailingHit)
                LibC.free(isInside)
            }
            return retv
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(isTrailingHit)
                LibC.free(isInside)
            }
            return Option<RgfTxtHitTestMetricsPosPck>.None
        }
    }
    //应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）
    public func hitTestTextPosition(textPosition:UInt32,isTrailingHit:Bool):Option<RgfTxtHitTestMetricsTxtPck>{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtHitTestMetrics_> = unsafe{ LibC.malloc<RgfTxtHitTestMetrics_>() }
        let pointX:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let pointY:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        if(unsafe{ rApiTxtLayoutHitTestTextPosition(objPtr,textPosition,isTrailingHit,pointX,pointY,cache) }){
            let retv:RgfTxtHitTestMetricsTxtPck = RgfTxtHitTestMetricsTxtPck(
                hitInfo:unsafe{ cache.read() }.toClass(),
                point:RgfFPoint(unsafe{ pointX.read() },unsafe{ pointY.read() })
            )
            unsafe{ 
                LibC.free(cache)
                LibC.free(pointX)
                LibC.free(pointY)
            }
            return retv
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(pointX)
                LibC.free(pointY)
            }
            return Option<RgfTxtHitTestMetricsTxtPck>.None
        }
    }
    //应用程序调用此函数以获取一组对应于一系列文本位置的命中测试指标
    public func hitTestTextRange(textPosition:UInt32,textLength:UInt32,originX:Float32,originY:Float32):Option<Array<RgfTxtHitTestMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<RgfTxtHitTestMetrics_> = unsafe{ LibC.malloc<RgfTxtHitTestMetrics_>(count:Int64(textLength)) }
        let actualHitTestMetricsCount:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutHitTestTextRange(objPtr,textPosition,textLength,originX,originY,cache,textLength,actualHitTestMetricsCount) }){
            let len:Int64 = Int64(unsafe{ actualHitTestMetricsCount.read() })
            let retArr:ArrayList<RgfTxtHitTestMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.append(unsafe{ cache.read(i) }.toClass())
            }
            unsafe{ 
                LibC.free(cache)
                LibC.free(actualHitTestMetricsCount)
            }
            return retArr.toArray()
        }else{
            unsafe{ 
                LibC.free(cache)
                LibC.free(actualHitTestMetricsCount)
            }
            return Option<Array<RgfTxtHitTestMetrics>>.None
        }
    }
    // 设置/取消删除线
    public func setStrikethrough(hasStrikethrough:Bool,textRange:RgfTxtTextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetStrikethrough(objPtr,hasStrikethrough,textRange.toStruct()) } 
    }
    public func setStrikethrough(hasStrikethrough:Bool,startPosition:UInt32,length:UInt32):Bool{ 
        return setStrikethrough(hasStrikethrough,RgfTxtTextRange(startPosition:startPosition,length:length))
    }
    // 设置/取消下划线
    public func setUnderline(hasUnderline:Bool,textRange:RgfTxtTextRange):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) } 
        return unsafe{ rApiTxtLayoutSetUnderline(objPtr,hasUnderline,textRange.toStruct()) } 
    }
    public func setUnderline(hasUnderline:Bool,startPosition:UInt32,length:UInt32):Bool{ 
        return setUnderline(hasUnderline,RgfTxtTextRange(startPosition:startPosition,length:length))
    }
    // 获取/设置行内对象
    public func setInlineObject(object:TextInlineObj,startPosition:UInt32,length:UInt32):Bool{ 
        if(!isValid() || !object.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiTxtLayoutSetInlineObject(objPtr,object.objPtr,startPosition,length) } 
    }
    public func getInlineObject(currentPosition:UInt32):Option<RgfTxtRangeInlineObj>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let inlineObject:CPointer<RgfTxtInlineObj> = unsafe{ LibC.malloc<RgfTxtInlineObj>() }
        let textRange:CPointer<RgfTxtTextRange_> = unsafe{ LibC.malloc<RgfTxtTextRange_>() }
        if(unsafe{ rApiTxtLayoutGetInlineObject(objPtr,currentPosition,inlineObject,textRange) }){
            let inlineObj:RgfTxtInlineObj = unsafe { inlineObject.read() }
            let retv:RgfTxtRangeInlineObj = RgfTxtRangeInlineObj(
                obj:if(inlineObj.isNull()){ Option<TextInlineObj>.None } else { TextInlineObj(inlineObj) },
                range:unsafe{textRange.read()}.toClass()
            )
            unsafe{
                LibC.free(inlineObject)
                LibC.free(textRange)
            }
            return retv
        }else{
            unsafe{
                LibC.free(inlineObject)
                LibC.free(textRange)
            }
            return Option<RgfTxtRangeInlineObj>.None
        }
    }
}