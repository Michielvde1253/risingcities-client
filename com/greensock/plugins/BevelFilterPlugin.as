package com.greensock.plugins
{
   import com.greensock.*;
   import flash.filters.BevelFilter;
   
   public class BevelFilterPlugin extends FilterPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && BevelFilterPlugin))
      {
         API = 1;
         if(_loc2_)
         {
         }
         §§goto(addr45);
      }
      
      private static var _propNames:Array = ["distance","angle","highlightColor","highlightAlpha","shadowColor","shadowAlpha","blurX","blurY","strength","quality"];
      
      addr45:
      
      public function BevelFilterPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr37);
         }
         this.propName = "bevelFilter";
         if(!_loc1_)
         {
            §§goto(addr37);
         }
         addr37:
         this.overwriteProps = ["bevelFilter"];
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(this))
         {
            _target = param1;
            if(_loc5_ || param2)
            {
            }
            initFilter(param2,new BevelFilter(0,0,16777215,0.5,0,0.5,2,2,0,int(param2.quality) || 2),_propNames);
            addr72:
            return true;
            addr50:
         }
         _type = BevelFilter;
         if(_loc5_)
         {
            §§goto(addr50);
         }
         §§goto(addr72);
      }
   }
}

