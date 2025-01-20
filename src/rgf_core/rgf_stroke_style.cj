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

public open class StrokeStyle <: RgfSfcSubObjBase{
    internal var dashesArray:CPointer<Float32>
    internal var dashesArraySize:Int64
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.StrokeStyle)
        dashesArray = CPointer<Float32>()
        dashesArraySize = 0
    }
    internal func initCall(dashesArrayPtr:CPointer<Float32>,arraySize:Int64){
        this.dashesArray = dashesArrayPtr
        this.dashesArraySize = arraySize
    }
    internal init(oPtr:CPointer<Unit>,dashesArrayPtr:CPointer<Float32>,arraySize:Int64){
        super(oPtr,RgfSfcSubObjType.StrokeStyle)
        this.dashesArray = dashesArrayPtr
        this.dashesArraySize = arraySize
    }
    public override func release():Bool{
        super.release()
        if(dashesArray.isNotNull()){
            // 释放数组指针
            unsafe{
                // 指针数组的保留是由于GDI侧每次渲染都有可能会依赖到
                LibC.free(dashesArray)
            }
            dashesArraySize = 0
            dashesArray = CPointer<Float32>()
        }
        return true
    }

    public func getStartCap ():RgfCapStyle{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfCapStyle.num2e(unsafe{ rApiSstyClassGetStartCap(objPtr) })
    }
    public func getEndCap (sstyClass:RgfStrokeStyle):RgfCapStyle{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfCapStyle.num2e(unsafe{ rApiSstyClassGetEndCap(objPtr) })
    }
    public func getDashCap (sstyClass:RgfStrokeStyle):RgfCapStyle{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfCapStyle.num2e(unsafe{ rApiSstyClassGetDashCap(objPtr) })
    }
    public func getDashStyle (sstyClass:RgfStrokeStyle):RgfDashStyle{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfDashStyle.num2e(unsafe{ rApiSstyClassGetDashStyle(objPtr) })
    }
    public func getLineJoin (sstyClass:RgfStrokeStyle):RgfLineJoin{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfLineJoin.num2e(unsafe{ rApiSstyClassGetLineJoin(objPtr) })
    }
    public func getDashOffset (sstyClass:RgfStrokeStyle):Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSstyClassGetDashOffset(objPtr) }
    }
    public func getMiterLimit (sstyClass:RgfStrokeStyle):Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSstyClassGetMiterLimit(objPtr) }
    }
    public func getDashes():Array<Float32>{
        let arrTmp:Array<Float32> = Array<Float32>(dashesArraySize,{i=>
            unsafe{ dashesArray.read(i) }
        });
        return arrTmp
    }
    public func getDashesCount():Int64{
        return dashesArraySize
    }
}