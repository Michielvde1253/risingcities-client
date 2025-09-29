package com.baseoneonline.flash.geom
{
   public class IntPoint
   {
      public var x:int;
      
      public var y:int;
      
      public var weight:int;
      
      public function IntPoint(param1:int = 0, param2:int = 0)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super();
            if(_loc4_ || Boolean(param2))
            {
               this.x = param1;
               if(_loc4_)
               {
               }
               §§goto(addr40);
            }
         }
         this.y = param2;
         addr40:
      }
      
      public function add(param1:IntPoint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.x += param1.x;
            if(_loc2_)
            {
               this.y += param1.y;
            }
         }
      }
      
      public function addNew(param1:IntPoint) : IntPoint
      {
         return new IntPoint(this.x + param1.x,this.y + param1.y);
      }
      
      public function toString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push("IntPoint(");
         if(_loc1_ || _loc2_)
         {
            §§push(this.x);
            if(_loc1_ || _loc2_)
            {
               §§push(§§pop() + §§pop());
               if(_loc1_)
               {
                  §§goto(addr70);
               }
            }
            §§goto(addr65);
         }
         addr65:
         §§push(§§pop() + §§pop());
         if(_loc1_)
         {
            §§goto(addr68);
         }
         addr70:
         §§push(", ");
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() + §§pop());
            if(_loc1_ || Boolean(this))
            {
            }
            addr68:
            §§push(")");
         }
         this.y;
         return §§pop() + §§pop();
      }
   }
}

