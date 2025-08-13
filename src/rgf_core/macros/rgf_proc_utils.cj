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

// ! 所有 if(eObj.isOverride) 都需要去除
func canConstituteEvent(funName:String,param:String,ret:String):String{
    match((funName,param,ret)){
        case ("onCreate","EvCreate","Bool") => ##"            case 0x0001 /*WM_CREATE*/ =>{=>
                let eObj:EvCreate = EvCreate(0x0001,wParam,lParam)
                let retv = onCreate(eObj)
                return if(retv){0}else{-1}
            }"##
        case ("onDestroy","EvCore","Unit") => ##"            case 0x0002 /*WM_DESTROY*/ =>{=>
                let eObj:EvCore = EvCore(0x0002,wParam,lParam)
                onDestroy(eObj)
                return 0
            }"##
        case ("onMove","EvMove","Unit") => ##"            case 0x0003 /*WM_MOVE*/ =>{=>
                let eObj:EvMove = EvMove(wParam,lParam)
                onMove(eObj)
                return 0
            }"##
        case ("onSize","EvSize","Unit") => ##"            case 0x0005 /*WM_SIZE*/ =>{=>
                let eObj:EvSize = EvSize(wParam,lParam)
                onSize(eObj)
                return 0
            }"##
        case ("onActivate","EvActivate","Unit") => ##"            case 0x0006 /*WM_ACTIVATE*/ =>{=>
                let eObj:EvActivate = EvActivate(wParam,lParam)
                onActivate(eObj)
                return 0
            }"##
        case ("onSetFocus","EvSetFocus","Unit") => ##"            case 0x0007 /*WM_SETFOCUS*/ =>{=>
                let eObj:EvSetFocus = EvSetFocus(wParam,lParam)
                onSetFocus(eObj)
                return 0
            }"##
        case ("onKillFocus","EvKillFocus","Unit") => ##"            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
                let eObj:EvKillFocus = EvKillFocus(wParam,lParam)
                onKillFocus(eObj)
                return 0
            }"##
        case ("onEnable","EvEnable","Unit") => ##"            case 0x000A /*WM_ENABLE*/ =>{=>
                let eObj:EvEnable = EvEnable(wParam,lParam)
                onEnable(eObj)
                return 0
            }"##
        case ("onSetRedraw","EvSetRedraw","Unit") => ##"            case 0x000B /*WM_SETREDRAW*/ =>{=>
                let eObj:EvSetRedraw = EvSetRedraw(wParam,lParam)
                onSetRedraw(eObj)
                return 0
            }"##
        case ("onSetText","EvSetText","Bool") => ##"            case 0x000C /*WM_SETTEXT*/ =>{=>
                let eObj:EvSetText = EvSetText(wParam,lParam)
                let retv:Bool = onSetText(eObj)
                return Int64(if(retv){1}else{0})
            }"##
        case ("onGetText","EvGetText","Int64") => ##"            case 0x000D /*WM_GETTEXT*/ =>{=>
                let eObj:EvGetText = EvGetText(wParam,lParam)
                return eObj.postProcess(onGetText(eObj))
            }"##
        case ("onGetTextlength","EvCore","Int64") => ##"            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
                let eObj:EvCore = EvCore(0x000E,wParam,lParam)
                let retv:Int64 = onGetTextlength(eObj)
                return Int64(retv)
            }"##
        case ("onCloss","EvCore","Unit") => ##"            case 0x0010 /*WM_CLOSE*/ =>{=>
                let eObj:EvCore = EvCore(0x0010,wParam,lParam)
                onCloss(eObj)
                return 0
            }"##
        case ("onQueryEndSession","EvQueryEndSession","Bool") => ##"            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
                let eObj:EvQueryEndSession = EvQueryEndSession(wParam,lParam)
                let retv:Int64 = if(onQueryEndSession(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("onQueryOpen","EvCore","Bool") => ##"            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
                let eObj:EvCore = EvCore(0x0013,wParam,lParam)
                let retv:Int64 = if(onQueryOpen(eObj)){1}else{0}
                return Int64(retv)
            }"##
        case ("onEndSession","EvEndSession","Unit") => ##"            case 0x0016 /*WM_ENDSESSION*/ =>{=>
                let eObj:EvEndSession = EvEndSession(wParam,lParam)
                onEndSession(eObj)
                return 0
            }"##
        case ("onSysColorChange","EvCore","Unit") => ##"            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x0015,wParam,lParam)
                onSysColorChange(eObj)
                return 0
            }"##
        case ("onShowWindow","EvShow","Unit") => ##"            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
                let eObj:EvShow = EvShow(wParam,lParam)
                onShowWindow(eObj)
                return 0
            }"##
        case ("onSettingChange","EvSettingChange","Unit") => ##"            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
                let eObj:EvSettingChange = EvSettingChange(wParam,lParam)
                onSettingChange(eObj)
                return 0
            }"##
        case ("onDevModeChange","EvDevModeChange","Unit") => ##"            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
                let eObj:EvDevModeChange = EvDevModeChange(wParam,lParam)
                onDevModeChange(eObj)
                return 0
            }"##
        case ("onActivateApp","EvActivateApp","Unit") => ##"            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
                let eObj:EvActivateApp = EvActivateApp(wParam,lParam)
                onActivateApp(eObj)
                return 0
            }"##
        case ("onFontChange","EvCore","Unit") => ##"            case 0x001D /*WM_FONTCHANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x001D,wParam,lParam)
                onFontChange(eObj)
                return 0
            }"##
        case ("onTimeChange","EvCore","Unit") => ##"            case 0x001E /*WM_TIMECHANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x001E,wParam,lParam)
                onTimeChange(eObj)
                return 0
            }"##
        case ("onCancelMode","EvCore","Unit") => ##"            case 0x001F /*WM_CANCELMODE*/ =>{=>
                let eObj:EvCore = EvCore(0x001F,wParam,lParam)
                onCancelMode(eObj)
                return 0
            }"##
        case ("onSetCursor","EvSetCursor","Unit") => ##"            case 0x0020 /*WM_SETCURSOR*/ =>{=>
                let eObj:EvSetCursor = EvSetCursor(wParam,lParam)
                onSetCursor(eObj)
                return 0
            }"##
        case ("onMouseActivate","EvMouseActivate","RgfEmMouseActivate") => ##"            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
                let eObj:EvMouseActivate = EvMouseActivate(wParam,lParam)
                let retv:UInt8 = RgfEmMouseActivate.e2Num(onMouseActivate(eObj))
                return Int64(retv)
            }"##
        case ("onChildActivate","EvCore","Unit") => ##"            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
                let eObj:EvCore = EvCore(0x0022,wParam,lParam)
                onChildActivate(eObj)
                return 0
            }"##
        case ("onQueueSync","EvCore","Unit") => ##"            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
                let eObj:EvCore = EvCore(0x0023,wParam,lParam)
                onQueueSync(eObj)
                return 0
            }"##
        case ("onGetMinMaxInfo","EvGetMinMaxInfo","Unit") => ##"            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
                let eObj:EvGetMinMaxInfo = EvGetMinMaxInfo(wParam,lParam)
                onGetMinMaxInfo(eObj)
                eObj.postProcess()
                return 0
            }"##
        case ("onNextDlgCtl","EvNextDlgCtl","Unit") => ##"            case 0x0028 /*WM_NEXTDLGCTL*/ =>{=>
                let eObj:EvNextDlgCtl = EvNextDlgCtl(wParam,lParam)
                onNextDlgCtl(eObj)
                return 0
            }"##
        case ("onDrawItem","EvDrawItem","Bool") => ##"            case 0x002B /*WM_DRAWITEM*/ =>{=>
                let eObj:EvDrawItem = EvDrawItem(wParam,lParam)
                let retv = onDrawItem(eObj)
                eObj.postProcess()
                return if(retv){1}else{0}
            }"##
        case ("onMeasureItem","EvMeasureItem","Bool") => ##"            case 0x002C /*WM_MEASUREITEM*/ =>{=>
                let eObj:EvMeasureItem = EvMeasureItem(wParam,lParam)
                let retv = onMeasureItem(eObj)
                eObj.postProcess()
                return if(retv){1}else{0}
            }"##
        case ("onDeleteItem","EvDeleteItem","Bool") => ##"            case 0x002D /*WM_DELETEITEM*/ =>{=>
                let eObj:EvDeleteItem = EvDeleteItem(wParam,lParam)
                let retv = onDeleteItem(eObj)
                eObj.postProcess()
                return if(retv){1}else{0}
            }"##
        case ("onVKeyToItem","EvVKeyToItem","Int64") => ##"            case 0x002E /*WM_VKEYTOITEM*/ =>{=>
                let eObj:EvVKeyToItem = EvVKeyToItem(wParam,lParam)
                let retv = onVKeyToItem(eObj)
                return retv
            }"##
        case ("onSetFont","EvSetFont","Unit") => ##"            case 0x0030 /*WM_SETFONT*/ =>{=>
                let eObj:EvSetFont = EvSetFont(wParam,lParam)
                onSetFont(eObj)
                return 0
            }"##
        case ("onGetFont","EvCore","CPointer<Unit>") => ##"            case 0x0031 /*WM_GETFONT*/ =>{=>
                let eObj:EvCore = EvCore(0x0031,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onGetFont(eObj).toUIntNative()))
                return retv
            }"##
        case ("onSetHotKey","EvSetHotKey","Int64") => ##"            case 0x0032 /*WM_SETHOTKEY*/ =>{=>
                let eObj:EvSetHotKey = EvSetHotKey(wParam,lParam)
                let retv = onSetHotKey(eObj)
                return retv
            }"##
        case ("onGetHotKey","EvCore","Int64") => ##"            case 0x0033 /*WM_GETHOTKEY*/ =>{=>
                let eObj:EvCore = EvCore(0x0033,wParam,lParam)
                let retv = onGetHotKey(eObj)
                return retv
            }"##
        case ("onQueryDragIcon","EvCore","CPointer<Unit>") => ##"            case 0x0037 /*WM_QUERYDRAGICON*/ =>{=>
                let eObj:EvCore = EvCore(0x0037,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onQueryDragIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCompareItem","EvCompareItem","RgfEmCompare") => ##"            case 0x0039 /*WM_COMPAREITEM*/ =>{=>
                let eObj:EvCompareItem = EvCompareItem(wParam,lParam)
                let retv:Int64 = Int64(RgfEmCompare.e2Num(onCompareItem(eObj)))
                eObj.postProcess()
                return retv
            }"##
        case ("onGetObject","EvGetObject","Int64") => ##"            case 0x003D /*WM_GETOBJECT*/ =>{=>
                let eObj:EvGetObject = EvGetObject(wParam,lParam)
                let retv = onGetObject(eObj)
                return retv
            }"##
        case ("onCompacting","EvCompacting","Unit") => ##"            case 0x0041 /*WM_COMPACTING*/ =>{=>
                let eObj:EvCompacting = EvCompacting(wParam,lParam)
                onCompacting(eObj)
                return 0
            }"##
        case ("onWindowPosChanging","EvWindowPosChange","Unit") => ##"            case 0x0046 /*WM_WINDOWPOSCHANGING*/ =>{=>
                let eObj:EvWindowPosChange = EvWindowPosChange(0x0046, wParam,lParam)
                onWindowPosChanging(eObj)
                eObj.postProcess()
                return 0
            }"##
        case ("onWindowPosChanged","EvWindowPosChange","Unit") => ##"            case 0x0047 /*WM_WINDOWPOSCHANGED*/ =>{=>
                let eObj:EvWindowPosChange = EvWindowPosChange(0x0047, wParam,lParam)
                onWindowPosChanged(eObj)
                return 0
            }"##
        case ("onCopyData","EvCopyData","Bool") => ##"            case 0x004A /*WM_COPYDATA*/ =>{=>
                let eObj:EvCopyData = EvCopyData(wParam,lParam)
                let retv = onCopyData(eObj)
                eObj.postProcess()
                return if(retv){1}else{0}
            }"##
        case ("onNotify","EvCore","Int64") => ##"            case 0x004E /*WM_NOTIFY*/ =>{=>
                let eObj:EvCore = EvCore(0x004E,wParam,lParam)
                let retv = onNotify(eObj)
                return retv
            }"##
        case ("onInputLangChangeRequest","EvInputLangChangeRequest","Unit") => ##"            case 0x0050 /*WM_INPUTLANGCHANGEREQUEST*/ =>{=>
                let eObj:EvInputLangChangeRequest = EvInputLangChangeRequest(wParam,lParam)
                onInputLangChangeRequest(eObj)
                return 0
            }"##
        case ("onInputLangChange","EvInputLangChange","Unit") => ##"            case 0x0051 /*WM_INPUTLANGCHANGE*/ =>{=>
                let eObj:EvInputLangChange = EvInputLangChange(wParam,lParam)
                onInputLangChange(eObj)
                return 1
            }"##
        case ("onTCard","EvTCard","Unit") => ##"            case 0x0052 /*WM_TCARD*/ =>{=>
                let eObj:EvTCard = EvTCard(wParam,lParam)
                onTCard(eObj)
                return 0
            }"##
        case ("onHelp","EvHelp","Unit") => ##"            case 0x0053 /*WM_HELP*/ =>{=>
                let eObj:EvHelp = EvHelp(wParam,lParam)
                onHelp(eObj)
                return 1
            }"##
        case ("onNotifyFormat","EvNotifyFormat","RgfEmNotifyRtv") => ##"            case 0x0055 /*WM_NOTIFYFORMAT*/ =>{=>
                let eObj:EvNotifyFormat = EvNotifyFormat(wParam,lParam)
                let retv:Int64 = Int64(RgfEmNotifyRtv.e2Num(onNotifyFormat(eObj)))
                return retv
            }"##
        case ("onContextMenu","EvContextMenu","Unit") => ##"            case 0x007B /*WM_CONTEXTMENU*/ =>{=>
                let eObj:EvContextMenu = EvContextMenu(wParam,lParam)
                onContextMenu(eObj)
                return 0
            }"##
        case ("onStyleChanging","EvStyleChange","Unit") => ##"            case 0x007C /*WM_STYLECHANGING*/ =>{=>
                let eObj:EvStyleChange = EvStyleChange(0x007C,wParam,lParam)
                onStyleChanging(eObj)
                eObj.postProcess()
                return 0
            }"##
        case ("onStyleChanged","EvStyleChange","Unit") => ##"            case 0x007D /*WM_STYLECHANGED*/ =>{=>
                let eObj:EvStyleChange = EvStyleChange(0x007D,wParam,lParam)
                onStyleChanged(eObj)
                return 0
            }"##
        case ("onDisplayChange","EvDisplayChange","Unit") => ##"            case 0x007E /*WM_DISPLAYCHANGE*/ =>{=>
                let eObj:EvDisplayChange = EvDisplayChange(wParam,lParam)
                onDisplayChange(eObj)
                return 0
            }"##
        case ("onGetIcon","EvGetIcon","CPointer<Unit>") => ##"            case 0x007F /*WM_GETICON*/ =>{=>
                let eObj:EvGetIcon = EvGetIcon(wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onGetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onSetIcon","EvSetIcon","CPointer<Unit>") => ##"            case 0x0080 /*WM_SETICON*/ =>{=>
                let eObj:EvSetIcon = EvSetIcon(wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onSetIcon(eObj).toUIntNative()))
                return retv
            }"##
        case ("onNCCreate","EvCreate","Bool") => ##"            case 0x0081 /*WM_NCCREATE*/ =>{=>
                let eObj:EvCreate = EvCreate(0x0081,wParam,lParam)
                let retv = onNCCreate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onNCDestroy","EvCore","Unit") => ##"            case 0x0082 /*WM_NCDESTROY*/ =>{=>
                let eObj:EvCore = EvCore(0x0082,wParam,lParam)
                onNCDestroy(eObj)
                return 0
            }"##
        case ("onCalcSize","EvCalcSize","Int64") => ##"            case 0x0083 /*WM_NCCALCSIZE*/ =>{=>
                // TODO 此处结构可以被优化
                let eObj:EvCalcSize = EvCalcSize(wParam,lParam)
                let retv = onCalcSize(eObj)
                eObj.postProcess()
                return retv
            }"##
        case ("onNcHitTest","EvNcHitTest","RgfEmHitTest") => ##"            case 0x0084 /*WM_NCHITTEST*/ =>{=>
                let eObj:EvNcHitTest = EvNcHitTest(wParam,lParam)
                let retv = Int64(RgfEmHitTest.e2Num(onNcHitTest(eObj)))
                return retv
            }"##
        case ("onNcPaint","EvNcPaint","Unit") => ##"            case 0x0085 /*WM_NCPAINT*/ =>{=>
                let eObj:EvNcPaint = EvNcPaint(hwnd,wParam,lParam)
                onNcPaint(eObj)
                eObj.postProcess(hwnd)
                return 0
            }"##
        case ("onNcActivate","EvNcActivate","Bool") => ##"            case 0x0086 /*WM_NCACTIVATE*/ =>{=>
                let eObj:EvNcActivate = EvNcActivate(wParam,lParam)
                let retv = onNcActivate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onGetDlgCode","EvGetDlgCode","Int64") => ##"            case 0x0087 /*WM_GETDLGCODE*/ =>{=>
                let eObj:EvGetDlgCode = EvGetDlgCode(wParam,lParam)
                let retv = onGetDlgCode(eObj)
                eObj.postProcess()
                return retv
            }"##
        case ("onSyncPaint","EvCore","Int64") => ##"            case 0x0088 /*WM_SYNCPAINT*/ =>{=>
                let eObj:EvCore = EvCore(0x0088,wParam,lParam)
                let retv = onSyncPaint(eObj)
                return retv
            }"##
        case ("onNcMouseMove","EvNcMouse","Unit") => ##"            case 0x00A0 /*WM_NCMOUSEMOVE*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A0,wParam,lParam)
                onNcMouseMove(eObj)
                return 0
            }"##
        case ("onNcLButtonDown","EvNcMouse","Unit") => ##"            case 0x00A1 /*WM_NCLBUTTONDOWN*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A1,wParam,lParam)
                onNcLButtonDown(eObj)
                return 0
            }"##
        case ("onNcLButtonUp","EvNcMouse","Unit") => ##"            case 0x00A2 /*WM_NCLBUTTONUP*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A2,wParam,lParam)
                onNcLButtonUp(eObj)
                return 0
            }"##
        case ("onNcLButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A3 /*WM_NCLBUTTONDBLCLK*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A3,wParam,lParam)
                onNcLButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcRButtonDown","EvNcMouse","Unit") => ##"            case 0x00A4 /*WM_NCRBUTTONDOWN*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A4,wParam,lParam)
                onNcRButtonDown(eObj)
                return 0
            }"##
        case ("onNcRButtonUp","EvNcMouse","Unit") => ##"            case 0x00A5 /*WM_NCRBUTTONUP*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A5,wParam,lParam)
                onNcRButtonUp(eObj)
                return 0
            }"##
        case ("onNcRButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A6 /*WM_NCRBUTTONDBLCLK*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A6,wParam,lParam)
                onNcRButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcMButtonDown","EvNcMouse","Unit") => ##"            case 0x00A7 /*WM_NCMBUTTONDOWN*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A7,wParam,lParam)
                onNcMButtonDown(eObj)
                return 0
            }"##
        case ("onNcMButtonUp","EvNcMouse","Unit") => ##"            case 0x00A8 /*WM_NCMBUTTONUP*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A8,wParam,lParam)
                onNcMButtonUp(eObj)
                return 0
            }"##
        case ("onNcMButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A9 /*WM_NCMBUTTONDBLCLK*/ =>{=>
                let eObj:EvNcMouse = EvNcMouse(0x00A9,wParam,lParam)
                onNcMButtonDblClk(eObj)
                return 0
            }"##
        case ("onNcXButtonDown","EvNcXMouse","Unit") => ##"            case 0x00AB /*WM_NCXBUTTONDOWN*/ =>{=>
                let eObj:EvNcXMouse = EvNcXMouse(0x00AB,wParam,lParam)
                onNcXButtonDown(eObj)
                return 0
            }"##
        case ("onNcXButtonUp","EvNcXMouse","Unit") => ##"            case 0x00AC /*WM_NCXBUTTONUP*/ =>{=>
                let eObj:EvNcXMouse = EvNcXMouse(0x00AC,wParam,lParam)
                onNcXButtonUp(eObj)
                return 0
            }"##
        case ("onNcXButtonDblClk","EvNcXMouse","Unit") => ##"            case 0x00AD /*WM_NCXBUTTONDBLCLK*/ =>{=>
                let eObj:EvNcXMouse = EvNcXMouse(0x00AD,wParam,lParam)
                onNcXButtonDblClk(eObj)
                return 0
            }"##
        case ("onInputDeviceChange","EvInputDeviceChange","Unit") => ##"            case 0x00FE /*WM_INPUT_DEVICE_CHANGE*/ =>{=>
                let eObj:EvInputDeviceChange = EvInputDeviceChange(wParam,lParam)
                onInputDeviceChange(eObj)
                return 0
            }"##
        case ("onInput","EvInput","Unit") => ##"            case 0x00FF /*WM_INPUT*/ =>{=>
                let eObj:EvInput = EvInput(wParam,lParam)
                onInput(eObj)
                return 0
            }"##
        case ("onKeyDown","EvKey","Unit") => ##"            case 0x0100 /*WM_KEYDOWN*/ =>{=>
                let eObj:EvKey = EvKey(0x0100,wParam,lParam)
                onKeyDown(eObj)
                return 0
            }"##
        case ("onKeyUp","EvKey","Unit") => ##"            case 0x0101 /*WM_KEYUP*/ =>{=>
                let eObj:EvKey = EvKey(0x0101,wParam,lParam)
                onKeyUp(eObj)
                return 0
            }"##
        case ("onChar","EvChar","Unit") => ##"            case 0x0102 /*WM_CHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0102,wParam,lParam)
                onChar(eObj)
                return 0
            }"##
        case ("onDeadChar","EvChar","Unit") => ##"            case 0x0103 /*WM_DEADCHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0103,wParam,lParam)
                onDeadChar(eObj)
                return 0
            }"##
        case ("onSysKeyDown","EvKey","Unit") => ##"            case 0x0104 /*WM_SYSKEYDOWN*/ =>{=>
                let eObj:EvKey = EvKey(0x0104,wParam,lParam)
                onSysKeyDown(eObj)
                return 0
            }"##
        case ("onSysKeyUp","EvKey","Unit") => ##"            case 0x0105 /*WM_SYSKEYUP*/ =>{=>
                let eObj:EvKey = EvKey(0x0105,wParam,lParam)
                onSysKeyUp(eObj)
                return 0
            }"##
        case ("onSysChar","EvChar","Unit") => ##"            case 0x0106 /*WM_SYSCHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0106,wParam,lParam)
                onSysChar(eObj)
                return 0
            }"##
        case ("onSysDeadChar","EvChar","Unit") => ##"            case 0x0107 /*WM_SYSDEADCHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0107,wParam,lParam)
                onSysDeadChar(eObj)
                return 0
            }"##
        case ("onUniChar","EvChar","Unit") => ##"            case 0x0109 /*WM_UNICHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0109,wParam,lParam)
                onUniChar(eObj)
                return 0
            }"##
        case ("onImeStartComposition","EvCore","Unit") => ##"            case 0x010D /*WM_IME_STARTCOMPOSITION*/ =>{=>
                let eObj:EvCore = EvCore(0x010D,wParam,lParam)
                onImeStartComposition(eObj)
                return 0
            }"##
        case ("onImeEndComposition","EvCore","Unit") => ##"            case 0x010E /*WM_IME_ENDCOMPOSITION*/ =>{=>
                let eObj:EvCore = EvCore(0x010E,wParam,lParam)
                onImeEndComposition(eObj)
                return 0
            }"##
        case ("onImeComposition","EvImeComposition","Unit") => ##"            case 0x010F /*WM_IME_COMPOSITION*/ =>{=>
                let eObj:EvImeComposition = EvImeComposition(wParam,lParam)
                onImeComposition(eObj)
                return 0
            }"##
        case ("onInitDialog","EvInitDialog","Bool") => ##"            case 0x0110 /*WM_INITDIALOG*/ =>{=>
                let eObj:EvInitDialog = EvInitDialog(wParam,lParam)
                let retv = onInitDialog(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onCommand","EvCore","Int64") => ##"            case 0x0111 /*WM_COMMAND*/ =>{=>
                let eObj:EvCore = EvCore(0x0111,wParam,lParam)
                let retv = onCommand(eObj)
                return retv
            }"##
        case ("onSysCommand","EvSysCommand","Int64") => ##"            case 0x0112 /*WM_SYSCOMMAND*/ =>{=>
                let eObj:EvSysCommand = EvSysCommand(wParam,lParam)
                let retv = onSysCommand(eObj)
                return retv
            }"##
        case ("onTimer","EvTimer","Unit") => ##"            case 0x0113 /*WM_TIMER*/ =>{=>
                let eObj:EvTimer = EvTimer(wParam,lParam)
                onTimer(eObj)
                return 0
            }"##
        case ("onHScroll","EvScroll","Unit") => ##"            case 0x0114 /*WM_HSCROLL*/ =>{=>
                let eObj:EvScroll = EvScroll(0x0114,wParam,lParam)
                onHScroll(eObj)
                return 0
            }"##
        case ("onVScroll","EvScroll","Unit") => ##"            case 0x0115 /*WM_VSCROLL*/ =>{=>
                let eObj:EvScroll = EvScroll(0x0115,wParam,lParam)
                onVScroll(eObj)
                return 0
            }"##
        case ("onInitMenu","EvInitMenu","Unit") => ##"            case 0x0116 /*WM_INITMENU*/ =>{=>
                let eObj:EvInitMenu = EvInitMenu(wParam,lParam)
                onInitMenu(eObj)
                return 0
            }"##
        case ("onInitMenuPopup","EvInitMenuPopup","Unit") => ##"            case 0x0117 /*WM_INITMENUPOPUP*/ =>{=>
                let eObj:EvInitMenuPopup = EvInitMenuPopup(wParam,lParam)
                onInitMenuPopup(eObj)
                return 0
            }"##
        case ("onMenuSelect","EvMenuSelect","Unit") => ##"            case 0x011F /*WM_MENUSELECT*/ =>{=>
                let eObj:EvMenuSelect = EvMenuSelect(wParam,lParam)
                onMenuSelect(eObj)
                return 0
            }"##
        case ("onGesture","EvGesture","Unit") => ##"            case 0x0119 /*WM_GESTURE*/ =>{=>
                let eObj:EvGesture = EvGesture(wParam,lParam)
                onGesture(eObj)
                return 0
            }"##
        case ("onGestureNotify","EvGestureNotify","Unit") => ##"            case 0x011A /*WM_GESTURENOTIFY*/ =>{=>
                let eObj:EvGestureNotify = EvGestureNotify(wParam,lParam)
                onGestureNotify(eObj)
                return 0
            }"##
        case ("onMenuChar","EvMenuChar","RgfEmMenuCharRet") => ##"            case 0x0120 /*WM_MENUCHAR*/ =>{=>
                let eObj:EvMenuChar = EvMenuChar(wParam,lParam)
                let retv = Int64(RgfEmMenuCharRet.e2Num(onMenuChar(eObj)))
                return retv
            }"##
        case ("onEnterIdle","EvEnterIdle","Unit") => ##"            case 0x0121 /*WM_ENTERIDLE*/ =>{=>
                let eObj:EvEnterIdle = EvEnterIdle(wParam,lParam)
                onEnterIdle(eObj)
                return 0
            }"##
        case ("onMenuRButtonUp","EvMenuIdx","Unit") => ##"            case 0x0122 /*WM_MENURBUTTONUP*/ =>{=>
                let eObj:EvMenuIdx = EvMenuIdx(0x0122, wParam,lParam)
                onMenuRButtonUp(eObj)
                return 0
            }"##
        case ("onMenuDrag","EvMenuIdx","RgfEmMenuDragRet") => ##"            case 0x0123 /*WM_MENUDRAG*/ =>{=>
                let eObj:EvMenuIdx = EvMenuIdx(0x0123, wParam,lParam)
                let retv = Int64(RgfEmMenuDragRet.e2Num(onMenuDrag(eObj)))
                return retv
            }"##
        case ("onMenuGetObject","EvMenuGetObject","RgfEmMenuGetObjectRet") => ##"            case 0x0124 /*WM_MENUGETOBJECT*/ =>{=>
                let eObj:EvMenuGetObject = EvMenuGetObject(wParam,lParam)
                let retv = Int64(RgfEmMenuGetObjectRet.e2Num(onMenuGetObject(eObj)))
                eObj.postProcess()
                return retv
            }"##
        case ("onUnInitMenuPopup","EvUnInitMenuPopup","Unit") => ##"            case 0x0125 /*WM_UNINITMENUPOPUP*/ =>{=>
                let eObj:EvUnInitMenuPopup = EvUnInitMenuPopup(wParam,lParam)
                onUnInitMenuPopup(eObj)
                return 0
            }"##
        case ("onMenuCommand","EvMenuIdx","Unit") => ##"            case 0x0126 /*WM_MENUCOMMAND*/ =>{=>
                let eObj:EvMenuIdx = EvMenuIdx(0x0126, wParam,lParam)
                onMenuCommand(eObj)
                return 0
            }"##
        case ("onChangeUIState","EvUIState","Unit") => ##"            case 0x0127 /*WM_CHANGEUISTATE*/ =>{=>
                let eObj:EvUIState = EvUIState(0x0127,wParam,lParam)
                onChangeUIState(eObj)
                return 0
            }"##
        case ("onUpdateUIState","EvUIState","Unit") => ##"            case 0x0128 /*WM_UPDATEUISTATE*/ =>{=>
                let eObj:EvUIState = EvUIState(0x0128,wParam,lParam)
                onUpdateUIState(eObj)
                return 0
            }"##
        case ("onQueryUIState","EvCore","Int64") => ##"            case 0x0129 /*WM_QUERYUISTATE*/ =>{=>
                let eObj:EvCore = EvCore(0x0129,wParam,lParam)
                let retv = onQueryUIState(eObj)
                return retv
            }"##
        case ("onCtlColorMsgBox","EvCtlColor","CPointer<Unit>") => ##"            case 0x0132 /*WM_CTLCOLORMSGBOX*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0132 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorMsgBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorEdit","EvCtlColor","CPointer<Unit>") => ##"            case 0x0133 /*WM_CTLCOLOREDIT*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0133 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorEdit(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorListBox","EvCtlColor","CPointer<Unit>") => ##"            case 0x0134 /*WM_CTLCOLORLISTBOX*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0134 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorListBox(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorBtn","EvCtlColor","CPointer<Unit>") => ##"            case 0x0135 /*WM_CTLCOLORBTN*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0135 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorBtn(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorDlg","EvCtlColor","CPointer<Unit>") => ##"            case 0x0136 /*WM_CTLCOLORDLG*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0136 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorDlg(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorScrollBar","EvCtlColor","CPointer<Unit>") => ##"            case 0x0137 /*WM_CTLCOLORSCROLLBAR*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0137 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorScrollBar(eObj).toUIntNative()))
                return retv
            }"##
        case ("onCtlColorStatic","EvCtlColor","CPointer<Unit>") => ##"            case 0x0138 /*WM_CTLCOLORSTATIC*/ =>{=>
                let eObj:EvCtlColor = EvCtlColor(0x0138 ,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onCtlColorStatic(eObj).toUIntNative()))
                return retv
            }"##
        case ("onMouseMove","EvMouse","Unit") => ##"            case 0x0200 /*WM_MOUSEMOVE*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0200,wParam,lParam)
                onMouseMove(eObj)
                return 0
            }"##
        case ("onLButtonDown","EvMouse","Unit") => ##"            case 0x0201 /*WM_LBUTTONDOWN*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0201,wParam,lParam)
                onLButtonDown(eObj)
                return 0
            }"##
        case ("onLButtonUp","EvMouse","Unit") => ##"            case 0x0202 /*WM_LBUTTONUP*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0202,wParam,lParam)
                onLButtonUp(eObj)
                return 0
            }"##
        case ("onLButtonDblClk","EvMouse","Unit") => ##"            case 0x0203 /*WM_LBUTTONDBLCLK*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0203,wParam,lParam)
                onLButtonDblClk(eObj)
                return 0
            }"##
        case ("onRButtonDown","EvMouse","Unit") => ##"            case 0x0204 /*WM_RBUTTONDOWN*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0204,wParam,lParam)
                onRButtonDown(eObj)
                return 0
            }"##
        case ("onRButtonUp","EvMouse","Unit") => ##"            case 0x0205 /*WM_RBUTTONUP*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0205,wParam,lParam)
                onRButtonUp(eObj)
                return 0
            }"##
        case ("onRButtonDblClk","EvMouse","Unit") => ##"            case 0x0206 /*WM_RBUTTONDBLCLK*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0206,wParam,lParam)
                onRButtonDblClk(eObj)
                return 0
            }"##
        case ("onMButtonDown","EvMouse","Unit") => ##"            case 0x0207 /*WM_MBUTTONDOWN*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0207,wParam,lParam)
                onMButtonDown(eObj)
                return 0
            }"##
        case ("onMButtonUp","EvMouse","Unit") => ##"            case 0x0208 /*WM_MBUTTONUP*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0208,wParam,lParam)
                onMButtonUp(eObj)
                return 0
            }"##
        case ("onMButtonDblClk","EvMouse","Unit") => ##"            case 0x0209 /*WM_MBUTTONDBLCLK*/ =>{=>
                let eObj:EvMouse = EvMouse(0x0209,wParam,lParam)
                onMButtonDblClk(eObj)
                return 0
            }"##
        case ("onMouseWheel","EvMouseWheel","Unit") => ##"            case 0x020A /*WM_MOUSEWHEEL*/ =>{=>
                let eObj:EvMouseWheel = EvMouseWheel(0x020A,wParam,lParam)
                onMouseWheel(eObj)
                return 0
            }"##
        case ("onXButtonDown","EvXMouse","Unit") => ##"            case 0x020B /*WM_XBUTTONDOWN*/ =>{=>
                let eObj:EvXMouse = EvXMouse(0x020B,wParam,lParam)
                onXButtonDown(eObj)
                return 0
            }"##
        case ("onXButtonUp","EvXMouse","Unit") => ##"            case 0x020C /*WM_XBUTTONUP*/ =>{=>
                let eObj:EvXMouse = EvXMouse(0x020C,wParam,lParam)
                onXButtonUp(eObj)
                return 0
            }"##
        case ("onXButtonDblClk","EvXMouse","Unit") => ##"            case 0x020D /*WM_XBUTTONDBLCLK*/ =>{=>
                let eObj:EvXMouse = EvXMouse(0x020D,wParam,lParam)
                onXButtonDblClk(eObj)
                return 0
            }"##
        case ("onMouseHWheel","EvMouseWheel","Unit") => ##"            case 0x020E /*WM_MOUSEHWHEEL*/ =>{=>
                let eObj:EvMouseWheel = EvMouseWheel(0x020E,wParam,lParam)
                onMouseHWheel(eObj)
                return 0
            }"##
        case ("onParentNotify","EvParentNotify","Unit") => ##"            case 0x0210 /*WM_PARENTNOTIFY*/ =>{=>
                let eObj:EvParentNotify = EvParentNotify(wParam,lParam)
                onParentNotify(eObj)
                return 0
            }"##
        case ("onEnterMenuLoop","EvMenuLoop","Unit") => ##"            case 0x0211 /*WM_ENTERMENULOOP*/ =>{=>
                let eObj:EvMenuLoop = EvMenuLoop(0x0211,wParam,lParam)
                onEnterMenuLoop(eObj)
                return 0
            }"##
        case ("onExitMenuLoop","EvMenuLoop","Unit") => ##"            case 0x0212 /*WM_EXITMENULOOP*/ =>{=>
                let eObj:EvMenuLoop = EvMenuLoop(0x0212,wParam,lParam)
                onExitMenuLoop(eObj)
                return 0
            }"##
        case ("onNextMenu","EvNextMenu","Unit") => ##"            case 0x0213 /*WM_NEXTMENU*/ =>{=>
                let eObj:EvNextMenu = EvNextMenu(wParam,lParam)
                onNextMenu(eObj)
                eObj.postProcess()
                return 0
            }"##
        case ("onSizing","EvSizing","Unit") => ##"            case 0x0214 /*WM_SIZING*/ =>{=>
                let eObj:EvSizing = EvSizing(wParam,lParam)
                onSizing(eObj)
                eObj.postProcess()
                return 1
            }"##
        case ("onCaptureChanged","EvCaptureChanged","Unit") => ##"            case 0x0215 /*WM_CAPTURECHANGED*/ =>{=>
                let eObj:EvCaptureChanged = EvCaptureChanged(wParam,lParam)
                onCaptureChanged(eObj)
                return 0
            }"##
        case ("onMoving","EvMoving","Unit") => ##"            case 0x0216 /*WM_MOVING*/ =>{=>
                let eObj:EvMoving = EvMoving(wParam,lParam)
                onMoving(eObj)
                eObj.postProcess()
                return 1
            }"##
        case ("onPowerBroadcast","EvPowerBroadcast","Unit") => ##"            case 0x0218 /*WM_POWERBROADCAST*/ =>{=>
                let eObj:EvPowerBroadcast = EvPowerBroadcast(wParam,lParam)
                onPowerBroadcast(eObj)
                return 1
            }"##
        case ("onDeviceChange","EvDeviceChange","Bool") => ##"            case 0x0219 /*WM_DEVICECHANGE*/ =>{=>
                let eObj:EvDeviceChange = EvDeviceChange(wParam,lParam)
                let retv = onDeviceChange(eObj)
                return if(retv){1}else{0x424D5144/*BROADCAST_QUERY_DENY*/}
            }"##
        case ("onMDICreate","EvMDICreate","Bool") => ##"            case 0x0220 /*WM_MDICREATE*/ =>{=>
                let eObj:EvMDICreate = EvMDICreate(wParam,lParam)
                let retv = onMDICreate(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onMDIDestroy","EvMDIHwnd","Unit") => ##"            case 0x0221 /*WM_MDIDESTROY*/ =>{=>
                let eObj:EvMDIHwnd = EvMDIHwnd(0x0221,wParam,lParam)
                onMDIDestroy(eObj)
                return 0
            }"##
        case ("onMDIActivate","EvMDIHwnd","Unit") => ##"            case 0x0222 /*WM_MDIACTIVATE*/ =>{=>
                let eObj:EvMDIHwnd = EvMDIHwnd(0x0222,wParam,lParam)
                onMDIActivate(eObj)
                return 0
            }"##
        case ("onMDIRestore","EvMDIHwnd","Unit") => ##"            case 0x0223 /*WM_MDIRESTORE*/ =>{=>
                let eObj:EvMDIHwnd = EvMDIHwnd(0x0223,wParam,lParam)
                onMDIRestore(eObj)
                return 0
            }"##
        case ("onMDINext","EvMDINext","Unit") => ##"            case 0x0224 /*WM_MDINEXT*/ =>{=>
                let eObj:EvMDINext = EvMDINext(wParam,lParam)
                onMDINext(eObj)
                return 0
            }"##
        case ("onMDIMaximize","EvMDIHwnd","Unit") => ##"            case 0x0225 /*WM_MDIMAXIMIZE*/ =>{=>
                let eObj:EvMDIHwnd = EvMDIHwnd(0x0225,wParam,lParam)
                onMDIMaximize(eObj)
                return 0
            }"##
        case ("onMDITile","EvMDIDistributed","Bool") => ##"            case 0x0226 /*WM_MDITILE*/ =>{=>
                let eObj:EvMDIDistributed = EvMDIDistributed(0x0226,wParam,lParam)
                let retv = onMDITile(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onMDICascade","EvMDIDistributed","Bool") => ##"            case 0x0227 /*WM_MDICASCADE*/ =>{=>
                let eObj:EvMDIDistributed = EvMDIDistributed(0x0227,wParam,lParam)
                let retv = onMDICascade(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onMDIIconArrange","EvCore","Unit") => ##"            case 0x0228 /*WM_MDIICONARRANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x0228,wParam,lParam)
                onMDIIconArrange(eObj)
                return 0
            }"##
        case ("onMDIGetActive","EvCore","RgfHwnd") => ##"            case 0x0229 /*WM_MDIGETACTIVE*/ =>{=>
                let eObj:EvCore = EvCore(0x0229,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onMDIGetActive(eObj)))
                return retv
            }"##
        case ("onMDISetMenu","EvMDISetMenu","CPointer<Unit>") => ##"            case 0x0230 /*WM_MDISETMENU*/ =>{=>
                let eObj:EvMDISetMenu = EvMDISetMenu(wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onMDISetMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("onEnterSizeMove","EvCore","Unit") => ##"            case 0x0231 /*WM_ENTERSIZEMOVE*/ =>{=>
                let eObj:EvCore = EvCore(0x0231,wParam,lParam)
                onEnterSizeMove(eObj)
                return 0
            }"##
        case ("onExitSizeMove","EvCore","Unit") => ##"            case 0x0232 /*WM_EXITSIZEMOVE*/ =>{=>
                let eObj:EvCore = EvCore(0x0232,wParam,lParam)
                onExitSizeMove(eObj)
                return 0
            }"##
        case ("onDropFiles","EvDropFiles","Unit") => ##"            case 0x0233 /*WM_DROPFILES*/ =>{=>
                let eObj:EvDropFiles = EvDropFiles(wParam,lParam)
                onDropFiles(eObj)
                return 0
            }"##
        case ("onMDIRefreshMenu","EvCore","CPointer<Unit>") => ##"            case 0x0234 /*WM_MDIREFRESHMENU*/ =>{=>
                let eObj:EvCore = EvCore(0x0234,wParam,lParam)
                let retv:Int64 = ruRedefBit(UInt64(onMDIRefreshMenu(eObj).toUIntNative()))
                return retv
            }"##
        case ("onPointerDeviceChange","EvCore","Unit") => ##"            case 0x238 /*WM_POINTERDEVICECHANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x238,wParam,lParam)
                onPointerDeviceChange(eObj)
                return 0
            }"##
        case ("onPointerDeviceInRange","EvCore","Unit") => ##"            case 0x239 /*WM_POINTERDEVICEINRANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x239,wParam,lParam)
                onPointerDeviceInRange(eObj)
                return 0
            }"##
        case ("onPointerDeviceOutOfRange","EvCore","Unit") => ##"            case 0x23a /*WM_POINTERDEVICEOUTOFRANGE*/ =>{=>
                let eObj:EvCore = EvCore(0x23a,wParam,lParam)
                onPointerDeviceOutOfRange(eObj)
                return 0
            }"##
        case ("onTouch","EvTouch","Unit") => ##"            case 0x0240 /*WM_TOUCH*/ =>{=>
                let eObj:EvTouch = EvTouch(wParam,lParam)
                onTouch(eObj)
                return 0
            }"##
        case ("onNcPointerUpdate","EvNcPointer","Unit") => ##"            case 0x0241 /*WM_NCPOINTERUPDATE*/ =>{=>
                let eObj:EvNcPointer = EvNcPointer(0x0241,wParam,lParam)
                onNcPointerUpdate(eObj)
                return 0
            }"##
        case ("onNcPointerDown","EvNcPointer","Unit") => ##"            case 0x0242 /*WM_NCPOINTERDOWN*/ =>{=>
                let eObj:EvNcPointer = EvNcPointer(0x0242,wParam,lParam)
                onNcPointerDown(eObj)
                return 0
            }"##
        case ("onNcPointerUp","EvNcPointer","Unit") => ##"            case 0x0243 /*WM_NCPOINTERUP*/ =>{=>
                let eObj:EvNcPointer = EvNcPointer(0x0243,wParam,lParam)
                onNcPointerUp(eObj)
                return 0
            }"##
        case ("onPointerUpdate","EvPointer","Unit") => ##"            case 0x0245 /*WM_POINTERUPDATE*/ =>{=>
                let eObj:EvPointer = EvPointer(0x0245,wParam,lParam)
                onPointerUpdate(eObj)
                return 0
            }"##
        case ("onPointerDown","EvPointer","Unit") => ##"            case 0x0246 /*WM_POINTERDOWN*/ =>{=>
                let eObj:EvPointer = EvPointer(0x0246,wParam,lParam)
                onPointerDown(eObj)
                return 0
            }"##
        case ("onPointerUp","EvPointer","Unit") => ##"            case 0x0247 /*WM_POINTERUP*/ =>{=>
                let eObj:EvPointer = EvPointer(0x0247,wParam,lParam)
                onPointerUp(eObj)
                return 0
            }"##
        case ("onPointerEnter","EvPointer","Unit") => ##"            case 0x0249 /*WM_POINTERENTER*/ =>{=>
                let eObj:EvPointer = EvPointer(0x0247,wParam,lParam)
                onPointerEnter(eObj)
                return 0
            }"##
        case ("onPointerLeave","EvPointer","Unit") => ##"            case 0x024a /*WM_POINTERLEAVE*/ =>{=>
                let eObj:EvPointer = EvPointer(0x024a,wParam,lParam)
                onPointerLeave(eObj)
                return 0
            }"##
        case ("onPointerActivate","EvPointerActivate","RgfEmPointerActivate") => ##"            case 0x024b /*WM_POINTERACTIVATE*/ =>{=>
                let eObj:EvPointerActivate = EvPointerActivate(wParam,lParam)
                let retv = Int64(RgfEmPointerActivate.e2Num(onPointerActivate(eObj)))
                return retv
            }"##
        case ("onPointerCaptureChanged","EvPointerCaptureChanged","Unit") => ##"            case 0x024c /*WM_POINTERCAPTURECHANGED*/ =>{=>
                let eObj:EvPointerCaptureChanged = EvPointerCaptureChanged(wParam,lParam)
                onPointerCaptureChanged(eObj)
                return 0
            }"##
        case ("onTouchHitTesting","EvTouchHitTesting","Int64") => ##"            case 0x024d /*WM_TOUCHHITTESTING*/ =>{=>
                let eObj:EvTouchHitTesting = EvTouchHitTesting(wParam,lParam)
                let retv = onTouchHitTesting(eObj)
                eObj.postProcess()
                return retv
            }"##
        case ("onPointerWheel","EvPointerWheel","Unit") => ##"            case 0x024e /*WM_POINTERWHEEL*/ =>{=>
                let eObj:EvPointerWheel = EvPointerWheel(0x024e,wParam,lParam)
                onPointerWheel(eObj)
                return 0
            }"##
        case ("onPointerHWheel","EvPointerWheel","Unit") => ##"            case 0x024f /*WM_POINTERHWHEEL*/ =>{=>
                let eObj:EvPointerWheel = EvPointerWheel(0x024f,wParam,lParam)
                onPointerHWheel(eObj)
                return 0
            }"##
        case ("onPointerHitTest","EvCore","Unit") => ##"            case 0x0250 /*DM_POINTERHITTEST*/ =>{=>
                let eObj:EvCore = EvCore(0x0250,wParam,lParam)
                onPointerHitTest(eObj)
                return 0
            }"##
        case ("onPointerRoutedTo","EvCore","Unit") => ##"            case 0x0251 /*WM_POINTERROUTEDTO*/ =>{=>
                let eObj:EvCore = EvCore(0x0251,wParam,lParam)
                onPointerRoutedTo(eObj)
                return 0
            }"##
        case ("onPointerRoutedAway","EvCore","Unit") => ##"            case 0x0252 /*WM_POINTERROUTEDAWAY*/ =>{=>
                let eObj:EvCore = EvCore(0x0252,wParam,lParam)
                onPointerRoutedAway(eObj)
                return 0
            }"##
        case ("onPointerRoutedReleased","EvCore","Unit") => ##"            case 0x0253 /*WM_POINTERROUTEDRELEASED*/ =>{=>
                let eObj:EvCore = EvCore(0x0253,wParam,lParam)
                onPointerRoutedReleased(eObj)
                return 0
            }"##
        case ("onImeSetContext","EvImeSetContext","Int64") => ##"            case 0x0281 /*WM_IME_SETCONTEXT*/ =>{=>
                let eObj:EvImeSetContext = EvImeSetContext(wParam,lParam)
                let retv = onImeSetContext(eObj)
                return retv
            }"##
        case ("onImeNotify","EvCore","Int64") => ##"            case 0x0282 /*WM_IME_NOTIFY*/ =>{=>
                let eObj:EvCore = EvCore(0x0282,wParam,lParam)
                let retv = onImeNotify(eObj)
                return retv
            }"##
        case ("onImeControl","EvCore","Int64") => ##"            case 0x0283 /*WM_IME_CONTROL*/ =>{=>
                let eObj:EvCore = EvCore(0x0283,wParam,lParam)
                let retv = onImeControl(eObj)
                return retv
            }"##
        case ("onImeCompositionFull","EvCore","Unit") => ##"            case 0x0284 /*WM_IME_COMPOSITIONFULL*/ =>{=>
                let eObj:EvCore = EvCore(0x0284,wParam,lParam)
                onImeCompositionFull(eObj)
                return 0
            }"##
        case ("onImeSelect","EvImeSelect","Unit") => ##"            case 0x0285 /*WM_IME_SELECT*/ =>{=>
                let eObj:EvImeSelect = EvImeSelect(wParam,lParam)
                onImeSelect(eObj)
                return 0
            }"##
        case ("onImeChar","EvChar","Unit") => ##"            case 0x0286 /*WM_IME_CHAR*/ =>{=>
                let eObj:EvChar = EvChar(0x0286,wParam,lParam)
                onImeChar(eObj)
                return 0
            }"##
        case ("onImeRequest","EvCore","Int64") => ##"            case 0x0288 /*WM_IME_REQUEST*/ =>{=>
                let eObj:EvCore = EvCore(0x0288,wParam,lParam)
                let retv = onImeRequest(eObj)
                return retv
            }"##
        case ("onImeKeyDown","EvKey","Unit") => ##"            case 0x0290 /*WM_IME_KEYDOWN*/ =>{=>
                let eObj:EvKey = EvKey(0x0290,wParam,lParam)
                onImeKeyDown(eObj)
                return 0
            }"##
        case ("onImeKeyUp","EvKey","Unit") => ##"            case 0x0291 /*WM_IME_KEYUP*/ =>{=>
                let eObj:EvKey = EvKey(0x0291,wParam,lParam)
                onImeKeyUp(eObj)
                return 0
            }"##
        case ("onMouseHover","EvMouse","Unit") => ##"            case 0x02A1 /*WM_MOUSEHOVER*/ =>{=>
                let eObj:EvMouse = EvMouse(0x02A1,wParam,lParam)
                onMouseHover(eObj)
                return 0
            }"##
        case ("onMouseLeave","EvCore","Unit") => ##"            case 0x02A3 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:EvCore = EvCore(0x02A3,wParam,lParam)
                onMouseLeave(eObj)
                return 0
            }"##
        case ("onNcMouseHover","EvNcMouseHit","Unit") => ##"            case 0x02A0 /*WM_NCMOUSELEAVE*/ =>{=>
                let eObj:EvNcMouseHit = EvNcMouseHit(wParam,lParam)
                onNcMouseHover(eObj)
                return 0
            }"##
        case ("onNcMouseLeave","EvCore","Unit") => ##"            case 0x02A2 /*WM_MOUSELEAVE*/ =>{=>
                let eObj:EvCore = EvCore(0x02A2,wParam,lParam)
                onNcMouseLeave(eObj)
                return 0
            }"##
        case ("onWtsSessionChange","EvWtsSessionChange","Unit") => ##"            case 0x02B1 /*WM_WTSSESSION_CHANGE*/ =>{=>
                let eObj:EvWtsSessionChange = EvWtsSessionChange(wParam,lParam)
                onWtsSessionChange(eObj)
                return 0
            }"##
        case ("onDpiChanged","EvDpiChanged","Unit") => ##"            case 0x02e0 /*WM_DPICHANGED*/ =>{=>
                let eObj:EvDpiChanged = EvDpiChanged(wParam,lParam)
                onDpiChanged(eObj)
                return 0
            }"##
        case ("onDpiChangedBeforeParent","EvCore","Unit") => ##"            case 0x02e2 /*WM_DPICHANGED_BEFOREPARENT*/ =>{=>
                let eObj:EvCore = EvCore(0x02e2,wParam,lParam)
                onDpiChangedBeforeParent(eObj)
                return 0
            }"##
        case ("onDpiChangedAfterParent","EvCore","Unit") => ##"            case 0x02e3 /*WM_DPICHANGED_AFTERPARENT*/ =>{=>
                let eObj:EvCore = EvCore(0x02e3,wParam,lParam)
                onDpiChangedAfterParent(eObj)
                return 0
            }"##
        case ("onGetDpiScaledSize","EvGetDpiScaledSize","Bool") => ##"            case 0x02e4 /*WM_GETDPISCALEDSIZE*/ =>{=>
                let eObj:EvGetDpiScaledSize = EvGetDpiScaledSize(wParam,lParam)
                let retv = onGetDpiScaledSize(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onCut","EvCore","Unit") => ##"            case 0x0300 /*WM_CUT*/ =>{=>
                let eObj:EvCore = EvCore(0x0300,wParam,lParam)
                onCut(eObj)
                return 0
            }"##
        case ("onCopy","EvCore","Unit") => ##"            case 0x0301 /*WM_COPY*/ =>{=>
                let eObj:EvCore = EvCore(0x0300,wParam,lParam)
                onCopy(eObj)
                return 0
            }"##
        case ("onPaste","EvCore","Unit") => ##"            case 0x0302 /*WM_PASTE*/ =>{=>
                let eObj:EvCore = EvCore(0x0302,wParam,lParam)
                onPaste(eObj)
                return 0
            }"##
        case ("onClear","EvCore","Unit") => ##"            case 0x0303 /*WM_CLEAR*/ =>{=>
                let eObj:EvCore = EvCore(0x0303,wParam,lParam)
                onClear(eObj)
                return 0
            }"##
        case ("onUnDo","EvCore","Bool") => ##"            case 0x0304 /*WM_UNDO*/ =>{=>
                let eObj:EvCore = EvCore(0x0304,wParam,lParam)
                let retv = onUnDo(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onRenderFormat","EvRenderFormat","Unit") => ##"            case 0x0305 /*WM_RENDERFORMAT*/ =>{=>
                let eObj:EvRenderFormat = EvRenderFormat(wParam,lParam)
                onRenderFormat(eObj)
                return 0
            }"##
        case ("onRenderAllFormats","EvCore","Unit") => ##"            case 0x0306 /*WM_RENDERALLFORMATS*/ =>{=>
                let eObj:EvCore = EvCore(0x0306,wParam,lParam)
                onRenderAllFormats(eObj)
                return 0
            }"##
        case ("onDestroyClipboard","EvCore","Unit") => ##"            case 0x0307 /*WM_DESTROYCLIPBOARD*/ =>{=>
                let eObj:EvCore = EvCore(0x0307,wParam,lParam)
                onDestroyClipboard(eObj)
                return 0
            }"##
        case ("onDrawClipboard","EvCore","Unit") => ##"            case 0x0308 /*WM_DRAWCLIPBOARD*/ =>{=>
                let eObj:EvCore = EvCore(0x0308,wParam,lParam)
                onDrawClipboard(eObj)
                return 0
            }"##
        case ("onPaintClipboard","EvPaintClipboard","Unit") => ##"            case 0x0309 /*WM_PAINTCLIPBOARD*/ =>{=>
                let eObj:EvPaintClipboard = EvPaintClipboard(wParam,lParam)
                onPaintClipboard(eObj)
                return 0
            }"##
        case ("onVScrollClipboard","EvScrollClipboard","Unit") => ##"            case 0x030A /*WM_VSCROLLCLIPBOARD*/ =>{=>
                let eObj:EvScrollClipboard = EvScrollClipboard(0x030A,wParam,lParam)
                onVScrollClipboard(eObj)
                return 0
            }"##
        case ("onHScrollClipboard","EvScrollClipboard","Unit") => ##"            case 0x030E /*WM_HSCROLLCLIPBOARD*/ =>{=>
                let eObj:EvScrollClipboard = EvScrollClipboard(0x030E,wParam,lParam)
                onHScrollClipboard(eObj)
                return 0
            }"##
        case ("onSizeClipboard","EvSizeClipboard","Unit") => ##"            case 0x030B /*WM_SIZECLIPBOARD*/ =>{=>
                let eObj:EvSizeClipboard = EvSizeClipboard(wParam,lParam)
                onSizeClipboard(eObj)
                return 0
            }"##
        case ("onAskCbFormatName","EvAskCbFormatName","Unit") => ##"            case 0x030C /*WM_ASKCBFORMATNAME*/ =>{=>
                let eObj:EvAskCbFormatName = EvAskCbFormatName(wParam,lParam)
                onAskCbFormatName(eObj)
                return 0
            }"##
        case ("onChangeCbChain","EvChangeCbChain","Unit") => ##"            case 0x030D /*WM_CHANGECBCHAIN*/ =>{=>
                let eObj:EvChangeCbChain = EvChangeCbChain(wParam,lParam)
                onChangeCbChain(eObj)
                return 0
            }"##
        case ("onQueryNewPalette","EvCore","Bool") => ##"            case 0x030F /*WM_QUERYNEWPALETTE*/ =>{=>
                let eObj:EvCore = EvCore(0x030F,wParam,lParam)
                let retv = onQueryNewPalette(eObj)
                return if(retv){1}else{0}
            }"##
        case ("onPalletteIsChanging","EvPallette","Unit") => ##"            case 0x0310 /*WM_PALETTEISCHANGING*/ =>{=>
                let eObj:EvPallette = EvPallette(0x0310,wParam,lParam)
                onPalletteIsChanging(eObj)
                return 0
            }"##
        case ("onPalletteChanged","EvPallette","Unit") => ##"            case 0x0311 /*WM_PALETTECHANGED*/ =>{=>
                let eObj:EvPallette = EvPallette(0x0311,wParam,lParam)
                onPalletteChanged(eObj)
                return 0
            }"##
        case ("onHotKey","EvHotKey","Unit") => ##"            case 0x0312 /*WM_HOTKEY*/ =>{=>
                let eObj:EvHotKey = EvHotKey(wParam,lParam)
                onHotKey(eObj)
                return 0
            }"##
        case ("onPrint","EvPrint","Unit") => ##"            case 0x0317 /*WM_PRINT*/ =>{=>
                let eObj:EvPrint = EvPrint(0x0317,wParam,lParam)
                onPrint(eObj)
                return 0
            }"##
        case ("onPrintClient","EvPrint","Unit") => ##"            case 0x0318 /*WM_PRINTCLIENT*/ =>{=>
                let eObj:EvPrint = EvPrint(0x0318,wParam,lParam)
                onPrintClient(eObj)
                return 0
            }"##
        case ("onAppCommand","EvAppCommand","Unit") => ##"            case 0x0319 /*WM_APPCOMMAND*/ =>{=>
                let eObj:EvAppCommand = EvAppCommand(wParam,lParam)
                onAppCommand(eObj)
                return 1
            }"##
        case ("onThemeChanged","EvCore","Unit") => ##"            case 0x031A /*WM_THEMECHANGED*/ =>{=>
                let eObj:EvCore = EvCore(0x031A,wParam,lParam)
                onThemeChanged(eObj)
                return 0
            }"##
        case ("onClipboardUpdate","EvCore","Unit") => ##"            case 0x031d /*WM_CLIPBOARDUPDATE*/ =>{=>
                let eObj:EvCore = EvCore(0x031d,wParam,lParam)
                onClipboardUpdate(eObj)
                return 0
            }"##
        case ("onDwmCompositionChanged","EvCore","Unit") => ##"            case 0x031e /*WM_DWMCOMPOSITIONCHANGED*/ =>{=>
                let eObj:EvCore = EvCore(0x031e,wParam,lParam)
                onDwmCompositionChanged(eObj)
                return 0
            }"##
        case ("onDwmNcRenderingChanged","EvDwmNcRenderingChanged","Unit") => ##"            case 0x031f /*WM_DWMNCRENDERINGCHANGED*/ =>{=>
                let eObj:EvDwmNcRenderingChanged = EvDwmNcRenderingChanged(wParam,lParam)
                onDwmNcRenderingChanged(eObj)
                return 0
            }"##
        case ("onDwmColorizationColorChanged","EvDwmColorizationColorChanged","Unit") => ##"            case 0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/ =>{=>
                let eObj:EvDwmColorizationColorChanged = EvDwmColorizationColorChanged(wParam,lParam)
                onDwmColorizationColorChanged(eObj)
                return 0
            }"##
        case ("onDwmWindowMaximizedChange","EvDwmWindowMaximizedChange","Unit") => ##"            case 0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/ =>{=>
                let eObj:EvDwmWindowMaximizedChange = EvDwmWindowMaximizedChange(wParam,lParam)
                onDwmWindowMaximizedChange(eObj)
                return 0
            }"##
        case ("onDwmSendIconicThumbnail","EvDwmSendIconicThumbnail","Unit") => ##"            case 0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/ =>{=>
                let eObj:EvDwmSendIconicThumbnail = EvDwmSendIconicThumbnail(wParam,lParam)
                onDwmSendIconicThumbnail(eObj)
                return 0
            }"##
        case ("onDwmSendIconicLivePreviewBitmap","EvCore","Unit") => ##"            case 0x0326 /*WM_DWMSENDICONICLIVEPREVIEWBITMAP*/ =>{=>
                let eObj:EvCore = EvCore(0x0326,wParam,lParam)
                onDwmSendIconicLivePreviewBitmap(eObj)
                return 0
            }"##
        case ("onGetTitleBarInfoEx","EvGetTitleBarInfoEx","Unit") => ##"            case 0x033f /*WM_GETTITLEBARINFOEX*/ =>{=>
                let eObj:EvGetTitleBarInfoEx = EvGetTitleBarInfoEx(wParam,lParam)
                onGetTitleBarInfoEx(eObj)
                return 0
            }"##
        case _ => ""
    }
}
// ! 所有 None 都需要去除
func canConstituteBindEvent(propName:String,param:String,ret:String):String{
    match((propName,param,ret)){
        case ("bindCreate","EvCreate","Bool") => ##"            case 0x0001 /*WM_CREATE*/ =>{=>
            let eObj:EvCreate = EvCreate(0x0001,wParam,lParam)
            return if(let Some(v) <- bindCreate?(eObj)){ if(v){0}else{-1} }else{ 0 }
        }"##
        case ("bindDestroy","EvCore","Unit") => ##"            case 0x0002 /*WM_DESTROY*/ =>{=>
            let eObj:EvCore = EvCore(0x0002,wParam,lParam)
            bindDestroy?(eObj)
            return 0
        }"##
        case ("bindMove","EvMove","Unit") => ##"            case 0x0003 /*WM_MOVE*/ =>{=>
            let eObj:EvMove = EvMove(wParam,lParam)
            bindMove?(eObj)
            return 0
        }"##
        case ("bindSize","EvSize","Unit") => ##"            case 0x0005 /*WM_SIZE*/ =>{=>
            let eObj:EvSize = EvSize(wParam,lParam)
            bindSize?(eObj)
            return 0
        }"##
        case ("bindActivate","EvActivate","Unit") => ##"            case 0x0006 /*WM_ACTIVATE*/ =>{=>
            let eObj:EvActivate = EvActivate(wParam,lParam)
            bindActivate?(eObj)
            return 0
        }"##
        case ("bindSetFocus","EvSetFocus","Unit") => ##"            case 0x0007 /*WM_SETFOCUS*/ =>{=>
            let eObj:EvSetFocus = EvSetFocus(wParam,lParam)
            bindSetFocus?(eObj)
            return 0
        }"##
        case ("bindKillFocus","EvKillFocus","Unit") => ##"            case 0x0008 /*WM_KILLFOCUS*/ =>{=>
            let eObj:EvKillFocus = EvKillFocus(wParam,lParam)
            bindKillFocus?(eObj)
            return 0
        }"##
        case ("bindEnable","EvEnable","Unit") => ##"            case 0x000A /*WM_ENABLE*/ =>{=>
            let eObj:EvEnable = EvEnable(wParam,lParam)
            bindEnable?(eObj)
            return 0
        }"##
        case ("bindSetRedraw","EvSetRedraw","Unit") => ##"            case 0x000B /*WM_SETREDRAW*/ =>{=>
            let eObj:EvSetRedraw = EvSetRedraw(wParam,lParam)
            bindSetRedraw?(eObj)
            return 0
        }"##
        case ("bindSetText","EvSetText","Bool") => ##"            case 0x000C /*WM_SETTEXT*/ =>{=>
            let eObj:EvSetText = EvSetText(wParam,lParam)
            return if(let Some(v) <- bindSetText?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindGetText","EvGetText","Int64") => ##"            case 0x000D /*WM_GETTEXT*/ =>{=>
            let eObj:EvGetText = EvGetText(wParam,lParam)
            return if(let Some(v) <- bindGetText?(eObj)){ eObj.postProcess(v) }else{ 0 }
        }"##
        case ("bindGetTextlength","EvCore","Int64") => ##"            case 0x000E /*WM_GETTEXTLENGTH*/ =>{=>
            let eObj:EvCore = EvCore(0x000E,wParam,lParam)
            return if(let Some(v) <- bindGetTextlength?(eObj)){ v }else{ 0 }
        }"##
        case ("bindCloss","EvCore","Unit") => ##"            case 0x0010 /*WM_CLOSE*/ =>{=>
            let eObj:EvCore = EvCore(0x0010,wParam,lParam)
            bindCloss?(eObj)
            return 0
        }"##
        case ("bindQueryEndSession","EvQueryEndSession","Bool") => ##"            case 0x0011 /*WM_QUERYENDSESSION*/ =>{=>
            let eObj:EvQueryEndSession = EvQueryEndSession(wParam,lParam)
            return if(let Some(v) <- bindQueryEndSession?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindQueryOpen","EvCore","Bool") => ##"            case 0x0013 /*WM_QUERYOPEN*/ =>{=>
            let eObj:EvCore = EvCore(0x0013,wParam,lParam)
            return if(let Some(v) <- bindQueryOpen?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindEndSession","EvEndSession","Unit") => ##"            case 0x0016 /*WM_ENDSESSION*/ =>{=>
            let eObj:EvEndSession = EvEndSession(wParam,lParam)
            bindEndSession?(eObj)
            return 0
        }"##
        case ("bindSysColorChange","EvCore","Unit") => ##"            case 0x0015 /*WM_SYSCOLORCHANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x0015,wParam,lParam)
            bindSysColorChange?(eObj)
            return 0
        }"##
        case ("bindShowWindow","EvShow","Unit") => ##"            case 0x0018 /*WM_SHOWWINDOW*/ =>{=>
            let eObj:EvShow = EvShow(wParam,lParam)
            bindShowWindow?(eObj)
            return 0
        }"##
        case ("bindSettingChange","EvSettingChange","Unit") => ##"            case 0x001A /*WM_SETTINGCHANGE*/ =>{=>
            let eObj:EvSettingChange = EvSettingChange(wParam,lParam)
            bindSettingChange?(eObj)
            return 0
        }"##
        case ("bindDevModeChange","EvDevModeChange","Unit") => ##"            case 0x001B /*WM_DEVMODECHANGE*/ =>{=>
            let eObj:EvDevModeChange = EvDevModeChange(wParam,lParam)
            bindDevModeChange?(eObj)
            return 0
        }"##
        case ("bindActivateApp","EvActivateApp","Unit") => ##"            case 0x001C /*WM_ACTIVATEAPP*/ =>{=>
            let eObj:EvActivateApp = EvActivateApp(wParam,lParam)
            bindActivateApp?(eObj)
            return 0
        }"##
        case ("bindFontChange","EvCore","Unit") => ##"            case 0x001D /*WM_FONTCHANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x001D,wParam,lParam)
            bindFontChange?(eObj)
            return 0
        }"##
        case ("bindTimeChange","EvCore","Unit") => ##"            case 0x001E /*WM_TIMECHANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x001E,wParam,lParam)
            bindTimeChange?(eObj)
            return 0
        }"##
        case ("bindCancelMode","EvCore","Unit") => ##"            case 0x001F /*WM_CANCELMODE*/ =>{=>
            let eObj:EvCore = EvCore(0x001F,wParam,lParam)
            bindCancelMode?(eObj)
            return 0
        }"##
        case ("bindSetCursor","EvSetCursor","Unit") => ##"            case 0x0020 /*WM_SETCURSOR*/ =>{=>
            let eObj:EvSetCursor = EvSetCursor(wParam,lParam)
            bindSetCursor?(eObj)
            return 0
        }"##
        case ("bindMouseActivate","EvMouseActivate","RgfEmMouseActivate") => ##"            case 0x0021 /*WM_MOUSEACTIVATE*/ =>{=>
            let eObj:EvMouseActivate = EvMouseActivate(wParam,lParam)
            return if(let Some(v) <- bindMouseActivate?(eObj)){ Int64(EmMouseActivate.e2Num(v)) }else{ 0 }
        }"##
        case ("bindChildActivate","EvCore","Unit") => ##"            case 0x0022 /*WM_CHILDACTIVATE*/ =>{=>
            let eObj:EvCore = EvCore(0x0022,wParam,lParam)
            bindChildActivate?(eObj)
            return 0
        }"##
        case ("bindQueueSync","EvCore","Unit") => ##"            case 0x0023 /*WM_QUEUESYNC*/ =>{=>
            let eObj:EvCore = EvCore(0x0023,wParam,lParam)
            bindQueueSync?(eObj)
            return 0
        }"##
        case ("bindGetMinMaxInfo","EvGetMinMaxInfo","Unit") => ##"            case 0x0024 /*WM_GETMINMAXINFO*/ =>{=>
            let eObj:EvGetMinMaxInfo = EvGetMinMaxInfo(wParam,lParam)
            return if(let Some(v) <- bindGetMinMaxInfo?(eObj)){ eObj.postProcess();0 }else{ 0 }
        }"##
        case ("bindNextDlgCtl","EvNextDlgCtl","Unit") => ##"            case 0x0028 /*WM_NEXTDLGCTL*/ =>{=>
            let eObj:EvNextDlgCtl = EvNextDlgCtl(wParam,lParam)
            bindNextDlgCtl?(eObj)
            return 0
        }"##
        case ("bindDrawItem","EvDrawItem","Bool") => ##"            case 0x002B /*WM_DRAWITEM*/ =>{=>
            let eObj:EvDrawItem = EvDrawItem(wParam,lParam)
            return if(let Some(v) <- bindDrawItem?(eObj)){ eObj.postProcess();if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindMeasureItem","EvMeasureItem","Bool") => ##"            case 0x002C /*WM_MEASUREITEM*/ =>{=>
            let eObj:EvMeasureItem = EvMeasureItem(wParam,lParam)
            return if(let Some(v) <- bindMeasureItem?(eObj)){ eObj.postProcess();if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindDeleteItem","EvDeleteItem","Bool") => ##"            case 0x002D /*WM_DELETEITEM*/ =>{=>
            let eObj:EvDeleteItem = EvDeleteItem(wParam,lParam)
            return if(let Some(v) <- bindDeleteItem?(eObj)){ eObj.postProcess();if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindVKeyToItem","EvVKeyToItem","Int64") => ##"            case 0x002E /*WM_VKEYTOITEM*/ =>{=>
            let eObj:EvVKeyToItem = EvVKeyToItem(wParam,lParam)
            return if(let Some(v) <- bindVKeyToItem?(eObj)){ v }else{ 0 }
        }"##
        case ("bindSetFont","EvSetFont","Unit") => ##"            case 0x0030 /*WM_SETFONT*/ =>{=>
            let eObj:EvSetFont = EvSetFont(wParam,lParam)
            bindSetFont?(eObj)
            return 0
        }"##
        case ("bindGetFont","EvCore","CPointer<Unit>") => ##"            case 0x0031 /*WM_GETFONT*/ =>{=>
            let eObj:EvCore = EvCore(0x0031,wParam,lParam)
            return if(let Some(v) <- bindGetFont?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindSetHotKey","EvSetHotKey","Int64") => ##"            case 0x0032 /*WM_SETHOTKEY*/ =>{=>
            let eObj:EvSetHotKey = EvSetHotKey(wParam,lParam)
            return if(let Some(v) <- bindSetHotKey?(eObj)){ v }else{ 0 }
        }"##
        case ("bindGetHotKey","EvCore","Int64") => ##"            case 0x0033 /*WM_GETHOTKEY*/ =>{=>
            let eObj:EvCore = EvCore(0x0033,wParam,lParam)
            return if(let Some(v) <- bindGetHotKey?(eObj)){ v }else{ 0 }
        }"##
        case ("bindQueryDragIcon","EvCore","CPointer<Unit>") => ##"            case 0x0037 /*WM_QUERYDRAGICON*/ =>{=>
            let eObj:EvCore = EvCore(0x0037,wParam,lParam)
            return if(let Some(v) <- bindQueryDragIcon?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCompareItem","EvCompareItem","RgfEmCompare") => ##"            case 0x0039 /*WM_COMPAREITEM*/ =>{=>
            let eObj:EvCompareItem = EvCompareItem(wParam,lParam)
            return if(let Some(v) <- bindCompareItem?(eObj)){ eObj.postProcess();Int64(EmCompare.e2Num(v)) }else{ 0 }
        }"##
        case ("bindGetObject","EvGetObject","Int64") => ##"            case 0x003D /*WM_GETOBJECT*/ =>{=>
            let eObj:EvGetObject = EvGetObject(wParam,lParam)
            return if(let Some(v) <- bindGetObject?(eObj)){ v }else{ 0 }
        }"##
        case ("bindCompacting","EvCompacting","Unit") => ##"            case 0x0041 /*WM_COMPACTING*/ =>{=>
            let eObj:EvCompacting = EvCompacting(wParam,lParam)
            bindCompacting?(eObj)
            return 0
        }"##
        case ("bindWindowPosChanging","EvWindowPosChange","Unit") => ##"            case 0x0046 /*WM_WINDOWPOSCHANGING*/ =>{=>
            let eObj:EvWindowPosChange = EvWindowPosChange(0x0046, wParam,lParam)
            return if(let Some(v) <- bindWindowPosChanging?(eObj)){ eObj.postProcess();0 }else{ 0 }
        }"##
        case ("bindWindowPosChanged","EvWindowPosChange","Unit") => ##"            case 0x0047 /*WM_WINDOWPOSCHANGED*/ =>{=>
            let eObj:EvWindowPosChange = EvWindowPosChange(0x0047, wParam,lParam)
            bindWindowPosChanged?(eObj)
            return 0
        }"##
        case ("bindCopyData","EvCopyData","Bool") => ##"            case 0x004A /*WM_COPYDATA*/ =>{=>
            let eObj:EvCopyData = EvCopyData(wParam,lParam)
            return if(let Some(v) <- bindCopyData?(eObj)){ eObj.postProcess();if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindNotify","EvCore","Int64") => ##"            case 0x004E /*WM_NOTIFY*/ =>{=>
            let eObj:EvCore = EvCore(0x004E,wParam,lParam)
            return if(let Some(v) <- bindNotify?(eObj)){ v }else{ 0 }
        }"##
        case ("bindInputLangChangeRequest","EvInputLangChangeRequest","Unit") => ##"            case 0x0050 /*WM_INPUTLANGCHANGEREQUEST*/ =>{=>
            let eObj:EvInputLangChangeRequest = EvInputLangChangeRequest(wParam,lParam)
            bindInputLangChangeRequest?(eObj)
            return 0
        }"##
        case ("bindInputLangChange","EvInputLangChange","Unit") => ##"            case 0x0051 /*WM_INPUTLANGCHANGE*/ =>{=>
            let eObj:EvInputLangChange = EvInputLangChange(wParam,lParam)
            return if(let Some(v) <- bindInputLangChange?(eObj)){ 1 }else{ 0 }
        }"##
        case ("bindTCard","EvTCard","Unit") => ##"            case 0x0052 /*WM_TCARD*/ =>{=>
            let eObj:EvTCard = EvTCard(wParam,lParam)
            bindTCard?(eObj)
            return 0
        }"##
        case ("bindHelp","EvHelp","Unit") => ##"            case 0x0053 /*WM_HELP*/ =>{=>
            let eObj:EvHelp = EvHelp(wParam,lParam)
            return if(let Some(v) <- bindHelp?(eObj)){ 1 }else{ 0 }
        }"##
        case ("bindNotifyFormat","EvNotifyFormat","RgfEmNotifyRtv") => ##"            case 0x0055 /*WM_NOTIFYFORMAT*/ =>{=>
            let eObj:EvNotifyFormat = EvNotifyFormat(wParam,lParam)
            return if(let Some(v) <- bindNotifyFormat?(eObj)){ Int64(EmNotifyRtv.e2Num(v)) }else{ 0 }
        }"##
        case ("bindContextMenu","EvContextMenu","Unit") => ##"            case 0x007B /*WM_CONTEXTMENU*/ =>{=>
            let eObj:EvContextMenu = EvContextMenu(wParam,lParam)
            bindContextMenu?(eObj)
            return 0
        }"##
        case ("bindStyleChanging","EvStyleChange","Unit") => ##"            case 0x007C /*WM_STYLECHANGING*/ =>{=>
            let eObj:EvStyleChange = EvStyleChange(0x007C,wParam,lParam)
            return if(let Some(v) <- bindStyleChanging?(eObj)){ eObj.postProcess();0 }else{ 0 }
        }"##
        case ("bindStyleChanged","EvStyleChange","Unit") => ##"            case 0x007D /*WM_STYLECHANGED*/ =>{=>
            let eObj:EvStyleChange = EvStyleChange(0x007D,wParam,lParam)
            bindStyleChanged?(eObj)
            return 0
        }"##
        case ("bindDisplayChange","EvDisplayChange","Unit") => ##"            case 0x007E /*WM_DISPLAYCHANGE*/ =>{=>
            let eObj:EvDisplayChange = EvDisplayChange(wParam,lParam)
            bindDisplayChange?(eObj)
            return 0
        }"##
        case ("bindGetIcon","EvGetIcon","CPointer<Unit>") => ##"            case 0x007F /*WM_GETICON*/ =>{=>
            let eObj:EvGetIcon = EvGetIcon(wParam,lParam)
            return if(let Some(v) <- bindGetIcon?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindSetIcon","EvSetIcon","CPointer<Unit>") => ##"            case 0x0080 /*WM_SETICON*/ =>{=>
            let eObj:EvSetIcon = EvSetIcon(wParam,lParam)
            return if(let Some(v) <- bindSetIcon?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindNCCreate","EvCreate","Bool") => ##"            case 0x0081 /*WM_NCCREATE*/ =>{=>
            let eObj:EvCreate = EvCreate(0x0081,wParam,lParam)
            return if(let Some(v) <- bindNCCreate?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindNCDestroy","EvCore","Unit") => ##"            case 0x0082 /*WM_NCDESTROY*/ =>{=>
            let eObj:EvCore = EvCore(0x0082,wParam,lParam)
            bindNCDestroy?(eObj)
            return 0
        }"##
        case ("bindCalcSize","EvCalcSize","Int64") => ##"            case 0x0083 /*WM_NCCALCSIZE*/ =>{=>
            // TODO 此处结构可以被优化
            let eObj:EvCalcSize = EvCalcSize(wParam,lParam)
            return if(let Some(v) <- bindCalcSize?(eObj)){ eObj.postProcess();v }else{ 0 }
        }"##
        case ("bindNcHitTest","EvNcHitTest","RgfEmHitTest") => ##"            case 0x0084 /*WM_NCHITTEST*/ =>{=>
            let eObj:EvNcHitTest = EvNcHitTest(wParam,lParam)
            return if(let Some(v) <- bindNcHitTest?(eObj)){ Int64(EmHitTest.e2Num(v)) }else{ 0 }
        }"##
        case ("bindNcPaint","EvNcPaint","Unit") => ##"            case 0x0085 /*WM_NCPAINT*/ =>{=>
            let eObj:EvNcPaint = EvNcPaint(hwnd,wParam,lParam)
            let retv = bindNcPaint?(eObj)
            eObj.postProcess(hwnd)
            return if(retv.isSome()){ 0 }else{ 0 }
        }"##
        case ("bindNcActivate","EvNcActivate","Bool") => ##"            case 0x0086 /*WM_NCACTIVATE*/ =>{=>
            let eObj:EvNcActivate = EvNcActivate(wParam,lParam)
            return if(let Some(v) <- bindNcActivate?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindGetDlgCode","EvGetDlgCode","Int64") => ##"            case 0x0087 /*WM_GETDLGCODE*/ =>{=>
            let eObj:EvGetDlgCode = EvGetDlgCode(wParam,lParam)
            return if(let Some(v) <- bindGetDlgCode?(eObj)){ eObj.postProcess();v }else{ 0 }
        }"##
        case ("bindSyncPaint","EvCore","Int64") => ##"            case 0x0088 /*WM_SYNCPAINT*/ =>{=>
            let eObj:EvCore = EvCore(0x0088,wParam,lParam)
            return if(let Some(v) <- bindSyncPaint?(eObj)){ v }else{ 0 }
        }"##
        case ("bindNcMouseMove","EvNcMouse","Unit") => ##"            case 0x00A0 /*WM_NCMOUSEMOVE*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A0,wParam,lParam)
            bindNcMouseMove?(eObj)
            return 0
        }"##
        case ("bindNcLButtonDown","EvNcMouse","Unit") => ##"            case 0x00A1 /*WM_NCLBUTTONDOWN*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A1,wParam,lParam)
            bindNcLButtonDown?(eObj)
            return 0
        }"##
        case ("bindNcLButtonUp","EvNcMouse","Unit") => ##"            case 0x00A2 /*WM_NCLBUTTONUP*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A2,wParam,lParam)
            bindNcLButtonUp?(eObj)
            return 0
        }"##
        case ("bindNcLButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A3 /*WM_NCLBUTTONDBLCLK*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A3,wParam,lParam)
            bindNcLButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindNcRButtonDown","EvNcMouse","Unit") => ##"            case 0x00A4 /*WM_NCRBUTTONDOWN*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A4,wParam,lParam)
            bindNcRButtonDown?(eObj)
            return 0
        }"##
        case ("bindNcRButtonUp","EvNcMouse","Unit") => ##"            case 0x00A5 /*WM_NCRBUTTONUP*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A5,wParam,lParam)
            bindNcRButtonUp?(eObj)
            return 0
        }"##
        case ("bindNcRButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A6 /*WM_NCRBUTTONDBLCLK*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A6,wParam,lParam)
            bindNcRButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindNcMButtonDown","EvNcMouse","Unit") => ##"            case 0x00A7 /*WM_NCMBUTTONDOWN*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A7,wParam,lParam)
            bindNcMButtonDown?(eObj)
            return 0
        }"##
        case ("bindNcMButtonUp","EvNcMouse","Unit") => ##"            case 0x00A8 /*WM_NCMBUTTONUP*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A8,wParam,lParam)
            bindNcMButtonUp?(eObj)
            return 0
        }"##
        case ("bindNcMButtonDblClk","EvNcMouse","Unit") => ##"            case 0x00A9 /*WM_NCMBUTTONDBLCLK*/ =>{=>
            let eObj:EvNcMouse = EvNcMouse(0x00A9,wParam,lParam)
            bindNcMButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindNcXButtonDown","EvNcXMouse","Unit") => ##"            case 0x00AB /*WM_NCXBUTTONDOWN*/ =>{=>
            let eObj:EvNcXMouse = EvNcXMouse(0x00AB,wParam,lParam)
            bindNcXButtonDown?(eObj)
            return 0
        }"##
        case ("bindNcXButtonUp","EvNcXMouse","Unit") => ##"            case 0x00AC /*WM_NCXBUTTONUP*/ =>{=>
            let eObj:EvNcXMouse = EvNcXMouse(0x00AC,wParam,lParam)
            bindNcXButtonUp?(eObj)
            return 0
        }"##
        case ("bindNcXButtonDblClk","EvNcXMouse","Unit") => ##"            case 0x00AD /*WM_NCXBUTTONDBLCLK*/ =>{=>
            let eObj:EvNcXMouse = EvNcXMouse(0x00AD,wParam,lParam)
            bindNcXButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindInputDeviceChange","EvInputDeviceChange","Unit") => ##"            case 0x00FE /*WM_INPUT_DEVICE_CHANGE*/ =>{=>
            let eObj:EvInputDeviceChange = EvInputDeviceChange(wParam,lParam)
            bindInputDeviceChange?(eObj)
            return 0
        }"##
        case ("bindInput","EvInput","Unit") => ##"            case 0x00FF /*WM_INPUT*/ =>{=>
            let eObj:EvInput = EvInput(wParam,lParam)
            bindInput?(eObj)
            return 0 // <-- 此事件要求始终传递，以便执行清理
        }"##
        case ("bindKeyDown","EvKey","Unit") => ##"            case 0x0100 /*WM_KEYDOWN*/ =>{=>
            let eObj:EvKey = EvKey(0x0100,wParam,lParam)
            bindKeyDown?(eObj)
            return 0
        }"##
        case ("bindKeyUp","EvKey","Unit") => ##"            case 0x0101 /*WM_KEYUP*/ =>{=>
            let eObj:EvKey = EvKey(0x0101,wParam,lParam)
            bindKeyUp?(eObj)
            return 0
        }"##
        case ("bindChar","EvChar","Unit") => ##"            case 0x0102 /*WM_CHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0102,wParam,lParam)
            bindChar?(eObj)
            return 0
        }"##
        case ("bindDeadChar","EvChar","Unit") => ##"            case 0x0103 /*WM_DEADCHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0103,wParam,lParam)
            bindDeadChar?(eObj)
            return 0
        }"##
        case ("bindSysKeyDown","EvKey","Unit") => ##"            case 0x0104 /*WM_SYSKEYDOWN*/ =>{=>
            let eObj:EvKey = EvKey(0x0104,wParam,lParam)
            bindSysKeyDown?(eObj)
            return 0
        }"##
        case ("bindSysKeyUp","EvKey","Unit") => ##"            case 0x0105 /*WM_SYSKEYUP*/ =>{=>
            let eObj:EvKey = EvKey(0x0105,wParam,lParam)
            bindSysKeyUp?(eObj)
            return 0
        }"##
        case ("bindSysChar","EvChar","Unit") => ##"            case 0x0106 /*WM_SYSCHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0106,wParam,lParam)
            bindSysChar?(eObj)
            return 0
        }"##
        case ("bindSysDeadChar","EvChar","Unit") => ##"            case 0x0107 /*WM_SYSDEADCHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0107,wParam,lParam)
            bindSysDeadChar?(eObj)
            return 0
        }"##
        case ("bindUniChar","EvChar","Unit") => ##"            case 0x0109 /*WM_UNICHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0109,wParam,lParam)
            bindUniChar?(eObj)
            return 0
        }"##
        case ("bindImeStartComposition","EvCore","Unit") => ##"            case 0x010D /*WM_IME_STARTCOMPOSITION*/ =>{=>
            let eObj:EvCore = EvCore(0x010D,wParam,lParam)
            bindImeStartComposition?(eObj)
            return 0
        }"##
        case ("bindImeEndComposition","EvCore","Unit") => ##"            case 0x010E /*WM_IME_ENDCOMPOSITION*/ =>{=>
            let eObj:EvCore = EvCore(0x010E,wParam,lParam)
            bindImeEndComposition?(eObj)
            return 0
        }"##
        case ("bindImeComposition","EvImeComposition","Unit") => ##"            case 0x010F /*WM_IME_COMPOSITION*/ =>{=>
            let eObj:EvImeComposition = EvImeComposition(wParam,lParam)
            bindImeComposition?(eObj)
            return 0
        }"##
        case ("bindInitDialog","EvInitDialog","Bool") => ##"            case 0x0110 /*WM_INITDIALOG*/ =>{=>
            let eObj:EvInitDialog = EvInitDialog(wParam,lParam)
            return if(let Some(v) <- bindInitDialog?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindCommand","EvCore","Int64") => ##"            case 0x0111 /*WM_COMMAND*/ =>{=>
            let eObj:EvCore = EvCore(0x0111,wParam,lParam)
            return if(let Some(v) <- bindCommand?(eObj)){ v }else{ 0 }
        }"##
        case ("bindSysCommand","EvSysCommand","Int64") => ##"            case 0x0112 /*WM_SYSCOMMAND*/ =>{=>
            let eObj:EvSysCommand = EvSysCommand(wParam,lParam)
            return if(let Some(v) <- bindSysCommand?(eObj)){ v }else{ 0 }
        }"##
        case ("bindTimer","EvTimer","Unit") => ##"            case 0x0113 /*WM_TIMER*/ =>{=>
            let eObj:EvTimer = EvTimer(wParam,lParam)
            bindTimer?(eObj)
            return 0
        }"##
        case ("bindHScroll","EvScroll","Unit") => ##"            case 0x0114 /*WM_HSCROLL*/ =>{=>
            let eObj:EvScroll = EvScroll(0x0114,wParam,lParam)
            bindHScroll?(eObj)
            return 0
        }"##
        case ("bindVScroll","EvScroll","Unit") => ##"            case 0x0115 /*WM_VSCROLL*/ =>{=>
            let eObj:EvScroll = EvScroll(0x0115,wParam,lParam)
            bindVScroll?(eObj)
            return 0
        }"##
        case ("bindInitMenu","EvInitMenu","Unit") => ##"            case 0x0116 /*WM_INITMENU*/ =>{=>
            let eObj:EvInitMenu = EvInitMenu(wParam,lParam)
            bindInitMenu?(eObj)
            return 0
        }"##
        case ("bindInitMenuPopup","EvInitMenuPopup","Unit") => ##"            case 0x0117 /*WM_INITMENUPOPUP*/ =>{=>
            let eObj:EvInitMenuPopup = EvInitMenuPopup(wParam,lParam)
            bindInitMenuPopup?(eObj)
            return 0
        }"##
        case ("bindMenuSelect","EvMenuSelect","Unit") => ##"            case 0x011F /*WM_MENUSELECT*/ =>{=>
            let eObj:EvMenuSelect = EvMenuSelect(wParam,lParam)
            bindMenuSelect?(eObj)
            return 0
        }"##
        case ("bindGesture","EvGesture","Unit") => ##"            case 0x0119 /*WM_GESTURE*/ =>{=>
            let eObj:EvGesture = EvGesture(wParam,lParam)
            bindGesture?(eObj)
            return 0
        }"##
        case ("bindGestureNotify","EvGestureNotify","Unit") => ##"            case 0x011A /*WM_GESTURENOTIFY*/ =>{=>
            let eObj:EvGestureNotify = EvGestureNotify(wParam,lParam)
            bindGestureNotify?(eObj)
            return 0
        }"##
        case ("bindMenuChar","EvMenuChar","RgfEmMenuCharRet") => ##"            case 0x0120 /*WM_MENUCHAR*/ =>{=>
            let eObj:EvMenuChar = EvMenuChar(wParam,lParam)
            return if(let Some(v) <- bindMenuChar?(eObj)){ Int64(EmMenuCharRet.e2Num(v)) }else{ 0 }
        }"##
        case ("bindEnterIdle","EvEnterIdle","Unit") => ##"            case 0x0121 /*WM_ENTERIDLE*/ =>{=>
            let eObj:EvEnterIdle = EvEnterIdle(wParam,lParam)
            bindEnterIdle?(eObj)
            return 0
        }"##
        case ("bindMenuRButtonUp","EvMenuIdx","Unit") => ##"            case 0x0122 /*WM_MENURBUTTONUP*/ =>{=>
            let eObj:EvMenuIdx = EvMenuIdx(0x0122, wParam,lParam)
            bindMenuRButtonUp?(eObj)
            return 0
        }"##
        case ("bindMenuDrag","EvMenuIdx","RgfEmMenuDragRet") => ##"            case 0x0123 /*WM_MENUDRAG*/ =>{=>
            let eObj:EvMenuIdx = EvMenuIdx(0x0123, wParam,lParam)
            return if(let Some(v) <- bindMenuDrag?(eObj)){ Int64(EmMenuDragRet.e2Num(v)) }else{ 0 }
        }"##
        case ("bindMenuGetObject","EvMenuGetObject","RgfEmMenuGetObjectRet") => ##"            case 0x0124 /*WM_MENUGETOBJECT*/ =>{=>
            let eObj:EvMenuGetObject = EvMenuGetObject(wParam,lParam)
            return if(let Some(v) <- bindMenuGetObject?(eObj)){ eObj.postProcess();Int64(EmMenuGetObjectRet.e2Num(v)) }else{ 0 }
        }"##
        case ("bindUnInitMenuPopup","EvUnInitMenuPopup","Unit") => ##"            case 0x0125 /*WM_UNINITMENUPOPUP*/ =>{=>
            let eObj:EvUnInitMenuPopup = EvUnInitMenuPopup(wParam,lParam)
            bindUnInitMenuPopup?(eObj)
            return 0
        }"##
        case ("bindMenuCommand","EvMenuIdx","Unit") => ##"            case 0x0126 /*WM_MENUCOMMAND*/ =>{=>
            let eObj:EvMenuIdx = EvMenuIdx(0x0126, wParam,lParam)
            bindMenuCommand?(eObj)
            return 0
        }"##
        case ("bindChangeUIState","EvUIState","Unit") => ##"            case 0x0127 /*WM_CHANGEUISTATE*/ =>{=>
            let eObj:EvUIState = EvUIState(0x0127,wParam,lParam)
            bindChangeUIState?(eObj)
            return 0
        }"##
        case ("bindUpdateUIState","EvUIState","Unit") => ##"            case 0x0128 /*WM_UPDATEUISTATE*/ =>{=>
            let eObj:EvUIState = EvUIState(0x0128,wParam,lParam)
            bindUpdateUIState?(eObj)
            return 0
        }"##
        case ("bindQueryUIState","EvCore","Int64") => ##"            case 0x0129 /*WM_QUERYUISTATE*/ =>{=>
            let eObj:EvCore = EvCore(0x0129,wParam,lParam)
            return if(let Some(v) <- bindQueryUIState?(eObj)){ v }else{ 0 }
        }"##
        case ("bindCtlColorMsgBox","EvCtlColor","CPointer<Unit>") => ##"            case 0x0132 /*WM_CTLCOLORMSGBOX*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0132 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorMsgBox?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorEdit","EvCtlColor","CPointer<Unit>") => ##"            case 0x0133 /*WM_CTLCOLOREDIT*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0133 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorEdit?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorListBox","EvCtlColor","CPointer<Unit>") => ##"            case 0x0134 /*WM_CTLCOLORLISTBOX*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0134 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorListBox?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorBtn","EvCtlColor","CPointer<Unit>") => ##"            case 0x0135 /*WM_CTLCOLORBTN*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0135 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorBtn?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorDlg","EvCtlColor","CPointer<Unit>") => ##"            case 0x0136 /*WM_CTLCOLORDLG*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0136 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorDlg?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorScrollBar","EvCtlColor","CPointer<Unit>") => ##"            case 0x0137 /*WM_CTLCOLORSCROLLBAR*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0137 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorScrollBar?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindCtlColorStatic","EvCtlColor","CPointer<Unit>") => ##"            case 0x0138 /*WM_CTLCOLORSTATIC*/ =>{=>
            let eObj:EvCtlColor = EvCtlColor(0x0138 ,wParam,lParam)
            return if(let Some(v) <- bindCtlColorStatic?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindMouseMove","EvMouse","Unit") => ##"            case 0x0200 /*WM_MOUSEMOVE*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0200,wParam,lParam)
            bindMouseMove?(eObj)
            return 0
        }"##
        case ("bindLButtonDown","EvMouse","Unit") => ##"            case 0x0201 /*WM_LBUTTONDOWN*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0201,wParam,lParam)
            bindLButtonDown?(eObj)
            return 0
        }"##
        case ("bindLButtonUp","EvMouse","Unit") => ##"            case 0x0202 /*WM_LBUTTONUP*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0202,wParam,lParam)
            bindLButtonUp?(eObj)
            return 0
        }"##
        case ("bindLButtonDblClk","EvMouse","Unit") => ##"            case 0x0203 /*WM_LBUTTONDBLCLK*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0203,wParam,lParam)
            bindLButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindRButtonDown","EvMouse","Unit") => ##"            case 0x0204 /*WM_RBUTTONDOWN*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0204,wParam,lParam)
            bindRButtonDown?(eObj)
            return 0
        }"##
        case ("bindRButtonUp","EvMouse","Unit") => ##"            case 0x0205 /*WM_RBUTTONUP*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0205,wParam,lParam)
            bindRButtonUp?(eObj)
            return 0
        }"##
        case ("bindRButtonDblClk","EvMouse","Unit") => ##"            case 0x0206 /*WM_RBUTTONDBLCLK*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0206,wParam,lParam)
            bindRButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindMButtonDown","EvMouse","Unit") => ##"            case 0x0207 /*WM_MBUTTONDOWN*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0207,wParam,lParam)
            bindMButtonDown?(eObj)
            return 0
        }"##
        case ("bindMButtonUp","EvMouse","Unit") => ##"            case 0x0208 /*WM_MBUTTONUP*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0208,wParam,lParam)
            bindMButtonUp?(eObj)
            return 0
        }"##
        case ("bindMButtonDblClk","EvMouse","Unit") => ##"            case 0x0209 /*WM_MBUTTONDBLCLK*/ =>{=>
            let eObj:EvMouse = EvMouse(0x0209,wParam,lParam)
            bindMButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindMouseWheel","EvMouseWheel","Unit") => ##"            case 0x020A /*WM_MOUSEWHEEL*/ =>{=>
            let eObj:EvMouseWheel = EvMouseWheel(0x020A,wParam,lParam)
            bindMouseWheel?(eObj)
            return 0
        }"##
        case ("bindXButtonDown","EvXMouse","Unit") => ##"            case 0x020B /*WM_XBUTTONDOWN*/ =>{=>
            let eObj:EvXMouse = EvXMouse(0x020B,wParam,lParam)
            bindXButtonDown?(eObj)
            return 0
        }"##
        case ("bindXButtonUp","EvXMouse","Unit") => ##"            case 0x020C /*WM_XBUTTONUP*/ =>{=>
            let eObj:EvXMouse = EvXMouse(0x020C,wParam,lParam)
            bindXButtonUp?(eObj)
            return 0
        }"##
        case ("bindXButtonDblClk","EvXMouse","Unit") => ##"            case 0x020D /*WM_XBUTTONDBLCLK*/ =>{=>
            let eObj:EvXMouse = EvXMouse(0x020D,wParam,lParam)
            bindXButtonDblClk?(eObj)
            return 0
        }"##
        case ("bindMouseHWheel","EvMouseWheel","Unit") => ##"            case 0x020E /*WM_MOUSEHWHEEL*/ =>{=>
            let eObj:EvMouseWheel = EvMouseWheel(0x020E,wParam,lParam)
            bindMouseHWheel?(eObj)
            return 0
        }"##
        case ("bindParentNotify","EvParentNotify","Unit") => ##"            case 0x0210 /*WM_PARENTNOTIFY*/ =>{=>
            let eObj:EvParentNotify = EvParentNotify(wParam,lParam)
            bindParentNotify?(eObj)
            return 0
        }"##
        case ("bindEnterMenuLoop","EvMenuLoop","Unit") => ##"            case 0x0211 /*WM_ENTERMENULOOP*/ =>{=>
            let eObj:EvMenuLoop = EvMenuLoop(0x0211,wParam,lParam)
            bindEnterMenuLoop?(eObj)
            return 0
        }"##
        case ("bindExitMenuLoop","EvMenuLoop","Unit") => ##"            case 0x0212 /*WM_EXITMENULOOP*/ =>{=>
            let eObj:EvMenuLoop = EvMenuLoop(0x0212,wParam,lParam)
            bindExitMenuLoop?(eObj)
            return 0
        }"##
        case ("bindNextMenu","EvNextMenu","Unit") => ##"            case 0x0213 /*WM_NEXTMENU*/ =>{=>
            let eObj:EvNextMenu = EvNextMenu(wParam,lParam)
            return if(let Some(v) <- bindNextMenu?(eObj)){ eObj.postProcess();0 }else{ 0 }
        }"##
        case ("bindSizing","EvSizing","Unit") => ##"            case 0x0214 /*WM_SIZING*/ =>{=>
            let eObj:EvSizing = EvSizing(wParam,lParam)
            return if(let Some(v) <- bindSizing?(eObj)){ eObj.postProcess();1 }else{ 0 }
        }"##
        case ("bindCaptureChanged","EvCaptureChanged","Unit") => ##"            case 0x0215 /*WM_CAPTURECHANGED*/ =>{=>
            let eObj:EvCaptureChanged = EvCaptureChanged(wParam,lParam)
            bindCaptureChanged?(eObj)
            return 0
        }"##
        case ("bindMoving","EvMoving","Unit") => ##"            case 0x0216 /*WM_MOVING*/ =>{=>
            let eObj:EvMoving = EvMoving(wParam,lParam)
            return if(let Some(v) <- bindMoving?(eObj)){ eObj.postProcess();1 }else{ 0 }
        }"##
        case ("bindPowerBroadcast","EvPowerBroadcast","Unit") => ##"            case 0x0218 /*WM_POWERBROADCAST*/ =>{=>
            let eObj:EvPowerBroadcast = EvPowerBroadcast(wParam,lParam)
            return if(let Some(v) <- bindPowerBroadcast?(eObj)){ 1 }else{ 0 }
        }"##
        case ("bindDeviceChange","EvDeviceChange","Bool") => ##"            case 0x0219 /*WM_DEVICECHANGE*/ =>{=>
            let eObj:EvDeviceChange = EvDeviceChange(wParam,lParam)
            return if(let Some(v) <- bindDeviceChange?(eObj)){ if(v){1}else{0x424D5144/*BROADCAST_QUERY_DENY*/} }else{ 0 }
        }"##
        case ("bindMDICreate","EvMDICreate","Bool") => ##"            case 0x0220 /*WM_MDICREATE*/ =>{=>
            let eObj:EvMDICreate = EvMDICreate(wParam,lParam)
            return if(let Some(v) <- bindMDICreate?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindMDIDestroy","EvMDIHwnd","Unit") => ##"            case 0x0221 /*WM_MDIDESTROY*/ =>{=>
            let eObj:EvMDIHwnd = EvMDIHwnd(0x0221,wParam,lParam)
            bindMDIDestroy?(eObj)
            return 0
        }"##
        case ("bindMDIActivate","EvMDIHwnd","Unit") => ##"            case 0x0222 /*WM_MDIACTIVATE*/ =>{=>
            let eObj:EvMDIHwnd = EvMDIHwnd(0x0222,wParam,lParam)
            bindMDIActivate?(eObj)
            return 0
        }"##
        case ("bindMDIRestore","EvMDIHwnd","Unit") => ##"            case 0x0223 /*WM_MDIRESTORE*/ =>{=>
            let eObj:EvMDIHwnd = EvMDIHwnd(0x0223,wParam,lParam)
            bindMDIRestore?(eObj)
            return 0
        }"##
        case ("bindMDINext","EvMDINext","Unit") => ##"            case 0x0224 /*WM_MDINEXT*/ =>{=>
            let eObj:EvMDINext = EvMDINext(wParam,lParam)
            bindMDINext?(eObj)
            return 0
        }"##
        case ("bindMDIMaximize","EvMDIHwnd","Unit") => ##"            case 0x0225 /*WM_MDIMAXIMIZE*/ =>{=>
            let eObj:EvMDIHwnd = EvMDIHwnd(0x0225,wParam,lParam)
            bindMDIMaximize?(eObj)
            return 0
        }"##
        case ("bindMDITile","EvMDIDistributed","Bool") => ##"            case 0x0226 /*WM_MDITILE*/ =>{=>
            let eObj:EvMDIDistributed = EvMDIDistributed(0x0226,wParam,lParam)
            return if(let Some(v) <- bindMDITile?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindMDICascade","EvMDIDistributed","Bool") => ##"            case 0x0227 /*WM_MDICASCADE*/ =>{=>
            let eObj:EvMDIDistributed = EvMDIDistributed(0x0227,wParam,lParam)
            return if(let Some(v) <- bindMDICascade?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindMDIIconArrange","EvCore","Unit") => ##"            case 0x0228 /*WM_MDIICONARRANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x0228,wParam,lParam)
            bindMDIIconArrange?(eObj)
            return 0
        }"##
        case ("bindMDIGetActive","EvCore","RgfHwnd") => ##"            case 0x0229 /*WM_MDIGETACTIVE*/ =>{=>
            let eObj:EvCore = EvCore(0x0229,wParam,lParam)
            return if(let Some(v) <- bindMDIGetActive?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v)) }else{ 0 }
        }"##
        case ("bindMDISetMenu","EvMDISetMenu","CPointer<Unit>") => ##"            case 0x0230 /*WM_MDISETMENU*/ =>{=>
            let eObj:EvMDISetMenu = EvMDISetMenu(wParam,lParam)
            return if(let Some(v) <- bindMDISetMenu?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindEnterSizeMove","EvCore","Unit") => ##"            case 0x0231 /*WM_ENTERSIZEMOVE*/ =>{=>
            let eObj:EvCore = EvCore(0x0231,wParam,lParam)
            bindEnterSizeMove?(eObj)
            return 0
        }"##
        case ("bindExitSizeMove","EvCore","Unit") => ##"            case 0x0232 /*WM_EXITSIZEMOVE*/ =>{=>
            let eObj:EvCore = EvCore(0x0232,wParam,lParam)
            bindExitSizeMove?(eObj)
            return 0
        }"##
        case ("bindDropFiles","EvDropFiles","Unit") => ##"            case 0x0233 /*WM_DROPFILES*/ =>{=>
            let eObj:EvDropFiles = EvDropFiles(wParam,lParam)
            bindDropFiles?(eObj)
            return 0
        }"##
        case ("bindMDIRefreshMenu","EvCore","CPointer<Unit>") => ##"            case 0x0234 /*WM_MDIREFRESHMENU*/ =>{=>
            let eObj:EvCore = EvCore(0x0234,wParam,lParam)
            return if(let Some(v) <- bindMDIRefreshMenu?(eObj)){ ruRedefBit<UInt64,Int64>(UInt64(v.toUIntNative())) }else{ 0 }
        }"##
        case ("bindPointerDeviceChange","EvCore","Unit") => ##"            case 0x238 /*WM_POINTERDEVICECHANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x238,wParam,lParam)
            bindPointerDeviceChange?(eObj)
            return 0
        }"##
        case ("bindPointerDeviceInRange","EvCore","Unit") => ##"            case 0x239 /*WM_POINTERDEVICEINRANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x239,wParam,lParam)
            bindPointerDeviceInRange?(eObj)
            return 0
        }"##
        case ("bindPointerDeviceOutOfRange","EvCore","Unit") => ##"            case 0x23a /*WM_POINTERDEVICEOUTOFRANGE*/ =>{=>
            let eObj:EvCore = EvCore(0x23a,wParam,lParam)
            bindPointerDeviceOutOfRange?(eObj)
            return 0
        }"##
        case ("bindTouch","EvTouch","Unit") => ##"            case 0x0240 /*WM_TOUCH*/ =>{=>
            let eObj:EvTouch = EvTouch(wParam,lParam)
            bindTouch?(eObj)
            return 0
        }"##
        case ("bindNcPointerUpdate","EvNcPointer","Unit") => ##"            case 0x0241 /*WM_NCPOINTERUPDATE*/ =>{=>
            let eObj:EvNcPointer = EvNcPointer(0x0241,wParam,lParam)
            bindNcPointerUpdate?(eObj)
            return 0
        }"##
        case ("bindNcPointerDown","EvNcPointer","Unit") => ##"            case 0x0242 /*WM_NCPOINTERDOWN*/ =>{=>
            let eObj:EvNcPointer = EvNcPointer(0x0242,wParam,lParam)
            bindNcPointerDown?(eObj)
            return 0
        }"##
        case ("bindNcPointerUp","EvNcPointer","Unit") => ##"            case 0x0243 /*WM_NCPOINTERUP*/ =>{=>
            let eObj:EvNcPointer = EvNcPointer(0x0243,wParam,lParam)
            bindNcPointerUp?(eObj)
            return 0
        }"##
        case ("bindPointerUpdate","EvPointer","Unit") => ##"            case 0x0245 /*WM_POINTERUPDATE*/ =>{=>
            let eObj:EvPointer = EvPointer(0x0245,wParam,lParam)
            bindPointerUpdate?(eObj)
            return 0
        }"##
        case ("bindPointerDown","EvPointer","Unit") => ##"            case 0x0246 /*WM_POINTERDOWN*/ =>{=>
            let eObj:EvPointer = EvPointer(0x0246,wParam,lParam)
            bindPointerDown?(eObj)
            return 0
        }"##
        case ("bindPointerUp","EvPointer","Unit") => ##"            case 0x0247 /*WM_POINTERUP*/ =>{=>
            let eObj:EvPointer = EvPointer(0x0247,wParam,lParam)
            bindPointerUp?(eObj)
            return 0
        }"##
        case ("bindPointerEnter","EvPointer","Unit") => ##"            case 0x0249 /*WM_POINTERENTER*/ =>{=>
            let eObj:EvPointer = EvPointer(0x0247,wParam,lParam)
            bindPointerEnter?(eObj)
            return 0
        }"##
        case ("bindPointerLeave","EvPointer","Unit") => ##"            case 0x024a /*WM_POINTERLEAVE*/ =>{=>
            let eObj:EvPointer = EvPointer(0x024a,wParam,lParam)
            bindPointerLeave?(eObj)
            return 0
        }"##
        case ("bindPointerActivate","EvPointerActivate","RgfEmPointerActivate") => ##"            case 0x024b /*WM_POINTERACTIVATE*/ =>{=>
            let eObj:EvPointerActivate = EvPointerActivate(wParam,lParam)
            return if(let Some(v) <- bindPointerActivate?(eObj)){ Int64(EmPointerActivate.e2Num(v)) }else{ 0 }
        }"##
        case ("bindPointerCaptureChanged","EvPointerCaptureChanged","Unit") => ##"            case 0x024c /*WM_POINTERCAPTURECHANGED*/ =>{=>
            let eObj:EvPointerCaptureChanged = EvPointerCaptureChanged(wParam,lParam)
            bindPointerCaptureChanged?(eObj)
            return 0
        }"##
        case ("bindTouchHitTesting","EvTouchHitTesting","Int64") => ##"            case 0x024d /*WM_TOUCHHITTESTING*/ =>{=>
            let eObj:EvTouchHitTesting = EvTouchHitTesting(wParam,lParam)
            return if(let Some(v) <- bindTouchHitTesting?(eObj)){ eObj.postProcess();v }else{ 0 }
        }"##
        case ("bindPointerWheel","EvPointerWheel","Unit") => ##"            case 0x024e /*WM_POINTERWHEEL*/ =>{=>
            let eObj:EvPointerWheel = EvPointerWheel(0x024e,wParam,lParam)
            bindPointerWheel?(eObj)
            return 0
        }"##
        case ("bindPointerHWheel","EvPointerWheel","Unit") => ##"            case 0x024f /*WM_POINTERHWHEEL*/ =>{=>
            let eObj:EvPointerWheel = EvPointerWheel(0x024f,wParam,lParam)
            bindPointerHWheel?(eObj)
            return 0
        }"##
        case ("bindPointerHitTest","EvCore","Unit") => ##"            case 0x0250 /*DM_POINTERHITTEST*/ =>{=>
            let eObj:EvCore = EvCore(0x0250,wParam,lParam)
            bindPointerHitTest?(eObj)
            return 0
        }"##
        case ("bindPointerRoutedTo","EvCore","Unit") => ##"            case 0x0251 /*WM_POINTERROUTEDTO*/ =>{=>
            let eObj:EvCore = EvCore(0x0251,wParam,lParam)
            bindPointerRoutedTo?(eObj)
            return 0
        }"##
        case ("bindPointerRoutedAway","EvCore","Unit") => ##"            case 0x0252 /*WM_POINTERROUTEDAWAY*/ =>{=>
            let eObj:EvCore = EvCore(0x0252,wParam,lParam)
            bindPointerRoutedAway?(eObj)
            return 0
        }"##
        case ("bindPointerRoutedReleased","EvCore","Unit") => ##"            case 0x0253 /*WM_POINTERROUTEDRELEASED*/ =>{=>
            let eObj:EvCore = EvCore(0x0253,wParam,lParam)
            bindPointerRoutedReleased?(eObj)
            return 0
        }"##
        case ("bindImeSetContext","EvImeSetContext","Int64") => ##"            case 0x0281 /*WM_IME_SETCONTEXT*/ =>{=>
            let eObj:EvImeSetContext = EvImeSetContext(wParam,lParam)
            return if(let Some(v) <- bindImeSetContext?(eObj)){ v }else{ 0 }
        }"##
        case ("bindImeNotify","EvCore","Int64") => ##"            case 0x0282 /*WM_IME_NOTIFY*/ =>{=>
            let eObj:EvCore = EvCore(0x0282,wParam,lParam)
            return if(let Some(v) <- bindImeNotify?(eObj)){ v }else{ 0 }
        }"##
        case ("bindImeControl","EvCore","Int64") => ##"            case 0x0283 /*WM_IME_CONTROL*/ =>{=>
            let eObj:EvCore = EvCore(0x0283,wParam,lParam)
            return if(let Some(v) <- bindImeControl?(eObj)){ v }else{ 0 }
        }"##
        case ("bindImeCompositionFull","EvCore","Unit") => ##"            case 0x0284 /*WM_IME_COMPOSITIONFULL*/ =>{=>
            let eObj:EvCore = EvCore(0x0284,wParam,lParam)
            bindImeCompositionFull?(eObj)
            return 0
        }"##
        case ("bindImeSelect","EvImeSelect","Unit") => ##"            case 0x0285 /*WM_IME_SELECT*/ =>{=>
            let eObj:EvImeSelect = EvImeSelect(wParam,lParam)
            bindImeSelect?(eObj)
            return 0
        }"##
        case ("bindImeChar","EvChar","Unit") => ##"            case 0x0286 /*WM_IME_CHAR*/ =>{=>
            let eObj:EvChar = EvChar(0x0286,wParam,lParam)
            bindImeChar?(eObj)
            return 0
        }"##
        case ("bindImeRequest","EvCore","Int64") => ##"            case 0x0288 /*WM_IME_REQUEST*/ =>{=>
            let eObj:EvCore = EvCore(0x0288,wParam,lParam)
            return if(let Some(v) <- bindImeRequest?(eObj)){ v }else{ 0 }
        }"##
        case ("bindImeKeyDown","EvKey","Unit") => ##"            case 0x0290 /*WM_IME_KEYDOWN*/ =>{=>
            let eObj:EvKey = EvKey(0x0290,wParam,lParam)
            bindImeKeyDown?(eObj)
            return 0
        }"##
        case ("bindImeKeyUp","EvKey","Unit") => ##"            case 0x0291 /*WM_IME_KEYUP*/ =>{=>
            let eObj:EvKey = EvKey(0x0291,wParam,lParam)
            bindImeKeyUp?(eObj)
            return 0
        }"##
        case ("bindMouseHover","EvMouse","Unit") => ##"            case 0x02A1 /*WM_MOUSEHOVER*/ =>{=>
            let eObj:EvMouse = EvMouse(0x02A1,wParam,lParam)
            bindMouseHover?(eObj)
            return 0
        }"##
        case ("bindMouseLeave","EvCore","Unit") => ##"            case 0x02A3 /*WM_MOUSELEAVE*/ =>{=>
            let eObj:EvCore = EvCore(0x02A3,wParam,lParam)
            bindMouseLeave?(eObj)
            return 0
        }"##
        case ("bindNcMouseHover","EvNcMouseHit","Unit") => ##"            case 0x02A0 /*WM_NCMOUSELEAVE*/ =>{=>
            let eObj:EvNcMouseHit = EvNcMouseHit(wParam,lParam)
            bindNcMouseHover?(eObj)
            return 0
        }"##
        case ("bindNcMouseLeave","EvCore","Unit") => ##"            case 0x02A2 /*WM_MOUSELEAVE*/ =>{=>
            let eObj:EvCore = EvCore(0x02A2,wParam,lParam)
            bindNcMouseLeave?(eObj)
            return 0
        }"##
        case ("bindWtsSessionChange","EvWtsSessionChange","Unit") => ##"            case 0x02B1 /*WM_WTSSESSION_CHANGE*/ =>{=>
            let eObj:EvWtsSessionChange = EvWtsSessionChange(wParam,lParam)
            bindWtsSessionChange?(eObj)
            return 0
        }"##
        case ("bindDpiChanged","EvDpiChanged","Unit") => ##"            case 0x02e0 /*WM_DPICHANGED*/ =>{=>
            let eObj:EvDpiChanged = EvDpiChanged(wParam,lParam)
            bindDpiChanged?(eObj)
            return 0
        }"##
        case ("bindDpiChangedBeforeParent","EvCore","Unit") => ##"            case 0x02e2 /*WM_DPICHANGED_BEFOREPARENT*/ =>{=>
            let eObj:EvCore = EvCore(0x02e2,wParam,lParam)
            bindDpiChangedBeforeParent?(eObj)
            return 0
        }"##
        case ("bindDpiChangedAfterParent","EvCore","Unit") => ##"            case 0x02e3 /*WM_DPICHANGED_AFTERPARENT*/ =>{=>
            let eObj:EvCore = EvCore(0x02e3,wParam,lParam)
            bindDpiChangedAfterParent?(eObj)
            return 0
        }"##
        case ("bindGetDpiScaledSize","EvGetDpiScaledSize","Bool") => ##"            case 0x02e4 /*WM_GETDPISCALEDSIZE*/ =>{=>
            let eObj:EvGetDpiScaledSize = EvGetDpiScaledSize(wParam,lParam)
            return if(let Some(v) <- bindGetDpiScaledSize?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindCut","EvCore","Unit") => ##"            case 0x0300 /*WM_CUT*/ =>{=>
            let eObj:EvCore = EvCore(0x0300,wParam,lParam)
            bindCut?(eObj)
            return 0
        }"##
        case ("bindCopy","EvCore","Unit") => ##"            case 0x0301 /*WM_COPY*/ =>{=>
            let eObj:EvCore = EvCore(0x0300,wParam,lParam)
            bindCopy?(eObj)
            return 0
        }"##
        case ("bindPaste","EvCore","Unit") => ##"            case 0x0302 /*WM_PASTE*/ =>{=>
            let eObj:EvCore = EvCore(0x0302,wParam,lParam)
            bindPaste?(eObj)
            return 0
        }"##
        case ("bindClear","EvCore","Unit") => ##"            case 0x0303 /*WM_CLEAR*/ =>{=>
            let eObj:EvCore = EvCore(0x0303,wParam,lParam)
            bindClear?(eObj)
            return 0
        }"##
        case ("bindUnDo","EvCore","Bool") => ##"            case 0x0304 /*WM_UNDO*/ =>{=>
            let eObj:EvCore = EvCore(0x0304,wParam,lParam)
            return if(let Some(v) <- bindUnDo?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindRenderFormat","EvRenderFormat","Unit") => ##"            case 0x0305 /*WM_RENDERFORMAT*/ =>{=>
            let eObj:EvRenderFormat = EvRenderFormat(wParam,lParam)
            bindRenderFormat?(eObj)
            return 0
        }"##
        case ("bindRenderAllFormats","EvCore","Unit") => ##"            case 0x0306 /*WM_RENDERALLFORMATS*/ =>{=>
            let eObj:EvCore = EvCore(0x0306,wParam,lParam)
            bindRenderAllFormats?(eObj)
            return 0
        }"##
        case ("bindDestroyClipboard","EvCore","Unit") => ##"            case 0x0307 /*WM_DESTROYCLIPBOARD*/ =>{=>
            let eObj:EvCore = EvCore(0x0307,wParam,lParam)
            bindDestroyClipboard?(eObj)
            return 0
        }"##
        case ("bindDrawClipboard","EvCore","Unit") => ##"            case 0x0308 /*WM_DRAWCLIPBOARD*/ =>{=>
            let eObj:EvCore = EvCore(0x0308,wParam,lParam)
            bindDrawClipboard?(eObj)
            return 0
        }"##
        case ("bindPaintClipboard","EvPaintClipboard","Unit") => ##"            case 0x0309 /*WM_PAINTCLIPBOARD*/ =>{=>
            let eObj:EvPaintClipboard = EvPaintClipboard(wParam,lParam)
            bindPaintClipboard?(eObj)
            return 0
        }"##
        case ("bindVScrollClipboard","EvScrollClipboard","Unit") => ##"            case 0x030A /*WM_VSCROLLCLIPBOARD*/ =>{=>
            let eObj:EvScrollClipboard = EvScrollClipboard(0x030A,wParam,lParam)
            bindVScrollClipboard?(eObj)
            return 0
        }"##
        case ("bindHScrollClipboard","EvScrollClipboard","Unit") => ##"            case 0x030E /*WM_HSCROLLCLIPBOARD*/ =>{=>
            let eObj:EvScrollClipboard = EvScrollClipboard(0x030E,wParam,lParam)
            bindHScrollClipboard?(eObj)
            return 0
        }"##
        case ("bindSizeClipboard","EvSizeClipboard","Unit") => ##"            case 0x030B /*WM_SIZECLIPBOARD*/ =>{=>
            let eObj:EvSizeClipboard = EvSizeClipboard(wParam,lParam)
            bindSizeClipboard?(eObj)
            return 0
        }"##
        case ("bindAskCbFormatName","EvAskCbFormatName","Unit") => ##"            case 0x030C /*WM_ASKCBFORMATNAME*/ =>{=>
            let eObj:EvAskCbFormatName = EvAskCbFormatName(wParam,lParam)
            bindAskCbFormatName?(eObj)
            return 0
        }"##
        case ("bindChangeCbChain","EvChangeCbChain","Unit") => ##"            case 0x030D /*WM_CHANGECBCHAIN*/ =>{=>
            let eObj:EvChangeCbChain = EvChangeCbChain(wParam,lParam)
            bindChangeCbChain?(eObj)
            return 0
        }"##
        case ("bindQueryNewPalette","EvCore","Bool") => ##"            case 0x030F /*WM_QUERYNEWPALETTE*/ =>{=>
            let eObj:EvCore = EvCore(0x030F,wParam,lParam)
            return if(let Some(v) <- bindQueryNewPalette?(eObj)){ if(v){1}else{0} }else{ 0 }
        }"##
        case ("bindPalletteIsChanging","EvPallette","Unit") => ##"            case 0x0310 /*WM_PALETTEISCHANGING*/ =>{=>
            let eObj:EvPallette = EvPallette(0x0310,wParam,lParam)
            bindPalletteIsChanging?(eObj)
            return 0
        }"##
        case ("bindPalletteChanged","EvPallette","Unit") => ##"            case 0x0311 /*WM_PALETTECHANGED*/ =>{=>
            let eObj:EvPallette = EvPallette(0x0311,wParam,lParam)
            bindPalletteChanged?(eObj)
            return 0
        }"##
        case ("bindHotKey","EvHotKey","Unit") => ##"            case 0x0312 /*WM_HOTKEY*/ =>{=>
            let eObj:EvHotKey = EvHotKey(wParam,lParam)
            bindHotKey?(eObj)
            return 0
        }"##
        case ("bindPrint","EvPrint","Unit") => ##"            case 0x0317 /*WM_PRINT*/ =>{=>
            let eObj:EvPrint = EvPrint(0x0317,wParam,lParam)
            bindPrint?(eObj)
            return 0
        }"##
        case ("bindPrintClient","EvPrint","Unit") => ##"            case 0x0318 /*WM_PRINTCLIENT*/ =>{=>
            let eObj:EvPrint = EvPrint(0x0318,wParam,lParam)
            bindPrintClient?(eObj)
            return 0
        }"##
        case ("bindAppCommand","EvAppCommand","Unit") => ##"            case 0x0319 /*WM_APPCOMMAND*/ =>{=>
            let eObj:EvAppCommand = EvAppCommand(wParam,lParam)
            return if(let Some(v) <- bindAppCommand?(eObj)){ 1 }else{ 0 }
        }"##
        case ("bindThemeChanged","EvCore","Unit") => ##"            case 0x031A /*WM_THEMECHANGED*/ =>{=>
            let eObj:EvCore = EvCore(0x031A,wParam,lParam)
            bindThemeChanged?(eObj)
            return 0
        }"##
        case ("bindClipboardUpdate","EvCore","Unit") => ##"            case 0x031d /*WM_CLIPBOARDUPDATE*/ =>{=>
            let eObj:EvCore = EvCore(0x031d,wParam,lParam)
            bindClipboardUpdate?(eObj)
            return 0
        }"##
        case ("bindDwmCompositionChanged","EvCore","Unit") => ##"            case 0x031e /*WM_DWMCOMPOSITIONCHANGED*/ =>{=>
            let eObj:EvCore = EvCore(0x031e,wParam,lParam)
            bindDwmCompositionChanged?(eObj)
            return 0
        }"##
        case ("bindDwmNcRenderingChanged","EvDwmNcRenderingChanged","Unit") => ##"            case 0x031f /*WM_DWMNCRENDERINGCHANGED*/ =>{=>
            let eObj:EvDwmNcRenderingChanged = EvDwmNcRenderingChanged(wParam,lParam)
            bindDwmNcRenderingChanged?(eObj)
            return 0
        }"##
        case ("bindDwmColorizationColorChanged","EvDwmColorizationColorChanged","Unit") => ##"            case 0x0320 /*WM_DWMCOLORIZATIONCOLORCHANGED*/ =>{=>
            let eObj:EvDwmColorizationColorChanged = EvDwmColorizationColorChanged(wParam,lParam)
            bindDwmColorizationColorChanged?(eObj)
            return 0
        }"##
        case ("bindDwmWindowMaximizedChange","EvDwmWindowMaximizedChange","Unit") => ##"            case 0x0321 /*WM_DWMWINDOWMAXIMIZEDCHANGE*/ =>{=>
            let eObj:EvDwmWindowMaximizedChange = EvDwmWindowMaximizedChange(wParam,lParam)
            bindDwmWindowMaximizedChange?(eObj)
            return 0
        }"##
        case ("bindDwmSendIconicThumbnail","EvDwmSendIconicThumbnail","Unit") => ##"            case 0x0323 /*WM_DWMSENDICONICTHUMBNAIL*/ =>{=>
            let eObj:EvDwmSendIconicThumbnail = EvDwmSendIconicThumbnail(wParam,lParam)
            bindDwmSendIconicThumbnail?(eObj)
            return 0
        }"##
        case ("bindDwmSendIconicLivePreviewBitmap","EvCore","Unit") => ##"            case 0x0326 /*WM_DWMSENDICONICLIVEPREVIEWBITMAP*/ =>{=>
            let eObj:EvCore = EvCore(0x0326,wParam,lParam)
            bindDwmSendIconicLivePreviewBitmap?(eObj)
            return 0
        }"##
        case ("bindGetTitleBarInfoEx","EvGetTitleBarInfoEx","Unit") => ##"            case 0x033f /*WM_GETTITLEBARINFOEX*/ =>{=>
            let eObj:EvGetTitleBarInfoEx = EvGetTitleBarInfoEx(wParam,lParam)
            bindGetTitleBarInfoEx?(eObj)
            return 0
        }"##
        case _ => ""
    }
}