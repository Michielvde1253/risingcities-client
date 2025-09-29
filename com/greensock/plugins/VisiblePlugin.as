package com.greensock.plugins
{
   import com.greensock.*;
   
   public class VisiblePlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         API = 1;
      }
      
      protected var _target:Object;
      
      protected var _initVal:Boolean;
      
      protected var _visible:Boolean;
      
      protected var _tween:TweenLite;
      
      public function VisiblePlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               this.propName = "visible";
               if(!_loc2_)
               {
                  this.overwriteProps = ["visible"];
               }
            }
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            _target = param1;
            if(_loc4_)
            {
               _tween = param3;
               if(_loc4_ || Boolean(this))
               {
                  _initVal = _target.visible;
                  if(_loc4_ || param2)
                  {
                     _visible = Boolean(param2);
                  }
               }
            }
         }
         return true;
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1 == 1);
            if(_loc3_)
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  addr79:
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     addr51:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        _target.visible = _visible;
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           addr92:
                        }
                     }
                  }
                  else
                  {
                     _target.visible = _initVal;
                  }
                  §§goto(addr96);
               }
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§pop();
                     if(_loc3_ || _loc2_)
                     {
                        addr76:
                        §§push(_tween.cachedTime == 0);
                     }
                     addr96:
                     return;
                  }
               }
               §§goto(addr79);
            }
            §§pop();
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr92);
         }
         §§push(_tween);
         if(!_loc2_)
         {
            §§push(§§pop().cachedDuration == _tween.cachedTime);
            if(_loc3_)
            {
               §§goto(addr51);
            }
            §§goto(addr79);
         }
         §§goto(addr76);
      }
   }
}

