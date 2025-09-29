package com.greensock.plugins
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   
   public class FramePlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         API = 1;
      }
      
      protected var _target:MovieClip;
      
      public var frame:int;
      
      public function FramePlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         this.propName = "frame";
         if(_loc2_)
         {
            this.overwriteProps = ["frame","frameLabel"];
            if(!_loc1_)
            {
               §§goto(addr44);
            }
         }
         addr44:
         this.round = true;
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            §§push(param1 is MovieClip);
            if(!(_loc4_ && param2))
            {
               §§push(!§§pop());
               if(_loc5_)
               {
                  if(!§§pop())
                  {
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                  }
                  addr54:
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(false);
                        if(_loc5_)
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     _target = param1 as MovieClip;
                     if(!_loc4_)
                     {
                        this.frame = _target.currentFrame;
                        if(_loc5_ || Boolean(param3))
                        {
                        }
                     }
                  }
                  §§push(true);
               }
               §§pop();
               if(_loc5_)
               {
                  §§push(isNaN(param2));
                  if(!_loc4_)
                  {
                     §§goto(addr54);
                  }
               }
            }
            return §§pop();
         }
         addTween(this,"frame",this.frame,param2,"frame");
         §§goto(addr54);
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            updateTweens(param1);
            if(_loc2_)
            {
               _target.gotoAndStop(this.frame);
            }
         }
      }
   }
}

