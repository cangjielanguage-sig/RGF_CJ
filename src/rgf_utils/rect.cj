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
package rgf.rgf_utils
import rgf.rgf_core.{Rect,FRect,FPoint,Point}
import std.collection.{ArrayList}

// ---------- 以下为矩形运算辅助函数

/**
*  @brief 矩形运算工具类
*/
public class RectUtils {
    private init(){}

    /**
    *  @brief 检查两个矩形是否相交
    *  @param rect1 浮点矩形
    *  @param rect2 浮点矩形
    *  @return 返回相交部分
    */
    public static func intersect(rect1:FRect, rect2:FRect):Option<FRect> {
        var result:FRect = FRect(
            max(rect1.left, rect2.left),
            max(rect1.top, rect2.top),
            min(rect1.right, rect2.right),
            min(rect1.bottom, rect2.bottom)
        )

        if((result.left < result.right) && (result.top < result.bottom)){
            return result;
        }else{
            return Option<FRect>.None
        }
    }
    /**
    *  @brief 检查两个矩形是否相交
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @return 返回相交部分
    */
    public static func intersect(rect1:Rect, rect2:Rect):Option<Rect> {
        if(let Some(retv) <- intersect(FRect(rect1),FRect(rect2))){
            return Rect(retv)
        }else{
            return None
        }
    }



    /**
    *  @brief 检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
    *  @param rect1 浮点矩形
    *  @param rect2 浮点矩形
    *  @return 0 无; 1;横向并列 2;纵向并列
    */
    public static func abreast(rect1:FRect, rect2:FRect):Int8{
        if(rect1.top == rect2.top && rect1.bottom == rect2.bottom){
            return 1//横向并列
        }else if(rect1.left == rect2.left && rect1.right == rect2.right){
            return 2//纵向并列
        }
        return 0
    }
    /**
    *  @brief 检查两个矩形是否并肩，即横向时顶底一致，纵向时左右一致
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @return 0 无; 1;横向并列 2;纵向并列
    */
    public static func abreast(rect1:Rect, rect2:Rect):Int8{
        return abreast(FRect(rect1),FRect(rect2))
    }


    /**
    *  @brief 计算两个RECT相减后的剩余区域矩形集合
    *  @param rect1 浮点矩形
    *  @param rect2 浮点矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 返回减去后的矩形数组
    */
    public static func subtract(rect1:Option<FRect>, rect2:FRect, haveIntersect!:Option<FRect> = Option<FRect>.None): Array<FRect>{
        if(let Some(rect1) <- rect1){
            let result:ArrayList<FRect> = ArrayList<FRect>()
        
            // 检查两个矩形是否相交
            if (let Some(intersection) <- if(haveIntersect.isNone()){ intersect(rect1, rect2) }else{ haveIntersect.getOrThrow() }) {
                // 如果相交，计算四个可能的剩余区域
                var left:FRect = FRect();
                var top:FRect = FRect();
                var right:FRect = FRect();
                var bottom:FRect = FRect();
        
                // 上方区域
                if (intersection.top > rect1.top) {// 交集顶部大于矩形顶部
                    result.add(FRect(
                        rect1.left,
                        rect1.top,
                        rect1.right,
                        intersection.top,
                    ));
                }else if(intersection.top > rect2.top){
                    result.add(FRect(
                        rect2.left,
                        rect2.top,
                        rect2.right,
                        intersection.top
                    ));
                }
        
                // 左边区域
                if (intersection.left > rect1.left) {
                    result.add(FRect(
                        rect1.left,
                        intersection.top,
                        intersection.left,
                        intersection.bottom
                    ));
                }else if(intersection.left > rect2.left){
                    result.add(FRect(
                        rect2.left,
                        intersection.top,
                        intersection.left,
                        intersection.bottom
                    ));
                }
        
                // 右边区域
                if (intersection.right < rect1.right) {
                    result.add(FRect(
                        intersection.right,
                        intersection.top,
                        rect1.right,
                        intersection.bottom
                    ));
                }else if (intersection.right < rect2.right) {
                    result.add(FRect(
                        intersection.right,
                        intersection.top,
                        rect2.right,
                        intersection.bottom
                    ));
                }
        
                // 下方区域
                if (intersection.bottom < rect1.bottom) {// 交集顶部大于矩形顶部
                    result.add(FRect(
                        rect1.left,
                        intersection.bottom,
                        rect1.right,
                        rect1.bottom
                    ));
                }else if(intersection.bottom < rect2.bottom){
                    result.add(FRect(
                        rect2.left,
                        intersection.bottom,
                        rect2.right,
                        rect2.bottom
                    ));
                }
            } else {
                // 如果没有相交，则第一个矩形就是剩余区域
                result.add(rect1);
            }
            return result.toArray();
        }else{
            return []
        }
    }
    /**
    *  @brief 计算两个RECT相减后的剩余区域矩形集合
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 返回减去后的矩形数组
    */
    public static func subtract(rect1:Option<Rect>, rect2:Rect, haveIntersect!:Option<Rect> = Option<Rect>.None): Array<Rect>{
        if(let Some(rect1) <- rect1){
            let result:ArrayList<Rect> = ArrayList<Rect>()
    
            // 检查两个矩形是否相交
            if (let Some(intersection) <- if(haveIntersect.isNone()){ intersect(rect1, rect2) }else{ haveIntersect.getOrThrow() }) {
                // 如果相交，计算四个可能的剩余区域
                var left:Rect = Rect();
                var top:Rect = Rect();
                var right:Rect = Rect();
                var bottom:Rect = Rect();
        
                // 上方区域
                if (intersection.top > rect1.top) {// 交集顶部大于矩形顶部
                    result.add(Rect(
                        rect1.left,
                        rect1.top,
                        rect1.right,
                        intersection.top,
                    ));
                }else if(intersection.top > rect2.top){
                    result.add(Rect(
                        rect2.left,
                        rect2.top,
                        rect2.right,
                        intersection.top
                    ));
                }
        
                // 左边区域
                if (intersection.left > rect1.left) {
                    result.add(Rect(
                        rect1.left,
                        intersection.top,
                        intersection.left,
                        intersection.bottom
                    ));
                }else if(intersection.left > rect2.left){
                    result.add(Rect(
                        rect2.left,
                        intersection.top,
                        intersection.left,
                        intersection.bottom
                    ));
                }
        
                // 右边区域
                if (intersection.right < rect1.right) {
                    result.add(Rect(
                        intersection.right,
                        intersection.top,
                        rect1.right,
                        intersection.bottom
                    ));
                }else if (intersection.right < rect2.right) {
                    result.add(Rect(
                        intersection.right,
                        intersection.top,
                        rect2.right,
                        intersection.bottom
                    ));
                }
        
                // 下方区域
                if (intersection.bottom < rect1.bottom) {// 交集顶部大于矩形顶部
                    result.add(Rect(
                        rect1.left,
                        intersection.bottom,
                        rect1.right,
                        rect1.bottom
                    ));
                }else if(intersection.bottom < rect2.bottom){
                    result.add(Rect(
                        rect2.left,
                        intersection.bottom,
                        rect2.right,
                        rect2.bottom
                    ));
                }
            } else {
                // 如果没有相交，则第一个矩形就是剩余区域
                result.add(rect1);
            }
            return result.toArray();
        }else{
            return []
        }
    }



    /**
    *  @brief 计算两个RECT相加的结果
    *  @param rect1 浮点矩形
    *  @param rect2 浮点矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 成功则返回相加后的矩形
    */
    public static func addition(rect1:FRect, rect2:FRect, haveAbreast!:Option<Int8> = Option<Int8>.None):Option<FRect>{
        if(let Some(abreast) <- if(haveAbreast.isNone()){ abreast(rect1, rect2) }else{ haveAbreast }){
            if(abreast == 1 && min(rect1.right,rect2.right) > max(rect1.left,rect2.left)){//横向并列
                var result:FRect = FRect(
                    min(rect1.left,rect2.left),
                    rect1.top,
                    max(rect1.right,rect2.right),
                    rect1.bottom
                )
                return result
            }else if(abreast == 2 && min(rect1.bottom,rect2.bottom) > max(rect1.top,rect2.top)){//纵向并列
                var result:FRect = FRect(
                    rect1.left,
                    min(rect1.top,rect2.top),
                    rect1.right,
                    max(rect1.bottom,rect2.bottom)
                )
                return result
            }
        }
        return Option<FRect>.None
    }
    /**
    *  @brief 计算两个RECT相加的结果
    *  @param rect1 矩形
    *  @param rect2 矩形
    *  @param haveIntersect 若已有相交部分则传入
    *  @return 成功则返回相加后的矩形
    */
    public static func addition(rect1:Rect, rect2:Rect, haveAbreast!:Option<Int8> = Option<Int8>.None):Option<Rect>{
        if(let Some(retv) <- addition(FRect(rect1),FRect(rect2),haveAbreast:haveAbreast)){
            return Rect(retv)
        }else{
            return None
        }
    }


    /**
    *  @brief 计算所有矩形的外接矩形
    *  @param arr 浮点矩形数组
    *  @return 成功则返回相加后的矩形
    */
    public static func bounding(arr:Array<FRect>):Option<FRect>{
        if(arr.size < 0){ return Option<FRect>.None  }
        var left:Float32 = Float32.Max
        var top:Float32 = Float32.Max
        var right:Float32 = Float32.Min
        var bottom:Float32 = Float32.Min
        for(e in arr){
            left = min(left,e.left)
            top = min(top,e.top)
            right = max(right,e.right)
            bottom = max(bottom,e.bottom)
        }
        var result:FRect = FRect(left,top,right,bottom)
        return result
    }
    /**
    *  @brief 计算所有矩形的外接矩形
    *  @param arr 矩形数组
    *  @return 成功则返回相加后的矩形
    */
    public static func bounding(arr:Array<Rect>):Option<Rect>{
        if(arr.size < 0){ return Option<Rect>.None  }
        var left:Int32 = Int32.Max
        var top:Int32 = Int32.Max
        var right:Int32 = Int32.Min
        var bottom:Int32 = Int32.Min
        for(e in arr){
            left = min(left,e.left)
            top = min(top,e.top)
            right = max(right,e.right)
            bottom = max(bottom,e.bottom)
        }
        var result:Rect = Rect(left,top,right,bottom)
        return result
    }
    /**
    *  @brief 实时计算外接矩形
    *  @param history 历史外接矩形
    *  @param now 新增矩形
    *  @return 成功则返回计算后的矩形
    */
    public static func bounding(history:Option<Rect>,now:Rect):Rect{
        if(let Some(old) <- history){
            return Rect(
                min(old.left,now.left),
                min(old.top,now.top),
                max(old.right,now.right),
                max(old.bottom,now.bottom)
            )
        }else{
            return now
        }
    }
    /**
    *  @brief 实时计算外接矩形
    *  @param history 历史外接浮点矩形
    *  @param now 新增浮点矩形
    *  @return 成功则返回计算后的矩形
    */
    public static func bounding(history:Option<FRect>,now:FRect):FRect{
        if(let Some(old) <- history){
            return FRect(
                min(old.left,now.left),
                min(old.top,now.top),
                max(old.right,now.right),
                max(old.bottom,now.bottom)
            )
        }else{
            return now
        }
    }
    /**
    *  @brief 实时计算点位外接矩形
    *  @param history 历史外接矩形
    *  @param now 新增点位
    *  @return 成功则返回计算后的矩形
    */
    public static func bounding(history:Option<Rect>,now:Point):Rect{
        if(let Some(old) <- history){
            if(posInRect(old,now)){
                return old
            }else{
                return Rect(
                    min(old.left,now.x),
                    min(old.top,now.y),
                    max(old.right,now.x),
                    max(old.bottom,now.y)
                )
            }
        }else{
            return Rect(
                now.x,
                now.y,
                now.x + 1,
                now.y + 1
            )
        }
    }
    /**
    *  @brief 实时计算点位外接矩形
    *  @param history 历史外接浮点矩形
    *  @param now 新增浮点点位
    *  @return 成功则返回计算后的矩形
    */
    public static func bounding(history:Option<FRect>,now:FPoint):FRect{
        if(let Some(old) <- history){
            if(posInRect(old,now)){
                return old
            }else{
                return FRect(
                    min(old.left,now.x),
                    min(old.top,now.y),
                    max(old.right,now.x),
                    max(old.bottom,now.y)
                )
            }
        }else{
            return FRect(
                now.x,
                now.y,
                now.x + 1.0,
                now.y + 1.0
            )
        }
    }



    /**
    *  @brief 判断一个点是否在矩形内（包括边界情况）
    *  @param rect 浮点矩形数组
    *  @param pos  浮点坐标点
    *  @return 是否存在
    */
    public static func posInRect(rect:FRect,pos:FPoint):Bool{
        if(
            pos.x >= rect.left && pos.x <= rect.right &&
            pos.y >= rect.top && pos.y <= rect.bottom
        ){
            return true
        }
        return false
    }
    /**
    *  @brief 判断一个点是否在矩形内（包括边界情况）
    *  @param rect 矩形数组
    *  @param pos  坐标点
    *  @return 是否存在
    */
    public static func posInRect(rect:Rect,pos:Point):Bool{
        return posInRect(FRect(rect),FPoint(pos))
    }
}