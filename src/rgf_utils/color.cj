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
import rgf.rgf_core.{Color}

// ---------- 以下为颜色运算辅助函数

/**
*  @brief 色彩工具类
*/
public class ColorUtils {
    private init(){}

    /**
    *  @brief  色彩线性差值
    *  @param color1 色彩1
    *  @param color2 色彩2
    *  @param t      步值 [0,1]
    *  @return 插值后的浮点色彩值
    */
    public static func lerp(color1:Color, color2:Color, t:Float32):Color {
        // 确保 t 在 [0, 1] 范围内
        let tmpv = min(max(t, 0.0), 1.0);
        return Color(
            color1.r + (color2.r - color1.r) * t,
            color1.g + (color2.g - color1.g) * t,
            color1.b + (color2.b - color1.b) * t,
            color1.a + (color2.a - color1.a) * t
        );
    }
}
