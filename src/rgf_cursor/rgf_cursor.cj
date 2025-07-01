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
package rgf.rgf_cursor
import rgf.rgf_core.*
import rgf.rgf_icon.*
import rgf.win_def.*

public open class Cursor{
    /**
    *  @brief 光标显示状态修改
    *  @param show 是否显示
    *  @return 显示计数
    */
    public static func show(show:Bool):Int32{
        winShowCursor(show)
    }
    /**
    *  @brief 设置或获取光标位置信息
    *  @return 光标位置
    *  @exception 若底层API出错，则抛出异常
    */
    public static mut prop pos:Point{
        set(v){
            if(!winSetCursorPos(v.x,v.y)){
                throw WinException(winGetLastError())
            }
        }
        get(){ 
            let pos:CPointer<POINT> = unsafe{ LibC.malloc<POINT>() }
            var retv:Option<Point> = Option<Point>.None
            if(winGetCursorPos(pos)){
                retv = Point.toClass(unsafe{ pos.read() })
            }
            unsafe{ LibC.free<POINT>(pos) }
            if(retv.isSome()){
                return retv.getOrThrow()
            }else{
                throw WinException(winGetLastError())
            }
        }
    }
    /**
    *  @brief 设置或获取光标裁剪空间，限制光标位置
    *  @return 屏幕矩形空间
    *  @exception 若底层API出错，则抛出异常
    */
    public static mut prop clip:Rect{
        set(v){
            let rect:CPointer<RECT> = unsafe{ LibC.malloc<RECT>() }
            unsafe{ rect.write(v.toStruct()) }
            let retv = winClipCursor(rect)
            unsafe{ LibC.free<RECT>(rect) }
            if(!retv){
                throw WinException(winGetLastError())
            }
        }
        get(){ 
            let rect:CPointer<RECT> = unsafe{ LibC.malloc<RECT>() }
            let retb = winGetClipCursor(rect)
            let retv = unsafe{ rect.read() }
            unsafe{ LibC.free<RECT>(rect) }
            if(retb){
                return Rect.toClass(retv)
            }else{
                throw WinException(winGetLastError())
            }
        }
    }

    /**
    *  @brief 获取光标句柄
    *  @return 光标句柄
    *  @exception 若底层API出错，则抛出异常
    */
    public static prop cursor:Icon{
        get(){ 
            Icon(HANDLE(winGetCursor()),IconType.Cursor)
        }
    }
    /**
    *  @brief 设置光标句柄
    *  @param h 新光标句柄
    *  @return 旧光标句柄
    */
    public static func setCursor(h:Icon):Option<Icon>{
        let tmp = h.get(0).getOrThrow()
        if(let Some(cursor) <- (tmp as HANDLE)){
            return Icon(HANDLE(winSetCursor(ruToHCursor(cursor.toUIntNative()))),IconType.Cursor)
        }
        return None
    }
    /**
    *  @brief 替代系统光标
    *  @param h 新光标句柄
    *  @param id 光标标识
    *  @return 是否成功
    */
    public static func setSystemCursor(h:Icon,id:SysCursorId):Unit{
        let tmp = h.get(0).getOrThrow()
        if(let Some(cursor) <- (tmp as HANDLE)){
            winSetSystemCursor(ruToHCursor(cursor.toUIntNative()),SysCursorId.e2Num(id))
        }
    }
}