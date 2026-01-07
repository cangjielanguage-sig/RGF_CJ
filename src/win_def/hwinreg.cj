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

public type PDWORD_PTR = CPointer<DWORD_PTR>
public type PLONG = CPointer<LONG>
public type LPCVOID = CPointer<Unit>
public type PBOOLEAN = CPointer<BOOLEAN>
@C
public struct _FILETIME {
    public _FILETIME(
        let dwLowDateTime!:DWORD = 0,
        let dwHighDateTime!:DWORD = 0
    ){}
    
}
public type FILETIME = _FILETIME
public type PFILETIME = CPointer<_FILETIME>
public type LPFILETIME = CPointer<_FILETIME>

public const RRF_RT_REG_NONE:UInt32 = 0x00000001
public const RRF_RT_REG_SZ:UInt32 = 0x00000002
public const RRF_RT_REG_EXPAND_SZ:UInt32 = 0x00000004
public const RRF_RT_REG_BINARY:UInt32 = 0x00000008
public const RRF_RT_REG_DWORD:UInt32 = 0x00000010
public const RRF_RT_REG_MULTI_SZ:UInt32 = 0x00000020
public const RRF_RT_REG_QWORD:UInt32 = 0x00000040

public const RRF_RT_DWORD:UInt32 = (RRF_RT_REG_BINARY | RRF_RT_REG_DWORD)
public const RRF_RT_QWORD:UInt32 = (RRF_RT_REG_BINARY | RRF_RT_REG_QWORD)
public const RRF_RT_ANY:UInt32 = 0x0000ffff

// 此成员要求 NTDDI_VERSION >= 0x0A00
public const RRF_SUBKEY_WOW6464KEY:UInt32 = 0x00010000
public const RRF_SUBKEY_WOW6432KEY:UInt32 = 0x00020000
public const RRF_WOW64_MASK:UInt32 = 0x00030000
//

public const RRF_NOEXPAND:UInt32 = 0x10000000
public const RRF_ZEROONFAILURE:UInt32 = 0x20000000
public const REG_PROCESS_APPKEY:UInt32 = 0x00000001

public type ACCESS_MASK = DWORD
public type REGSAM = ACCESS_MASK
public type LSTATUS = LONG

public let HKEY_CLASSES_ROOT:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000000u32))
public let HKEY_CURRENT_USER:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000001u32))
public let HKEY_LOCAL_MACHINE:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000002u32))
public let HKEY_USERS:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000003u32))
public let HKEY_PERFORMANCE_DATA:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000004u32))
public let HKEY_PERFORMANCE_TEXT:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000050u32))
public let HKEY_PERFORMANCE_NLSTEXT:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000060u32))
// 此成员要求 NTDDI_VERSION >= 0x0400
public let HKEY_CURRENT_CONFIG:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000005u32))
public let HKEY_DYN_DATA:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000006u32))
public let HKEY_CURRENT_USER_LOCAL_SETTINGS:HKEY = CPointer<UNUSED>(uNumToPtr(0x80000007u32))
//

@C
public struct val_context {
    public val_context(
        let valuelen!:INT = 0,
        let value_context!:LPVOID = LPVOID(),
        let val_buff_ptr!:LPVOID = LPVOID()
    ){}
};

public type PVALCONTEXT = CPointer<val_context>

@C
public struct pvalueA {
    public pvalueA(
        let pv_valuename!:LPSTR = LPSTR(),
        let pv_valuelen!:INT = 0,
        let pv_value_context!:LPVOID = LPVOID(),
        let pv_type!:DWORD = 0
    ){}
}
public type PVALUEA = pvalueA
public type PPVALUEA= CPointer<PVALUEA>

@C
public struct pvalueW {
    public pvalueW(
        let pv_valuename!:LPWSTR = LPWSTR(),
        let pv_valuelen!:INT = 0,
        let pv_value_context!:LPVOID = LPVOID(),
        let pv_type!:DWORD = 0
    ){}
}
public type PVALUEW = pvalueW
public type PPVALUEW= CPointer<PVALUEW>

public type QUERYHANDLER = CFunc<(LPVOID,PVALCONTEXT,DWORD,LPVOID,DWORD,DWORD) -> DWORD>
//DWORD __cdecl QUERYHANDLER(LPVOID keycontext , PVALCONTEXT val_list , DWORD num_vals , LPVOID outputbuffer , DWORD *total_outlen , DWORD input_blen );

public type PQUERYHANDLER = CPointer<QUERYHANDLER>

@C
public struct provider_info {
    public provider_info(
        let pi_R0_1val!:PQUERYHANDLER = PQUERYHANDLER(),
        let pi_R0_allvals!:PQUERYHANDLER = PQUERYHANDLER(),
        let pi_R3_1val!:PQUERYHANDLER = PQUERYHANDLER(),
        let pi_R3_allvals!:PQUERYHANDLER = PQUERYHANDLER(),
        let pi_flags!:DWORD = 0,
        let pi_key_context!:LPVOID = LPVOID()
    ){}
};
public type REG_PROVIDER = provider_info
public type PPROVIDER = CPointer<provider_info>

@C
public struct value_entA {
    public value_entA(
        let ve_valuename!:LPSTR = LPSTR(),
        let ve_valuelen!:DWORD = 0,
        let ve_valueptr!:DWORD_PTR = 0,
        let ve_type!:DWORD = 0
    ){}
}
public type VALENTA = value_entA
public type PVALENTA= CPointer< VALENTA>

@C
public struct value_entW {
    public value_entW(
        let ve_valuename!:LPWSTR = LPWSTR(),
        let ve_valuelen!:DWORD = 0,
        let ve_valueptr!:DWORD_PTR = 0,
        let ve_type!:DWORD = 0
    ){}
}
public type  VALENTW = value_entW
public type PVALENTW= CPointer< VALENTW>

public let REG_MUI_STRING_TRUNCATE:UInt32 = 0x00000001

// 此成员要求 NTDDI_VERSION >= 0x0400
public let REG_SECURE_CONNECTION:UInt32 = 1
//


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCloseKey(hKey:HKEY):LONG;
public func wRegCloseKey(hKey:HKEY):LONG{ unsafe{ RegCloseKey(hKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOverridePredefKey(hKey:HKEY,hNewHKey:HKEY):LONG;
public func wRegOverridePredefKey(hKey:HKEY,hNewHKey:HKEY):LONG{ unsafe{ RegOverridePredefKey(hKey,hNewHKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenUserClassesRoot(hToken:HANDLE,dwOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG;
public func wRegOpenUserClassesRoot(hToken:HANDLE,dwOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG{ unsafe{ RegOpenUserClassesRoot(hToken,dwOptions,samDesired,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenCurrentUser(samDesired:REGSAM,phkResult:PHKEY):LONG;
public func wRegOpenCurrentUser(samDesired:REGSAM,phkResult:PHKEY):LONG{ unsafe{ RegOpenCurrentUser(samDesired,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDisablePredefinedCache():LONG;
public func wRegDisablePredefinedCache():LONG{ unsafe{ RegDisablePredefinedCache() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDisablePredefinedCacheEx():LONG;
public func wRegDisablePredefinedCacheEx():LONG{ unsafe{ RegDisablePredefinedCacheEx() } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegConnectRegistryA(lpMachineName:LPCSTR,hKey:HKEY,phkResult:PHKEY):LONG;
public func wRegConnectRegistryA(lpMachineName:LPCSTR,hKey:HKEY,phkResult:PHKEY):LONG{ unsafe{ RegConnectRegistryA(lpMachineName,hKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegConnectRegistryW(lpMachineName:LPCWSTR,hKey:HKEY,phkResult:PHKEY):LONG;
public func wRegConnectRegistryW(lpMachineName:LPCWSTR,hKey:HKEY,phkResult:PHKEY):LONG{ unsafe{ RegConnectRegistryW(lpMachineName,hKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegConnectRegistryExA(lpMachineName:LPCSTR,hKey:HKEY,Flags:ULONG,phkResult:PHKEY):LONG;
public func wRegConnectRegistryExA(lpMachineName:LPCSTR,hKey:HKEY,Flags:ULONG,phkResult:PHKEY):LONG{ unsafe{ RegConnectRegistryExA(lpMachineName,hKey,Flags,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegConnectRegistryExW(lpMachineName:LPCWSTR,hKey:HKEY,Flags:ULONG,phkResult:PHKEY):LONG;
public func wRegConnectRegistryExW(lpMachineName:LPCWSTR,hKey:HKEY,Flags:ULONG,phkResult:PHKEY):LONG{ unsafe{ RegConnectRegistryExW(lpMachineName,hKey,Flags,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyA(hKey:HKEY,lpSubKey:LPCSTR,phkResult:PHKEY):LONG;
public func wRegCreateKeyA(hKey:HKEY,lpSubKey:LPCSTR,phkResult:PHKEY):LONG{ unsafe{ RegCreateKeyA(hKey,lpSubKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyW(hKey:HKEY,lpSubKey:LPCWSTR,phkResult:PHKEY):LONG;
public func wRegCreateKeyW(hKey:HKEY,lpSubKey:LPCWSTR,phkResult:PHKEY):LONG{ unsafe{ RegCreateKeyW(hKey,lpSubKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyExA(hKey:HKEY,lpSubKey:LPCSTR,Reserved:DWORD,lpClass:LPSTR,dwOptions:DWORD,samDesired:REGSAM,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,phkResult:PHKEY,lpdwDisposition:LPDWORD):LONG;
public func wRegCreateKeyExA(hKey:HKEY,lpSubKey:LPCSTR,Reserved:DWORD,lpClass:LPSTR,dwOptions:DWORD,samDesired:REGSAM,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,phkResult:PHKEY,lpdwDisposition:LPDWORD):LONG{ unsafe{ RegCreateKeyExA(hKey,lpSubKey,Reserved,lpClass,dwOptions,samDesired,lpSecurityAttributes,phkResult,lpdwDisposition) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,Reserved:DWORD,lpClass:LPWSTR,dwOptions:DWORD,samDesired:REGSAM,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,phkResult:PHKEY,lpdwDisposition:LPDWORD):LONG;
public func wRegCreateKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,Reserved:DWORD,lpClass:LPWSTR,dwOptions:DWORD,samDesired:REGSAM,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,phkResult:PHKEY,lpdwDisposition:LPDWORD):LONG{ unsafe{ RegCreateKeyExW(hKey,lpSubKey,Reserved,lpClass,dwOptions,samDesired,lpSecurityAttributes,phkResult,lpdwDisposition) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyA(hKey:HKEY,lpSubKey:LPCSTR):LONG;
public func wRegDeleteKeyA(hKey:HKEY,lpSubKey:LPCSTR):LONG{ unsafe{ RegDeleteKeyA(hKey,lpSubKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyW(hKey:HKEY,lpSubKey:LPCWSTR):LONG;
public func wRegDeleteKeyW(hKey:HKEY,lpSubKey:LPCWSTR):LONG{ unsafe{ RegDeleteKeyW(hKey,lpSubKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyExA(hKey:HKEY,lpSubKey:LPCSTR,samDesired:REGSAM,Reserved:DWORD):LONG;
public func wRegDeleteKeyExA(hKey:HKEY,lpSubKey:LPCSTR,samDesired:REGSAM,Reserved:DWORD):LONG{ unsafe{ RegDeleteKeyExA(hKey,lpSubKey,samDesired,Reserved) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,samDesired:REGSAM,Reserved:DWORD):LONG;
public func wRegDeleteKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,samDesired:REGSAM,Reserved:DWORD):LONG{ unsafe{ RegDeleteKeyExW(hKey,lpSubKey,samDesired,Reserved) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDisableReflectionKey(hBase:HKEY):LONG;
public func wRegDisableReflectionKey(hBase:HKEY):LONG{ unsafe{ RegDisableReflectionKey(hBase) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnableReflectionKey(hBase:HKEY):LONG;
public func wRegEnableReflectionKey(hBase:HKEY):LONG{ unsafe{ RegEnableReflectionKey(hBase) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryReflectionKey(hBase:HKEY, bIsReflectionDisabled:CPointer<WINBOOL>):LONG;
public func wRegQueryReflectionKey(hBase:HKEY, bIsReflectionDisabled:Box<Bool>):LONG{ unsafe{ 
    var tmp:WINBOOL = if(bIsReflectionDisabled.value){1}else{0}
    let retv = RegQueryReflectionKey(hBase, inout tmp) 
    bIsReflectionDisabled.value = tmp != 0
    return retv
} }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteValueA(hKey:HKEY,lpValueName:LPCSTR):LONG;
public func wRegDeleteValueA(hKey:HKEY,lpValueName:LPCSTR):LONG{ unsafe{ RegDeleteValueA(hKey,lpValueName) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteValueW(hKey:HKEY,lpValueName:LPCWSTR):LONG;
public func wRegDeleteValueW(hKey:HKEY,lpValueName:LPCWSTR):LONG{ unsafe{ RegDeleteValueW(hKey,lpValueName) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumKeyA(hKey:HKEY,dwIndex:DWORD,lpName:LPSTR,cchName:DWORD):LONG;
public func wRegEnumKeyA(hKey:HKEY,dwIndex:DWORD,lpName:LPSTR,cchName:DWORD):LONG{ unsafe{ RegEnumKeyA(hKey,dwIndex,lpName,cchName) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumKeyW(hKey:HKEY,dwIndex:DWORD,lpName:LPWSTR,cchName:DWORD):LONG;
public func wRegEnumKeyW(hKey:HKEY,dwIndex:DWORD,lpName:LPWSTR,cchName:DWORD):LONG{ unsafe{ RegEnumKeyW(hKey,dwIndex,lpName,cchName) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumKeyExA(hKey:HKEY,dwIndex:DWORD,lpName:LPSTR,lpcchName:LPDWORD,lpReserved:LPDWORD,lpClass:LPSTR,lpcchClass:LPDWORD,lpftLastWriteTime:PFILETIME):LONG;
public func wRegEnumKeyExA(hKey:HKEY,dwIndex:DWORD,lpName:LPSTR,lpcchName:LPDWORD,lpReserved:LPDWORD,lpClass:LPSTR,lpcchClass:LPDWORD,lpftLastWriteTime:PFILETIME):LONG{ unsafe{ RegEnumKeyExA(hKey,dwIndex,lpName,lpcchName,lpReserved,lpClass,lpcchClass,lpftLastWriteTime) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumKeyExW(hKey:HKEY,dwIndex:DWORD,lpName:LPWSTR,lpcchName:LPDWORD,lpReserved:LPDWORD,lpClass:LPWSTR,lpcchClass:LPDWORD,lpftLastWriteTime:PFILETIME):LONG;
public func wRegEnumKeyExW(hKey:HKEY,dwIndex:DWORD,lpName:LPWSTR,lpcchName:LPDWORD,lpReserved:LPDWORD,lpClass:LPWSTR,lpcchClass:LPDWORD,lpftLastWriteTime:PFILETIME):LONG{ unsafe{ RegEnumKeyExW(hKey,dwIndex,lpName,lpcchName,lpReserved,lpClass,lpcchClass,lpftLastWriteTime) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumValueA(hKey:HKEY,dwIndex:DWORD,lpValueName:LPSTR,lpcchValueName:LPDWORD,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG;
public func wRegEnumValueA(hKey:HKEY,dwIndex:DWORD,lpValueName:LPSTR,lpcchValueName:LPDWORD,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG{ unsafe{ RegEnumValueA(hKey,dwIndex,lpValueName,lpcchValueName,lpReserved,lpType,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegEnumValueW(hKey:HKEY,dwIndex:DWORD,lpValueName:LPWSTR,lpcchValueName:LPDWORD,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG;
public func wRegEnumValueW(hKey:HKEY,dwIndex:DWORD,lpValueName:LPWSTR,lpcchValueName:LPDWORD,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG{ unsafe{ RegEnumValueW(hKey,dwIndex,lpValueName,lpcchValueName,lpReserved,lpType,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegFlushKey(hKey:HKEY):LONG;
public func wRegFlushKey(hKey:HKEY):LONG{ unsafe{ RegFlushKey(hKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegGetKeySecurity(hKey:HKEY,SecurityInformation:SECURITY_INFORMATION,pSecurityDescriptor:PSECURITY_DESCRIPTOR,lpcbSecurityDescriptor:LPDWORD):LONG;
public func wRegGetKeySecurity(hKey:HKEY,SecurityInformation:SECURITY_INFORMATION,pSecurityDescriptor:PSECURITY_DESCRIPTOR,lpcbSecurityDescriptor:LPDWORD):LONG{ unsafe{ RegGetKeySecurity(hKey,SecurityInformation,pSecurityDescriptor,lpcbSecurityDescriptor) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadKeyA(hKey:HKEY,lpSubKey:LPCSTR,lpFile:LPCSTR):LONG;
public func wRegLoadKeyA(hKey:HKEY,lpSubKey:LPCSTR,lpFile:LPCSTR):LONG{ unsafe{ RegLoadKeyA(hKey,lpSubKey,lpFile) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadKeyW(hKey:HKEY,lpSubKey:LPCWSTR,lpFile:LPCWSTR):LONG;
public func wRegLoadKeyW(hKey:HKEY,lpSubKey:LPCWSTR,lpFile:LPCWSTR):LONG{ unsafe{ RegLoadKeyW(hKey,lpSubKey,lpFile) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegNotifyChangeKeyValue(hKey:HKEY,bWatchSubtree:WINBOOL,dwNotifyFilter:DWORD,hEvent:HANDLE,fAsynchronous:WINBOOL):LONG;
public func wRegNotifyChangeKeyValue(hKey:HKEY,bWatchSubtree:Bool,dwNotifyFilter:DWORD,hEvent:HANDLE,fAsynchronous:Bool):LONG{ unsafe{ RegNotifyChangeKeyValue(hKey,if(bWatchSubtree){1}else{0},dwNotifyFilter,hEvent,if(fAsynchronous){1}else{0}) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyA(hKey:HKEY,lpSubKey:LPCSTR,phkResult:PHKEY):LONG;
public func wRegOpenKeyA(hKey:HKEY,lpSubKey:LPCSTR,phkResult:PHKEY):LONG{ unsafe{ RegOpenKeyA(hKey,lpSubKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyW(hKey:HKEY,lpSubKey:LPCWSTR,phkResult:PHKEY):LONG;
public func wRegOpenKeyW(hKey:HKEY,lpSubKey:LPCWSTR,phkResult:PHKEY):LONG{ unsafe{ RegOpenKeyW(hKey,lpSubKey,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyExA(hKey:HKEY,lpSubKey:LPCSTR,ulOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG;
public func wRegOpenKeyExA(hKey:HKEY,lpSubKey:LPCSTR,ulOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG{ unsafe{ RegOpenKeyExA(hKey,lpSubKey,ulOptions,samDesired,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,ulOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG;
public func wRegOpenKeyExW(hKey:HKEY,lpSubKey:LPCWSTR,ulOptions:DWORD,samDesired:REGSAM,phkResult:PHKEY):LONG{ unsafe{ RegOpenKeyExW(hKey,lpSubKey,ulOptions,samDesired,phkResult) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryInfoKeyA(hKey:HKEY,lpClass:LPSTR,lpcchClass:LPDWORD,lpReserved:LPDWORD,lpcSubKeys:LPDWORD,lpcbMaxSubKeyLen:LPDWORD,lpcbMaxClassLen:LPDWORD,lpcValues:LPDWORD,lpcbMaxValueNameLen:LPDWORD,lpcbMaxValueLen:LPDWORD,lpcbSecurityDescriptor:LPDWORD,lpftLastWriteTime:PFILETIME):LONG;
public func wRegQueryInfoKeyA(hKey:HKEY,lpClass:LPSTR,lpcchClass:LPDWORD,lpReserved:LPDWORD,lpcSubKeys:LPDWORD,lpcbMaxSubKeyLen:LPDWORD,lpcbMaxClassLen:LPDWORD,lpcValues:LPDWORD,lpcbMaxValueNameLen:LPDWORD,lpcbMaxValueLen:LPDWORD,lpcbSecurityDescriptor:LPDWORD,lpftLastWriteTime:PFILETIME):LONG{ unsafe{ RegQueryInfoKeyA(hKey,lpClass,lpcchClass,lpReserved,lpcSubKeys,lpcbMaxSubKeyLen,lpcbMaxClassLen,lpcValues,lpcbMaxValueNameLen,lpcbMaxValueLen,lpcbSecurityDescriptor,lpftLastWriteTime) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryInfoKeyW(hKey:HKEY,lpClass:LPWSTR,lpcchClass:LPDWORD,lpReserved:LPDWORD,lpcSubKeys:LPDWORD,lpcbMaxSubKeyLen:LPDWORD,lpcbMaxClassLen:LPDWORD,lpcValues:LPDWORD,lpcbMaxValueNameLen:LPDWORD,lpcbMaxValueLen:LPDWORD,lpcbSecurityDescriptor:LPDWORD,lpftLastWriteTime:PFILETIME):LONG;
public func wRegQueryInfoKeyW(hKey:HKEY,lpClass:LPWSTR,lpcchClass:LPDWORD,lpReserved:LPDWORD,lpcSubKeys:LPDWORD,lpcbMaxSubKeyLen:LPDWORD,lpcbMaxClassLen:LPDWORD,lpcValues:LPDWORD,lpcbMaxValueNameLen:LPDWORD,lpcbMaxValueLen:LPDWORD,lpcbSecurityDescriptor:LPDWORD,lpftLastWriteTime:PFILETIME):LONG{ unsafe{ RegQueryInfoKeyW(hKey,lpClass,lpcchClass,lpReserved,lpcSubKeys,lpcbMaxSubKeyLen,lpcbMaxClassLen,lpcValues,lpcbMaxValueNameLen,lpcbMaxValueLen,lpcbSecurityDescriptor,lpftLastWriteTime) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryValueA(hKey:HKEY,lpSubKey:LPCSTR,lpData:LPSTR,lpcbData:PLONG):LONG;
public func wRegQueryValueA(hKey:HKEY,lpSubKey:LPCSTR,lpData:LPSTR,lpcbData:PLONG):LONG{ unsafe{ RegQueryValueA(hKey,lpSubKey,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryValueW(hKey:HKEY,lpSubKey:LPCWSTR,lpData:LPWSTR,lpcbData:PLONG):LONG;
public func wRegQueryValueW(hKey:HKEY,lpSubKey:LPCWSTR,lpData:LPWSTR,lpcbData:PLONG):LONG{ unsafe{ RegQueryValueW(hKey,lpSubKey,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryMultipleValuesA(hKey:HKEY,val_list:PVALENTA,num_vals:DWORD,lpValueBuf:LPSTR,ldwTotsize:LPDWORD):LONG;
public func wRegQueryMultipleValuesA(hKey:HKEY,val_list:PVALENTA,num_vals:DWORD,lpValueBuf:LPSTR,ldwTotsize:LPDWORD):LONG{ unsafe{ RegQueryMultipleValuesA(hKey,val_list,num_vals,lpValueBuf,ldwTotsize) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryMultipleValuesW(hKey:HKEY,val_list:PVALENTW,num_vals:DWORD,lpValueBuf:LPWSTR,ldwTotsize:LPDWORD):LONG;
public func wRegQueryMultipleValuesW(hKey:HKEY,val_list:PVALENTW,num_vals:DWORD,lpValueBuf:LPWSTR,ldwTotsize:LPDWORD):LONG{ unsafe{ RegQueryMultipleValuesW(hKey,val_list,num_vals,lpValueBuf,ldwTotsize) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryValueExA(hKey:HKEY,lpValueName:LPCSTR,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG;
public func wRegQueryValueExA(hKey:HKEY,lpValueName:LPCSTR,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG{ unsafe{ RegQueryValueExA(hKey,lpValueName,lpReserved,lpType,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegQueryValueExW(hKey:HKEY,lpValueName:LPCWSTR,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG;
public func wRegQueryValueExW(hKey:HKEY,lpValueName:LPCWSTR,lpReserved:LPDWORD,lpType:LPDWORD,lpData:LPBYTE,lpcbData:LPDWORD):LONG{ unsafe{ RegQueryValueExW(hKey,lpValueName,lpReserved,lpType,lpData,lpcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegReplaceKeyA(hKey:HKEY,lpSubKey:LPCSTR,lpNewFile:LPCSTR,lpOldFile:LPCSTR):LONG;
public func wRegReplaceKeyA(hKey:HKEY,lpSubKey:LPCSTR,lpNewFile:LPCSTR,lpOldFile:LPCSTR):LONG{ unsafe{ RegReplaceKeyA(hKey,lpSubKey,lpNewFile,lpOldFile) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegReplaceKeyW(hKey:HKEY,lpSubKey:LPCWSTR,lpNewFile:LPCWSTR,lpOldFile:LPCWSTR):LONG;
public func wRegReplaceKeyW(hKey:HKEY,lpSubKey:LPCWSTR,lpNewFile:LPCWSTR,lpOldFile:LPCWSTR):LONG{ unsafe{ RegReplaceKeyW(hKey,lpSubKey,lpNewFile,lpOldFile) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegRestoreKeyA(hKey:HKEY,lpFile:LPCSTR,dwFlags:DWORD):LONG;
public func wRegRestoreKeyA(hKey:HKEY,lpFile:LPCSTR,dwFlags:DWORD):LONG{ unsafe{ RegRestoreKeyA(hKey,lpFile,dwFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegRestoreKeyW(hKey:HKEY,lpFile:LPCWSTR,dwFlags:DWORD):LONG;
public func wRegRestoreKeyW(hKey:HKEY,lpFile:LPCWSTR,dwFlags:DWORD):LONG{ unsafe{ RegRestoreKeyW(hKey,lpFile,dwFlags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSaveKeyA(hKey:HKEY,lpFile:LPCSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES):LONG;
public func wRegSaveKeyA(hKey:HKEY,lpFile:LPCSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES):LONG{ unsafe{ RegSaveKeyA(hKey,lpFile,lpSecurityAttributes) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSaveKeyW(hKey:HKEY,lpFile:LPCWSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES):LONG;
public func wRegSaveKeyW(hKey:HKEY,lpFile:LPCWSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES):LONG{ unsafe{ RegSaveKeyW(hKey,lpFile,lpSecurityAttributes) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetKeySecurity(hKey:HKEY,SecurityInformation:SECURITY_INFORMATION,pSecurityDescriptor:PSECURITY_DESCRIPTOR):LONG;
public func wRegSetKeySecurity(hKey:HKEY,SecurityInformation:SECURITY_INFORMATION,pSecurityDescriptor:PSECURITY_DESCRIPTOR):LONG{ unsafe{ RegSetKeySecurity(hKey,SecurityInformation,pSecurityDescriptor) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetValueA(hKey:HKEY,lpSubKey:LPCSTR,dwType:DWORD,lpData:LPCSTR,cbData:DWORD):LONG;
public func wRegSetValueA(hKey:HKEY,lpSubKey:LPCSTR,dwType:DWORD,lpData:LPCSTR,cbData:DWORD):LONG{ unsafe{ RegSetValueA(hKey,lpSubKey,dwType,lpData,cbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetValueW(hKey:HKEY,lpSubKey:LPCWSTR,dwType:DWORD,lpData:LPCWSTR,cbData:DWORD):LONG;
public func wRegSetValueW(hKey:HKEY,lpSubKey:LPCWSTR,dwType:DWORD,lpData:LPCWSTR,cbData:DWORD):LONG{ unsafe{ RegSetValueW(hKey,lpSubKey,dwType,lpData,cbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetValueExA(hKey:HKEY,lpValueName:LPCSTR,Reserved:DWORD,dwType:DWORD,lpData:CPointer<BYTE>,cbData:DWORD):LONG;
public func wRegSetValueExA(hKey:HKEY,lpValueName:LPCSTR,Reserved:DWORD,dwType:DWORD,lpData:CPointer<BYTE>,cbData:DWORD):LONG{ unsafe{ RegSetValueExA(hKey,lpValueName,Reserved,dwType,lpData,cbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetValueExW(hKey:HKEY,lpValueName:LPCWSTR,Reserved:DWORD,dwType:DWORD,lpData:CPointer<BYTE>,cbData:DWORD):LONG;
public func wRegSetValueExW(hKey:HKEY,lpValueName:LPCWSTR,Reserved:DWORD,dwType:DWORD,lpData:CPointer<BYTE>,cbData:DWORD):LONG{ unsafe{ RegSetValueExW(hKey,lpValueName,Reserved,dwType,lpData,cbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegUnLoadKeyA(hKey:HKEY,lpSubKey:LPCSTR):LONG;
public func wRegUnLoadKeyA(hKey:HKEY,lpSubKey:LPCSTR):LONG{ unsafe{ RegUnLoadKeyA(hKey,lpSubKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegUnLoadKeyW(hKey:HKEY,lpSubKey:LPCWSTR):LONG;
public func wRegUnLoadKeyW(hKey:HKEY,lpSubKey:LPCWSTR):LONG{ unsafe{ RegUnLoadKeyW(hKey,lpSubKey) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegGetValueA(hkey:HKEY,lpSubKey:LPCSTR,lpValue:LPCSTR,dwFlags:DWORD,pdwType:LPDWORD,pvData:PVOID,pcbData:LPDWORD):LONG;
public func wRegGetValueA(hkey:HKEY,lpSubKey:LPCSTR,lpValue:LPCSTR,dwFlags:DWORD,pdwType:LPDWORD,pvData:PVOID,pcbData:LPDWORD):LONG{ unsafe{ RegGetValueA(hkey,lpSubKey,lpValue,dwFlags,pdwType,pvData,pcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegGetValueW(hkey:HKEY,lpSubKey:LPCWSTR,lpValue:LPCWSTR,dwFlags:DWORD,pdwType:LPDWORD,pvData:PVOID,pcbData:LPDWORD):LONG;
public func wRegGetValueW(hkey:HKEY,lpSubKey:LPCWSTR,lpValue:LPCWSTR,dwFlags:DWORD,pdwType:LPDWORD,pvData:PVOID,pcbData:LPDWORD):LONG{ unsafe{ RegGetValueW(hkey,lpSubKey,lpValue,dwFlags,pdwType,pvData,pcbData) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateSystemShutdownA(lpMachineName:LPSTR,lpMessage:LPSTR,dwTimeout:DWORD,bForceAppsClosed:WINBOOL,bRebootAfterShutdown:WINBOOL):WINBOOL;
public func wInitiateSystemShutdownA(lpMachineName:LPSTR,lpMessage:LPSTR,dwTimeout:DWORD,bForceAppsClosed:Bool,bRebootAfterShutdown:Bool):Bool{ unsafe{ InitiateSystemShutdownA(lpMachineName,lpMessage,dwTimeout,if(bForceAppsClosed){1}else{0},if(bRebootAfterShutdown){1}else{0}) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateSystemShutdownW(lpMachineName:LPWSTR,lpMessage:LPWSTR,dwTimeout:DWORD,bForceAppsClosed:WINBOOL,bRebootAfterShutdown:WINBOOL):WINBOOL;
public func wInitiateSystemShutdownW(lpMachineName:LPWSTR,lpMessage:LPWSTR,dwTimeout:DWORD,bForceAppsClosed:Bool,bRebootAfterShutdown:Bool):Bool{ unsafe{ InitiateSystemShutdownW(lpMachineName,lpMessage,dwTimeout,if(bForceAppsClosed){1}else{0},if(bRebootAfterShutdown){1}else{0}) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func AbortSystemShutdownA(lpMachineName:LPSTR):WINBOOL;
public func wAbortSystemShutdownA(lpMachineName:LPSTR):Bool{ unsafe{ AbortSystemShutdownA(lpMachineName) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func AbortSystemShutdownW(lpMachineName:LPWSTR):WINBOOL;
public func wAbortSystemShutdownW(lpMachineName:LPWSTR):Bool{ unsafe{ AbortSystemShutdownW(lpMachineName) } != 0 }

// #include <reason.h>
public const SHTDN_REASON_FLAG_COMMENT_REQUIRED:UInt32 = 0x01000000
public const SHTDN_REASON_FLAG_DIRTY_PROBLEM_ID_REQUIRED:UInt32 = 0x02000000
public const SHTDN_REASON_FLAG_CLEAN_UI:UInt32 = 0x04000000
public const SHTDN_REASON_FLAG_DIRTY_UI:UInt32 = 0x08000000
public const SHTDN_REASON_FLAG_USER_DEFINED:UInt32 = 0x40000000
public const SHTDN_REASON_FLAG_PLANNED:UInt32 = 0x80000000
public const SHTDN_REASON_MAJOR_OTHER:UInt32 = 0x00000000
public const SHTDN_REASON_MAJOR_NONE:UInt32 = 0x00000000
public const SHTDN_REASON_MAJOR_HARDWARE:UInt32 = 0x00010000
public const SHTDN_REASON_MAJOR_OPERATINGSYSTEM:UInt32 = 0x00020000
public const SHTDN_REASON_MAJOR_SOFTWARE:UInt32 = 0x00030000
public const SHTDN_REASON_MAJOR_APPLICATION:UInt32 = 0x00040000
public const SHTDN_REASON_MAJOR_SYSTEM:UInt32 = 0x00050000
public const SHTDN_REASON_MAJOR_POWER:UInt32 = 0x00060000
public const SHTDN_REASON_MAJOR_LEGACY_API:UInt32 = 0x00070000
public const SHTDN_REASON_MINOR_OTHER:UInt32 = 0x00000000
public const SHTDN_REASON_MINOR_NONE:UInt32 = 0x000000ff
public const SHTDN_REASON_MINOR_MAINTENANCE:UInt32 = 0x00000001
public const SHTDN_REASON_MINOR_INSTALLATION:UInt32 = 0x00000002
public const SHTDN_REASON_MINOR_UPGRADE:UInt32 = 0x00000003
public const SHTDN_REASON_MINOR_RECONFIG:UInt32 = 0x00000004
public const SHTDN_REASON_MINOR_HUNG:UInt32 = 0x00000005
public const SHTDN_REASON_MINOR_UNSTABLE:UInt32 = 0x00000006
public const SHTDN_REASON_MINOR_DISK:UInt32 = 0x00000007
public const SHTDN_REASON_MINOR_PROCESSOR:UInt32 = 0x00000008
public const SHTDN_REASON_MINOR_NETWORKCARD:UInt32 = 0x00000009
public const SHTDN_REASON_MINOR_POWER_SUPPLY:UInt32 = 0x0000000a
public const SHTDN_REASON_MINOR_CORDUNPLUGGED:UInt32 = 0x0000000b
public const SHTDN_REASON_MINOR_ENVIRONMENT:UInt32 = 0x0000000c
public const SHTDN_REASON_MINOR_HARDWARE_DRIVER:UInt32 = 0x0000000d
public const SHTDN_REASON_MINOR_OTHERDRIVER:UInt32 = 0x0000000e
public const SHTDN_REASON_MINOR_BLUESCREEN:UInt32 = 0x0000000F
public const SHTDN_REASON_MINOR_SERVICEPACK:UInt32 = 0x00000010
public const SHTDN_REASON_MINOR_HOTFIX:UInt32 = 0x00000011
public const SHTDN_REASON_MINOR_SECURITYFIX:UInt32 = 0x00000012
public const SHTDN_REASON_MINOR_SECURITY:UInt32 = 0x00000013
public const SHTDN_REASON_MINOR_NETWORK_CONNECTIVITY:UInt32 = 0x00000014
public const SHTDN_REASON_MINOR_WMI:UInt32 = 0x00000015
public const SHTDN_REASON_MINOR_SERVICEPACK_UNINSTALL:UInt32 = 0x00000016
public const SHTDN_REASON_MINOR_HOTFIX_UNINSTALL:UInt32 = 0x00000017
public const SHTDN_REASON_MINOR_SECURITYFIX_UNINSTALL:UInt32 = 0x00000018
public const SHTDN_REASON_MINOR_MMC:UInt32 = 0x00000019
public const SHTDN_REASON_MINOR_SYSTEMRESTORE:UInt32 = 0x0000001a
public const SHTDN_REASON_MINOR_TERMSRV:UInt32 = 0x00000020
public const SHTDN_REASON_MINOR_DC_PROMOTION:UInt32 = 0x00000021
public const SHTDN_REASON_MINOR_DC_DEMOTION:UInt32 = 0x00000022
public const SHTDN_REASON_UNKNOWN:UInt32 = SHTDN_REASON_MINOR_NONE
public const SHTDN_REASON_LEGACY_API:UInt32 = (SHTDN_REASON_MAJOR_LEGACY_API | SHTDN_REASON_FLAG_PLANNED)
public const SHTDN_REASON_VALID_BIT_MASK:UInt32 = 0xc0ffffff

public const PCLEANUI:UInt32 = (SHTDN_REASON_FLAG_PLANNED | SHTDN_REASON_FLAG_CLEAN_UI)
public const UCLEANUI:UInt32 = (SHTDN_REASON_FLAG_CLEAN_UI)
public const PDIRTYUI:UInt32 = (SHTDN_REASON_FLAG_PLANNED | SHTDN_REASON_FLAG_DIRTY_UI)
public const UDIRTYUI:UInt32 = (SHTDN_REASON_FLAG_DIRTY_UI)

public const MAX_REASON_NAME_LEN:UInt32 = 64
public const MAX_REASON_DESC_LEN:UInt32 = 256
public const MAX_REASON_BUGID_LEN:UInt32 = 32
public const MAX_REASON_COMMENT_LEN:UInt32 = 512
public const SHUTDOWN_TYPE_LEN:UInt32 = 32

public const POLICY_SHOWREASONUI_NEVER:UInt32 = 0
public const POLICY_SHOWREASONUI_ALWAYS:UInt32 = 1
public const POLICY_SHOWREASONUI_WORKSTATIONONLY:UInt32 = 2
public const POLICY_SHOWREASONUI_SERVERONLY:UInt32 = 3

public const SNAPSHOT_POLICY_NEVER:UInt32 = 0
public const SNAPSHOT_POLICY_ALWAYS:UInt32 = 1
public const SNAPSHOT_POLICY_UNPLANNED:UInt32 = 2

public const MAX_NUM_REASONS:UInt32 = 256
//

public const REASON_SWINSTALL:UInt32 = SHTDN_REASON_MAJOR_SOFTWARE|SHTDN_REASON_MINOR_INSTALLATION
public const REASON_HWINSTALL:UInt32 = SHTDN_REASON_MAJOR_HARDWARE|SHTDN_REASON_MINOR_INSTALLATION
public const REASON_SERVICEHANG:UInt32 = SHTDN_REASON_MAJOR_SOFTWARE|SHTDN_REASON_MINOR_HUNG
public const REASON_UNSTABLE:UInt32 = SHTDN_REASON_MAJOR_SYSTEM|SHTDN_REASON_MINOR_UNSTABLE
public const REASON_SWHWRECONF:UInt32 = SHTDN_REASON_MAJOR_SOFTWARE|SHTDN_REASON_MINOR_RECONFIG
public const REASON_OTHER:UInt32 = SHTDN_REASON_MAJOR_OTHER|SHTDN_REASON_MINOR_OTHER
public const REASON_UNKNOWN:UInt32 = SHTDN_REASON_UNKNOWN
public const REASON_LEGACY_API:UInt32 = SHTDN_REASON_LEGACY_API
public const REASON_PLANNED_FLAG:UInt32 = SHTDN_REASON_FLAG_PLANNED

public const MAX_SHUTDOWN_TIMEOUT:UInt32 = (10*365*24*60*60)

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateSystemShutdownExA(lpMachineName:LPSTR,lpMessage:LPSTR,dwTimeout:DWORD,bForceAppsClosed:WINBOOL,bRebootAfterShutdown:WINBOOL,dwReason:DWORD):WINBOOL;
public func wInitiateSystemShutdownExA(lpMachineName:LPSTR,lpMessage:LPSTR,dwTimeout:DWORD,bForceAppsClosed:Bool,bRebootAfterShutdown:Bool,dwReason:DWORD):Bool{ unsafe{ InitiateSystemShutdownExA(lpMachineName,lpMessage,dwTimeout,if(bForceAppsClosed){1}else{0},if(bRebootAfterShutdown){1}else{0},dwReason) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateSystemShutdownExW(lpMachineName:LPWSTR,lpMessage:LPWSTR,dwTimeout:DWORD,bForceAppsClosed:WINBOOL,bRebootAfterShutdown:WINBOOL,dwReason:DWORD):WINBOOL;
public func wInitiateSystemShutdownExW(lpMachineName:LPWSTR,lpMessage:LPWSTR,dwTimeout:DWORD,bForceAppsClosed:Bool,bRebootAfterShutdown:Bool,dwReason:DWORD):Bool{ unsafe{ InitiateSystemShutdownExW(lpMachineName,lpMessage,dwTimeout,if(bForceAppsClosed){1}else{0},if(bRebootAfterShutdown){1}else{0},dwReason) } != 0 }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSaveKeyExA(hKey:HKEY,lpFile:LPCSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,Flags:DWORD):LONG;
public func wRegSaveKeyExA(hKey:HKEY,lpFile:LPCSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,Flags:DWORD):LONG{ unsafe{ RegSaveKeyExA(hKey,lpFile,lpSecurityAttributes,Flags) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSaveKeyExW(hKey:HKEY,lpFile:LPCWSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,Flags:DWORD):LONG;
public func wRegSaveKeyExW(hKey:HKEY,lpFile:LPCWSTR,lpSecurityAttributes:LPSECURITY_ATTRIBUTES,Flags:DWORD):LONG{ unsafe{ RegSaveKeyExW(hKey,lpFile,lpSecurityAttributes,Flags) } }
/*
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func Wow64Win32ApiEntry (dwFuncNumber:DWORD,dwFlag:DWORD,dwRes:DWORD):LONG;
public func wWow64Win32ApiEntry (dwFuncNumber:DWORD,dwFlag:DWORD,dwRes:DWORD):LONG{ unsafe{ Wow64Win32ApiEntry(dwFuncNumber,dwFlag,dwRes) } }
*/

// 此成员要求 NTDDI_VERSION >= 0x0600
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCopyTreeA(
    hKeySrc:HKEY,
    lpSubKey:LPCSTR,
    hKeyDest:HKEY
):LONG;
public func wRegCopyTreeA(
    hKeySrc:HKEY,
    lpSubKey:LPCSTR,
    hKeyDest:HKEY
):LONG{ unsafe{ RegCopyTreeA(
    hKeySrc,
    lpSubKey,
    hKeyDest
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCopyTreeW(
    hKeySrc:HKEY,
    lpSubKey:LPCWSTR,
    hKeyDest:HKEY
):LONG;
public func wRegCopyTreeW(
    hKeySrc:HKEY,
    lpSubKey:LPCWSTR,
    hKeyDest:HKEY
):LONG{ unsafe{ RegCopyTreeW(
    hKeySrc,
    lpSubKey,
    hKeyDest
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    Reserved:DWORD,
    lpClass:LPSTR,
    dwOptions:DWORD,
    samDesired:REGSAM,
    lpSecurityAttributes:LPSECURITY_ATTRIBUTES,
    phkResult:PHKEY,
    lpdwDisposition:LPDWORD,
    hTransaction:HANDLE,
    pExtendedParemeter:PVOID
):LONG;
public func wRegCreateKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    Reserved:DWORD,
    lpClass:LPSTR,
    dwOptions:DWORD,
    samDesired:REGSAM,
    lpSecurityAttributes:LPSECURITY_ATTRIBUTES,
    phkResult:PHKEY,
    lpdwDisposition:LPDWORD,
    hTransaction:HANDLE,
    pExtendedParemeter:PVOID
):LONG{ unsafe{ RegCreateKeyTransactedA(
    hKey,
    lpSubKey,
    Reserved,
    lpClass,
    dwOptions,
    samDesired,
    lpSecurityAttributes,
    phkResult,
    lpdwDisposition,
    hTransaction,
    pExtendedParemeter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegCreateKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    Reserved:DWORD,
    lpClass:LPWSTR,
    dwOptions:DWORD,
    samDesired:REGSAM,
    lpSecurityAttributes:LPSECURITY_ATTRIBUTES,
    phkResult:PHKEY,
    lpdwDisposition:LPDWORD,
    hTransaction:HANDLE,
    pExtendedParemeter:PVOID
):LONG;
public func wRegCreateKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    Reserved:DWORD,
    lpClass:LPWSTR,
    dwOptions:DWORD,
    samDesired:REGSAM,
    lpSecurityAttributes:LPSECURITY_ATTRIBUTES,
    phkResult:PHKEY,
    lpdwDisposition:LPDWORD,
    hTransaction:HANDLE,
    pExtendedParemeter:PVOID
):LONG{ unsafe{ RegCreateKeyTransactedW(
    hKey,
    lpSubKey,
    Reserved,
    lpClass,
    dwOptions,
    samDesired,
    lpSecurityAttributes,
    phkResult,
    lpdwDisposition,
    hTransaction,
    pExtendedParemeter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    samDesired:REGSAM,
    Reserved:DWORD,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG;
public func wRegDeleteKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    samDesired:REGSAM,
    Reserved:DWORD,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG{ unsafe{ RegDeleteKeyTransactedA(
    hKey,
    lpSubKey,
    samDesired,
    Reserved,
    hTransaction,
    pExtendedParameter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    samDesired:REGSAM,
    Reserved:DWORD,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG;
public func wRegDeleteKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    samDesired:REGSAM,
    Reserved:DWORD,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG{ unsafe{ RegDeleteKeyTransactedW(
    hKey,
    lpSubKey,
    samDesired,
    Reserved,
    hTransaction,
    pExtendedParameter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyValueA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    lpValueName:LPCSTR
):LONG;
public func wRegDeleteKeyValueA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    lpValueName:LPCSTR
):LONG{ unsafe{ RegDeleteKeyValueA(
    hKey,
    lpSubKey,
    lpValueName
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteKeyValueW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    lpValueName:LPCWSTR
):LONG;
public func wRegDeleteKeyValueW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    lpValueName:LPCWSTR
):LONG{ unsafe{ RegDeleteKeyValueW(
    hKey,
    lpSubKey,
    lpValueName
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteTreeA(
    hKey:HKEY,
    lpSubKey:LPCSTR
):LONG;
public func wRegDeleteTreeA(
    hKey:HKEY,
    lpSubKey:LPCSTR
):LONG{ unsafe{ RegDeleteTreeA(
    hKey,
    lpSubKey
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegDeleteTreeW(
    hKey:HKEY,
    lpSubKey:LPCWSTR
):LONG;
public func wRegDeleteTreeW(
    hKey:HKEY,
    lpSubKey:LPCWSTR
):LONG{ unsafe{ RegDeleteTreeW(
    hKey,
    lpSubKey
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadAppKeyA(
    lpFile:LPCSTR,
    phkResult:PHKEY,
    samDesired:REGSAM,
    dwOptions:DWORD,
    Reserved:DWORD
):LONG;
public func wRegLoadAppKeyA(
    lpFile:LPCSTR,
    phkResult:PHKEY,
    samDesired:REGSAM,
    dwOptions:DWORD,
    Reserved:DWORD
):LONG{ unsafe{ RegLoadAppKeyA(
    lpFile,
    phkResult,
    samDesired,
    dwOptions,
    Reserved
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadAppKeyW(
    lpFile:LPCWSTR,
    phkResult:PHKEY,
    samDesired:REGSAM,
    dwOptions:DWORD,
    Reserved:DWORD
):LONG;
public func wRegLoadAppKeyW(
    lpFile:LPCWSTR,
    phkResult:PHKEY,
    samDesired:REGSAM,
    dwOptions:DWORD,
    Reserved:DWORD
):LONG{ unsafe{ RegLoadAppKeyW(
    lpFile,
    phkResult,
    samDesired,
    dwOptions,
    Reserved
) } }


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadMUIStringA(hKey:HKEY, pszValue:LPCSTR, pszOutBuf:LPSTR, cbOutBuf:DWORD, pcbData:LPDWORD, Flags:DWORD, pszDirectory:LPCSTR):LONG;
public func wRegLoadMUIStringA(hKey:HKEY, pszValue:LPCSTR, pszOutBuf:LPSTR, cbOutBuf:DWORD, pcbData:LPDWORD, Flags:DWORD, pszDirectory:LPCSTR):LONG{ unsafe{ RegLoadMUIStringA(hKey, pszValue, pszOutBuf, cbOutBuf, pcbData, Flags, pszDirectory) } }
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegLoadMUIStringW(hKey:HKEY, pszValue:LPCWSTR, pszOutBuf:LPWSTR, cbOutBuf:DWORD, pcbData:LPDWORD, Flags:DWORD, pszDirectory:LPCWSTR):LONG;
public func wRegLoadMUIStringW(hKey:HKEY, pszValue:LPCWSTR, pszOutBuf:LPWSTR, cbOutBuf:DWORD, pcbData:LPDWORD, Flags:DWORD, pszDirectory:LPCWSTR):LONG{ unsafe{ RegLoadMUIStringW(hKey, pszValue, pszOutBuf, cbOutBuf, pcbData, Flags, pszDirectory) } }


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    ulOptions:DWORD,
    samDesired:REGSAM,
    phkResult:PHKEY,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG;
public func wRegOpenKeyTransactedA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    ulOptions:DWORD,
    samDesired:REGSAM,
    phkResult:PHKEY,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG{ unsafe{ RegOpenKeyTransactedA(
    hKey,
    lpSubKey,
    ulOptions,
    samDesired,
    phkResult,
    hTransaction,
    pExtendedParameter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegOpenKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    ulOptions:DWORD,
    samDesired:REGSAM,
    phkResult:PHKEY,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG;
public func wRegOpenKeyTransactedW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    ulOptions:DWORD,
    samDesired:REGSAM,
    phkResult:PHKEY,
    hTransaction:HANDLE,
    pExtendedParameter:PVOID
):LONG{ unsafe{ RegOpenKeyTransactedW(
    hKey,
    lpSubKey,
    ulOptions,
    samDesired,
    phkResult,
    hTransaction,
    pExtendedParameter
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegRenameKey(
    hKey:HKEY,
    lpSubKeyName:LPCWSTR,
    lpNewKeyName:LPCWSTR
):LONG;
public func wRegRenameKey(
    hKey:HKEY,
    lpSubKeyName:LPCWSTR,
    lpNewKeyName:LPCWSTR
):LONG{ unsafe{ RegRenameKey(
    hKey,
    lpSubKeyName,
    lpNewKeyName
) } }


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetKeyValueA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    lpValueName:LPCSTR,
    dwType:DWORD,
    lpData:LPCVOID,
    cbData:DWORD
):LONG;
public func wRegSetKeyValueA(
    hKey:HKEY,
    lpSubKey:LPCSTR,
    lpValueName:LPCSTR,
    dwType:DWORD,
    lpData:LPCVOID,
    cbData:DWORD
):LONG{ unsafe{ RegSetKeyValueA(
    hKey,
    lpSubKey,
    lpValueName,
    dwType,
    lpData,
    cbData
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func RegSetKeyValueW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    lpValueName:LPCWSTR,
    dwType:DWORD,
    lpData:LPCVOID,
    cbData:DWORD
):LONG;
public func wRegSetKeyValueW(
    hKey:HKEY,
    lpSubKey:LPCWSTR,
    lpValueName:LPCWSTR,
    dwType:DWORD,
    lpData:LPCVOID,
    cbData:DWORD
):LONG{ unsafe{ RegSetKeyValueW(
    hKey,
    lpSubKey,
    lpValueName,
    dwType,
    lpData,
    cbData
) } }

public const SHUTDOWN_FORCE_OTHERS:UInt32 = 0x00000001
public const SHUTDOWN_FORCE_SELF:UInt32 = 0x00000002
public const SHUTDOWN_RESTART:UInt32 = 0x00000004
public const SHUTDOWN_POWEROFF:UInt32 = 0x00000008
public const SHUTDOWN_NOREBOOT:UInt32 = 0x00000010
public const SHUTDOWN_GRACE_OVERRIDE:UInt32 = 0x00000020
public const SHUTDOWN_INSTALL_UPDATES:UInt32 = 0x00000040
public const SHUTDOWN_RESTARTAPPS:UInt32 = 0x00000080
public const SHUTDOWN_SKIP_SVC_PRESHUTDOWN:UInt32 = 0x00000100
public const SHUTDOWN_HYBRID:UInt32 = 0x00000200
public const SHUTDOWN_RESTART_BOOTOPTIONS:UInt32 = 0x00000400
public const SHUTDOWN_SOFT_REBOOT:UInt32 = 0x00000800
public const SHUTDOWN_MOBILE_UI:UInt32 = 0x00001000
public const SHUTDOWN_ARSO:UInt32 = 0x00002000

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateShutdownA(
    lpMachineName:LPSTR,
    lpMessage:LPSTR,
    dwGracePeriod:DWORD,
    dwShutdownFlags:DWORD,
    dwReason:DWORD
):DWORD;
public func wInitiateShutdownA(
    lpMachineName:LPSTR,
    lpMessage:LPSTR,
    dwGracePeriod:DWORD,
    dwShutdownFlags:DWORD,
    dwReason:DWORD
):DWORD{ unsafe{ InitiateShutdownA(
    lpMachineName,
    lpMessage,
    dwGracePeriod,
    dwShutdownFlags,
    dwReason
) } }

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func InitiateShutdownW(
    lpMachineName:LPWSTR,
    lpMessage:LPWSTR,
    dwGracePeriod:DWORD,
    dwShutdownFlags:DWORD,
    dwReason:DWORD
):DWORD;
public func wInitiateShutdownW(
    lpMachineName:LPWSTR,
    lpMessage:LPWSTR,
    dwGracePeriod:DWORD,
    dwShutdownFlags:DWORD,
    dwReason:DWORD
):DWORD{ unsafe{ InitiateShutdownW(
    lpMachineName,
    lpMessage,
    dwGracePeriod,
    dwShutdownFlags,
    dwReason
) } }


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CheckForHiberboot(
    pHiberboot:PBOOLEAN,
    bClearFlag:BOOLEAN
):DWORD;
public func wCheckForHiberboot(
    pHiberboot:PBOOLEAN,
    bClearFlag:BOOLEAN
):DWORD{ unsafe{ CheckForHiberboot(
    pHiberboot,
    bClearFlag
) } }
//
