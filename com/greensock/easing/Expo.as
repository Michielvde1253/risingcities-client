package com.greensock.easing
{
   public class Expo
   {
      public function Expo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!(_loc5_ && Expo))
         {
            §§push(param1);
            if(_loc6_ || Expo)
            {
               addr98:
               §§push(param4);
               if(!_loc5_)
               {
                  if(§§pop() != §§pop())
                  {
                     §§push(param3);
                     if(_loc6_)
                     {
                        addr66:
                        §§push(-Math.pow(2,-10 * param1 / param4));
                        if(!(_loc5_ && Boolean(param2)))
                        {
                           §§push(§§pop() + 1);
                           if(_loc5_ && Boolean(param2))
                           {
                           }
                           §§goto(addr107);
                        }
                     }
                  }
                  addr106:
                  addr107:
                  §§push(§§pop() + §§pop());
                  if(_loc6_)
                  {
                     addr110:
                     §§push(§§pop());
                  }
                  return §§pop();
                  §§push(param2);
               }
               §§push(§§pop() * §§pop());
               if(_loc6_ || Expo)
               {
                  §§goto(addr106);
               }
               §§goto(addr107);
            }
            addr62:
            §§goto(addr107);
         }
         §§push(param2);
         if(_loc6_)
         {
            §§push(param3);
            if(_loc6_ || Boolean(param3))
            {
               §§push(§§pop() + §§pop());
               if(!_loc6_)
               {
                  §§goto(addr66);
               }
               §§goto(addr107);
            }
            §§goto(addr98);
         }
         §§push(§§pop());
         if(!(_loc5_ && Boolean(param3)))
         {
            §§goto(addr62);
         }
         else
         {
            §§goto(addr110);
         }
      }
      
      public static function easeIn(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_)
         {
            §§push(param1);
            if(!(_loc5_ && Boolean(param1)))
            {
               if(§§pop() != 0)
               {
                  §§push(param3);
                  if(_loc5_)
                  {
                  }
               }
               addr92:
               return §§pop();
               addr91:
            }
            addr53:
            §§push(§§pop() * Math.pow(2,10 * (param1 / param4 - 1)));
            if(!_loc5_)
            {
               §§push(param2);
               if(!_loc5_)
               {
                  §§push(§§pop() + §§pop());
                  if(_loc6_)
                  {
                     addr78:
                     §§push(param3);
                     if(_loc6_ || Expo)
                     {
                     }
                     addr88:
                     §§push(§§pop() - §§pop());
                     if(_loc6_)
                     {
                        §§goto(addr91);
                     }
                  }
               }
               §§goto(addr88);
               §§push(§§pop() * 0.001);
            }
            §§goto(addr92);
         }
         §§push(param2);
         if(_loc6_ || Boolean(param3))
         {
            §§push(§§pop());
            if(_loc5_ && Boolean(param1))
            {
               §§goto(addr78);
            }
         }
         else
         {
            §§goto(addr53);
         }
         §§goto(addr92);
      }
      
      public static function easeInOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_)
         {
            §§push(param1);
            if(_loc7_)
            {
               §§push(0);
               if(!_loc6_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc7_ || Boolean(param1))
                     {
                        §§push(param2);
                        if(_loc7_)
                        {
                           return §§pop();
                        }
                        §§goto(addr129);
                     }
                     else
                     {
                        addr62:
                        §§push(param1);
                        if(_loc7_ || Boolean(param2))
                        {
                           §§goto(addr70);
                        }
                     }
                     addr159:
                     §§push(0.5);
                     if(_loc7_ || Expo)
                     {
                        §§goto(addr167);
                     }
                     §§goto(addr194);
                  }
                  §§goto(addr204);
               }
               §§goto(addr117);
            }
            addr117:
            if(§§pop() < §§pop())
            {
               if(!_loc6_)
               {
                  addr120:
                  §§push(param3);
                  if(_loc7_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr202);
               }
               §§goto(addr204);
            }
            §§push(param3);
            if(!(_loc6_ && Boolean(param3)))
            {
               §§goto(addr159);
            }
            addr204:
            return §§pop();
            §§push(1);
         }
         §§push(param1);
         if(_loc7_)
         {
            §§push(param4);
            if(!_loc6_)
            {
               if(§§pop() == §§pop())
               {
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(param2);
                     if(!_loc6_)
                     {
                        §§push(param3);
                        if(_loc7_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!_loc6_)
                           {
                              return §§pop();
                           }
                           addr70:
                           §§push(param4);
                           if(_loc7_ || Expo)
                           {
                              addr78:
                              §§push(§§pop() * 0.5);
                              if(!_loc6_)
                              {
                                 addr82:
                                 §§push(§§pop() / §§pop());
                                 if(_loc7_ || Boolean(param1))
                                 {
                                    §§push(§§pop());
                                    if(_loc7_)
                                    {
                                       var _loc5_:* = §§pop();
                                       if(!(_loc6_ && Boolean(param2)))
                                       {
                                          §§push(§§pop());
                                          if(_loc6_)
                                          {
                                          }
                                          addr113:
                                          if(_loc6_)
                                          {
                                          }
                                          §§push(0.5);
                                          if(_loc7_)
                                          {
                                          }
                                          §§goto(addr194);
                                       }
                                       param1 = §§pop();
                                       §§goto(addr113);
                                       §§push(_loc5_);
                                    }
                                    §§goto(addr167);
                                 }
                              }
                           }
                           §§push(§§pop() * §§pop());
                           if(!_loc6_)
                           {
                              §§goto(addr129);
                           }
                           addr129:
                           §§push(§§pop() * Math.pow(2,10 * (param1 - 1)));
                           if(_loc7_)
                           {
                              §§push(param2);
                              if(_loc7_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc6_ && Boolean(param1))
                                 {
                                 }
                              }
                              addr167:
                              §§push(§§pop() * §§pop());
                              if(_loc7_)
                              {
                                 §§push(-Math.pow(2,-10 * --param1));
                                 if(_loc7_)
                                 {
                                    §§push(§§pop() + 2);
                                    if(!_loc6_)
                                    {
                                       addr194:
                                       §§push(§§pop() * §§pop());
                                       if(!(_loc6_ && Boolean(param3)))
                                       {
                                          addr202:
                                          §§push(param2);
                                       }
                                    }
                                 }
                                 return §§pop() + §§pop();
                              }
                           }
                        }
                        §§goto(addr82);
                     }
                  }
                  §§goto(addr120);
               }
               else
               {
                  §§goto(addr62);
               }
            }
            §§goto(addr78);
         }
         §§goto(addr204);
      }
   }
}

