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

// ---------------------------------------------------------------------------------------------------- Error Info
//底层对象未初始化或已经释放！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorCpluapluaObjNotExist:String = "\n The underlying object is either not initialized or has already been released!"
//底层对象未初始化或已经释放！
@When[RGF_LANG == "zh-cn"]
public const rgfErrorCpluapluaObjNotExist:String = "\n 底层对象未初始化或已经释放！"

//访问未创建的窗口类！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWinUncreated:String = "\n Accessing uncreated window classes!"
//访问未创建的窗口类！
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWinUncreated:String = "\n 访问未创建的窗口类！"

//“RGF”的主UI线程已被初始化！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorMainUiThreadinited:String = "\n The main UI thread of 'RGF' has been initialized!"
//“RGF”的主UI线程已被初始化！
@When[RGF_LANG == "zh-cn"]
public const rgfErrorMainUiThreadinited:String = "\n “RGF”的主UI线程已被初始化！"

//数组长度超出最大限额！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorArrLenOverflow:String = "\n Maximum limit for array length overflow!"
//数组长度超出最大限额！
@When[RGF_LANG == "zh-cn"]
public const rgfErrorArrLenOverflow:String = "\n 数组长度超出最大限额！"

//Windows Api 出现错误！错误码：
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWindowsApi:String = "\n Windows API encountered an error! Error code: "
//Windows Api 出现错误！错误码：
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWindowsApi:String = "\n Windows Api 出现错误！错误码: "

//Wrong attribution relationship!
//当前控件并未实现此绑定式事件！传入的事件函数将被忽略！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWrongAttribution:String = "\n Wrong attribution relationship! (Please ensure that any device-dependent resources being used are created by the current user!)"
//当前控件并未实现此绑定式事件！传入的事件函数将被忽略！
@When[RGF_LANG == "zh-cn"]
public const rgfWrongAttribution:String = "\n 错误的归属关系！（请确保被使用的设备相关资源，是由当前使用者创建的！）"

//The current control does not implement this binding event! The incoming event function will be ignored!
//当前控件并未实现此绑定式事件！传入的事件函数将被忽略！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfFunctionWillIgnored:String = "\n The current class does not implement this binding event! The incoming event function will be ignored!"
//当前控件并未实现此绑定式事件！传入的事件函数将被忽略！
@When[RGF_LANG == "zh-cn"]
public const rgfFunctionWillIgnored:String = "\n 当前类并未实现此绑定式事件！传入的事件函数将被忽略！"

//这是一条'调试程序'告警消息，不影响'正式程序'执行！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarningNote:String = "\n (This is a 'debug exe' warning message and does not affect 'release exe' execution!)"
//这是一条'调试程序'告警消息，不影响'正式程序'执行！
@When[RGF_LANG == "zh-cn"]
public const rgfWarningNote:String = "\n (这是一条'调试程序'告警消息，不影响'正式程序'执行！)"

//这是一条'调试程序'消息，不影响'正式程序'执行！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfMessageNote:String = "\n (This is a 'debug exe' message and does not affect 'release exe' execution!)"
//这是一条'调试程序'消息，不影响'正式程序'执行！
@When[RGF_LANG == "zh-cn"]
public const rgfMessageNote:String = "\n (这是一条'调试程序'消息，不影响'正式程序'执行！)"


//When rendering asynchronously, please ensure the class instance is validated!
//异步调用渲染时，请对类实例进行有效性验证！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarnValidRdObj:String = "\n When rendering asynchronously, please ensure the class instance is validated!"
//异步调用渲染时，请对类实例进行有效性验证！
@When[RGF_LANG == "zh-cn"]
public const rgfWarnValidRdObj:String = "\n 异步调用渲染时，请对类实例进行有效性验证！"

//We are currently conducting a numerical reinterpretation related to negative values!
//当前正在进行负值相关的数值重解释！
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfNegativeReinter:String = "\n We are currently conducting a numerical reinterpretation related to negative values!"
//当前正在进行负值相关的数值重解释！
@When[RGF_LANG == "zh-cn"]
public const rgfNegativeReinter:String = "\n 当前正在进行负值相关的数值重解释！"

/**
 *  @brief Win异常类（本异常为系统相关异常）
 */
public open class WinException <: Exception {
    private let errorCode:UInt32
    /**
    *  @brief 创建异常
    *  @param winErrorCode Win错误代码
    */
    public init(winErrorCode:UInt32) {
        super(rgfErrorWindowsApi + winErrorCode.toString())
        errorCode = winErrorCode
    }
    /**
    *  @brief 获取类名
    *  @return "WinException"
    */
    public open override func getClassName(): String {
        return "WinException"
    }
    /**
    *  @brief 获取错误码
    *  @return 错误码 (同 wGetLastError)
    */
    public open func getErrorCode():UInt32 {
        return errorCode
    }
}