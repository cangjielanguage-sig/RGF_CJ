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
/**
* @file 本文件存储分析、转换方法
*/
protected package rgf.protected.utils
import std.collection.{ HashMap }


// 尝试将值分析为16进制值
protected func parse16(hex:String):Option<UInt64>{
    var result:UInt64 = 0;
    let hexDigitMap:HashMap<Rune, UInt64> = HashMap<Rune, UInt64>([
        (r"0", 0), (r"1", 1), (r"2", 2),(r"3", 3), (r"4", 4), (r"5", 5),(r"6", 6), (r"7", 7), (r"8", 8),
        (r"9", 9), (r"A", 10), (r"B", 11),(r"C", 12), (r"D", 13), (r"E", 14),(r"F", 15),
        (r"a", 10), (r"b", 11),(r"c", 12), (r"d", 13), (r"e", 14),(r"f", 15)
    ])
    
    for(e in hex.toRuneArray()){
        let digit:Option<UInt64> = hexDigitMap.get(e)
        if (!digit.isNone()) {
            // 将当前字符转换为对应的数值，并累加到结果中
            result = result * 16 + digit.getOrThrow();
        } else {
            return Option<UInt64>.None;
        }
    }
    return result;
}