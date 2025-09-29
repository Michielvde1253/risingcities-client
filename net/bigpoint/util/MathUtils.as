package net.bigpoint.util
{
   public class MathUtils
   {
      public function MathUtils()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      public static function randomInt(param1:int, param2:int) : int
      {
         return Math.floor(Math.random() * param2) + param1;
      }
      
      public static function roundTo5(param1:Number) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = NaN;
         if(_loc4_)
         {
            §§push(Math.floor(param1 * 100000) - Math.floor(param1) * 100000);
            if(_loc4_)
            {
               §§push(§§pop());
               if(_loc4_)
               {
                  _loc2_ = §§pop();
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(_loc2_);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                     }
                     §§goto(addr94);
                  }
                  addr62:
                  §§push(Math.floor(param1) + 0.5);
                  if(!(_loc3_ && MathUtils))
                  {
                     _loc2_ = §§pop();
                     if(_loc3_)
                     {
                     }
                  }
                  else
                  {
                     addr92:
                     _loc2_ = §§pop();
                  }
                  addr94:
                  return §§pop();
                  §§push(_loc2_);
               }
            }
            if(§§pop() >= 50000)
            {
               if(_loc4_)
               {
               }
               §§goto(addr62);
            }
            else
            {
               §§push(Math.floor(param1));
               if(_loc4_)
               {
                  §§goto(addr92);
               }
            }
            §§goto(addr94);
         }
         §§goto(addr62);
      }
      
      public static function roundTo(param1:Number, param2:int) : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(Math.round(param1 * Math.pow(10,param2)) / Math.pow(10,param2));
         if(_loc5_ || MathUtils)
         {
            §§push(§§pop());
         }
         return §§pop();
      }
      
      public static function randomSort(param1:Object, param2:Object) : int
      {
         return Math.round(Math.random() * 2) - 1;
      }
   }
}

