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
/**
*  @brief 系统内置光标
*/
public enum SysCursorId {
    | Normal
    | IBeam
    | Wait
    | Cross
    | Up
    | Size
    | Icon
    | SizeNWSE
    | SizeNESW
    | SizeWE
    | SizeNS
    | SizeAll
    | IconCur
    | No
    | Hand
    | AppStarting
    internal const static func e2Num(tk:SysCursorId):UInt32{
        return match (tk) {
            case Normal => 32512
            case IBeam => 32513
            case Wait => 32514
            case Cross => 32515
            case Up => 32516
            case Size => 32640
            case Icon => 32641
            case SizeNWSE => 32642
            case SizeNESW => 32643
            case SizeWE => 32644
            case SizeNS => 32645
            case SizeAll => 32646
            case IconCur => 32647
            case No => 32648
            case Hand => 32649
            case AppStarting => 32650
        }
    }
}