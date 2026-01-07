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

public const TME_HOVER:UInt32 = 0x00000001
public const TME_LEAVE:UInt32 = 0x00000002
public const TME_NONCLIENT:UInt32 = 0x00000010
public const TME_QUERY:UInt32 = 0x40000000
public const TME_CANCEL:UInt32 = 0x80000000
public const HOVER_DEFAULT:UInt32 = 0xFFFFFFFF

public const SW_HIDE:UInt32 = 0
public const SW_SHOWNORMAL:UInt32 = 1
public const SW_NORMAL:UInt32 = 1
public const SW_SHOWMINIMIZED:UInt32 = 2
public const SW_SHOWMAXIMIZED:UInt32 = 3
public const SW_MAXIMIZE:UInt32 = 3
public const SW_SHOWNOACTIVATE:UInt32 = 4
public const SW_SHOW:UInt32 = 5
public const SW_MINIMIZE:UInt32 = 6
public const SW_SHOWMINNOACTIVE:UInt32 = 7
public const SW_SHOWNA:UInt32 = 8
public const SW_RESTORE:UInt32 = 9
public const SW_SHOWDEFAULT:UInt32 = 10
public const SW_FORCEMINIMIZE:UInt32 = 11
public const SW_MAX:UInt32 = 11

public const SWP_NOSIZE:UInt32 = 0x0001
public const SWP_NOMOVE:UInt32 = 0x0002
public const SWP_NOZORDER:UInt32 = 0x0004
public const SWP_NOREDRAW:UInt32 = 0x0008
public const SWP_NOACTIVATE:UInt32 = 0x0010
public const SWP_FRAMECHANGED:UInt32 = 0x0020
public const SWP_SHOWWINDOW:UInt32 = 0x0040
public const SWP_HIDEWINDOW:UInt32 = 0x0080
public const SWP_NOCOPYBITS:UInt32 = 0x0100
public const SWP_NOOWNERZORDER:UInt32 = 0x0200
public const SWP_NOSENDCHANGING:UInt32 = 0x0400
public const SWP_DRAWFRAME:UInt32 = 0x0020
public const SWP_NOREPOSITION:UInt32 = 0x0200
public const SWP_DEFERERASE:UInt32 = 0x2000
public const SWP_ASYNCWINDOWPOS:UInt32 = 0x4000

public const WM_NULL:UInt32 = 0x0000
public const WM_CREATE:UInt32 = 0x0001
public const WM_DESTROY:UInt32 = 0x0002
public const WM_MOVE:UInt32 = 0x0003
public const WM_SIZE:UInt32 = 0x0005
public const WM_ACTIVATE:UInt32 = 0x0006
public const WM_SETFOCUS:UInt32 = 0x0007
public const WM_KILLFOCUS:UInt32 = 0x0008
public const WM_ENABLE:UInt32 = 0x000A
public const WM_SETREDRAW:UInt32 = 0x000B
public const WM_SETTEXT:UInt32 = 0x000C
public const WM_GETTEXT:UInt32 = 0x000D
public const WM_GETTEXTLENGTH:UInt32 = 0x000E
public const WM_PAINT:UInt32 = 0x000F
public const WM_CLOSE:UInt32 = 0x0010
public const WM_QUERYENDSESSION:UInt32 = 0x0011
public const WM_QUERYOPEN:UInt32 = 0x0013
public const WM_ENDSESSION:UInt32 = 0x0016
public const WM_QUIT:UInt32 = 0x0012
public const WM_ERASEBKGND:UInt32 = 0x0014
public const WM_SYSCOLORCHANGE:UInt32 = 0x0015
public const WM_SHOWWINDOW:UInt32 = 0x0018
public const WM_WININICHANGE:UInt32 = 0x001A
public const WM_SETTINGCHANGE:UInt32 = 0x001A
public const WM_DEVMODECHANGE:UInt32 = 0x001B
public const WM_ACTIVATEAPP:UInt32 = 0x001C
public const WM_FONTCHANGE:UInt32 = 0x001D
public const WM_TIMECHANGE:UInt32 = 0x001E
public const WM_CANCELMODE:UInt32 = 0x001F
public const WM_SETCURSOR:UInt32 = 0x0020
public const WM_MOUSEACTIVATE:UInt32 = 0x0021
public const WM_CHILDACTIVATE:UInt32 = 0x0022
public const WM_QUEUESYNC:UInt32 = 0x0023
public const WM_GETMINMAXINFO:UInt32 = 0x0024
public const WM_PAINTICON:UInt32 = 0x0026
public const WM_ICONERASEBKGND:UInt32 = 0x0027
public const WM_NEXTDLGCTL:UInt32 = 0x0028
public const WM_SPOOLERSTATUS:UInt32 = 0x002A
public const WM_DRAWITEM:UInt32 = 0x002B
public const WM_MEASUREITEM:UInt32 = 0x002C
public const WM_DELETEITEM:UInt32 = 0x002D
public const WM_VKEYTOITEM:UInt32 = 0x002E
public const WM_CHARTOITEM:UInt32 = 0x002F
public const WM_SETFONT:UInt32 = 0x0030
public const WM_GETFONT:UInt32 = 0x0031
public const WM_SETHOTKEY:UInt32 = 0x0032
public const WM_GETHOTKEY:UInt32 = 0x0033
public const WM_QUERYDRAGICON:UInt32 = 0x0037
public const WM_COMPAREITEM:UInt32 = 0x0039
public const WM_GETOBJECT:UInt32 = 0x003D
public const WM_COMPACTING:UInt32 = 0x0041
public const WM_COMMNOTIFY:UInt32 = 0x0044
public const WM_WINDOWPOSCHANGING:UInt32 = 0x0046
public const WM_WINDOWPOSCHANGED:UInt32 = 0x0047
public const WM_POWER:UInt32 = 0x0048
public const WM_COPYDATA:UInt32 = 0x004A
public const WM_CANCELJOURNAL:UInt32 = 0x004B
public const WM_NOTIFY:UInt32 = 0x004E
public const WM_INPUTLANGCHANGEREQUEST:UInt32 = 0x0050
public const WM_INPUTLANGCHANGE:UInt32 = 0x0051
public const WM_TCARD:UInt32 = 0x0052
public const WM_HELP:UInt32 = 0x0053
public const WM_USERCHANGED:UInt32 = 0x0054
public const WM_NOTIFYFORMAT:UInt32 = 0x0055
public const WM_CONTEXTMENU:UInt32 = 0x007B
public const WM_STYLECHANGING:UInt32 = 0x007C
public const WM_STYLECHANGED:UInt32 = 0x007D
public const WM_DISPLAYCHANGE:UInt32 = 0x007E
public const WM_GETICON:UInt32 = 0x007F
public const WM_SETICON:UInt32 = 0x0080
public const WM_NCCREATE:UInt32 = 0x0081
public const WM_NCDESTROY:UInt32 = 0x0082
public const WM_NCCALCSIZE:UInt32 = 0x0083
public const WM_NCHITTEST:UInt32 = 0x0084
public const WM_NCPAINT:UInt32 = 0x0085
public const WM_NCACTIVATE:UInt32 = 0x0086
public const WM_GETDLGCODE:UInt32 = 0x0087
public const WM_SYNCPAINT:UInt32 = 0x0088
public const WM_NCMOUSEMOVE:UInt32 = 0x00A0
public const WM_NCLBUTTONDOWN:UInt32 = 0x00A1
public const WM_NCLBUTTONUP:UInt32 = 0x00A2
public const WM_NCLBUTTONDBLCLK:UInt32 = 0x00A3
public const WM_NCRBUTTONDOWN:UInt32 = 0x00A4
public const WM_NCRBUTTONUP:UInt32 = 0x00A5
public const WM_NCRBUTTONDBLCLK:UInt32 = 0x00A6
public const WM_NCMBUTTONDOWN:UInt32 = 0x00A7
public const WM_NCMBUTTONUP:UInt32 = 0x00A8
public const WM_NCMBUTTONDBLCLK:UInt32 = 0x00A9
public const WM_NCXBUTTONDOWN:UInt32 = 0x00AB
public const WM_NCXBUTTONUP:UInt32 = 0x00AC
public const WM_NCXBUTTONDBLCLK:UInt32 = 0x00AD
public const WM_INPUT_DEVICE_CHANGE:UInt32 = 0x00fe
public const WM_INPUT:UInt32 = 0x00FF
//public const WM_KEYFIRST
public const WM_KEYDOWN:UInt32 = 0x0100
public const WM_KEYUP:UInt32 = 0x0101
public const WM_CHAR:UInt32 = 0x0102
public const WM_DEADCHAR:UInt32 = 0x0103
public const WM_SYSKEYDOWN:UInt32 = 0x0104
public const WM_SYSKEYUP:UInt32 = 0x0105
public const WM_SYSCHAR:UInt32 = 0x0106
public const WM_SYSDEADCHAR:UInt32 = 0x0107
public const WM_UNICHAR:UInt32 = 0x0109
//public const WM_KEYLAST
public const WM_IME_STARTCOMPOSITION:UInt32 = 0x010D
public const WM_IME_ENDCOMPOSITION:UInt32 = 0x010E
public const WM_IME_COMPOSITION:UInt32 = 0x010F
public const WM_IME_KEYLAST:UInt32 = 0x010F
public const WM_INITDIALOG:UInt32 = 0x0110
public const WM_COMMAND:UInt32 = 0x0111
public const WM_SYSCOMMAND:UInt32 = 0x0112
public const WM_TIMER:UInt32 = 0x0113
public const WM_HSCROLL:UInt32 = 0x0114
public const WM_VSCROLL:UInt32 = 0x0115
public const WM_INITMENU:UInt32 = 0x0116
public const WM_INITMENUPOPUP:UInt32 = 0x0117
public const WM_MENUSELECT:UInt32 = 0x011F
public const WM_GESTURE:UInt32 = 0x0119
public const WM_GESTURENOTIFY:UInt32 = 0x011A
public const WM_MENUCHAR:UInt32 = 0x0120
public const WM_ENTERIDLE:UInt32 = 0x0121
public const WM_MENURBUTTONUP:UInt32 = 0x0122
public const WM_MENUDRAG:UInt32 = 0x0123
public const WM_MENUGETOBJECT:UInt32 = 0x0124
public const WM_UNINITMENUPOPUP:UInt32 = 0x0125
public const WM_MENUCOMMAND:UInt32 = 0x0126
public const WM_CHANGEUISTATE:UInt32 = 0x0127
public const WM_UPDATEUISTATE:UInt32 = 0x0128
public const WM_QUERYUISTATE:UInt32 = 0x0129
public const WM_CTLCOLORMSGBOX:UInt32 = 0x0132
public const WM_CTLCOLOREDIT:UInt32 = 0x0133
public const WM_CTLCOLORLISTBOX:UInt32 = 0x0134
public const WM_CTLCOLORBTN:UInt32 = 0x0135
public const WM_CTLCOLORDLG:UInt32 = 0x0136
public const WM_CTLCOLORSCROLLBAR:UInt32 = 0x0137
public const WM_CTLCOLORSTATIC:UInt32 = 0x0138
//public const WM_MOUSEFIRST
public const WM_MOUSEMOVE:UInt32 = 0x0200
public const WM_LBUTTONDOWN:UInt32 = 0x0201
public const WM_LBUTTONUP:UInt32 = 0x0202
public const WM_LBUTTONDBLCLK:UInt32 = 0x0203
public const WM_RBUTTONDOWN:UInt32 = 0x0204
public const WM_RBUTTONUP:UInt32 = 0x0205
public const WM_RBUTTONDBLCLK:UInt32 = 0x0206
public const WM_MBUTTONDOWN:UInt32 = 0x0207
public const WM_MBUTTONUP:UInt32 = 0x0208
public const WM_MBUTTONDBLCLK:UInt32 = 0x0209
public const WM_MOUSEWHEEL:UInt32 = 0x020A
public const WM_XBUTTONDOWN:UInt32 = 0x020B
public const WM_XBUTTONUP:UInt32 = 0x020C
public const WM_XBUTTONDBLCLK:UInt32 = 0x020D
public const WM_MOUSEHWHEEL:UInt32 = 0x020e
//public const WM_MOUSELAST
public const WM_PARENTNOTIFY:UInt32 = 0x0210
public const WM_ENTERMENULOOP:UInt32 = 0x0211
public const WM_EXITMENULOOP:UInt32 = 0x0212
public const WM_NEXTMENU:UInt32 = 0x0213
public const WM_SIZING:UInt32 = 0x0214
public const WM_CAPTURECHANGED:UInt32 = 0x0215
public const WM_MOVING:UInt32 = 0x0216
public const WM_POWERBROADCAST:UInt32 = 0x0218
public const WM_DEVICECHANGE:UInt32 = 0x0219
public const WM_MDICREATE:UInt32 = 0x0220
public const WM_MDIDESTROY:UInt32 = 0x0221
public const WM_MDIACTIVATE:UInt32 = 0x0222
public const WM_MDIRESTORE:UInt32 = 0x0223
public const WM_MDINEXT:UInt32 = 0x0224
public const WM_MDIMAXIMIZE:UInt32 = 0x0225
public const WM_MDITILE:UInt32 = 0x0226
public const WM_MDICASCADE:UInt32 = 0x0227
public const WM_MDIICONARRANGE:UInt32 = 0x0228
public const WM_MDIGETACTIVE:UInt32 = 0x0229
public const WM_MDISETMENU:UInt32 = 0x0230
public const WM_ENTERSIZEMOVE:UInt32 = 0x0231
public const WM_EXITSIZEMOVE:UInt32 = 0x0232
public const WM_DROPFILES:UInt32 = 0x0233
public const WM_MDIREFRESHMENU:UInt32 = 0x0234
public const WM_POINTERDEVICECHANGE:UInt32 = 0x238
public const WM_POINTERDEVICEINRANGE:UInt32 = 0x239
public const WM_POINTERDEVICEOUTOFRANGE:UInt32 = 0x23a
public const WM_TOUCH:UInt32 = 0x0240
public const WM_NCPOINTERUPDATE:UInt32 = 0x0241
public const WM_NCPOINTERDOWN:UInt32 = 0x0242
public const WM_NCPOINTERUP:UInt32 = 0x0243
public const WM_POINTERUPDATE:UInt32 = 0x0245
public const WM_POINTERDOWN:UInt32 = 0x0246
public const WM_POINTERUP:UInt32 = 0x0247
public const WM_POINTERENTER:UInt32 = 0x0249
public const WM_POINTERLEAVE:UInt32 = 0x024a
public const WM_POINTERACTIVATE:UInt32 = 0x024b
public const WM_POINTERCAPTURECHANGED:UInt32 = 0x024c
public const WM_TOUCHHITTESTING:UInt32 = 0x024d
public const WM_POINTERWHEEL:UInt32 = 0x024e
public const WM_POINTERHWHEEL:UInt32 = 0x024f
public const DM_POINTERHITTEST:UInt32 = 0x0250
public const WM_POINTERROUTEDTO:UInt32 = 0x0251
public const WM_POINTERROUTEDAWAY:UInt32 = 0x0252
public const WM_POINTERROUTEDRELEASED:UInt32 = 0x0253
public const WM_IME_SETCONTEXT:UInt32 = 0x0281
public const WM_IME_NOTIFY:UInt32 = 0x0282
public const WM_IME_CONTROL:UInt32 = 0x0283
public const WM_IME_COMPOSITIONFULL:UInt32 = 0x0284
public const WM_IME_SELECT:UInt32 = 0x0285
public const WM_IME_CHAR:UInt32 = 0x0286
public const WM_IME_REQUEST:UInt32 = 0x0288
public const WM_IME_KEYDOWN:UInt32 = 0x0290
public const WM_IME_KEYUP:UInt32 = 0x0291
public const WM_MOUSEHOVER:UInt32 = 0x02A1
public const WM_MOUSELEAVE:UInt32 = 0x02A3
public const WM_NCMOUSEHOVER:UInt32 = 0x02A0
public const WM_NCMOUSELEAVE:UInt32 = 0x02A2
public const WM_WTSSESSION_CHANGE:UInt32 = 0x02B1
//public const WM_TABLET_FIRST
//public const WM_TABLET_LAST
public const WM_DPICHANGED:UInt32 = 0x02e0
public const WM_DPICHANGED_BEFOREPARENT:UInt32 = 0x02e2
public const WM_DPICHANGED_AFTERPARENT:UInt32 = 0x02e3
public const WM_GETDPISCALEDSIZE:UInt32 = 0x02e4
public const WM_CUT:UInt32 = 0x0300
public const WM_COPY:UInt32 = 0x0301
public const WM_PASTE:UInt32 = 0x0302
public const WM_CLEAR:UInt32 = 0x0303
public const WM_UNDO:UInt32 = 0x0304
public const WM_RENDERFORMAT:UInt32 = 0x0305
public const WM_RENDERALLFORMATS:UInt32 = 0x0306
public const WM_DESTROYCLIPBOARD:UInt32 = 0x0307
public const WM_DRAWCLIPBOARD:UInt32 = 0x0308
public const WM_PAINTCLIPBOARD:UInt32 = 0x0309
public const WM_VSCROLLCLIPBOARD:UInt32 = 0x030A
public const WM_SIZECLIPBOARD:UInt32 = 0x030B
public const WM_ASKCBFORMATNAME:UInt32 = 0x030C
public const WM_CHANGECBCHAIN:UInt32 = 0x030D
public const WM_HSCROLLCLIPBOARD:UInt32 = 0x030E
public const WM_QUERYNEWPALETTE:UInt32 = 0x030F
public const WM_PALETTEISCHANGING:UInt32 = 0x0310
public const WM_PALETTECHANGED:UInt32 = 0x0311
public const WM_HOTKEY:UInt32 = 0x0312
public const WM_PRINT:UInt32 = 0x0317
public const WM_PRINTCLIENT:UInt32 = 0x0318
public const WM_APPCOMMAND:UInt32 = 0x0319
public const WM_THEMECHANGED:UInt32 = 0x031A
public const WM_CLIPBOARDUPDATE:UInt32 = 0x031d
public const WM_DWMCOMPOSITIONCHANGED:UInt32 = 0x031e
public const WM_DWMNCRENDERINGCHANGED:UInt32 = 0x031f
public const WM_DWMCOLORIZATIONCOLORCHANGED:UInt32 = 0x0320
public const WM_DWMWINDOWMAXIMIZEDCHANGE:UInt32 = 0x0321
public const WM_DWMSENDICONICTHUMBNAIL:UInt32 = 0x0323
public const WM_DWMSENDICONICLIVEPREVIEWBITMAP:UInt32 = 0x0326
public const WM_GETTITLEBARINFOEX:UInt32 = 0x033f

public const WM_HANDHELDFIRST:UInt32 = 0x0358
public const WM_HANDHELDLAST:UInt32 = 0x035F
public const WM_AFXFIRST:UInt32 = 0x0360
public const WM_AFXLAST:UInt32 = 0x037F
public const WM_PENWINFIRST:UInt32 = 0x0380
public const WM_PENWINLAST:UInt32 = 0x038F
public const WM_APP:UInt32 = 0x8000
public const WM_USER:UInt32 = 0x0400


public const ICON_SMALL:UInt32 = 0
public const ICON_BIG:UInt32 = 1
public const ICON_SMALL2:UInt32 = 2


public const WS_OVERLAPPED:UInt32 = 0x00000000
public const WS_POPUP:UInt32 = 0x80000000
public const WS_CHILD:UInt32 = 0x40000000
public const WS_MINIMIZE:UInt32 = 0x20000000
public const WS_VISIBLE:UInt32 = 0x10000000
public const WS_DISABLED:UInt32 = 0x08000000
public const WS_CLIPSIBLINGS:UInt32 = 0x04000000
public const WS_CLIPCHILDREN:UInt32 = 0x02000000
public const WS_MAXIMIZE:UInt32 = 0x01000000
public const WS_CAPTION:UInt32 = 0x00C00000
public const WS_BORDER:UInt32 = 0x00800000
public const WS_DLGFRAME:UInt32 = 0x00400000
public const WS_VSCROLL:UInt32 = 0x00200000
public const WS_HSCROLL:UInt32 = 0x00100000
public const WS_SYSMENU:UInt32 = 0x00080000
public const WS_THICKFRAME:UInt32 = 0x00040000
public const WS_GROUP:UInt32 = 0x00020000
public const WS_TABSTOP:UInt32 = 0x00010000
public const WS_MINIMIZEBOX:UInt32 = 0x00020000
public const WS_MAXIMIZEBOX:UInt32 = 0x00010000
public const WS_TILED:UInt32 = WS_OVERLAPPED
public const WS_ICONIC:UInt32 = WS_MINIMIZE
public const WS_SIZEBOX:UInt32 = WS_THICKFRAME
public const WS_OVERLAPPEDWINDOW:UInt32 = (WS_OVERLAPPED | WS_CAPTION | WS_SYSMENU | WS_THICKFRAME | WS_MINIMIZEBOX | WS_MAXIMIZEBOX)
public const WS_TILEDWINDOW:UInt32 = WS_OVERLAPPEDWINDOW
public const WS_POPUPWINDOW:UInt32 = (WS_POPUP | WS_BORDER | WS_SYSMENU)
public const WS_CHILDWINDOW:UInt32 = (WS_CHILD)


public const WS_EX_DLGMODALFRAME:UInt32 = 0x00000001
public const WS_EX_NOPARENTNOTIFY:UInt32 = 0x00000004
public const WS_EX_TOPMOST:UInt32 = 0x00000008
public const WS_EX_ACCEPTFILES:UInt32 = 0x00000010
public const WS_EX_TRANSPARENT:UInt32 = 0x00000020
public const WS_EX_MDICHILD:UInt32 = 0x00000040
public const WS_EX_TOOLWINDOW:UInt32 = 0x00000080
public const WS_EX_WINDOWEDGE:UInt32 = 0x00000100
public const WS_EX_CLIENTEDGE:UInt32 = 0x00000200
public const WS_EX_CONTEXTHELP:UInt32 = 0x00000400
public const WS_EX_RIGHT:UInt32 = 0x00001000
public const WS_EX_LEFT:UInt32 = 0x00000000
public const WS_EX_RTLREADING:UInt32 = 0x00002000
public const WS_EX_LTRREADING:UInt32 = 0x00000000
public const WS_EX_LEFTSCROLLBAR:UInt32 = 0x00004000
public const WS_EX_RIGHTSCROLLBAR:UInt32 = 0x00000000
public const WS_EX_CONTROLPARENT:UInt32 = 0x00010000
public const WS_EX_STATICEDGE:UInt32 = 0x00020000
public const WS_EX_APPWINDOW:UInt32 = 0x00040000
public const WS_EX_OVERLAPPEDWINDOW:UInt32 = (WS_EX_WINDOWEDGE | WS_EX_CLIENTEDGE)
public const WS_EX_PALETTEWINDOW:UInt32 = (WS_EX_WINDOWEDGE | WS_EX_TOOLWINDOW | WS_EX_TOPMOST)
public const WS_EX_LAYERED:UInt32 = 0x00080000
public const WS_EX_NOINHERITLAYOUT:UInt32 = 0x00100000
public const WS_EX_NOREDIRECTIONBITMAP:UInt32 = 0x00200000
public const WS_EX_LAYOUTRTL:UInt32 = 0x00400000
public const WS_EX_COMPOSITED:UInt32 = 0x02000000
public const WS_EX_NOACTIVATE:UInt32 = 0x08000000

public const IMAGE_BITMAP:UInt32 = 0
public const IMAGE_ICON:UInt32 = 1
public const IMAGE_CURSOR:UInt32 = 2
public const IMAGE_ENHMETAFILE:UInt32 = 3

public const LR_DEFAULTCOLOR:UInt32 = 0x0000
public const LR_MONOCHROME:UInt32 = 0x0001
public const LR_COLOR:UInt32 = 0x0002
public const LR_COPYRETURNORG:UInt32 = 0x0004
public const LR_COPYDELETEORG:UInt32 = 0x0008
public const LR_LOADFROMFILE:UInt32 = 0x0010
public const LR_LOADTRANSPARENT:UInt32 = 0x0020
public const LR_DEFAULTSIZE:UInt32 = 0x0040
public const LR_VGACOLOR:UInt32 = 0x0080
public const LR_LOADMAP3DCOLORS:UInt32 = 0x1000
public const LR_CREATEDIBSECTION:UInt32 = 0x2000
public const LR_COPYFROMRESOURCE:UInt32 = 0x4000
public const LR_SHARED:UInt32 = 0x8000

public const DLGC_WANTARROWS:UInt32 =  0x0001
public const DLGC_WANTTAB:UInt32 =  0x0002
public const DLGC_WANTALLKEYS:UInt32 =  0x0004
public const DLGC_WANTMESSAGE:UInt32 =  0x0004
public const DLGC_HASSETSEL:UInt32 =  0x0008
public const DLGC_DEFPUSHBUTTON:UInt32 =  0x0010
public const DLGC_UNDEFPUSHBUTTON:UInt32 =  0x0020
public const DLGC_RADIOBUTTON:UInt32 =  0x0040
public const DLGC_WANTCHARS:UInt32 =  0x0080
public const DLGC_STATIC:UInt32 =  0x0100
public const DLGC_BUTTON:UInt32 =  0x2000

public const VK_LBUTTON:UInt32 = 0x01
public const VK_RBUTTON:UInt32 = 0x02
public const VK_CANCEL:UInt32 = 0x03
public const VK_MBUTTON:UInt32 = 0x04
public const VK_XBUTTON1:UInt32 = 0x05
public const VK_XBUTTON2:UInt32 = 0x06
public const VK_BACK:UInt32 = 0x08
public const VK_TAB:UInt32 = 0x09
public const VK_CLEAR:UInt32 = 0x0C
public const VK_RETURN:UInt32 = 0x0D
public const VK_SHIFT:UInt32 = 0x10
public const VK_CONTROL:UInt32 = 0x11
public const VK_MENU:UInt32 = 0x12
public const VK_PAUSE:UInt32 = 0x13
public const VK_CAPITAL:UInt32 = 0x14
public const VK_KANA:UInt32 = 0x15
public const VK_HANGEUL:UInt32 = 0x15
public const VK_HANGUL:UInt32 = 0x15
public const VK_IME_ON:UInt32 = 0x16
public const VK_JUNJA:UInt32 = 0x17
public const VK_FINAL:UInt32 = 0x18
public const VK_HANJA:UInt32 = 0x19
public const VK_KANJI:UInt32 = 0x19
public const VK_IME_OFF:UInt32 = 0x1A
public const VK_ESCAPE:UInt32 = 0x1B
public const VK_CONVERT:UInt32 = 0x1C
public const VK_NONCONVERT:UInt32 = 0x1D
public const VK_ACCEPT:UInt32 = 0x1E
public const VK_MODECHANGE:UInt32 = 0x1F
public const VK_SPACE:UInt32 = 0x20
public const VK_PRIOR:UInt32 = 0x21
public const VK_NEXT:UInt32 = 0x22
public const VK_END:UInt32 = 0x23
public const VK_HOME:UInt32 = 0x24
public const VK_LEFT:UInt32 = 0x25
public const VK_UP:UInt32 = 0x26
public const VK_RIGHT:UInt32 = 0x27
public const VK_DOWN:UInt32 = 0x28
public const VK_SELECT:UInt32 = 0x29
public const VK_PRINT:UInt32 = 0x2A
public const VK_EXECUTE:UInt32 = 0x2B
public const VK_SNAPSHOT:UInt32 = 0x2C
public const VK_INSERT:UInt32 = 0x2D
public const VK_DELETE:UInt32 = 0x2E
public const VK_HELP:UInt32 = 0x2F
public const VK_LWIN:UInt32 = 0x5B
public const VK_RWIN:UInt32 = 0x5C
public const VK_APPS:UInt32 = 0x5D
public const VK_SLEEP:UInt32 = 0x5F
public const VK_NUMPAD0:UInt32 = 0x60
public const VK_NUMPAD1:UInt32 = 0x61
public const VK_NUMPAD2:UInt32 = 0x62
public const VK_NUMPAD3:UInt32 = 0x63
public const VK_NUMPAD4:UInt32 = 0x64
public const VK_NUMPAD5:UInt32 = 0x65
public const VK_NUMPAD6:UInt32 = 0x66
public const VK_NUMPAD7:UInt32 = 0x67
public const VK_NUMPAD8:UInt32 = 0x68
public const VK_NUMPAD9:UInt32 = 0x69
public const VK_MULTIPLY:UInt32 = 0x6A
public const VK_ADD:UInt32 = 0x6B
public const VK_SEPARATOR:UInt32 = 0x6C
public const VK_SUBTRACT:UInt32 = 0x6D
public const VK_DECIMAL:UInt32 = 0x6E
public const VK_DIVIDE:UInt32 = 0x6F
public const VK_F1:UInt32 = 0x70
public const VK_F2:UInt32 = 0x71
public const VK_F3:UInt32 = 0x72
public const VK_F4:UInt32 = 0x73
public const VK_F5:UInt32 = 0x74
public const VK_F6:UInt32 = 0x75
public const VK_F7:UInt32 = 0x76
public const VK_F8:UInt32 = 0x77
public const VK_F9:UInt32 = 0x78
public const VK_F10:UInt32 = 0x79
public const VK_F11:UInt32 = 0x7A
public const VK_F12:UInt32 = 0x7B
public const VK_F13:UInt32 = 0x7C
public const VK_F14:UInt32 = 0x7D
public const VK_F15:UInt32 = 0x7E
public const VK_F16:UInt32 = 0x7F
public const VK_F17:UInt32 = 0x80
public const VK_F18:UInt32 = 0x81
public const VK_F19:UInt32 = 0x82
public const VK_F20:UInt32 = 0x83
public const VK_F21:UInt32 = 0x84
public const VK_F22:UInt32 = 0x85
public const VK_F23:UInt32 = 0x86
public const VK_F24:UInt32 = 0x87
public const VK_NAVIGATION_VIEW:UInt32 = 0x88
public const VK_NAVIGATION_MENU:UInt32 = 0x89
public const VK_NAVIGATION_UP:UInt32 = 0x8A
public const VK_NAVIGATION_DOWN:UInt32 = 0x8B
public const VK_NAVIGATION_LEFT:UInt32 = 0x8C
public const VK_NAVIGATION_RIGHT:UInt32 = 0x8D
public const VK_NAVIGATION_ACCEPT:UInt32 = 0x8E
public const VK_NAVIGATION_CANCEL:UInt32 = 0x8F
public const VK_NUMLOCK:UInt32 = 0x90
public const VK_SCROLL:UInt32 = 0x91
public const VK_OEM_NEC_EQUAL:UInt32 = 0x92
public const VK_OEM_FJ_JISHO:UInt32 = 0x92
public const VK_OEM_FJ_MASSHOU:UInt32 = 0x93
public const VK_OEM_FJ_TOUROKU:UInt32 = 0x94
public const VK_OEM_FJ_LOYA:UInt32 = 0x95
public const VK_OEM_FJ_ROYA:UInt32 = 0x96
public const VK_LSHIFT:UInt32 = 0xA0
public const VK_RSHIFT:UInt32 = 0xA1
public const VK_LCONTROL:UInt32 = 0xA2
public const VK_RCONTROL:UInt32 = 0xA3
public const VK_LMENU:UInt32 = 0xA4
public const VK_RMENU:UInt32 = 0xA5
public const VK_BROWSER_BACK:UInt32 = 0xA6
public const VK_BROWSER_FORWARD:UInt32 = 0xA7
public const VK_BROWSER_REFRESH:UInt32 = 0xA8
public const VK_BROWSER_STOP:UInt32 = 0xA9
public const VK_BROWSER_SEARCH:UInt32 = 0xAA
public const VK_BROWSER_FAVORITES:UInt32 = 0xAB
public const VK_BROWSER_HOME:UInt32 = 0xAC
public const VK_VOLUME_MUTE:UInt32 = 0xAD
public const VK_VOLUME_DOWN:UInt32 = 0xAE
public const VK_VOLUME_UP:UInt32 = 0xAF
public const VK_MEDIA_NEXT_TRACK:UInt32 = 0xB0
public const VK_MEDIA_PREV_TRACK:UInt32 = 0xB1
public const VK_MEDIA_STOP:UInt32 = 0xB2
public const VK_MEDIA_PLAY_PAUSE:UInt32 = 0xB3
public const VK_LAUNCH_MAIL:UInt32 = 0xB4
public const VK_LAUNCH_MEDIA_SELECT:UInt32 = 0xB5
public const VK_LAUNCH_APP1:UInt32 = 0xB6
public const VK_LAUNCH_APP2:UInt32 = 0xB7
public const VK_OEM_1:UInt32 = 0xBA
public const VK_OEM_PLUS:UInt32 = 0xBB
public const VK_OEM_COMMA:UInt32 = 0xBC
public const VK_OEM_MINUS:UInt32 = 0xBD
public const VK_OEM_PERIOD:UInt32 = 0xBE
public const VK_OEM_2:UInt32 = 0xBF
public const VK_OEM_3:UInt32 = 0xC0
public const VK_GAMEPAD_A:UInt32 = 0xC3
public const VK_GAMEPAD_B:UInt32 = 0xC4
public const VK_GAMEPAD_X:UInt32 = 0xC5
public const VK_GAMEPAD_Y:UInt32 = 0xC6
public const VK_GAMEPAD_RIGHT_SHOULDER:UInt32 = 0xC7
public const VK_GAMEPAD_LEFT_SHOULDER:UInt32 = 0xC8
public const VK_GAMEPAD_LEFT_TRIGGER:UInt32 = 0xC9
public const VK_GAMEPAD_RIGHT_TRIGGER:UInt32 = 0xCA
public const VK_GAMEPAD_DPAD_UP:UInt32 = 0xCB
public const VK_GAMEPAD_DPAD_DOWN:UInt32 = 0xCC
public const VK_GAMEPAD_DPAD_LEFT:UInt32 = 0xCD
public const VK_GAMEPAD_DPAD_RIGHT:UInt32 = 0xCE
public const VK_GAMEPAD_MENU:UInt32 = 0xCF
public const VK_GAMEPAD_VIEW:UInt32 = 0xD0
public const VK_GAMEPAD_LEFT_THUMBSTICK_BUTTON:UInt32 = 0xD1
public const VK_GAMEPAD_RIGHT_THUMBSTICK_BUTTON:UInt32 = 0xD2
public const VK_GAMEPAD_LEFT_THUMBSTICK_UP:UInt32 = 0xD3
public const VK_GAMEPAD_LEFT_THUMBSTICK_DOWN:UInt32 = 0xD4
public const VK_GAMEPAD_LEFT_THUMBSTICK_RIGHT:UInt32 = 0xD5
public const VK_GAMEPAD_LEFT_THUMBSTICK_LEFT:UInt32 = 0xD6
public const VK_GAMEPAD_RIGHT_THUMBSTICK_UP:UInt32 = 0xD7
public const VK_GAMEPAD_RIGHT_THUMBSTICK_DOWN:UInt32 = 0xD8
public const VK_GAMEPAD_RIGHT_THUMBSTICK_RIGHT:UInt32 = 0xD9
public const VK_GAMEPAD_RIGHT_THUMBSTICK_LEFT:UInt32 = 0xDA
public const VK_OEM_4:UInt32 = 0xDB
public const VK_OEM_5:UInt32 = 0xDC
public const VK_OEM_6:UInt32 = 0xDD
public const VK_OEM_7:UInt32 = 0xDE
public const VK_OEM_8:UInt32 = 0xDF
public const VK_OEM_AX:UInt32 = 0xE1
public const VK_OEM_102:UInt32 = 0xE2
public const VK_ICO_HELP:UInt32 = 0xE3
public const VK_ICO_00:UInt32 = 0xE4
public const VK_PROCESSKEY:UInt32 = 0xE5
public const VK_ICO_CLEAR:UInt32 = 0xE6
public const VK_PACKET:UInt32 = 0xE7
public const VK_OEM_RESET:UInt32 = 0xE9
public const VK_OEM_JUMP:UInt32 = 0xEA
public const VK_OEM_PA1:UInt32 = 0xEB
public const VK_OEM_PA2:UInt32 = 0xEC
public const VK_OEM_PA3:UInt32 = 0xED
public const VK_OEM_WSCTRL:UInt32 = 0xEE
public const VK_OEM_CUSEL:UInt32 = 0xEF
public const VK_OEM_ATTN:UInt32 = 0xF0
public const VK_OEM_FINISH:UInt32 = 0xF1
public const VK_OEM_COPY:UInt32 = 0xF2
public const VK_OEM_AUTO:UInt32 = 0xF3
public const VK_OEM_ENLW:UInt32 = 0xF4
public const VK_OEM_BACKTAB:UInt32 = 0xF5
public const VK_ATTN:UInt32 = 0xF6
public const VK_CRSEL:UInt32 = 0xF7
public const VK_EXSEL:UInt32 = 0xF8
public const VK_EREOF:UInt32 = 0xF9
public const VK_PLAY:UInt32 = 0xFA
public const VK_ZOOM:UInt32 = 0xFB
public const VK_NONAME:UInt32 = 0xFC
public const VK_PA1:UInt32 = 0xFD
public const VK_OEM_CLEAR:UInt32 = 0xFE


public const SPI_GETBEEP:UInt32 = 0x0001
public const SPI_SETBEEP:UInt32 = 0x0002
public const SPI_GETMOUSE:UInt32 = 0x0003
public const SPI_SETMOUSE:UInt32 = 0x0004
public const SPI_GETBORDER:UInt32 = 0x0005
public const SPI_SETBORDER:UInt32 = 0x0006
public const SPI_GETKEYBOARDSPEED:UInt32 = 0x000A
public const SPI_SETKEYBOARDSPEED:UInt32 = 0x000B
public const SPI_LANGDRIVER:UInt32 = 0x000C
public const SPI_ICONHORIZONTALSPACING:UInt32 = 0x000D
public const SPI_GETSCREENSAVETIMEOUT:UInt32 = 0x000E
public const SPI_SETSCREENSAVETIMEOUT:UInt32 = 0x000F
public const SPI_GETSCREENSAVEACTIVE:UInt32 = 0x0010
public const SPI_SETSCREENSAVEACTIVE:UInt32 = 0x0011
public const SPI_GETGRIDGRANULARITY:UInt32 = 0x0012
public const SPI_SETGRIDGRANULARITY:UInt32 = 0x0013
public const SPI_SETDESKWALLPAPER:UInt32 = 0x0014
public const SPI_SETDESKPATTERN:UInt32 = 0x0015
public const SPI_GETKEYBOARDDELAY:UInt32 = 0x0016
public const SPI_SETKEYBOARDDELAY:UInt32 = 0x0017
public const SPI_ICONVERTICALSPACING:UInt32 = 0x0018
public const SPI_GETICONTITLEWRAP:UInt32 = 0x0019
public const SPI_SETICONTITLEWRAP:UInt32 = 0x001A
public const SPI_GETMENUDROPALIGNMENT:UInt32 = 0x001B
public const SPI_SETMENUDROPALIGNMENT:UInt32 = 0x001C
public const SPI_SETDOUBLECLKWIDTH:UInt32 = 0x001D
public const SPI_SETDOUBLECLKHEIGHT:UInt32 = 0x001E
public const SPI_GETICONTITLELOGFONT:UInt32 = 0x001F
public const SPI_SETDOUBLECLICKTIME:UInt32 = 0x0020
public const SPI_SETMOUSEBUTTONSWAP:UInt32 = 0x0021
public const SPI_SETICONTITLELOGFONT:UInt32 = 0x0022
public const SPI_GETFASTTASKSWITCH:UInt32 = 0x0023
public const SPI_SETFASTTASKSWITCH:UInt32 = 0x0024
public const SPI_SETDRAGFULLWINDOWS:UInt32 = 0x0025
public const SPI_GETDRAGFULLWINDOWS:UInt32 = 0x0026
public const SPI_GETNONCLIENTMETRICS:UInt32 = 0x0029
public const SPI_SETNONCLIENTMETRICS:UInt32 = 0x002A
public const SPI_GETMINIMIZEDMETRICS:UInt32 = 0x002B
public const SPI_SETMINIMIZEDMETRICS:UInt32 = 0x002C
public const SPI_GETICONMETRICS:UInt32 = 0x002D
public const SPI_SETICONMETRICS:UInt32 = 0x002E
public const SPI_SETWORKAREA:UInt32 = 0x002F
public const SPI_GETWORKAREA:UInt32 = 0x0030
public const SPI_SETPENWINDOWS:UInt32 = 0x0031
public const SPI_GETHIGHCONTRAST:UInt32 = 0x0042
public const SPI_SETHIGHCONTRAST:UInt32 = 0x0043
public const SPI_GETKEYBOARDPREF:UInt32 = 0x0044
public const SPI_SETKEYBOARDPREF:UInt32 = 0x0045
public const SPI_GETSCREENREADER:UInt32 = 0x0046
public const SPI_SETSCREENREADER:UInt32 = 0x0047
public const SPI_GETANIMATION:UInt32 = 0x0048
public const SPI_SETANIMATION:UInt32 = 0x0049
public const SPI_GETFONTSMOOTHING:UInt32 = 0x004A
public const SPI_SETFONTSMOOTHING:UInt32 = 0x004B
public const SPI_SETDRAGWIDTH:UInt32 = 0x004C
public const SPI_SETDRAGHEIGHT:UInt32 = 0x004D
public const SPI_SETHANDHELD:UInt32 = 0x004E
public const SPI_GETLOWPOWERTIMEOUT:UInt32 = 0x004F
public const SPI_GETPOWEROFFTIMEOUT:UInt32 = 0x0050
public const SPI_SETLOWPOWERTIMEOUT:UInt32 = 0x0051
public const SPI_SETPOWEROFFTIMEOUT:UInt32 = 0x0052
public const SPI_GETLOWPOWERACTIVE:UInt32 = 0x0053
public const SPI_GETPOWEROFFACTIVE:UInt32 = 0x0054
public const SPI_SETLOWPOWERACTIVE:UInt32 = 0x0055
public const SPI_SETPOWEROFFACTIVE:UInt32 = 0x0056
public const SPI_SETCURSORS:UInt32 = 0x0057
public const SPI_SETICONS:UInt32 = 0x0058
public const SPI_GETDEFAULTINPUTLANG:UInt32 = 0x0059
public const SPI_SETDEFAULTINPUTLANG:UInt32 = 0x005A
public const SPI_SETLANGTOGGLE:UInt32 = 0x005B
public const SPI_GETWINDOWSEXTENSION:UInt32 = 0x005C
public const SPI_SETMOUSETRAILS:UInt32 = 0x005D
public const SPI_GETMOUSETRAILS:UInt32 = 0x005E
public const SPI_SETSCREENSAVERRUNNING:UInt32 = 0x0061
public const SPI_SCREENSAVERRUNNING:UInt32 = SPI_SETSCREENSAVERRUNNING
public const SPI_GETFILTERKEYS:UInt32 = 0x0032
public const SPI_SETFILTERKEYS:UInt32 = 0x0033
public const SPI_GETTOGGLEKEYS:UInt32 = 0x0034
public const SPI_SETTOGGLEKEYS:UInt32 = 0x0035
public const SPI_GETMOUSEKEYS:UInt32 = 0x0036
public const SPI_SETMOUSEKEYS:UInt32 = 0x0037
public const SPI_GETSHOWSOUNDS:UInt32 = 0x0038
public const SPI_SETSHOWSOUNDS:UInt32 = 0x0039
public const SPI_GETSTICKYKEYS:UInt32 = 0x003A
public const SPI_SETSTICKYKEYS:UInt32 = 0x003B
public const SPI_GETACCESSTIMEOUT:UInt32 = 0x003C
public const SPI_SETACCESSTIMEOUT:UInt32 = 0x003D
public const SPI_GETSERIALKEYS:UInt32 = 0x003E
public const SPI_SETSERIALKEYS:UInt32 = 0x003F
public const SPI_GETSOUNDSENTRY:UInt32 = 0x0040
public const SPI_SETSOUNDSENTRY:UInt32 = 0x0041
public const SPI_GETSNAPTODEFBUTTON:UInt32 = 0x005F
public const SPI_SETSNAPTODEFBUTTON:UInt32 = 0x0060
public const SPI_GETMOUSEHOVERWIDTH:UInt32 = 0x0062
public const SPI_SETMOUSEHOVERWIDTH:UInt32 = 0x0063
public const SPI_GETMOUSEHOVERHEIGHT:UInt32 = 0x0064
public const SPI_SETMOUSEHOVERHEIGHT:UInt32 = 0x0065
public const SPI_GETMOUSEHOVERTIME:UInt32 = 0x0066
public const SPI_SETMOUSEHOVERTIME:UInt32 = 0x0067
public const SPI_GETWHEELSCROLLLINES:UInt32 = 0x0068
public const SPI_SETWHEELSCROLLLINES:UInt32 = 0x0069
public const SPI_GETMENUSHOWDELAY:UInt32 = 0x006A
public const SPI_SETMENUSHOWDELAY:UInt32 = 0x006B
public const SPI_GETWHEELSCROLLCHARS:UInt32 = 0x006C
public const SPI_SETWHEELSCROLLCHARS:UInt32 = 0x006D
public const SPI_GETSHOWIMEUI:UInt32 = 0x006E
public const SPI_SETSHOWIMEUI:UInt32 = 0x006F
public const SPI_GETMOUSESPEED:UInt32 = 0x0070
public const SPI_SETMOUSESPEED:UInt32 = 0x0071
public const SPI_GETSCREENSAVERRUNNING:UInt32 = 0x0072
public const SPI_GETDESKWALLPAPER:UInt32 = 0x0073
public const SPI_GETAUDIODESCRIPTION:UInt32 = 0x0074
public const SPI_SETAUDIODESCRIPTION:UInt32 = 0x0075
public const SPI_GETSCREENSAVESECURE:UInt32 = 0x0076
public const SPI_SETSCREENSAVESECURE:UInt32 = 0x0077
public const SPI_GETHUNGAPPTIMEOUT:UInt32 = 0x0078
public const SPI_SETHUNGAPPTIMEOUT:UInt32 = 0x0079
public const SPI_GETWAITTOKILLTIMEOUT:UInt32 = 0x007a
public const SPI_SETWAITTOKILLTIMEOUT:UInt32 = 0x007b
public const SPI_GETWAITTOKILLSERVICETIMEOUT:UInt32 = 0x007c
public const SPI_SETWAITTOKILLSERVICETIMEOUT:UInt32 = 0x007d
public const SPI_GETMOUSEDOCKTHRESHOLD:UInt32 = 0x007e
public const SPI_SETMOUSEDOCKTHRESHOLD:UInt32 = 0x007f
public const SPI_GETPENDOCKTHRESHOLD:UInt32 = 0x0080
public const SPI_SETPENDOCKTHRESHOLD:UInt32 = 0x0081
public const SPI_GETWINARRANGING:UInt32 = 0x0082
public const SPI_SETWINARRANGING:UInt32 = 0x0083
public const SPI_GETMOUSEDRAGOUTTHRESHOLD:UInt32 = 0x0084
public const SPI_SETMOUSEDRAGOUTTHRESHOLD:UInt32 = 0x0085
public const SPI_GETPENDRAGOUTTHRESHOLD:UInt32 = 0x0086
public const SPI_SETPENDRAGOUTTHRESHOLD:UInt32 = 0x0087
public const SPI_GETMOUSESIDEMOVETHRESHOLD:UInt32 = 0x0088
public const SPI_SETMOUSESIDEMOVETHRESHOLD:UInt32 = 0x0089
public const SPI_GETPENSIDEMOVETHRESHOLD:UInt32 = 0x008a
public const SPI_SETPENSIDEMOVETHRESHOLD:UInt32 = 0x008b
public const SPI_GETDRAGFROMMAXIMIZE:UInt32 = 0x008c
public const SPI_SETDRAGFROMMAXIMIZE:UInt32 = 0x008d
public const SPI_GETSNAPSIZING:UInt32 = 0x008e
public const SPI_SETSNAPSIZING:UInt32 = 0x008f
public const SPI_GETDOCKMOVING:UInt32 = 0x0090
public const SPI_SETDOCKMOVING:UInt32 = 0x0091
public const SPI_GETTOUCHPREDICTIONPARAMETERS:UInt32 = 0x009c
public const SPI_SETTOUCHPREDICTIONPARAMETERS:UInt32 = 0x009d
public const SPI_GETLOGICALDPIOVERRIDE:UInt32 = 0x009e
public const SPI_SETLOGICALDPIOVERRIDE:UInt32 = 0x009f
public const SPI_GETMOUSECORNERCLIPLENGTH:UInt32 = 0x00a0
public const SPI_SETMOUSECORNERCLIPLENGTH:UInt32 = 0x00a1
public const SPI_GETMENURECT:UInt32 = 0x00a2
public const SPI_SETMENURECT:UInt32 = 0x00a3
public const SPI_GETACTIVEWINDOWTRACKING:UInt32 = 0x1000
public const SPI_SETACTIVEWINDOWTRACKING:UInt32 = 0x1001
public const SPI_GETMENUANIMATION:UInt32 = 0x1002
public const SPI_SETMENUANIMATION:UInt32 = 0x1003
public const SPI_GETCOMBOBOXANIMATION:UInt32 = 0x1004
public const SPI_SETCOMBOBOXANIMATION:UInt32 = 0x1005
public const SPI_GETLISTBOXSMOOTHSCROLLING:UInt32 = 0x1006
public const SPI_SETLISTBOXSMOOTHSCROLLING:UInt32 = 0x1007
public const SPI_GETGRADIENTCAPTIONS:UInt32 = 0x1008
public const SPI_SETGRADIENTCAPTIONS:UInt32 = 0x1009
public const SPI_GETKEYBOARDCUES:UInt32 = 0x100A
public const SPI_SETKEYBOARDCUES:UInt32 = 0x100B
public const SPI_GETMENUUNDERLINES:UInt32 = SPI_GETKEYBOARDCUES
public const SPI_SETMENUUNDERLINES:UInt32 = SPI_SETKEYBOARDCUES
public const SPI_GETACTIVEWNDTRKZORDER:UInt32 = 0x100C
public const SPI_SETACTIVEWNDTRKZORDER:UInt32 = 0x100D
public const SPI_GETHOTTRACKING:UInt32 = 0x100E
public const SPI_SETHOTTRACKING:UInt32 = 0x100F
public const SPI_GETMENUFADE:UInt32 = 0x1012
public const SPI_SETMENUFADE:UInt32 = 0x1013
public const SPI_GETSELECTIONFADE:UInt32 = 0x1014
public const SPI_SETSELECTIONFADE:UInt32 = 0x1015
public const SPI_GETTOOLTIPANIMATION:UInt32 = 0x1016
public const SPI_SETTOOLTIPANIMATION:UInt32 = 0x1017
public const SPI_GETTOOLTIPFADE:UInt32 = 0x1018
public const SPI_SETTOOLTIPFADE:UInt32 = 0x1019
public const SPI_GETCURSORSHADOW:UInt32 = 0x101A
public const SPI_SETCURSORSHADOW:UInt32 = 0x101B
public const SPI_GETMOUSESONAR:UInt32 = 0x101C
public const SPI_SETMOUSESONAR:UInt32 = 0x101D
public const SPI_GETMOUSECLICKLOCK:UInt32 = 0x101E
public const SPI_SETMOUSECLICKLOCK:UInt32 = 0x101F
public const SPI_GETMOUSEVANISH:UInt32 = 0x1020
public const SPI_SETMOUSEVANISH:UInt32 = 0x1021
public const SPI_GETFLATMENU:UInt32 = 0x1022
public const SPI_SETFLATMENU:UInt32 = 0x1023
public const SPI_GETDROPSHADOW:UInt32 = 0x1024
public const SPI_SETDROPSHADOW:UInt32 = 0x1025
public const SPI_GETBLOCKSENDINPUTRESETS:UInt32 = 0x1026
public const SPI_SETBLOCKSENDINPUTRESETS:UInt32 = 0x1027
public const SPI_GETUIEFFECTS:UInt32 = 0x103E
public const SPI_SETUIEFFECTS:UInt32 = 0x103F
public const SPI_GETDISABLEOVERLAPPEDCONTENT:UInt32 = 0x1040
public const SPI_SETDISABLEOVERLAPPEDCONTENT:UInt32 = 0x1041
public const SPI_GETCLIENTAREAANIMATION:UInt32 = 0x1042
public const SPI_SETCLIENTAREAANIMATION:UInt32 = 0x1043
public const SPI_GETCLEARTYPE:UInt32 = 0x1048
public const SPI_SETCLEARTYPE:UInt32 = 0x1049
public const SPI_GETSPEECHRECOGNITION:UInt32 = 0x104a
public const SPI_SETSPEECHRECOGNITION:UInt32 = 0x104b
public const SPI_GETCARETBROWSING:UInt32 = 0x104c
public const SPI_SETCARETBROWSING:UInt32 = 0x104d
public const SPI_GETTHREADLOCALINPUTSETTINGS:UInt32 = 0x104e
public const SPI_SETTHREADLOCALINPUTSETTINGS:UInt32 = 0x104f
public const SPI_GETSYSTEMLANGUAGEBAR:UInt32 = 0x1050
public const SPI_SETSYSTEMLANGUAGEBAR:UInt32 = 0x1051
public const SPI_GETFOREGROUNDLOCKTIMEOUT:UInt32 = 0x2000
public const SPI_SETFOREGROUNDLOCKTIMEOUT:UInt32 = 0x2001
public const SPI_GETACTIVEWNDTRKTIMEOUT:UInt32 = 0x2002
public const SPI_SETACTIVEWNDTRKTIMEOUT:UInt32 = 0x2003
public const SPI_GETFOREGROUNDFLASHCOUNT:UInt32 = 0x2004
public const SPI_SETFOREGROUNDFLASHCOUNT:UInt32 = 0x2005
public const SPI_GETCARETWIDTH:UInt32 = 0x2006
public const SPI_SETCARETWIDTH:UInt32 = 0x2007
public const SPI_GETMOUSECLICKLOCKTIME:UInt32 = 0x2008
public const SPI_SETMOUSECLICKLOCKTIME:UInt32 = 0x2009
public const SPI_GETFONTSMOOTHINGTYPE:UInt32 = 0x200A
public const SPI_SETFONTSMOOTHINGTYPE:UInt32 = 0x200B
public const SPI_GETFONTSMOOTHINGCONTRAST:UInt32 = 0x200C
public const SPI_SETFONTSMOOTHINGCONTRAST:UInt32 = 0x200D
public const SPI_GETFOCUSBORDERWIDTH:UInt32 = 0x200E
public const SPI_SETFOCUSBORDERWIDTH:UInt32 = 0x200F
public const SPI_GETFOCUSBORDERHEIGHT:UInt32 = 0x2010
public const SPI_SETFOCUSBORDERHEIGHT:UInt32 = 0x2011
public const SPI_GETFONTSMOOTHINGORIENTATION:UInt32 = 0x2012
public const SPI_SETFONTSMOOTHINGORIENTATION:UInt32 = 0x2013
public const SPI_GETMINIMUMHITRADIUS:UInt32 = 0x2014
public const SPI_SETMINIMUMHITRADIUS:UInt32 = 0x2015
public const SPI_GETMESSAGEDURATION:UInt32 = 0x2016
public const SPI_SETMESSAGEDURATION:UInt32 = 0x2017
public const SPI_GETCONTACTVISUALIZATION:UInt32 = 0x2018
public const SPI_SETCONTACTVISUALIZATION:UInt32 = 0x2019
public const SPI_GETGESTUREVISUALIZATION:UInt32 = 0x201a
public const SPI_SETGESTUREVISUALIZATION:UInt32 = 0x201b
public const SPI_GETMOUSEWHEELROUTING:UInt32 = 0x201C
public const SPI_SETMOUSEWHEELROUTING:UInt32 = 0x201D
public const SPI_GETPENVISUALIZATION:UInt32 = 0x201E
public const SPI_SETPENVISUALIZATION:UInt32 = 0x201F
public const SPI_GETPENARBITRATIONTYPE:UInt32 = 0x2020
public const SPI_SETPENARBITRATIONTYPE:UInt32 = 0x2021
public const SPI_GETCARETTIMEOUT:UInt32 = 0x2022
public const SPI_SETCARETTIMEOUT:UInt32 = 0x2023
public const SPI_GETHANDEDNESS:UInt32 = 0x2024
public const SPI_SETHANDEDNESS:UInt32 = 0x2025

public const IDOK:UInt32 = 1
public const IDCANCEL:UInt32 = 2
public const IDABORT:UInt32 = 3
public const IDRETRY:UInt32 = 4
public const IDIGNORE:UInt32 = 5
public const IDYES:UInt32 = 6
public const IDNO:UInt32 = 7
public const IDCLOSE:UInt32 = 8
public const IDHELP:UInt32 = 9
public const IDTRYAGAIN:UInt32 = 10
public const IDCONTINUE:UInt32 = 11

public const NFR_ANSI:UInt32 = 1
public const NFR_UNICODE:UInt32 = 2
public const NF_QUERY:UInt32 = 3
public const NF_REQUERY:UInt32 = 4

public const GIDC_ARRIVAL:UInt32 = 1
public const GIDC_REMOVAL:UInt32 = 2

public const GCS_COMPREADSTR:UInt32 = 0x0001
public const GCS_COMPREADATTR:UInt32 = 0x0002
public const GCS_COMPREADCLAUSE:UInt32 = 0x0004
public const GCS_COMPSTR:UInt32 = 0x0008
public const GCS_COMPATTR:UInt32 = 0x0010
public const GCS_COMPCLAUSE:UInt32 = 0x0020
public const GCS_CURSORPOS:UInt32 = 0x0080
public const GCS_DELTASTART:UInt32 = 0x0100
public const GCS_RESULTREADSTR:UInt32 = 0x0200
public const GCS_RESULTREADCLAUSE:UInt32 = 0x0400
public const GCS_RESULTSTR:UInt32 = 0x0800
public const GCS_RESULTCLAUSE:UInt32 = 0x1000

public const SC_SIZE:UInt32 = 0xF000
public const SC_MOVE:UInt32 = 0xF010
public const SC_MINIMIZE:UInt32 = 0xF020
public const SC_MAXIMIZE:UInt32 = 0xF030
public const SC_NEXTWINDOW:UInt32 = 0xF040
public const SC_PREVWINDOW:UInt32 = 0xF050
public const SC_CLOSE:UInt32 = 0xF060
public const SC_VSCROLL:UInt32 = 0xF070
public const SC_HSCROLL:UInt32 = 0xF080
public const SC_MOUSEMENU:UInt32 = 0xF090
public const SC_KEYMENU:UInt32 = 0xF100
public const SC_ARRANGE:UInt32 = 0xF110
public const SC_RESTORE:UInt32 = 0xF120
public const SC_TASKLIST:UInt32 = 0xF130
public const SC_SCREENSAVE:UInt32 = 0xF140
public const SC_HOTKEY:UInt32 = 0xF150
public const SC_DEFAULT:UInt32 = 0xF160
public const SC_MONITORPOWER:UInt32 = 0xF170
public const SC_CONTEXTHELP:UInt32 = 0xF180
public const SC_SEPARATOR:UInt32 = 0xF00F

public const SB_LINEUP:UInt32 = 0
public const SB_LINELEFT:UInt32 = 0
public const SB_LINEDOWN:UInt32 = 1
public const SB_LINERIGHT:UInt32 = 1
public const SB_PAGEUP:UInt32 = 2
public const SB_PAGELEFT:UInt32 = 2
public const SB_PAGEDOWN:UInt32 = 3
public const SB_PAGERIGHT:UInt32 = 3
public const SB_THUMBPOSITION:UInt32 = 4
public const SB_THUMBTRACK:UInt32 = 5
public const SB_TOP:UInt32 = 6
public const SB_LEFT:UInt32 = 6
public const SB_BOTTOM:UInt32 = 7
public const SB_RIGHT:UInt32 = 7
public const SB_ENDSCROLL:UInt32 = 8

public const MF_INSERT:UInt32 = 0x00000000
public const MF_CHANGE:UInt32 = 0x00000080
public const MF_APPEND:UInt32 = 0x00000100
public const MF_DELETE:UInt32 = 0x00000200
public const MF_REMOVE:UInt32 = 0x00001000
public const MF_BYCOMMAND:UInt32 = 0x00000000
public const MF_BYPOSITION:UInt32 = 0x00000400
public const MF_SEPARATOR:UInt32 = 0x00000800
public const MF_ENABLED:UInt32 = 0x00000000
public const MF_GRAYED:UInt32 = 0x00000001
public const MF_DISABLED:UInt32 = 0x00000002
public const MF_UNCHECKED:UInt32 = 0x00000000
public const MF_CHECKED:UInt32 = 0x00000008
public const MF_USECHECKBITMAPS:UInt32 = 0x00000200
public const MF_STRING:UInt32 = 0x00000000
public const MF_BITMAP:UInt32 = 0x00000004
public const MF_OWNERDRAW:UInt32 = 0x00000100
public const MF_POPUP:UInt32 = 0x00000010
public const MF_MENUBARBREAK:UInt32 = 0x00000020
public const MF_MENUBREAK:UInt32 = 0x00000040
public const MF_UNHILITE:UInt32 = 0x00000000
public const MF_HILITE:UInt32 = 0x00000080
public const MF_DEFAULT:UInt32 = 0x00001000
public const MF_SYSMENU:UInt32 = 0x00002000
public const MF_HELP:UInt32 = 0x00004000
public const MF_RIGHTJUSTIFY:UInt32 = 0x00004000
public const MF_MOUSESELECT:UInt32 = 0x00008000
public const MF_END:UInt32 = 0x00000080

public const MNC_IGNORE:UInt32 = 0
public const MNC_CLOSE:UInt32 = 1
public const MNC_EXECUTE:UInt32 = 2
public const MNC_SELECT:UInt32 = 3

public const MSGF_DIALOGBOX:UInt32 = 0
public const MSGF_MESSAGEBOX:UInt32 = 1
public const MSGF_MENU:UInt32 = 2
public const MSGF_SCROLLBAR:UInt32 = 5
public const MSGF_NEXTWINDOW:UInt32 = 6

public const MNGO_NOINTERFACE:UInt32 = 0x00000000
public const MNGO_NOERROR:UInt32 = 0x00000001

public const UIS_SET:UInt32 = 1
public const UIS_CLEAR:UInt32 = 2
public const UIS_INITIALIZE:UInt32 = 3

public const UISF_HIDEFOCUS:UInt32 = 0x1
public const UISF_HIDEACCEL:UInt32 = 0x2
public const UISF_ACTIVE:UInt32 = 0x4

public const WMSZ_LEFT:UInt32 = 1
public const WMSZ_RIGHT:UInt32 = 2
public const WMSZ_TOP:UInt32 = 3
public const WMSZ_TOPLEFT:UInt32 = 4
public const WMSZ_TOPRIGHT:UInt32 = 5
public const WMSZ_BOTTOM:UInt32 = 6
public const WMSZ_BOTTOMLEFT:UInt32 = 7
public const WMSZ_BOTTOMRIGHT:UInt32 = 8

public const PBT_APMQUERYSUSPEND:UInt32 = 0x0000
public const PBT_APMQUERYSTANDBY:UInt32 = 0x0001
public const PBT_APMQUERYSUSPENDFAILED:UInt32 = 0x0002
public const PBT_APMQUERYSTANDBYFAILED:UInt32 = 0x0003
public const PBT_APMSUSPEND:UInt32 = 0x0004
public const PBT_APMSTANDBY:UInt32 = 0x0005
public const PBT_APMRESUMECRITICAL:UInt32 = 0x0006
public const PBT_APMRESUMESUSPEND:UInt32 = 0x0007
public const PBT_APMRESUMESTANDBY:UInt32 = 0x0008
public const PBTF_APMRESUMEFROMFAILURE:UInt32 = 0x00000001
public const PBT_APMBATTERYLOW:UInt32 = 0x0009
public const PBT_APMPOWERSTATUSCHANGE:UInt32 = 0x000A
public const PBT_APMOEMEVENT:UInt32 = 0x000B
public const PBT_APMRESUMEAUTOMATIC:UInt32 = 0x0012
public const PBT_POWERSETTINGCHANGE:UInt32 = 0x8013

public const MDITILE_VERTICAL:UInt32 = 0x0000
public const MDITILE_HORIZONTAL:UInt32 = 0x0001
public const MDITILE_SKIPDISABLED:UInt32 = 0x0002
public const MDITILE_ZORDER:UInt32 = 0x0004

public const PDC_ARRIVAL:UInt32 = 0x001
public const PDC_REMOVAL:UInt32 = 0x002
public const PDC_ORIENTATION_0:UInt32 = 0x004
public const PDC_ORIENTATION_90:UInt32 = 0x008
public const PDC_ORIENTATION_180:UInt32 = 0x010
public const PDC_ORIENTATION_270:UInt32 = 0x020
public const PDC_MODE_DEFAULT:UInt32 = 0x040
public const PDC_MODE_CENTERED:UInt32 = 0x080
public const PDC_MAPPING_CHANGE:UInt32 = 0x100
public const PDC_RESOLUTION:UInt32 = 0x200
public const PDC_ORIGIN:UInt32 = 0x400
public const PDC_MODE_ASPECTRATIOPRESERVED:UInt32 = 0x800

public const POINTER_MESSAGE_FLAG_NEW:UInt32 = 0x00000001
public const POINTER_MESSAGE_FLAG_INRANGE:UInt32 = 0x00000002
public const POINTER_MESSAGE_FLAG_INCONTACT:UInt32 = 0x00000004
public const POINTER_MESSAGE_FLAG_FIRSTBUTTON:UInt32 = 0x00000010
public const POINTER_MESSAGE_FLAG_SECONDBUTTON:UInt32 = 0x00000020
public const POINTER_MESSAGE_FLAG_THIRDBUTTON:UInt32 = 0x00000040
public const POINTER_MESSAGE_FLAG_FOURTHBUTTON:UInt32 = 0x00000080
public const POINTER_MESSAGE_FLAG_FIFTHBUTTON:UInt32 = 0x00000100
public const POINTER_MESSAGE_FLAG_PRIMARY:UInt32 = 0x00002000
public const POINTER_MESSAGE_FLAG_CONFIDENCE:UInt32 = 0x00004000
public const POINTER_MESSAGE_FLAG_CANCELED:UInt32 = 0x00008000

public const WTS_CONSOLE_CONNECT:UInt32 = 0x1
public const WTS_CONSOLE_DISCONNECT:UInt32 = 0x2
public const WTS_REMOTE_CONNECT:UInt32 = 0x3
public const WTS_REMOTE_DISCONNECT:UInt32 = 0x4
public const WTS_SESSION_LOGON:UInt32 = 0x5
public const WTS_SESSION_LOGOFF:UInt32 = 0x6
public const WTS_SESSION_LOCK:UInt32 = 0x7
public const WTS_SESSION_UNLOCK:UInt32 = 0x8
public const WTS_SESSION_REMOTE_CONTROL:UInt32 = 0x9
public const WTS_SESSION_CREATE:UInt32 = 0xa
public const WTS_SESSION_TERMINATE:UInt32 = 0xb

public const CF_TEXT:UInt32 = 1
public const CF_BITMAP:UInt32 = 2
public const CF_METAFILEPICT:UInt32 = 3
public const CF_SYLK:UInt32 = 4
public const CF_DIF:UInt32 = 5
public const CF_TIFF:UInt32 = 6
public const CF_OEMTEXT:UInt32 = 7
public const CF_DIB:UInt32 = 8
public const CF_PALETTE:UInt32 = 9
public const CF_PENDATA:UInt32 = 10
public const CF_RIFF:UInt32 = 11
public const CF_WAVE:UInt32 = 12
public const CF_UNICODETEXT:UInt32 = 13
public const CF_ENHMETAFILE:UInt32 = 14
public const CF_HDROP:UInt32 = 15
public const CF_LOCALE:UInt32 = 16
public const CF_DIBV5:UInt32 = 17
public const CF_OWNERDISPLAY:UInt32 = 0x0080
public const CF_DSPTEXT:UInt32 = 0x0081
public const CF_DSPBITMAP:UInt32 = 0x0082
public const CF_DSPMETAFILEPICT:UInt32 = 0x0083
public const CF_DSPENHMETAFILE:UInt32 = 0x008E
public const CF_PRIVATEFIRST:UInt32 = 0x0200
public const CF_PRIVATELAST:UInt32 = 0x02FF
public const CF_GDIOBJFIRST:UInt32 = 0x0300
public const CF_GDIOBJLAST:UInt32 = 0x03FF




public type HGESTUREINFO = CPointer<UNUSED>
public type HTOUCHINPUT = CPointer<UNUSED>

@C
public struct tagMONITORINFO {
    public var cbSize:DWORD = 0;
    public var rcMonitor:RECT = RECT();
    public var rcWork:RECT = RECT();
    public var dwFlags:DWORD = 0;
}
public type MONITORINFO = tagMONITORINFO
public type LPMONITORINFO = CPointer<tagMONITORINFO>
@C
public struct tagTRACKMOUSEEVENT {
    public var cbSize:DWORD = 0;
    public var dwFlags:DWORD = 0;
    public var hwndTrack:HWND = HWND();
    public var dwHoverTime:DWORD = 0;
}
public type TRACKMOUSEEVENT = tagTRACKMOUSEEVENT
public type LPTRACKMOUSEEVENT = CPointer<tagTRACKMOUSEEVENT>
@C
public struct tagMSG {
    public var hwnd:HWND = HWND();
    public var message:UINT = 0;
    public var wParam:WPARAM = 0;
    public var lParam:LPARAM = 0;
    public var time:DWORD = 0;
    public var pt:POINT = POINT();
}
public type MSG = tagMSG
public type PMSG = CPointer<tagMSG>
public type NPMSG = CPointer<tagMSG>
public type LPMSG = CPointer<tagMSG>

@C
public struct tagCREATESTRUCTA {
    public var lpCreateParams:LPVOID = LPVOID();
    public var hInstance:HINSTANCE = HINSTANCE();
    public var hMenu:HMENU = HMENU();
    public var hwndParent:HWND = HWND();
    public var cy:INT = 0;
    public var cx:INT = 0;
    public var y:INT = 0;
    public var x:INT = 0;
    public var style:LONG = 0;
    public var lpszName:LPCTSTR = LPCTSTR();
    public var lpszClass:LPCTSTR = LPCTSTR();
    public var dwExStyle:DWORD = 0;
};
public type CREATESTRUCTA = tagCREATESTRUCTA
public type LPCREATESTRUCTA = CPointer<tagCREATESTRUCTA>
@C
public struct tagMINMAXINFO {
    public var ptReserved:POINT = POINT();
    public var ptMaxSize:POINT = POINT();
    public var ptMaxPosition:POINT = POINT();
    public var ptMinTrackSize:POINT = POINT();
    public var ptMaxTrackSize:POINT = POINT();
}
public type MINMAXINFO = tagMINMAXINFO
public type PMINMAXINFO = CPointer<tagMINMAXINFO>
public type LPMINMAXINFO = CPointer<tagMINMAXINFO>
@C
public struct tagDRAWITEMSTRUCT {
    public var CtlType:UINT = 0;
    public var CtlID:UINT = 0;
    public var itemID:UINT = 0;
    public var itemAction:UINT = 0;
    public var itemState:UINT = 0;
    public var hwndItem:HWND = HWND();
    public var hDC:HDC = HDC();
    public var rcItem:RECT = RECT();
    public var itemData:ULONG_PTR = 0;
}
public type DRAWITEMSTRUCT = tagDRAWITEMSTRUCT
public type PDRAWITEMSTRUCT = CPointer<tagDRAWITEMSTRUCT>
public type LPDRAWITEMSTRUCT = CPointer<tagDRAWITEMSTRUCT>
@C
public struct tagMEASUREITEMSTRUCT {
    public var CtlType:UINT = 0;
    public var CtlID:UINT = 0;
    public var itemID:UINT = 0;
    public var itemWidth:UINT = 0;
    public var itemHeight:UINT = 0;
    public var itemData:ULONG_PTR = 0;
}
public type MEASUREITEMSTRUCT = tagMEASUREITEMSTRUCT
public type PMEASUREITEMSTRUCT = CPointer<tagMEASUREITEMSTRUCT>
public type LPMEASUREITEMSTRUCT = CPointer<tagMEASUREITEMSTRUCT>
@C
public struct tagDELETEITEMSTRUCT {
    public var CtlType:UINT = 0;
    public var CtlID:UINT = 0;
    public var itemID:UINT = 0;
    public var hwndItem:HWND = HWND();
    public var itemData:ULONG_PTR = 0;
}
public type DELETEITEMSTRUCT = tagDELETEITEMSTRUCT
public type PDELETEITEMSTRUCT = CPointer<tagDELETEITEMSTRUCT>
public type LPDELETEITEMSTRUCT = CPointer<tagDELETEITEMSTRUCT>
@C
public struct tagCOMPAREITEMSTRUCT {
    public var CtlType:UINT = 0;
    public var CtlID:UINT = 0;
    public var hwndItem:HWND = HWND();
    public var itemID1:UINT = 0;
    public var itemData1:ULONG_PTR = 0;
    public var itemID2:UINT = 0;
    public var itemData2:ULONG_PTR = 0;
    public var dwLocaleId:DWORD = 0;
}
public type COMPAREITEMSTRUCT = tagCOMPAREITEMSTRUCT
public type PCOMPAREITEMSTRUCT = CPointer<tagCOMPAREITEMSTRUCT>
public type LPCOMPAREITEMSTRUCT = CPointer<tagCOMPAREITEMSTRUCT>
@C
public struct tagWINDOWPOS {
    public var hwnd:HWND = HWND();
    public var hwndInsertAfter:HWND = HWND();
    public var x:INT = 0;
    public var y:INT = 0;
    public var cx:INT = 0;
    public var cy:INT = 0;
    public var flags:UINT = 0;
}
public type WINDOWPOS = tagWINDOWPOS
public type LPWINDOWPOS = CPointer<tagWINDOWPOS>
public type PWINDOWPOS = CPointer<tagWINDOWPOS>
@C
public struct tagCOPYDATASTRUCT {
    public var dwData:ULONG_PTR = 0;
    public var cbData:DWORD = 0;
    public var lpData:PVOID = PVOID();
}
public type COPYDATASTRUCT = tagCOPYDATASTRUCT
public type PCOPYDATASTRUCT = CPointer<tagCOPYDATASTRUCT>
@C
public struct tagHELPINFO {
    public var cbSize:UINT = 0;
    public var iContextType:INT = 0;
    public var iCtrlId:INT = 0;
    public var hItemHandle:HANDLE = HANDLE();
    public var dwContextId:DWORD_PTR = 0;
    public var MousePos:POINT = POINT();
}
public type HELPINFO = tagHELPINFO
public type LPHELPINFO = CPointer<tagHELPINFO>
@C
public struct tagSTYLESTRUCT {
    public var styleOld:DWORD = 0;
    public var styleNew:DWORD = 0;
}
public type STYLESTRUCT = tagSTYLESTRUCT
public type LPSTYLESTRUCT = CPointer<tagSTYLESTRUCT>
@C
public struct tagNCCALCSIZE_PARAMS {
    public var rgrc:VArray<RECT,$3> = [RECT(),RECT(),RECT()];
    public var lppos:PWINDOWPOS = PWINDOWPOS();
}
public type NCCALCSIZE_PARAMS = tagNCCALCSIZE_PARAMS
public type LPNCCALCSIZE_PARAMS = CPointer<tagNCCALCSIZE_PARAMS>
@C
public struct tagGESTURENOTIFYSTRUCT {
    public var cbSize:UINT = 0;
    public var dwFlags:DWORD = 0;
    public var hwndTarget:HWND = HWND();
    public var ptsLocation:POINTS = POINTS();
    public var dwInstanceID:DWORD = 0;
}
public type GESTURENOTIFYSTRUCT = tagGESTURENOTIFYSTRUCT
public type PGESTURENOTIFYSTRUCT = CPointer<tagGESTURENOTIFYSTRUCT>
@C
public struct tagMENUGETOBJECTINFO {
    public var dwFlags:DWORD = 0;
    public var uPos:UINT = 0;
    public var hmenu:HMENU = HMENU();
    public var riid:PVOID = PVOID();
    public var pvObj:PVOID = PVOID();
}
public type MENUGETOBJECTINFO = tagMENUGETOBJECTINFO
public type PMENUGETOBJECTINFO = CPointer<tagMENUGETOBJECTINFO>
@C
public struct tagMDINEXTMENU {
    public var hmenuIn:HMENU = HMENU();
    public var hmenuNext:HMENU = HMENU();
    public var hwndNext:HWND = HWND();
}
public type MDINEXTMENU = tagMDINEXTMENU
public type PMDINEXTMENU = CPointer<tagMDINEXTMENU>
public type LPMDINEXTMENU = CPointer<tagMDINEXTMENU>
@C
public struct tagMDICREATESTRUCTW {
    public var szClass:LPCWSTR = LPCWSTR();
    public var szTitle:LPCWSTR = LPCWSTR();
    public var hOwner:HANDLE = HANDLE();
    public var x:INT = 0;
    public var y:INT = 0;
    public var cx:INT = 0;
    public var cy:INT = 0;
    public var style:DWORD = 0;
    public var lParam:LPARAM = 0;
}
public type MDICREATESTRUCTW = tagMDICREATESTRUCTW
public type LPMDICREATESTRUCTW = CPointer<tagMDICREATESTRUCTW>
@C
public struct tagTOUCHINPUT {
    public var x:LONG = 0;
    public var y:LONG = 0;
    public var hSource:HANDLE = HANDLE();
    public var dwID:DWORD = 0;
    public var dwFlags:DWORD = 0;
    public var dwMask:DWORD = 0;
    public var dwTime:DWORD = 0;
    public var dwExtraInfo:ULONG_PTR = 0;
    public var cxContact:DWORD = 0;
    public var cyContact:DWORD = 0;
}
public type TOUCHINPUT = tagMDICREATESTRUCTW
public type PTOUCHINPUT = CPointer<tagMDICREATESTRUCTW>
@C
public struct tagTOUCH_HIT_TESTING_INPUT {
    public var pointerId:UINT32 = 0;
    public var point:POINT = POINT();
    public var boundingBox:RECT = RECT();
    public var nonOccludedBoundingBox:RECT = RECT();
    public var orientation:UINT32 = 0;
}
public type TOUCH_HIT_TESTING_INPUT = tagTOUCH_HIT_TESTING_INPUT
public type PTOUCH_HIT_TESTING_INPUT = CPointer<tagTOUCH_HIT_TESTING_INPUT>
@C
public struct tagPAINTSTRUCT {
    public var hdc:HDC = HDC();
    public var fErase:BOOL = 0;
    public var rcPaint:RECT = RECT();
    public var fRestore:BOOL = 0;
    public var fIncUpdate:BOOL = 0;
    public var rgbReserved:VArray<BYTE,$32> = [
        0,0,0,0,0,0,0,0,
        0,0,0,0,0,0,0,0,
        0,0,0,0,0,0,0,0,
        0,0,0,0,0,0,0,0
    ];
}
public type PAINTSTRUCT = tagPAINTSTRUCT
public type PPAINTSTRUCT = CPointer<tagPAINTSTRUCT>
public type NPPAINTSTRUCT = CPointer<tagPAINTSTRUCT>
public type LPPAINTSTRUCT = CPointer<tagPAINTSTRUCT>
@C
public struct tagTITLEBARINFOEX{
    public var cbSize:DWORD = 0;
    public var rcTitleBar:RECT = RECT();
    public var rgstate:VArray<DWORD,$6> = [
        0,0,0,0,0,0
    ];//[5/*CCHILDREN_TITLEBAR*/ + 1]
    public var rgrect:VArray<RECT,$6> = [
        RECT(),RECT(),RECT(),RECT(),RECT(),RECT()
    ];//[5/*CCHILDREN_TITLEBAR*/ + 1]
}
public type TITLEBARINFOEX = tagTITLEBARINFOEX
public type PTITLEBARINFOEX = CPointer<tagTITLEBARINFOEX>
public type LPTITLEBARINFOEX = CPointer<tagTITLEBARINFOEX>


public type WNDPROC = CFunc<(HWND, UINT, WPARAM, LPARAM) -> LRESULT>
@C
public struct tagWNDCLASSEXW {
    public var cbSize:UINT = 0;
    public var style:UINT = 0;
    public var lpfnWndProc:WNDPROC = DefWindowProcW;
    public var cbClsExtra:INT = 0;
    public var cbWndExtra:INT = 0;
    public var hInstance:HINSTANCE = HINSTANCE();
    public var hIcon:HICON = HICON();
    public var hCursor:HCURSOR = HCURSOR();
    public var hbrBackground:HBRUSH = HBRUSH();
    public var lpszMenuName:LPCWSTR = LPCWSTR();
    public var lpszClassName:LPCWSTR = LPCWSTR();
    public var hIconSm:HICON = HICON();
} 
public type WNDCLASSEXW = tagWNDCLASSEXW
public type PWNDCLASSEXW = CPointer<WNDCLASSEXW>
public type LPWNDCLASSEXW = CPointer<WNDCLASSEXW>
public type NPWNDCLASSEXW = CPointer<WNDCLASSEXW>
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegisterClassExW(unnamedParam1:CPointer<WNDCLASSEXW>):ATOM;
public func wRegisterClassExW(unnamedParam1:CPointer<WNDCLASSEXW>):ATOM{ unsafe { RegisterClassExW(unnamedParam1) } }
@C
public struct tagWNDCLASSW {
    public var style:UINT = 0;
    public var lpfnWndProc:WNDPROC = DefWindowProcW;
    public var cbClsExtra:INT = 0;
    public var cbWndExtra:INT = 0;
    public var hInstance:HINSTANCE = HINSTANCE();
    public var hIcon:HICON = HICON();
    public var hCursor:HCURSOR = HCURSOR();
    public var hbrBackground:HBRUSH = HBRUSH();
    public var lpszMenuName:LPCWSTR = LPCWSTR();
    public var lpszClassName:LPCWSTR = LPCWSTR();
} 
public type WNDCLASSW = tagWNDCLASSW
public type PWNDCLASSW = CPointer<WNDCLASSW>
public type LPWNDCLASSW = CPointer<WNDCLASSW>
public type NPWNDCLASSW = CPointer<WNDCLASSW>
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegisterClassW(lpWndClass:CPointer<WNDCLASSW>):ATOM;
public func wRegisterClassW(lpWndClass:CPointer<WNDCLASSW>):ATOM{ unsafe { RegisterClassW(lpWndClass) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreateWindowExW(dwExStyle:DWORD, lpClassName:LPCWSTR, lpWindowName:LPCWSTR, dwStyle:DWORD, X:INT, Y:INT, nWidth:INT, nHeight:INT, hWndParent:HWND, hMenu:HMENU, hInstance:HINSTANCE, lpParam:LPVOID):HWND;
public func wCreateWindowExW(dwExStyle:DWORD, lpClassName:LPCWSTR, lpWindowName:LPCWSTR, dwStyle:DWORD, x:INT, y:INT, nWidth:INT, nHeight:INT, hWndParent:HWND, hMenu:HMENU, hInstance:HINSTANCE, lpParam:LPVOID):HWND{
    unsafe { CreateWindowExW(dwExStyle,lpClassName,lpWindowName,dwStyle,x,y,nWidth,nHeight,hWndParent,hMenu,hInstance,lpParam) }
}
public func wCreateWindowW(lpClassName:LPCWSTR, lpWindowName:LPCWSTR, dwStyle:DWORD, x:INT, y:INT, nWidth:INT, nHeight:INT, hWndParent:HWND, hMenu:HMENU, hInstance:HINSTANCE, lpParam:LPVOID):HWND{
    unsafe { CreateWindowExW(0,lpClassName,lpWindowName,dwStyle,x,y,nWidth,nHeight,hWndParent,hMenu,hInstance,lpParam) }
}
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func UpdateWindow(hWnd:HWND):WINBOOL;
public func wUpdateWindow(hWnd:HWND):Bool{ unsafe{ UpdateWindow(hWnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegisterWindowMessageW(lpString:LPCWSTR):UINT;
public func wRegisterWindowMessageW(lpString:LPCWSTR):UINT{ unsafe{ RegisterWindowMessageW(lpString) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func PostQuitMessage (nExitCode:INT):VOID;
public func wPostQuitMessage (nExitCode:INT):VOID{ unsafe{ PostQuitMessage(nExitCode) } }

public const MB_OK:UInt32 = 0x00000000
public const MB_OKCANCEL:UInt32 = 0x00000001
public const MB_ABORTRETRYIGNORE:UInt32 = 0x00000002
public const MB_YESNOCANCEL:UInt32 = 0x00000003
public const MB_YESNO:UInt32 = 0x00000004
public const MB_RETRYCANCEL:UInt32 = 0x00000005
public const MB_CANCELTRYCONTINUE:UInt32 = 0x00000006
public const MB_ICONHAND:UInt32 = 0x00000010
public const MB_ICONQUESTION:UInt32 = 0x00000020
public const MB_ICONEXCLAMATION:UInt32 = 0x00000030
public const MB_ICONASTERISK:UInt32 = 0x00000040
public const MB_USERICON:UInt32 = 0x00000080
public const MB_ICONWARNING:UInt32 =  MB_ICONEXCLAMATION
public const MB_ICONERROR:UInt32 =  MB_ICONHAND
public const MB_ICONINFORMATION:UInt32 =  MB_ICONASTERISK
public const MB_ICONSTOP:UInt32 =  MB_ICONHAND
public const MB_DEFBUTTON1:UInt32 = 0x00000000
public const MB_DEFBUTTON2:UInt32 = 0x00000100
public const MB_DEFBUTTON3:UInt32 = 0x00000200
public const MB_DEFBUTTON4:UInt32 = 0x00000300
public const MB_APPLMODAL:UInt32 = 0x00000000
public const MB_SYSTEMMODAL:UInt32 = 0x00001000
public const MB_TASKMODAL:UInt32 = 0x00002000
public const MB_HELP:UInt32 = 0x00004000
public const MB_NOFOCUS:UInt32 = 0x00008000
public const MB_SETFOREGROUND:UInt32 = 0x00010000
public const MB_DEFAULT_DESKTOP_ONLY:UInt32 = 0x00020000
public const MB_TOPMOST:UInt32 = 0x00040000
public const MB_RIGHT:UInt32 = 0x00080000
public const MB_RTLREADING:UInt32 = 0x00100000
public const MB_SERVICE_NOTIFICATION:UInt32 = 0x00200000
public const MB_SERVICE_NOTIFICATION_NT3X:UInt32 = 0x00040000
public const MB_TYPEMASK:UInt32 = 0x0000000F
public const MB_ICONMASK:UInt32 = 0x000000F0
public const MB_DEFMASK:UInt32 = 0x00000F00
public const MB_MODEMASK:UInt32 = 0x00003000
public const MB_MISCMASK:UInt32 = 0x0000C000

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func MessageBoxW(hWnd:HWND, lpText:LPCWSTR, lpCaption:LPCWSTR, uType:UINT):INT;
public func wMessageBoxW(hWnd:HWND, lpText:LPCWSTR, lpCaption:LPCWSTR, uType:UINT):INT{ unsafe{ MessageBoxW(hWnd,lpText,lpCaption,uType) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func MessageBoxExW(hWnd:HWND, lpText:LPCWSTR, lpCaption:LPCWSTR, uType:UINT, wLanguageId:WORD):INT;
public func wMessageBoxExW(hWnd:HWND, lpText:LPCWSTR, lpCaption:LPCWSTR, uType:UINT, wLanguageId:WORD):INT{ unsafe{ MessageBoxExW(hWnd,lpText,lpCaption,uType,wLanguageId) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InvalidateRect(hWnd:HWND,lpRect:CPointer<RECT>, bErase:WINBOOL):WINBOOL;
public func wInvalidateRect(hWnd:HWND,rect:RECT, bErase:Bool):Bool{ 
    var tmp = rect;unsafe{ InvalidateRect(hWnd,inout tmp,if(bErase){1}else{0}) } != 0 
}

public func wGetLParamX/*GET_X_LPARAM*/(l:Int64):Int32{
    if((l & 0x8000) != 0){
        return -Int32(l & 0x7fff)
    }else{
        return Int32(l & 0x7fff)
    }
}
public func wGetLParamY/*GET_Y_LPARAM*/(l:Int64):Int32{
    let tmp:Int64 = (l >> 16)
    if((tmp & 0x8000) != 0){
        return -Int32(tmp & 0x7fff)
    }else{
        return Int32(tmp & 0x7fff)
    }
}
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsWindow(hWnd:HWND):BOOL;
public func wIsWindow(hwnd:HWND):Bool{ unsafe { IsWindow(hwnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ShowWindow(hwnd:HWND,nCmdShow:UInt32):WINBOOL
public func wShowWindow(hwnd:HWND,nCmdShow:UInt32):Bool{ unsafe { ShowWindow(hwnd,nCmdShow) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT):WINBOOL
public func wGetMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT):Int32{ unsafe { GetMessageW(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func PeekMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT,wRemoveMsg:UINT):WINBOOL
public func wPeekMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT,wRemoveMsg:UINT):Bool{ unsafe { PeekMessageW(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax,wRemoveMsg) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsDialogMessageW (hDlg:HWND, lpMsg:LPMSG):WINBOOL
public func wIsDialogMessageW (hDlg:HWND, lpMsg:LPMSG):Bool{ unsafe { IsDialogMessageW(hDlg,lpMsg) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func TranslateMessage (lpMsg:LPMSG):WINBOOL
public func wTranslateMessage (lpMsg:LPMSG):Bool{ unsafe { TranslateMessage(lpMsg) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DispatchMessageW (lpMsg:LPMSG):WINBOOL
public func wDispatchMessageW (lpMsg:LPMSG):Bool{ unsafe { DispatchMessageW(lpMsg) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DefWindowProcW (hWnd:HWND , uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT
public func wDefWindowProcW (hWnd:HWND , uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { DefWindowProcW(hWnd,uMsg,wParam,lParam) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func LoadImageW (hInst:HINSTANCE, name:LPCWSTR, typeVal:UINT, cx:INT, cy:INT, fuLoad:UINT):HANDLE
public func wLoadImageW (hInst:HINSTANCE, name:LPCWSTR, typeVal:UINT, cx:INT, cy:INT, fuLoad:UINT):HANDLE{ unsafe { LoadImageW(hInst,name,typeVal,cx,cy,fuLoad) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SendMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func wSendMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { SendMessageW(hwnd,uMsg,wParam,lParam) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func PostMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func wPostMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { PostMessageW(hwnd,uMsg,wParam,lParam) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyWindow(hWnd:HWND):WINBOOL;
public func wDestroyWindow(hWnd:HWND):Bool{ unsafe{ DestroyWindow(hWnd) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetWindowWord (hWnd:HWND, nIndex:INT):WORD;
public func wGetWindowWord (hWnd:HWND, nIndex:INT):WORD{ unsafe { GetWindowWord(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD;
public func wSetWindowLongPtrW (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD{ unsafe { SetWindowWord(hWnd,nIndex,wNewWord) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetWindowLongW (hWnd:HWND, nIndex:INT):LONG;
public func wGetWindowLongW (hWnd:HWND, nIndex:INT):LONG{ unsafe { GetWindowLongW(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):LONG;
public func wSetWindowLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):LONG{ unsafe { SetWindowLongW(hWnd,nIndex,dwNewLong) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetWindowLongPtrW (hWnd:HWND, nIndex:INT):LONG_PTR;
public func wGetWindowLongWPtrW (hWnd:HWND, nIndex:INT):LONG_PTR{ unsafe { GetWindowLongPtrW(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):LONG_PTR;
public func wSetWindowLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):LONG_PTR{ unsafe { SetWindowLongPtrW(hWnd,nIndex,dwNewLong) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClassWord (hWnd:HWND, nIndex:INT):WORD;
public func wGetClassWord (hWnd:HWND, nIndex:INT):WORD{ unsafe { GetClassWord(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetClassWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD;
public func wSetClassWordW (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD{ unsafe { SetClassWord(hWnd,nIndex,wNewWord) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClassLongW (hWnd:HWND, nIndex:INT):DWORD;
public func wGetClassLongW (hWnd:HWND, nIndex:INT):DWORD{ unsafe { GetClassLongW(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetClassLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):DWORD;
public func wSetClassWordW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):DWORD{ unsafe { SetClassLongW(hWnd,nIndex,dwNewLong) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClassLongPtrW (hWnd:HWND, nIndex:INT):ULONG_PTR;
public func wGetClassLongPtrW (hWnd:HWND, nIndex:INT):ULONG_PTR{ unsafe { GetClassLongPtrW(hWnd,nIndex) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetClassLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):ULONG_PTR;
public func wSetClassLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):ULONG_PTR{ unsafe { SetClassLongPtrW(hWnd,nIndex,dwNewLong) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowPos(hWnd:HWND,hWndInsertAfter:HWND,x:INT,y:INT,cx:INT,cy:INT,uFlags:UINT):WINBOOL
public func wSetWindowPos(hWnd:HWND,hWndInsertAfter:HWND,x:INT,y:INT,cx:INT,cy:INT,uFlags:UINT):Bool{ unsafe{ SetWindowPos(hWnd,hWndInsertAfter,x,y,cx,cy,uFlags) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetCapture():HWND
public func wGetCapture():HWND{ unsafe{ GetCapture() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetCapture(hWnd:HWND):WINBOOL
public func wSetCapture(hWnd:HWND):Bool{ unsafe{ SetCapture(hWnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ReleaseCapture(hWnd:HWND):WINBOOL
public func wReleaseCapture(hWnd:HWND):Bool{ unsafe{ ReleaseCapture(hWnd) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func TrackMouseEvent(lpEventTrack:LPTRACKMOUSEEVENT):WINBOOL;
public func wTrackMouseEvent(lpEventTrack:LPTRACKMOUSEEVENT):Bool{ unsafe{ TrackMouseEvent(lpEventTrack) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetFocus(hWnd:HWND):HWND
public func wSetFocus(hWnd:HWND):HWND{ unsafe{ SetFocus(hWnd) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetFocus():HWND
public func wGetFocus():HWND{ unsafe{ GetFocus() } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetActiveWindow(hWnd:HWND):HWND
public func wSetActiveWindow(hWnd:HWND):HWND{ unsafe{ SetActiveWindow(hWnd) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EnableWindow(hWnd:HWND,bEnable:WINBOOL):WINBOOL
public func wEnableWindow(hWnd:HWND,bEnable:Bool):Bool{ unsafe{ EnableWindow(hWnd,if(bEnable){1}else{0}) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsWindowEnabled(hWnd:HWND):WINBOOL
public func wIsWindowEnabled(hWnd:HWND):Bool{ unsafe{ IsWindowEnabled(hWnd) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func MoveWindow(hWnd:HWND,x:INT,y:INT,nWidth:INT,nHeight:INT,bRepaint:WINBOOL):WINBOOL
public func wMoveWindow(hWnd:HWND,x:INT,y:INT,nWidth:INT,nHeight:INT,bRepaint:Bool):Bool{ unsafe{ MoveWindow(hWnd,x,y,nWidth,nHeight,if(bRepaint){1}else{0}) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsWindowVisible(hWnd:HWND):WINBOOL
public func wIsWindowVisible(hWnd:HWND):Bool{ unsafe{ IsWindowVisible(hWnd) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetParent(hWnd:HWND):HWND
public func wGetParent(hWnd:HWND):HWND{ unsafe{ GetParent(hWnd) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetParent(hWndChild:HWND,hWndNewParent:HWND):HWND
public func wSetParent(hWndChild:HWND,hWndNewParent:HWND):HWND{ unsafe{ SetParent(hWndChild,hWndNewParent) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsChild(hWndParent:HWND,hWnd:HWND):WINBOOL
public func wIsChild(hWndParent:HWND,hWnd:HWND):Bool{ unsafe{ IsChild(hWndParent,hWnd) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetActiveWindow():HWND
public func wGetActiveWindow():HWND{ unsafe{ GetActiveWindow() } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClientRect(hWnd:HWND,lpRect:LPRECT):WINBOOL
public func wGetClientRect(hWnd:HWND,lpRect:LPRECT):Bool{ unsafe{ GetClientRect(hWnd,lpRect) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetWindowRect(hWnd:HWND,lpRect:LPRECT):WINBOOL
public func wGetWindowRect(hWnd:HWND,lpRect:LPRECT):Bool{ unsafe{ GetWindowRect(hWnd,lpRect) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetDesktopWindow():HWND
public func wGetDesktopWindow():HWND{ unsafe{ GetDesktopWindow() } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ClientToScreen(hWnd:HWND,lpPoint:LPPOINT):WINBOOL
public func wClientToScreen(hWnd:HWND,lpPoint:LPPOINT):Bool{ unsafe{ ClientToScreen(hWnd,lpPoint) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ScreenToClient(hWnd:HWND,lpPoint:LPPOINT):WINBOOL
public func wScreenToClient(hWnd:HWND,lpPoint:LPPOINT):Bool{ unsafe{ ScreenToClient(hWnd,lpPoint) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ShowCursor(bShow:WINBOOL):INT
public func wShowCursor(bShow:Bool):INT{ unsafe{ ShowCursor(if(bShow){1}else{0}) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetCursorPos(x:INT,y:INT):WINBOOL
public func wSetCursorPos(x:INT,y:INT):Bool{ unsafe{ SetCursorPos(x,y) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetCursor(hCursor:HCURSOR):HCURSOR
public func wSetCursor(hCursor:HCURSOR):HCURSOR{ unsafe{ SetCursor(hCursor) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetCursorPos(lpPoint:LPPOINT):WINBOOL
public func wGetCursorPos(lpPoint:LPPOINT):Bool{ unsafe{ GetCursorPos(lpPoint) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ClipCursor(rECT:LPRECT):WINBOOL
public func wClipCursor(rECT:LPRECT):Bool{ unsafe{ ClipCursor(rECT) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipCursor(lpRect:LPRECT):WINBOOL
public func wGetClipCursor(lpRect:LPRECT):Bool{ unsafe{ GetClipCursor(lpRect) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetCursor():HCURSOR
public func wGetCursor():HCURSOR{ unsafe{ GetCursor() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreateCaret(hWnd:HWND,hBitmap:HBITMAP,nWidth:INT,nHeight:INT):WINBOOL
public func wCreateCaret(hWnd:HWND,hBitmap:HBITMAP,nWidth:INT,nHeight:INT):Bool{ unsafe{ CreateCaret(hWnd,hBitmap,nWidth,nHeight) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetCaretBlinkTime():UINT
public func wGetCaretBlinkTime():UINT{ unsafe{ GetCaretBlinkTime() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetCaretBlinkTime(uMSeconds:UINT):WINBOOL
public func wSetCaretBlinkTime(uMSeconds:UINT):Bool{ unsafe{ SetCaretBlinkTime(uMSeconds) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyCaret():WINBOOL
public func wDestroyCaret():Bool{ unsafe{ DestroyCaret() } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func HideCaret(hWnd:HWND):WINBOOL
public func wHideCaret(hWnd:HWND):Bool{ unsafe{ HideCaret(hWnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ShowCaret(hWnd:HWND):WINBOOL
public func wShowCaret(hWnd:HWND):Bool{ unsafe{ ShowCaret(hWnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetCaretPos(x:INT,y:INT):WINBOOL
public func wSetCaretPos(x:INT,y:INT):Bool{ unsafe{ SetCaretPos(x,y) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetCaretPos(lpPoint:LPPOINT):WINBOOL
public func wGetCaretPos(lpPoint:LPPOINT):Bool{ unsafe{ GetCaretPos(lpPoint) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func MapWindowPoints(hWndFrom:HWND,hWndTo:HWND,lpPoints:LPPOINT,cPoints:UINT):INT
public func wMapWindowPoints(hWndFrom:HWND,hWndTo:HWND,lpPoints:LPPOINT,cPoints:UINT):INT{ unsafe{ MapWindowPoints(hWndFrom,hWndTo,lpPoints,cPoints) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func WindowFromPoint(point:POINT):HWND
public func wWindowFromPoint(point:POINT):HWND{ unsafe{ WindowFromPoint(point) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ChildWindowFromPoint(hWndParent:HWND,point:POINT):HWND
public func wChildWindowFromPoint(hWndParent:HWND,point:POINT):HWND{ unsafe{ ChildWindowFromPoint(hWndParent,point) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ChildWindowFromPointEx(hwnd:HWND,pt:POINT,flags:UINT):HWND
public func wChildWindowFromPointEx(hwnd:HWND,pt:POINT,flags:UINT):HWND{ unsafe{ ChildWindowFromPointEx(hwnd,pt,flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetSystemCursor(hcur:HCURSOR,id:DWORD):WINBOOL
public func wSetSystemCursor(hcur:HCURSOR,id:DWORD):Bool{ unsafe{ SetSystemCursor(hcur,id) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetWindowDC (hWnd:HWND):HDC
public func wGetWindowDC(hWnd:HWND):HDC{ unsafe{ GetWindowDC(hWnd) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ReleaseDC (hWnd:HWND,hDC:HDC):INT;
public func wReleaseDC(hWnd:HWND,hDC:HDC):INT{ unsafe{ ReleaseDC(hWnd,hDC) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyState(nVirtKey:INT):SHORT;
public func wGetKeyState(nVirtKey:INT):SHORT{ unsafe{ GetKeyState(nVirtKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetAsyncKeyState(vKey:INT):SHORT;
public func wGetAsyncKeyState(vKey:INT):SHORT{ unsafe{ GetAsyncKeyState(vKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyboardState(lpKeyState:PBYTE):WINBOOL;
public func wGetKeyboardState(lpKeyState:PBYTE):Bool{ unsafe{ GetKeyboardState(lpKeyState) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetKeyboardState(lpKeyState:LPBYTE):WINBOOL;
public func wSetKeyboardState(lpKeyState:LPBYTE):Bool{ unsafe{ SetKeyboardState(lpKeyState) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMonitorInfoW(hMonitor:HMONITOR,lpmi:LPMONITORINFO):WINBOOL;
public func wGetMonitorInfoW(hMonitor:HMONITOR,lpmi:LPMONITORINFO):Bool{ unsafe{ GetMonitorInfoW(hMonitor,lpmi) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EnumDisplayMonitors(hdc:HDC,lprcClip:LPCRECT,lpfnEnum:CFunc<(HMONITOR,HDC,LPRECT,LPARAM) -> WINBOOL>,dwData:LPARAM):WINBOOL;
public func wEnumDisplayMonitors(hdc:HDC,lprcClip:LPCRECT,lpfnEnum:CFunc<(HMONITOR,HDC,LPRECT,LPARAM) -> WINBOOL>,dwData:LPARAM):Bool{ unsafe{ EnumDisplayMonitors(hdc,lprcClip,lpfnEnum,dwData) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func PtInRect(lprc:LPCRECT,pt:POINT):WINBOOL;
public func wPtInRect(lprc:LPCRECT,pt:POINT):Bool{ unsafe{ PtInRect(lprc,pt) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetDCEx( hWnd:HWND, hrgnClip:HRGN, flags:DWORD ):HDC;
public func wGetDCEx(hWnd:HWND, hrgnClip:HRGN, flags:DWORD):HDC{ unsafe{ GetDCEx(hWnd,hrgnClip,flags) } }

public const TPM_LEFTBUTTON: UInt32 = 0x0000
public const TPM_RIGHTBUTTON: UInt32 = 0x0002
public const TPM_LEFTALIGN: UInt32 = 0x0000
public const TPM_CENTERALIGN: UInt32 = 0x0004
public const TPM_RIGHTALIGN: UInt32 = 0x0008
public const TPM_TOPALIGN: UInt32 = 0x0000
public const TPM_VCENTERALIGN: UInt32 = 0x0010
public const TPM_BOTTOMALIGN: UInt32 = 0x0020

public const TPM_HORIZONTAL: UInt32 = 0x0000
public const TPM_VERTICAL: UInt32 = 0x0040
public const TPM_NONOTIFY: UInt32 = 0x0080
public const TPM_RETURNCMD: UInt32 = 0x0100
public const TPM_RECURSE: UInt32 = 0x0001
public const TPM_HORPOSANIMATION: UInt32 = 0x0400
public const TPM_HORNEGANIMATION: UInt32 = 0x0800
public const TPM_VERPOSANIMATION: UInt32 = 0x1000
public const TPM_VERNEGANIMATION: UInt32 = 0x2000
public const TPM_NOANIMATION: UInt32 = 0x4000
public const TPM_LAYOUTRTL: UInt32 = 0x8000
public const TPM_WORKAREA: UInt32 = 0x10000

@C
public struct tagMENUITEMINFOW {
    public var cbSize:UINT = 0;
    public var fMask:UINT = 0;
    public var fType:UINT = 0;
    public var fState:UINT = 0;
    public var wID:UINT = 0;
    public var hSubMenu:HMENU = HMENU();
    public var hbmpChecked:HBITMAP = HBITMAP();
    public var hbmpUnchecked:HBITMAP = HBITMAP();
    public var dwItemData:ULONG_PTR = 0;
    public var dwTypeData:LPWSTR  = LPWSTR ();
    public var cch:UINT = 0;
    public var hbmpItem:HBITMAP = HBITMAP();
}
public type MENUITEMINFOW = tagMENUITEMINFOW
public type LPMENUITEMINFOW = CPointer<tagMENUITEMINFOW>
public type LPCMENUITEMINFOW = LPMENUITEMINFOW

@C
public struct tagTPMPARAMS {
    public var cbSize:UINT = 0;
    public var rcExclude:RECT = RECT();
}
public type TPMPARAMS = tagTPMPARAMS;
public type LPTPMPARAMS = CPointer<tagTPMPARAMS>;
public type LPCTPMPARAMS = LPTPMPARAMS;
@C
public struct tagMENUINFO {
    public var cbSize:DWORD = 0;
    public var fMask:DWORD = 0;
    public var dwStyle:DWORD = 0;
    public var cyMax:UINT = 0;
    public var hbrBack:HBRUSH = HBRUSH();
    public var dwContextHelpID:DWORD = 0;
    public var dwMenuData:ULONG_PTR = 0;
}
public type MENUINFO = tagMENUINFO;
public type LPMENUINFO = CPointer<tagMENUINFO>;
public type LPCMENUINFO = LPMENUINFO;

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenu(hWnd:HWND):HMENU
public func wGetMenu(hWnd:HWND):HMENU{ unsafe{ GetMenu(hWnd) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetMenu(hWnd:HWND,hMenu:HMENU):Int32
public func wSetMenu(hWnd:HWND,hMenu:HMENU):Bool{ unsafe{ SetMenu(hWnd,hMenu) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ChangeMenuW(hMenu:HMENU,cmd:UINT,lpszNewItem:LPWSTR ,cmdInsert:UINT,flags:UINT):Int32
public func wChangeMenuW(hMenu:HMENU,cmd:UINT,lpszNewItem:LPWSTR ,cmdInsert:UINT,flags:UINT):Bool{ unsafe{ ChangeMenuW(hMenu,cmd,lpszNewItem,cmdInsert,flags) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func HiliteMenuItem(hWnd:HWND,hMenu:HMENU,uIDHiliteItem:UINT,uHilite:UINT):Int32
public func wHiliteMenuItem(hWnd:HWND,hMenu:HMENU,uIDHiliteItem:UINT,uHilite:UINT):Bool{ unsafe{ HiliteMenuItem(hWnd,hMenu,uIDHiliteItem,uHilite) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuStringW(hMenu:HMENU,uIDItem:UINT,lpString:LPWSTR ,cchMax:INT,flags:UINT):INT
public func wGetMenuStringW(hMenu:HMENU,uIDItem:UINT,lpString:LPWSTR ,cchMax:INT,flags:UINT):INT{ unsafe{ GetMenuStringW(hMenu,uIDItem,lpString,cchMax,flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuState(hMenu:HMENU,uId:UINT,uFlags:UINT):UINT
public func wGetMenuState(hMenu:HMENU,uId:UINT,uFlags:UINT):UINT{ unsafe{ GetMenuState(hMenu,uId,uFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DrawMenuBar(hWnd:HWND):Int32
public func wDrawMenuBar(hWnd:HWND):Bool{ unsafe{ DrawMenuBar(hWnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetSystemMenu(hWnd:HWND,bRevert:Int32):HMENU
public func wGetSystemMenu(hWnd:HWND,bRevert:Bool):HMENU{ unsafe{ GetSystemMenu(hWnd,if(bRevert){1}else{0}) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreateMenu():HMENU
public func wCreateMenu():HMENU{ unsafe{ CreateMenu() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreatePopupMenu():HMENU
public func wCreatePopupMenu():HMENU{ unsafe{ CreatePopupMenu() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyMenu(hMenu:HMENU):Int32
public func wDestroyMenu(hMenu:HMENU):Bool{ unsafe{ DestroyMenu(hMenu) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CheckMenuItem(hMenu:HMENU,uIDCheckItem:UINT,uCheck:UINT):DWORD
public func wCheckMenuItem(hMenu:HMENU,uIDCheckItem:UINT,uCheck:UINT):DWORD{ unsafe{ CheckMenuItem(hMenu,uIDCheckItem,uCheck) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EnableMenuItem(hMenu:HMENU,uIDEnableItem:UINT,uEnable:UINT):Int32
public func wEnableMenuItem(hMenu:HMENU,uIDEnableItem:UINT,uEnable:UINT):Bool{ unsafe{ EnableMenuItem(hMenu,uIDEnableItem,uEnable) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetSubMenu(hMenu:HMENU,nPos:INT):HMENU
public func wGetSubMenu(hMenu:HMENU,nPos:INT):HMENU{ unsafe{ GetSubMenu(hMenu,nPos) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuItemID(hMenu:HMENU,nPos:INT):UINT
public func wGetMenuItemID(hMenu:HMENU,nPos:INT):UINT{ unsafe{ GetMenuItemID(hMenu,nPos) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuItemCount(hMenu:HMENU):INT
public func wGetMenuItemCount(hMenu:HMENU):INT{ unsafe{ GetMenuItemCount(hMenu) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InsertMenuW(hMenu:HMENU,uPosition:UINT,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Int32
public func wInsertMenuW(hMenu:HMENU,uPosition:UINT,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Bool{ unsafe{ InsertMenuW(hMenu,uPosition,uFlags,uIDNewItem,lpNewItem) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func AppendMenuW(hMenu:HMENU,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Int32
public func wAppendMenuW(hMenu:HMENU,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Bool{ unsafe{ AppendMenuW(hMenu,uFlags,uIDNewItem,lpNewItem) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ModifyMenuW(hMnu:HMENU,uPosition:UINT,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Int32
public func wModifyMenuW(hMnu:HMENU,uPosition:UINT,uFlags:UINT,uIDNewItem:UINT_PTR,lpNewItem:LPWSTR ):Bool{ unsafe{ ModifyMenuW(hMnu,uPosition,uFlags,uIDNewItem,lpNewItem) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RemoveMenu(hMenu:HMENU,uPosition:UINT,uFlags:UINT):Int32
public func wRemoveMenu(hMenu:HMENU,uPosition:UINT,uFlags:UINT):Bool{ unsafe{ RemoveMenu(hMenu,uPosition,uFlags) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DeleteMenu(hMenu:HMENU,uPosition:UINT,uFlags:UINT):Int32
public func wDeleteMenu(hMenu:HMENU,uPosition:UINT,uFlags:UINT):Bool{ unsafe{ DeleteMenu(hMenu,uPosition,uFlags) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetMenuItemBitmaps(hMenu:HMENU,uPosition:UINT,uFlags:UINT,hBitmapUnchecked:HBITMAP,hBitmapChecked:HBITMAP):Int32
public func wSetMenuItemBitmaps(hMenu:HMENU,uPosition:UINT,uFlags:UINT,hBitmapUnchecked:HBITMAP,hBitmapChecked:HBITMAP):Bool{ unsafe{ SetMenuItemBitmaps(hMenu,uPosition,uFlags,hBitmapUnchecked,hBitmapChecked) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuCheckMarkDimensions():LONG
public func wGetMenuCheckMarkDimensions():LONG{ unsafe{ GetMenuCheckMarkDimensions() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func TrackPopupMenu(hMenu:HMENU,uFlags:UINT,x:INT,y:INT,nReserved:INT,hWnd:HWND,prcRect:CPointer<RECT>):Int32
public func wTrackPopupMenu(hMenu:HMENU,uFlags:UINT,x:INT,y:INT,nReserved:INT,hWnd:HWND,prcRect:RECT):Bool{ 
    var tmp = prcRect
    unsafe{ TrackPopupMenu(hMenu,uFlags,x,y,nReserved,hWnd,inout tmp) 
} != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func TrackPopupMenuEx(hMenu:HMENU,uFlags:UINT,x:INT,y:INT,hWnd:HWND,lptpm:LPTPMPARAMS):Int32
public func wTrackPopupMenuEx(hMenu:HMENU,uFlags:UINT,x:INT,y:INT,hWnd:HWND,lptpm:LPTPMPARAMS):Bool{ unsafe{ TrackPopupMenuEx(hMenu,uFlags,x,y,hWnd,lptpm) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuInfo(unnamedParam1:HMENU,unnamedParam2:LPMENUINFO):Int32
public func wGetMenuInfo(unnamedParam1:HMENU,unnamedParam2:LPMENUINFO):Bool{ unsafe{ GetMenuInfo(unnamedParam1,unnamedParam2) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetMenuInfo(unnamedParam1:HMENU,unnamedParam2:LPMENUINFO):Int32
public func wSetMenuInfo(unnamedParam1:HMENU,unnamedParam2:LPMENUINFO):Bool{ unsafe{ SetMenuInfo(unnamedParam1,unnamedParam2) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EndMenu():Int32
public func wEndMenu():Bool{ unsafe{ EndMenu() } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InsertMenuItemW(hmenu:HMENU,item:UINT,fByPosition:Int32,lpmi:LPCMENUITEMINFOW):Int32
public func wInsertMenuWItemW(hmenu:HMENU,item:UINT,fByPosition:Int32,lpmi:LPCMENUITEMINFOW):Bool{ unsafe{ InsertMenuItemW(hmenu,item,fByPosition,lpmi) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuItemInfoW(hmenu:HMENU,item:UINT,fByPosition:Int32,lpmii:LPMENUITEMINFOW):Int32
public func wGetMenuItemInfoW(hmenu:HMENU,item:UINT,fByPosition:Int32,lpmii:LPMENUITEMINFOW):Bool{ unsafe{ GetMenuItemInfoW(hmenu,item,fByPosition,lpmii) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetMenuItemInfoW(hmenu:HMENU,item:UINT,fByPositon:Int32,lpmii:LPCMENUITEMINFOW):Int32
public func wSetMenuItemInfoW(hmenu:HMENU,item:UINT,fByPositon:Int32,lpmii:LPCMENUITEMINFOW):Bool{ unsafe{ SetMenuItemInfoW(hmenu,item,fByPositon,lpmii) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuDefaultItem(hMenu:HMENU,fByPos:UINT,gmdiFlags:UINT):UINT
public func wGetMenuDefaultItem(hMenu:HMENU,fByPos:UINT,gmdiFlags:UINT):UINT{ unsafe{ GetMenuDefaultItem(hMenu,fByPos,gmdiFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetMenuDefaultItem(hMenu:HMENU,uItem:UINT,fByPos:UINT):Int32
public func wSetMenuDefaultItem(hMenu:HMENU,uItem:UINT,fByPos:UINT):Bool{ unsafe{ SetMenuDefaultItem(hMenu,uItem,fByPos) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetMenuItemRect(hWnd:HWND,hMenu:HMENU,uItem:UINT,lprcItem:LPRECT):Int32
public func wGetMenuItemRect(hWnd:HWND,hMenu:HMENU,uItem:UINT,lprcItem:LPRECT):Bool{ unsafe{ GetMenuItemRect(hWnd,hMenu,uItem,lprcItem) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func MenuItemFromPoint(hWnd:HWND,hMenu:HMENU,ptScreen:POINT):INT
public func wMenuItemFromPoint(hWnd:HWND,hMenu:HMENU,ptScreen:POINT):INT{ unsafe{ MenuItemFromPoint(hWnd,hMenu,ptScreen) } }

const GWL_WNDPROC:Int32 = -4
const GWL_HINSTANCE:Int32 = -6
const GWL_HWNDPARENT:Int32 = -8
const GWL_STYLE:Int32 = -16
const GWL_EXSTYLE:Int32 = -20
const GWL_USERDATA:Int32 = -21
const GWL_ID:Int32 = -12

const GWLP_WNDPROC:Int32 = -4
const GWLP_HINSTANCE:Int32 = -6
const GWLP_HWNDPARENT:Int32 = -8
const GWLP_USERDATA:Int32 = -21
const GWLP_ID:Int32 = -12

const GCL_MENUNAME:Int32 = -8
const GCL_HBRBACKGROUND:Int32 = -10
const GCL_HCURSOR:Int32 = -12
const GCL_HICON:Int32 = -14
const GCL_HMODULE:Int32 = -16
const GCL_CBWNDEXTRA:Int32 = -18
const GCL_CBCLSEXTRA:Int32 = -20
const GCL_WNDPROC:Int32 = -24
const GCL_STYLE:Int32 = -26
const GCW_ATOM:Int32 = -32
const GCL_HICONSM:Int32 = -34

const GCLP_MENUNAME:Int32 = -8
const GCLP_HBRBACKGROUND:Int32 = -10
const GCLP_HCURSOR:Int32 = -12
const GCLP_HICON:Int32 = -14
const GCLP_HMODULE:Int32 = -16
const GCLP_WNDPROC:Int32 = -24
const GCLP_HICONSM:Int32 = -34

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CallWindowProcW (lpPrevWndFunc:WNDPROC, hWnd:HWND, Msg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func wCallWindowProcW(lpPrevWndFunc:WNDPROC, hWnd:HWND, Msg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe{ CallWindowProcW(lpPrevWndFunc,hWnd,Msg,wParam,lParam) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClassInfoExW(hInstance:HINSTANCE, lpszClass:LPCWSTR, lpwcx:LPWNDCLASSEXW):WINBOOL;
public func wGetClassInfoExW(hInstance:HINSTANCE, lpszClass:LPCWSTR, lpwcx:LPWNDCLASSEXW):Bool{ unsafe{ GetClassInfoExW(hInstance,lpszClass,lpwcx) } != 0 }

public type TIMERPROC = CFunc<(hWnd:HWND, uMsg:UINT, idEvent:UINT_PTR, dwTime:DWORD) -> Unit>
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetTimer(hWnd:HWND, nIDEvent:UINT_PTR, uElapse:UINT, lpTimerFunc:TIMERPROC):UINT_PTR;
public func wSetTimer(hWnd:HWND, nIDEvent:UINT_PTR, uElapse:UINT, lpTimerFunc:TIMERPROC):UINT_PTR{
    unsafe{ SetTimer(hWnd,nIDEvent,uElapse,lpTimerFunc) }
}

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func KillTimer(hWnd:HWND, uIDEvent:UINT_PTR):WINBOOL;
public func wKillTimer(hWnd:HWND, uIDEvent:UINT_PTR):Bool{unsafe{ KillTimer(hWnd,uIDEvent) } != 0}

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetNextDlgTabItem(hDlg:HWND, hCtl:HWND, bPrevious:WINBOOL):HWND;
public func wGetNextDlgTabItem(hDlg:HWND, hCtl:HWND, bPrevious:Bool):HWND{ unsafe{ GetNextDlgTabItem(hDlg,hCtl,if(bPrevious){1}else{0}) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetNextDlgGroupItem(hDlg:HWND, hCtl:HWND, bPrevious:WINBOOL):HWND;
public func wGetNextDlgGroupItem(hDlg:HWND, hCtl:HWND, bPrevious:Bool):HWND{ unsafe{ GetNextDlgGroupItem(hDlg,hCtl,if(bPrevious){1}else{0}) } }

public type HDWP = CPointer<Unit>
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func BeginDeferWindowPos (nNumWindows:INT):HDWP;
public func wBeginDeferWindowPos(nNumWindows:INT):HDWP{ unsafe{ BeginDeferWindowPos(nNumWindows) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DeferWindowPos (hWinPosInfo:HDWP, hWnd:HWND, hWndInsertAfter:HWND, x:INT, y:INT, cx:INT, cy:INT, uFlags:UINT):HDWP;
public func wDeferWindowPos (hWinPosInfo:HDWP, hWnd:HWND, hWndInsertAfter:HWND, x:INT, y:INT, cx:INT, cy:INT, uFlags:UINT):HDWP{ unsafe{ DeferWindowPos(hWinPosInfo,hWnd,hWndInsertAfter,x,y,cx,cy,uFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EndDeferWindowPos (hWinPosInfo:HDWP):WINBOOL;
public func wEndDeferWindowPos(hWinPosInfo:HDWP):Bool{ unsafe{ EndDeferWindowPos(hWinPosInfo) } != 0 }

public type PUINT = CPointer<UINT>

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func OpenClipboard(hWndNewOwner:HWND):WINBOOL;
public func wOpenClipboard(hWndNewOwner:HWND):Bool{ unsafe{ OpenClipboard(hWndNewOwner) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CloseClipboard():WINBOOL;
public func wCloseClipboard():Bool{ unsafe{ CloseClipboard() } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipboardSequenceNumber():DWORD;
public func wGetClipboardSequenceNumber():DWORD{ unsafe{ GetClipboardSequenceNumber() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipboardOwner():HWND;
public func wGetClipboardOwner():HWND{ unsafe{ GetClipboardOwner() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetClipboardViewer(hWndNewViewer:HWND):HWND;
public func wSetClipboardViewer(hWndNewViewer:HWND):HWND{ unsafe{ SetClipboardViewer(hWndNewViewer) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipboardViewer():HWND;
public func wGetClipboardViewer():HWND{ unsafe{ GetClipboardViewer() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ChangeClipboardChain(hWndRemove:HWND, hWndNewNext:HWND):WINBOOL;
public func wChangeClipboardChain(hWndRemove:HWND, hWndNewNext:HWND):Bool{ unsafe{ ChangeClipboardChain(hWndRemove,hWndNewNext) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetClipboardData(uFormat:UINT, hMem:HANDLE):HANDLE;
public func wSetClipboardData(uFormat:UINT, hMem:HANDLE):HANDLE{ unsafe{ SetClipboardData(uFormat,hMem) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipboardData(uFormat:UINT):HANDLE;
public func wGetClipboardData(uFormat:UINT):HANDLE{ unsafe{ GetClipboardData(uFormat) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegisterClipboardFormatW(lpszFormat:LPCWSTR):UINT;
public func wRegisterClipboardFormatW(lpszFormat:LPCWSTR):UINT{ unsafe{ RegisterClipboardFormatW(lpszFormat) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CountClipboardFormats():INT;
public func wCountClipboardFormats():INT{ unsafe{ CountClipboardFormats() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EnumClipboardFormats(format:UINT):UINT;
public func wEnumClipboardFormats(format:UINT):UINT{ unsafe{ EnumClipboardFormats(format) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetClipboardFormatNameW(format:UINT, lpszFormatName:LPWSTR, cchMaxCount:INT):INT;
public func wGetClipboardFormatNameW(format:UINT, lpszFormatName:LPWSTR, cchMaxCount:INT):INT{ unsafe { GetClipboardFormatNameW(format,lpszFormatName,cchMaxCount) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func EmptyClipboard():WINBOOL;
public func wEmptyClipboard():Bool{ unsafe{ EmptyClipboard() } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func IsClipboardFormatAvailable(format:UINT):WINBOOL;
public func wIsClipboardFormatAvailable(format:UINT):Bool{ unsafe{ IsClipboardFormatAvailable(format) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetPriorityClipboardFormat(paFormatPriorityList:CPointer<UINT>, cFormats:INT):INT;
public func wGetPriorityClipboardFormat(paFormatPriorityList:CPointer<UINT>, cFormats:INT):INT{ unsafe{ GetPriorityClipboardFormat(paFormatPriorityList,cFormats) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetOpenClipboardWindow():HWND;
public func wGetOpenClipboardWindow():HWND{ unsafe{ GetOpenClipboardWindow() } }
// 此成员要求 NTDDI_VERSION >= 0x060 {
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func AddClipboardFormatListener (hwnd:HWND):WINBOOL;
public func wAddClipboardFormatListener (hwnd:HWND):Bool{ unsafe{ AddClipboardFormatListener(hwnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RemoveClipboardFormatListener (hwnd:HWND):WINBOOL;
public func wRemoveClipboardFormatListener (hwnd:HWND):Bool{ unsafe{ RemoveClipboardFormatListener(hwnd) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetUpdatedClipboardFormats (lpuiFormats:PUINT, cFormats:UINT,  pcFormatsOut:PUINT):WINBOOL;
public func wGetUpdatedClipboardFormats (lpuiFormats:PUINT, cFormats:UINT,  pcFormatsOut:PUINT):Bool{
    unsafe{ GetUpdatedClipboardFormats(lpuiFormats,cFormats,pcFormatsOut) } != 0
}
// }

public let MOD_ALT:UINT32 = 0x0001
public let MOD_CONTROL:UINT32 = 0x0002
public let MOD_SHIFT:UINT32 = 0x0004
public let MOD_WIN:UINT32 = 0x0008
// 此成员要求 NTDDI_VERSION >= 0x0601
public let MOD_NOREPEAT:UINT32 = 0x4000

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegisterHotKey(hWnd:HWND,id:INT,fsModifiers:UINT,vk:UINT):WINBOOL;
public func wRegisterHotKey(hWnd:HWND,id:INT,fsModifiers:UINT,vk:UINT):Bool{ unsafe{ RegisterHotKey(hWnd,id,fsModifiers,vk) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func UnregisterHotKey(hWnd:HWND,id:INT):WINBOOL;
public func wUnregisterHotKey(hWnd:HWND,id:INT):Bool{ unsafe{ UnregisterHotKey(hWnd,id) } != 0 }

@C
public struct tagACCEL {
    public tagACCEL(
        let fVirt:BYTE,
        let key:WORD,
        let cmd:WORD
    ){}
}
public type ACCEL = tagACCEL
public type LPACCEL = CPointer<tagACCEL>

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreateAcceleratorTableW(paccel:LPACCEL,cAccel:INT):HACCEL;
public func wCreateAcceleratorTableW(paccel:LPACCEL,cAccel:INT):HACCEL{ unsafe{ CreateAcceleratorTableW(paccel,cAccel) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func TranslateAcceleratorW(hWnd:HWND,hAccTable:HACCEL,lpMsg:LPMSG):INT;
public func wTranslateAcceleratorW(hWnd:HWND,hAccTable:HACCEL,lpMsg:LPMSG):INT{ unsafe{ TranslateAcceleratorW(hWnd,hAccTable,lpMsg) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyAcceleratorTable(hAccel:HACCEL):WINBOOL;
public func wDestroyAcceleratorTable(hAccel:HACCEL):Bool{ unsafe{ DestroyAcceleratorTable(hAccel) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyIcon(hIcon:HICON):WINBOOL;
public func wDestroyIcon(hIcon:HICON):Bool{ unsafe{ DestroyIcon(hIcon) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DestroyCursor(hCursor:HCURSOR):WINBOOL;
public func wDestroyCursor(hCursor:HCURSOR):Bool{ unsafe{ DestroyCursor(hCursor) } != 0 }

public type HGDIOBJ = CPointer<Unit>

/* 本函数依赖 Gdi32.lib/dll/a
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DeleteObject(ho:HGDIOBJ):WINBOOL;
public func wDeleteObject(ho:HGDIOBJ):Bool{ unsafe{ DeleteObject(ho) } != 0 }*/

const FLASHW_STOP:UInt32 = 0
const FLASHW_CAPTION:UInt32 = 0x00000001
const FLASHW_TRAY:UInt32 = 0x00000002
const FLASHW_ALL:UInt32 = (FLASHW_CAPTION | FLASHW_TRAY)
const FLASHW_TIMER:UInt32 = 0x00000004
const FLASHW_TIMERNOFG:UInt32 = 0x0000000c
@C
public struct FLASHWINFO {
    public FLASHWINFO(
        let cbSize!:UINT = UInt32(sizeOf<FLASHWINFO>()),
        let hwnd!:HWND = HWND(),
        let dwFlags!:DWORD = 0,
        let uCount!:UINT = 0,
        let dwTimeout!:DWORD = 0
    ) {}
}
public type PFLASHWINFO = CPointer<FLASHWINFO>
@C
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func FlashWindow (hWnd:HWND, bInvert:WINBOOL):WINBOOL;
public func wFlashWindow(hWnd:HWND, bInvert:Bool):Bool{ unsafe{ FlashWindow(hWnd,if(bInvert){1}else{0}) } != 0 }
@C
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func FlashWindowEx (pfwi:PFLASHWINFO):WINBOOL;
public func wFlashWindowEx(pfwi:FLASHWINFO):Bool{ 
    var tmp = pfwi
    unsafe{ FlashWindowEx(inout tmp) } != 0
}



public const HKL_PREV:UInt32 = 0
public const HKL_NEXT:UInt32 = 1

public const KLF_ACTIVATE:UInt32 = 0x00000001
public const KLF_SUBSTITUTE_OK:UInt32 = 0x00000002
public const KLF_REORDER:UInt32 = 0x00000008
public const KLF_REPLACELANG:UInt32 = 0x00000010
public const KLF_NOTELLSHELL:UInt32 = 0x00000080
public const KLF_SETFORPROCESS:UInt32 = 0x00000100
public const KLF_SHIFTLOCK:UInt32 = 0x00010000
public const KLF_RESET:UInt32 = 0x40000000

public const INPUTLANGCHANGE_SYSCHARSET:UInt32 = 0x0001
public const INPUTLANGCHANGE_FORWARD:UInt32 = 0x0002
public const INPUTLANGCHANGE_BACKWARD:UInt32 = 0x0004

public const KL_NAMELENGTH:UInt32 = 9

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func LoadKeyboardLayoutA(pwszKLID:LPCSTR, Flags:UINT):HKL;
public func wLoadKeyboardLayoutA(pwszKLID:LPCSTR, Flags:UINT):HKL{ unsafe{ LoadKeyboardLayoutA(pwszKLID,Flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func LoadKeyboardLayoutW(pwszKLID:LPCWSTR, Flags:UINT):HKL;
public func wLoadKeyboardLayoutW(pwszKLID:LPCWSTR, Flags:UINT):HKL{ unsafe{ LoadKeyboardLayoutW(pwszKLID,Flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ActivateKeyboardLayout(hkl:HKL, Flags:UINT):HKL;
public func wActivateKeyboardLayout(hkl:HKL, Flags:UINT):HKL{ unsafe{ ActivateKeyboardLayout(hkl,Flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ToUnicodeEx(wVirtKey:UINT, wScanCode:UINT,lpKeyState:CPointer<BYTE>, pwszBuff:LPWSTR, cchBuff:INT, wFlags:UINT, dwhkl:HKL):INT;
public func wToUnicodeEx(wVirtKey:UINT, wScanCode:UINT,lpKeyState:CPointer<BYTE>, pwszBuff:LPWSTR, cchBuff:INT, wFlags:UINT, dwhkl:HKL):INT{
    unsafe{ ToUnicodeEx(wVirtKey,wScanCode,lpKeyState,pwszBuff,cchBuff,wFlags,dwhkl) }
}
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func UnloadKeyboardLayout(hkl:HKL):WINBOOL;
public func wUnloadKeyboardLayout(hkl:HKL):Bool{ unsafe{ UnloadKeyboardLayout(hkl) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyboardLayoutNameA(pwszKLID:LPSTR):WINBOOL;
public func wGetKeyboardLayoutNameA(pwszKLID:LPSTR):Bool{ unsafe{ GetKeyboardLayoutNameA(pwszKLID) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyboardLayoutNameW(pwszKLID:LPWSTR):WINBOOL;
public func wGetKeyboardLayoutNameW(pwszKLID:LPWSTR):Bool{ unsafe{ GetKeyboardLayoutNameW(pwszKLID) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyboardLayoutList(nBuff:INT, lpList:CPointer<HKL>):INT;
public func wGetKeyboardLayoutList(nBuff:INT, lpList:CPointer<HKL>):INT{ unsafe{ GetKeyboardLayoutList(nBuff,lpList) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func GetKeyboardLayout(idThread:DWORD):HKL;
public func wGetKeyboardLayout(idThread:DWORD):HKL{ unsafe{ GetKeyboardLayout(idThread) } }

public const WH_MIN:Int32 = -1
public const WH_MSGFILTER:Int32 = -1
public const WH_JOURNALRECORD:Int32 = 0
public const WH_JOURNALPLAYBACK:Int32 = 1
public const WH_KEYBOARD:Int32 = 2
public const WH_GETMESSAGE:Int32 = 3
public const WH_CALLWNDPROC:Int32 = 4
public const WH_CBT:Int32 = 5
public const WH_SYSMSGFILTER:Int32 = 6
public const WH_MOUSE:Int32 = 7
public const WH_HARDWARE:Int32 = 8
public const WH_DEBUG:Int32 = 9
public const WH_SHELL:Int32 = 10
public const WH_FOREGROUNDIDLE:Int32 = 11
public const WH_CALLWNDPROCRET:Int32 = 12

public const WH_KEYBOARD_LL:Int32 = 13
public const WH_MOUSE_LL:Int32 = 14

public const WH_MAX:Int32 = 14

public const WH_MINHOOK:Int32 = WH_MIN
public const WH_MAXHOOK:Int32 = WH_MAX

public type HOOKPROC = CFunc<(nCode:INT, wParam:WPARAM, lParam:LPARAM) -> LRESULT>

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowsHookA (nFilterType:INT, pfnFilterProc:HOOKPROC):HHOOK;
public func wSetWindowsHookA (nFilterType:INT, pfnFilterProc:HOOKPROC):HHOOK{ unsafe{ SetWindowsHookA(nFilterType,pfnFilterProc) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowsHookW (nFilterType:INT, pfnFilterProc:HOOKPROC):HHOOK;
public func wSetWindowsHookW (nFilterType:INT, pfnFilterProc:HOOKPROC):HHOOK{ unsafe{ SetWindowsHookW(nFilterType,pfnFilterProc) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func UnhookWindowsHook (nCode:INT,  pfnFilterProc:HOOKPROC):WINBOOL;
public func wUnhookWindowsHook (nCode:INT,  pfnFilterProc:HOOKPROC):Bool{ unsafe{ UnhookWindowsHook(nCode,pfnFilterProc) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowsHookExA (idHook:INT, lpfn:HOOKPROC, hmod:HINSTANCE, dwThreadId:DWORD):HHOOK;
public func wSetWindowsHookExA (idHook:INT, lpfn:HOOKPROC, hmod:HINSTANCE, dwThreadId:DWORD):HHOOK{ unsafe{ SetWindowsHookExA(idHook,lpfn,hmod,dwThreadId) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func SetWindowsHookExW (idHook:INT, lpfn:HOOKPROC, hmod:HINSTANCE, dwThreadId:DWORD):HHOOK;
public func wSetWindowsHookExW (idHook:INT, lpfn:HOOKPROC, hmod:HINSTANCE, dwThreadId:DWORD):HHOOK{ unsafe{ SetWindowsHookExW(idHook,lpfn,hmod,dwThreadId) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func UnhookWindowsHookEx (hhk:HHOOK):WINBOOL;
public func wUnhookWindowsHookEx (hhk:HHOOK):Bool{ unsafe{ UnhookWindowsHookEx(hhk) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CallNextHookEx (hhk:HHOOK, nCode:INT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func wCallNextHookEx (hhk:HHOOK, nCode:INT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe{ CallNextHookEx(hhk,nCode,wParam,lParam) } }
public func wDefHookProc(nCode:INT, wParam:WPARAM, lParam:LPARAM, phhk:CPointer<HHOOK>):LRESULT { unsafe{ CallNextHookEx(phhk.read(),nCode,wParam,lParam) } }