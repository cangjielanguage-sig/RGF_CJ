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
package rgf.rgf_menu

/**
*  @brief 菜单状态
*/
public enum MenuEnable{
    | Enabled
    | Disabled
    | Grayed
}
/**
*  @brief 菜单内容
*/
public enum MenuContent{
    | Bitmap
    | OwnerDraw
    | String
}
/**
*  @brief 行列状态
*/
public enum MenuBreak{
    | None
    | Break
    | BarBreak
}
/**
*  @brief 水平对齐
*/
public enum MenuAlignH{
    | Center
    | Left
    | Right
}
/**
*  @brief 垂直对齐
*/
public enum MenuAlignV{
    | Center
    | Top
    | Bottom
}
/**
*  @brief 水平动画
*/
public enum MenuAnimationH{
    | None
    | RightToLeft
    | LeftToRight
}
/**
*  @brief 垂直动画
*/
public enum MenuAnimationV{
    | None
    | BottomToTop
    | TopToBottom
}
/**
*  @brief 菜单通知
*/
public enum MenuNotify{
    | None
    | NoNotify
    | ReturnCmd
}
/**
*  @brief 菜单检索
*/
public enum MenuSearch{
    | None
    | UseDisabled
    | GoIntoPopups
}