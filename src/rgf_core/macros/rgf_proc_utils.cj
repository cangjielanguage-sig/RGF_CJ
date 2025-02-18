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
        case ("onCreate","RgfEvCreate","Bool") => ##"            case 0x0001 /*WM_CREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0001,wParam,lParam)
                let retv = onCreate(eObj)
                return if(retv){0}else{-1}
            }"##
        case ("onDestroy","RgfEvCore","Unit") => ##"            case 0x0002 /*WM_DESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0002,wParam,lParam)
                onDestroy(eObj)
                return 0
            }"##
        case ("onMove","RgfEvMove","Unit") => ##"            case 0x0003 /*WM_MOVE*/ =>{=>
                let eObj:RgfEvMove = RgfEvMove(wParam,lParam)
                onMove(eObj)
                return 0
            }"##
        case ("onSize","RgfEvSize","Unit") => ##"            case 0x0005 /*WM_SIZE*/ =>{=>
                let eObj:RgfEvSize = RgfEvSize(wParam,lParam)
                onSize(eObj)
                return 0
            }"##
        case ("onActivate","RgfEvActivate","Unit") => ##"            case 0x0006 /*WM_ACTIVATE*/ =>{=>
                let eObj:RgfEvActivate = RgfEvActivate(wParam,lParam)
                onActivate(eObj)
                return 0
            }"##
        case ("onSetFocus","RgfEvSetFocus","Unit") => ##"            case 0x0007 /*WM_SETFOCUS*/ =>{=>
                let eObj:RgfEvSetFocus = RgfEvSetFocus(wParam,lParam)
                onSetFocus(eObj)
                return 0
            }"##
        case ("onKillFocus","RgfEvKillFocus","Unit") => ##"            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
                let eObj:RgfEvKillFocus = RgfEvKillFocus(wParam,lParam)
                onKillFocus(eObj)
                return 0
            }"##
        case ("onEnable","RgfEvEnable","Unit") => ##"            case 0x000A /*WM_ENABLE*/ =>{=>
                let eObj:RgfEvEnable = RgfEvEnable(wParam,lParam)
                onEnable(eObj)
                return 0
            }"##
        case ("onSetRedraw","RgfEvSetRedraw","Unit") => ##"            case 0x000B /*WM_SETREDRAW*/ =>{=>
                let eObj:RgfEvSetRedraw = RgfEvSetRedraw(wParam,lParam)
                onSetRedraw(eObj)
                return 0
            }"##
        case ("onSetText","RgfEvSetText","Bool") => ##"            case 0x000C /*WM_SETTEXT*/ =>{=>
                let eObj:RgfEvSetText = RgfEvSetText(wParam,lParam)
                let retv:Bool = onSetText(eObj)
                return Int64(if(retv){1}else{0})
            }"##
        case ("onGetText","RgfEvGetText","Int64") => ##"            case 0x000D /*WM_GETTEXT*/ =>{=>
                let eObj:RgfEvGetText = RgfEvGetText(wParam,lParam)
                var retv:Int64 = onGetText(eObj)
                if(eObj.isOverride){
                    retv = eObj.postProcess(retv)
                }
                return retv
            }"##
        case ("onGetTextlength","RgfEvCore","Int64") => ##"            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x000E,wParam,lParam)
                let retv:Int64 = onGetTextlength(eObj)
                return Int64(retv)
            }"##
        case ("onCloss","RgfEvCore","Unit") => ##"            case 0x0010 /*WM_CLOSE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0010,wParam,lParam)
                onCloss(eObj)
                return 0
            }"##
        case ("onQueryEndSession","RgfEvQueryEndSession","Bool") => ##"            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
                let eObj:RgfEvQueryEndSession = RgfEvQueryEndSession(wParam,lParam)
                let retv:Int64 = if(onQueryEndSession(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("onQueryOpen","RgfEvCore","Bool") => ##"            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0013,wParam,lParam)
                let retv:Int64 = if(onQueryOpen(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("onEndSession","RgfEvEndSession","Unit") => ##"            case 0x0016 /*WM_ENDSESSION*/ =>{=>
                let eObj:RgfEvEndSession = RgfEvEndSession(wParam,lParam)
                onEndSession(eObj)
                return 0
            }"##
        case ("onSysColorChange","RgfEvCore","Unit") => ##"            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0015,wParam,lParam)
                onSysColorChange(eObj)
                return 0
            }"##
        case ("onShowWindow","RgfEvShow","Unit") => ##"            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
                let eObj:RgfEvShow = RgfEvShow(wParam,lParam)
                onShowWindow(eObj)
                return 0
            }"##
        case ("onSettingChange","RgfEvSettingChange","Unit") => ##"            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
                let eObj:RgfEvSettingChange = RgfEvSettingChange(wParam,lParam)
                onSettingChange(eObj)
                return 0
            }"##
        case ("onDevModeChange","RgfEvDevModeChange","Unit") => ##"            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
                let eObj:RgfEvDevModeChange = RgfEvDevModeChange(wParam,lParam)
                onDevModeChange(eObj)
                return 0
            }"##
        case ("onActivateApp","RgfEvActivateApp","Unit") => ##"            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
                let eObj:RgfEvActivateApp = RgfEvActivateApp(wParam,lParam)
                onActivateApp(eObj)
                return 0
            }"##
        case ("onFontChange","RgfEvCore","Unit") => ##"            case 0x001D /*WM_FONTCHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001D,wParam,lParam)
                onFontChange(eObj)
                return 0
            }"##
        case ("onTimeChange","RgfEvCore","Unit") => ##"            case 0x001E /*WM_TIMECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001E,wParam,lParam)
                onTimeChange(eObj)
                return 0
            }"##
        case ("onCancelMode","RgfEvCore","Unit") => ##"            case 0x001F /*WM_CANCELMODE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x001F,wParam,lParam)
                onCancelMode(eObj)
                return 0
            }"##
        case ("onSetCursor","RgfEvSetCursor","Unit") => ##"            case 0x0020 /*WM_SETCURSOR*/ =>{=>
                let eObj:RgfEvSetCursor = RgfEvSetCursor(wParam,lParam)
                onSetCursor(eObj)
                return 0
            }"##
        case ("onMouseActivate","RgfEvMouseActivate","RgfEmMouseActivate") => ##"            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
                let eObj:RgfEvMouseActivate = RgfEvMouseActivate(wParam,lParam)
                let retv:UInt8 = RgfEmMouseActivate.e2Num(onMouseActivate(eObj))
                return Int64(retv)
            }"##
        case ("onChildActivate","RgfEvCore","Unit") => ##"            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0022,wParam,lParam)
                onChildActivate(eObj)
                return 0
            }"##
        case ("onQueueSync","RgfEvCore","Unit") => ##"            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0023,wParam,lParam)
                onQueueSync(eObj)
                return 0
            }"##
        case ("onGetMinMaxInfo","RgfEvGetMinMaxInfo","Unit") => ##"            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
                let eObj:RgfEvGetMinMaxInfo = RgfEvGetMinMaxInfo(wParam,lParam)
                onGetMinMaxInfo(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("onNextDlgCtl","RgfEvNextDlgCtl","Unit") => ##"            case 0x0028 /*WM_NEXTDLGCTL*/ =>{=>
                let eObj:RgfEvNextDlgCtl = RgfEvNextDlgCtl(wParam,lParam)
                onNextDlgCtl(eObj)
                return 0
            }"##
        case ("onDrawItem","RgfEvDrawItem","Bool") => ##"            case 0x002B /*WM_DRAWITEM*/ =>{=>
                let eObj:RgfEvDrawItem = RgfEvDrawItem(wParam,lParam)
                let retv = onDrawItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("onMeasureItem","RgfEvMeasureItem","Bool") => ##"            case 0x002C /*WM_MEASUREITEM*/ =>{=>
                let eObj:RgfEvMeasureItem = RgfEvMeasureItem(wParam,lParam)
                let retv = onMeasureItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("onDeleteItem","RgfEvDeleteItem","Bool") => ##"            case 0x002D /*WM_DELETEITEM*/ =>{=>
                let eObj:RgfEvDeleteItem = RgfEvDeleteItem(wParam,lParam)
                let retv = onDeleteItem(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("onVKeyToItem","RgfEvVKeyToItem","Int64") => ##"            case 0x002E /*WM_VKEYTOITEM*/ =>{=>
                let eObj:RgfEvVKeyToItem = RgfEvVKeyToItem(wParam,lParam)
                let retv = onVKeyToItem(eObj)
                return retv
            }"##
        case ("onSetFont","RgfEvSetFont","Unit") => ##"            case 0x0030 /*WM_SETFONT*/ =>{=>
                let eObj:RgfEvSetFont = RgfEvSetFont(wParam,lParam)
                onSetFont(eObj)
                return 0
            }"##
        case ("onGetFont","RgfEvCore","CPointer<Unit>") => ##"            case 0x0031 /*WM_GETFONT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0031,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onGetFont(eObj).toUIntNative()))
                return retv
            }"##
        case ("onSetHotKey","RgfEvSetHotKey","Int64") => ##"            case 0x0032 /*WM_SETHOTKEY*/ =>{=>
                let eObj:RgfEvSetHotKey = RgfEvSetHotKey(wParam,lParam)
                let retv = onSetHotKey(eObj)
                return retv
            }"##
        case ("onGetHotKey","RgfEvCore","Int64") => ##"            case 0x0033 /*WM_GETHOTKEY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0033,wParam,lParam)
                let retv = onGetHotKey(eObj)
                return retv
            }"##
        case ("onQueryDragIcon","RgfEvCore","CPointer<Unit>") => ##"            case 0x0037 /*WM_QUERYDRAGICON*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0037,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onQueryDragIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCompareItem","RgfEvCompareItem","RgfEmCompare") => ##"            case 0x0039 /*WM_COMPAREITEM*/ =>{=>
                let eObj:RgfEvCompareItem = RgfEvCompareItem(wParam,lParam)
                let retv:Int64 = Int64(RgfEmCompare.e2Num(onCompareItem(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("onGetObject","RgfEvGetObject","Int64") => ##"            case 0x003D /*WM_GETOBJECT*/ =>{=>
                let eObj:RgfEvGetObject = RgfEvGetObject(wParam,lParam)
                let retv = onGetObject(eObj)
                return retv
            }"##
        case ("onCompacting","RgfEvCompacting","Unit") => ##"            case 0x0041 /*WM_COMPACTING*/ =>{=>
                let eObj:RgfEvCompacting = RgfEvCompacting(wParam,lParam)
                onCompacting(eObj)
                return 0
            }"##
        case ("onWindowPosChanging","RgfEvWindowPosChange","Unit") => ##"            case 0x0046 /*WM_WINDOWPOSCHANGING*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0046, wParam,lParam)
                onWindowPosChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("onWindowPosChanged","RgfEvWindowPosChange","Unit") => ##"            case 0x0047 /*WM_WINDOWPOSCHANGED*/ =>{=>
                let eObj:RgfEvWindowPosChange = RgfEvWindowPosChange(0x0047, wParam,lParam)
                onWindowPosChanged(eObj)
                return 0
            }"##
        case ("onCopyData","RgfEvCopyData","Bool") => ##"            case 0x004A /*WM_COPYDATA*/ =>{=>
                let eObj:RgfEvCopyData = RgfEvCopyData(wParam,lParam)
                let retv = onCopyData(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return if(retv){1}else{0}
            }"##
        case ("onNotify","RgfEvCore","Int64") => ##"            case 0x004E /*WM_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x004E,wParam,lParam)
                let retv = onNotify(eObj)
                return retv
            }"##
        case ("onInputLangChangeRequest","RgfEvInputLangChangeRequest","Unit") => ##"            case 0x0050 /*WM_INPUTLANGCHANGEREQUEST*/ =>{=>
                let eObj:RgfEvInputLangChangeRequest = RgfEvInputLangChangeRequest(wParam,lParam)
                onInputLangChangeRequest(eObj)
                return 0
            }"##
        case ("onInputLangChange","RgfEvInputLangChange","Unit") => ##"            case 0x0051 /*WM_INPUTLANGCHANGE*/ =>{=>
                let eObj:RgfEvInputLangChange = RgfEvInputLangChange(wParam,lParam)
                onInputLangChange(eObj)
                return if(eObj.isOverride){1}else{0}
            }"##
        case ("onTCard","RgfEvTCard","Unit") => ##"            case 0x0052 /*WM_TCARD*/ =>{=>
                let eObj:RgfEvTCard = RgfEvTCard(wParam,lParam)
                onTCard(eObj)
                return 0
            }"##
        case ("onHelp","RgfEvHelp","Unit") => ##"            case 0x0053 /*WM_HELP*/ =>{=>
                let eObj:RgfEvHelp = RgfEvHelp(wParam,lParam)
                onHelp(eObj)
                return 1
            }"##
        case ("onNotifyFormat","RgfEvNotifyFormat","RgfEmNotifyRtv") => ##"            case 0x0055 /*WM_NOTIFYFORMAT*/ =>{=>
                let eObj:RgfEvNotifyFormat = RgfEvNotifyFormat(wParam,lParam)
                let retv:Int64 = Int64(RgfEmNotifyRtv.e2Num(onNotifyFormat(eObj)))
                return retv
            }"##
        case ("onContextMenu","RgfEvContextMenu","Unit") => ##"            case 0x007B /*WM_CONTEXTMENU*/ =>{=>
                let eObj:RgfEvContextMenu = RgfEvContextMenu(wParam,lParam)
                onContextMenu(eObj)
                return 0
            }"##
        case ("onStyleChanging","RgfEvStyleChange","Unit") => ##"            case 0x007C /*WM_STYLECHANGING*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007C,wParam,lParam)
                onStyleChanging(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("onStyleChanged","RgfEvStyleChange","Unit") => ##"            case 0x007D /*WM_STYLECHANGED*/ =>{=>
                let eObj:RgfEvStyleChange = RgfEvStyleChange(0x007D,wParam,lParam)
                onStyleChanged(eObj)
                return 0
            }"##
        case ("onDisplayChange","RgfEvDisplayChange","Unit") => ##"            case 0x007E /*WM_DISPLAYCHANGE*/ =>{=>
                let eObj:RgfEvDisplayChange = RgfEvDisplayChange(wParam,lParam)
                onDisplayChange(eObj)
                return 0
            }"##
        case ("onGetIcon","RgfEvGetIcon","CPointer<Unit>") => ##"            case 0x007F /*WM_GETICON*/ =>{=>
                let eObj:RgfEvGetIcon = RgfEvGetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onGetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onSetIcon","RgfEvSetIcon","CPointer<Unit>") => ##"            case 0x0080 /*WM_SETICON*/ =>{=>
                let eObj:RgfEvSetIcon = RgfEvSetIcon(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onSetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onNCCreate","RgfEvCreate","Bool") => ##"            case 0x0081 /*WM_NCCREATE*/ =>{=>
                let eObj:RgfEvCreate = RgfEvCreate(0x0081,wParam,lParam)
                let retv = onNCCreate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onNCDestroy","RgfEvCore","Unit") => ##"            case 0x0082 /*WM_NCDESTROY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0082,wParam,lParam)
                onNCDestroy(eObj)
                return 0
            }"##
        case ("onCalcSize","RgfEvCalcSize","Int64 ") => ##"            case 0x0083 /*WM_NCCALCSIZE*/ =>{=>
                // TODO 此处结构可以被优化
                let eObj:RgfEvCalcSize = RgfEvCalcSize(wParam,lParam)
                let retv = onCalcSize(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("onNcHitTest","RgfEvNcHitTest","RgfEmHitTest") => ##"            case 0x0084 /*WM_NCHITTEST*/ =>{=>
                let eObj:RgfEvNcHitTest = RgfEvNcHitTest(wParam,lParam)
                let retv = Int64(RgfEmHitTest.e2Num(onNcHitTest(eObj)))
                return retv
            }"##
        case ("onNcPaint","RgfEvNcPaint","Unit") => ##"            case 0x0085 /*WM_NCPAINT*/ =>{=>
                let eObj:RgfEvNcPaint = RgfEvNcPaint(hwnd,wParam,lParam)
                onNcPaint(eObj)
                eObj.postProcess(hwnd)
                return 0
            }"##
        case ("onNcActivate","RgfEvNcActivate","Bool") => ##"            case 0x0086 /*WM_NCACTIVATE*/ =>{=>
                let eObj:RgfEvNcActivate = RgfEvNcActivate(wParam,lParam)
                let retv = onNcActivate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onGetDlgCode","RgfEvGetDlgCode","Int64") => ##"            case 0x0087 /*WM_GETDLGCODE*/ =>{=>
                let eObj:RgfEvGetDlgCode = RgfEvGetDlgCode(wParam,lParam)
                let retv = onGetDlgCode(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("onSyncPaint","RgfEvCore","Int64") => ##"            case 0x0088 /*WM_SYNCPAINT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0088,wParam,lParam)
                let retv = onSyncPaint(eObj)
                return retv
            }"##
        case ("onNcMouseMove","RgfEvNcMouse","Unit") => ##"            case 0x00A0 /*WM_NCMOUSEMOVE*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A0,wParam,lParam)
                onNcMouseMove(eObj)
                return 0
            }"##
        case ("onNcLButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A1 /*WM_NCLBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A1,wParam,lParam)
                onNcLButtonDown(eObj)
                return 0
            }"##
        case ("onNcLButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A2 /*WM_NCLBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A2,wParam,lParam)
                onNcLButtonUp(eObj)
                return 0
            }"##
        case ("onNcLButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A3 /*WM_NCLBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A3,wParam,lParam)
                onNcLButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcRButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A4 /*WM_NCRBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A4,wParam,lParam)
                onNcRButtonDown(eObj)
                return 0
            }"##
        case ("onNcRButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A5 /*WM_NCRBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A5,wParam,lParam)
                onNcRButtonUp(eObj)
                return 0
            }"##
        case ("onNcRButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A6 /*WM_NCRBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A6,wParam,lParam)
                onNcRButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcMButtonDown","RgfEvNcMouse","Unit") => ##"            case 0x00A7 /*WM_NCMBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A7,wParam,lParam)
                onNcMButtonDown(eObj)
                return 0
            }"##
        case ("onNcMButtonUp","RgfEvNcMouse","Unit") => ##"            case 0x00A8 /*WM_NCMBUTTONUP*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A8,wParam,lParam)
                onNcMButtonUp(eObj)
                return 0
            }"##
        case ("onNcMButtonDblClk","RgfEvNcMouse","Unit") => ##"            case 0x00A9 /*WM_NCMBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcMouse = RgfEvNcMouse(0x00A9,wParam,lParam)
                onNcMButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcXButtonDown","RgfEvNcXMouse","Unit") => ##"            case 0x00AB /*WM_NCXBUTTONDOWN*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AB,wParam,lParam)
                onNcXButtonDown(eObj)
                return 0
            }"##
        case ("onNcXButtonUp","RgfEvNcXMouse","Unit") => ##"            case 0x00AC /*WM_NCXBUTTONUP*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AC,wParam,lParam)
                onNcXButtonUp(eObj)
                return 0
            }"##
        case ("onNcXButtonDblClk","RgfEvNcXMouse","Unit") => ##"            case 0x00AD /*WM_NCXBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvNcXMouse = RgfEvNcXMouse(0x00AD,wParam,lParam)
                onNcXButtonDblClk(eObj)
                return 0
            }"##
        case ("onInputDeviceChange","RgfEvInputDeviceChange","Unit") => ##"            case 0x00FE /*WM_INPUT_DEVICE_CHANGE*/ =>{=>
                let eObj:RgfEvInputDeviceChange = RgfEvInputDeviceChange(wParam,lParam)
                onInputDeviceChange(eObj)
                return 0
            }"##
        case ("onInput","RgfEvInput","Unit") => ##"            case 0x00FF /*WM_INPUT*/ =>{=>
                let eObj:RgfEvInput = RgfEvInput(wParam,lParam)
                onInput(eObj)
                return 0
            }"##
        case ("onKeyDown","RgfEvKey","Unit") => ##"            case 0x0100 /*WM_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0100,wParam,lParam)
                onKeyDown(eObj)
                return 0
            }"##
        case ("onKeyUp","RgfEvKey","Unit") => ##"            case 0x0101 /*WM_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0101,wParam,lParam)
                onKeyUp(eObj)
                return 0
            }"##
        case ("onChar","RgfEvChar","Unit") => ##"            case 0x0102 /*WM_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0102,wParam,lParam)
                onChar(eObj)
                return 0
            }"##
        case ("onDeadChar","RgfEvChar","Unit") => ##"            case 0x0103 /*WM_DEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0103,wParam,lParam)
                onDeadChar(eObj)
                return 0
            }"##
        case ("onSysKeyDown","RgfEvKey","Unit") => ##"            case 0x0104 /*WM_SYSKEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0104,wParam,lParam)
                onSysKeyDown(eObj)
                return 0
            }"##
        case ("onSysKeyUp","RgfEvKey","Unit") => ##"            case 0x0105 /*WM_SYSKEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0105,wParam,lParam)
                onSysKeyUp(eObj)
                return 0
            }"##
        case ("onSysChar","RgfEvChar","Unit") => ##"            case 0x0106 /*WM_SYSCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0106,wParam,lParam)
                onSysChar(eObj)
                return 0
            }"##
        case ("onSysDeadChar","RgfEvChar","Unit") => ##"            case 0x0107 /*WM_SYSDEADCHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0107,wParam,lParam)
                onSysDeadChar(eObj)
                return 0
            }"##
        case ("onUniChar","RgfEvChar","Unit") => ##"            case 0x0109 /*WM_UNICHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0109,wParam,lParam)
                onUniChar(eObj)
                return 0
            }"##
        case ("onImeStartComposition","RgfEvCore","Unit") => ##"            case 0x010D /*WM_IME_STARTCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010D,wParam,lParam)
                onImeStartComposition(eObj)
                return 0
            }"##
        case ("onImeEndComposition","RgfEvCore","Unit") => ##"            case 0x010E /*WM_IME_ENDCOMPOSITION*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x010E,wParam,lParam)
                onImeEndComposition(eObj)
                return 0
            }"##
        case ("onImeComposition","RgfEvImeComposition","Unit") => ##"            case 0x010F /*WM_IME_COMPOSITION*/ =>{=>
                let eObj:RgfEvImeComposition = RgfEvImeComposition(wParam,lParam)
                onImeComposition(eObj)
                return 0
            }"##
        case ("onInitDialog","RgfEvInitDialog","Bool") => ##"            case 0x0110 /*WM_INITDIALOG*/ =>{=>
                let eObj:RgfEvInitDialog = RgfEvInitDialog(wParam,lParam)
                let retv = onInitDialog(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onCommand","RgfEvCore","Int64") => ##"            case 0x0111 /*WM_COMMAND*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0111,wParam,lParam)
                let retv = onCommand(eObj)
                return retv
            }"##
        case ("onSysCommand","RgfEvSysCommand","Int64") => ##"            case 0x0112 /*WM_SYSCOMMAND*/ =>{=>
                let eObj:RgfEvSysCommand = RgfEvSysCommand(wParam,lParam)
                let retv = onSysCommand(eObj)
                return retv
            }"##
        case ("onTimer","RgfEvTimer","Unit") => ##"            case 0x0113 /*WM_TIMER*/ =>{=>
                let eObj:RgfEvTimer = RgfEvTimer(wParam,lParam)
                onTimer(eObj)
                return 0
            }"##
        case ("onHScroll","RgfEvScroll","Unit") => ##"            case 0x0114 /*WM_HSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0114,wParam,lParam)
                onHScroll(eObj)
                return 0
            }"##
        case ("onVScroll","RgfEvScroll","Unit") => ##"            case 0x0115 /*WM_VSCROLL*/ =>{=>
                let eObj:RgfEvScroll = RgfEvScroll(0x0115,wParam,lParam)
                onVScroll(eObj)
                return 0
            }"##
        case ("onInitMenu","RgfEvInitMenu","Unit") => ##"            case 0x0116 /*WM_INITMENU*/ =>{=>
                let eObj:RgfEvInitMenu = RgfEvInitMenu(wParam,lParam)
                onInitMenu(eObj)
                return 0
            }"##
        case ("onInitMenuPopup","RgfEvInitMenuPopup","Unit") => ##"            case 0x0117 /*WM_INITMENUPOPUP*/ =>{=>
                let eObj:RgfEvInitMenuPopup = RgfEvInitMenuPopup(wParam,lParam)
                onInitMenuPopup(eObj)
                return 0
            }"##
        case ("onMenuSelect","RgfEvMenuSelect","Unit") => ##"            case 0x011F /*WM_MENUSELECT*/ =>{=>
                let eObj:RgfEvMenuSelect = RgfEvMenuSelect(wParam,lParam)
                onMenuSelect(eObj)
                return 0
            }"##
        case ("onGesture","RgfEvGesture","Unit") => ##"            case 0x0119 /*WM_GESTURE*/ =>{=>
                let eObj:RgfEvGesture = RgfEvGesture(wParam,lParam)
                onGesture(eObj)
                return 0
            }"##
        case ("onGestureNotify","RgfEvGestureNotify","Unit") => ##"            case 0x011A /*WM_GESTURENOTIFY*/ =>{=>
                let eObj:RgfEvGestureNotify = RgfEvGestureNotify(wParam,lParam)
                onGestureNotify(eObj)
                return 0
            }"##
        case ("onMenuChar","RgfEvMenuChar","RgfEmMenuCharRet") => ##"            case 0x0120 /*WM_MENUCHAR*/ =>{=>
                let eObj:RgfEvMenuChar = RgfEvMenuChar(wParam,lParam)
                let retv = Int64(RgfEmMenuCharRet.e2Num(onMenuChar(eObj)))
                return retv
            }"##
        case ("onEnterIdle","RgfEvEnterIdle","Unit") => ##"            case 0x0121 /*WM_ENTERIDLE*/ =>{=>
                let eObj:RgfEvEnterIdle = RgfEvEnterIdle(wParam,lParam)
                onEnterIdle(eObj)
                return 0
            }"##
        case ("onMenuRButtonUp","RgfEvMenuIdx","Unit") => ##"            case 0x0122 /*WM_MENURBUTTONUP*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0122, wParam,lParam)
                onMenuRButtonUp(eObj)
                return 0
            }"##
        case ("onMenuDrag","RgfEvMenuIdx","RgfEmMenuDragRet") => ##"            case 0x0123 /*WM_MENUDRAG*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0123, wParam,lParam)
                let retv = Int64(RgfEmMenuDragRet.e2Num(onMenuDrag(eObj)))
                return retv
            }"##
        case ("onMenuGetObject","RgfEvMenuGetObject","RgfEmMenuGetObjectRet") => ##"            case 0x0124 /*WM_MENUGETOBJECT*/ =>{=>
                let eObj:RgfEvMenuGetObject = RgfEvMenuGetObject(wParam,lParam)
                let retv = Int64(RgfEmMenuGetObjectRet.e2Num(onMenuGetObject(eObj)))
                if(eObj.isOverride){
                    eObj.postProcess
                }
                return retv
            }"##
        case ("onUnInitMenuPopup","RgfEvUnInitMenuPopup","Unit") => ##"            case 0x0125 /*WM_UNINITMENUPOPUP*/ =>{=>
                let eObj:RgfEvUnInitMenuPopup = RgfEvUnInitMenuPopup(wParam,lParam)
                onUnInitMenuPopup(eObj)
                return 0
            }"##
        case ("onMenuCommand","RgfEvMenuIdx","Unit") => ##"            case 0x0126 /*WM_MENUCOMMAND*/ =>{=>
                let eObj:RgfEvMenuIdx = RgfEvMenuIdx(0x0126, wParam,lParam)
                onMenuCommand(eObj)
                return 0
            }"##
        case ("onChangeUIState","RgfEvUIState","Unit") => ##"            case 0x0127 /*WM_CHANGEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0127,wParam,lParam)
                onChangeUIState(eObj)
                return 0
            }"##
        case ("onUpdateUIState","RgfEvUIState","Unit") => ##"            case 0x0128 /*WM_UPDATEUISTATE*/ =>{=>
                let eObj:RgfEvUIState = RgfEvUIState(0x0128,wParam,lParam)
                onUpdateUIState(eObj)
                return 0
            }"##
        case ("onQueryUIState","RgfEvCore","Int64") => ##"            case 0x0129 /*WM_QUERYUISTATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0129,wParam,lParam)
                let retv = onQueryUIState(eObj)
                return retv
            }"##
        case ("onCtlColorMsgBox","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0132 /*WM_CTLCOLORMSGBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0132 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorMsgBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorEdit","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0133 /*WM_CTLCOLOREDIT*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0133 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorEdit(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorListBox","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0134 /*WM_CTLCOLORLISTBOX*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0134 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorListBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorBtn","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0135 /*WM_CTLCOLORBTN*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0135 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorBtn(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorDlg","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0136 /*WM_CTLCOLORDLG*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0136 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorDlg(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorScrollBar","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0137 /*WM_CTLCOLORSCROLLBAR*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0137 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorScrollBar(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorStatic","RgfEvCtlColor","CPointer<Unit>") => ##"            case 0x0138 /*WM_CTLCOLORSTATIC*/ =>{=>
                let eObj:RgfEvCtlColor = RgfEvCtlColor(0x0138 ,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onCtlColorStatic(eObj).toUIntNative()))
                return retv
            }"##
        case ("onMouseMove","RgfEvMouse","Unit") => ##"            case 0x0200 /*WM_MOUSEMOVE*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0200,wParam,lParam)
                onMouseMove(eObj)
                return 0
            }"##
        case ("onLButtonDown","RgfEvMouse","Unit") => ##"            case 0x0201 /*WM_LBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0201,wParam,lParam)
                onLButtonDown(eObj)
                return 0
            }"##
        case ("onLButtonUp","RgfEvMouse","Unit") => ##"            case 0x0202 /*WM_LBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0202,wParam,lParam)
                onLButtonUp(eObj)
                return 0
            }"##
        case ("onLButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0203 /*WM_LBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0203,wParam,lParam)
                onLButtonDblClk(eObj)
                return 0
            }"##
        case ("onRButtonDown","RgfEvMouse","Unit") => ##"            case 0x0204 /*WM_RBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0204,wParam,lParam)
                onRButtonDown(eObj)
                return 0
            }"##
        case ("onRButtonUp","RgfEvMouse","Unit") => ##"            case 0x0205 /*WM_RBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0205,wParam,lParam)
                onRButtonUp(eObj)
                return 0
            }"##
        case ("onRButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0206 /*WM_RBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0206,wParam,lParam)
                onRButtonDblClk(eObj)
                return 0
            }"##
        case ("onMButtonDown","RgfEvMouse","Unit") => ##"            case 0x0207 /*WM_MBUTTONDOWN*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0207,wParam,lParam)
                onMButtonDown(eObj)
                return 0
            }"##
        case ("onMButtonUp","RgfEvMouse","Unit") => ##"            case 0x0208 /*WM_MBUTTONUP*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0208,wParam,lParam)
                onMButtonUp(eObj)
                return 0
            }"##
        case ("onMButtonDblClk","RgfEvMouse","Unit") => ##"            case 0x0209 /*WM_MBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x0209,wParam,lParam)
                onMButtonDblClk(eObj)
                return 0
            }"##
        case ("onMouseWheel","RgfEvMouseWheel","Unit") => ##"            case 0x020A /*WM_MOUSEWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020A,wParam,lParam)
                onMouseWheel(eObj)
                return 0
            }"##
        case ("onXButtonDown","RgfEvXMouse","Unit") => ##"            case 0x020B /*WM_XBUTTONDOWN*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020B,wParam,lParam)
                onXButtonDown(eObj)
                return 0
            }"##
        case ("onXButtonUp","RgfEvXMouse","Unit") => ##"            case 0x020C /*WM_XBUTTONUP*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020C,wParam,lParam)
                onXButtonUp(eObj)
                return 0
            }"##
        case ("onXButtonDblClk","RgfEvXMouse","Unit") => ##"            case 0x020D /*WM_XBUTTONDBLCLK*/ =>{=>
                let eObj:RgfEvXMouse = RgfEvXMouse(0x020D,wParam,lParam)
                onXButtonDblClk(eObj)
                return 0
            }"##
        case ("onMouseHWheel","RgfEvMouseWheel","Unit") => ##"            case 0x020E /*WM_MOUSEHWHEEL*/ =>{=>
                let eObj:RgfEvMouseWheel = RgfEvMouseWheel(0x020E,wParam,lParam)
                onMouseHWheel(eObj)
                return 0
            }"##
        case ("onParentNotify","RgfEvParentNotify","Unit") => ##"            case 0x0210 /*WM_PARENTNOTIFY*/ =>{=>
                let eObj:RgfEvParentNotify = RgfEvParentNotify(wParam,lParam)
                onParentNotify(eObj)
                return 0
            }"##
        case ("onEnterMenuLoop","RgfEvMenuLoop","Unit") => ##"            case 0x0211 /*WM_ENTERMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0211,wParam,lParam)
                onEnterMenuLoop(eObj)
                return 0
            }"##
        case ("onExitMenuLoop","RgfEvMenuLoop","Unit") => ##"            case 0x0212 /*WM_EXITMENULOOP*/ =>{=>
                let eObj:RgfEvMenuLoop = RgfEvMenuLoop(0x0212,wParam,lParam)
                onExitMenuLoop(eObj)
                return 0
            }"##
        case ("onNextMenu","RgfEvNextMenu","Unit") => ##"            case 0x0213 /*WM_NEXTMENU*/ =>{=>
                let eObj:RgfEvNextMenu = RgfEvNextMenu(wParam,lParam)
                onNextMenu(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 0
            }"##
        case ("onSizing","RgfEvSizing","Unit") => ##"            case 0x0214 /*WM_SIZING*/ =>{=>
                let eObj:RgfEvSizing = RgfEvSizing(wParam,lParam)
                onSizing(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 1
            }"##
        case ("onCaptureChanged","RgfEvCaptureChanged","Unit") => ##"            case 0x0215 /*WM_CAPTURECHANGED*/ =>{=>
                let eObj:RgfEvCaptureChanged = RgfEvCaptureChanged(wParam,lParam)
                onCaptureChanged(eObj)
                return 0
            }"##
        case ("onMoving","RgfEvMoving","Unit") => ##"            case 0x0216 /*WM_MOVING*/ =>{=>
                let eObj:RgfEvMoving = RgfEvMoving(wParam,lParam)
                onMoving(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return 1
            }"##
        case ("onPowerBroadcast","RgfEvPowerBroadcast","Unit") => ##"            case 0x0218 /*WM_POWERBROADCAST*/ =>{=>
                let eObj:RgfEvPowerBroadcast = RgfEvPowerBroadcast(wParam,lParam)
                onPowerBroadcast(eObj)
                return 1
            }"##
        case ("onDeviceChange","RgfEvDeviceChange","Bool") => ##"            case 0x0219 /*WM_DEVICECHANGE*/ =>{=>
                let eObj:RgfEvDeviceChange = RgfEvDeviceChange(wParam,lParam)
                let retv = onDeviceChange(eObj)
                return if(retv){1}else{0x424D5144/*BROADCAST_QUERY_DENY*/}
            }"##
        case ("onMDICreate","RgfEvMDICreate","Bool") => ##"            case 0x0220 /*WM_MDICREATE*/ =>{=>
                let eObj:RgfEvMDICreate = RgfEvMDICreate(wParam,lParam)
                let retv = onMDICreate(eObj)
                return 0
            }
            case 0x0221 /*WM_MDIDESTROY*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0221,wParam,lParam)
                onMDIDestroy(eObj)
                return 0
            }"##
        case ("onMDIActivate","RgfEvMDIHwnd","Unit") => ##"            case 0x0222 /*WM_MDIACTIVATE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0222,wParam,lParam)
                onMDIActivate(eObj)
                return 0
            }"##
        case ("onMDIRestore","RgfEvMDIHwnd","Unit") => ##"            case 0x0223 /*WM_MDIRESTORE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0223,wParam,lParam)
                onMDIRestore(eObj)
                return 0
            }"##
        case ("onMDINext","RgfEvMDINext","Unit") => ##"            case 0x0224 /*WM_MDINEXT*/ =>{=>
                let eObj:RgfEvMDINext = RgfEvMDINext(wParam,lParam)
                onMDINext(eObj)
                return 0
            }"##
        case ("onMDIMaximize","RgfEvMDIHwnd","Unit") => ##"            case 0x0225 /*WM_MDIMAXIMIZE*/ =>{=>
                let eObj:RgfEvMDIHwnd = RgfEvMDIHwnd(0x0225,wParam,lParam)
                onMDIMaximize(eObj)
                return 0
            }"##
        case ("onMDITile","RgfEvMDIDistributed","Bool") => ##"            case 0x0226 /*WM_MDITILE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0226,wParam,lParam)
                let retv = onMDITile(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onMDICascade","RgfEvMDIDistributed","Bool") => ##"            case 0x0227 /*WM_MDICASCADE*/ =>{=>
                let eObj:RgfEvMDIDistributed = RgfEvMDIDistributed(0x0227,wParam,lParam)
                let retv = onMDICascade(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onMDIIconArrange","RgfEvCore","Unit") => ##"            case 0x0228 /*WM_MDIICONARRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0228,wParam,lParam)
                onMDIIconArrange(eObj)
                return 0
            }"##
        case ("onMDIGetActive","RgfEvCore","RgfHwnd") => ##"            case 0x0229 /*WM_MDIGETACTIVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0229,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDIGetActive(eObj)))
                return retv
            }"##
        case ("onMDISetMenu","RgfEvMDISetMenu","CPointer<Unit>") => ##"            case 0x0230 /*WM_MDISETMENU*/ =>{=>
                let eObj:RgfEvMDISetMenu = RgfEvMDISetMenu(wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDISetMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("onEnterSizeMove","RgfEvCore","Unit") => ##"            case 0x0231 /*WM_ENTERSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0231,wParam,lParam)
                onEnterSizeMove(eObj)
                return 0
            }"##
        case ("onExitSizeMove","RgfEvCore","Unit") => ##"            case 0x0232 /*WM_EXITSIZEMOVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0232,wParam,lParam)
                onExitSizeMove(eObj)
                return 0
            }"##
        case ("onDropFiles","RgfEvDropFiles","Unit") => ##"            case 0x0233 /*WM_DROPFILES*/ =>{=>
                let eObj:RgfEvDropFiles = RgfEvDropFiles(wParam,lParam)
                onDropFiles(eObj)
                return 0
            }"##
        case ("onMDIRefreshMenu","RgfEvCore","CPointer<Unit>") => ##"            case 0x0234 /*WM_MDIREFRESHMENU*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0234,wParam,lParam)
                let retv:Int64 = rgfUtilRedefBit(UInt64(onMDIRefreshMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("onPointerDeviceChange","RgfEvCore","Unit") => ##"            case 0x238 /*WM_POINTERDEVICECHANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x238,wParam,lParam)
                onPointerDeviceChange(eObj)
                return 0
            }"##
        case ("onPointerDeviceInRange","RgfEvCore","Unit") => ##"            case 0x239 /*WM_POINTERDEVICEINRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x239,wParam,lParam)
                onPointerDeviceInRange(eObj)
                return 0
            }"##
        case ("onPointerDeviceOutOfRange","RgfEvCore","Unit") => ##"            case 0x23a /*WM_POINTERDEVICEOUTOFRANGE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x23a,wParam,lParam)
                onPointerDeviceOutOfRange(eObj)
                return 0
            }"##
        case ("onTouch","RgfEvTouch","Unit") => ##"            case 0x0240 /*WM_TOUCH*/ =>{=>
                let eObj:RgfEvTouch = RgfEvTouch(wParam,lParam)
                onTouch(eObj)
                return 0
            }"##
        case ("onNcPointerUpdate","RgfEvNcPointer","Unit") => ##"            case 0x0241 /*WM_NCPOINTERUPDATE*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0241,wParam,lParam)
                onNcPointerUpdate(eObj)
                return 0
            }"##
        case ("onNcPointerDown","RgfEvNcPointer","Unit") => ##"            case 0x0242 /*WM_NCPOINTERDOWN*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0242,wParam,lParam)
                onNcPointerDown(eObj)
                return 0
            }"##
        case ("onNcPointerUp","RgfEvNcPointer","Unit") => ##"            case 0x0243 /*WM_NCPOINTERUP*/ =>{=>
                let eObj:RgfEvNcPointer = RgfEvNcPointer(0x0243,wParam,lParam)
                onNcPointerUp(eObj)
                return 0
            }"##
        case ("onPointerUpdate","RgfEvPointer","Unit") => ##"            case 0x0245 /*WM_POINTERUPDATE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0245,wParam,lParam)
                onPointerUpdate(eObj)
                return 0
            }"##
        case ("onPointerDown","RgfEvPointer","Unit") => ##"            case 0x0246 /*WM_POINTERDOWN*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0246,wParam,lParam)
                onPointerDown(eObj)
                return 0
            }"##
        case ("onPointerUp","RgfEvPointer","Unit") => ##"            case 0x0247 /*WM_POINTERUP*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                onPointerUp(eObj)
                return 0
            }"##
        case ("onPointerEnter","RgfEvPointer","Unit") => ##"            case 0x0249 /*WM_POINTERENTER*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x0247,wParam,lParam)
                onPointerEnter(eObj)
                return 0
            }"##
        case ("onPointerLeave","RgfEvPointer","Unit") => ##"            case 0x024a /*WM_POINTERLEAVE*/ =>{=>
                let eObj:RgfEvPointer = RgfEvPointer(0x024a,wParam,lParam)
                onPointerLeave(eObj)
                return 0
            }"##
        case ("onPointerActivate","RgfEvPointerActivate","RgfEmPointerActivate") => ##"            case 0x024b /*WM_POINTERACTIVATE*/ =>{=>
                let eObj:RgfEvPointerActivate = RgfEvPointerActivate(wParam,lParam)
                let retv = Int64(RgfEmPointerActivate.e2Num(onPointerActivate(eObj)))
                return retv
            }"##
        case ("onPointerCaptureChanged","RgfEvPointerCaptureChanged","Unit") => ##"            case 0x024c /*WM_POINTERCAPTURECHANGED*/ =>{=>
                let eObj:RgfEvPointerCaptureChanged = RgfEvPointerCaptureChanged(wParam,lParam)
                onPointerCaptureChanged(eObj)
                return 0
            }"##
        case ("onTouchHitTesting","RgfEvTouchHitTesting","Int64") => ##"            case 0x024d /*WM_TOUCHHITTESTING*/ =>{=>
                let eObj:RgfEvTouchHitTesting = RgfEvTouchHitTesting(wParam,lParam)
                let retv = onTouchHitTesting(eObj)
                if(eObj.isOverride){
                    eObj.postProcess()
                }
                return retv
            }"##
        case ("onPointerWheel","RgfEvPointerWheel","Unit") => ##"            case 0x024e /*WM_POINTERWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024e,wParam,lParam)
                onPointerWheel(eObj)
                return 0
            }"##
        case ("onPointerHWheel","RgfEvPointerWheel","Unit") => ##"            case 0x024f /*WM_POINTERHWHEEL*/ =>{=>
                let eObj:RgfEvPointerWheel = RgfEvPointerWheel(0x024f,wParam,lParam)
                onPointerHWheel(eObj)
                return 0
            }"##
        case ("onPointerHitTest","RgfEvCore","Unit") => ##"            case 0x0250 /*DM_POINTERHITTEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0250,wParam,lParam)
                onPointerHitTest(eObj)
                return 0
            }"##
        case ("onPointerRoutedTo","RgfEvCore","Unit") => ##"            case 0x0251 /*WM_POINTERROUTEDTO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0251,wParam,lParam)
                onPointerRoutedTo(eObj)
                return 0
            }"##
        case ("onPointerRoutedAway","RgfEvCore","Unit") => ##"            case 0x0252 /*WM_POINTERROUTEDAWAY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0252,wParam,lParam)
                onPointerRoutedAway(eObj)
                return 0
            }"##
        case ("onPointerRoutedReleased","RgfEvCore","Unit") => ##"            case 0x0253 /*WM_POINTERROUTEDRELEASED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0253,wParam,lParam)
                onPointerRoutedReleased(eObj)
                return 0
            }"##
        case ("onImeSetContext","RgfEvImeSetContext","Int64") => ##"            case 0x0281 /*WM_IME_SETCONTEXT*/ =>{=>
                let eObj:RgfEvImeSetContext = RgfEvImeSetContext(wParam,lParam)
                let retv = onImeSetContext(eObj)
                return retv
            }"##
        case ("onImeNotify","RgfEvCore","Int64") => ##"            case 0x0282 /*WM_IME_NOTIFY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0282,wParam,lParam)
                let retv = onImeNotify(eObj)
                return retv
            }"##
        case ("onImeControl","RgfEvCore","Int64") => ##"            case 0x0283 /*WM_IME_CONTROL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0283,wParam,lParam)
                let retv = onImeControl(eObj)
                return retv
            }"##
        case ("onImeCompositionFull","RgfEvCore","Unit") => ##"            case 0x0284 /*WM_IME_COMPOSITIONFULL*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0284,wParam,lParam)
                onImeCompositionFull(eObj)
                return 0
            }"##
        case ("onImeSelect","RgfEvImeSelect","Unit") => ##"            case 0x0285 /*WM_IME_SELECT*/ =>{=>
                let eObj:RgfEvImeSelect = RgfEvImeSelect(wParam,lParam)
                onImeSelect(eObj)
                return 0
            }"##
        case ("onImeChar","RgfEvChar","Unit") => ##"            case 0x0286 /*WM_IME_CHAR*/ =>{=>
                let eObj:RgfEvChar = RgfEvChar(0x0286,wParam,lParam)
                onImeChar(eObj)
                return 0
            }"##
        case ("onImeRequest","RgfEvCore","Int64") => ##"            case 0x0288 /*WM_IME_REQUEST*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0288,wParam,lParam)
                let retv = onImeRequest(eObj)
                return retv
            }"##
        case ("onImeKeyDown","RgfEvKey","Unit") => ##"            case 0x0290 /*WM_IME_KEYDOWN*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0290,wParam,lParam)
                onImeKeyDown(eObj)
                return 0
            }"##
        case ("onImeKeyUp","RgfEvKey","Unit") => ##"            case 0x0291 /*WM_IME_KEYUP*/ =>{=>
                let eObj:RgfEvKey = RgfEvKey(0x0291,wParam,lParam)
                onImeKeyUp(eObj)
                return 0
            }"##
        case ("onMouseHover","RgfEvMouse","Unit") => ##"            case 0x02A1 /*WM_MOUSEHOVER*/ =>{=>
                let eObj:RgfEvMouse = RgfEvMouse(0x02A1,wParam,lParam)
                onMouseHover(eObj)
                return 0
            }"##
        case ("onMouseLeave","RgfEvCore","Unit") => ##"            case 0x02A3 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A3,wParam,lParam)
                onMouseLeave(eObj)
                return 0
            }"##
        case ("onNcMouseHover","RgfEvNcMouseHit","Unit") => ##"            case 0x02A0 /*WM_NCMOUSELEAVE*/ =>{=>
                let eObj:RgfEvNcMouseHit = RgfEvNcMouseHit(wParam,lParam)
                onNcMouseHover(eObj)
                return 0
            }"##
        case ("onNcMouseLeave","RgfEvCore","Unit") => ##"            case 0x02A2 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02A2,wParam,lParam)
                onNcMouseLeave(eObj)
                return 0
            }"##
        case ("onWtsSessionChange","RgfEvWtsSessionChange","Unit") => ##"            case 0x02B1 /*WM_WTSSESSION_CHANGE*/ =>{=>
                let eObj:RgfEvWtsSessionChange = RgfEvWtsSessionChange(wParam,lParam)
                onWtsSessionChange(eObj)
                return 0
            }"##
        case ("onDpiChanged","RgfEvDpiChanged","Unit") => ##"            case 0x02e0 /*WM_DPICHANGED*/ =>{=>
                let eObj:RgfEvDpiChanged = RgfEvDpiChanged(wParam,lParam)
                onDpiChanged(eObj)
                return 0
            }"##
        case ("onDpiChangedBeforeParent","RgfEvCore","Unit") => ##"            case 0x02e2 /*WM_DPICHANGED_BEFOREPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e2,wParam,lParam)
                onDpiChangedBeforeParent(eObj)
                return 0
            }"##
        case ("onDpiChangedAfterParent","RgfEvCore","Unit") => ##"            case 0x02e3 /*WM_DPICHANGED_AFTERPARENT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x02e3,wParam,lParam)
                onDpiChangedAfterParent(eObj)
                return 0
            }"##
        case ("onGetDpiScaledSize","RgfEvGetDpiScaledSize","Bool") => ##"            case 0x02e4 /*WM_GETDPISCALEDSIZE*/ =>{=>
                let eObj:RgfEvGetDpiScaledSize = RgfEvGetDpiScaledSize(wParam,lParam)
                let retv = onGetDpiScaledSize(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onCut","RgfEvCore","Unit") => ##"            case 0x0300 /*WM_CUT*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                onCut(eObj)
                return 0
            }"##
        case ("onCopy","RgfEvCore","Unit") => ##"            case 0x0301 /*WM_COPY*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0300,wParam,lParam)
                onCopy(eObj)
                return 0
            }"##
        case ("onPaste","RgfEvCore","Unit") => ##"            case 0x0302 /*WM_PASTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0302,wParam,lParam)
                onPaste(eObj)
                return 0
            }"##
        case ("onClear","RgfEvCore","Unit") => ##"            case 0x0303 /*WM_CLEAR*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0303,wParam,lParam)
                onClear(eObj)
                return 0
            }"##
        case ("onUnDo","RgfEvCore","Bool") => ##"            case 0x0304 /*WM_UNDO*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0304,wParam,lParam)
                let retv = onUnDo(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onRenderFormat","RgfEvRenderFormat","Unit") => ##"            case 0x0305 /*WM_RENDERFORMAT*/ =>{=>
                let eObj:RgfEvRenderFormat = RgfEvRenderFormat(wParam,lParam)
                onRenderFormat(eObj)
                return 0
            }"##
        case ("onRenderAllFormats","RgfEvCore","Unit") => ##"            case 0x0306 /*WM_RENDERALLFORMATS*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0306,wParam,lParam)
                onRenderAllFormats(eObj)
                return 0
            }"##
        case ("onDestroyClipboard","RgfEvCore","Unit") => ##"            case 0x0307 /*WM_DESTROYCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0307,wParam,lParam)
                onDestroyClipboard(eObj)
                return 0
            }"##
        case ("onDrawClipboard","RgfEvCore","Unit") => ##"            case 0x0308 /*WM_DRAWCLIPBOARD*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0308,wParam,lParam)
                onDrawClipboard(eObj)
                return 0
            }"##
        case ("onPaintClipboard","RgfEvPaintClipboard","Unit") => ##"            case 0x0309 /*WM_PAINTCLIPBOARD*/ =>{=>
                let eObj:RgfEvPaintClipboard = RgfEvPaintClipboard(wParam,lParam)
                onPaintClipboard(eObj)
                return 0
            }"##
        case ("onVScrollClipboard","RgfEvScrollClipboard","Unit") => ##"            case 0x030A /*WM_VSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030A,wParam,lParam)
                onVScrollClipboard(eObj)
                return 0
            }"##
        case ("onHScrollClipboard","RgfEvScrollClipboard","Unit") => ##"            case 0x030E /*WM_HSCROLLCLIPBOARD*/ =>{=>
                let eObj:RgfEvScrollClipboard = RgfEvScrollClipboard(0x030E,wParam,lParam)
                onHScrollClipboard(eObj)
                return 0
            }"##
        case ("onSizeClipboard","RgfEvSizeClipboard","Unit") => ##"            case 0x030B /*WM_SIZECLIPBOARD*/ =>{=>
                let eObj:RgfEvSizeClipboard = RgfEvSizeClipboard(wParam,lParam)
                onSizeClipboard(eObj)
                return 0
            }"##
        case ("onAskCbFormatName","RgfEvAskCbFormatName","Unit") => ##"            case 0x030C /*WM_ASKCBFORMATNAME*/ =>{=>
                let eObj:RgfEvAskCbFormatName = RgfEvAskCbFormatName(wParam,lParam)
                onAskCbFormatName(eObj)
                return 0
            }"##
        case ("onChangeCbChain","RgfEvChangeCbChain","Unit") => ##"            case 0x030D /*WM_CHANGECBCHAIN*/ =>{=>
                let eObj:RgfEvChangeCbChain = RgfEvChangeCbChain(wParam,lParam)
                onChangeCbChain(eObj)
                return 0
            }"##
        case ("onQueryNewPalette","RgfEvCore","Bool") => ##"            case 0x030F /*WM_QUERYNEWPALETTE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x030F,wParam,lParam)
                let retv = onQueryNewPalette(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onPalletteIsChanging","RgfEvPallette","Unit") => ##"            case 0x0310 /*WM_PALETTEISCHANGING*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0310,wParam,lParam)
                onPalletteIsChanging(eObj)
                return 0
            }"##
        case ("onPalletteChanged","RgfEvPallette","Unit") => ##"            case 0x0311 /*WM_PALETTECHANGED*/ =>{=>
                let eObj:RgfEvPallette = RgfEvPallette(0x0311,wParam,lParam)
                onPalletteChanged(eObj)
                return 0
            }"##
        case ("onHotKey","RgfEvHotKey","Unit") => ##"            case 0x0312 /*WM_HOTKEY*/ =>{=>
                let eObj:RgfEvHotKey = RgfEvHotKey(wParam,lParam)
                onHotKey(eObj)
                return 0
            }"##
        case ("onPrint","RgfEvPrint","Unit") => ##"            case 0x0317 /*WM_PRINT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0317,wParam,lParam)
                onPrint(eObj)
                return 0
            }"##
        case ("onPrintClient","RgfEvPrint","Unit") => ##"            case 0x0318 /*WM_PRINTCLIENT*/ =>{=>
                let eObj:RgfEvPrint = RgfEvPrint(0x0318,wParam,lParam)
                onPrintClient(eObj)
                return 0
            }"##
        case ("onAppCommand","RgfEvAppCommand","Unit") => ##"            case 0x0319 /*WM_APPCOMMAND*/ =>{=>
                let eObj:RgfEvAppCommand = RgfEvAppCommand(wParam,lParam)
                onAppCommand(eObj)
                return 1
            }"##
        case ("onThemeChanged","RgfEvCore","Unit") => ##"            case 0x031A /*WM_THEMECHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031A,wParam,lParam)
                onThemeChanged(eObj)
                return 0
            }"##
        case ("onClipboardUpdate","RgfEvCore","Unit") => ##"            case 0x031d /*WM_CLIPBOARDUPDATE*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031d,wParam,lParam)
                onClipboardUpdate(eObj)
                return 0
            }"##
        case ("onDwmCompositionChanged","RgfEvCore","Unit") => ##"            case 0x031e /*WM_DWMCOMPOSITIONCHANGED*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x031e,wParam,lParam)
                onDwmCompositionChanged(eObj)
                return 0
            }"##
        case ("onDwmNcRenderingChanged","RgfEvDwmNcRenderingChanged","Unit") => ##"            case 0x031f /*WM_DWMNCRENDERINGCHANGED*/ =>{=>
                let eObj:RgfEvDwmNcRenderingChanged = RgfEvDwmNcRenderingChanged(wParam,lParam)
                onDwmNcRenderingChanged(eObj)
                return 0
            }"##
        case ("onDwmColorizationColorChanged","RgfEvDwmColorizationColorChanged","Unit") => ##"            case 0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/ =>{=>
                let eObj:RgfEvDwmColorizationColorChanged = RgfEvDwmColorizationColorChanged(wParam,lParam)
                onDwmColorizationColorChanged(eObj)
                return 0
            }"##
        case ("onDwmWindowMaximizedChange","RgfEvDwmWindowMaximizedChange","Unit") => ##"            case 0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/ =>{=>
                let eObj:RgfEvDwmWindowMaximizedChange = RgfEvDwmWindowMaximizedChange(wParam,lParam)
                onDwmWindowMaximizedChange(eObj)
                return 0
            }"##
        case ("onDwmSendIconicThumbnail","RgfEvDwmSendIconicThumbnail","Unit") => ##"            case 0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/ =>{=>
                let eObj:RgfEvDwmSendIconicThumbnail = RgfEvDwmSendIconicThumbnail(wParam,lParam)
                onDwmSendIconicThumbnail(eObj)
                return 0
            }"##
        case ("onDwmSendIconicLivePreviewBitmap","RgfEvCore","Unit") => ##"            case 0x0326 /*WM_DWMSENDICONICLIVEPREVIEWBITMAP*/ =>{=>
                let eObj:RgfEvCore = RgfEvCore(0x0326,wParam,lParam)
                onDwmSendIconicLivePreviewBitmap(eObj)
                return 0
            }"##
        case ("onGetTitleBarInfoEx","RgfEvGetTitleBarInfoEx","Unit") => ##"            case 0x033f /*WM_GETTITLEBARINFOEX*/ =>{=>
                let eObj:RgfEvGetTitleBarInfoEx = RgfEvGetTitleBarInfoEx(wParam,lParam)
                onGetTitleBarInfoEx(eObj)
                return 0
            }"##
        case _ => ""
    }
}
