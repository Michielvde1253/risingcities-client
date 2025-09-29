package com.greensock.easing
{
   public class Sine
   {
      private static const _HALF_PI:Number;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _HALF_PI = Math.PI * 0.5;
      }
      
      public function Sine()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      public static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param3);
         if(!_loc5_)
         {
            §§push(§§pop() * Math.sin(param1 / param4 * _HALF_PI));
            if(!_loc5_)
            {
               §§push(§§pop() + param2);
            }
         }
         return §§pop();
      }
      
      public static function easeIn(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param3);
         if(!_loc5_)
         {
            §§push(-§§pop());
            if(_loc6_ || Boolean(param1))
            {
               §§push(§§pop() * Math.cos(param1 / param4 * _HALF_PI));
               if(_loc6_ || Boolean(param2))
               {
               }
            }
            addr67:
            return §§pop() + param2;
            addr65:
         }
         §§push(param3);
         if(_loc6_ || Boolean(param3))
         {
            §§push(§§pop() + §§pop());
            if(_loc6_)
            {
               §§goto(addr65);
            }
         }
         §§goto(addr67);
      }
      
      public static function easeInOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param3);
         if(_loc6_)
         {
            §§push(-§§pop());
            if(_loc6_ || Boolean(param2))
            {
               §§push(0.5);
               if(_loc6_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc5_)
                  {
                  }
                  §§goto(addr61);
               }
               addr60:
               addr61:
               return §§pop();
               §§push(§§pop() + §§pop());
            }
            §§push(Math.cos(Math.PI * param1 / param4) - 1);
            if(_loc6_)
            {
               §§push(§§pop() * §§pop());
               if(_loc5_)
               {
               }
               §§goto(addr61);
            }
         }
         §§goto(addr60);
         §§push(param2);
      }
   }
}

