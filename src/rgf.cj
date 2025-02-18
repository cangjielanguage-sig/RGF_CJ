package rgf
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

//@HookProc
open class test <: RgfBase{
    public open func onPaint(wRect:RgfRect):Unit{
        
    }

    @Painter[skip=true]
    public func OnCreate(e:RgfEvCreate):Bool{
        rgfRenderer
        return true;
    }
}