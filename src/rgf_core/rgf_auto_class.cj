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

/** 设备无关资源 - 自释放 - 内存位图 */
public class SMemBitmap <: MemBitmap {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 位图 */
public class SBitmap <: Bitmap {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 位图画刷 */
public class SBitmapBrush <: BitmapBrush {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 线性渐变画刷 */
public class SLinearGradientBrush <: LinearGradientBrush {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 纯色画刷 */
public class SSolidColorBrush <: SolidColorBrush {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 图层 */
public class SLayer <: Layer {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备无关资源 - 自释放 - 矩阵 */
public class SMatrix <: Matrix {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 路径 */
public class SPath <: Path {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 绑定式表面 */
public class SBindSurface <: BindSurface {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 笔划风格 */
public class SStrokeStyle <: StrokeStyle {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 文本内核 */
public class STextCore <: TextCore {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 文本内联对象 */
public class STextInlineObj <: TextInlineObj {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 文本格式 */
public class STextFormat <: TextFormat {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}
/** 设备相关资源 - 自释放 - 文本布局 */
public class STextLayout <: TextLayout {
    ~init(){ 
        if(objPtr.isNotNull()){
            // 释放对象
            unsafe { rApiSfcSubObjRelease(objPtr,SfcSubObjType.e2Num(objType)) }
            objPtr = CPointer<Unit>()
            // 自动回收 HashCode
            _hashCodeMgr[1].add(_hashCodeVal)
        } 
    }
}