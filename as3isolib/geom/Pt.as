package as3isolib.geom
{
   import flash.geom.Point;
   
   public class Pt extends Point
   {
      public var z:Number = 0;
      
      public function Pt(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            super();
            if(_loc5_ || Boolean(param2))
            {
               this.x = param1;
               if(_loc5_ || Boolean(param2))
               {
                  this.y = param2;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            this.z = param3;
         }
      }
      
      public static function distance(param1:Pt, param2:Pt) : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         §§push(param2.x - param1.x);
         if(_loc6_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(param2.y - param1.y);
         if(!_loc7_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(param2.z);
         if(_loc6_ || Boolean(param1))
         {
            §§push(§§pop() - param1.z);
            if(_loc6_ || Boolean(param2))
            {
               §§push(§§pop());
            }
         }
         var _loc5_:* = §§pop();
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_ + _loc5_ * _loc5_);
      }
      
      public static function theta(param1:Pt, param2:Pt) : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         §§push(param2.x - param1.x);
         if(_loc6_ || Boolean(param2))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(param2.y - param1.y);
         if(!(_loc7_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         var _loc5_:* = Math.atan(_loc4_ / _loc3_);
         if(_loc6_)
         {
            §§push(_loc3_);
            if(!(_loc7_ && Boolean(param1)))
            {
               §§push(0);
               if(_loc6_ || Pt)
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc6_)
                     {
                        §§push(_loc5_);
                        if(!(_loc7_ && Pt))
                        {
                           §§push(§§pop() + Math.PI);
                           if(_loc6_ || Pt)
                           {
                              _loc5_ = §§pop();
                              if(_loc6_)
                              {
                              }
                           }
                           §§goto(addr132);
                        }
                     }
                     addr129:
                     §§push(_loc4_);
                     if(_loc6_)
                     {
                        §§goto(addr132);
                     }
                     addr147:
                     §§push(§§pop() + Math.PI * 2);
                     if(_loc6_)
                     {
                     }
                     _loc5_ = §§pop();
                     addr132:
                     §§goto(addr133);
                  }
                  §§push(_loc3_);
                  if(_loc6_)
                  {
                     §§push(0);
                     if(_loc6_)
                     {
                     }
                     addr133:
                     §§goto(addr141);
                  }
                  §§goto(addr147);
               }
               §§push(§§pop() >= §§pop());
               if(!(_loc7_ && Pt))
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(param2))
                     {
                        §§pop();
                        if(_loc6_ || _loc3_)
                        {
                           §§goto(addr129);
                        }
                     }
                  }
               }
               addr141:
               if(§§pop() < 0)
               {
                  if(_loc7_)
                  {
                  }
               }
               return _loc5_;
            }
            addr154:
            §§push(§§pop());
            if(!(_loc7_ && Boolean(param1)))
            {
               §§goto(addr129);
            }
            §§goto(addr132);
         }
         §§push(_loc5_);
         if(_loc6_)
         {
            §§goto(addr129);
         }
         §§goto(addr154);
      }
      
      public static function angle(param1:Pt, param2:Pt) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(theta(param1,param2));
         if(_loc4_)
         {
            §§push(§§pop() * 180);
            if(_loc4_ || _loc3_)
            {
            }
            §§goto(addr39);
         }
         addr39:
         §§pop() / Math.PI;
         return §§pop();
      }
      
      public static function polar(param1:Pt, param2:Number, param3:Number = 0) : Pt
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:Number = param1.x + Math.cos(param3) * param2;
         var _loc5_:Number = param1.y + Math.sin(param3) * param2;
         §§push(param1.z);
         if(!_loc8_)
         {
            §§push(§§pop());
         }
         var _loc6_:* = §§pop();
         return new Pt(_loc4_,_loc5_,_loc6_);
      }
      
      public static function interpolate(param1:Pt, param2:Pt, param3:Number) : Pt
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(_loc8_)
         {
            §§push(param3);
            if(_loc8_)
            {
               §§push(0);
               if(_loc8_)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(_loc8_ || Boolean(param3))
                     {
                        return param1;
                     }
                     addr48:
                     §§push(param2.x - param1.x);
                     if(_loc8_ || Boolean(param2))
                     {
                     }
                     addr75:
                     var _loc4_:Number = §§pop() + param1.x;
                     addr71:
                     §§push(param2.y - param1.y);
                     if(_loc8_)
                     {
                        §§push(§§pop() * param3);
                        if(!_loc7_)
                        {
                           §§push(§§pop() + param1.y);
                        }
                     }
                     var _loc5_:* = §§pop();
                     §§push(param2.z);
                     if(_loc8_ || Boolean(param3))
                     {
                        §§push(param1.z);
                        if(_loc8_)
                        {
                           §§push(§§pop() - §§pop());
                           if(_loc8_ || Boolean(param1))
                           {
                              §§push(param3);
                              if(_loc8_ || Boolean(param2))
                              {
                              }
                              addr133:
                              §§push(§§pop() + §§pop());
                              if(_loc8_ || Boolean(param3))
                              {
                              }
                              §§goto(addr142);
                           }
                           addr142:
                           var _loc6_:* = §§pop();
                           return new Pt(_loc4_,_loc5_,_loc6_);
                           §§push(§§pop());
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc8_)
                        {
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr133);
                     §§push(param1.z);
                  }
                  else
                  {
                     §§push(param3);
                     if(_loc8_ || Boolean(param2))
                     {
                     }
                  }
                  §§push(§§pop() * param3);
                  if(!_loc7_)
                  {
                     §§goto(addr71);
                  }
                  §§goto(addr75);
               }
               addr43:
               if(§§pop() >= §§pop())
               {
                  if(_loc8_)
                  {
                  }
               }
               §§goto(addr48);
            }
            §§goto(addr43);
            §§push(1);
         }
         return param2;
      }
      
      override public function get length() : Number
      {
         return Math.sqrt(x * x + y * y + this.z * this.z);
      }
      
      override public function clone() : Point
      {
         return new Pt(x,y,this.z);
      }
      
      override public function toString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push("x:");
         if(_loc1_)
         {
            §§push(§§pop() + x);
            if(!(_loc2_ && _loc1_))
            {
               §§push(" y:");
               if(!(_loc2_ && _loc1_))
               {
                  §§push(§§pop() + §§pop());
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  §§goto(addr66);
               }
               §§goto(addr60);
            }
         }
         §§push(§§pop() + y);
         if(_loc1_)
         {
            addr60:
            §§push(§§pop() + §§pop());
            if(_loc1_)
            {
               addr63:
               §§push(§§pop() + this.z);
            }
            addr66:
            return §§pop();
            §§push(" z:");
         }
         §§goto(addr63);
      }
   }
}

