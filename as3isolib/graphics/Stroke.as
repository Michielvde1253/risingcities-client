package as3isolib.graphics
{
   import flash.display.Graphics;
   
   public class Stroke implements IStroke
   {
      public var weight:Number;
      
      public var color:uint;
      
      public var alpha:Number;
      
      public var usePixelHinting:Boolean;
      
      public var scaleMode:String;
      
      public var caps:String;
      
      public var joints:String;
      
      public var miterLimit:Number;
      
      public function Stroke(param1:Number, param2:uint, param3:Number = 1, param4:Boolean = false, param5:String = "normal", param6:String = null, param7:String = null, param8:Number = 0)
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         if(_loc9_)
         {
            super();
            if(_loc9_ || Boolean(param2))
            {
               this.weight = param1;
               if(_loc9_)
               {
                  this.color = param2;
                  if(_loc10_)
                  {
                  }
                  addr46:
                  this.usePixelHinting = param4;
                  if(!_loc10_)
                  {
                     this.scaleMode = param5;
                     if(_loc10_ && Boolean(this))
                     {
                     }
                     §§goto(addr86);
                  }
                  §§goto(addr83);
               }
               this.caps = param6;
               if(_loc9_)
               {
               }
               §§goto(addr83);
            }
            this.joints = param7;
            if(_loc9_ || Boolean(this))
            {
               addr83:
               this.miterLimit = param8;
            }
            §§goto(addr86);
         }
         this.alpha = param3;
         if(!_loc10_)
         {
            §§goto(addr46);
         }
         addr86:
      }
      
      public function apply(param1:Graphics) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.lineStyle(this.weight,this.color,this.alpha,this.usePixelHinting,this.scaleMode,this.caps,this.joints,this.miterLimit);
         }
      }
   }
}

