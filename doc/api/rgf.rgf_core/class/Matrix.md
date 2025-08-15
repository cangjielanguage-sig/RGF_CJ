# 类

<h2 id="class-matrix">class Matrix</h2>

矩阵
> 设备无关资源

- 代码

```cj
public open class Matrix <: SfcSubObjBase
```
<h3 id="func-getmatrix">func getMatrix()</h3>

获取当前矩阵值
- 返回

|描述|
|---|
|3X3矩阵|
- 代码

```cj
public func getMatrix(): Matrix3X3
```
<h3 id="func-identity">func identity()</h3>

设置为单位矩阵
- 代码

```cj
public func identity(): Unit
```
<h3 id="func-initfloat32float32float32float32float32float32">func init(Float32,Float32,Float32,Float32,Float32,Float32)</h3>

创建变换矩阵
- 参数

|名称|类型|描述|
|---|---|---|
|m11|Float32|1行1列值|
|m12|Float32|1行2列值|
|m21|Float32|2行1列值|
|m22|Float32|2行2列值|
|dx|Float32|3行1列值|
|dy|Float32|3行2列值|
- 代码

```cj
public init(m11!: Float32 = 1.0, m12!: Float32 = 0.0, m21!: Float32 = 0.0, m22!: Float32 = 1.0, dx!: Float32 = 0.0, dy!: Float32 = 0.0)
```
<h3 id="func-invert">func invert()</h3>

逆转矩阵
- 返回

|描述|
|---|
|是否成功逆转矩阵|
- 代码

```cj
public func invert(): Bool
```
<h3 id="func-isidentity">func isIdentity()</h3>

判断是否为单位矩阵
- 返回

|描述|
|---|
|是否为单位矩阵|
- 代码

```cj
public func isIdentity(): Bool
```
<h3 id="func-isinvertible">func isInvertible()</h3>

判断是否为逆转矩阵
- 返回

|描述|
|---|
|是否为逆转矩阵|
- 代码

```cj
public func isInvertible(): Bool
```
<h3 id="func-rotationfloat32float32float32matrixorder">func rotation(Float32,Float32,Float32,MatrixOrder)</h3>

旋转
- 参数

|名称|类型|描述|
|---|---|---|
|angle|Float32|角度|
|centerX|Float32|中心点X轴坐标|
|centerY|Float32|中心点Y轴坐标|
|ord|MatrixOrder|顺序|
- 代码

```cj
public func rotation(angle: Float32, centerX: Float32, centerY: Float32, ord!: MatrixOrder = MatrixOrder.Append): Unit
```
<h3 id="func-scalefloat32float32matrixorder">func scale(Float32,Float32,MatrixOrder)</h3>

缩放
- 参数

|名称|类型|描述|
|---|---|---|
|scaleX|Float32|X轴缩放值|
|scaleY|Float32|Y轴缩放值|
|ord|MatrixOrder|顺序|
- 代码

```cj
public func scale(scaleX: Float32, scaleY: Float32, ord!: MatrixOrder = MatrixOrder.Append): Unit
```
<h3 id="func-setproductmatrixmatrixorder">func setProduct(Matrix,MatrixOrder)</h3>

将两个矩阵相乘，并将结果存储在此矩阵中
- 参数

|名称|类型|描述|
|---|---|---|
|matrix|Matrix|另一个矩阵|
|ord|MatrixOrder|顺序|
- 代码

```cj
public func setProduct(matrix: Matrix, ord!: MatrixOrder = MatrixOrder.Append): Unit
```
<h3 id="func-shearfloat32float32matrixorder">func shear(Float32,Float32,MatrixOrder)</h3>

斜切
- 参数

|名称|类型|描述|
|---|---|---|
|shearX|Float32|X轴的扭曲角度|
|shearY|Float32|Y轴倾斜角度|
|ord|MatrixOrder|顺序|
- 代码

```cj
public func shear(shearX: Float32, shearY: Float32, ord!: MatrixOrder = MatrixOrder.Append): Unit
```
<h3 id="func-transformpointfloat32float32">func transformPoint(Float32,Float32)</h3>

使用此矩阵转换指定的点并返回结果
- 参数

|名称|类型|描述|
|---|---|---|
|x|Float32|x坐标|
|y|Float32|y坐标|
- 返回

|描述|
|---|
|浮点坐标值|
- 代码

```cj
public func transformPoint(x: Float32, y: Float32): FPoint
```
<h3 id="func-translationfloat32float32matrixorder">func translation(Float32,Float32,MatrixOrder)</h3>

平移
- 参数

|名称|类型|描述|
|---|---|---|
|offsetX|Float32|X轴偏移量|
|offsetY|Float32|Y轴偏移量|
|ord|MatrixOrder|顺序|
- 代码

```cj
public func translation(offsetX: Float32, offsetY: Float32, ord!: MatrixOrder = MatrixOrder.Append): Unit
```
