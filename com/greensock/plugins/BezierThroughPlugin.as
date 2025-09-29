package com.greensock.plugins
{
   import com.greensock.TweenLite;
   
   public class BezierThroughPlugin extends BezierPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || BezierThroughPlugin)
      {
         API = 1;
      }
      
      public function BezierThroughPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr39);
         }
         this.propName = "bezierThrough";
         addr39:
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            §§push(param2 is Array);
            if(!_loc4_)
            {
               if(!§§pop())
               {
                  if(!(_loc4_ && param2))
                  {
                     §§push(false);
                     if(!(_loc4_ && Boolean(param3)))
                     {
                        return §§pop();
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         init(param3,param2 as Array,true);
         addr62:
         true;
         return §§pop();
      }
   }
}

