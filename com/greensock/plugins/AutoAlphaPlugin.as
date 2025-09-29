package com.greensock.plugins
{
   import com.greensock.*;
   
   public class AutoAlphaPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || AutoAlphaPlugin)
      {
         API = 1;
      }
      
      protected var _target:Object;
      
      protected var _ignoreVisible:Boolean;
      
      public function AutoAlphaPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr46);
         }
         this.propName = "autoAlpha";
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr46);
         }
         addr46:
         this.overwriteProps = ["alpha","visible"];
      }
      
      override public function killProps(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.killProps(param1);
            if(_loc2_)
            {
               _ignoreVisible = Boolean("visible" in param1);
            }
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            _target = param1;
            if(_loc4_ && Boolean(param1))
            {
            }
            §§goto(addr41);
         }
         addTween(param1,"alpha",param1.alpha,param2,"alpha");
         addr41:
         return true;
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            updateTweens(param1);
            if(_loc2_)
            {
            }
            §§goto(addr36);
         }
         if(!_ignoreVisible)
         {
            if(_loc2_)
            {
               §§goto(addr36);
            }
         }
         addr36:
         _target.visible = Boolean(_target.alpha != 0);
      }
   }
}

