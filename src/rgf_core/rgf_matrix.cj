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

public open class Matrix <: RgfSfcSubObjBase{
    /** 
    *  @brief 创建变换矩阵
    *  @param m11  1行1列值
    *  @param m12  1行2列值
    *  @param m21  2行1列值
    *  @param m22  2行2列值
    *  @param dx   3行1列值
    *  @param dy   3行2列值
    */
    public init(m11!:Float32 = 1.0, m12!:Float32 = 0.0, m21!:Float32 = 0.0, m22!:Float32 = 1.0, dx!:Float32 = 0.0, dy!:Float32 = 0.0){
        super(unsafe{ rApiMtxClassCreateMatrix(m11,m12,m21,m22,dx,dy) },RgfSfcSubObjType.Matrix)
    }
    
    /**
    *  @brief 设置为单位矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func identity ():Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassIdentity(objPtr) }
    }
    /**
    *  @brief 判断是否为单位矩阵
    *  @return 是否为单位矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func isIdentity ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassIsIdentity(objPtr) }
    }
    /**
    *  @brief 判断是否为逆转矩阵
    *  @return 是否为逆转矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func isInvertible ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassIsInvertible(objPtr) }
    }
    /**
    *  @brief 逆转矩阵
    *  @return 是否成功逆转矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func invert ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassInvert(objPtr) }
    }
    /**
    *  @brief 旋转
    *  @param angle 角度
    *  @param centerX 中心点X轴坐标
    *  @param centerY 中心点Y轴坐标
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func rotation (angle:Float32, centerX:Float32, centerY:Float32, ord!:RgfMatrixOrder = RgfMatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassRotation(objPtr,angle,centerX,centerY,RgfMatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 缩放
    *  @param scaleX X轴缩放值
    *  @param scaleY Y轴缩放值
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func scale (scaleX:Float32, scaleY:Float32, ord!:RgfMatrixOrder = RgfMatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassScale(objPtr,scaleX,scaleY,RgfMatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 平移
    *  @param offsetX X轴偏移量
    *  @param offsetY Y轴偏移量
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func translation (offsetX:Float32, offsetY:Float32, ord!:RgfMatrixOrder = RgfMatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassTranslation(objPtr,offsetX,offsetY,RgfMatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 斜切
    *  @param shearX X轴的扭曲角度
    *  @param shearY Y轴倾斜角度
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func shear (shearX:Float32, shearY:Float32, ord!:RgfMatrixOrder = RgfMatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassShear(objPtr,shearX,shearY,RgfMatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 使用此矩阵转换指定的点并返回结果
    *  @param x x坐标
    *  @param y y坐标
    *  @return 浮点坐标值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func transformPoint (x:Float32, y:Float32):RgfFPoint{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassTransformPoint(objPtr,x,y) }.toClass()
    }
    /**
    *  @brief 将两个矩阵相乘，并将结果存储在此矩阵中
    *  @param matrix 另一个矩阵
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setProduct (matrix:Matrix, ord!:RgfMatrixOrder = RgfMatrixOrder.Append):Unit{
        if(!isValid() || !matrix.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassSetProduct(objPtr,matrix.objPtr,RgfMatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 获取当前矩阵值
    *  @return 3X3矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getMatrix ():Rgf3X3Matrix{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassGetMatrix(objPtr) }.toClass()
    }
}