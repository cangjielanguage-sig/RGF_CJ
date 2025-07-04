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
package rgf.win_def

/**
*  将 T类型 转换为 指针
*  (目前仓颉仅64位运行时，T类型一般就是Int64等)
*/
func uNumToPtr<T>(int:T):CPointer<Unit> where T <: CType{
    unsafe{
        // 申请一个 CType 类型的内存空间
        let pI = LibC.malloc<T>()
        // 将值写入内存
        pI.write(int)
        // 指针强制类型转换到目标类型
        let retv = CPointer<CPointer<Unit>>(pI).read()
        LibC.free(pI)
        return retv
    }
}