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

public open class Path <: RgfSfcSubObjBase{
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.Path)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.Path)
    }

    public func setFillMode (mode:RgfFillMode):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassSetFillMode(objPtr,RgfFillMode.e2Num(mode)) }
    }
    public func beginFigure (sx:Float32,sy:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassBeginFigure(objPtr,sx,sy) }
    }
    public func addBezier ( cx1:Float32, cy1:Float32, cx2:Float32, cy2:Float32, ex:Float32, ey:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassAddBezier(objPtr,cx1,cy1,cx2,cy2,ex,ey) }
    }
    public func addLine (ex:Float32, ey:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassAddLine(objPtr,ex,ey) }
    }
    public func endFigure (figureEnd:RgfFigureEnd):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassEndFigure(objPtr,RgfFigureEnd.e2Num(figureEnd)) }
    }
    public func close ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiPathClassClose(objPtr) }
    }
}