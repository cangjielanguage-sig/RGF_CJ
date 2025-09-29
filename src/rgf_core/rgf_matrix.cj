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
*  @brief 矩阵
*  @note 设备无关资源
*/
public open class Matrix <: SfcSubObjBase{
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
        super(unsafe{ rApiMtxClassCreateMatrix(m11,m12,m21,m22,dx,dy) },SfcSubObjType.Matrix)
    }
    /** 
    *  @brief 创建变换矩阵
    *  @param matrix 源矩阵
    */
    public init(matrix:Matrix){
        super(CPointer<Unit>(),SfcSubObjType.Matrix)
        let tmp = matrix.getMatrix()
        objPtr = unsafe{ rApiMtxClassCreateMatrix(tmp.m11,tmp.m12,tmp.m21,tmp.m22,tmp.m31,tmp.m32) }
    }
    /** 
    *  @brief 创建变换矩阵
    *  @param matrix 源矩阵
    */
    public init(matrix:Matrix3X3){
        super(unsafe{ rApiMtxClassCreateMatrix(matrix.m11,matrix.m12,matrix.m21,matrix.m22,matrix.m31,matrix.m32) },SfcSubObjType.Matrix)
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
    public func rotation (angle:Float32, centerX:Float32, centerY:Float32, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassRotation(objPtr,angle,centerX,centerY,MatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 旋转
    *  @param angle 角度
    *  @param center 中心点浮点坐标
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func rotation (angle:Float32, center:FPoint, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        rotation(angle,center.x,center.y,ord:ord)
    }
    /**
    *  @brief 旋转
    *  @param angle 角度
    *  @param center 中心点坐标
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func rotation (angle:Float32, center:Point, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        rotation(angle,Float32(center.x),Float32(center.y),ord:ord)
    }
    /**
    *  @brief 缩放
    *  @param scaleX X轴缩放值
    *  @param scaleY Y轴缩放值
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func scale (scaleX:Float32, scaleY:Float32, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassScale(objPtr,scaleX,scaleY,MatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 平移
    *  @param offsetX X轴偏移量
    *  @param offsetY Y轴偏移量
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func translation (offsetX:Float32, offsetY:Float32, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassTranslation(objPtr,offsetX,offsetY,MatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 平移
    *  @param offset 浮点偏移量
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func translation (offset:FPoint, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        translation(offset.x,offset.y,ord:ord)
    }
    /**
    *  @brief 平移
    *  @param offset 偏移量
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func translation (offset:Point, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        translation(Float32(offset.x),Float32(offset.y),ord:ord)
    }
    /**
    *  @brief 斜切
    *  @param shearX X轴的扭曲角度
    *  @param shearY Y轴倾斜角度
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func shear (shearX:Float32, shearY:Float32, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassShear(objPtr,shearX,shearY,MatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 使用此矩阵转换指定的点并返回结果
    *  @param x x坐标
    *  @param y y坐标
    *  @return 浮点坐标值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func transformPoint (x:Float32, y:Float32):FPoint{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassTransformPoint(objPtr,x,y) }.toClass()
    }
    /**
    *  @brief 使用此矩阵转换指定的点并返回结果
    *  @param pos 源浮点坐标
    *  @return 浮点坐标值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func transformPoint (pos:FPoint):FPoint{
        transformPoint(pos.x,pos.y)
    }
    /**
    *  @brief 使用此矩阵转换指定的点并返回结果
    *  @param pos 源坐标
    *  @return 浮点坐标值
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func transformPoint (pos:Point):FPoint{
        transformPoint(Float32(pos.x),Float32(pos.y))
    }
    /**
    *  @brief 将两个矩阵相乘，并将结果存储在此矩阵中
    *  @param matrix 另一个矩阵
    *  @param ord 顺序
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setProduct (matrix:Matrix, ord!:MatrixOrder = MatrixOrder.Append):Unit{
        if(!isValid() || !matrix.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassSetProduct(objPtr,matrix.objPtr,MatrixOrder.e2Num(ord)) }
    }
    /**
    *  @brief 获取当前矩阵值
    *  @return 3X3矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getMatrix ():Matrix3X3{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassGetMatrix(objPtr) }.toClass()
    }
    /**
    *  @brief 深拷贝
    *  @return 矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func copy ():Matrix{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Matrix(this)
    }
}