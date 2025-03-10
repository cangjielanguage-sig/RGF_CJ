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
import rgf.win_def.*

// 窗口句柄
public type RgfHwnd = UIntNative
// 设备上下文
public type RgfHdc = UIntNative
type RgfContextPtr = CPointer<Unit>
type CContext = CPointer<Unit>
public type RgfWinCtxt = CPointer<Unit>
type PackageClass = CPointer<Unit>
type RgfSfc = CPointer<Unit>
type RgfBSfc = CPointer<Unit>
type RgfSfccor = CPointer<Unit>
type RgfSfcuts = CPointer<Unit>
type RgfDct = CPointer<Unit>
type RgfDtt = CPointer<Unit>
type RgfBrh = CPointer<Unit>
type RgfSolidColorBrh = CPointer<Unit>
type RgfLinGdtBrh = CPointer<Unit>
type RgfStrokeStyle = CPointer<Unit>
type RgfBitmap = CPointer<Unit>
type RgfMemBitmap = CPointer<Unit>
type RgfBitmapBrh = CPointer<Unit>
type RgfImage = CPointer<Unit>
type RgfPath = CPointer<Unit>
type RgfMatrix = CPointer<Unit>
type RgfLayer = CPointer<Unit>
type RgfTxtCore = CPointer<Unit>
type RgfTxtInlineObj = CPointer<Unit>
type RgfFontColtion = CPointer<Unit>
type RgfTxtFormat = CPointer<Unit>
type RgfTxtLayout = CPointer<Unit>
type rgfClassInit = CFunc<(cThis:CContext,hwnd:HWND) -> Unit>
type rgfClassBeforeCreate = CFunc<(cThis:CContext) -> Unit>
type rgfClassCreated = CFunc<(cThis:CContext,hwnd:HWND,x:INT, y:INT, nWidth:INT, nHeight:INT) -> Unit>
type rgfClassWndProc = CFunc<(cThis:CContext, hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM) -> LRESULT>
type rgfClassRendererCreated = CFunc<(cThis:CContext,cSfc:RgfSfc) -> Unit>
type rgfClassCreateDeviceResources = CFunc<(cThis:CContext) -> Bool>
type rgfClassOnPaint = CFunc<(cThis:CContext,wRect:RECT) -> Unit>
type rgfClassDestroyDeviceResources = CFunc<(cThis:CContext) -> Bool>
type rgfClassRendererDestroyed = CFunc<(cThis:CContext) -> Unit>
type rgfClassBeforeDestroy = CFunc<(cThis:CContext) -> Unit>
type rgfClassDestroyed = CFunc<(cThis:CContext) -> Unit>
// Timer句柄
public type RgfTimer = HANDLE