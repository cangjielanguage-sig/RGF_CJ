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
package rgf.win_imm
import rgf.win_def.*

public const MFT_STRING:UInt32 = MF_STRING
public const MFT_BITMAP:UInt32 = MF_BITMAP
public const MFT_MENUBARBREAK:UInt32 = MF_MENUBARBREAK
public const MFT_MENUBREAK:UInt32 = MF_MENUBREAK
public const MFT_OWNERDRAW:UInt32 = MF_OWNERDRAW
public const MFT_RADIOCHECK:UInt32 = (0x00000200)
public const MFT_SEPARATOR:UInt32 = MF_SEPARATOR
public const MFT_RIGHTORDER:UInt32 = (0x00002000)
public const MFT_RIGHTJUSTIFY:UInt32 = MF_RIGHTJUSTIFY

public const MFS_GRAYED:UInt32 = (0x00000003)
public const MFS_DISABLED:UInt32 = MFS_GRAYED
public const MFS_CHECKED:UInt32 = MF_CHECKED
public const MFS_HILITE:UInt32 = MF_HILITE
public const MFS_ENABLED:UInt32 = MF_ENABLED
public const MFS_UNCHECKED:UInt32 = MF_UNCHECKED
public const MFS_UNHILITE:UInt32 = MF_UNHILITE
public const MFS_DEFAULT:UInt32 = MF_DEFAULT

public const LF_FACESIZE:UInt32 = 32

@C
public struct tagLOGFONTA {
    public tagLOGFONTA (
        let lfHeight!:LONG = 0,
        let lfWidth!:LONG = 0,
        let lfEscapement!:LONG = 0,
        let lfOrientation!:LONG = 0,
        let lfWeight!:LONG = 0,
        let lfItalic!:BYTE = 0,
        let lfUnderline!:BYTE = 0,
        let lfStrikeOut!:BYTE = 0,
        let lfCharSet!:BYTE = 0,
        let lfOutPrecision!:BYTE = 0,
        let lfClipPrecision!:BYTE = 0,
        let lfQuality!:BYTE = 0,
        let lfPitchAndFamily!:BYTE = 0,
        let lfFaceName!:VArray<CHAR,$32> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ]
    ){}
}
public type LOGFONTA = tagLOGFONTA
public type PLOGFONTA = CPointer<tagLOGFONTA>
public type NPLOGFONTA = CPointer<tagLOGFONTA>
public type LPLOGFONTA = CPointer<tagLOGFONTA>
@C
public struct tagLOGFONTW {
    public tagLOGFONTW (
        let lfHeight!:LONG = 0,
        let lfWidth!:LONG = 0,
        let lfEscapement!:LONG = 0,
        let lfOrientation!:LONG = 0,
        let lfWeight!:LONG = 0,
        let lfItalic!:BYTE = 0,
        let lfUnderline!:BYTE = 0,
        let lfStrikeOut!:BYTE = 0,
        let lfCharSet!:BYTE = 0,
        let lfOutPrecision!:BYTE = 0,
        let lfClipPrecision!:BYTE = 0,
        let lfQuality!:BYTE = 0,
        let lfPitchAndFamily!:BYTE = 0,
        let lfFaceName!:VArray<WCHAR,$32> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ]
    ){}
}
public type LOGFONTW = tagLOGFONTW
public type PLOGFONTW = CPointer<tagLOGFONTW>
public type NPLOGFONTW = CPointer<tagLOGFONTW>
public type LPLOGFONTW = CPointer<tagLOGFONTW>

public type LPHKL = CPointer<HKL>
public type HIMC = HANDLE
public type HIMCC = HANDLE

@C
public struct tagCOMPOSITIONFORM {
    public tagCOMPOSITIONFORM (
        let dwStyle!:DWORD = 0,
        let ptCurrentPos!:POINT = POINT(),
        let rcArea!:RECT = RECT()
    ){}
}
public type COMPOSITIONFORM = tagCOMPOSITIONFORM
public type PCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>
public type NPCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>
public type LPCOMPOSITIONFORM = CPointer<tagCOMPOSITIONFORM>

@C
public struct tagCANDIDATEFORM {
    public tagCANDIDATEFORM (
        let dwIndex!:DWORD = 0,
        let dwStyle!:DWORD = 0,
        let ptCurrentPos!:POINT = POINT(),
        let rcArea!:RECT = RECT()
    ){}
}
public type CANDIDATEFORM = tagCANDIDATEFORM
public type PCANDIDATEFORM = CPointer<tagCANDIDATEFORM>
public type NPCANDIDATEFORM = CPointer<tagCANDIDATEFORM>
public type LPCANDIDATEFORM = CPointer<tagCANDIDATEFORM>

@C
public struct tagCANDIDATELIST {
    public tagCANDIDATELIST (
        let dwSize!:DWORD = 0,
        let dwStyle!:DWORD = 0,
        let dwCount!:DWORD = 0,
        let dwSelection!:DWORD = 0,
        let dwPageStart!:DWORD = 0,
        let dwPageSize!:DWORD = 0,
        let dwOffset!:CPointer<DWORD> = CPointer<DWORD>()
    ){}
}
public type CANDIDATELIST = tagCANDIDATELIST
public type PCANDIDATELIST = CPointer<tagCANDIDATELIST>
public type NPCANDIDATELIST = CPointer<tagCANDIDATELIST>
public type LPCANDIDATELIST = CPointer<tagCANDIDATELIST>

@C
public struct tagREGISTERWORDA {
    public tagREGISTERWORDA (
        let lpReading!:LPSTR = LPSTR(),
        let lpWord!:LPSTR = LPSTR()
    ){}
}
public type REGISTERWORDA = tagREGISTERWORDA
public type PREGISTERWORDA = CPointer<tagREGISTERWORDA>
public type NPREGISTERWORDA = CPointer<tagREGISTERWORDA>
public type LPREGISTERWORDA = CPointer<tagREGISTERWORDA>

@C
public struct tagREGISTERWORDW {
    public tagREGISTERWORDW (
        let lpReading!:LPWSTR = LPWSTR(),
        let lpWord!:LPWSTR = LPWSTR()
    ){}
}
public type REGISTERWORDW = tagREGISTERWORDW
public type PREGISTERWORDW = CPointer<tagREGISTERWORDW>
public type NPREGISTERWORDW = CPointer<tagREGISTERWORDW>
public type LPREGISTERWORDW = CPointer<tagREGISTERWORDW>


@C
public struct tagRECONVERTSTRING {
    public tagRECONVERTSTRING (
        let dwSize!:DWORD = 0,
        let dwVersion!:DWORD = 0,
        let dwStrLen!:DWORD = 0,
        let dwStrOffset!:DWORD = 0,
        let dwCompStrLen!:DWORD = 0,
        let dwCompStrOffset!:DWORD = 0,
        let dwTargetStrLen!:DWORD = 0,
        let dwTargetStrOffset!:DWORD = 0
    ){}
}
public type RECONVERTSTRING = tagRECONVERTSTRING
public type PRECONVERTSTRING = CPointer<tagRECONVERTSTRING>
public type NPRECONVERTSTRING = CPointer<tagRECONVERTSTRING>
public type LPRECONVERTSTRING = CPointer<tagRECONVERTSTRING>

public const STYLE_DESCRIPTION_SIZE:UInt32 = 32

@C
public struct tagSTYLEBUFA {
    public tagSTYLEBUFA (
        let dwStyle!:DWORD = 0,
        let szDescription!:VArray<CHAR,$32> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ]
    ){}
}
public type STYLEBUFA = tagSTYLEBUFA
public type PSTYLEBUFA = CPointer<tagSTYLEBUFA>
public type NPSTYLEBUFA = CPointer<tagSTYLEBUFA>
public type LPSTYLEBUFA = CPointer<tagSTYLEBUFA>

@C
public struct tagSTYLEBUFW {
    public tagSTYLEBUFW (
        let dwStyle!:DWORD = 0,
        let szDescription!:VArray<WCHAR,$32> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ]
    ){}
}
public type STYLEBUFW = tagSTYLEBUFW
public type PSTYLEBUFW = CPointer<tagSTYLEBUFW>
public type NPSTYLEBUFW = CPointer<tagSTYLEBUFW>
public type LPSTYLEBUFW = CPointer<tagSTYLEBUFW>

public const IMEMENUITEM_STRING_SIZE:UInt32 = 80

@C
public struct tagIMEMENUITEMINFOA {
    public tagIMEMENUITEMINFOA (
        let cbSize!:UINT = 0,
        let fType!:UINT = 0,
        let fState!:UINT = 0,
        let wID!:UINT = 0,
        let hbmpChecked!:HBITMAP = HBITMAP(),
        let hbmpUnchecked!:HBITMAP = HBITMAP(),
        let dwItemData!:DWORD = 0,
        let szString!:VArray<CHAR,$80> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ],
        let hbmpItem!:HBITMAP = HBITMAP()
    ){}
}
public type IMEMENUITEMINFOA = tagIMEMENUITEMINFOA
public type PIMEMENUITEMINFOA = CPointer<tagIMEMENUITEMINFOA>
public type NPIMEMENUITEMINFOA = CPointer<tagIMEMENUITEMINFOA>
public type LPIMEMENUITEMINFOA = CPointer<tagIMEMENUITEMINFOA>

@C
public struct tagIMEMENUITEMINFOW {
    public tagIMEMENUITEMINFOW (
        let cbSize!:UINT = 0,
        let fType!:UINT = 0,
        let fState!:UINT = 0,
        let wID!:UINT = 0,
        let hbmpChecked!:HBITMAP = HBITMAP(),
        let hbmpUnchecked!:HBITMAP = HBITMAP(),
        let dwItemData!:DWORD = 0,
        let szString!:VArray<CHAR,$80> = [
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0,
            0,0,0,0,0,0,0,0
        ],
        let hbmpItem!:HBITMAP = HBITMAP()
    ){}
}
public type IMEMENUITEMINFOW = tagIMEMENUITEMINFOW
public type PIMEMENUITEMINFOW = CPointer<tagIMEMENUITEMINFOW>
public type NPIMEMENUITEMINFOW = CPointer<tagIMEMENUITEMINFOW>
public type LPIMEMENUITEMINFOW = CPointer<tagIMEMENUITEMINFOW>


@C
public struct tagIMECHARPOSITION {
    public tagIMECHARPOSITION (
        let dwSize!:DWORD = 0,
        let dwCharPos!:DWORD = 0,
        let pt!:POINT = POINT(),
        let cLineHeight!:UINT = 0,
        let rcDocument!:RECT = RECT()
    ){}
}
public type IMECHARPOSITION = tagIMECHARPOSITION
public type PIMECHARPOSITION = CPointer<tagIMECHARPOSITION>
public type NPIMECHARPOSITION = CPointer<tagIMECHARPOSITION>
public type LPIMECHARPOSITION = CPointer<tagIMECHARPOSITION>


public const IMC_GETCANDIDATEPOS:UInt32 = 0x0007
public const IMC_SETCANDIDATEPOS:UInt32 = 0x0008
public const IMC_GETCOMPOSITIONFONT:UInt32 = 0x0009
public const IMC_SETCOMPOSITIONFONT:UInt32 = 0x000A
public const IMC_GETCOMPOSITIONWINDOW:UInt32 = 0x000B
public const IMC_SETCOMPOSITIONWINDOW:UInt32 = 0x000C
public const IMC_GETSTATUSWINDOWPOS:UInt32 = 0x000F
public const IMC_SETSTATUSWINDOWPOS:UInt32 = 0x0010
public const IMC_CLOSESTATUSWINDOW:UInt32 = 0x0021
public const IMC_OPENSTATUSWINDOW:UInt32 = 0x0022

public const NI_OPENCANDIDATE:UInt32 = 0x0010
public const NI_CLOSECANDIDATE:UInt32 = 0x0011
public const NI_SELECTCANDIDATESTR:UInt32 = 0x0012
public const NI_CHANGECANDIDATELIST:UInt32 = 0x0013
public const NI_FINALIZECONVERSIONRESULT:UInt32 = 0x0014
public const NI_COMPOSITIONSTR:UInt32 = 0x0015
public const NI_SETCANDIDATE_PAGESTART:UInt32 = 0x0016
public const NI_SETCANDIDATE_PAGESIZE:UInt32 = 0x0017
public const NI_IMEMENUSELECTED:UInt32 = 0x0018

public const ISC_SHOWUICANDIDATEWINDOW:UInt32 = 0x00000001
public const ISC_SHOWUICOMPOSITIONWINDOW:UInt32 = 0x80000000
public const ISC_SHOWUIGUIDELINE:UInt32 = 0x40000000
public const ISC_SHOWUIALLCANDIDATEWINDOW:UInt32 = 0x0000000F
public const ISC_SHOWUIALL:UInt32 = 0xC000000F

public const CPS_COMPLETE:UInt32 = 0x0001
public const CPS_CONVERT:UInt32 = 0x0002
public const CPS_REVERT:UInt32 = 0x0003
public const CPS_CANCEL:UInt32 = 0x0004

public const MOD_LEFT:UInt32 = 0x8000
public const MOD_RIGHT:UInt32 = 0x4000

public const MOD_ON_KEYUP:UInt32 = 0x0800
public const MOD_IGNORE_ALL_MODIFIER:UInt32 = 0x0400

public const IME_CHOTKEY_IME_NONIME_TOGGLE:UInt32 = 0x10
public const IME_CHOTKEY_SHAPE_TOGGLE:UInt32 = 0x11
public const IME_CHOTKEY_SYMBOL_TOGGLE:UInt32 = 0x12

public const IME_JHOTKEY_CLOSE_OPEN:UInt32 = 0x30

public const IME_KHOTKEY_SHAPE_TOGGLE:UInt32 = 0x50
public const IME_KHOTKEY_HANJACONVERT:UInt32 = 0x51
public const IME_KHOTKEY_ENGLISH:UInt32 = 0x52

public const IME_THOTKEY_IME_NONIME_TOGGLE:UInt32 = 0x70
public const IME_THOTKEY_SHAPE_TOGGLE:UInt32 = 0x71
public const IME_THOTKEY_SYMBOL_TOGGLE:UInt32 = 0x72

public const IME_HOTKEY_DSWITCH_FIRST:UInt32 = 0x100
public const IME_HOTKEY_DSWITCH_LAST:UInt32 = 0x11F

public const IME_HOTKEY_PRIVATE_FIRST:UInt32 = 0x200
public const IME_ITHOTKEY_RESEND_RESULTSTR:UInt32 = 0x200
public const IME_ITHOTKEY_PREVIOUS_COMPOSITION:UInt32 = 0x201
public const IME_ITHOTKEY_UISTYLE_TOGGLE:UInt32 = 0x202
public const IME_ITHOTKEY_RECONVERTSTRING:UInt32 = 0x203
public const IME_HOTKEY_PRIVATE_LAST:UInt32 = 0x21F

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

public const CS_INSERTCHAR:UInt32 = 0x2000
public const CS_NOMOVECARET:UInt32 = 0x4000

public const IMEVER_0310:UInt32 = 0x0003000A
public const IMEVER_0400:UInt32 = 0x00040000

public const IME_PROP_AT_CARET:UInt32 = 0x00010000
public const IME_PROP_SPECIAL_UI:UInt32 = 0x00020000
public const IME_PROP_CANDLIST_START_FROM_1:UInt32 = 0x00040000
public const IME_PROP_UNICODE:UInt32 = 0x00080000
public const IME_PROP_COMPLETE_ON_UNSELECT:UInt32 = 0x00100000

public const UI_CAP_2700:UInt32 = 0x00000001
public const UI_CAP_ROT90:UInt32 = 0x00000002
public const UI_CAP_ROTANY:UInt32 = 0x00000004

public const SCS_CAP_COMPSTR:UInt32 = 0x00000001
public const SCS_CAP_MAKEREAD:UInt32 = 0x00000002
public const SCS_CAP_SETRECONVERTSTRING:UInt32 = 0x00000004

public const SELECT_CAP_CONVERSION:UInt32 = 0x00000001
public const SELECT_CAP_SENTENCE:UInt32 = 0x00000002

public const GGL_LEVEL:UInt32 = 0x00000001
public const GGL_INDEX:UInt32 = 0x00000002
public const GGL_STRING:UInt32 = 0x00000003
public const GGL_PRIVATE:UInt32 = 0x00000004

public const GL_LEVEL_NOGUIDELINE:UInt32 = 0x00000000
public const GL_LEVEL_FATAL:UInt32 = 0x00000001
public const GL_LEVEL_ERROR:UInt32 = 0x00000002
public const GL_LEVEL_WARNING:UInt32 = 0x00000003
public const GL_LEVEL_INFORMATION:UInt32 = 0x00000004

public const GL_ID_UNKNOWN:UInt32 = 0x00000000
public const GL_ID_NOMODULE:UInt32 = 0x00000001
public const GL_ID_NODICTIONARY:UInt32 = 0x00000010
public const GL_ID_CANNOTSAVE:UInt32 = 0x00000011
public const GL_ID_NOCONVERT:UInt32 = 0x00000020
public const GL_ID_TYPINGERROR:UInt32 = 0x00000021
public const GL_ID_TOOMANYSTROKE:UInt32 = 0x00000022
public const GL_ID_READINGCONFLICT:UInt32 = 0x00000023
public const GL_ID_INPUTREADING:UInt32 = 0x00000024
public const GL_ID_INPUTRADICAL:UInt32 = 0x00000025
public const GL_ID_INPUTCODE:UInt32 = 0x00000026
public const GL_ID_INPUTSYMBOL:UInt32 = 0x00000027
public const GL_ID_CHOOSECANDIDATE:UInt32 = 0x00000028
public const GL_ID_REVERSECONVERSION:UInt32 = 0x00000029
public const GL_ID_PRIVATE_FIRST:UInt32 = 0x00008000
public const GL_ID_PRIVATE_LAST:UInt32 = 0x0000FFFF

public const IGP_GETIMEVERSION:UInt32 = 0xFFFFFFFC //-4
public const IGP_PROPERTY:UInt32 = 0x00000004
public const IGP_CONVERSION:UInt32 = 0x00000008
public const IGP_SENTENCE:UInt32 = 0x0000000c
public const IGP_UI:UInt32 = 0x00000010
public const IGP_SETCOMPSTR:UInt32 = 0x00000014
public const IGP_SELECT:UInt32 = 0x00000018

public const SCS_SETSTR:UInt32 = (GCS_COMPREADSTR|GCS_COMPSTR)
public const SCS_CHANGEATTR:UInt32 = (GCS_COMPREADATTR|GCS_COMPATTR)
public const SCS_CHANGECLAUSE:UInt32 = (GCS_COMPREADCLAUSE|GCS_COMPCLAUSE)
public const SCS_SETRECONVERTSTRING:UInt32 = 0x00010000
public const SCS_QUERYRECONVERTSTRING:UInt32 = 0x00020000

public const ATTR_INPUT:UInt32 = 0x00
public const ATTR_TARGET_CONVERTED:UInt32 = 0x01
public const ATTR_CONVERTED:UInt32 = 0x02
public const ATTR_TARGET_NOTCONVERTED:UInt32 = 0x03
public const ATTR_INPUT_ERROR:UInt32 = 0x04
public const ATTR_FIXEDCONVERTED:UInt32 = 0x05

public const CFS_DEFAULT:UInt32 = 0x0000
public const CFS_RECT:UInt32 = 0x0001
public const CFS_POINT:UInt32 = 0x0002
public const CFS_FORCE_POSITION:UInt32 = 0x0020
public const CFS_CANDIDATEPOS:UInt32 = 0x0040
public const CFS_EXCLUDE:UInt32 = 0x0080

public const GCL_CONVERSION:UInt32 = 0x0001
public const GCL_REVERSECONVERSION:UInt32 = 0x0002
public const GCL_REVERSE_LENGTH:UInt32 = 0x0003

public const IME_CMODE_ALPHANUMERIC:UInt32 = 0x0000
public const IME_CMODE_NATIVE:UInt32 = 0x0001
public const IME_CMODE_CHINESE:UInt32 = IME_CMODE_NATIVE

public const IME_CMODE_HANGEUL:UInt32 = IME_CMODE_NATIVE
public const IME_CMODE_HANGUL:UInt32 = IME_CMODE_NATIVE
public const IME_CMODE_JAPANESE:UInt32 = IME_CMODE_NATIVE
public const IME_CMODE_KATAKANA:UInt32 = 0x0002
public const IME_CMODE_LANGUAGE:UInt32 = 0x0003
public const IME_CMODE_FULLSHAPE:UInt32 = 0x0008
public const IME_CMODE_ROMAN:UInt32 = 0x0010
public const IME_CMODE_CHARCODE:UInt32 = 0x0020
public const IME_CMODE_HANJACONVERT:UInt32 = 0x0040
public const IME_CMODE_SOFTKBD:UInt32 = 0x0080
public const IME_CMODE_NOCONVERSION:UInt32 = 0x0100
public const IME_CMODE_EUDC:UInt32 = 0x0200
public const IME_CMODE_SYMBOL:UInt32 = 0x0400
public const IME_CMODE_FIXED:UInt32 = 0x0800
public const IME_CMODE_RESERVED:UInt32 = 0xF0000000

public const IME_SMODE_NONE:UInt32 = 0x0000
public const IME_SMODE_PLAURALCLAUSE:UInt32 = 0x0001
public const IME_SMODE_SINGLECONVERT:UInt32 = 0x0002
public const IME_SMODE_AUTOMATIC:UInt32 = 0x0004
public const IME_SMODE_PHRASEPREDICT:UInt32 = 0x0008
public const IME_SMODE_CONVERSATION:UInt32 = 0x0010
public const IME_SMODE_RESERVED:UInt32 = 0x0000F000

public const IME_CAND_UNKNOWN:UInt32 = 0x0000
public const IME_CAND_READ:UInt32 = 0x0001
public const IME_CAND_CODE:UInt32 = 0x0002
public const IME_CAND_MEANING:UInt32 = 0x0003
public const IME_CAND_RADICAL:UInt32 = 0x0004
public const IME_CAND_STROKE:UInt32 = 0x0005

public const IMN_CLOSESTATUSWINDOW:UInt32 = 0x0001
public const IMN_OPENSTATUSWINDOW:UInt32 = 0x0002
public const IMN_CHANGECANDIDATE:UInt32 = 0x0003
public const IMN_CLOSECANDIDATE:UInt32 = 0x0004
public const IMN_OPENCANDIDATE:UInt32 = 0x0005
public const IMN_SETCONVERSIONMODE:UInt32 = 0x0006
public const IMN_SETSENTENCEMODE:UInt32 = 0x0007
public const IMN_SETOPENSTATUS:UInt32 = 0x0008
public const IMN_SETCANDIDATEPOS:UInt32 = 0x0009
public const IMN_SETCOMPOSITIONFONT:UInt32 = 0x000A
public const IMN_SETCOMPOSITIONWINDOW:UInt32 = 0x000B
public const IMN_SETSTATUSWINDOWPOS:UInt32 = 0x000C
public const IMN_GUIDELINE:UInt32 = 0x000D
public const IMN_PRIVATE:UInt32 = 0x000E

public const IMR_COMPOSITIONWINDOW:UInt32 = 0x0001
public const IMR_CANDIDATEWINDOW:UInt32 = 0x0002
public const IMR_COMPOSITIONFONT:UInt32 = 0x0003
public const IMR_RECONVERTSTRING:UInt32 = 0x0004
public const IMR_CONFIRMRECONVERTSTRING:UInt32 = 0x0005
public const IMR_QUERYCHARPOSITION:UInt32 = 0x0006
public const IMR_DOCUMENTFEED:UInt32 = 0x0007

public const IMM_ERROR_NODATA:UInt32 = 0xFFFFFFFF //(-1)
public const IMM_ERROR_GENERAL:UInt32 = 0xFFFFFFFE //(-2)

public const IME_CONFIG_GENERAL:UInt32 = 1
public const IME_CONFIG_REGISTERWORD:UInt32 = 2
public const IME_CONFIG_SELECTDICTIONARY:UInt32 = 3

public const IME_ESC_QUERY_SUPPORT:UInt32 = 0x0003
public const IME_ESC_RESERVED_FIRST:UInt32 = 0x0004
public const IME_ESC_RESERVED_LAST:UInt32 = 0x07FF
public const IME_ESC_PRIVATE_FIRST:UInt32 = 0x0800
public const IME_ESC_PRIVATE_LAST:UInt32 = 0x0FFF

public const IME_ESC_SEQUENCE_TO_INTERNAL:UInt32 = 0x1001
public const IME_ESC_GET_EUDC_DICTIONARY:UInt32 = 0x1003
public const IME_ESC_SET_EUDC_DICTIONARY:UInt32 = 0x1004
public const IME_ESC_MAX_KEY:UInt32 = 0x1005
public const IME_ESC_IME_NAME:UInt32 = 0x1006
public const IME_ESC_SYNC_HOTKEY:UInt32 = 0x1007
public const IME_ESC_HANJA_MODE:UInt32 = 0x1008
public const IME_ESC_AUTOMATA:UInt32 = 0x1009
public const IME_ESC_PRIVATE_HOTKEY:UInt32 = 0x100a
public const IME_ESC_GETHELPFILENAME:UInt32 = 0x100b

public const IME_REGWORD_STYLE_EUDC:UInt32 = 0x00000001
public const IME_REGWORD_STYLE_USER_FIRST:UInt32 = 0x80000000
public const IME_REGWORD_STYLE_USER_LAST:UInt32 = 0xFFFFFFFF

public const IACE_CHILDREN:UInt32 = 0x0001
public const IACE_DEFAULT:UInt32 = 0x0010
public const IACE_IGNORENOCONTEXT:UInt32 = 0x0020

public const IGIMIF_RIGHTMENU:UInt32 = 0x0001

public const IGIMII_CMODE:UInt32 = 0x0001
public const IGIMII_SMODE:UInt32 = 0x0002
public const IGIMII_CONFIGURE:UInt32 = 0x0004
public const IGIMII_TOOLS:UInt32 = 0x0008
public const IGIMII_HELP:UInt32 = 0x0010
public const IGIMII_OTHER:UInt32 = 0x0020
public const IGIMII_INPUTTOOLS:UInt32 = 0x0040

public const IMFT_RADIOCHECK:UInt32 = 0x00001
public const IMFT_SEPARATOR:UInt32 = 0x00002
public const IMFT_SUBMENU:UInt32 = 0x00004

public const IMFS_GRAYED:UInt32 = MFS_GRAYED
public const IMFS_DISABLED:UInt32 = MFS_DISABLED
public const IMFS_CHECKED:UInt32 = MFS_CHECKED
public const IMFS_HILITE:UInt32 = MFS_HILITE
public const IMFS_ENABLED:UInt32 = MFS_ENABLED
public const IMFS_UNCHECKED:UInt32 = MFS_UNCHECKED
public const IMFS_UNHILITE:UInt32 = MFS_UNHILITE
public const IMFS_DEFAULT:UInt32 = MFS_DEFAULT

public const SOFTKEYBOARD_TYPE_T1:UInt32 = 0x0001
public const SOFTKEYBOARD_TYPE_C1:UInt32 = 0x0002

public type IMCENUMPROC = CFunc<(HIMC,LPARAM) -> WINBOOL>
public type REGISTERWORDENUMPROCA = CFunc<(LPCSTR,DWORD,LPCSTR,LPVOID) -> INT>
public type REGISTERWORDENUMPROCW = CFunc<(LPCWSTR,DWORD,LPCWSTR,LPVOID) -> INT>

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmInstallIMEA(lpszIMEFileName:LPCSTR ,lpszLayoutText:LPCSTR ):HKL;
public func wImmInstallIMEA(lpszIMEFileName:LPCSTR ,lpszLayoutText:LPCSTR ):HKL{ unsafe{ ImmInstallIMEA(lpszIMEFileName,lpszLayoutText) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmInstallIMEW(lpszIMEFileName:LPCWSTR ,lpszLayoutText:LPCWSTR ):HKL;
public func wImmInstallIMEW(lpszIMEFileName:LPCWSTR ,lpszLayoutText:LPCWSTR ):HKL{ unsafe{ ImmInstallIMEW(lpszIMEFileName,lpszLayoutText) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetDefaultIMEWnd(hwnd:HWND):HWND;
public func wImmGetDefaultIMEWnd(hwnd:HWND):HWND{ unsafe{ ImmGetDefaultIMEWnd(hwnd) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetDescriptionA(hkl:HKL,str:LPSTR,uBufLen:UINT):UINT;
public func wImmGetDescriptionA(hkl:HKL,str:LPSTR,uBufLen:UINT):UINT{ unsafe{ ImmGetDescriptionA(hkl,str,uBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetDescriptionW(hkl:HKL,str:LPWSTR,uBufLen:UINT ):UINT;
public func wImmGetDescriptionW(hkl:HKL,str:LPWSTR,uBufLen:UINT ):UINT{ unsafe{ ImmGetDescriptionW(hkl,str,uBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetIMEFileNameA(hkl:HKL,str:LPSTR,uBufLen:UINT ):UINT;
public func wImmGetIMEFileNameA(hkl:HKL,str:LPSTR,uBufLen:UINT ):UINT{ unsafe{ ImmGetIMEFileNameA(hkl,str,uBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetIMEFileNameW(hkl:HKL,str:LPWSTR,uBufLen:UINT ):UINT;
public func wImmGetIMEFileNameW(hkl:HKL,str:LPWSTR,uBufLen:UINT ):UINT{ unsafe{ ImmGetIMEFileNameW(hkl,str,uBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetProperty(hkl:HKL,param:DWORD):DWORD;
public func wImmGetProperty(hkl:HKL,param:DWORD):DWORD{ unsafe{ ImmGetProperty(hkl,param) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmIsIME(hkl:HKL):WINBOOL;
public func wImmIsIME(hkl:HKL):Bool{ unsafe{ ImmIsIME(hkl) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSimulateHotKey(hwnd:HWND,param:DWORD):WINBOOL;
public func wImmSimulateHotKey(hwnd:HWND,param:DWORD):Bool{ unsafe{ ImmSimulateHotKey(hwnd,param) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmCreateContext():HIMC;
public func wImmCreateContext():HIMC{ unsafe{ ImmCreateContext() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmDestroyContext(himc:HIMC):WINBOOL;
public func wImmDestroyContext(himc:HIMC):Bool{ unsafe{ ImmDestroyContext(himc) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetContext(hwnd:HWND):HIMC;
public func wImmGetContext(hwnd:HWND):HIMC{ unsafe{ ImmGetContext(hwnd) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmReleaseContext(hwnd:HWND,himc:HIMC):WINBOOL;
public func wImmReleaseContext(hwnd:HWND,himc:HIMC):Bool{ unsafe{ ImmReleaseContext(hwnd,himc) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmAssociateContext(hwnd:HWND,himc:HIMC):HIMC;
public func wImmAssociateContext(hwnd:HWND,himc:HIMC):HIMC{ unsafe{ ImmAssociateContext(hwnd,himc) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmAssociateContextEx(hwnd:HWND,himc:HIMC,param:DWORD):WINBOOL;
public func wImmAssociateContextEx(hwnd:HWND,himc:HIMC,param:DWORD):Bool{ unsafe{ ImmAssociateContextEx(hwnd,himc,param) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCompositionStringA(himc:HIMC,param:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG;
public func wImmGetCompositionStringA(himc:HIMC,param:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG{ unsafe{ ImmGetCompositionStringA(himc,param,lpBuf,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCompositionStringW(himc:HIMC,param:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG;
public func wImmGetCompositionStringW(himc:HIMC,param:DWORD,lpBuf:LPVOID,dwBufLen:DWORD):LONG{ unsafe{ ImmGetCompositionStringW(himc,param,lpBuf,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCompositionStringA(himc:HIMC,dwIndex:DWORD ,lpComp:LPVOID ,param:DWORD,lpRead:LPVOID ,dwReadLen:DWORD):WINBOOL;
public func wImmSetCompositionStringA(himc:HIMC,dwIndex:DWORD ,lpComp:LPVOID ,param:DWORD,lpRead:LPVOID ,dwReadLen:DWORD):Bool{ unsafe{ ImmSetCompositionStringA(himc,dwIndex ,lpComp ,param,lpRead ,dwReadLen) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCompositionStringW(himc:HIMC,dwIndex:DWORD ,lpComp:LPVOID ,param:DWORD,lpRead:LPVOID ,dwReadLen:DWORD):WINBOOL;
public func wImmSetCompositionStringW(himc:HIMC,dwIndex:DWORD ,lpComp:LPVOID ,param:DWORD,lpRead:LPVOID ,dwReadLen:DWORD):Bool{ unsafe{ ImmSetCompositionStringW(himc,dwIndex ,lpComp ,param,lpRead ,dwReadLen) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCandidateListCountA(himc:HIMC,lpdwListCount:LPDWORD):DWORD;
public func wImmGetCandidateListCountA(himc:HIMC,lpdwListCount:LPDWORD):DWORD{ unsafe{ ImmGetCandidateListCountA(himc,lpdwListCount) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCandidateListCountW(himc:HIMC,lpdwListCount:LPDWORD):DWORD;
public func wImmGetCandidateListCountW(himc:HIMC,lpdwListCount:LPDWORD):DWORD{ unsafe{ ImmGetCandidateListCountW(himc,lpdwListCount) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCandidateListA(himc:HIMC,deIndex:DWORD,lpCandList:LPCANDIDATELIST,dwBufLen:DWORD):DWORD;
public func wImmGetCandidateListA(himc:HIMC,deIndex:DWORD,lpCandList:LPCANDIDATELIST,dwBufLen:DWORD):DWORD{ unsafe{ ImmGetCandidateListA(himc,deIndex,lpCandList,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCandidateListW(himc:HIMC,deIndex:DWORD,lpCandList:LPCANDIDATELIST,dwBufLen:DWORD):DWORD;
public func wImmGetCandidateListW(himc:HIMC,deIndex:DWORD,lpCandList:LPCANDIDATELIST,dwBufLen:DWORD):DWORD{ unsafe{ ImmGetCandidateListW(himc,deIndex,lpCandList,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetGuideLineA(himc:HIMC,dwIndex:DWORD,lpBuf:LPSTR,dwBufLen:DWORD):DWORD;
public func wImmGetGuideLineA(himc:HIMC,dwIndex:DWORD,lpBuf:LPSTR,dwBufLen:DWORD):DWORD{ unsafe{ ImmGetGuideLineA(himc,dwIndex,lpBuf,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetGuideLineW(himc:HIMC,dwIndex:DWORD,lpBuf:LPWSTR,dwBufLen:DWORD):DWORD;
public func wImmGetGuideLineW(himc:HIMC,dwIndex:DWORD,lpBuf:LPWSTR,dwBufLen:DWORD):DWORD{ unsafe{ ImmGetGuideLineW(himc,dwIndex,lpBuf,dwBufLen) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetConversionStatus(himc:HIMC,lpfdwConversion:LPDWORD,lpfdwSentence:LPDWORD):WINBOOL;
public func wImmGetConversionStatus(himc:HIMC,lpfdwConversion:LPDWORD,lpfdwSentence:LPDWORD):Bool{ unsafe{ ImmGetConversionStatus(himc,lpfdwConversion,lpfdwSentence) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetConversionStatus(himc:HIMC,param1:DWORD,param2:DWORD):WINBOOL;
public func wImmSetConversionStatus(himc:HIMC,param1:DWORD,param2:DWORD):Bool{ unsafe{ ImmSetConversionStatus(himc,param1,param2) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetOpenStatus(himc:HIMC):WINBOOL;
public func wImmGetOpenStatus(himc:HIMC):Bool{ unsafe{ ImmGetOpenStatus(himc) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetOpenStatus(himc:HIMC,param:WINBOOL):WINBOOL;
public func wImmSetOpenStatus(himc:HIMC,param:Bool):Bool{ unsafe{ ImmSetOpenStatus(himc,if(param){1}else{0}) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCompositionFontA(himc:HIMC,lplf:LPLOGFONTA):WINBOOL;
public func wImmGetCompositionFontA(himc:HIMC,lplf:LPLOGFONTA):Bool{ unsafe{ ImmGetCompositionFontA(himc,lplf) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCompositionFontW(himc:HIMC,lplf:LPLOGFONTW):WINBOOL;
public func wImmGetCompositionFontW(himc:HIMC,lplf:LPLOGFONTW):Bool{ unsafe{ ImmGetCompositionFontW(himc,lplf) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCompositionFontA(himc:HIMC,lplf:LPLOGFONTA):WINBOOL;
public func wImmSetCompositionFontA(himc:HIMC,lplf:LPLOGFONTA):Bool{ unsafe{ ImmSetCompositionFontA(himc,lplf) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCompositionFontW(himc:HIMC,lplf:LPLOGFONTW):WINBOOL;
public func wImmSetCompositionFontW(himc:HIMC,lplf:LPLOGFONTW):Bool{ unsafe{ ImmSetCompositionFontW(himc,lplf) } != 0 }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmConfigureIMEA(hkl:HKL,hwnd:HWND,param1:DWORD,param2:LPVOID):WINBOOL;
public func wImmConfigureIMEA(hkl:HKL,hwnd:HWND,param1:DWORD,param2:LPVOID):Bool{ unsafe{ ImmConfigureIMEA(hkl,hwnd,param1,param2) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmConfigureIMEW(hkl:HKL,hwnd:HWND,param1:DWORD,param2:LPVOID):WINBOOL;
public func wImmConfigureIMEW(hkl:HKL,hwnd:HWND,param1:DWORD,param2:LPVOID):Bool{ unsafe{ ImmConfigureIMEW(hkl,hwnd,param1,param2) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmEscapeA(hkl:HKL,himc:HIMC,param1:UINT,param2:LPVOID):LRESULT;
public func wImmEscapeA(hkl:HKL,himc:HIMC,param1:UINT,param2:LPVOID):LRESULT{ unsafe{ ImmEscapeA(hkl,himc,param1,param2) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmEscapeW(hkl:HKL,himc:HIMC,param1:UINT,param2:LPVOID):LRESULT;
public func wImmEscapeW(hkl:HKL,himc:HIMC,param1:UINT,param2:LPVOID):LRESULT{ unsafe{ ImmEscapeW(hkl,himc,param1,param2) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetConversionListA(hkl:HKL,himc:HIMC,lpSrc:LPCSTR,lpDst:LPCANDIDATELIST,dwBufLen:DWORD,uFlag:UINT):DWORD;
public func wImmGetConversionListA(hkl:HKL,himc:HIMC,lpSrc:LPCSTR,lpDst:LPCANDIDATELIST,dwBufLen:DWORD,uFlag:UINT):DWORD{ unsafe{ ImmGetConversionListA(hkl,himc,lpSrc,lpDst,dwBufLen,uFlag) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetConversionListW(hkl:HKL,himc:HIMC,lpSrc:LPCWSTR,lpDst:PCANDIDATELIST,dwBufLen:DWORD,uFlag:UINT):DWORD;
public func wImmGetConversionListW(hkl:HKL,himc:HIMC,lpSrc:LPCWSTR,lpDst:PCANDIDATELIST,dwBufLen:DWORD,uFlag:UINT):DWORD{ unsafe{ ImmGetConversionListW(hkl,himc,lpSrc,lpDst,dwBufLen,uFlag) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmNotifyIME(himc:HIMC,dwAction:DWORD,dwIndex:DWORD,dwValue:DWORD):WINBOOL;
public func wImmNotifyIME(himc:HIMC,dwAction:DWORD,dwIndex:DWORD,dwValue:DWORD):Bool{ unsafe{ ImmNotifyIME(himc,dwAction,dwIndex,dwValue) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetStatusWindowPos(himc:HIMC,lpptPos:LPPOINT):WINBOOL;
public func wImmGetStatusWindowPos(himc:HIMC,lpptPos:LPPOINT):Bool{ unsafe{ ImmGetStatusWindowPos(himc,lpptPos) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetStatusWindowPos(himc:HIMC,lpptPos:LPPOINT):WINBOOL;
public func wImmSetStatusWindowPos(himc:HIMC,lpptPos:LPPOINT):Bool{ unsafe{ ImmSetStatusWindowPos(himc,lpptPos) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCompositionWindow(himc:HIMC,lpCompForm:LPCOMPOSITIONFORM):WINBOOL;
public func wImmGetCompositionWindow(himc:HIMC,lpCompForm:LPCOMPOSITIONFORM):Bool{ unsafe{ ImmGetCompositionWindow(himc,lpCompForm) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCompositionWindow(himc:HIMC,lpCompForm:LPCOMPOSITIONFORM):WINBOOL;
public func wImmSetCompositionWindow(himc:HIMC,lpCompForm:LPCOMPOSITIONFORM):Bool{ unsafe{ ImmSetCompositionWindow(himc,lpCompForm) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetCandidateWindow(himc:HIMC,param:DWORD,lpCandidate:LPCANDIDATEFORM):WINBOOL;
public func wImmGetCandidateWindow(himc:HIMC,param:DWORD,lpCandidate:LPCANDIDATEFORM):Bool{ unsafe{ ImmGetCandidateWindow(himc,param,lpCandidate) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmSetCandidateWindow(himc:HIMC,lpCandidate:LPCANDIDATEFORM):WINBOOL;
public func wImmSetCandidateWindow(himc:HIMC,lpCandidate:LPCANDIDATEFORM):Bool{ unsafe{ ImmSetCandidateWindow(himc,lpCandidate) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmIsUIMessageA(hwnd:HWND,msg:UINT,wParam:WPARAM,lParam:LPARAM):WINBOOL;
public func wImmIsUIMessageA(hwnd:HWND,msg:UINT,wParam:WPARAM,lParam:LPARAM):Bool{ unsafe{ ImmIsUIMessageA(hwnd,msg,wParam,lParam) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmIsUIMessageW(hwnd:HWND,msg:UINT,wParam:WPARAM,lParam:LPARAM):WINBOOL;
public func wImmIsUIMessageW(hwnd:HWND,msg:UINT,wParam:WPARAM,lParam:LPARAM):Bool{ unsafe{ ImmIsUIMessageW(hwnd,msg,wParam,lParam) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetVirtualKey(hwnd:HWND):UINT;
public func wImmGetVirtualKey(hwnd:HWND):UINT{ unsafe{ ImmGetVirtualKey(hwnd) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmRegisterWordA(hkl:HKL,lpszReading:LPCSTR,param:DWORD,lpszRegister:LPCSTR):WINBOOL;
public func wImmRegisterWordA(hkl:HKL,lpszReading:LPCSTR,param:DWORD,lpszRegister:LPCSTR):Bool{ unsafe{ ImmRegisterWordA(hkl,lpszReading,param,lpszRegister) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmRegisterWordW(hkl:HKL,lpszReading:LPCWSTR,param:DWORD,lpszRegister:LPCWSTR):WINBOOL;
public func wImmRegisterWordW(hkl:HKL,lpszReading:LPCWSTR,param:DWORD,lpszRegister:LPCWSTR):Bool{ unsafe{ ImmRegisterWordW(hkl,lpszReading,param,lpszRegister) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmUnregisterWordA(hkl:HKL,lpszReading:LPCSTR,param:DWORD,lpszUnregister:LPCSTR):WINBOOL;
public func wImmUnregisterWordA(hkl:HKL,lpszReading:LPCSTR,param:DWORD,lpszUnregister:LPCSTR):Bool{ unsafe{ ImmUnregisterWordA(hkl,lpszReading,param,lpszUnregister) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmUnregisterWordW(hkl:HKL,lpszReading:LPCWSTR,param:DWORD,lpszUnregister:LPCWSTR):WINBOOL;
public func wImmUnregisterWordW(hkl:HKL,lpszReading:LPCWSTR,param:DWORD,lpszUnregister:LPCWSTR):Bool{ unsafe{ ImmUnregisterWordW(hkl,lpszReading,param,lpszUnregister) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetRegisterWordStyleA(hkl:HKL,nItem:UINT,lpStyleBuf:LPSTYLEBUFA):UINT;
public func wImmGetRegisterWordStyleA(hkl:HKL,nItem:UINT,lpStyleBuf:LPSTYLEBUFA):UINT{ unsafe{ ImmGetRegisterWordStyleA(hkl,nItem,lpStyleBuf) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetRegisterWordStyleW(hkl:HKL,nItem:UINT,lpStyleBuf:LPSTYLEBUFW):UINT;
public func wImmGetRegisterWordStyleW(hkl:HKL,nItem:UINT,lpStyleBuf:LPSTYLEBUFW):UINT{ unsafe{ ImmGetRegisterWordStyleW(hkl,nItem,lpStyleBuf) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmEnumRegisterWordA(hkl:HKL,param:REGISTERWORDENUMPROCA,lpszReading:LPCSTR,para1:DWORD,lpszRegister:LPCSTR,para2:LPVOID):UINT;
public func wImmEnumRegisterWordA(hkl:HKL,param:REGISTERWORDENUMPROCA,lpszReading:LPCSTR,para1:DWORD,lpszRegister:LPCSTR,para2:LPVOID):UINT{ unsafe{ ImmEnumRegisterWordA(hkl,param,lpszReading,para1,lpszRegister,para2) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmEnumRegisterWordW(hkl:HKL,param:REGISTERWORDENUMPROCW,lpszReading:LPCWSTR,para1:DWORD,lpszRegister:LPCWSTR,para2:LPVOID):UINT;
public func wImmEnumRegisterWordW(hkl:HKL,param:REGISTERWORDENUMPROCW,lpszReading:LPCWSTR,para1:DWORD,lpszRegister:LPCWSTR,para2:LPVOID):UINT{ unsafe{ ImmEnumRegisterWordW(hkl,param,lpszReading,para1,lpszRegister,para2) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmDisableIME(param:DWORD):WINBOOL;
public func wImmDisableIME(param:DWORD):Bool{ unsafe{ ImmDisableIME(param) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmEnumInputContext(idThread:DWORD,lpfn:IMCENUMPROC,lParam:LPARAM):WINBOOL;
public func wImmEnumInputContext(idThread:DWORD,lpfn:IMCENUMPROC,lParam:LPARAM):Bool{ unsafe{ ImmEnumInputContext(idThread,lpfn,lParam) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetImeMenuItemsA(himc:HIMC,param:DWORD,param1:DWORD,lpImeParentMenu:LPIMEMENUITEMINFOA,lpImeMenu:LPIMEMENUITEMINFOA,dwSize:DWORD):DWORD;
public func wImmGetImeMenuItemsA(himc:HIMC,param:DWORD,param1:DWORD,lpImeParentMenu:LPIMEMENUITEMINFOA,lpImeMenu:LPIMEMENUITEMINFOA,dwSize:DWORD):DWORD{ unsafe{ ImmGetImeMenuItemsA(himc,param,param1,lpImeParentMenu,lpImeMenu,dwSize) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmGetImeMenuItemsW(himc:HIMC,param:DWORD,param1:DWORD,lpImeParentMenu:LPIMEMENUITEMINFOW,lpImeMenu:LPIMEMENUITEMINFOW,dwSize:DWORD):DWORD;
public func wImmGetImeMenuItemsW(himc:HIMC,param:DWORD,param1:DWORD,lpImeParentMenu:LPIMEMENUITEMINFOW,lpImeMenu:LPIMEMENUITEMINFOW,dwSize:DWORD):DWORD{ unsafe{ ImmGetImeMenuItemsW(himc,param,param1,lpImeParentMenu,lpImeMenu,dwSize) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func ImmDisableTextFrameService(idThread:DWORD):WINBOOL;
public func wImmDisableTextFrameService(idThread:DWORD):Bool{ unsafe{ ImmDisableTextFrameService(idThread) } != 0 }