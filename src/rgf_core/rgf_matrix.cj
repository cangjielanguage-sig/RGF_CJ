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
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.Matrix)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.Matrix)
    }
    

    public func identity ():Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassIdentity(objPtr) }
    }
    public func isIdentity ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassIsIdentity(objPtr) }
    }
    public func isInvertible ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassIsInvertible(objPtr) }
    }
    public func invert ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassInvert(objPtr) }
    }
    public func rotation (angle:Float32, centerX:Float32, centerY:Float32, ord:RgfMatrixOrder):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassRotation(objPtr,angle,centerX,centerY,RgfMatrixOrder.e2Num(ord)) }
    }
    public func scale (scaleX:Float32, scaleY:Float32, ord:RgfMatrixOrder):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassScale(objPtr,scaleX,scaleY,RgfMatrixOrder.e2Num(ord)) }
    }
    public func translation (offsetX:Float32, offsetY:Float32, ord:RgfMatrixOrder):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassTranslation(objPtr,offsetX,offsetY,RgfMatrixOrder.e2Num(ord)) }
    }
    public func shear (shearX:Float32, shearY:Float32, ord:RgfMatrixOrder):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassShear(objPtr,shearX,shearY,RgfMatrixOrder.e2Num(ord)) }
    }
    public func transformPoint (x:Float32, y:Float32):RgfFPoint{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassTransformPoint(objPtr,x,y) }.toClass()
    }
    public func setProduct (matrix:Matrix, ord:RgfMatrixOrder):Unit{
        if(!isValid() || !matrix.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiMtxClassSetProduct(objPtr,matrix.objPtr,RgfMatrixOrder.e2Num(ord)) }
    }
    public func getMatrix ():Rgf3X3Matrix{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiMtxClassGetMatrix(objPtr) }.toClass()
    }
}