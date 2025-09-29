package com.greensock.plugins
{
   import com.greensock.*;
   import com.greensock.core.*;
   import flash.display.*;
   import flash.geom.ColorTransform;
   import flash.geom.Transform;
   
   public class TintPlugin extends TweenPlugin
   {
      protected static var _props:Array;
      
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         API = 1;
         if(!(_loc1_ && _loc1_))
         {
            _props = ["redMultiplier","greenMultiplier","blueMultiplier","alphaMultiplier","redOffset","greenOffset","blueOffset","alphaOffset"];
         }
      }
      
      protected var _transform:Transform;
      
      public function TintPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               this.propName = "tint";
               if(_loc1_)
               {
               }
            }
            §§goto(addr45);
         }
         this.overwriteProps = ["tint"];
         addr45:
      }
      
      public function init(param1:ColorTransform, param2:ColorTransform) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:String = null;
         var _loc3_:* = int(_props.length);
         var _loc5_:int = int(_tweens.length);
         while(true)
         {
            §§push(_loc3_);
            if(!_loc7_)
            {
               §§push(§§pop());
               if(_loc8_)
               {
                  §§push(§§pop() - 1);
               }
               _loc3_ = §§pop();
            }
            if(!§§pop())
            {
               break;
            }
            _loc4_ = _props[_loc3_];
            if(!_loc7_)
            {
               if(param1[_loc4_] != param2[_loc4_])
               {
                  if(_loc7_)
                  {
                     break;
                  }
                  var _loc6_:*;
                  _tweens[_loc6_ = _loc5_++] = new PropTween(param1,_loc4_,param1[_loc4_],param2[_loc4_] - param1[_loc4_],"tint",false);
                  if(!_loc8_)
                  {
                     break;
                  }
               }
            }
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_)
         {
            §§push(param1 is DisplayObject);
            if(!_loc7_)
            {
               if(!§§pop())
               {
                  if(!_loc7_)
                  {
                     return false;
                  }
               }
            }
         }
         var _loc4_:ColorTransform = new ColorTransform();
         if(_loc6_)
         {
            §§push(param2 == null);
            if(_loc6_ || param2)
            {
               §§push(!§§pop());
               if(_loc7_ && Boolean(param1))
               {
               }
               addr53:
               §§pop();
               if(!(_loc7_ && Boolean(this)))
               {
                  §§goto(addr81);
               }
            }
            if(§§pop())
            {
               if(_loc6_)
               {
                  §§goto(addr53);
               }
               §§goto(addr80);
            }
            §§goto(addr81);
         }
         _loc4_.color = uint(param2);
         if(_loc6_)
         {
            addr81:
            §§push(param3.vars.removeTint == true);
            if(!(_loc7_ && Boolean(this)))
            {
               addr80:
               §§push(!§§pop());
            }
            if(§§pop())
            {
               if(_loc7_ && Boolean(this))
               {
               }
               §§goto(addr102);
            }
            _transform = DisplayObject(param1).transform;
            §§goto(addr102);
         }
         addr102:
         var _loc5_:ColorTransform = _transform.colorTransform;
         if(!(_loc7_ && Boolean(param3)))
         {
            _loc4_.alphaMultiplier = _loc5_.alphaMultiplier;
            if(_loc6_)
            {
               _loc4_.alphaOffset = _loc5_.alphaOffset;
               if(_loc6_)
               {
               }
               §§goto(addr136);
            }
         }
         init(_loc5_,_loc4_);
         addr136:
         return true;
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ColorTransform = null;
         var _loc3_:PropTween = null;
         var _loc4_:* = 0;
         if(_loc5_ || Boolean(this))
         {
            if(!_transform)
            {
            }
            §§goto(addr119);
         }
         _loc2_ = _transform.colorTransform;
         if(_loc5_)
         {
            _loc4_ = int(_tweens.length);
         }
         while(true)
         {
            §§push(_loc4_);
            if(_loc5_ || Boolean(this))
            {
               §§push(§§pop() - 1);
               if(_loc6_ && Boolean(this))
               {
               }
               addr108:
               if(§§pop() <= -1)
               {
                  break;
               }
               _loc3_ = _tweens[_loc4_];
               if(!_loc6_)
               {
                  _loc2_[_loc3_.property] = _loc3_.start + _loc3_.change * param1;
               }
               continue;
            }
            §§push(§§pop());
            if(!(_loc6_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(_loc6_ && Boolean(this))
               {
               }
               §§goto(addr108);
            }
            _loc4_ = §§pop();
            §§goto(addr108);
         }
         if(_loc5_ || Boolean(this))
         {
            _transform.colorTransform = _loc2_;
         }
         addr119:
      }
   }
}

