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
/**
*  @brief 路径
*  @note 设备相关资源
*/
public open class Path <: SfcSubObjBase{
    @When[debug]/* 创建者 */
    internal var creatorHash:Int64 = 0;
    /**
    *  @brief 创建空路径实例
    */
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.Path)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,SfcSubObjType.Path)
    }

    /**
    *  @brief 设置填充模式
    *  @param mode 填充模式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setFillMode (mode:FillMode):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassSetFillMode(objPtr,FillMode.e2Num(mode)) }
    }
    /**
    *  @brief 开始描绘
    *  @param sx x坐标
    *  @param sy y坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note beginFigure 和 endFigure 之间的绘制被视为一个路径主体
    */
    public func beginFigure (sx:Float32,sy:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassBeginFigure(objPtr,sx,sy) }
    }
    /**
    *  @brief 开始描绘
    *  @param pos 浮点坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note beginFigure 和 endFigure 之间的绘制被视为一个路径主体
    */
    public func beginFigure (pos:FPoint):Bool{ beginFigure(pos.x,pos.y) }
    /**
    *  @brief 开始描绘
    *  @param pos 坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note beginFigure 和 endFigure 之间的绘制被视为一个路径主体
    */
    public func beginFigure (pos:Point):Bool{ beginFigure(Float32(pos.x),Float32(pos.y)) }
    /**
    *  @brief 添加贝塞尔曲线
    *  @param cx1 x控制点坐标
    *  @param cy1 y控制点坐标
    *  @param cx2 x控制点坐标
    *  @param cy2 y控制点坐标
    *  @param ex  终点坐标
    *  @param ey  终点坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addBezier ( cx1:Float32, cy1:Float32, cx2:Float32, cy2:Float32, ex:Float32, ey:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassAddBezier(objPtr,cx1,cy1,cx2,cy2,ex,ey) }
    }
    /**
    *  @brief 添加贝塞尔曲线
    *  @param control1  控制浮点坐标
    *  @param control2  控制浮点坐标
    *  @param end       终浮点坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addBezier ( control1:FPoint, control2:FPoint, end:FPoint):Bool{ addBezier(control1.x,control1.y,control2.x,control2.y,end.x,end.y) }
    /**
    *  @brief 添加贝塞尔曲线
    *  @param control1  控制点坐标
    *  @param control2  控制点坐标
    *  @param end       终点坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addBezier ( control1:Point, control2:Point, end:Point):Bool{ addBezier(Float32(control1.x),Float32(control1.y),Float32(control2.x),Float32(control2.y),Float32(end.x),Float32(end.y)) }
    /**
    *  @brief 添加直线
    *  @param cx1 x坐标
    *  @param cy1 y坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addLine (ex:Float32, ey:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassAddLine(objPtr,ex,ey) }
    }
    /**
    *  @brief 添加直线
    *  @param pox 浮点坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addLine (pox:FPoint):Bool{ addLine(pox.x,pox.y) }
    /**
    *  @brief 添加直线
    *  @param pox 坐标
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func addLine (pox:Point):Bool{ addLine(Float32(pox.x),Float32(pox.y)) }
    /**
    *  @brief 结束描绘
    *  @param figureEnd 结束类型
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func endFigure (figureEnd:FigureEnd):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassEndFigure(objPtr,FigureEnd.e2Num(figureEnd)) }
    }
    /**
    *  @brief 关闭
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 当所有路径主体都绘制完成后应该调用close关闭路径描绘
    */
    public func close ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassClose(objPtr) }
    }
    /**
    *  @brief 计算贝塞尔位置
    *  @param controlPoints 控制点数组
    *  @param t             计算点位置百分比 0.0~1.0
    *  @return 结果点位置
    *  @exception 若传入的数组长度超出 Int32.Max 则抛出溢出异常
    */
    public static func bezierPoint (controlPoints:Array<FPoint>, t:Float64):FPoint{
        let len = controlPoints.size
        if(len > Int64(Int32.Max)){ throw OverflowException(rgfErrorArrLenOverflow) }
        let tmpArr:CPointer<PointF> = unsafe{ LibC.malloc<PointF>(count:controlPoints.size) }
        for(i in 0..len){
            unsafe{ tmpArr.write(i,controlPoints[i].toStruct()) }
        }
        let ret = unsafe{ rApiPathBezierPoint(tmpArr,Int32(len),t) }
        unsafe{
            LibC.free(tmpArr)
        }
        return ret.toClass()
    }
}