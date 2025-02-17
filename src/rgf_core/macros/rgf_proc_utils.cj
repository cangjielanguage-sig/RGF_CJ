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
macro package rgf.rgf_core.macros
import std.ast.*

// 根据传入的参数判断能否构成回调函数，
// 若可以则返回 case 分支代码
// 不可以则返回 空字符串
func canConstituteEvent(funName:String,param:String,ret:String):String{
    match((funName,param,ret)){
        case ("OnCreate","RgfEvCreate","Bool") => ##"            case 0x0001 /*WM_CREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0001,wParam,lParam)
                let retv = OnCreate(eObj)
                return if(retv){0}else{-1}
            }"##
        case ("OnDestroy","RgfEvCore","Unit") => ##"            case 0x0002 /*WM_DESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0002,wParam,lParam)
                OnDestroy(eObj)
                return 0
            }"##
        case ("OnMove","RgfEvMove","Unit") => ##"            case 0x0003 /*WM_MOVE*/ =>{=>
                let eObj:RgfEvMove = RgfEvMove(wParam,lParam)
                OnMove(eObj)
                return 0
            }"##
        case ("OnSize","RgfEvSize","Unit") => ##"            case 0x0005 /*WM_SIZE*/ =>{=>
                let eObj:RgfEvSize = RgfEvSize(wParam,lParam)
                OnSize(eObj)
                return 0
            }"##
        case ("OnActivate","RgfEvActivate","Unit") => ##"            case 0x0006 /*WM_ACTIVATE*/ =>{=>
                let eObj:RgfEvActivate = RgfEvActivate(wParam,lParam)
                OnActivate(eObj)
                return 0
            }"##
        case ("OnSetFocus","RgfEvSetFocus","Unit") => ##"            case 0x0007 /*WM_SETFOCUS*/ =>{=>
                let eObj:RgfEvSetFocus = RgfEvSetFocus(wParam,lParam)
                OnSetFocus(eObj)
                return 0
            }"##
        case ("OnKillFocus","RgfEvKillFocus","Unit") => ##"            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
                let eObj:RgfEvKillFocus = RgfEvKillFocus(wParam,lParam)
                OnKillFocus(eObj)
                return 0
            }"##
        case ("OnEnable","RgfEvEnable","Unit") => ##"            case 0x000A /*WM_ENABLE*/ =>{=>
                let eObj:RgfEvEnable = RgfEvEnable(wParam,lParam)
                OnEnable(eObj)
                return 0
            }"##
        case ("OnSetRedraw","RgfEvSetRedraw","Unit") => ##"            case 0x000B /*WM_SETREDRAW*/ =>{=>
                let eObj:RgfEvSetRedraw = RgfEvSetRedraw(wParam,lParam)
                OnSetRedraw(eObj)
                return 0
            }"##
        case ("OnSetText","RgfEvSetText","Bool") => ##"            case 0x000C /*WM_SETTEXT*/ =>{=>
                let eObj:RgfEvSetText = RgfEvSetText(wParam,lParam)
                let retv:Bool = OnSetText(eObj)
                return Int64(if(retv){1}else{0})
            }"##
        case ("OnGetText","RgfEvGetText","Int64") => ##"            case 0x000D /*WM_GETTEXT*/ =>{=>
                let eObj:RgfEvGetText = RgfEvGetText(wParam,lParam)
                var retv:Int64 = OnGetText(eObj)
                if(eObj.isOverride){
                    retv = eObj.postProcess(retv)
                }
                return retv
            }"##
        case ("OnGetTextlength","RgfEvCore","Int64") => ##"            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x000E,wParam,lParam)
                let retv:Int64 = OnGetTextlength(eObj)
                return Int64(retv)
            }"##
        case ("OnCloss","RgfEvCore","Unit") => ##"            case 0x0010 /*WM_CLOSE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0010,wParam,lParam)
                OnCloss(eObj)
                return 0
            }"##
        case ("OnQueryEndSession","RgfEvQueryEndSession","Bool") => ##"            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
                let eObj:RgfEvQueryEndSession = RgfEvQueryEndSession(wParam,lParam)
                let retv:Int64 = if(OnQueryEndSession(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("OnQueryOpen","RgfEvCore","Bool") => ##"            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0013,wParam,lParam)
                let retv:Int64 = if(OnQueryOpen(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("OnEndSession","RgfEvEndSession","Unit") => ##"            case 0x0016 /*WM_ENDSESSION*/ =>{=>
                let eObj:RgfEvEndSession = RgfEvEndSession(wParam,lParam)
                OnEndSession(eObj)
                return 0
            }"##
        case ("OnSysColorChange","RgfEvCore","Unit") => ##"            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0015,wParam,lParam)
                OnSysColorChange(eObj)
                return 0
            }"##
        case ("OnShowWindow","RgfEvShow","Unit") => ##"            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
                let eObj:RgfEvShow = RgfEvShow(wParam,lParam)
                OnShowWindow(eObj)
                return 0
            }"##
        case ("OnSettingChange","RgfEvSettingChange","Unit") => ##"            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
                let eObj:RgfEvSettingChange = RgfEvSettingChange(wParam,lParam)
                OnSettingChange(eObj)
                return 0
            }"##
        case ("OnDevModeChange","RgfEvDevModeChange","Unit") => ##"            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
                let eObj:RgfEvDevModeChange = RgfEvDevModeChange(wParam,lParam)
                OnDevModeChange(eObj)
                return 0
            }"##
        case ("OnActivateApp","RgfEvActivateApp","Unit") => ##"            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
                let eObj:RgfEvActivateApp = RgfEvActivateApp(wParam,lParam)
                OnActivateApp(eObj)
                return 0
            }"##
        case ("OnFontChange","RgfEvCore","Unit") => ##"            case 0x001D /*WM_FONTCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001D,wParam,lParam)
                OnFontChange(eObj)
                return 0
            }"##
        case ("OnTimeChange","RgfEvCore","Unit") => ##"            case 0x001E /*WM_TIMECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001E,wParam,lParam)
                OnTimeChange(eObj)
                return 0
            }"##
        case ("OnCancelMode","RgfEvCore","Unit") => ##"            case 0x001F /*WM_CANCELMODE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001F,wParam,lParam)
                OnCancelMode(eObj)
                return 0
            }"##
        case ("OnSetCursor","RgfEvSetCursor","Unit") => ##"            case 0x0020 /*WM_SETCURSOR*/ =>{=>
                let eObj:RgfEvSetCursor = RgfEvSetCursor(wParam,lParam)
                OnSetCursor(eObj)
                return 0
            }"##
        case ("OnMouseActivate","RgfEvMouseActivate","RgfEmMouseActivate") => ##"            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
                let eObj:RgfEvMouseActivate = RgfEvMouseActivate(wParam,lParam)
                let retv:UInt8 = RgfEmMouseActivate.e2Num(OnMouseActivate(eObj))
                return Int64(retv)
            }"##
        case ("OnChildActivate","RgfEvCore","Unit") => ##"            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0022,wParam,lParam)
                OnChildActivate(eObj)
                return 0
            }"##
        case ("OnQueueSync","RgfEvCore","Unit") => ##"            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0023,wParam,lParam)
                OnQueueSync(eObj)
                return 0
            }"##
        case ("OnGetMinMaxInfo","RgfEvGetMinMaxInfo","Unit") => ##"            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
                let eObj:RgfEvGetMinMaxInfo = RgfEvGetMinMaxInfo(wParam,lParam)
                OnGetMinMaxInfo(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("OnNextDlgCtl","RgfEvNextDlgCtl","Unit") => ##"            case 0x0028 /*WM_NEXTDLGCTL*/ =>{=>
                let eObj:RgfEvNextDlgCtl = RgfEvNextDlgCtl(wParam,lParam)
                OnNextDlgCtl(eObj)
                return 0
            }"##
        case ("OnDrawItem","RgfEvDrawItem","Bool") => ##"            case 0x002B /*WM_DRAWITEM*/ =>{=>
                let eObj:RgfEvDrawItem = RgfEvDrawItem(wParam,lParam)
                let retv = OnDrawItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("OnMeasureItem","RgfEvMeasureItem","Bool") => ##"            case 0x002C /*WM_MEASUREITEM*/ =>{=>
                let eObj:RgfEvMeasureItem = RgfEvMeasureItem(wParam,lParam)
                let retv = OnMeasureItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("OnDeleteItem","RgfEvDeleteItem","Bool") => ##"            case 0x002D /*WM_DELETEITEM*/ =>{=>
                let eObj:RgfEvDeleteItem = RgfEvDeleteItem(wParam,lParam)
                let retv = OnDeleteItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("OnVKeyToItem","RgfEvVKeyToItem","Int64") => ##"            case 0x002E /*WM_VKEYTOITEM*/ =>{=>
                let eObj:RgfEvVKeyToItem = RgfEvVKeyToItem(wParam,lParam)
                let retv = OnVKeyToItem(eObj)
                return retv
            }"##
        case ("OnSetFont","RgfEvSetFont","Unit") => ##"            case 0x0030 /*WM_SETFONT*/ =>{=>
                let eObj:RgfEvSetFont = RgfEvSetFont(wParam,lParam)
                OnSetFont(eObj)
                return 0
            }"##
        case ("OnGetFont","RgfEvCore","CPointer<Unit>") => ##"            case 0x0031 /*WM_GETFONT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0031,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnGetFont(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnSetHotKey","RgfEvSetHotKey","Int64") => ##"            case 0x0032 /*WM_SETHOTKEY*/ =>{=>
                let eObj:RgfEvSetHotKey = RgfEvSetHotKey(wParam,lParam)
                let retv = OnSetHotKey(eObj)
                return retv
            }"##
        case ("OnGetHotKey","RgfEvCore","Int64") => ##"            case 0x0033 /*WM_GETHOTKEY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0033,wParam,lParam)
                let retv = OnGetHotKey(eObj)
                return retv
            }"##
        case ("OnQueryDragIcon","RgfEvCore","CPointer<Unit>") => ##"            case 0x0037 /*WM_QUERYDRAGICON*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0037,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnQueryDragIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCompareItem","RgfEvCompareItem","RgfEmCompare") => ##"            case 0x0039 /*WM_COMPAREITEM*/ =>{=>
                let eObj:RgfEvCompareItem = RgfEvCompareItem(wParam,lParam)
                let retv:Int64 = Int64(RgfEmCompare.e2Num(OnCompareItem(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("OnGetObject","RgfEvGetObject","Int64") => ##"            case 0x003D /*WM_GETOBJECT*/ =>{=>
                let eObj:RgfEvGetObject = RgfEvGetObject(wParam,lParam)
                return 0
            }
            case 0x0041 /*WM_COMPACTING*/ =>{=>
                let eObj:RgfEvCompacting = RgfEvCompacting(wParam,lParam)
                OnCompacting(eObj)
                return 0
            }"##
        case ("OnWindowPosChanging","RgfEvWindowPosChange","Unit") => ##"            case 0x0046 /*WM_WINDOWPOSCHANGING*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0046, wParam,lParam)
                OnWindowPosChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("OnWindowPosChanged","RgfEvWindowPosChange","Unit") => ##"            case 0x0047 /*WM_WINDOWPOSCHANGED*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0047, wParam,lParam)
                OnWindowPosChanged(eObj)
                return 0
            }"##
        case ("OnCopyData","RgfEvCopyData","Bool") => ##"            case 0x004A /*WM_COPYDATA*/ =>{=>
                let eObj:RgfEvCopyData = RgfEvCopyData(wParam,lParam)
                let retv = OnCopyData(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("OnNotify","RgfEvCore","Int64") => ##"            case 0x004E /*WM_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x004E,wParam,lParam)
                return 0
            }
            case 0x0050 /*WM_INPUTLANGCHANGEREQUEST*/ =>{=>
                let eObj:RgfEvInputLangChangeRequest = RgfEvInputLangChangeRequest(wParam,lParam)
                OnInputLangChangeRequest(eObj)
                return 0
            }"##
        case ("OnInputLangChange","RgfEvInputLangChange","Unit") => ##"            case 0x0051 /*WM_INPUTLANGCHANGE*/ =>{=>
                let eObj:RgfEvInputLangChange = RgfEvInputLangChange(wParam,lParam)
                OnInputLangChange(eObj)
                return if(eObj.isOverride){1}else{0}
            }"##
        case ("OnTCard","RgfEvTCard","Unit") => ##"            case 0x0052 /*WM_TCARD*/ =>{=>
                let eObj:RgfEvTCard = RgfEvTCard(wParam,lParam)
                OnTCard(eObj)
                return 0
            }"##
        case ("OnHelp","RgfEvHelp","Unit") => ##"            case 0x0053 /*WM_HELP*/ =>{=>
                let eObj:RgfEvHelp = RgfEvHelp(wParam,lParam)
                OnHelp(eObj)
                return 1
            }"##
        case ("OnNotifyFormat","RgfEvNotifyFormat","RgfEmNotifyRtv") => ##"            case 0x0055 /*WM_NOTIFYFORMAT*/ =>{=>
                let eObj:RgfEvNotifyFormat = RgfEvNotifyFormat(wParam,lParam)
                let retv:Int64 = Int64(RgfEmNotifyRtv.e2Num(OnNotifyFormat(eObj)))
                return retv
            }"##
        case ("OnContextMenu","RgfEvContextMenu","Unit") => ##"            case 0x007B /*WM_CONTEXTMENU*/ =>{=>
                let eObj:RgfEvContextMenu = RgfEvContextMenu(wParam,lParam)
                OnContextMenu(eObj)
                return 0
            }"##
        case ("OnStyleChanging","RgfEvStyleChange","Unit") => ##"            case 0x007C /*WM_STYLECHANGING*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007C,wParam,lParam)
                OnStyleChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("OnStyleChanged","RgfEvStyleChange","Unit") => ##"            case 0x007D /*WM_STYLECHANGED*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007D,wParam,lParam)
                OnStyleChanged(eObj)
                return 0
            }"##
        case ("OnDisplayChange","RgfEvDisplayChange","Unit") => ##"            case 0x007E /*WM_DISPLAYCHANGE*/ =>{=>
                let eObj:RgfEvDisplayChange = RgfEvDisplayChange(wParam,lParam)
                OnDisplayChange(eObj)
                return 0
            }"##
        case ("OnGetIcon","RgfEvGetIcon","CPointer<Unit>") => ##"            case 0x007F /*WM_GETICON*/ =>{=>
                let eObj:RgfEvGetIcon = RgfEvGetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnGetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnSetIcon","RgfEvSetIcon","CPointer<Unit>") => ##"            case 0x0080 /*WM_SETICON*/ =>{=>
                let eObj:RgfEvSetIcon = RgfEvSetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnSetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnNCCreate","RgfEvCreate","Bool") => ##"            case 0x0081 /*WM_NCCREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0081,wParam,lParam)
                let retv = OnNCCreate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnNCDestroy","RgfEvCore","Unit") => ##"            case 0x0082 /*WM_NCDESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0082,wParam,lParam)
                OnNCDestroy(eObj)
                return 0
            }"##
        case ("OnCalcSize","RgfEvCalcSize","Int64 ") => ##"            case 0x0083 /*WM_NCCALCSIZE*/ =>{=>
                // TODO 此处结构可以被优化
                let eObj:RgfEvCalcSize = RgfEvCalcSize(wParam,lParam)
                let retv = OnCalcSize(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("OnNcHitTest","RgfEvNcHitTest","RgfEmHitTest") => ##"            case 0x0084 /*WM_NCHITTEST*/ =>{=>
                let eObj:RgfEvNcHitTest = RgfEvNcHitTest(wParam,lParam)
                let retv = Int64(RgfEmHitTest.e2Num(OnNcHitTest(eObj)))
                return retv
            }"##
        case ("OnNcPaint","RgfEvNcPaint","Unit") => ##"            case 0x0085 /*WM_NCPAINT*/ =>{=>
                let eObj:RgfEvNcPaint = RgfEvNcPaint(hwnd,wParam,lParam)
                OnNcPaint(eObj)
                eObj.postProcess(hwnd)
                return 0
            }"##
        case ("OnNcActivate","RgfEvNcActivate","Bool") => ##"            case 0x0086 /*WM_NCACTIVATE*/ =>{=>
                let eObj:RgfEvNcActivate = RgfEvNcActivate(wParam,lParam)
                let retv = OnNcActivate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnGetDlgCode","RgfEvGetDlgCode","Int64") => ##"            case 0x0087 /*WM_GETDLGCODE*/ =>{=>
                let eObj:RgfEvGetDlgCode = RgfEvGetDlgCode(wParam,lParam)
                let retv = OnGetDlgCode(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("OnSyncPaint","RgfEvCore","Int64") => ##"            case 0x0088 /*WM_SYNCPAINT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0088,wParam,lParam)
                return 0
            }
            case 0x00A0 /*WM_NCMOUSEMOVE*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A0,wParam,lParam)
                OnNcMouseMove(eObj)
                return 0
            }"##
        case ("OnNcLButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A1 /*WM_NCLBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A1,wParam,lParam)
                OnNcLButtonDown(eObj)
                return 0
            }"##
        case ("OnNcLButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A2 /*WM_NCLBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A2,wParam,lParam)
                OnNcLButtonUp(eObj)
                return 0
            }"##
        case ("OnNcLButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A3 /*WM_NCLBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A3,wParam,lParam)
                OnNcLButtonDblClk(eObj)
                return 0
            }"##
        case ("OnNcRButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A4 /*WM_NCRBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A4,wParam,lParam)
                OnNcRButtonDown(eObj)
                return 0
            }"##
        case ("OnNcRButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A5 /*WM_NCRBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A5,wParam,lParam)
                OnNcRButtonUp(eObj)
                return 0
            }"##
        case ("OnNcRButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A6 /*WM_NCRBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A6,wParam,lParam)
                OnNcRButtonDblClk(eObj)
                return 0
            }"##
        case ("OnNcMButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A7 /*WM_NCMBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A7,wParam,lParam)
                OnNcMButtonDown(eObj)
                return 0
            }"##
        case ("OnNcMButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A8 /*WM_NCMBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A8,wParam,lParam)
                OnNcMButtonUp(eObj)
                return 0
            }"##
        case ("OnNcMButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A9 /*WM_NCMBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A9,wParam,lParam)
                OnNcMButtonDblClk(eObj)
                return 0
            }"##
        case ("OnNcXButtonDown","RgfEvNcXMouse","Unit") => ##"            case 0x00AB /*WM_NCXBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AB,wParam,lParam)
                OnNcXButtonDown(eObj)
                return 0
            }"##
        case ("OnNcXButtonUp","RgfEvNcXMouse","Unit") => ##"            case 0x00AC /*WM_NCXBUTTONUP*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AC,wParam,lParam)
                OnNcXButtonUp(eObj)
                return 0
            }"##
        case ("OnNcXButtonDblClk","RgfEvNcXMouse","Unit") => ##"            case 0x00AD /*WM_NCXBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AD,wParam,lParam)
                OnNcXButtonDblClk(eObj)
                return 0
            }"##
        case ("OnInputDeviceChange","RgfEvInputDeviceChange","Unit") => ##"            case 0x00FE /*WM_INPUT_DEVICE_CHANGE*/ =>{=>
                let eObj:RgfEvInputDeviceChange = RgfEvInputDeviceChange(wParam,lParam)
                OnInputDeviceChange(eObj)
                return 0
            }"##
        case ("OnInput","RgfEvInput","Unit") => ##"            case 0x00FF /*WM_INPUT*/ =>{=>
                let eObj:RgfEvInput = RgfEvInput(wParam,lParam)
                OnInput(eObj)
                return 0
            }"##
        case ("OnKeyDown","RgfEvKey","Unit") => ##"            case 0x0100 /*WM_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0100,wParam,lParam)
                OnKeyDown(eObj)
                return 0
            }"##
        case ("OnKeyUp","RgfEvKey","Unit") => ##"            case 0x0101 /*WM_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0101,wParam,lParam)
                OnKeyUp(eObj)
                return 0
            }"##
        case ("OnChar","RgfEvChar","Unit") => ##"            case 0x0102 /*WM_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0102,wParam,lParam)
                OnChar(eObj)
                return 0
            }"##
        case ("OnDeadChar","RgfEvChar","Unit") => ##"            case 0x0103 /*WM_DEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0103,wParam,lParam)
                OnDeadChar(eObj)
                return 0
            }"##
        case ("OnSysKeyDown","RgfEvKey","Unit") => ##"            case 0x0104 /*WM_SYSKEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0104,wParam,lParam)
                OnSysKeyDown(eObj)
                return 0
            }"##
        case ("OnSysKeyUp","RgfEvKey","Unit") => ##"            case 0x0105 /*WM_SYSKEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0105,wParam,lParam)
                OnSysKeyUp(eObj)
                return 0
            }"##
        case ("OnSysChar","RgfEvChar","Unit") => ##"            case 0x0106 /*WM_SYSCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0106,wParam,lParam)
                OnSysChar(eObj)
                return 0
            }"##
        case ("OnSysDeadChar","RgfEvChar","Unit") => ##"            case 0x0107 /*WM_SYSDEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0107,wParam,lParam)
                OnSysDeadChar(eObj)
                return 0
            }"##
        case ("OnUniChar","RgfEvChar","Unit") => ##"            case 0x0109 /*WM_UNICHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0109,wParam,lParam)
                OnUniChar(eObj)
                return 0
            }"##
        case ("OnImeStartComposition","RgfEvCore","Unit") => ##"            case 0x010D /*WM_IME_STARTCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010D,wParam,lParam)
                OnImeStartComposition(eObj)
                return 0
            }"##
        case ("OnImeEndComposition","RgfEvCore","Unit") => ##"            case 0x010E /*WM_IME_ENDCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010E,wParam,lParam)
                OnImeEndComposition(eObj)
                return 0
            }"##
        case ("OnImeComposition","RgfEvImeComposition","Unit") => ##"            case 0x010F /*WM_IME_COMPOSITION*/ =>{=>
                let eObj:RgfEvImeComposition = RgfEvImeComposition(wParam,lParam)
                OnImeComposition(eObj)
                return 0
            }"##
        case ("OnInitDialog","RgfEvInitDialog","Bool") => ##"            case 0x0110 /*WM_INITDIALOG*/ =>{=>
                let eObj:RgfEvInitDialog = RgfEvInitDialog(wParam,lParam)
                let retv = OnInitDialog(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnCommand","RgfEvCore","Int64") => ##"            case 0x0111 /*WM_COMMAND*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0111,wParam,lParam)
                return OnSysCommand(eObj)
            }
            case 0x0112 /*WM_SYSCOMMAND*/ =>{=>
                let eObj:RgfEvSysCommand = RgfEvSysCommand(wParam,lParam)
                return OnSysCommand(eObj)
            }"##
        case ("OnTimer","RgfEvTimer","Unit") => ##"            case 0x0113 /*WM_TIMER*/ =>{=>
                let eObj:RgfEvTimer = RgfEvTimer(wParam,lParam)
                OnTimer(eObj)
                return 0
            }"##
        case ("OnHScroll","RgfEvScroll","Unit") => ##"            case 0x0114 /*WM_HSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0114,wParam,lParam)
                OnHScroll(eObj)
                return 0
            }"##
        case ("OnVScroll","RgfEvScroll","Unit") => ##"            case 0x0115 /*WM_VSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0115,wParam,lParam)
                OnVScroll(eObj)
                return 0
            }"##
        case ("OnInitMenu","RgfEvInitMenu","Unit") => ##"            case 0x0116 /*WM_INITMENU*/ =>{=>
                let eObj:RgfEvInitMenu = RgfEvInitMenu(wParam,lParam)
                OnInitMenu(eObj)
                return 0
            }"##
        case ("OnInitMenuPopup","RgfEvInitMenuPopup","Unit") => ##"            case 0x0117 /*WM_INITMENUPOPUP*/ =>{=>
                let eObj:RgfEvInitMenuPopup = RgfEvInitMenuPopup(wParam,lParam)
                OnInitMenuPopup(eObj)
                return 0
            }"##
        case ("OnMenuSelect","RgfEvMenuSelect","Unit") => ##"            case 0x011F /*WM_MENUSELECT*/ =>{=>
                let eObj:RgfEvMenuSelect = RgfEvMenuSelect(wParam,lParam)
                OnMenuSelect(eObj)
                return 0
            }"##
        case ("OnGesture","RgfEvGesture","Unit") => ##"            case 0x0119 /*WM_GESTURE*/ =>{=>
                let eObj:RgfEvGesture = RgfEvGesture(wParam,lParam)
                OnGesture(eObj)
                return 0
            }"##
        case ("OnGestureNotify","RgfEvGestureNotify","Unit") => ##"            case 0x011A /*WM_GESTURENOTIFY*/ =>{=>
                let eObj:RgfEvGestureNotify = RgfEvGestureNotify(wParam,lParam)
                OnGestureNotify(eObj)
                return 0
            }"##
        case ("OnMenuChar","RgfEvMenuChar","RgfEmMenuCharRet") => ##"            case 0x0120 /*WM_MENUCHAR*/ =>{=>
                let eObj:RgfEvMenuChar = RgfEvMenuChar(wParam,lParam)
                let retv = Int64(RgfEmMenuCharRet.e2Num(OnMenuChar(eObj)))
                return retv
            }"##
        case ("OnEnterIdle","RgfEvEnterIdle","Unit") => ##"            case 0x0121 /*WM_ENTERIDLE*/ =>{=>
                let eObj:RgfEvEnterIdle = RgfEvEnterIdle(wParam,lParam)
                OnEnterIdle(eObj)
                return 0
            }"##
        case ("OnMenuRButtonUp","RgfEvMenuIdx","Unit") => ##"            case 0x0122 /*WM_MENURBUTTONUP*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0122, wParam,lParam)
                OnMenuRButtonUp(eObj)
                return 0
            }"##
        case ("OnMenuDrag","RgfEvMenuIdx","RgfEmMenuDragRet") => ##"            case 0x0123 /*WM_MENUDRAG*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0123, wParam,lParam)
                let retv = Int64(RgfEmMenuDragRet.e2Num(OnMenuDrag(eObj)))
                return retv
            }"##
        case ("OnMenuGetObject","RgfEvMenuGetObject","RgfEmMenuGetObjectRet") => ##"            case 0x0124 /*WM_MENUGETOBJECT*/ =>{=>
                let eObj:RgfEvMenuGetObject = RgfEvMenuGetObject(wParam,lParam)
                let retv = Int64(RgfEmMenuGetObjectRet.e2Num(OnMenuGetObject(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess
                }
                return retv
            }"##
        case ("OnUnInitMenuPopup","RgfEvUnInitMenuPopup","Unit") => ##"            case 0x0125 /*WM_UNINITMENUPOPUP*/ =>{=>
                let eObj:RgfEvUnInitMenuPopup = RgfEvUnInitMenuPopup(wParam,lParam)
                OnUnInitMenuPopup(eObj)
                return 0
            }"##
        case ("OnMenuCommand","RgfEvMenuIdx","Unit") => ##"            case 0x0126 /*WM_MENUCOMMAND*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0126, wParam,lParam)
                OnMenuCommand(eObj)
                return 0
            }"##
        case ("OnChangeUIState","RgfEvUIState","Unit") => ##"            case 0x0127 /*WM_CHANGEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0127,wParam,lParam)
                OnChangeUIState(eObj)
                return 0
            }"##
        case ("OnUpdateUIState","RgfEvUIState","Unit") => ##"            case 0x0128 /*WM_UPDATEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0128,wParam,lParam)
                OnUpdateUIState(eObj)
                return 0
            }"##
        case ("OnQueryUIState","RgfEvCore","Int64") => ##"            case 0x0129 /*WM_QUERYUISTATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0129,wParam,lParam)
                return retv
            }
            case 0x0132 /*WM_CTLCOLORMSGBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0132 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorMsgBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorEdit","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0133 /*WM_CTLCOLOREDIT*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0133 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorEdit(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorListBox","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0134 /*WM_CTLCOLORLISTBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0134 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorListBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorBtn","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0135 /*WM_CTLCOLORBTN*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0135 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorBtn(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorDlg","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0136 /*WM_CTLCOLORDLG*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0136 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorDlg(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorScrollBar","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0137 /*WM_CTLCOLORSCROLLBAR*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0137 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorScrollBar(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnCtlColorStatic","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0138 /*WM_CTLCOLORSTATIC*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0138 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnCtlColorStatic(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnMouseMove","RgfEvMouse","Unit") => ##"            case 0x0200 /*WM_MOUSEMOVE*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0200,wParam,lParam)
                OnMouseMove(eObj)
                return 0
            }"##
        case ("OnLButtonDown","RgfEvMouse","Unit") => ##"            case 0x0201 /*WM_LBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0201,wParam,lParam)
                OnLButtonDown(eObj)
                return 0
            }"##
        case ("OnLButtonUp","RgfEvMouse","Unit") => ##"            case 0x0202 /*WM_LBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0202,wParam,lParam)
                OnLButtonUp(eObj)
                return 0
            }"##
        case ("OnLButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0203 /*WM_LBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0203,wParam,lParam)
                OnLButtonDblClk(eObj)
                return 0
            }"##
        case ("OnRButtonDown","RgfEvMouse","Unit") => ##"            case 0x0204 /*WM_RBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0204,wParam,lParam)
                OnRButtonDown(eObj)
                return 0
            }"##
        case ("OnRButtonUp","RgfEvMouse","Unit") => ##"            case 0x0205 /*WM_RBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0205,wParam,lParam)
                OnRButtonUp(eObj)
                return 0
            }"##
        case ("OnRButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0206 /*WM_RBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0206,wParam,lParam)
                OnRButtonDblClk(eObj)
                return 0
            }"##
        case ("OnMButtonDown","RgfEvMouse","Unit") => ##"            case 0x0207 /*WM_MBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0207,wParam,lParam)
                OnMButtonDown(eObj)
                return 0
            }"##
        case ("OnMButtonUp","RgfEvMouse","Unit") => ##"            case 0x0208 /*WM_MBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0208,wParam,lParam)
                OnMButtonUp(eObj)
                return 0
            }"##
        case ("OnMButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0209 /*WM_MBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0209,wParam,lParam)
                OnMButtonDblClk(eObj)
                return 0
            }"##
        case ("OnMouseWheel","RgfEvMouseWheel","Unit") => ##"            case 0x020A /*WM_MOUSEWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020A,wParam,lParam)
                OnMouseWheel(eObj)
                return 0
            }"##
        case ("OnXButtonDown","RgfEvXMouse","Unit") => ##"            case 0x020B /*WM_XBUTTONDOWN*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020B,wParam,lParam)
                OnXButtonDown(eObj)
                return 0
            }"##
        case ("OnXButtonUp","RgfEvXMouse","Unit") => ##"            case 0x020C /*WM_XBUTTONUP*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020C,wParam,lParam)
                OnXButtonUp(eObj)
                return 0
            }"##
        case ("OnXButtonDblClk","RgfEvXMouse","Unit") => ##"            case 0x020D /*WM_XBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020D,wParam,lParam)
                OnXButtonDblClk(eObj)
                return 0
            }"##
        case ("OnMouseHWheel","RgfEvMouseWheel","Unit") => ##"            case 0x020E /*WM_MOUSEHWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020E,wParam,lParam)
                OnMouseHWheel(eObj)
                return 0
            }"##
        case ("OnParentNotify","RgfEvParentNotify","Unit") => ##"            case 0x0210 /*WM_PARENTNOTIFY*/ =>{=>
                let eObj:RgfEvParentNotify = RgfEvParentNotify(wParam,lParam)
                OnParentNotify(eObj)
                return 0
            }"##
        case ("OnEnterMenuLoop","RgfEvMenuLoop","Unit") => ##"            case 0x0211 /*WM_ENTERMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0211,wParam,lParam)
                OnEnterMenuLoop(eObj)
                return 0
            }"##
        case ("OnExitMenuLoop","RgfEvMenuLoop","Unit") => ##"            case 0x0212 /*WM_EXITMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0212,wParam,lParam)
                OnExitMenuLoop(eObj)
                return 0
            }"##
        case ("OnNextMenu","RgfEvNextMenu","Unit") => ##"            case 0x0213 /*WM_NEXTMENU*/ =>{=>
                let eObj:RgfEvNextMenu = RgfEvNextMenu(wParam,lParam)
                OnNextMenu(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("OnSizing","RgfEvSizing","Unit") => ##"            case 0x0214 /*WM_SIZING*/ =>{=>
                let eObj:RgfEvSizing = RgfEvSizing(wParam,lParam)
                OnSizing(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 1
            }"##
        case ("OnCaptureChanged","RgfEvCaptureChanged","Unit") => ##"            case 0x0215 /*WM_CAPTURECHANGED*/ =>{=>
                let eObj:RgfEvCaptureChanged = RgfEvCaptureChanged(wParam,lParam)
                OnCaptureChanged(eObj)
                return 0
            }"##
        case ("OnMoving","RgfEvMoving","Unit") => ##"            case 0x0216 /*WM_MOVING*/ =>{=>
                let eObj:RgfEvMoving = RgfEvMoving(wParam,lParam)
                OnMoving(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 1
            }"##
        case ("OnPowerBroadcast","RgfEvPowerBroadcast","Unit") => ##"            case 0x0218 /*WM_POWERBROADCAST*/ =>{=>
                let eObj:RgfEvPowerBroadcast = RgfEvPowerBroadcast(wParam,lParam)
                OnPowerBroadcast(eObj)
                return 1
            }"##
        case ("OnDeviceChange","RgfEvDeviceChange","Bool") => ##"            case 0x0219 /*WM_DEVICECHANGE*/ =>{=>
                let eObj:RgfEvDeviceChange = RgfEvDeviceChange(wParam,lParam)
                let retv = OnDeviceChange(eObj)
                return if(retv){1}else{0x424D5144/*BROADCAST_QUERY_DENY*/}
            }"##
        case ("OnMDICreate","RgfEvMDICreate","Bool") => ##"            case 0x0220 /*WM_MDICREATE*/ =>{=>
                let eObj:RgfEvMDICreate = RgfEvMDICreate(wParam,lParam)
                let retv = OnMDICreate(eObj)
                return 0
            }
            case 0x0221 /*WM_MDIDESTROY*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0221,wParam,lParam)
                OnMDIDestroy(eObj)
                return 0
            }"##
        case ("OnMDIActivate","RgfEvMDIHwnd","Unit") => ##"            case 0x0222 /*WM_MDIACTIVATE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0222,wParam,lParam)
                OnMDIActivate(eObj)
                return 0
            }"##
        case ("OnMDIRestore","RgfEvMDIHwnd","Unit") => ##"            case 0x0223 /*WM_MDIRESTORE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0223,wParam,lParam)
                OnMDIRestore(eObj)
                return 0
            }"##
        case ("OnMDINext","RgfEvMDINext","Unit") => ##"            case 0x0224 /*WM_MDINEXT*/ =>{=>
                let eObj:RgfEvMDINext = RgfEvMDINext(wParam,lParam)
                OnMDINext(eObj)
                return 0
            }"##
        case ("OnMDIMaximize","RgfEvMDIHwnd","Unit") => ##"            case 0x0225 /*WM_MDIMAXIMIZE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0225,wParam,lParam)
                OnMDIMaximize(eObj)
                return 0
            }"##
        case ("OnMDITile","RgfEvMDIDistributed","Bool") => ##"            case 0x0226 /*WM_MDITILE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0226,wParam,lParam)
                let retv = OnMDITile(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnMDICascade","RgfEvMDIDistributed","Bool") => ##"            case 0x0227 /*WM_MDICASCADE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0227,wParam,lParam)
                let retv = OnMDICascade(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnMDIIconArrange","RgfEvCore","Unit") => ##"            case 0x0228 /*WM_MDIICONARRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0228,wParam,lParam)
                OnMDIIconArrange(eObj)
                return 0
            }"##
        case ("OnMDIGetActive","RgfEvCore","RgfHwnd") => ##"            case 0x0229 /*WM_MDIGETACTIVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0229,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnMDIGetActive(eObj)))
                return retv
            }"##
        case ("OnMDISetMenu","RgfEvMDISetMenu","CPointer<Unit>") => ##"            case 0x0230 /*WM_MDISETMENU*/ =>{=>
                let eObj:RgfEvMDISetMenu = RgfEvMDISetMenu(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnMDISetMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnEnterSizeMove","RgfEvCore","Unit") => ##"            case 0x0231 /*WM_ENTERSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0231,wParam,lParam)
                OnEnterSizeMove(eObj)
                return 0
            }"##
        case ("OnExitSizeMove","RgfEvCore","Unit") => ##"            case 0x0232 /*WM_EXITSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0232,wParam,lParam)
                OnExitSizeMove(eObj)
                return 0
            }"##
        case ("OnDropFiles","RgfEvDropFiles","Unit") => ##"            case 0x0233 /*WM_DROPFILES*/ =>{=>
                let eObj:RgfEvDropFiles = RgfEvDropFiles(wParam,lParam)
                OnDropFiles(eObj)
                return 0
            }"##
        case ("OnMDIRefreshMenu","RgfEvCore","CPointer<Unit>") => ##"            case 0x0234 /*WM_MDIREFRESHMENU*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0234,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(OnMDIRefreshMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("OnPointerDeviceChange","RgfEvCore","Unit") => ##"            case 0x238 /*WM_POINTERDEVICECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x238,wParam,lParam)
                OnPointerDeviceChange(eObj)
                return 0
            }"##
        case ("OnPointerDeviceInRange","RgfEvCore","Unit") => ##"            case 0x239 /*WM_POINTERDEVICEINRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x239,wParam,lParam)
                OnPointerDeviceInRange(eObj)
                return 0
            }"##
        case ("OnPointerDeviceOutOfRange","RgfEvCore","Unit") => ##"            case 0x23a /*WM_POINTERDEVICEOUTOFRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x23a,wParam,lParam)
                OnPointerDeviceOutOfRange(eObj)
                return 0
            }"##
        case ("OnTouch","RgfEvTouch","Unit") => ##"            case 0x0240 /*WM_TOUCH*/ =>{=>
                let eObj:RgfEvTouch = RgfEvTouch(wParam,lParam)
                OnTouch(eObj)
                return 0
            }"##
        case ("OnNcPointerUpdate","RgfEvNcPointer","Unit") => ##"            case 0x0241 /*WM_NCPOINTERUPDATE*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0241,wParam,lParam)
                OnNcPointerUpdate(eObj)
                return 0
            }"##
        case ("OnNcPointerDown","RgfEvNcPointer","Unit") => ##"            case 0x0242 /*WM_NCPOINTERDOWN*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0242,wParam,lParam)
                OnNcPointerDown(eObj)
                return 0
            }"##
        case ("OnNcPointerUp","RgfEvNcPointer","Unit") => ##"            case 0x0243 /*WM_NCPOINTERUP*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0243,wParam,lParam)
                OnNcPointerUp(eObj)
                return 0
            }"##
        case ("OnPointerUpdate","RgfEvPointer","Unit") => ##"            case 0x0245 /*WM_POINTERUPDATE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0245,wParam,lParam)
                OnPointerUpdate(eObj)
                return 0
            }"##
        case ("OnPointerDown","RgfEvPointer","Unit") => ##"            case 0x0246 /*WM_POINTERDOWN*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0246,wParam,lParam)
                OnPointerDown(eObj)
                return 0
            }"##
        case ("OnPointerUp","RgfEvPointer","Unit") => ##"            case 0x0247 /*WM_POINTERUP*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                OnPointerUp(eObj)
                return 0
            }"##
        case ("OnPointerEnter","RgfEvPointer","Unit") => ##"            case 0x0249 /*WM_POINTERENTER*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                OnPointerEnter(eObj)
                return 0
            }"##
        case ("OnPointerLeave","RgfEvPointer","Unit") => ##"            case 0x024a /*WM_POINTERLEAVE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x024a,wParam,lParam)
                OnPointerLeave(eObj)
                return 0
            }"##
        case ("OnPointerActivate","RgfEvPointerActivate","RgfEmPointerActivate") => ##"            case 0x024b /*WM_POINTERACTIVATE*/ =>{=>
                let eObj:RgfEvPointerActivate = RgfEvPointerActivate(wParam,lParam)
                let retv = Int64(RgfEmPointerActivate.e2Num(OnPointerActivate(eObj)))
                return retv
            }"##
        case ("OnPointerCaptureChanged","RgfEvPointerCaptureChanged","Unit") => ##"            case 0x024c /*WM_POINTERCAPTURECHANGED*/ =>{=>
                let eObj:RgfEvPointerCaptureChanged = RgfEvPointerCaptureChanged(wParam,lParam)
                OnPointerCaptureChanged(eObj)
                return 0
            }"##
        case ("OnTouchHitTesting","RgfEvTouchHitTesting","Int64") => ##"            case 0x024d /*WM_TOUCHHITTESTING*/ =>{=>
                let eObj:RgfEvTouchHitTesting = RgfEvTouchHitTesting(wParam,lParam)
                let retv = OnTouchHitTesting(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("OnPointerWheel","RgfEvPointerWheel","Unit") => ##"            case 0x024e /*WM_POINTERWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024e,wParam,lParam)
                OnPointerWheel(eObj)
                return 0
            }"##
        case ("OnPointerHWheel","RgfEvPointerWheel","Unit") => ##"            case 0x024f /*WM_POINTERHWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024f,wParam,lParam)
                OnPointerHWheel(eObj)
                return 0
            }"##
        case ("OnPointerHitTest","RgfEvCore","Unit") => ##"            case 0x0250 /*DM_POINTERHITTEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0250,wParam,lParam)
                OnPointerHitTest(eObj)
                return 0
            }"##
        case ("OnPointerRoutedTo","RgfEvCore","Unit") => ##"            case 0x0251 /*WM_POINTERROUTEDTO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0251,wParam,lParam)
                OnPointerRoutedTo(eObj)
                return 0
            }"##
        case ("OnPointerRoutedAway","RgfEvCore","Unit") => ##"            case 0x0252 /*WM_POINTERROUTEDAWAY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0252,wParam,lParam)
                OnPointerRoutedAway(eObj)
                return 0
            }"##
        case ("OnPointerRoutedReleased","RgfEvCore","Unit") => ##"            case 0x0253 /*WM_POINTERROUTEDRELEASED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0253,wParam,lParam)
                OnPointerRoutedReleased(eObj)
                return 0
            }"##
        case ("OnImeSetContext","RgfEvImeSetContext","Int64") => ##"            case 0x0281 /*WM_IME_SETCONTEXT*/ =>{=>
                let eObj:RgfEvImeSetContext = RgfEvImeSetContext(wParam,lParam)
                return OnImeNotify(eObj)
            }
            case 0x0282 /*WM_IME_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0282,wParam,lParam)
                return OnImeNotify(eObj)
            }"##
        case ("OnImeControl","RgfEvCore","Int64") => ##"            case 0x0283 /*WM_IME_CONTROL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0283,wParam,lParam)
                return 0
            }
            case 0x0284 /*WM_IME_COMPOSITIONFULL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0284,wParam,lParam)
                OnImeCompositionFull(eObj)
                return 0
            }"##
        case ("OnImeSelect","RgfEvImeSelect","Unit") => ##"            case 0x0285 /*WM_IME_SELECT*/ =>{=>
                let eObj:RgfEvImeSelect = RgfEvImeSelect(wParam,lParam)
                OnImeSelect(eObj)
                return 0
            }"##
        case ("OnImeChar","RgfEvChar","Unit") => ##"            case 0x0286 /*WM_IME_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0286,wParam,lParam)
                OnImeChar(eObj)
                return 0
            }"##
        case ("OnImeRequest","RgfEvCore","Int64") => ##"            case 0x0288 /*WM_IME_REQUEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0288,wParam,lParam)
                return 0
            }
            case 0x0290 /*WM_IME_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0290,wParam,lParam)
                OnImeKeyDown(eObj)
                return 0
            }"##
        case ("OnImeKeyUp","RgfEvKey","Unit") => ##"            case 0x0291 /*WM_IME_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0291,wParam,lParam)
                OnImeKeyUp(eObj)
                return 0
            }"##
        case ("OnMouseHover","RgfEvMouse","Unit") => ##"            case 0x02A1 /*WM_MOUSEHOVER*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x02A1,wParam,lParam)
                OnMouseHover(eObj)
                return 0
            }"##
        case ("OnMouseLeave","RgfEvCore","Unit") => ##"            case 0x02A3 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A3,wParam,lParam)
                OnMouseLeave(eObj)
                return 0
            }"##
        case ("OnNcMouseHover","RgfEvNcMouseHit","Unit") => ##"            case 0x02A0 /*WM_NCMOUSELEAVE*/ =>{=>
                let eObj:RgfEvNcMouseHit = RgfEvNcMouseHit(wParam,lParam)
                OnNcMouseHover(eObj)
                return 0
            }"##
        case ("OnNcMouseLeave","RgfEvCore","Unit") => ##"            case 0x02A2 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A2,wParam,lParam)
                OnNcMouseLeave(eObj)
                return 0
            }"##
        case ("OnWtsSessionChange","RgfEvWtsSessionChange","Unit") => ##"            case 0x02B1 /*WM_WTSSESSION_CHANGE*/ =>{=>
                let eObj:RgfEvWtsSessionChange = RgfEvWtsSessionChange(wParam,lParam)
                OnWtsSessionChange(eObj)
                return 0
            }"##
        case ("OnDpiChanged","RgfEvDpiChanged","Unit") => ##"            case 0x02e0 /*WM_DPICHANGED*/ =>{=>
                let eObj:RgfEvDpiChanged = RgfEvDpiChanged(wParam,lParam)
                OnDpiChanged(eObj)
                return 0
            }"##
        case ("OnDpiChangedBeforeParent","RgfEvCore","Unit") => ##"            case 0x02e2 /*WM_DPICHANGED_BEFOREPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e2,wParam,lParam)
                OnDpiChangedBeforeParent(eObj)
                return 0
            }"##
        case ("OnDpiChangedAfterParent","RgfEvCore","Unit") => ##"            case 0x02e3 /*WM_DPICHANGED_AFTERPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e3,wParam,lParam)
                OnDpiChangedAfterParent(eObj)
                return 0
            }"##
        case ("OnGetDpiScaledSize","RgfEvGetDpiScaledSize","Bool") => ##"            case 0x02e4 /*WM_GETDPISCALEDSIZE*/ =>{=>
                let eObj:RgfEvGetDpiScaledSize = RgfEvGetDpiScaledSize(wParam,lParam)
                let retv = OnGetDpiScaledSize(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnCut","RgfEvCore","Unit") => ##"            case 0x0300 /*WM_CUT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                OnCut(eObj)
                return 0
            }"##
        case ("OnCopy","RgfEvCore","Unit") => ##"            case 0x0301 /*WM_COPY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                OnCopy(eObj)
                return 0
            }"##
        case ("OnPaste","RgfEvCore","Unit") => ##"            case 0x0302 /*WM_PASTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0302,wParam,lParam)
                OnPaste(eObj)
                return 0
            }"##
        case ("OnClear","RgfEvCore","Unit") => ##"            case 0x0303 /*WM_CLEAR*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0303,wParam,lParam)
                OnClear(eObj)
                return 0
            }"##
        case ("OnUnDo","RgfEvCore","Bool") => ##"            case 0x0304 /*WM_UNDO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0304,wParam,lParam)
                let retv = OnUnDo(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnRenderFormat","RgfEvRenderFormat","Unit") => ##"            case 0x0305 /*WM_RENDERFORMAT*/ =>{=>
                let eObj:RgfEvRenderFormat = RgfEvRenderFormat(wParam,lParam)
                OnRenderFormat(eObj)
                return 0
            }"##
        case ("OnRenderAllFormats","RgfEvCore","Unit") => ##"            case 0x0306 /*WM_RENDERALLFORMATS*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0306,wParam,lParam)
                OnRenderAllFormats(eObj)
                return 0
            }"##
        case ("OnDestroyClipboard","RgfEvCore","Unit") => ##"            case 0x0307 /*WM_DESTROYCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0307,wParam,lParam)
                OnDestroyClipboard(eObj)
                return 0
            }"##
        case ("OnDrawClipboard","RgfEvCore","Unit") => ##"            case 0x0308 /*WM_DRAWCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0308,wParam,lParam)
                OnDrawClipboard(eObj)
                return 0
            }"##
        case ("OnPaintClipboard","RgfEvPaintClipboard","Unit") => ##"            case 0x0309 /*WM_PAINTCLIPBOARD*/ =>{=>
                let eObj:RgfEvPaintClipboard = RgfEvPaintClipboard(wParam,lParam)
                OnPaintClipboard(eObj)
                return 0
            }"##
        case ("OnVScrollClipboard","RgfEvScrollClipboard","Unit") => ##"            case 0x030A /*WM_VSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030A,wParam,lParam)
                OnVScrollClipboard(eObj)
                return 0
            }"##
        case ("OnHScrollClipboard","RgfEvScrollClipboard","Unit") => ##"            case 0x030E /*WM_HSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030E,wParam,lParam)
                OnHScrollClipboard(eObj)
                return 0
            }"##
        case ("OnSizeClipboard","RgfEvSizeClipboard","Unit") => ##"            case 0x030B /*WM_SIZECLIPBOARD*/ =>{=>
                let eObj:RgfEvSizeClipboard = RgfEvSizeClipboard(wParam,lParam)
                OnSizeClipboard(eObj)
                return 0
            }"##
        case ("OnAskCbFormatName","RgfEvAskCbFormatName","Unit") => ##"            case 0x030C /*WM_ASKCBFORMATNAME*/ =>{=>
                let eObj:RgfEvAskCbFormatName = RgfEvAskCbFormatName(wParam,lParam)
                OnAskCbFormatName(eObj)
                return 0
            }"##
        case ("OnChangeCbChain","RgfEvChangeCbChain","Unit") => ##"            case 0x030D /*WM_CHANGECBCHAIN*/ =>{=>
                let eObj:RgfEvChangeCbChain = RgfEvChangeCbChain(wParam,lParam)
                OnChangeCbChain(eObj)
                return 0
            }"##
        case ("OnQueryNewPalette","RgfEvCore","Bool") => ##"            case 0x030F /*WM_QUERYNEWPALETTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x030F,wParam,lParam)
                let retv = OnQueryNewPalette(eObj)
                return if(retv){1}else{0}
            }"##
        case ("OnPalletteIsChanging","RgfEvPallette","Unit") => ##"            case 0x0310 /*WM_PALETTEISCHANGING*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0310,wParam,lParam)
                OnPalletteIsChanging(eObj)
                return 0
            }"##
        case ("OnPalletteChanged","RgfEvPallette","Unit") => ##"            case 0x0311 /*WM_PALETTECHANGED*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0311,wParam,lParam)
                OnPalletteChanged(eObj)
                return 0
            }"##
        case ("OnHotKey","RgfEvHotKey","Unit") => ##"            case 0x0312 /*WM_HOTKEY*/ =>{=>
                let eObj:RgfEvHotKey = RgfEvHotKey(wParam,lParam)
                OnHotKey(eObj)
                return 0
            }"##
        case ("OnPrint","RgfEvPrint","Unit") => ##"            case 0x0317 /*WM_PRINT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0317,wParam,lParam)
                OnPrint(eObj)
                return 0
            }"##
        case ("OnPrintClient","RgfEvPrint","Unit") => ##"            case 0x0318 /*WM_PRINTCLIENT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0318,wParam,lParam)
                OnPrintClient(eObj)
                return 0
            }"##
        case ("OnAppCommand","RgfEvAppCommand","Unit") => ##"            case 0x0319 /*WM_APPCOMMAND*/ =>{=>
                let eObj:RgfEvAppCommand = RgfEvAppCommand(wParam,lParam)
                OnAppCommand(eObj)
                return 1
            }"##
        case ("OnThemeChanged","RgfEvCore","Unit") => ##"            case 0x031A /*WM_THEMECHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031A,wParam,lParam)
                OnThemeChanged(eObj)
                return 0
            }"##
        case ("OnClipboardUpdate","RgfEvCore","Unit") => ##"            case 0x031d /*WM_CLIPBOARDUPDATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031d,wParam,lParam)
                OnClipboardUpdate(eObj)
                return 0
            }"##
        case ("OnDwmCompositionChanged","RgfEvCore","Unit") => ##"            case 0x031e /*WM_DWMCOMPOSITIONCHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031e,wParam,lParam)
                OnDwmCompositionChanged(eObj)
                return 0
            }"##
        case ("OnDwmNcRenderingChanged","RgfEvDwmNcRenderingChanged","Unit") => ##"            case 0x031f /*WM_DWMNCRENDERINGCHANGED*/ =>{=>
                let eObj:RgfEvDwmNcRenderingChanged = RgfEvDwmNcRenderingChanged(wParam,lParam)
                OnDwmNcRenderingChanged(eObj)
                return 0
            }"##
        case ("OnDwmColorizationColorChanged","RgfEvDwmColorizationColorChanged","Unit") => ##"            case 0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/ =>{=>
                let eObj:RgfEvDwmColorizationColorChanged = RgfEvDwmColorizationColorChanged(wParam,lParam)
                OnDwmColorizationColorChanged(eObj)
                return 0
            }"##
        case ("OnDwmWindowMaximizedChange","RgfEvDwmWindowMaximizedChange","Unit") => ##"            case 0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/ =>{=>
                let eObj:RgfEvDwmWindowMaximizedChange = RgfEvDwmWindowMaximizedChange(wParam,lParam)
                OnDwmWindowMaximizedChange(eObj)
                return 0
            }"##
        case ("OnDwmSendIconicThumbnail","RgfEvDwmSendIconicThumbnail","Unit") => ##"            case 0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/ =>{=>
                let eObj:RgfEvDwmSendIconicThumbnail = RgfEvDwmSendIconicThumbnail(wParam,lParam)
                OnDwmSendIconicThumbnail(eObj)
                return 0
            }"##
        case ("OnDwmSendIconicLivePreviewBitmap","RgfEvCore","Unit") => ##"            case 0x0326 /*WM_DWMSENDICONICLIVEPREVIEWBITMAP*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0326,wParam,lParam)
                OnDwmSendIconicLivePreviewBitmap(eObj)
                return 0
            }"##
        case ("OnGetTitleBarInfoEx","RgfEvGetTitleBarInfoEx","Unit") => ##"            case 0x033f /*WM_GETTITLEBARINFOEX*/ =>{=>
                let eObj:RgfEvGetTitleBarInfoEx = RgfEvGetTitleBarInfoEx(wParam,lParam)
                OnGetTitleBarInfoEx(eObj)
                return 0
            }"##
        case _ => ""
    }
}
