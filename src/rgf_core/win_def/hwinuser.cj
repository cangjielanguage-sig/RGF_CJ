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
package rgf.rgf_core.win_def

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
public const WM_KEYFIRST:UInt32 = 0x0100
public const WM_KEYDOWN:UInt32 = 0x0100
public const WM_KEYUP:UInt32 = 0x0101
public const WM_CHAR:UInt32 = 0x0102
public const WM_DEADCHAR:UInt32 = 0x0103
public const WM_SYSKEYDOWN:UInt32 = 0x0104
public const WM_SYSKEYUP:UInt32 = 0x0105
public const WM_SYSCHAR:UInt32 = 0x0106
public const WM_SYSDEADCHAR:UInt32 = 0x0107
public const WM_UNICHAR:UInt32 = 0x0109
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
public const WM_MOUSEFIRST:UInt32 = 0x0200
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
public const WM_TABLET_FIRST:UInt32 = 0x02c0
public const WM_TABLET_LAST:UInt32 = 0x02df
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

public func winGetLParamX/*GET_X_LPARAM*/(l:Int64):Int32{
    if((l & 0x8000) != 0){
        return -Int32(l & 0x7fff)
    }else{
        return Int32(l & 0x7fff)
    }
}
public func winGetLParamY/*GET_Y_LPARAM*/(l:Int64):Int32{
    let tmp:Int64 = (l >> 16)
    if((tmp & 0x8000) != 0){
        return -Int32(tmp & 0x7fff)
    }else{
        return Int32(tmp & 0x7fff)
    }
}

@CallingConv[STDCALL]
foreign func ShowWindow(hwnd:HWND,nCmdShow:UInt32):WINBOOL
public func winShowWindow(hwnd:HWND,nCmdShow:UInt32):Bool{ unsafe { ShowWindow(hwnd,nCmdShow) } != 0 }
@CallingConv[STDCALL]
foreign func GetMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT):WINBOOL
public func winGetMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT):Bool{ unsafe { GetMessageW(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax) } != 0 }
@CallingConv[STDCALL]
foreign func PeekMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT,wRemoveMsg:UINT):WINBOOL
public func winPeekMessageW (lpMsg:LPMSG, hWnd:HWND, wMsgFilterMin:UINT, wMsgFilterMax:UINT,wRemoveMsg:UINT):Bool{ unsafe { PeekMessageW(lpMsg,hWnd,wMsgFilterMin,wMsgFilterMax,wRemoveMsg) } != 0 }
@CallingConv[STDCALL]
foreign func IsDialogMessageW (hDlg:HWND, lpMsg:LPMSG):WINBOOL
public func winIsDialogMessageW (hDlg:HWND, lpMsg:LPMSG):Bool{ unsafe { IsDialogMessageW(hDlg,lpMsg) } != 0 }
@CallingConv[STDCALL]
foreign func TranslateMessage (lpMsg:LPMSG):WINBOOL
public func winTranslateMessage (lpMsg:LPMSG):Bool{ unsafe { TranslateMessage(lpMsg) } != 0 }
@CallingConv[STDCALL]
foreign func DispatchMessageW (lpMsg:LPMSG):WINBOOL
public func winDispatchMessageW (lpMsg:LPMSG):Bool{ unsafe { DispatchMessageW(lpMsg) } != 0 }
@CallingConv[STDCALL]
foreign func DefWindowProcW (hWnd:HWND , uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT
public func winDefWindowProcW (hWnd:HWND , uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { DefWindowProcW(hWnd,uMsg,wParam,lParam) } }
@CallingConv[STDCALL]
foreign func LoadImageW (hInst:HINSTANCE, name:LPCWSTR, typeVal:UINT, cx:INT, cy:INT, fuLoad:UINT):HANDLE
public func winLoadImageW (hInst:HINSTANCE, name:LPCWSTR, typeVal:UINT, cx:INT, cy:INT, fuLoad:UINT):HANDLE{ unsafe { LoadImageW(hInst,name,typeVal,cx,cy,fuLoad) } }
@CallingConv[STDCALL]
foreign func SendMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func winSendMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { SendMessageW(hwnd,uMsg,wParam,lParam) } }
@CallingConv[STDCALL]
foreign func PostMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT;
public func winPostMessageW (hwnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM):LRESULT{ unsafe { PostMessageW(hwnd,uMsg,wParam,lParam) } }


@CallingConv[STDCALL]
foreign func GetWindowWord (hWnd:HWND, nIndex:INT):WORD;
public func winGetWindowWord (hWnd:HWND, nIndex:INT):WORD{ unsafe { GetWindowWord(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetWindowWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD;
public func winSetWindowWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD{ unsafe { SetWindowWord(hWnd,nIndex,wNewWord) } }
@CallingConv[STDCALL]
foreign func GetWindowLongW (hWnd:HWND, nIndex:INT):LONG;
public func winGetWindowLongW (hWnd:HWND, nIndex:INT):LONG{ unsafe { GetWindowLongW(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetWindowLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):LONG;
public func winSetWindowLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):LONG{ unsafe { SetWindowLongW(hWnd,nIndex,dwNewLong) } }
@CallingConv[STDCALL]
foreign func GetWindowLongPtrW (hWnd:HWND, nIndex:INT):LONG_PTR;
public func winGetWindowLongPtrW (hWnd:HWND, nIndex:INT):LONG_PTR{ unsafe { GetWindowLongPtrW(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetWindowLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):LONG_PTR;
public func winSetWindowWord (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):LONG_PTR{ unsafe { SetWindowLongPtrW(hWnd,nIndex,dwNewLong) } }

@CallingConv[STDCALL]
foreign func GetClassWord (hWnd:HWND, nIndex:INT):WORD;
public func winGetClassWord (hWnd:HWND, nIndex:INT):WORD{ unsafe { GetClassWord(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetClassWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD;
public func winSetClassWord (hWnd:HWND, nIndex:INT, wNewWord:WORD):WORD{ unsafe { SetClassWord(hWnd,nIndex,wNewWord) } }
@CallingConv[STDCALL]
foreign func GetClassLongW (hWnd:HWND, nIndex:INT):DWORD;
public func winGetClassLongW (hWnd:HWND, nIndex:INT):DWORD{ unsafe { GetClassLongW(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetClassLongW (hWnd:HWND, nIndex:INT, dwNewLong:LONG):DWORD;
public func winSetClassWord (hWnd:HWND, nIndex:INT, dwNewLong:LONG):DWORD{ unsafe { SetClassLongW(hWnd,nIndex,dwNewLong) } }
@CallingConv[STDCALL]
foreign func GetClassLongPtrW (hWnd:HWND, nIndex:INT):ULONG_PTR;
public func winGetClassLongPtrW (hWnd:HWND, nIndex:INT):ULONG_PTR{ unsafe { GetClassLongPtrW(hWnd,nIndex) } }
@CallingConv[STDCALL]
foreign func SetClassLongPtrW (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):ULONG_PTR;
public func winSetClassWord (hWnd:HWND, nIndex:INT, dwNewLong:LONG_PTR):ULONG_PTR{ unsafe { SetClassLongPtrW(hWnd,nIndex,dwNewLong) } }
@CallingConv[STDCALL]
foreign func SetWindowPos(hWnd:HWND,hWndInsertAfter:HWND,x:INT,y:INT,cx:INT,cy:INT,uFlags:UINT):WINBOOL
public func winSetWindowPos(hWnd:HWND,hWndInsertAfter:HWND,x:INT,y:INT,cx:INT,cy:INT,uFlags:UINT):Bool{ unsafe{ SetWindowPos(hWnd,hWndInsertAfter,x,y,cx,cy,uFlags) } != 0 }

@CallingConv[STDCALL]
foreign func GetCapture():HWND
public func winGetCapture():HWND{ unsafe{ GetCapture() } }
@CallingConv[STDCALL]
foreign func SetCapture(hWnd:HWND):WINBOOL
public func winSetCapture(hWnd:HWND):Bool{ unsafe{ SetCapture(hWnd) } != 0 }
@CallingConv[STDCALL]
foreign func ReleaseCapture(hWnd:HWND):WINBOOL
public func winReleaseCapture(hWnd:HWND):Bool{ unsafe{ ReleaseCapture(hWnd) } != 0 }

@CallingConv[STDCALL]
foreign func TrackMouseEvent(lpEventTrack:LPTRACKMOUSEEVENT):WINBOOL;
public func winTrackMouseEvent(lpEventTrack:LPTRACKMOUSEEVENT):Bool{ unsafe{ TrackMouseEvent(lpEventTrack) } != 0 }

@CallingConv[STDCALL]
foreign func SetFocus(hWnd:HWND):HWND
public func winSetFocus(hWnd:HWND):HWND{ unsafe{ SetFocus(hWnd) } }

@CallingConv[STDCALL]
foreign func GetFocus():HWND
public func winGetFocus():HWND{ unsafe{ GetFocus() } }

@CallingConv[STDCALL]
foreign func SetActiveWindow(hWnd:HWND):HWND
public func winSetActiveWindow(hWnd:HWND):HWND{ unsafe{ SetActiveWindow(hWnd) } }

@CallingConv[STDCALL]
foreign func EnableWindow(hWnd:HWND,bEnable:WINBOOL):WINBOOL
public func winEnableWindow(hWnd:HWND,bEnable:Bool):Bool{ unsafe{ EnableWindow(hWnd,if(bEnable){1}else{0}) } != 0 }

@CallingConv[STDCALL]
foreign func IsWindowEnabled(hWnd:HWND):WINBOOL
public func winIsWindowEnabled(hWnd:HWND):Bool{ unsafe{ IsWindowEnabled(hWnd) } != 0 }

@CallingConv[STDCALL]
foreign func MoveWindow(hWnd:HWND,x:INT,y:INT,nWidth:INT,nHeight:INT,bRepaint:WINBOOL):WINBOOL
public func winMoveWindow(hWnd:HWND,x:INT,y:INT,nWidth:INT,nHeight:INT,bRepaint:Bool):Bool{ unsafe{ MoveWindow(hWnd,x,y,nWidth,nHeight,if(bRepaint){1}else{0}) } != 0 }

@CallingConv[STDCALL]
foreign func IsWindowVisible(hWnd:HWND):WINBOOL
public func winIsWindowVisible(hWnd:HWND):Bool{ unsafe{ IsWindowVisible(hWnd) } != 0 }

@CallingConv[STDCALL]
foreign func GetParent(hWnd:HWND):HWND
public func winGetParent(hWnd:HWND):HWND{ unsafe{ GetParent(hWnd) } }

@CallingConv[STDCALL]
foreign func SetParent(hWndChild:HWND,hWndNewParent:HWND):HWND
public func winSetParent(hWndChild:HWND,hWndNewParent:HWND):HWND{ unsafe{ SetParent(hWndChild,hWndNewParent) } }

@CallingConv[STDCALL]
foreign func IsChild(hWndParent:HWND,hWnd:HWND):WINBOOL
public func winIsChild(hWndParent:HWND,hWnd:HWND):Bool{ unsafe{ IsChild(hWndParent,hWnd) } != 0 }

@CallingConv[STDCALL]
foreign func GetActiveWindow():HWND
public func winGetActiveWindow():HWND{ unsafe{ GetActiveWindow() } }

@CallingConv[STDCALL]
foreign func GetClientRect(hWnd:HWND,lpRect:LPRECT):WINBOOL
public func winGetClientRect(hWnd:HWND,lpRect:LPRECT):Bool{ unsafe{ GetClientRect(hWnd,lpRect) } != 0 }

@CallingConv[STDCALL]
foreign func GetWindowRect(hWnd:HWND,lpRect:LPRECT):WINBOOL
public func winGetWindowRect(hWnd:HWND,lpRect:LPRECT):Bool{ unsafe{ GetWindowRect(hWnd,lpRect) } != 0 }

@CallingConv[STDCALL]
foreign func GetDesktopWindow():HWND
public func winGetDesktopWindow():HWND{ unsafe{ GetDesktopWindow() } }

@CallingConv[STDCALL]
foreign func ClientToScreen(hWnd:HWND,lpPoint:LPPOINT):WINBOOL
public func winClientToScreen(hWnd:HWND,lpPoint:LPPOINT):Bool{ unsafe{ ClientToScreen(hWnd,lpPoint) } != 0 }

@CallingConv[STDCALL]
foreign func ScreenToClient(hWnd:HWND,lpPoint:LPPOINT):WINBOOL
public func winScreenToClient(hWnd:HWND,lpPoint:LPPOINT):Bool{ unsafe{ ScreenToClient(hWnd,lpPoint) } != 0 }

@CallingConv[STDCALL]
foreign func ShowCursor(bShow:WINBOOL):INT
public func winShowCursor(bShow:Bool):INT{ unsafe{ ShowCursor(if(bShow){1}else{0}) } }
@CallingConv[STDCALL]
foreign func SetCursorPos(x:INT,y:INT):WINBOOL
public func winSetCursorPos(x:INT,y:INT):Bool{ unsafe{ SetCursorPos(x,y) } != 0 }
@CallingConv[STDCALL]
foreign func SetCursor(hCursor:HCURSOR):HCURSOR
public func winSetCursor(hCursor:HCURSOR):HCURSOR{ unsafe{ SetCursor(hCursor) } }
@CallingConv[STDCALL]
foreign func GetCursorPos(lpPoint:LPPOINT):WINBOOL
public func winGetCursorPos(lpPoint:LPPOINT):Bool{ unsafe{ GetCursorPos(lpPoint) } != 0 }
@CallingConv[STDCALL]
foreign func ClipCursor(rECT:LPRECT):WINBOOL
public func winClipCursor(rECT:LPRECT):Bool{ unsafe{ ClipCursor(rECT) } != 0 }
@CallingConv[STDCALL]
foreign func GetClipCursor(lpRect:LPRECT):WINBOOL
public func winGetClipCursor(lpRect:LPRECT):Bool{ unsafe{ GetClipCursor(lpRect) } != 0 }
@CallingConv[STDCALL]
foreign func GetCursor():HCURSOR
public func winGetCursor():HCURSOR{ unsafe{ GetCursor() } }
@CallingConv[STDCALL]
foreign func CreateCaret(hWnd:HWND,hBitmap:HBITMAP,nWidth:INT,nHeight:INT):WINBOOL
public func winCreateCaret(hWnd:HWND,hBitmap:HBITMAP,nWidth:INT,nHeight:INT):Bool{ unsafe{ CreateCaret(hWnd,hBitmap,nWidth,nHeight) } != 0 }
@CallingConv[STDCALL]
foreign func GetCaretBlinkTime():UINT
public func winGetCaretBlinkTime():UINT{ unsafe{ GetCaretBlinkTime() } }
@CallingConv[STDCALL]
foreign func SetCaretBlinkTime(uMSeconds:UINT):WINBOOL
public func winSetCaretBlinkTime(uMSeconds:UINT):Bool{ unsafe{ SetCaretBlinkTime(uMSeconds) } != 0 }
@CallingConv[STDCALL]
foreign func DestroyCaret():WINBOOL
public func winDestroyCaret():Bool{ unsafe{ DestroyCaret() } != 0 }
@CallingConv[STDCALL]
foreign func HideCaret(hWnd:HWND):WINBOOL
public func winHideCaret(hWnd:HWND):Bool{ unsafe{ HideCaret(hWnd) } != 0 }
@CallingConv[STDCALL]
foreign func ShowCaret(hWnd:HWND):WINBOOL
public func winShowCaret(hWnd:HWND):Bool{ unsafe{ ShowCaret(hWnd) } != 0 }
@CallingConv[STDCALL]
foreign func SetCaretPos(x:INT,y:INT):WINBOOL
public func winSetCaretPos(x:INT,y:INT):Bool{ unsafe{ SetCaretPos(x,y) } != 0 }
@CallingConv[STDCALL]
foreign func GetCaretPos(lpPoint:LPPOINT):WINBOOL
public func winGetCaretPos(lpPoint:LPPOINT):Bool{ unsafe{ GetCaretPos(lpPoint) } != 0 }
@CallingConv[STDCALL]
foreign func MapWindowPoints(hWndFrom:HWND,hWndTo:HWND,lpPoints:LPPOINT,cPoints:UINT):INT
public func winMapWindowPoints(hWndFrom:HWND,hWndTo:HWND,lpPoints:LPPOINT,cPoints:UINT):INT{ unsafe{ MapWindowPoints(hWndFrom,hWndTo,lpPoints,cPoints) } }
@CallingConv[STDCALL]
foreign func WindowFromPoint(point:POINT):HWND
public func winWindowFromPoint(point:POINT):HWND{ unsafe{ WindowFromPoint(point) } }
@CallingConv[STDCALL]
foreign func ChildWindowFromPoint(hWndParent:HWND,point:POINT):HWND
public func winChildWindowFromPoint(hWndParent:HWND,point:POINT):HWND{ unsafe{ ChildWindowFromPoint(hWndParent,point) } }
@CallingConv[STDCALL]
foreign func ChildWindowFromPointEx(hwnd:HWND,pt:POINT,flags:UINT):HWND
public func winChildWindowFromPointEx(hwnd:HWND,pt:POINT,flags:UINT):HWND{ unsafe{ ChildWindowFromPointEx(hwnd,pt,flags) } }
@CallingConv[STDCALL]
foreign func SetSystemCursor(hcur:HCURSOR,id:DWORD):WINBOOL
public func winSetSystemCursor(hcur:HCURSOR,id:DWORD):Bool{ unsafe{ SetSystemCursor(hcur,id) } != 0 }
@CallingConv[STDCALL]
foreign func GetWindowDC (hWnd:HWND):HDC
public func winGetWindowDC(hWnd:HWND):HDC{ unsafe{ GetWindowDC(hWnd) } }
@CallingConv[STDCALL]
foreign func ReleaseDC (hWnd:HWND,hDC:HDC):INT;
public func winReleaseDC(hWnd:HWND,hDC:HDC):INT{ unsafe{ ReleaseDC(hWnd,hDC) } }

@CallingConv[STDCALL]
foreign func GetKeyState(nVirtKey:INT):SHORT;
public func winGetKeyState(nVirtKey:INT):SHORT{ unsafe{ GetKeyState(nVirtKey) } }
@CallingConv[STDCALL]
foreign func GetAsyncKeyState(vKey:INT):SHORT;
public func winGetAsyncKeyState(vKey:INT):SHORT{ unsafe{ GetAsyncKeyState(vKey) } }
@CallingConv[STDCALL]
foreign func GetKeyboardState(lpKeyState:PBYTE):WINBOOL;
public func winGetKeyboardState(lpKeyState:PBYTE):Bool{ unsafe{ GetKeyboardState(lpKeyState) } != 0 }
@CallingConv[STDCALL]
foreign func SetKeyboardState(lpKeyState:LPBYTE):WINBOOL;
public func winSetKeyboardState(lpKeyState:LPBYTE):Bool{ unsafe{ SetKeyboardState(lpKeyState) } != 0 }

@CallingConv[STDCALL]
foreign func GetMonitorInfoW(hMonitor:HMONITOR,lpmi:LPMONITORINFO):WINBOOL;
public func winGetMonitorInfoW(hMonitor:HMONITOR,lpmi:LPMONITORINFO):Bool{ unsafe{ GetMonitorInfoW(hMonitor,lpmi) } != 0 }
@CallingConv[STDCALL]
foreign func EnumDisplayMonitors(hdc:HDC,lprcClip:LPCRECT,lpfnEnum:CFunc<(HMONITOR,HDC,LPRECT,LPARAM) -> WINBOOL>,dwData:LPARAM):WINBOOL;
public func winEnumDisplayMonitors(hdc:HDC,lprcClip:LPCRECT,lpfnEnum:CFunc<(HMONITOR,HDC,LPRECT,LPARAM) -> WINBOOL>,dwData:LPARAM):Bool{ unsafe{ EnumDisplayMonitors(hdc,lprcClip,lpfnEnum,dwData) } != 0 }

@CallingConv[STDCALL]
foreign func PtInRect(lprc:LPCRECT,pt:POINT):WINBOOL;
public func winPtInRect(lprc:LPCRECT,pt:POINT):Bool{ unsafe{ PtInRect(lprc,pt) } != 0 }