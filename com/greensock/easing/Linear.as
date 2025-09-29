package com.greensock.easing
{
   public class Linear
   {
      public static const power:uint = 0;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         power = 0;
      }
      
      public function Linear()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(param3);
         if(!(_loc6_ && Linear))
         {
            §§push(param1);
            if(!_loc6_)
            {
               addr62:
               §§push(§§pop() * §§pop());
               if(_loc5_ || Linear)
               {
                  §§push(param4);
                  if(_loc5_ || Boolean(param3))
                  {
                  }
                  addr63:
                  §§push(§§pop() + §§pop());
               }
               §§goto(addr63);
               §§push(param2);
            }
            §§push(§§pop() / §§pop());
            if(_loc5_ || Boolean(param1))
            {
               §§goto(addr62);
            }
         }
         return §§pop();
      }
      
      public static function easeIn(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(param3);
         if(_loc5_ || Boolean(param3))
         {
            §§push(param1);
            if(!(_loc6_ && Boolean(param3)))
            {
               §§push(§§pop() * §§pop());
               if(_loc5_)
               {
                  §§push(param4);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(§§pop() / §§pop());
                     if(_loc6_)
                     {
                     }
                     §§goto(addr52);
                  }
               }
            }
            addr51:
            addr52:
            return §§pop();
            §§push(§§pop() + §§pop());
         }
         §§goto(addr51);
         §§push(param2);
      }
      
      public static function easeNone(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param3);
         if(_loc6_ || Linear)
         {
            §§goto(addr53);
         }
         §§push(param4);
         if(!_loc5_)
         {
            §§push(§§pop() / §§pop());
            if(!_loc5_)
            {
               §§goto(addr51);
            }
            §§goto(addr53);
         }
         addr53:
         §§push(param1);
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(§§pop() * §§pop());
            if(_loc5_ && Linear)
            {
            }
            addr51:
            §§push(param2);
         }
         return §§pop() + §§pop();
      }
      
      public static function easeInOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param3);
         if(!(_loc5_ && Linear))
         {
            §§push(param1);
            if(!(_loc5_ && Linear))
            {
               §§push(§§pop() * §§pop());
               if(_loc6_ || Boolean(param3))
               {
                  §§push(param4);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr53);
               }
            }
            §§push(§§pop() / §§pop());
            if(_loc6_)
            {
            }
            §§goto(addr53);
         }
         addr53:
         param2;
         return §§pop() + §§pop();
      }
   }
}

