package com.greensock.easing
{
   public class Back
   {
      public function Back()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 1.70158) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         §§push(param3);
         if(!(_loc8_ && Back))
         {
            §§push(param1);
            if(!(_loc8_ && Boolean(param1)))
            {
               §§push(param4);
               if(!(_loc8_ && Boolean(param2)))
               {
                  §§push(§§pop() / §§pop());
                  if(_loc7_ || Back)
                  {
                     §§push(§§pop() - 1);
                     if(_loc8_)
                     {
                     }
                     addr124:
                     return §§pop() + §§pop();
                     addr123:
                  }
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     var _loc6_:* = §§pop();
                     if(!_loc8_)
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                           param1 = §§pop();
                           §§push(_loc6_);
                        }
                     }
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§push(param1);
                        if(_loc7_)
                        {
                        }
                        addr88:
                        §§push(§§pop() + 1);
                        if(_loc8_)
                        {
                        }
                        addr110:
                        §§push(§§pop() * (§§pop() + param5));
                        if(_loc7_)
                        {
                           §§push(§§pop() + 1);
                           if(_loc8_)
                           {
                           }
                        }
                     }
                     §§goto(addr123);
                  }
                  §§push(param1);
                  if(!_loc8_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc7_ || Back)
                     {
                     }
                  }
                  §§goto(addr110);
               }
               §§push(§§pop() * §§pop());
               if(_loc7_)
               {
                  §§push(param5);
                  if(_loc7_ || Boolean(param3))
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§push(§§pop() * §§pop());
            if(_loc8_)
            {
            }
         }
         §§goto(addr124);
         §§push(param2);
      }
      
      public static function easeIn(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 1.70158) : Number
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         §§push(param3);
         if(!(_loc7_ && Boolean(param2)))
         {
            §§push(param1);
            if(_loc8_)
            {
               §§push(param4);
               if(!_loc7_)
               {
                  §§push(§§pop() / §§pop());
                  if(!_loc7_)
                  {
                     §§push(§§pop());
                     if(_loc8_)
                     {
                        var _loc6_:* = §§pop();
                        if(_loc8_)
                        {
                           §§push(§§pop());
                           if(!(_loc7_ && Boolean(param2)))
                           {
                              param1 = §§pop();
                              §§push(_loc6_);
                           }
                        }
                        if(!(_loc7_ && Boolean(param2)))
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc8_ || Boolean(param2))
                           {
                           }
                           addr81:
                           §§push(param5);
                           if(_loc8_ || Boolean(param3))
                           {
                              §§push(§§pop() + 1);
                              if(_loc7_)
                              {
                              }
                           }
                           addr111:
                           addr112:
                           §§push(§§pop() - param5);
                           if(_loc7_ && Boolean(param1))
                           {
                           }
                           addr125:
                           return §§pop() + §§pop();
                           addr124:
                        }
                        §§push(§§pop() * §§pop());
                        if(!_loc7_)
                        {
                           addr123:
                           §§goto(addr124);
                           §§push(param2);
                        }
                        §§goto(addr125);
                     }
                  }
                  addr73:
                  §§push(§§pop() * §§pop());
                  if(_loc8_ || Back)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr123);
               }
               addr108:
               §§push(§§pop() * §§pop());
               if(_loc8_)
               {
                  §§goto(addr111);
               }
               §§goto(addr81);
            }
            §§push(param1);
            if(!(_loc7_ && Boolean(param2)))
            {
               §§goto(addr108);
            }
            §§goto(addr112);
         }
         §§push(param1);
         if(_loc8_)
         {
            §§goto(addr73);
         }
         §§goto(addr81);
      }
      
      public static function easeInOut(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 1.70158) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         if(_loc7_ || Back)
         {
            §§push(param1);
            if(_loc7_)
            {
               §§push(param4);
               if(_loc7_)
               {
                  §§push(0.5);
                  if(_loc7_ || Boolean(param2))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc8_)
                     {
                        §§push(§§pop() / §§pop());
                        if(_loc7_ || Boolean(param3))
                        {
                           §§push(§§pop());
                           if(_loc7_ || Boolean(param2))
                           {
                              var _loc6_:* = §§pop();
                              if(_loc7_)
                              {
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    param1 = §§pop();
                                    §§push(_loc6_);
                                    if(_loc8_)
                                    {
                                    }
                                 }
                                 addr251:
                                 §§push(_loc6_);
                                 if(_loc7_ || Boolean(param1))
                                 {
                                    addr273:
                                    if(!(_loc8_ && Boolean(param1)))
                                    {
                                       addr330:
                                       §§push(param1);
                                       if(_loc7_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc8_)
                                          {
                                          }
                                          addr363:
                                          addr364:
                                          §§push(§§pop() + 2);
                                          if(_loc8_)
                                          {
                                          }
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§push(param1);
                                       if(!(_loc8_ && Back))
                                       {
                                          addr355:
                                          §§push(§§pop() * §§pop());
                                          if(_loc7_ || Boolean(param3))
                                          {
                                             addr346:
                                             §§push(param5);
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc8_ && Boolean(param3))
                                          {
                                          }
                                          §§goto(addr363);
                                       }
                                       §§goto(addr355);
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§push(param5);
                                    if(!(_loc8_ && Boolean(param3)))
                                    {
                                       §§push(1.525);
                                       if(_loc7_ || Back)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc7_ || Boolean(param2))
                                          {
                                             addr297:
                                             §§push(§§pop());
                                             if(!_loc8_)
                                             {
                                                _loc6_ = §§pop();
                                                if(_loc7_)
                                                {
                                                   addr303:
                                                   §§push(§§pop());
                                                   if(_loc7_ || Back)
                                                   {
                                                   }
                                                   addr313:
                                                   if(!(_loc8_ && Boolean(param1)))
                                                   {
                                                      addr321:
                                                      §§push(§§pop() + 1);
                                                      if(_loc7_ || Boolean(param3))
                                                      {
                                                         §§goto(addr330);
                                                      }
                                                   }
                                                }
                                                param5 = §§pop();
                                             }
                                             §§goto(addr330);
                                          }
                                          §§goto(addr346);
                                       }
                                    }
                                    §§goto(addr355);
                                 }
                                 §§goto(addr313);
                                 §§push(_loc6_);
                              }
                              if(_loc7_)
                              {
                                 §§push(1);
                                 if(_loc7_)
                                 {
                                    if(§§pop() < §§pop())
                                    {
                                       if(_loc7_ || Boolean(param3))
                                       {
                                       }
                                       addr375:
                                       §§goto(addr363);
                                       §§push(param2);
                                    }
                                    §§push(param3);
                                    if(!_loc8_)
                                    {
                                       addr213:
                                       §§push(2);
                                    }
                                    §§goto(addr375);
                                 }
                                 §§push(§§pop() / §§pop());
                                 if(_loc7_)
                                 {
                                    addr217:
                                    §§push(param1);
                                    if(_loc8_)
                                    {
                                    }
                                    §§goto(addr363);
                                 }
                              }
                           }
                           addr220:
                           §§push(2);
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(§§pop() - §§pop());
                              if(_loc7_ || Back)
                              {
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    addr239:
                                    _loc6_ = §§pop();
                                    if(!_loc8_)
                                    {
                                       addr242:
                                       §§push(§§pop());
                                       if(!(_loc8_ && Boolean(param2)))
                                       {
                                          param1 = §§pop();
                                          §§goto(addr251);
                                       }
                                    }
                                    §§goto(addr251);
                                 }
                                 §§goto(addr297);
                              }
                              §§goto(addr273);
                           }
                           §§goto(addr364);
                        }
                        §§goto(addr377);
                     }
                     §§push(§§pop() * §§pop());
                     if(!(_loc8_ && Boolean(param3)))
                     {
                        §§goto(addr375);
                     }
                     §§goto(addr377);
                  }
                  addr192:
                  §§push(§§pop() * §§pop());
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc8_)
                     {
                        §§push(param2);
                        if(_loc7_)
                        {
                           addr206:
                           §§push(§§pop() + §§pop());
                           if(!_loc8_)
                           {
                              return §§pop();
                           }
                           §§goto(addr375);
                        }
                        else
                        {
                           §§goto(addr220);
                        }
                        §§goto(addr363);
                     }
                     else
                     {
                        §§goto(addr217);
                     }
                  }
                  §§goto(addr273);
               }
               addr94:
               §§push(param1);
               if(_loc7_)
               {
                  §§push(§§pop() * §§pop());
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     addr105:
                     §§push(param5);
                     if(_loc7_ || Back)
                     {
                        §§push(1.525);
                        if(_loc7_)
                        {
                           §§push(§§pop() * §§pop());
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(§§pop());
                              if(!_loc8_)
                              {
                                 _loc6_ = §§pop();
                                 if(_loc7_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc8_)
                                    {
                                       param5 = §§pop();
                                       if(!(_loc8_ && Boolean(param2)))
                                       {
                                          §§push(_loc6_);
                                          if(_loc8_ && Boolean(param3))
                                          {
                                          }
                                       }
                                       §§goto(addr242);
                                    }
                                    §§goto(addr303);
                                 }
                                 if(_loc8_ && Back)
                                 {
                                 }
                                 addr163:
                                 §§push(param1);
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(!(_loc8_ && Boolean(param3)))
                                    {
                                       §§push(param5);
                                       if(_loc8_)
                                       {
                                       }
                                       §§goto(addr355);
                                    }
                                    §§goto(addr192);
                                 }
                                 §§push(§§pop() - §§pop());
                                 if(!_loc8_)
                                 {
                                    §§goto(addr192);
                                 }
                                 §§goto(addr321);
                              }
                           }
                        }
                        §§goto(addr330);
                     }
                     §§goto(addr239);
                  }
                  §§goto(addr220);
               }
               §§push(1);
               if(_loc7_)
               {
                  §§push(§§pop() + §§pop());
                  if(!_loc8_)
                  {
                     §§goto(addr163);
                  }
                  §§goto(addr239);
               }
               §§goto(addr321);
            }
            addr80:
            §§push(0.5);
            if(_loc7_ || Boolean(param3))
            {
               §§push(§§pop() * §§pop());
               if(_loc7_)
               {
                  addr91:
                  §§push(param1);
                  if(!_loc8_)
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr105);
               }
               else
               {
                  §§goto(addr213);
               }
            }
            §§goto(addr206);
         }
         §§push(param3);
         if(!_loc8_)
         {
            §§goto(addr80);
         }
         §§goto(addr91);
      }
   }
}

