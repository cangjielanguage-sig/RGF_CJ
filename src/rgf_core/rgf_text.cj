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
import std.collection.{ArrayList}
/**
*  @brief 文本内核
*  @note 设备相关资源
*/
public open class TextCore <: SfcSubObjBase{
    @When[debug]/* 创建者 */
    internal var creatorHash:Int64 = 0;
    /**
    *  @brief 创建空文本内核实例
    */
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.TextCore)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,SfcSubObjType.TextCore)
    }
}
/**
*  @brief 文本内联对象
*  @note 设备相关资源
*/
public open class TextInlineObj <: SfcSubObjBase{
    @When[debug]/* 创建者 */
    internal var creatorHash:Int64 = 0;
    /**
    *  @brief 创建空文本内联对象实例
    */
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.TextInlineObj)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,SfcSubObjType.TextInlineObj)
    }
}
/**
*  @brief 文本格式
*  @note 设备相关资源
*/
public open class TextFormat <: SfcSubObjBase{
    @When[debug]/* 创建者 */
    internal var creatorHash:Int64 = 0;
    internal var inlineObj:Option<TextInlineObj> = Option.None
    /**
    *  @brief 创建空文本格式实例
    */
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.TextFormat)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,SfcSubObjType.TextFormat)
    }
    internal init(oPtr:CPointer<Unit>,oType:SfcSubObjType){
        super(oPtr,oType)
    }
    /**
    *  @brief 获取文字流方向
    *  @return 文字流方向
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFlowDirection():FlowDirection{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ FlowDirection.num2e(rApiTxtFormatGetFlowDirection(objPtr)) } 
    }
    /**
    *  @brief 设置文字流方向
    *  @param  flowDirection 文字流方向
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFlowDirection(flowDirection:FlowDirection):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetFlowDirection(objPtr,FlowDirection.e2Num(flowDirection)) } 
    }
    /**
    *  @brief 获取字体族名
    *  @return 文字流方向
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontFamilyName():String{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let stringLen:UInt32 = unsafe{ rApiTxtFormatGetFontFamilyNameLength(objPtr) }
        if(stringLen > 0){
            let wcharStr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(stringLen)) }
            unsafe{ rApiTxtFormatGetFontFamilyName(objPtr,wcharStr,stringLen) }
            unsafe{ wcharStr.write(Int64(stringLen - 1),0) }
            let retv:String = unsafe{ ruWStrToStr(wcharStr) } 
            unsafe{ LibC.free<WCHAR>(wcharStr) }
            return retv
        }else{
            return ""
        }
    }
    /**
    *  @brief 获取字体尺寸(DPI单位)
    *  @return 字体尺寸
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontSize():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatGetFontSize(objPtr) } 
    }
    /**
    *  @brief 获取字体延展
    *  @return 字体延展
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontStretch():FontStretch{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return FontStretch.num2e(unsafe{ rApiTxtFormatGetFontStretch(objPtr) } )  
    }
    /**
    *  @brief 获取字体风格
    *  @return 字体风格
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontStyle():FontStyle{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return FontStyle.num2e(unsafe{ rApiTxtFormatGetFontStyle(objPtr) } )
    }
    /**
    *  @brief 获取字体权重
    *  @return 字体权重
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontWeight():FontWeight{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return FontWeight.num2e(unsafe{ rApiTxtFormatGetFontWeight(objPtr) })
    }
    /**
    *  @brief 获取增量制表位值
    *  @return 增量制表位值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getIncrementalTabStop():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatGetIncrementalTabStop(objPtr) } 
    }
    /**
    *  @brief 设置增量制表位值
    *  @return 增量制表位值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setIncrementalTabStop(incrementalTabStop:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetIncrementalTabStop(objPtr,incrementalTabStop) } 
    }
    /**
    *  @brief 获取行间距
    *  @return 行间距
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getLineSpacing():Option<LineSpacing>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let lineSpacingMethod:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let lineSpacing:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let baseline:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        if(unsafe{ rApiTxtFormatGetLineSpacing(objPtr,lineSpacingMethod,lineSpacing,baseline) }){
            let retv:LineSpacing = LineSpacing(
                lineSpacingMethod:LineSpacingMethod.num2e(unsafe{ lineSpacingMethod.read() }),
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
            return Option<LineSpacing>.None
        }
    }
    /**
    *  @brief 设置行间距
    *  @param  lineSpacingMethod 行高确定模型
    *  @param  lineSpacing       基线间距
    *  @param  baseline          线条顶部至基线的距离
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setLineSpacing(lineSpacingMethod:LineSpacingMethod,lineSpacing:Float32,baseline:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetLineSpacing(objPtr,LineSpacingMethod.e2Num(lineSpacingMethod),lineSpacing,baseline) } 
    }
    /**
    *  @brief 设置行间距
    *  @param  lineSpacin 行间距
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setLineSpacing(lineSpacin:LineSpacing):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetLineSpacing(objPtr,LineSpacingMethod.e2Num(lineSpacin.lineSpacingMethod),lineSpacin.lineSpacing,lineSpacin.baseline) } 
    }
    /**
    *  @brief 获取区域设置名
    *  @return 区域设置名
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getLocaleName():String{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let stringLen:UInt32 = unsafe{ rApiTxtFormatGetLocaleNameLength(objPtr) } + 1
        if(stringLen > 0){
            let wcharStr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(stringLen)) }
            unsafe{ rApiTxtFormatGetLocaleName(objPtr,wcharStr,stringLen) }
            unsafe{ wcharStr.write(Int64(stringLen - 1),0) }
            let retv:String = unsafe{ ruWStrToStr(wcharStr) } 
            unsafe{ LibC.free<WCHAR>(wcharStr) }
            return retv
        }else{
            return ""
        }
    }
    /**
    *  @brief 获取当前段落对齐选项
    *  @return 段落对齐选项
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getParagraphAlignment():ParagraphAlignment{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return ParagraphAlignment.num2e(unsafe{ rApiTxtFormatGetParagraphAlignment(objPtr) } ) 
    }
    /**
    *  @brief 设置当前段落对齐选项
    *  @param paragraphAlignment 段落对齐选项
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setParagraphAlignment(paragraphAlignment:ParagraphAlignment):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetParagraphAlignment(objPtr,ParagraphAlignment.e2Num(paragraphAlignment)) }
    }
    /**
    *  @brief 获取阅读方向
    *  @return 阅读方向
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getReadingDirection():ReadingDirection{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return ReadingDirection.num2e(unsafe{ rApiTxtFormatGetReadingDirection(objPtr) })
    }
    /**
    *  @brief 设置阅读方向
    *  @param readingDirection 阅读方向
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setReadingDirection(readingDirection:ReadingDirection):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetReadingDirection(objPtr,ReadingDirection.e2Num(readingDirection)) }
    }
    /**
    *  @brief 获取文本对齐
    *  @return 文本对齐
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getTextAlignment():TextAlignment{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return TextAlignment.num2e(unsafe{ rApiTxtFormatGetTextAlignment(objPtr) })
    }
    /**
    *  @brief 设置文本对齐
    *  @param textAlignment 文本对齐
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setTextAlignment(textAlignment:TextAlignment):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtFormatSetTextAlignment(objPtr,TextAlignment.e2Num(textAlignment)) }
    }
    /**
    *  @brief 获取换行选项
    *  @return 换行选项
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getWordWrapping():WordWrapping{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return WordWrapping.num2e(unsafe{ rApiTxtFormatGetWordWrapping(objPtr) })
    }
    /**
    *  @brief 设置换行选项
    *  @param wordWrapping 换行选项
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setWordWrapping(wordWrapping:WordWrapping):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiTxtFormatSetWordWrapping(objPtr,WordWrapping.e2Num(wordWrapping)) }
    }
    /**
    *  @brief 设置行裁剪
    *  为溢出布局宽度的文本设置剪裁选项
    *  @param trimmingOptions 裁剪选项
    *  @param 文本内联对象
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setTrimming(trimmingOptions:Trimming,trimmingSign:Option<TextInlineObj>):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<Trimming_> = unsafe{ LibC.malloc<Trimming_>() }
        unsafe { cache.write(trimmingOptions.toStruct()) }
        if(unsafe{ rApiTxtFormatSetTrimming(objPtr,cache,if(trimmingSign.isSome()){ trimmingSign.getOrThrow().objPtr }else{ InlineObj() }) }){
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
    /**
    *  @brief 设置行裁剪
    *  为溢出布局宽度的文本设置剪裁选项
    *  @param trimming 行裁剪
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setTrimming(trimming:TrimmingPck):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<Trimming_> = unsafe{ LibC.malloc<Trimming_>() }
        unsafe { cache.write(trimming.trimmingOptions.toStruct()) }
        if(unsafe{ rApiTxtFormatSetTrimming(objPtr,cache,if(trimming.trimmingSign.isSome()){ trimming.trimmingSign.getOrThrow().objPtr }else{ InlineObj() }) }){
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
    /**
    *  @brief 获取行裁剪
    *  @return 行裁剪
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getTrimming():Option<TrimmingPck>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<Trimming_> = unsafe{ LibC.malloc<Trimming_>() }
        let sign:CPointer<InlineObj> = unsafe{ LibC.malloc<InlineObj>() }
        if(unsafe{ rApiTxtFormatGetTrimming(objPtr,cache,sign) }){
            let inlineObj:InlineObj = unsafe { sign.read() }
            let retv:TrimmingPck = TrimmingPck(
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
            return Option<TrimmingPck>.None
        }
    }
}
/**
*  @brief 文本布局
*  @note 设备相关资源
*/
public open class TextLayout <: TextFormat{
    var _content:String
    var _lins:Int64
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.TextLayout)
        _content = ""
        _lins = 0
    }
    internal func initCall(str:String){
        _content = str
        // 计算行数
        _lins = _content.count("\n") + 1;
    }
    internal init(oPtr:CPointer<Unit>,str:String){
        super(oPtr,SfcSubObjType.TextLayout)
        _content = str
        // 计算行数
        _lins = _content.count("\n") + 1;
    }
    /** @brief 获取被布局的文本内容 */
    public prop content:String{
        get(){ _content }
    }
    /** @brief 获取被布局文本内容的行数 */
    public prop lins:Int64{
        get(){ _lins }
    }
    /**
    *  @brief 获取字体权重
    *  @param  currentPosition 当前位置
    *  @return 字体权重
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontWeight(currentPosition:UInt32):Option<RangeFontWeight>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontWeight:CPointer<UInt16> = unsafe{ LibC.malloc<UInt16>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontWeight(objPtr,currentPosition,fontWeight,textRange) }){
            let retv:RangeFontWeight = RangeFontWeight(
                weight:FontWeight.num2e(unsafe{fontWeight.read()}),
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
            return Option<RangeFontWeight>.None
        }
    }
    /**
    *  @brief 设置字体权重
    *  @param  fontWeight   字体权重
    *  @param  textRange    文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFontWeight(fontWeight:FontWeight,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontWeight(objPtr,FontWeight.e2Num(fontWeight),textRange.toStruct()) } 
    }
    /**
    *  @brief 获取区域名
    *  @param  currentPosition 当前位置
    *  @return 区域名
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getLocaleName(currentPosition:UInt32):Option<RangeName>{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let nameLength:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(!unsafe{ rApiTxtLayoutGetLocaleNameLength(objPtr,currentPosition,nameLength,textRange) }){
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RangeName>.None
        }
        if(unsafe{nameLength.read() > 0}){
            let nameSize:UInt32 = unsafe{nameLength.read()} + 1
            let localeName:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(nameSize)) }
            if(unsafe{ rApiTxtLayoutGetLocaleName(objPtr,currentPosition,localeName,nameSize,textRange) }){
                unsafe{ localeName.write(Int64(nameSize - 1),0) }
                let retv:RangeName = RangeName(
                    name:unsafe{ ruWStrToStr(localeName) },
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
                return Option<RangeName>.None
            }
        }else{
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RangeName>.None
        }
    }
    /**
    *  @brief 设置区域名
    *  @param  localeName   区域名
    *  @param  textRange    文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setLocaleName(localeName:String,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let localeNameC:CPointer<WCHAR> = unsafe{ ruStrToWStr(localeName) }
        let retv:Bool = unsafe{ rApiTxtLayoutSetLocaleName(objPtr,localeNameC,textRange.toStruct()) } 
        unsafe{
            ruFree(CPointer<Unit>(localeNameC))
        }
        return retv
    }
    /**
    *  @brief 获取字体族名
    *  @param  currentPosition 当前位置
    *  @return 字体族名
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontFamilyName(currentPosition:UInt32):Option<RangeName>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let nameLength:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(!unsafe{ rApiTxtLayoutGetFontFamilyNameLength(objPtr,currentPosition,nameLength,textRange) }){
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RangeName>.None
        }
        if(unsafe{nameLength.read() > 0}){
            let nameSize:UInt32 = unsafe{nameLength.read()} + 1
            let fontFamilyName:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(nameSize)) }
            if(unsafe{ rApiTxtLayoutGetFontFamilyName(objPtr,currentPosition,fontFamilyName,nameSize,textRange) }){
                unsafe{ fontFamilyName.write(Int64(nameSize - 1),0) }
                let retv:RangeName = RangeName(
                    name:unsafe{ ruWStrToStr(fontFamilyName) },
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
                return Option<RangeName>.None
            }
        }else{
            unsafe{
                LibC.free(nameLength)
                LibC.free(textRange)
            }
            return Option<RangeName>.None
        }
    }
    /**
    *  @brief 设置字体族名
    *  @param  fontFamilyName   字体族名
    *  @param  textRange        文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFontFamilyName(fontFamilyName:String,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontFamilyNameC:CPointer<WCHAR> = unsafe{ ruStrToWStr(fontFamilyName) }
        let retv:Bool = unsafe{ rApiTxtLayoutSetFontFamilyName(objPtr,fontFamilyNameC,textRange.toStruct()) } 
        unsafe{
            ruFree(CPointer<Unit>(fontFamilyNameC))
        }
        return retv
    }
    /**
    *  @brief 设置字号
    *  @param  fontSize     字号
    *  @param  textRange    文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFontSize(fontSize:Float32,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontSize(objPtr,fontSize,textRange.toStruct()) } 
    }
    /**
    *  @brief 获取字号
    *  @param  currentPosition 当前位置
    *  @return 字号
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontSize(currentPosition:UInt32):Option<RangeTextSize>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontSize:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontSize(objPtr,currentPosition,fontSize,textRange) }){
            let retv:RangeTextSize = RangeTextSize(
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
            return Option<RangeTextSize>.None
        }
    }
    /**
    *  @brief 设置字体延展
    *  @param  fontStretch  字体延展
    *  @param  textRange    文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFontStretch(fontStretch:FontStretch,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontStretch(objPtr,FontStretch.e2Num(fontStretch),textRange.toStruct()) } 
    }
    /**
    *  @brief 获取字体延展
    *  @param  currentPosition 当前位置
    *  @return 字体延展
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontStretch(currentPosition:UInt32):Option<RangeFontStretch>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontStretch:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontStretch(objPtr,currentPosition,fontStretch,textRange) }){
            let retv:RangeFontStretch = RangeFontStretch(
                stretch:FontStretch.num2e(unsafe{fontStretch.read()}),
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
            return Option<RangeFontStretch>.None
        }
    }
    /**
    *  @brief 设置字体风格
    *  @param  fontStyle  字体风格
    *  @param  textRange  文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFontStyle(fontStyle:FontStyle,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetFontStyle(objPtr, FontStyle.e2Num(fontStyle),textRange.toStruct()) } 
    }
    /**
    *  @brief 获取字体风格
    *  @param  currentPosition 当前位置
    *  @return 字体风格
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getFontStyle(currentPosition:UInt32):Option<RangeFontStyle>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fontStyle:CPointer<UInt8> = unsafe{ LibC.malloc<UInt8>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(unsafe{ rApiTxtLayoutGetFontStyle(objPtr,currentPosition,fontStyle,textRange) }){
            let retv:RangeFontStyle = RangeFontStyle(
                style:FontStyle.num2e(unsafe{fontStyle.read()}),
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
            return Option<RangeFontStyle>.None
        }
    }
    /**
    *  @brief 获取布局可以设置的最小宽度
    *  @return 最小宽度
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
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
    /**
    *  @brief 获取测量数据
    *  @return 文本测量数据
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getMetrics():Option<TextMetrics>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<TextMetrics_> = unsafe{ LibC.malloc<TextMetrics_>() }
        if(unsafe{ rApiTxtLayoutGetMetrics(objPtr,cache) }){
            let retv:TextMetrics_ = unsafe{ cache.read() }
            unsafe{ LibC.free(cache) }
            return retv.toClass()
        }else{
            unsafe{ LibC.free(cache) }
            return Option<TextMetrics>.None
        }
    }
    /**
    *  @brief 获取每个字符的测量数据
    *  @return 字符测量数据
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getClusterMetrics():Option<Array<ClusterMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<ClusterMetrics_> = unsafe{ LibC.malloc<ClusterMetrics_>(count:_content.size) }
        let retLen:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutGetClusterMetrics(objPtr,cache,UInt32(_content.size),retLen) }){
            let len:Int64 = Int64(unsafe{ retLen.read() })
            let retArr:ArrayList<ClusterMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.add(unsafe{ cache.read(i) }.toClass())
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
            return Option<Array<ClusterMetrics>>.None
        }
    }
    /**
    *  @brief 获取每一行的测量数据
    *  @return 行测量数据
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getLineMetrics():Option<Array<LineMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<LineMetrics_> = unsafe{ LibC.malloc<LineMetrics_>(count:_lins) }
        let retLen:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutGetLineMetrics(objPtr,cache,UInt32(_lins),retLen) }){
            let len:Int64 = Int64(unsafe{ retLen.read() })
            let retArr:ArrayList<LineMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.add(unsafe{ cache.read(i) }.toClass())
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
            return Option<Array<LineMetrics>>.None
        }
    }
    /**
    *  @brief 获取最大宽度
    *  @param  currentPosition 当前位置
    *  @return 最大宽度
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getMaxWidth():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutGetMaxWidth(objPtr) } 
    }
    /**
    *  @brief 设置最大宽度
    *  @param  maxWidth  最大宽度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setMaxWidth(maxWidth:Float32):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetMaxWidth(objPtr,maxWidth) }
    }
    /**
    *  @brief 获取最大高度
    *  @param  currentPosition 当前位置
    *  @return 最大高度
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getMaxHeight():Float32{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutGetMaxHeight(objPtr) }
    }
    /**
    *  @brief 设置最大高度
    *  @param  maxWidth  最大高度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setMaxHeight(maxHeight:Float32):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetMaxHeight(objPtr,maxHeight) }
    }
    /**
    *  @brief 获取布局及其包含的所有对象的悬垂
    *  获取布局及其包含的所有对象的悬垂（以设备独立像素，DIPs 为单位），包括文本字形和内联对象。
    *  @return 悬垂
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note 悬垂 (Overhangs)：指的是对象超出其指定边界框的部分。在文本渲染中，某些字符可能会有部分区域延伸到它们的主要边界之外。
    */
    public func getOverhangMetrics():Option<OverhangMetrics>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<OverhangMetrics_> = unsafe{ LibC.malloc<OverhangMetrics_>() }
        if(unsafe{ rApiTxtLayoutGetOverhangMetrics(objPtr,cache) }){
            let retv:OverhangMetrics_ = unsafe{ cache.read() }
            unsafe{ LibC.free(cache) }
            return retv.toClass()
        }else{
            unsafe{ LibC.free(cache) }
            return Option<OverhangMetrics>.None
        }
    }
    /**
    *  @brief 获取删除线
    *  @param  currentPosition 当前位置
    *  @return 删除线
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getStrikethrough(currentPosition:UInt32):Option<TextRange>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        let has:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutGetStrikethrough(objPtr,currentPosition,has,cache) } && unsafe{ has.read() }){
            let retv:TextRange_ = unsafe{ cache.read() }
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
            return Option<TextRange>.None
        }
    }
    /**
    *  @brief 获取下划线
    *  @param  currentPosition 当前位置
    *  @return 下划线
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getUnderline(currentPosition:UInt32):Option<TextRange>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        let has:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutGetUnderline(objPtr,currentPosition,has,cache) } && unsafe{ has.read() }){
            let retv:TextRange_ = unsafe{ cache.read() }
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
            return Option<TextRange>.None
        }
    }
    /**
    *  @brief 测试坐标
    *  应用程序调用此函数传入相对于布局框左上角位置的特定像素位置，并获取发生命中测试的文本字符串的对应命中测试指标的信息
    *  @param  pointX x轴位置
    *  @param  pointY y轴位置
    *  @return 测试结果
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func hitTestPoint(pointX:Float32,pointY:Float32):Option<HitTestMetricsPosPck>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<HitTestMetrics_> = unsafe{ LibC.malloc<HitTestMetrics_>() }
        let isTrailingHit:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        let isInside:CPointer<Bool> = unsafe{ LibC.malloc<Bool>() }
        if(unsafe{ rApiTxtLayoutHitTestPoint(objPtr,pointX,pointY,isTrailingHit,isInside,cache) }){
            let retv:HitTestMetricsPosPck = HitTestMetricsPosPck(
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
            return Option<HitTestMetricsPosPck>.None
        }
    }
    /**
    *  @brief 测试文本位置
    *  应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）
    *  @param  textPosition  文本位置
    *  @param  isTrailingHit 尾
    *  @return 测试结果
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func hitTestTextPosition(textPosition:UInt32,isTrailingHit:Bool):Option<HitTestMetricsTxtPck>{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<HitTestMetrics_> = unsafe{ LibC.malloc<HitTestMetrics_>() }
        let pointX:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        let pointY:CPointer<Float32> = unsafe{ LibC.malloc<Float32>() }
        if(unsafe{ rApiTxtLayoutHitTestTextPosition(objPtr,textPosition,isTrailingHit,pointX,pointY,cache) }){
            let retv:HitTestMetricsTxtPck = HitTestMetricsTxtPck(
                hitInfo:unsafe{ cache.read() }.toClass(),
                point:FPoint(unsafe{ pointX.read() },unsafe{ pointY.read() })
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
            return Option<HitTestMetricsTxtPck>.None
        }
    }
    //应用程序调用此函数以获取一组对应于一系列文本位置的命中测试指标
    /**
    *  @brief 测试文本范围
    *  应用程序调用此函数以获取相对于布局框左上角的像素位置（给定文本位置和位置的逻辑侧）
    *  @param  textPosition  文本位置
    *  @param  textLength    文本长度
    *  @param  originX       x轴偏移量
    *  @param  originY       x轴偏移量
    *  @return 测试结果
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func hitTestTextRange(textPosition:UInt32,textLength:UInt32,originX:Float32,originY:Float32):Option<Array<HitTestMetrics>>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let cache:CPointer<HitTestMetrics_> = unsafe{ LibC.malloc<HitTestMetrics_>(count:Int64(textLength)) }
        let actualHitTestMetricsCount:CPointer<UInt32> = unsafe{ LibC.malloc<UInt32>() }
        if(unsafe{ rApiTxtLayoutHitTestTextRange(objPtr,textPosition,textLength,originX,originY,cache,textLength,actualHitTestMetricsCount) }){
            let len:Int64 = Int64(unsafe{ actualHitTestMetricsCount.read() })
            let retArr:ArrayList<HitTestMetrics> = ArrayList(len)
            for(i in 0..len:1){
                retArr.add(unsafe{ cache.read(i) }.toClass())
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
            return Option<Array<HitTestMetrics>>.None
        }
    }
    /**
    *  @brief 设置删除线
    *  @param  hasStrikethrough 是否启用
    *  @param  textRange        文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setStrikethrough(hasStrikethrough:Bool,textRange:TextRange):Bool{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiTxtLayoutSetStrikethrough(objPtr,hasStrikethrough,textRange.toStruct()) } 
    }
    /**
    *  @brief 设置删除线
    *  @param  hasStrikethrough 是否启用
    *  @param  startPosition    开始位置
    *  @param  length           长度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setStrikethrough(hasStrikethrough:Bool,startPosition:UInt32,length:UInt32):Bool{ 
        return setStrikethrough(hasStrikethrough,TextRange(startPosition:startPosition,length:length))
    }
    /**
    *  @brief 设置下划线
    *  @param  hasUnderline 是否启用
    *  @param  textRange    文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setUnderline(hasUnderline:Bool,textRange:TextRange):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) } 
        return unsafe{ rApiTxtLayoutSetUnderline(objPtr,hasUnderline,textRange.toStruct()) } 
    }
    /**
    *  @brief 设置下划线
    *  @param  hasUnderline  是否启用
    *  @param  startPosition 开始位置
    *  @param  length        长度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setUnderline(hasUnderline:Bool,startPosition:UInt32,length:UInt32):Bool{ 
        return setUnderline(hasUnderline,TextRange(startPosition:startPosition,length:length))
    }
    /**
    *  @brief 设置行内对象
    *  @param  object  行内对象
    *  @param  textRange  文本范围
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setInlineObject(object:TextInlineObj,startPosition:UInt32,length:UInt32):Bool{ 
        if(!isValid() || !object.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiTxtLayoutSetInlineObject(objPtr,object.objPtr,startPosition,length) } 
    }
    /**
    *  @brief 设置行内对象
    *  @param  object           行内对象
    *  @param  startPosition    开始位置
    *  @param  length           长度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setInlineObject(object:TextInlineObj,textRange:TextRange):Bool{ 
        setInlineObject(object,textRange.startPosition,textRange.length)
    }
    /**
    *  @brief 获取行内对象
    *  @param  currentPosition 当前位置
    *  @return 行内对象
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getInlineObject(currentPosition:UInt32):Option<RangeInlineObj>{ 
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let inlineObject:CPointer<InlineObj> = unsafe{ LibC.malloc<InlineObj>() }
        let textRange:CPointer<TextRange_> = unsafe{ LibC.malloc<TextRange_>() }
        if(unsafe{ rApiTxtLayoutGetInlineObject(objPtr,currentPosition,inlineObject,textRange) }){
            let inlineObj:InlineObj = unsafe { inlineObject.read() }
            let retv:RangeInlineObj = RangeInlineObj(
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
            return Option<RangeInlineObj>.None
        }
    }
}