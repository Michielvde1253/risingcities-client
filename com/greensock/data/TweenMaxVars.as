package com.greensock.data
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.motionPaths.MotionPath;
   import flash.display.Stage;
   import flash.geom.Point;
   
   public class TweenMaxVars
   {
      public static const version:Number = 5.14;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         version = 5.14;
      }
      
      protected var _vars:Object;
      
      public function TweenMaxVars(param1:Object = null)
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:String = null;
         if(!_loc5_)
         {
            super();
            if(_loc6_)
            {
               _vars = {};
               if(_loc5_ && Boolean(param1))
               {
               }
            }
            §§goto(addr43);
         }
         if(param1 != null)
         {
            addr43:
            for(_loc2_ in param1)
            {
               if(_loc6_)
               {
                  _vars[_loc2_] = param1[_loc2_];
               }
            }
            if(_loc6_)
            {
               addr76:
               if(TweenMax.version < 11.4)
               {
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr85);
            }
            trace("WARNING: it is suggested that you update to at least version 11.4 of TweenMax in order for TweenMaxVars to work properly. http://www.greensock.com/tweenmax/");
            addr85:
            return;
         }
         §§goto(addr76);
      }
      
      public function roundProps(param1:Array) : TweenMaxVars
      {
         return _set("roundProps",param1,true);
      }
      
      public function delay(param1:Number) : TweenMaxVars
      {
         return _set("delay",param1);
      }
      
      public function frameLabel(param1:String) : TweenMaxVars
      {
         return _set("frameLabel",param1,true);
      }
      
      public function onUpdate(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            _set("onUpdateParams",param2);
         }
         return _set("onUpdate",param1);
      }
      
      public function setSize(param1:Number = NaN, param2:Number = NaN) : TweenMaxVars
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Object = {};
         if(!(_loc5_ && Boolean(param1)))
         {
            if(!isNaN(param1))
            {
               if(!_loc5_)
               {
                  _loc3_.width = param1;
                  if(_loc5_)
                  {
                  }
               }
               addr54:
               _loc3_.height = param2;
            }
            if(!isNaN(param2))
            {
               if(!_loc5_)
               {
                  §§goto(addr54);
               }
            }
         }
         return _set("setSize",_loc3_,true);
      }
      
      public function onCompleteListener(param1:Function) : TweenMaxVars
      {
         return _set("onCompleteListener",param1);
      }
      
      public function useFrames(param1:Boolean) : TweenMaxVars
      {
         return _set("useFrames",param1,false);
      }
      
      public function transformAroundCenter(param1:Object) : TweenMaxVars
      {
         return _set("transformAroundCenter",param1,true);
      }
      
      public function onInit(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            _set("onInitParams",param2);
         }
         return _set("onInit",param1);
      }
      
      public function overwrite(param1:int) : TweenMaxVars
      {
         return _set("overwrite",param1,false);
      }
      
      public function quaternions(param1:Object) : TweenMaxVars
      {
         return _set("quaternions",param1,true);
      }
      
      public function onStartListener(param1:Function) : TweenMaxVars
      {
         return _set("onStartListener",param1);
      }
      
      public function frameForward(param1:int) : TweenMaxVars
      {
         return _set("frameForward",param1,true);
      }
      
      public function bevelFilter(param1:Number = 4, param2:Number = 45, param3:uint = 16777215, param4:Number = 0.5, param5:uint = 0, param6:Number = 0.5, param7:Number = 4, param8:Number = 4, param9:Number = 1, param10:int = 2, param11:Boolean = false, param12:Boolean = false, param13:int = -1) : TweenMaxVars
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc14_:Object = {
            "distance":param1,
            "angle":param2,
            "highlightColor":param3,
            "highlightAlpha":param4,
            "shadowColor":param5,
            "shadowAlpha":param6,
            "blurX":param7,
            "blurY":param8,
            "strength":param9,
            "quality":param10,
            "addFilter":param12,
            "remove":param11
         };
         if(!_loc15_)
         {
            if(param13 > -1)
            {
               if(_loc16_ || Boolean(param3))
               {
               }
            }
            §§goto(addr70);
         }
         _loc14_.index = param13;
         addr70:
         return _set("bevelFilter",_loc14_,true);
      }
      
      public function shortRotation(param1:Object) : TweenMaxVars
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            §§push(typeof param1);
            if(!_loc2_)
            {
               if(§§pop() == "number")
               {
               }
               §§goto(addr39);
            }
            §§goto(addr35);
         }
         addr35:
         param1 = {(§§pop()):param1};
         addr39:
         "rotation";
         return _set("shortRotation",param1,true);
      }
      
      public function repeat(param1:int) : TweenMaxVars
      {
         return _set("repeat",param1);
      }
      
      public function colorMatrixFilter(param1:uint = 16777215, param2:Number = 1, param3:Number = 1, param4:Number = 1, param5:Number = 1, param6:Number = 0, param7:Number = -1, param8:Boolean = false, param9:Boolean = false, param10:int = -1) : TweenMaxVars
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc11_:Object = {
            "saturation":param3,
            "contrast":param4,
            "brightness":param5,
            "hue":param6,
            "addFilter":param9,
            "remove":param8
         };
         if(_loc12_)
         {
            if(param1 != 16777215)
            {
               if(!_loc13_)
               {
                  _loc11_.colorize = param1;
                  if(_loc12_ || Boolean(this))
                  {
                     _loc11_.amount = param2;
                     if(_loc13_)
                     {
                     }
                     §§goto(addr87);
                  }
               }
            }
            if(param7 > -1)
            {
               if(!(_loc13_ && Boolean(param3)))
               {
                  _loc11_.threshold = param7;
                  if(_loc12_)
                  {
                  }
               }
               §§goto(addr87);
            }
            if(param10 > -1)
            {
               if(_loc12_)
               {
               }
            }
            §§goto(addr87);
         }
         _loc11_.index = param10;
         addr87:
         return _set("colorMatrixFilter",_loc11_,true);
      }
      
      public function soundTransform(param1:Number = 1, param2:Number = 0, param3:Number = 1, param4:Number = 0, param5:Number = 0, param6:Number = 1) : TweenMaxVars
      {
         return _set("soundTransform",{
            "volume":param1,
            "pan":param2,
            "leftToLeft":param3,
            "leftToRight":param4,
            "rightToLeft":param5,
            "rightToRight":param6
         },true);
      }
      
      public function orientToBezier(param1:Object = null) : TweenMaxVars
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§findproperty(_set));
         §§push("orientToBezier");
         if(_loc2_ || _loc3_)
         {
            §§goto(addr37);
         }
         addr37:
         if(param1 != null)
         {
            §§push(param1);
         }
         true;
         return §§pop()._set(§§pop(),§§pop(),false);
      }
      
      public function stageQuality(param1:Stage, param2:String = "medium", param3:String = null) : TweenMaxVars
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(param3);
            if(_loc4_)
            {
               if(§§pop() == null)
               {
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr33);
            }
            §§goto(addr32);
         }
         addr32:
         param3 = §§pop();
         addr33:
         param1.quality;
         return _set("stageQuality",{
            "stage":param1,
            "during":param2,
            "after":param3
         },true);
      }
      
      protected function _set(param1:String, param2:*, param3:Boolean = false) : TweenMaxVars
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            if(param2 == null)
            {
               if(_loc5_)
               {
               }
               addr58:
               §§push(param3);
               if(!(_loc4_ && Boolean(this)))
               {
                  addr66:
                  §§push(§§pop());
                  if(_loc5_)
                  {
                  }
                  §§goto(addr95);
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§pop();
                     if(_loc5_)
                     {
                        §§push(param1 in TweenLite.plugins);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(!§§pop());
                        }
                     }
                  }
               }
               addr95:
               if(§§pop())
               {
                  if(_loc4_ && param3)
                  {
                  }
               }
               return this;
               addr39:
            }
            else
            {
               _vars[param1] = param2;
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr58);
               }
            }
            addr103:
            trace("WARNING: you must activate() the " + param1 + " plugin in order for the feature to work in TweenMax. See http://www.greensock.com/tweenlite/#plugins for details.");
            §§goto(addr95);
         }
         §§push(delete _vars[param1]);
         if(_loc5_)
         {
            §§pop();
            if(_loc5_ || param3)
            {
               §§goto(addr39);
            }
            §§goto(addr103);
         }
         §§goto(addr66);
      }
      
      public function runBackwards(param1:Boolean) : TweenMaxVars
      {
         return _set("runBackwards",param1,false);
      }
      
      public function removeTint(param1:Boolean = true) : TweenMaxVars
      {
         return _set("removeTint",param1,true);
      }
      
      public function immediateRender(param1:Boolean) : TweenMaxVars
      {
         return _set("immediateRender",param1,false);
      }
      
      public function repeatDelay(param1:Number) : TweenMaxVars
      {
         return _set("repeatDelay",param1);
      }
      
      public function volume(param1:Number) : TweenMaxVars
      {
         return _set("volume",param1,true);
      }
      
      public function data(param1:*) : TweenMaxVars
      {
         return _set("data",param1);
      }
      
      public function yoyo(param1:Boolean) : TweenMaxVars
      {
         return _set("yoyo",param1);
      }
      
      public function paused(param1:Boolean) : TweenMaxVars
      {
         return _set("paused",param1,false);
      }
      
      public function onReverseCompleteListener(param1:Function) : TweenMaxVars
      {
         return _set("onReverseCompleteListener",param1);
      }
      
      public function throwProps(param1:Object) : TweenMaxVars
      {
         return _set("throwProps",param1,true);
      }
      
      public function startAt(param1:TweenMaxVars) : TweenMaxVars
      {
         return _set("startAt",param1.vars);
      }
      
      public function circlePath2D(param1:MotionPath, param2:Number, param3:Number, param4:Boolean = false, param5:String = "clockwise", param6:uint = 0, param7:Number = 0, param8:Boolean = false) : TweenMaxVars
      {
         return _set("circlePath2D",{
            "path":param1,
            "startAngle":param2,
            "endAngle":param3,
            "autoRotate":param4,
            "direction":param5,
            "extraRevolutions":param6,
            "rotationOffset":param7,
            "useRadians":param8
         },true);
      }
      
      public function transformAroundPoint(param1:Point, param2:Object) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            param2.point = param1;
         }
         return _set("transformAroundPoint",param2,true);
      }
      
      public function onComplete(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            _set("onCompleteParams",param2);
         }
         return _set("onComplete",param1);
      }
      
      public function get vars() : Object
      {
         return _vars;
      }
      
      public function motionBlur(param1:Number = 1, param2:Boolean = false, param3:int = 2, param4:int = 10) : TweenMaxVars
      {
         return _set("motionBlur",{
            "strength":param1,
            "fastMode":param2,
            "quality":param3,
            "padding":param4
         },true);
      }
      
      public function endArray(param1:Array) : TweenMaxVars
      {
         return _set("endArray",param1,true);
      }
      
      public function blurFilter(param1:Number, param2:Number, param3:int = 2, param4:Boolean = false, param5:Boolean = false, param6:int = -1) : TweenMaxVars
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc7_:Object = {
            "blurX":param1,
            "blurY":param2,
            "quality":param3,
            "addFilter":param5,
            "remove":param4
         };
         if(!_loc9_)
         {
            if(param6 > -1)
            {
               if(_loc8_)
               {
               }
            }
            §§goto(addr43);
         }
         _loc7_.index = param6;
         addr43:
         return _set("blurFilter",_loc7_,true);
      }
      
      public function reversed(param1:Boolean) : TweenMaxVars
      {
         return _set("reversed",param1);
      }
      
      public function onStart(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            _set("onStartParams",param2);
         }
         return _set("onStart",param1);
      }
      
      public function dropShadowFilter(param1:Number = 4, param2:Number = 4, param3:Number = 4, param4:Number = 1, param5:Number = 45, param6:uint = 0, param7:Number = 2, param8:Boolean = false, param9:Boolean = false, param10:Boolean = false, param11:uint = 2, param12:Boolean = false, param13:Boolean = false, param14:int = -1) : TweenMaxVars
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc15_:Object = {
            "distance":param1,
            "blurX":param2,
            "blurY":param3,
            "alpha":param4,
            "angle":param5,
            "color":param6,
            "strength":param7,
            "inner":param8,
            "knockout":param9,
            "hideObject":param10,
            "quality":param11,
            "addFilter":param13,
            "remove":param12
         };
         if(!_loc16_)
         {
            if(param14 > -1)
            {
               if(_loc17_)
               {
                  _loc15_.index = param14;
               }
            }
         }
         return _set("dropShadowFilter",_loc15_,true);
      }
      
      public function colorTransform(param1:Number = NaN, param2:Number = NaN, param3:Number = NaN, param4:Number = NaN, param5:Number = NaN, param6:Number = NaN, param7:Number = NaN, param8:Number = NaN, param9:Number = NaN, param10:Number = NaN, param11:Number = NaN, param12:Number = NaN) : TweenMaxVars
      {
         var _loc17_:Boolean = true;
         var _loc18_:Boolean = false;
         var _loc14_:String = null;
         §§push("tint");
         §§push(param1);
         §§push("tintAmount");
         if(_loc17_)
         {
            §§goto(addr30);
         }
         addr30:
         if(!isNaN(param1))
         {
            §§push(param2);
         }
         var _loc13_:Object = null;
         for(_loc14_ in _loc13_)
         {
            if(_loc17_)
            {
               if(isNaN(_loc13_[_loc14_]))
               {
                  if(!_loc18_)
                  {
                     delete _loc13_[_loc14_];
                  }
               }
            }
         }
         NaN;
         return _set("colorTransform",_loc13_,true);
      }
      
      public function transformMatrix(param1:Object) : TweenMaxVars
      {
         return _set("transformMatrix",param1,true);
      }
      
      public function scrollRect(param1:Object) : TweenMaxVars
      {
         return _set("scrollRect",param1,true);
      }
      
      public function physics2D(param1:Number, param2:Number, param3:Number = 0, param4:Number = 90, param5:Number = 0) : TweenMaxVars
      {
         return _set("physics2D",{
            "velocity":param1,
            "angle":param2,
            "acceleration":param3,
            "accelerationAngle":param4,
            "friction":param5
         },true);
      }
      
      public function onRepeat(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            _set("onRepeatParams",param2);
         }
         return _set("onRepeat",param1);
      }
      
      public function onReverseComplete(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            _set("onReverseCompleteParams",param2);
         }
         return _set("onReverseComplete",param1);
      }
      
      public function bezier(param1:Array) : TweenMaxVars
      {
         return _set("bezier",param1,true);
      }
      
      public function get isGSVars() : Boolean
      {
         return true;
      }
      
      public function prop(param1:String, param2:Number, param3:Boolean = false) : TweenMaxVars
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(§§findproperty(_set));
         §§push(param1);
         if(!_loc4_)
         {
            §§goto(addr27);
         }
         addr27:
         if(!param3)
         {
            §§push(param2);
         }
         String(param2);
         return §§pop()._set(§§pop(),§§pop());
      }
      
      public function glowFilter(param1:Number = 10, param2:Number = 10, param3:uint = 16777215, param4:Number = 1, param5:Number = 2, param6:Boolean = false, param7:Boolean = false, param8:uint = 2, param9:Boolean = false, param10:Boolean = false, param11:int = -1) : TweenMaxVars
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc12_:Object = {
            "blurX":param1,
            "blurY":param2,
            "color":param3,
            "alpha":param4,
            "strength":param5,
            "inner":param6,
            "knockout":param7,
            "quality":param8,
            "addFilter":param10,
            "remove":param9
         };
         if(!_loc14_)
         {
            if(param11 > -1)
            {
               if(_loc14_)
               {
               }
            }
            §§goto(addr60);
         }
         _loc12_.index = param11;
         addr60:
         return _set("glowFilter",_loc12_,true);
      }
      
      public function bezierThrough(param1:Array) : TweenMaxVars
      {
         return _set("bezierThrough",param1,true);
      }
      
      public function physicsProps(param1:Object) : TweenMaxVars
      {
         return _set("physicsProps",param1,true);
      }
      
      public function onUpdateListener(param1:Function) : TweenMaxVars
      {
         return _set("onUpdateListener",param1);
      }
      
      public function frame(param1:int, param2:Boolean = false) : TweenMaxVars
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§findproperty(_set));
         §§push("frame");
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr38);
         }
         addr38:
         if(!param2)
         {
            §§push(param1);
         }
         String(param1);
         return §§pop()._set(§§pop(),§§pop(),true);
      }
      
      public function ease(param1:Function, param2:Array = null) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            _set("easeParams",param2);
         }
         return _set("ease",param1);
      }
      
      public function autoAlpha(param1:Number) : TweenMaxVars
      {
         return _set("autoAlpha",param1,true);
      }
      
      public function frameBackward(param1:int) : TweenMaxVars
      {
         return _set("frameBackward",param1,true);
      }
      
      public function dynamicProps(param1:Object, param2:Object = null) : TweenMaxVars
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(param2 != null)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr36);
         }
         param1.params = param2;
         addr36:
         return _set("dynamicProps",param1,true);
      }
      
      public function hexColors(param1:Object) : TweenMaxVars
      {
         return _set("hexColors",param1,true);
      }
      
      public function visible(param1:Boolean) : TweenMaxVars
      {
         return _set("visible",param1,true);
      }
      
      public function tint(param1:uint) : TweenMaxVars
      {
         return _set("tint",param1,true);
      }
      
      public function timeScale(param1:Number) : TweenMaxVars
      {
         return _set("timeScale",param1,false);
      }
   }
}

