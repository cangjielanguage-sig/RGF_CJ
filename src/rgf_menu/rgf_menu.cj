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
import rgf.rgf_icon.*
import rgf.win_def.*

/**
*  @brief 基础菜单
*/
public open class Menu <: IObjLink {
    internal var hMenu:HMENU
    internal init (){
        hMenu = HMENU()
    }
    /**
    *  @brief 从菜单句柄创建菜单实例
    *  @param menu 菜单句柄
    */
    public init(menu:HMENU){
        hMenu = menu
    }

    /**
    *  @brief 检查菜单项
    *  @param itemId 菜单标识 或 偏移量
    *  @param enable 是否可用
    *  @param useId 决定 itemId 参数是 菜单ID 还是 偏移量
    *  @return 是否设置成功
    */
    public func enableItem(itemId:UInt32,enable:MenuEnable,useId!:Bool = true):Bool{
        if(hMenu.isNotNull()){
            return wEnableMenuItem(
                hMenu,itemId,
                match(enable){
                    case MenuEnable.Enabled => 0x00000000/*MF_ENABLED*/
                    case MenuEnable.Grayed => 0x00000001/*MF_GRAYED*/
                    case MenuEnable.Disabled => 0x00000002/*MF_DISABLED*/
                } | 
                if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/}
            )
        }
        return false
    }
    /**
    *  @brief 该函数取得被指定菜单激活的下拉式菜单或子菜单的句柄
    *  @param pos 激活下拉式菜单或子菜单的菜单项相对于零的位置
    *  @return 成功返回菜单操作类
    */
    public func getSub(pos:Int32):Option<Menu>{
        if(hMenu.isNotNull()){
            return Menu(wGetSubMenu(hMenu,pos))
        }
        return Option.None
    }
    /**
    *  @brief 检索位于菜单中指定位置的菜单项的菜单项标识符
    *  @param pos 要检索其标识符的菜单项的从零开始的相对位置
    *  @return 成功且指定项存在标识符时，返回标识符
    */
    public func getItemId(pos:Int32):Option<UInt32> {
        if(hMenu.isNotNull()){
            let tmp:UInt32 = wGetMenuItemID(hMenu,pos)
            if(tmp == UInt32.Max){
                return Option.None
            }else{
                return tmp
            }
        }
        return Option.None
    }
    /**
    *  @brief 获取菜单项数量
    *  @return 菜单项数量
    */
    public func getItemCount():Int32{
        if(hMenu.isNotNull()){
            return wGetMenuItemCount(hMenu)
        }
        return 0
    }
    /**
    *  @brief 添加 文本 菜单项
    *  @param itemId 菜单标识
    *  @param enable 是否可用
    *  @param checked 是否选中
    *  @param barBreak 是否新行新列
    *  @param ownerDraw 绘制托管
    *  @return 成功且指定项存在标识符时，返回标识符
    */
    public func append(content:String,itemId:UInt32,enable!:MenuEnable=MenuEnable.Enabled,checked!:Bool=false,barBreak!:MenuBreak = MenuBreak.None,ownerDraw!:Bool = false){
        ruStrToCStr(content){str=>
            wAppendMenuW(hMenu,
                if(ownerDraw){0x00000100/*MF_OWNERDRAW*/}else{0x00000000 /*MF_STRING*/}|
                match(enable){
                    case MenuEnable.Enabled => 0x00000000/*MF_ENABLED*/
                    case MenuEnable.Grayed => 0x00000001/*MF_GRAYED*/
                    case MenuEnable.Disabled => 0x00000002/*MF_DISABLED*/
                } | 
                if(checked){0x00000008/*MF_CHECKED*/}else{0x00000000/*MF_UNCHECKED*/} |
                match(barBreak){
                    case MenuBreak.None => 0
                    case MenuBreak.Break => 0x00000040/*MF_MENUBREAK*/
                    case MenuBreak.BarBreak => 0x00000020/*MF_MENUBARBREAK*/
                },
                UInt64(itemId),
                str
            )
        }
        
    }
    /**
    *  @brief 添加 文本 子菜单项
    *  @param menu 子菜单
    *  @param enable 是否可用
    *  @param checked 是否选中
    *  @param barBreak 是否置于新行或新列
    *  @param ownerDraw 绘制托管
    *  @return 成功且指定项存在标识符时，返回标识符
    */
    public func append(content:String,menu:Menu,enable!:MenuEnable=MenuEnable.Enabled,checked!:Bool=false,barBreak!:MenuBreak = MenuBreak.None,ownerDraw!:Bool = false){
        ruStrToCStr(content){str=>
            wAppendMenuW(hMenu,
                if(ownerDraw){0x00000100/*MF_OWNERDRAW*/}else{0x00000000 /*MF_STRING*/}|
                0x00000010 /*MF_POPUP*/ |
                match(enable){
                    case MenuEnable.Enabled => 0x00000000/*MF_ENABLED*/
                    case MenuEnable.Grayed => 0x00000001/*MF_GRAYED*/
                    case MenuEnable.Disabled => 0x00000002/*MF_DISABLED*/
                } | 
                if(checked){0x00000008/*MF_CHECKED*/}else{0x00000000/*MF_UNCHECKED*/} |
                match(barBreak){
                    case MenuBreak.None => 0
                    case MenuBreak.Break => 0x00000040/*MF_MENUBREAK*/
                    case MenuBreak.BarBreak => 0x00000020/*MF_MENUBARBREAK*/
                },
                UInt64(menu.hMenu.toUIntNative()),
                str
            )
        }
        
    }
    // TODO 此处 append 还需要增加 BITMAP 形式的，不过目前缺少一些必要条件，暂不增加

    /**
    *  @brief 移除指定项
    *  @param itemId 菜单标识 或 偏移量
    *  @param useId 决定 itemId 参数是 菜单ID 还是 偏移量
    *  @return 是否成功
    *  @attention 本函数不会释放菜单内存，从而允许菜单被反复使用
    */
    public func remove(itemId:UInt32,useId!:Bool = true):Bool{
        if(hMenu.isNotNull()){
            return wRemoveMenu(
                hMenu,itemId,
                if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/}
            )
        }
        return false
    }
    /**
    *  @brief 删除指定项
    *  @param itemId 菜单标识 或 偏移量
    *  @param useId 决定 itemId 参数是 菜单ID 还是 偏移量
    *  @return 是否成功
    */
    public func delete(itemId:UInt32,useId!:Bool = true):Bool{
        if(hMenu.isNotNull()){
            return wDeleteMenu(
                hMenu,itemId,
                if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/}
            )
        }
        return false
    }
    /**
    *  @brief 弹出菜单
    *  @param x             水平位置
    *  @param y             垂直位置
    *  @param hWnd          窗口句柄
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        x:INT,y:INT,hWnd:HWND,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        if(hMenu.isNotNull()){
            return wTrackPopupMenu(hMenu,
                match(horizontal){
                    case MenuAlignH.Left => 0x0000/*TPM_LEFTALIGN*/
                    case MenuAlignH.Right => 0x0008/*TPM_RIGHTALIGN*/
                    case MenuAlignH.Center => 0x0004/*TPM_CENTERALIGN*/
                } | 
                match(vertical){
                    case MenuAlignV.Top => 0x0000/*TPM_TOPALIGN*/
                    case MenuAlignV.Bottom => 0x0020/*TPM_BOTTOMALIGN*/
                    case MenuAlignV.Center => 0x0010/*TPM_VCENTERALIGN*/
                } | 
                match(anmH){
                    case MenuAnimationH.None => 0
                    case MenuAnimationH.LeftToRight => 0x0400/*TPM_HORPOSANIMATION*/
                    case MenuAnimationH.RightToLeft => 0x0800/*TPM_HORNEGANIMATION*/
                } | 
                match(anmV){
                    case MenuAnimationV.None => 0
                    case MenuAnimationV.TopToBottom => 0x1000/*TPM_VERPOSANIMATION*/
                    case MenuAnimationV.BottomToTop => 0x2000/*TPM_VERNEGANIMATION*/
                } | 
                match(notify){
                    case MenuNotify.None => 0
                    case MenuNotify.NoNotify => 0x0080/*TPM_NONOTIFY*/
                    case MenuNotify.ReturnCmd => 0x0100/*TPM_RETURNCMD*/
                } | 
                if(rButton){0x0002/*TPM_RIGHTBUTTON*/}else{0x0000/*TPM_LEFTBUTTON*/}
            ,x,y,0,hWnd,RECT())
        }
        return false
            
    }
    /**
    *  @brief 弹出菜单
    *  @param x             水平位置
    *  @param y             垂直位置
    *  @param hWnd          Rgf窗口句柄
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        x:INT,y:INT,hWnd:RgfHwnd,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        return trackPopup(x,y,ruToHwnd(hWnd),horizontal:horizontal,vertical:vertical,anmH:anmH,anmV:anmV,notify:notify,rButton:rButton)
    }
    /**
    *  @brief 弹出菜单
    *  @param x             水平位置
    *  @param y             垂直位置
    *  @param hWnd          窗口类
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        x:INT,y:INT,win:WinCore,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        return trackPopup(x,y,ruToHwnd(win.hWnd),horizontal:horizontal,vertical:vertical,anmH:anmH,anmV:anmV,notify:notify,rButton:rButton)
    }
    /**
    *  @brief 弹出菜单
    *  @param pos           屏幕坐标系位置
    *  @param hWnd          窗口句柄
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        pos:Point,hWnd:HWND,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        return trackPopup(pos.x,pos.y,hWnd,horizontal:horizontal,vertical:vertical,anmH:anmH,anmV:anmV,notify:notify,rButton:rButton)
    }
    /**
    *  @brief 弹出菜单
    *  @param pos           屏幕坐标系位置
    *  @param hWnd          Rgf窗口句柄
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        pos:Point,hWnd:RgfHwnd,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        return trackPopup(pos.x,pos.y,ruToHwnd(hWnd),horizontal:horizontal,vertical:vertical,anmH:anmH,anmV:anmV,notify:notify,rButton:rButton)
    }
    /**
    *  @brief 弹出菜单
    *  @param pos           屏幕坐标系位置
    *  @param hWnd          窗口类
    *  @param horizontal    菜单水平定位点
    *  @param vertical      菜单垂直定位点
    *  @param anmH          菜单水平动画
    *  @param anmV          菜单垂直动画
    *  @param notify        消息通知
    *  @param rButton       右键触发
    *  @return 是否成功
    */
    public func trackPopup(
        pos:Point,win:WinCore,
        horizontal!:MenuAlignH=MenuAlignH.Left,vertical!:MenuAlignV=MenuAlignV.Top,
        anmH!:MenuAnimationH=MenuAnimationH.None,anmV!:MenuAnimationV=MenuAnimationV.None,
        notify!:MenuNotify = MenuNotify.None,rButton!:Bool= false
    ){
        return trackPopup(pos.x,pos.y,ruToHwnd(win.hWnd),horizontal:horizontal,vertical:vertical,anmH:anmH,anmV:anmV,notify:notify,rButton:rButton)
    }
    // TODO TrackPopupMenuEx 暂不扩展
    /**
    *  @brief 获取 菜单 信息
    *  @return 成功返回菜单信息
    */
    public func getInfo():Option<MenuInfo>{
        let retv:Box<Option<MenuInfo>> = Box(Option.None)
        ruSafeCStruct<MENUINFO,Unit>(1){ptr=>
            if(wGetMenuInfo(hMenu,ptr)){
                retv.value = MenuInfo.toClass(unsafe{ ptr.read() })
            }
        }
        return retv.value
    }
    /**
    *  @brief 设置 菜单 信息
    *  @param info 菜单信息
    *  @return 是否成功
    */
    public func setInfo(info:MenuInfo):Bool{
        return ruSafeCStruct<MENUINFO,Bool>(1){ptr=>
            unsafe{ ptr.write(info.toStruct()) }
            wSetMenuInfo(hMenu,ptr)
        }
    }
    /**
    *  @brief 结束调用线程的活动菜单
    *  @return 是否成功
    */
    public func end():Bool{
        return wEndMenu()
    }
    /**
    *  @brief 插入 菜单项
    *  @param itemId 菜单ID 或 偏移量
    *  @param lpmi 信息
    *  @param useId 使用 ID 还是 偏移量
    *  @return 是否成功
    */
    public func insertItem(itemId:UInt32,lpmi:MenuItemInfo,useId!:Bool = true):Bool{
        return ruSafeCStruct<MENUITEMINFOW,Bool>(1){ptr=>
            unsafe{ ptr.write(lpmi.toStruct()) }
            let retv = wInsertMenuWItemW(hMenu,itemId,if(useId){0/*使用标识*/}else{1/*使用偏移量*/},ptr)
            lpmi.postProcess(unsafe{ptr.read()}) // 释放缓存指针
            return retv
        }
    }
    /**
    *  @brief 获取 菜单项信息
    *  @param itemId 菜单ID 或 偏移量
    *  @param useId 使用 ID 还是 偏移量
    *  @return 成功返回菜单项信息
    */
    public func getItemInfo(itemId:UInt32,useId!:Bool = true):Option<MenuItemInfo>{
        let retv:Box<Option<MenuItemInfo>> = Box(Option.None)
        ruSafeCStruct<MENUITEMINFOW,Unit>(1){ptr=>
            if(wGetMenuItemInfoW(hMenu,itemId,if(useId){0/*使用标识*/}else{1/*使用偏移量*/},ptr)){
                retv.value = MenuItemInfo.toClass(unsafe{ ptr.read() })
            }
        }
        return retv.value
    }
    /**
    *  @brief 设置 菜单项信息
    *  @param itemId 菜单ID 或 偏移量
    *  @param lpmi 信息
    *  @param useId 使用 ID 还是 偏移量
    *  @return 是否成功
    */
    public func setItemInfo(itemId:UInt32,lpmi:MenuItemInfo,useId!:Bool = true):Bool{
        return ruSafeCStruct<MENUITEMINFOW,Bool>(1){ptr=>
            unsafe{ ptr.write(lpmi.toStruct()) }
            let retv = wSetMenuItemInfoW(hMenu,itemId,if(useId){0/*使用标识*/}else{1/*使用偏移量*/},ptr)
            lpmi.postProcess(unsafe{ptr.read()}) // 释放缓存指针
            return retv
        }
    }
    /**
    *  @brief 搜索默认项
    *  @param goIntoPopups 是否进入子菜单
    *  @param useDisabled 是否忽视禁用和灰度
    *  @param useId 返回 ID 还是 偏移量
    *  @return 返回 菜单ID 或 偏移量
    */
    public func getDefaultItem(goIntoPopups!:Bool = false,useDisabled!:Bool = false,useId!:Bool = true):UInt32{
        return wGetMenuDefaultItem(
            hMenu,if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/},
            if(goIntoPopups){0x0002/*GMDI_GOINTOPOPUPS*/}else{0} |
            if(useDisabled){0x0001/*GMDI_USEDISABLED*/}else{0}
        )
    }
    /**
    *  @brief 设置默认项
    *  @param itemId 菜单ID 或 偏移量
    *  @param useId 使用 ID 还是 偏移量
    *  @return 是否成功
    */
    public func setDefaultItem(itemId:UInt32,useId!:Bool = true):Bool{
        return wSetMenuDefaultItem(
            hMenu,itemId,
            if(useId){0/*使用标识*/}else{1/*使用偏移量*/}
        )
    }
    /**
    *  @brief 获取菜单项矩形
    *  @param hWnd 窗口句柄
    *  @param itemPos 菜单项偏移量
    *  @return 返回矩形
    */
    public func getItemRect(hWnd:Option<HWND>,itemPos:UInt32):Option<Rect>{
        let retv:Box<Option<Rect>> = Box(Option.None)
        ruSafeCStruct<RECT,Unit>(1){ptr=>
            if(wGetMenuItemRect(
                if(hWnd.isNone()){HWND()}else{hWnd.getOrThrow()},
                hMenu,itemPos,ptr)
            ){
                retv.value = Rect.toClass(unsafe{ ptr.read() })
            }
        }
        return retv.value
    }
    /**
    *  @brief 获取菜单项矩形
    *  @param hWnd Rgf窗口句柄
    *  @param itemPos 菜单项偏移量
    *  @return 返回矩形
    */
    public func getItemRect(hWnd:Option<RgfHwnd>,itemPos:UInt32):Option<Rect>{
        let retv:Box<Option<Rect>> = Box(Option.None)
        ruSafeCStruct<RECT,Unit>(1){ptr=>
            if(wGetMenuItemRect(
                if(hWnd.isNone()){HWND()}else{ruToHwnd(hWnd.getOrThrow())},
                hMenu,itemPos,ptr)
            ){
                retv.value = Rect.toClass(unsafe{ ptr.read() })
            }
        }
        return retv.value
    }
    /**
    *  @brief 获取菜单项矩形
    *  @param win 窗口类
    *  @param itemPos 菜单项偏移量
    *  @return 返回矩形
    */
    public func getItemRect(win:Option<WinCore>,itemPos:UInt32):Option<Rect>{
        let retv:Box<Option<Rect>> = Box(Option.None)
        ruSafeCStruct<RECT,Unit>(1){ptr=>
            if(wGetMenuItemRect(
                if(win.isNone()){HWND()}else{ruToHwnd(win.getOrThrow().hWnd)},
                hMenu,itemPos,ptr)
            ){
                retv.value = Rect.toClass(unsafe{ ptr.read() })
            }
        }
        return retv.value
    }
    /**
    *  @brief 获取点位菜单项
    *  @param hWnd 窗口句柄
    *  @param screenPos 点坐标
    *  @return 返回偏移量位置
    */
    public func itemFromPoint(hWnd:Option<HWND>,screenPos:Point):Option<Int32>{
        let retv = wMenuItemFromPoint(
            if(hWnd.isNone()){HWND()}else{hWnd.getOrThrow()},
            hMenu,screenPos.toStruct()
        )
        if(retv == -1){
            return Option<Int32>.None
        }else{
            return retv
        }
    }
    /**
    *  @brief 获取点位菜单项
    *  @param hWnd Rgf窗口句柄
    *  @param screenPos 点坐标
    *  @return 返回偏移量位置
    */
    public func itemFromPoint(hWnd:Option<RgfHwnd>,screenPos:Point):Option<Int32>{
        let retv = wMenuItemFromPoint(
            if(hWnd.isNone()){HWND()}else{ruToHwnd(hWnd.getOrThrow())},
            hMenu,screenPos.toStruct()
        )
        if(retv == -1){
            return Option<Int32>.None
        }else{
            return retv
        }
    }
    /**
    *  @brief 获取点位菜单项
    *  @param win 窗口类
    *  @param screenPos 点坐标
    *  @return 返回偏移量位置
    */
    public func itemFromPoint(win:Option<WinCore>,screenPos:Point):Option<Int32>{
        let retv = wMenuItemFromPoint(
            if(win.isNone()){HWND()}else{ruToHwnd(win.getOrThrow().hWnd)},
            hMenu,screenPos.toStruct()
        )
        if(retv == -1){
            return Option<Int32>.None
        }else{
            return retv
        }
    }

    /**
    *  @brief 设置菜单项未选择和选择状态下的图像
    *  @param itemId 菜单ID 或 偏移量
    *  @param unchecked 未选中位图
    *  @param checked 选中位图
    *  @param useId 使用 ID 还是 偏移量
    *  @return 返回偏移量位置
    */
    public func setItemBitmaps(itemId:UInt32,unchecked:Icon,checked:Icon,useId!:Bool = true){
        let tmpUnchecked = unchecked.get(0).getOrThrow()
        let tmpChecked = checked.get(0).getOrThrow()
        if(let Some(uck) <- (tmpUnchecked as HANDLE) && let Some(ck) <- (tmpChecked as HANDLE)){
            return wSetMenuItemBitmaps(
                hMenu,
                itemId,
                if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/},
                HBITMAP(uck),HBITMAP(ck)
            )
        }
        return false
    }

    public func isValid():Bool{
        return hMenu.isNotNull()
    }
    public func release():Bool{
        if(hMenu.isNotNull()){
            if(wDestroyMenu(hMenu)){
                hMenu = HMENU()
            }else{
                throw WinException(wGetLastError())
            }
        }
        return true
    }
    public func get(vType:Int32):Option<Any>{
        return hMenu
    }
    public func set(vAny:Any,vType:Int32):Bool{
        if(let Some(menu) <- (vAny as HMENU)){
            hMenu = menu
            return true
        }
        return false
    }
    /**
    *  @brief 获取菜单句柄
    *  @return 菜单句柄
    *  @attention 不推荐直接访问句柄，可能导致意料之外的问题
    */
    public prop menu:RgfMenu{
        get() { 
            return hMenu.toUIntNative()
        }
    }
}

/** @brief 窗口菜单栏 */
public open class WinMenu <: Menu {
    internal var hWnd:HWND = HWND()

    /**
    *  @brief 创建窗口菜单
    *  @param hwnd Rgf窗口句柄
    *  @return 是否成功创建
    */
    public func create(hwnd:RgfHwnd):Bool{
        if(this.isValid()){ return true }
        hWnd = ruToHwnd(hwnd)
        if(wIsWindow(hWnd)){
            let parent = wGetParent(hWnd)
            if(parent.isNull() || parent.toUIntNative() == wGetDesktopWindow().toUIntNative()){
                var menu = wGetMenu(hWnd)
                if(menu.isNull()){ menu = wCreateMenu() }
                if(wSetMenu(hWnd,menu)){
                    this.set(menu,0)
                    return true
                }else{
                    throw WinException(wGetLastError())
                }
            }
        }
        return false
    }
    /**
    *  @brief 创建窗口菜单
    *  @param hwnd 窗口句柄
    *  @return 是否成功创建
    */
    public func create(hwnd:HWND):Bool{
        if(this.isValid()){ return true }
        hWnd = hwnd
        if(wIsWindow(hWnd)){
            let parent = wGetParent(hWnd)
            if(parent.isNull() || parent.toUIntNative() == wGetDesktopWindow().toUIntNative()){
                var menu = wGetMenu(hWnd)
                if(menu.isNull()){ menu = wCreateMenu() }
                if(wSetMenu(hWnd,menu)){
                    this.set(menu,0)
                    return true
                }else{
                    throw WinException(wGetLastError())
                }
            }
        }
        return false
    }
    /**
    *  @brief 创建窗口菜单
    *  @param win 窗口类
    *  @return 是否成功创建
    */
    public func create(win:WinCore):Bool{
        if(this.isValid()){ return true }
        if(win.isCreated()){
            hWnd = ruToHwnd(win.hWnd)
            if(wIsWindow(hWnd)){
                let parent = wGetParent(hWnd)
                if(parent.isNull() || parent.toUIntNative() == wGetDesktopWindow().toUIntNative()){
                    var menu = wGetMenu(hWnd)
                    if(menu.isNull()){ menu = wCreateMenu() }
                    if(wSetMenu(hWnd,menu)){
                        this.set(menu,0)
                        return true
                    }else{
                        throw WinException(wGetLastError())
                    }
                }
            }
        }
        return false
    }

    /**
    *  @brief 获取窗口系统菜单
    *  @param hwnd Rgf窗口句柄
    *  @param revert 是否为还原
    *  @return 非还原态返回菜单操作类
    */
    public static func getSystem(hwnd:RgfHwnd,revert:Bool):Option<Menu>{
        let hWnd = ruToHwnd(hwnd)
        if(wIsWindow(hWnd)){
            let menu = wGetSystemMenu(hWnd,revert)
            if(menu.isNotNull()){
                return Menu(menu)
            }
        }
        return None
    }
    /**
    *  @brief 获取窗口系统菜单
    *  @param hwnd 窗口句柄
    *  @param revert 是否为还原
    *  @return 非还原态返回菜单操作类
    */
    public static func getSystem(hWnd:HWND,revert:Bool):Option<Menu>{
        if(wIsWindow(hWnd)){
            let menu = wGetSystemMenu(hWnd,revert)
            if(menu.isNotNull()){
                return Menu(menu)
            }
        }
        return None
    }
    /**
    *  @brief 获取窗口系统菜单
    *  @param win 窗口类
    *  @param revert 是否为还原
    *  @return 非还原态返回菜单操作类
    */
    public static func getSystem(win:WinCore,revert:Bool):Option<Menu>{
        if(win.isCreated()){
            let hWnd = ruToHwnd(win.hWnd)
            let menu = wGetSystemMenu(hWnd,revert)
            if(menu.isNotNull()){
                return Menu(menu)
            }
        }
        return None
    }

    /**
    *  @brief 突出显示菜单项
    *  @param itemId 菜单标识 或 偏移量
    *  @param hilite 是否突出显示
    *  @param useId 决定 itemId 参数是 菜单ID 还是 偏移量
    *  @return Bool 是否设置成功
    */
    public func hiliteItem(itemId:UInt32,hilite:Bool,useId!:Bool = true):Bool{
        if(this.isValid()){
            return wHiliteMenuItem(
                hWnd,this.hMenu,itemId,
                if(hilite){0x00000080/*MF_HILITE*/}else{0x00000000/*MF_UNHILITE*/} |
                if(useId){0x00000000/*MF_BYCOMMAND*/}else{0x00000400/*MF_BYPOSITION*/}
            )
        }
        return false
    }

    /**
    *  @brief 重绘菜单栏
    *  @return Bool 是否成功重绘
    *  @attention 如果菜单栏在系统创建窗口后发生更改，则必须调用此函数来绘制更改后的菜单栏
    */
    public func drawBar():Bool{
        if(this.isValid()){
            return wDrawMenuBar(hWnd)
        }
        return false
    }

    /**
    *  @brief 创建弹出式菜单
    *  @return Menu 菜单类
    */
    public static func createPopup():Menu{
        return Menu(wCreatePopupMenu())
    }

    /**
    *  @brief 获取菜单项矩形
    *  @param itemPos 菜单项偏移量
    *  @return 返回矩形
    */
    public func getItemRect(itemPos:UInt32):Option<Rect>{
        if(this.isValid()){
            let retv:Box<Option<Rect>> = Box(Option.None)
            ruSafeCStruct<RECT,Unit>(1){ptr=>
                if(wGetMenuItemRect(hWnd,this.hMenu,itemPos,ptr)){
                    retv.value = Rect.toClass(unsafe{ ptr.read() })
                }
            }
            return retv.value
        }
        return Option<Rect>.None
    }

    /**
    *  @brief 获取点位菜单项
    *  @param screenPos 点坐标
    *  @return 返回偏移量位置
    */
    public func itemFromPoint(screenPos:Point):Option<Int32>{
        if(this.isValid()){
            let retv = wMenuItemFromPoint(hWnd,this.hMenu,screenPos.toStruct())
            if(retv == -1){
                return Option<Int32>.None
            }else{
                return retv
            }
        }
        return Option<Int32>.None
    }
}