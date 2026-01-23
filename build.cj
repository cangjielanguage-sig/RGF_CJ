// build.cj
import std.env.*
import std.fs.*
import std.sort.*
import std.collection.{ ArrayList }
import std.fs.{ exists,File,FileInfo,OpenMode }

type VOID = Unit
type WCHAR = Int16
type BOOL = Int32
type WORD = UInt16
type DWORD = UInt32
type INT = Int32
type BYTE = UInt8
type UINT = UInt32
type WINBOOL = Int32
type LPVOID = CPointer<Unit>
type LPWSTR = CPointer<WCHAR>
type HANDLE = CPointer<VOID>
type LPCWSTR = CPointer<WCHAR>
type LPBOOL = CPointer<WINBOOL>

//@CallingConv[STDCALL]
foreign func BeginUpdateResourceW( pFileName:LPWSTR, bDeleteExistingResources:BOOL ):HANDLE;
//@CallingConv[STDCALL]
foreign func UpdateResourceW( hUpdate:HANDLE, lpType:LPCWSTR, lpName:LPCWSTR, wLanguage:WORD, lpData:LPVOID, cb:DWORD ):BOOL;
//@CallingConv[STDCALL]
foreign func EndUpdateResourceW( hUpdate:HANDLE, fDiscard:BOOL ):BOOL;

foreign func MultiByteToWideChar ( CodePage:UINT,  dwFlags:DWORD,  lpMultiByteStr:CString, cbMultiByte:INT, lpWideCharStr:CString, cchWideChar:INT):INT;
foreign func WideCharToMultiByte ( CodePage:UINT,  dwFlags:DWORD,  lpWideCharStr:CString, cchWideChar:INT, lpMultiByteStr:CString, cbMultiByte:INT, lpDefaultChar:CString, lpUsedDefaultChar:LPBOOL):INT;

func uStrToUTF16PtrAndLen(content:String):(CPointer<WCHAR>,Int32){
    let utf8Content = unsafe{ LibC.mallocCString(content) }
    // 计算所需的宽字符数（包括终止符）
    var len:INT = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, utf8Content, -1, CString(CPointer()), 0) }
    if (len == 0) { unsafe{ 
        return (CPointer<WCHAR>(),0)
    }}

    // 分配足够的内存来存储宽字符字符串
    let wcstr:CPointer<WCHAR> = unsafe{ LibC.malloc<WCHAR>(count: Int64(len)) }

    // 将多字节字符串转换为宽字符字符串
    len = unsafe{ MultiByteToWideChar(65001/*CP_UTF8*/, 0, utf8Content, -1, CString(CPointer<UInt8>(wcstr)), len) }
    if (len == 0) { unsafe{
        LibC.free(utf8Content)
        LibC.free(wcstr)
        return (CPointer<WCHAR>(),0)
    }}

    unsafe{ LibC.free(utf8Content) }
    return (wcstr,len)
}
func uStrToUTF16Ptr(content:String):CPointer<WCHAR>{
    uStrToUTF16PtrAndLen(content)[0]
}
func uStrToCStr<T>(str:String,callback:(cStr:CPointer<WCHAR>)->T){
    let cStr = uStrToUTF16Ptr(str)
    let tmp:T = callback(cStr)
    unsafe { LibC.free(cStr) }
    return tmp
}
/**
*  将 T类型 转换为 指针
*  (目前仓颉仅64位运行时，T类型一般就是Int64等)
*/
func uNumToPtr<T,R>(int:T):CPointer<R> where T <: CType, R <: CType{
    unsafe{
        // 申请一个 CType 类型的内存空间
        let pI = LibC.malloc<T>()
        // 将值写入内存
        pI.write(int)
        // 指针强制类型转换到目标类型
        let retv = CPointer<CPointer<R>>(pI).read()
        LibC.free(pI)
        return retv
    }
}

@C
struct IcoEntry {
    IcoEntry(
        let width:INT,
        let height:INT,
        let bpp:INT,
        let offset:DWORD,
        let size:DWORD,
        let data:CPointer<BYTE>
    ){}
};
/**
*  @brief 为可执行程序设置最优的Icon图标
*  @param exePath 可执行程序文件路径
*  @param icoPath Icon图标文件路径
*  @return 是否设置成功
*/
func setOptimalIcon(exePath:String,icoPath:String):Bool{
    if(!exists(exePath) || !exists(icoPath)){ throw Exception("File does not exist") }
    let exefileTmp = File(exePath,OpenMode.Read)
    let exeIsFile = !exefileTmp.info.isDirectory()
    exefileTmp.close()
    let icofileTmp = File(icoPath,OpenMode.Read)
    let icoIsFile = !icofileTmp.info.isDirectory()
    icofileTmp.close()
    if(!exeIsFile || !icoIsFile){ throw Exception("File does not exist") }
    // 获取icon数据
    let icoData:Array<UInt8> = File.readFrom(icoPath)
    if(icoData.size < 6){ throw IllegalFormatException("Invalid ICO") }
    // 获取图数
    let imageCount = icoData[4]
    if(imageCount == 0){ throw IllegalFormatException("No icons in file") }
    // 解析所有图标条目
    let entries:ArrayList<IcoEntry> = ArrayList<IcoEntry>()
    const dirOffset = 6;
    for(i in 0..imageCount){
        let startIdx = dirOffset + Int64(i) * 16;
        if(startIdx+12 >= icoData.size){ continue }
        let w:INT = if(icoData[startIdx] != 0){ Int32(icoData[startIdx]) }else{ 256 }
        let h:INT = if(icoData[startIdx+1] != 0){ Int32(icoData[startIdx+1]) }else{ 256 }
        let colorCount:INT = Int32(icoData[startIdx+2]);
        let planes:WORD = UInt16(icoData[startIdx+4]) | UInt16(icoData[startIdx+5]) << 8;
        let bitCount:WORD = UInt16(icoData[startIdx+6]) | UInt16(icoData[startIdx+7]) << 8;
        let bytesInRes:DWORD = UInt32(icoData[startIdx+8]) | 
                                UInt32(icoData[startIdx+9]) << 8 | 
                                UInt32(icoData[startIdx+10]) << 16 | 
                                UInt32(icoData[startIdx+11]) << 24;
        let imgOffset:DWORD = UInt32(icoData[startIdx+12]) | 
                                UInt32(icoData[startIdx+13]) << 8 | 
                                UInt32(icoData[startIdx+14]) << 16 | 
                                UInt32(icoData[startIdx+15]) << 24;

        let bpp:INT = if(colorCount == 0){
            Int32(bitCount)
        }else if(colorCount <= 2){
            1
        }else if(colorCount <= 16){
            4
        }else if(colorCount <= 256){
            8
        }else{ 24 }

        if(Int64(imgOffset + bytesInRes) > icoData.size){ continue; }

        let entry = IcoEntry(
            w,h,bpp,imgOffset,bytesInRes,
            LibC.malloc<BYTE>(count: Int64(bytesInRes))
        )
        // 图标数据所处位置
        for(i in 0..bytesInRes){
            unsafe{ entry.data.write(Int64(i),icoData[Int64(imgOffset+i)]) }
        }
        entries.add(entry)
    }
    

    if(entries.isEmpty()){ throw IllegalFormatException("No valid icon images") }

    // 按质量排序
    sort<IcoEntry>(entries,lessThan:{a,b=>
        // 256x256 > 128x128 > 64x64 > 48x48 > 32x32 > 16x16
        let areaA:INT = a.width * a.height;
        let areaB:INT = b.width * b.height;
        if (areaA != areaB){ return areaA < areaB; }
        return a.bpp < b.bpp; // 色深更高优先
    },descending:true)
    // 选择关键尺寸：16, 32, 256（去重）
    let selected:ArrayList<IcoEntry> = ArrayList<IcoEntry>()
    var has16 = false
    var has32 = false
    var has256 = false
    for(e in entries){
        if (e.width == 16 && e.height == 16 && !has16) {
            selected.add(e); has16 = true;
        }
        else if (e.width == 32 && e.height == 32 && !has32) {
            selected.add(e); has32 = true;
        }
        else if (e.width >= 256 && e.height >= 256 && !has256) {
            // 取第一个 ≥256 的作为高质量代表
            selected.add(e); has256 = true;
        }
        if (has16 && has32 && has256){ break; }
    }

    // 如果缺失，用最接近的替代
    if (!has16 || !has32 || !has256) {
        // 至少保留前3个最佳
        selected.clear();
        for (i in 0..min(3,entries.size)) {
            selected.add(entries[i]);
        }
    }

    let groupData:ArrayList<UInt8> = ArrayList()

    let GRPICONDIR = match(Endian.Platform){
        case Endian.Little => {reserved:WORD, typeV:WORD, count:WORD=>
            /**
            struct GRPICONDIR {
                WORD reserved;
                WORD type;
                WORD count;
            };
            */
            groupData.add(UInt8(reserved & 0x00FF))
            groupData.add(UInt8((reserved & 0xFF00) >> 8))

            groupData.add(UInt8(typeV & 0x00FF))
            groupData.add(UInt8((typeV & 0xFF00) >> 8))

            groupData.add(UInt8(count & 0x00FF))
            groupData.add(UInt8((count & 0xFF00) >> 8))
        }
        case Endian.Big => {reserved:WORD, typeV:WORD, count:WORD=> }
    }

    let GRPICONDIRENTRY = match(Endian.Platform){
        case Endian.Little => {width:BYTE, height:BYTE, colorCount:BYTE, reserved:BYTE, planes:WORD, bitCount:WORD, bytesInRes:DWORD, id:WORD=>
            /**
            struct GRPICONDIRENTRY {
                BYTE width, height, colorCount, reserved;
                WORD planes;
                WORD bitCount;
                DWORD bytesInRes;
                WORD id; // 资源 ID
            };
            */
            groupData.add(width)
            groupData.add(height)
            groupData.add(colorCount)
            groupData.add(reserved)

            groupData.add(UInt8(planes & 0x00FF))
            groupData.add(UInt8((planes & 0xFF00) >> 8))

            groupData.add(UInt8(bitCount & 0x00FF))
            groupData.add(UInt8((bitCount & 0xFF00) >> 8))

            groupData.add(UInt8(bytesInRes & 0x000000FF))
            groupData.add(UInt8((bytesInRes & 0x0000FF00) >> 8))
            groupData.add(UInt8((bytesInRes & 0x00FF0000) >> 16))
            groupData.add(UInt8((bytesInRes & 0xFF000000) >> 24))

            groupData.add(UInt8(id & 0x00FF))
            groupData.add(UInt8((id & 0xFF00) >> 8))
            // 下面考虑内存对齐
            groupData.add(0)
            groupData.add(0)
        }
        case Endian.Big => {width:BYTE, height:BYTE, colorCount:BYTE, reserved:BYTE, planes:WORD, bitCount:WORD, bytesInRes:DWORD, id:WORD=> }
    }

    GRPICONDIR(0,1,UInt16(selected.size))
    
    let retv = uStrToCStr(exePath){path:CPointer<WCHAR>=>
        let hUpdate:HANDLE = unsafe{ BeginUpdateResourceW(CPointer<Int16>(path), 0/*false*/); }
        
        const MAKELANGID = {p:UInt16,s:UInt16=> (s << 10) | p }

        try{
            for(i in 0..selected.size){
                let resId:WORD = UInt16(i + 1)
                if (unsafe { UpdateResourceW(hUpdate, uNumToPtr(UInt64(UInt16(3)))/*RT_ICON*/, uNumToPtr(UInt64(UInt16(resId)))/*MAKEINTRESOURCEA(resId)*/,
                                MAKELANGID(0x00/*LANG_NEUTRAL*/, 0x01/*SUBLANG_DEFAULT*/),
                                CPointer<Unit>(selected[i].data), selected[i].size) } == 0) {
                    throw Exception("Failed to write RT_ICON");
                }

                GRPICONDIRENTRY(
                    UInt8(if(selected[i].width == 256){ 0i32 }else{ selected[i].width }),
                    UInt8(if(selected[i].height == 256){ 0i32 }else{ selected[i].height }),
                    UInt8(if(selected[i].bpp >= 16 ){ 0 }else{ 1 << (selected[i].bpp / 2) }),
                    0,1,UInt16(selected[i].bpp),selected[i].size,resId
                )
            }
            let group = unsafe{ LibC.malloc<BYTE>(count:groupData.size) }
            for(i in 0..groupData.size){
                unsafe{ group.write(i,groupData[i]) }
            }
            // 只写入 Group Icon ID=1
            if (unsafe { UpdateResourceW(hUpdate, uNumToPtr(UInt64(UInt16(3 + 11)))/*RT_GROUP_ICON*/, uNumToPtr(UInt64(1))/*MAKEINTRESOURCEA(1)*/,
                                MAKELANGID(0x00/*LANG_NEUTRAL*/, 0x01/*SUBLANG_DEFAULT*/),
                                CPointer<Unit>(group), UInt32(groupData.size)) } == 0) {
                unsafe{ LibC.free(group) }
                throw Exception("Failed to write RT_GROUP_ICON");
            }
            unsafe{ LibC.free(group) }

            if (unsafe { EndUpdateResourceW(hUpdate, 0/*FALSE*/) } == 0) {
                throw Exception("EndUpdateResource failed");
            }

            println("Optimal icon set (${selected.size} sizes) written to EXE.")
            true
        }catch(e:Exception){
            println("Error: ")
            e.printStackTrace()
            unsafe { EndUpdateResourceW(hUpdate, 1/*TRUE*/) }
            false
        }
    }
    
    for(e in entries){
        unsafe{ LibC.free(e.data) }
    }
    return retv
}


main(): Int64 {
    let args = getCommandLine()
    match (args[1]) {
        // Add operation here with format: "pre-"/"post-" + optionName
        // case "pre-build" => stagePreBuild()
        case "post-build" => {=>
            let exePath = getWorkingDirectory().join("./target/release/bin/main.exe")
            let icoPath = getWorkingDirectory().join("./logo.ico")
            if(exists(exePath) && exists(icoPath)){
                println("Set an icon for the exe, and return: ${setOptimalIcon(exePath.toString(),icoPath.toString())}")
            }else{
                println("The required file at the corresponding location cannot be found!")
                println("Executable file path: ${exePath.toString()}")
                println("Icon file path: ${icoPath.toString()}")
            }
            return 0
        }()
        // case "pre-clean" => stagePreClean()
        // case "post-clean" => stagePostClean()
        case _ => 0
    }
}