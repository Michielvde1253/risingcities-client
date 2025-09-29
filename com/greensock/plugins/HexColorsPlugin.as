package com.greensock.plugins
{
   import com.greensock.*;
   
   public class HexColorsPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         API = 1;
      }
      
      protected var _colors:Array;
      
      public function HexColorsPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               this.propName = "hexColors";
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
            this.overwriteProps = [];
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr49);
         }
         _colors = [];
         addr49:
      }
      
      override public function killProps(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = int(_colors.length - 1);
         while(true)
         {
            §§push(_loc2_);
            while(true)
            {
               if(§§pop() <= -1)
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     break;
                  }
                  return;
               }
               §§goto(addr89);
            }
            super.killProps(param1);
            addr89:
            if(param1[_colors[_loc2_][1]] != undefined)
            {
               if(_loc3_)
               {
                  continue;
               }
               _colors.splice(_loc2_,1);
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§push(_loc2_);
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop() - 1);
               if(_loc3_ && Boolean(param1))
               {
                  continue loop1;
               }
            }
            _loc2_ = §§pop();
            if(!_loc4_)
            {
               break loop1;
            }
            continue;
         }
      }
      
      public function initColor(param1:Object, param2:String, param3:uint, param4:uint) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:Number = NaN;
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(param3);
            if(_loc8_ || Boolean(param1))
            {
               §§goto(addr159);
            }
            §§push(8);
            if(!_loc9_)
            {
               §§push(§§pop() >> §§pop());
               if(!_loc9_)
               {
                  §§push(§§pop() & 0xFF);
                  if(!(_loc9_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc8_ || Boolean(param3))
                     {
                        §§goto(addr101);
                     }
                     §§goto(addr108);
                  }
               }
               §§goto(addr108);
            }
            §§goto(addr106);
         }
         _colors[_colors.length] = [param1,param2,_loc5_,(param4 >> 16) - _loc5_,_loc6_,(param4 >> 8 & 0xFF) - _loc6_,_loc7_,(param4 & 0xFF) - _loc7_];
         if(!_loc9_)
         {
            §§goto(addr101);
         }
         addr159:
         if(§§pop() != param4)
         {
            if(_loc8_ || Boolean(param3))
            {
               §§push(param3);
               if(_loc8_)
               {
                  §§push(16);
                  if(!_loc9_)
                  {
                     §§push(§§pop() >> §§pop());
                     if(_loc8_)
                     {
                        addr101:
                        §§push(§§pop());
                        if(!_loc9_)
                        {
                           _loc5_ = §§pop();
                           addr104:
                           if(!(_loc9_ && Boolean(this)))
                           {
                              §§push(param3);
                              if(_loc9_ && Boolean(param3))
                              {
                              }
                              addr105:
                              §§push(255);
                           }
                           §§goto(addr105);
                           §§push(param3);
                        }
                        _loc6_ = §§pop();
                        if(_loc8_)
                        {
                           §§goto(addr104);
                        }
                        addr152:
                        this.overwriteProps[this.overwriteProps.length] = param2;
                     }
                     addr108:
                     _loc7_ = §§pop();
                     addr107:
                     if(_loc9_ && Boolean(param1))
                     {
                     }
                     §§goto(addr152);
                  }
                  addr106:
                  §§goto(addr107);
                  §§push(§§pop() & §§pop());
               }
            }
         }
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Array = null;
         var _loc2_:* = int(_colors.length);
         while(true)
         {
            §§push(_loc2_);
            if(!_loc5_)
            {
               §§push(§§pop() - 1);
               if(_loc5_)
               {
               }
               addr106:
               if(§§pop() <= -1)
               {
                  break;
               }
               _loc3_ = _colors[_loc2_];
               if(_loc4_)
               {
                  _loc3_[0][_loc3_[1]] = _loc3_[2] + param1 * _loc3_[3] << 16 | _loc3_[4] + param1 * _loc3_[5] << 8 | _loc3_[6] + param1 * _loc3_[7];
               }
               continue;
            }
            §§push(§§pop());
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(§§pop());
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc2_ = §§pop();
                  §§goto(addr106);
               }
            }
            §§goto(addr106);
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:String = null;
         for(_loc4_ in param2)
         {
            if(_loc7_ || Boolean(this))
            {
               initColor(param1,_loc4_,uint(param1[_loc4_]),uint(param2[_loc4_]));
            }
         }
         return true;
      }
   }
}

