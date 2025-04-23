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
package rgf.rgf_menu
import rgf.rgf_core.*
import rgf.win_def.*

public class MenuInfo <: ToString{
    public let fMask:UInt32;
    public let dwStyle:UInt32;
    public let cyMax:UInt32;
    public let hbrBack:CPointer<Unit>;
    public let dwContextHelpID:UInt32;
    public let dwMenuData:UInt64;
    const public init(hbrBack:CPointer<Unit>,fMask:UInt32,dwStyle:UInt32,cyMax:UInt32,dwContextHelpID:UInt32,dwMenuData:UInt64) { 
        this.hbrBack = hbrBack
        this.fMask = fMask
        this.dwStyle = dwStyle
        this.cyMax = cyMax
        this.dwContextHelpID = dwContextHelpID
        this.dwMenuData = dwMenuData
    }
    internal func toStruct():MENUINFO{
        var tmp = MENUINFO()
        tmp.fMask = fMask
        tmp.dwStyle = dwStyle
        tmp.cyMax = cyMax
        tmp.hbrBack = HBRUSH(hbrBack)
        tmp.dwContextHelpID = dwContextHelpID
        tmp.dwMenuData = dwMenuData
        tmp.cbSize = UInt32(sizeOf<MENUINFO>())
        return tmp
    }
    internal static func toClass(val:MENUINFO):MenuInfo{
        return MenuInfo(
            CPointer<Unit>(val.hbrBack),val.fMask,val.dwStyle,val.cyMax,val.dwContextHelpID,val.dwMenuData
        )
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"menuInfo\":{\"fMask\":");
        builder.append(fMask);
        builder.append(",\"dwStyle\":");
        builder.append(dwStyle);
        builder.append(",\"cyMax\":");
        builder.append(cyMax);
        builder.append(",\"hbrBack\":");
        builder.append(hbrBack.toUIntNative());
        builder.append(",\"dwContextHelpID\":");
        builder.append(dwContextHelpID);
        builder.append(",\"dwMenuData\":");
        builder.append(dwMenuData);
        builder.append("}");
        return builder.toString()
    }
}