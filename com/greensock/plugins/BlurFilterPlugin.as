package com.greensock.plugins
{
   import com.greensock.*;
   import flash.filters.BlurFilter;
   
   public class BlurFilterPlugin extends FilterPlugin
   {
      public static const API:Number = 1;
      
      private static var _propNames:Array;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         API = 1;
         if(!_loc2_)
         {
            _propNames = ["blurX","blurY","quality"];
         }
      }
      
      public function BlurFilterPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr46);
         }
         this.propName = "blurFilter";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr46);
         }
         addr46:
         this.overwriteProps = ["blurFilter"];
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param3))
         {
            _target = param1;
            if(_loc4_ || Boolean(param1))
            {
               _type = BlurFilter;
               if(_loc5_ && param2)
               {
               }
               §§goto(addr69);
            }
         }
         initFilter(param2,new BlurFilter(0,0,int(param2.quality) || 2),_propNames);
         addr69:
         return true;
      }
   }
}

