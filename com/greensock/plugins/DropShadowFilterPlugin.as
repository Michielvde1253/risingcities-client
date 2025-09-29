package com.greensock.plugins
{
   import com.greensock.*;
   import flash.filters.DropShadowFilter;
   
   public class DropShadowFilterPlugin extends FilterPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         API = 1;
         if(_loc1_ || DropShadowFilterPlugin)
         {
         }
         §§goto(addr46);
      }
      
      private static var _propNames:Array = ["distance","angle","color","alpha","blurX","blurY","strength","quality","inner","knockout","hideObject"];
      
      addr46:
      
      public function DropShadowFilterPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr46);
         }
         this.propName = "dropShadowFilter";
         if(_loc2_)
         {
            this.overwriteProps = ["dropShadowFilter"];
         }
         addr46:
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(this))
         {
            _target = param1;
            if(!_loc4_)
            {
               _type = DropShadowFilter;
               if(_loc4_)
               {
               }
               §§goto(addr71);
            }
         }
         initFilter(param2,new DropShadowFilter(0,45,0,0,0,0,1,int(param2.quality) || 2,param2.inner,param2.knockout,param2.hideObject),_propNames);
         addr71:
         return true;
      }
   }
}

