package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: WinBase{
    private var brush:Brush = Brush()
    private var slbbrush:Brush = Brush()
    private var linearBrush:Brush = Brush()
    private var imgBrush:Brush = Brush()
    private var strokeStyle:StrokeStyle = StrokeStyle()
    private var layer:Layer = Layer()
    private var textCore:TextCore = TextCore()
    private var textInline:TextInlineObj = TextInlineObj()
    private var textformat:TextFormat = TextFormat()
    private var textLayout:TextLayout = TextLayout()
    private var mtx:Matrix = Matrix();
    private var path:Path = Path()

    private var start:DateTime = DateTime.now()
    private var count:Int64 = 0
    private var fpsStr:String = ""
    public init (){
    }

    // 创建窗口
    public open func createWin(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		parent:RgfHwnd,
		dwExStyle:UInt32,
		dwStyle:UInt32,
		token:Context, 
		substrate!:Substrate,
        layered!:Bool
    ):RgfHwnd{
        // 创建窗口
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwExStyle,dwStyle,token,substrate:substrate,layered:layered,bgMod:BackGroundMod.CoverNotDraw,drawInterval:10
        ) 
    }


    // ---- 以下为事件方法

    // 在事件方法中，所有涉及入参的尺寸定位信息，都关于渲染表面
    // (渲染普通窗口组件时，为客户区左上角；渲染分层透明窗口时，为窗口区左上角)
    // (尺寸始终为渲染区的尺寸)

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        //rgfWinSetIcon(hwnd,"./res/zb.ico");
        println("created")
        show(true)
        //setWindowTop(true)
        //draw()
    }
    // 窗口主过程函数
    public override open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        if(uMsg == 0x0203/*WM_LBUTTONDBLCLK*/){
            surface.saveImgToFile(surface.getRect(),"./s.png",ImgFormat.Png)
        }else if(uMsg == 0x0206/*WM_RBUTTONDBLCLK*/){
            let bmp:MemBitmap = MemBitmap()
            bmp.loadFromScreen()
            bmp.traversePixels(0,0,100,100,{color:Box<Color>=>
                color.value = Color(
                    1.0,0.0,0.0,1.0
                )
            },ImgLock.ReadAndWrite)
            bmp.saveToFile("./s2.png",ImgFormat.Png)
        }
        return super.wndProc(hwnd,uMsg,wParam,lParam);
    }

    // 创建之前
    public override open func beforeCreate():Unit{
        println("beforeCreate")
    }
    // 窗口渲染表面已创建
    public override open func rendererCreated(cSfc:Surface):Unit{
        println("rendererCreated")
        cSfc.setAntialias(Antialias.HighQuality)
    }
    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        println("createDeviceResources")
        brush = surface.createSolidColorBrush(0.5,0.0,0.0,1.0,5.0);
        slbbrush = surface.createSolidColorBrush(0.0,0.2,1.0,1.0,2.0);

        let arr:ArrayList<ColorPct> = ArrayList<ColorPct>()
        arr.add(ColorPct(Color(0.0,1.0,0.0,1.0),0.5))
        arr.add(ColorPct(Color(0.0,0.0,1.0,1.0),0.7))
        linearBrush = surface.createLinearGradientBrush(
            Color(1.0,0.0,0.0,1.0),
            Color(0.0,0.0,1.0,1.0),
            FPoint(0.0,0.0),
            FPoint(300.0,300.0),
            midPctColor:arr.toArray()
        );

        strokeStyle = surface.createStrokeStyle(
            startCap:CapStyle.Triangle,
            endCap:CapStyle.Square,
            dashCap:CapStyle.Round,
            lineJoin:LineJoin.Miter,
            miterLimit:1.0,
            dashOffset:0.0,
            dashes:Array<Float32>(10,{i => Float32(i) + 0.5})
        )
        

        surface.createPath(path)
        // 顶部三角形路径
        path.beginFigure(100.0, 100.0)
        path.addLine(200.0, 200.0)
        path.addLine(0.0, 100.0)
        path.endFigure(FigureEnd.Closed)
        // 结束路径绘制
        path.setFillMode(FillMode.Winding)
        path.close()

        layer = surface.createLayer(210, 210);
        let img:Bitmap = surface.createBitmapFromFile("./res/test.png");

        imgBrush = surface.createBitmapBrush(img);
        if(layer.beginDraw()){
            layer.drawPath(path,slbbrush)
            layer.drawBitmap(0.0, 0.0, 210.0, 210.0, img, 0.0, 0.0, 210.0, 210.0,alpha:0.5)
            layer.endDraw()
        }
        surface.resetLayerSize(layer,200,200)
        

        textCore = surface.createTextCore()
        textInline = surface.createTextInlineObject(10.0,10.0,28.0,28.0,img);
        textformat = surface.createTextFormat(28.0)

        mtx.rotation(10.0, 20.0, 30.0/*, MatrixOrder.Prepend*/);
        surface.setTransform(mtx);

        img.release()

        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        //println("Draw");
        count++;
        //mtx.rotation(Float32(count % 360), 150.0, 150.0, MatrixOrder.Prepend);
        //surface.setTransform(mtx);

        //println(TweenFun(0.7,0.0,1.0,Tween.OutQuad))
        surface.clear(1.0,1.0,1.0,0.5)
        surface.drawLine(10.0,10.0,210.0,10.0,brush,pStrokeStyle:strokeStyle)
        surface.drawLine(10.0,20.0,210.0,20.0,brush)
        surface.drawRectangle(10.0,30.0,210.0,20.0,brush)
        surface.drawEllipse(10.0,60.0,210.0,20.0,brush,pStrokeStyle:strokeStyle)
        surface.drawRoundedRectangle(10.0,90.0,210.0,20.0,10.0,10.0,brush)
        surface.fillRectangle(10.0,120.0,210.0,20.0,brush)
        surface.fillEllipse(10.0,150.0,210.0,20.0,imgBrush)
        surface.fillRoundedRectangle(10.0,180.0,210.0,20.0,10.0,10.0,linearBrush)
        surface.pushLayer(230.0,5.0,200.0,200.0,layer,0.0,0.0,200.0,200.0)
        textLayout.release()

        let val:Duration  = (DateTime.now() - start)
        if(val.toMicroseconds() >= 1000000){
            fpsStr = count.toString()
            count = 0
            start = DateTime.now()
        }
        

        textLayout = surface.createTextLayout("fps:" + fpsStr + "\n让我们说中文！！！>*<\nඅපි චීනි කතා කරමු.",textformat,Float32(wRect.right - wRect.left),Float32(wRect.bottom - wRect.top))
        textLayout.setInlineObject(textInline,10,1);        
        surface.drawTexts(textCore,brush,textLayout,originX:10.0,originY:200.0)

        let tmp:Option<TextMetrics> = textLayout.getMetrics()
        if(tmp.isSome()){
            surface.drawRectangle(
                tmp.getOrThrow().left + 10.0,
                tmp.getOrThrow().top + 200.0,
                tmp.getOrThrow().width,
                tmp.getOrThrow().height,
                slbbrush
            )
        }

        let array:Option<Array<HitTestMetrics>> = textLayout.hitTestTextRange(0,10,0.0,0.0)
        if(array.isSome()){
            for(e in array.getOrThrow()){
                surface.drawRectangle(
                    e.left + 10.0,
                    e.top + 200.0,
                    e.width,
                    e.height,
                    slbbrush
                )
            }
        }
        /*let array:Option<Array<LineMetrics>> = textLayout.getLineMetrics()
        if(array.isSome()){
            for(e in array.getOrThrow()){
                surface.drawRectangle(
                    10.0,
                    200.0,
                    Float32(e.length),
                    10.0,
                    slbbrush
                )
            }
        }*/
        //surface.drawPath(path,slbbrush)
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        println("destroyDeviceResources")
        path.release()
        brush.release();
        linearBrush.release();
        strokeStyle.release();
        imgBrush.release();
        layer.release();
        textInline.release()
        textCore.release()
        textformat.release()
        textLayout.release()
        slbbrush.release()
        return true
    }
    // 窗口渲染表面将释放
    public override open func rendererDestroyed():Unit{
        mtx.release()
        println("rendererDestroyed")
    }
    // 窗口销毁之前
    public override open func beforeDestroy():Unit{
        println("beforeDestroy")
    }
    // 窗口已销毁
    public override open func destroyed():Unit{
        println("destroyed")
    }
}