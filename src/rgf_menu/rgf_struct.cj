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

/* 菜单信息类 */
public class MenuInfo <: ToString{
    public let fMask:UInt32;
    public let dwStyle:UInt32;
    public let cyMax:UInt32;
    public let hbrBack:HBRUSH;
    public let dwContextHelpID:UInt32;
    public let dwMenuData:UInt64;
    const public init(hbrBack:HBRUSH,fMask:UInt32,dwStyle:UInt32,cyMax:UInt32,dwContextHelpID:UInt32,dwMenuData:UInt64) { 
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
            val.hbrBack,val.fMask,val.dwStyle,val.cyMax,val.dwContextHelpID,val.dwMenuData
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

/* 菜单项信息类 */
public class MenuItemInfo <: ToString{
    public let fMask:UINT;
    public let fType:UINT;
    public let fState:UINT;
    public let wID:UINT;
    public let hSubMenu:HMENU;
    public let hbmpChecked:HBITMAP;
    public let hbmpUnchecked:HBITMAP;
    public let dwItemData:ULONG_PTR;
    public let dwTypeData:String;
    public let cch:UINT;
    public let hbmpItem:HBITMAP;
    const public init(
        fMask:UINT,fType:UINT,fState:UINT,
        wID:UINT,hSubMenu:HMENU,hbmpChecked:HBITMAP,
        hbmpUnchecked:HBITMAP,dwItemData:ULONG_PTR,
        dwTypeData:String,cch:UINT,hbmpItem:HBITMAP
    ){
        this.fMask = fMask
        this.fType = fType
        this.fState = fState
        this.wID = wID
        this.hSubMenu = hSubMenu
        this.hbmpChecked = hbmpChecked
        this.hbmpUnchecked = hbmpUnchecked
        this.dwItemData = dwItemData
        this.dwTypeData = dwTypeData
        this.cch = cch
        this.hbmpItem = hbmpItem
    }
    
    internal func toStruct():MENUITEMINFOW{
        var tmp = MENUITEMINFOW()
        tmp.fMask = fMask
        tmp.fType = fType
        tmp.fState = fState
        tmp.wID = wID
        tmp.hSubMenu = hSubMenu
        tmp.hbmpChecked = hbmpChecked
        tmp.hbmpUnchecked = hbmpUnchecked
        tmp.dwItemData = dwItemData
        let box:Box<MENUITEMINFOW> = Box(tmp)
        let cStr = rgfStrToWcharStr(dwTypeData)
        tmp.dwTypeData = cStr
        tmp.cch = cch
        tmp.hbmpItem = hbmpItem
        tmp.cbSize = UInt32(sizeOf<MENUITEMINFOW>())
        return tmp
    }
    internal func postProcess(ref:MENUITEMINFOW){
        // 上方申请的空间在此释放
        rgfFree(CPointer<Unit>(ref.dwTypeData))
    }
    internal static func toClass(val:MENUITEMINFOW):MenuItemInfo{
        return MenuItemInfo(
            val.fMask,val.fType,val.fState,val.wID,val.hSubMenu,val.hbmpChecked,
            val.hbmpUnchecked,val.dwItemData,rgfWcharStrToCharStr(val.dwTypeData),val.cch,val.hbmpItem
        )
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"menuItemInfo\":{\"fMask\":");
        builder.append(fMask);
        builder.append(",\"fType\":");
        builder.append(fType);
        builder.append(",\"fState\":");
        builder.append(fState);
        builder.append(",\"wID\":");
        builder.append(wID);
        builder.append(",\"hSubMenu\":");
        builder.append(hSubMenu.toUIntNative());
        builder.append(",\"hbmpChecked\":");
        builder.append(hbmpChecked.toUIntNative());
        builder.append(",\"dwItemData\":");
        builder.append(dwItemData);
        builder.append(",\"dwTypeData\":\"");
        builder.append(dwTypeData.replace("\"","\\\""));
        builder.append("\"");
        builder.append(",\"cch\":");
        builder.append(cch);
        builder.append(",\"hbmpItem\":");
        builder.append(hbmpItem.toUIntNative());
        builder.append("}");
        return builder.toString()
    }
}