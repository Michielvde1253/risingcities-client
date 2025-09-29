package com.greensock.easing
{
   public class Elastic
   {
      private static const _2PI:Number;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _2PI = Math.PI * 2;
      }
      
      public function Elastic()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      public static function easeIn(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0) : Number
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc7_:* = NaN;
         if(_loc10_)
         {
            §§push(param1);
            if(!_loc9_)
            {
               §§push(0);
               if(_loc10_ || Boolean(param2))
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc9_)
                     {
                        §§push(param2);
                        if(_loc9_)
                        {
                           addr364:
                           §§push(§§pop() * Math.pow(2,10 * (param1 = param1 - 1)));
                           if(_loc10_ || Elastic)
                           {
                              addr385:
                              §§push(§§pop() * Math.sin((param1 * param4 - _loc7_) * _2PI / param6));
                              if(_loc9_)
                              {
                              }
                              addr416:
                              return §§pop() + param2;
                              addr415:
                           }
                        }
                     }
                     else
                     {
                        addr87:
                        §§push(param2);
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           §§push(param3);
                           if(_loc10_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc10_)
                              {
                                 return §§pop();
                              }
                           }
                           §§goto(addr415);
                        }
                        addr288:
                        param5 = §§pop();
                        if(!(_loc9_ && Elastic))
                        {
                           §§push(param6);
                           if(_loc10_ || Boolean(param1))
                           {
                              addr304:
                              §§push(4);
                           }
                           §§goto(addr415);
                        }
                        §§push(param5);
                        if(_loc10_)
                        {
                           §§goto(addr364);
                        }
                        addr319:
                     }
                     addr406:
                     §§push(-§§pop());
                     if(_loc10_ || Boolean(param1))
                     {
                        §§goto(addr415);
                     }
                     §§goto(addr416);
                  }
                  else
                  {
                     §§push(param1);
                     if(_loc10_ || Boolean(param2))
                     {
                        §§push(param4);
                        if(_loc10_)
                        {
                           §§push(§§pop() / §§pop());
                           if(_loc10_ || Boolean(param3))
                           {
                              §§push(§§pop());
                              if(!_loc9_)
                              {
                                 var _loc8_:* = §§pop();
                                 if(_loc10_ || Elastic)
                                 {
                                    §§push(§§pop());
                                    if(!_loc9_)
                                    {
                                       param1 = §§pop();
                                       §§push(_loc8_);
                                    }
                                 }
                                 if(_loc10_ || Boolean(param1))
                                 {
                                    §§push(1);
                                    if(_loc10_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc10_)
                                          {
                                             §§goto(addr87);
                                          }
                                          addr238:
                                          §§push(param3);
                                          if(!_loc9_)
                                          {
                                             §§push(0);
                                             if(_loc10_ || Boolean(param3))
                                             {
                                                addr249:
                                                §§push(§§pop() < §§pop());
                                                if(_loc10_)
                                                {
                                                   addr253:
                                                   addr252:
                                                   if(§§pop())
                                                   {
                                                      if(_loc9_)
                                                      {
                                                      }
                                                   }
                                                   addr279:
                                                   if(§§pop())
                                                   {
                                                      if(!_loc9_)
                                                      {
                                                         addr282:
                                                         §§push(param3);
                                                         if(_loc10_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc10_)
                                                            {
                                                               §§goto(addr288);
                                                            }
                                                         }
                                                         §§goto(addr416);
                                                      }
                                                      §§goto(addr319);
                                                   }
                                                   else
                                                   {
                                                      §§push(param6);
                                                      if(!(_loc9_ && Elastic))
                                                      {
                                                         §§push(_2PI);
                                                         if(_loc9_ && Boolean(param2))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc9_ && Boolean(param3))
                                                   {
                                                   }
                                                   §§goto(addr406);
                                                }
                                                addr256:
                                                §§pop();
                                                if(!_loc9_)
                                                {
                                                   §§push(param5);
                                                   if(_loc10_)
                                                   {
                                                      §§push(param3);
                                                      if(!(_loc9_ && Boolean(param3)))
                                                      {
                                                         §§push(-§§pop());
                                                         if(_loc10_ || Boolean(param2))
                                                         {
                                                            §§goto(addr279);
                                                            §§push(§§pop() < §§pop());
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr416);
                                                }
                                                §§goto(addr87);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(param6);
                                          if(!(_loc9_ && Elastic))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc10_)
                                                {
                                                   §§push(param4);
                                                   if(_loc10_)
                                                   {
                                                      §§push(0.3);
                                                      if(_loc10_)
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(!_loc9_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc10_ || Boolean(param1))
                                                            {
                                                               param6 = §§pop();
                                                               if(_loc10_)
                                                               {
                                                               }
                                                            }
                                                            addr208:
                                                            §§push(param3);
                                                            if(!_loc9_)
                                                            {
                                                               §§push(§§pop() < §§pop());
                                                               if(!(_loc9_ && Elastic))
                                                               {
                                                                  addr219:
                                                                  §§push(§§pop());
                                                                  if(_loc10_ || Boolean(param1))
                                                                  {
                                                                     addr227:
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc10_ || Boolean(param3))
                                                                        {
                                                                        }
                                                                        §§goto(addr256);
                                                                     }
                                                                     §§goto(addr279);
                                                                  }
                                                                  §§goto(addr253);
                                                               }
                                                               §§pop();
                                                               if(_loc10_)
                                                               {
                                                                  §§goto(addr238);
                                                               }
                                                               §§goto(addr282);
                                                            }
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr304);
                                                }
                                                addr165:
                                                §§push(param3);
                                                if(!(_loc9_ && Elastic))
                                                {
                                                   §§push(0);
                                                   if(_loc9_ && Boolean(param2))
                                                   {
                                                   }
                                                   §§goto(addr249);
                                                }
                                                §§goto(addr416);
                                             }
                                             §§push(param5);
                                             if(_loc9_ && Boolean(param1))
                                             {
                                             }
                                          }
                                       }
                                       _loc7_ = §§pop();
                                       §§goto(addr87);
                                    }
                                    §§push(§§pop() > §§pop());
                                    if(_loc10_)
                                    {
                                       §§push(§§pop());
                                       if(_loc10_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc10_)
                                             {
                                                addr190:
                                                §§pop();
                                                if(_loc9_ && Boolean(param1))
                                                {
                                                }
                                                §§goto(addr87);
                                             }
                                          }
                                          §§goto(addr219);
                                       }
                                       §§goto(addr227);
                                    }
                                    §§goto(addr252);
                                 }
                                 addr339:
                                 §§push(§§pop() * Math.asin(param3 / param5));
                                 if(_loc10_ || Boolean(param2))
                                 {
                                    §§goto(addr253);
                                 }
                              }
                              §§goto(addr416);
                           }
                           §§goto(addr364);
                        }
                        §§push(§§pop() / §§pop());
                        if(_loc10_)
                        {
                           §§goto(addr339);
                        }
                        §§goto(addr406);
                     }
                  }
                  §§push(!§§pop());
                  if(!_loc9_)
                  {
                     §§push(§§pop());
                     if(!_loc9_)
                     {
                        if(!§§pop())
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                              §§pop();
                              if(!(_loc9_ && Boolean(param2)))
                              {
                                 §§goto(addr165);
                              }
                              §§goto(addr87);
                           }
                           §§goto(addr249);
                        }
                        §§goto(addr219);
                     }
                     §§goto(addr253);
                  }
                  §§goto(addr190);
               }
               §§push(§§pop() / §§pop());
               if(_loc10_)
               {
                  §§push(§§pop());
                  if(_loc10_ || Boolean(param3))
                  {
                     _loc7_ = §§pop();
                     if(_loc10_)
                     {
                     }
                     §§goto(addr87);
                  }
                  else
                  {
                     §§goto(addr253);
                  }
               }
               §§goto(addr385);
            }
            return §§pop();
         }
         §§push(param5);
         if(!_loc9_)
         {
            §§goto(addr208);
         }
         §§goto(addr385);
      }
      
      public static function easeInOut(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0) : Number
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc7_:* = NaN;
         if(!(_loc10_ && Boolean(param2)))
         {
            §§push(param1);
            if(_loc9_ || Elastic)
            {
               §§push(0);
               if(!(_loc10_ && Boolean(param1)))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc9_ || Elastic)
                     {
                        §§push(param2);
                        if(_loc9_ || Elastic)
                        {
                           return §§pop();
                        }
                        addr87:
                        §§push(§§pop());
                        if(!_loc10_)
                        {
                           var _loc8_:* = §§pop();
                           if(_loc9_)
                           {
                              §§push(§§pop());
                              if(_loc9_ || Elastic)
                              {
                              }
                              §§goto(addr103);
                           }
                           param1 = §§pop();
                           addr103:
                           if(_loc9_)
                           {
                              §§push(2);
                              if(_loc9_)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    addr531:
                                    if(_loc9_ || Elastic)
                                    {
                                       §§push(param2);
                                       if(!_loc10_)
                                       {
                                          §§push(param3);
                                          if(!_loc10_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc9_)
                                             {
                                             }
                                          }
                                       }
                                       addr576:
                                       return §§pop() + param2;
                                       addr575:
                                    }
                                    else
                                    {
                                       addr434:
                                       §§push(param1);
                                       if(!(_loc10_ && Elastic))
                                       {
                                          §§push(1);
                                       }
                                    }
                                    §§push(§§pop() * Math.sin((param1 * param4 - _loc7_) * _2PI / param6));
                                    if(!(_loc10_ && Boolean(param3)))
                                    {
                                       addr557:
                                       §§push(0.5);
                                       if(_loc9_ || Boolean(param2))
                                       {
                                          addr565:
                                          §§push(§§pop() * §§pop());
                                          if(!_loc10_)
                                          {
                                             §§push(param3);
                                             if(_loc9_)
                                             {
                                             }
                                             §§goto(addr575);
                                          }
                                          §§goto(addr576);
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc9_)
                                       {
                                       }
                                    }
                                    §§goto(addr576);
                                 }
                                 else
                                 {
                                    §§push(param6);
                                    if(_loc9_ || Boolean(param2))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc10_ && Boolean(param1)))
                                          {
                                             §§push(param4);
                                             if(!_loc10_)
                                             {
                                                §§push(0.3);
                                                if(!(_loc10_ && Elastic))
                                                {
                                                   addr157:
                                                   §§push(§§pop() * 1.5);
                                                   if(!_loc10_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc9_)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc9_ || Elastic)
                                                         {
                                                            param6 = §§pop();
                                                            if(_loc9_)
                                                            {
                                                            }
                                                            addr292:
                                                            §§push(param3);
                                                            if(_loc9_ || Elastic)
                                                            {
                                                            }
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr565);
                                                }
                                             }
                                             addr449:
                                             §§push(param5);
                                             if(_loc9_)
                                             {
                                             }
                                             §§push(§§pop() * §§pop());
                                             if(!_loc10_)
                                             {
                                                addr490:
                                                §§push(param2);
                                                if(_loc9_)
                                                {
                                                   addr493:
                                                   §§push(§§pop() + §§pop());
                                                   if(!(_loc9_ || Boolean(param2)))
                                                   {
                                                      §§goto(addr557);
                                                   }
                                                }
                                             }
                                             §§goto(addr576);
                                          }
                                          addr446:
                                          §§push(-0.5);
                                          if(!_loc10_)
                                          {
                                             §§goto(addr449);
                                          }
                                          §§goto(addr490);
                                       }
                                       §§push(param5);
                                       if(!(_loc10_ && Boolean(param2)))
                                       {
                                          §§push(!§§pop());
                                          if(!_loc10_)
                                          {
                                             §§push(§§pop());
                                             if(_loc9_ || Boolean(param1))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc9_ || Boolean(param3))
                                                   {
                                                      §§pop();
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      addr360:
                                                      §§push(param6);
                                                      if(!_loc10_)
                                                      {
                                                         addr363:
                                                         §§push(4);
                                                         if(!(_loc10_ && Boolean(param3)))
                                                         {
                                                            addr371:
                                                            §§push(§§pop() / §§pop());
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               §§push(§§pop());
                                                               if(!(_loc10_ && Boolean(param2)))
                                                               {
                                                                  _loc7_ = §§pop();
                                                                  if(!(_loc10_ && Boolean(param1)))
                                                                  {
                                                                     addr395:
                                                                     §§goto(addr434);
                                                                  }
                                                                  §§goto(addr446);
                                                               }
                                                               §§goto(addr576);
                                                            }
                                                            §§goto(addr449);
                                                         }
                                                      }
                                                      §§goto(addr576);
                                                   }
                                                }
                                                addr271:
                                                §§push(§§pop());
                                                if(_loc9_)
                                                {
                                                }
                                                addr317:
                                                if(§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      addr320:
                                                      §§pop();
                                                      if(!_loc10_)
                                                      {
                                                         §§push(param5);
                                                         if(!_loc10_)
                                                         {
                                                            §§push(param3);
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               addr412:
                                                               §§push(-§§pop());
                                                               if(!(_loc10_ && Boolean(param3)))
                                                               {
                                                                  §§push(§§pop() < §§pop());
                                                               }
                                                               §§push(§§pop() / §§pop());
                                                               if(_loc9_)
                                                               {
                                                               }
                                                               §§goto(addr576);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr434);
                                                   }
                                                }
                                                addr343:
                                                if(§§pop())
                                                {
                                                   if(!(_loc10_ && Elastic))
                                                   {
                                                      §§push(param3);
                                                      if(_loc9_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc10_)
                                                         {
                                                            param5 = §§pop();
                                                            if(!_loc10_)
                                                            {
                                                               §§goto(addr360);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr363);
                                                   }
                                                   §§goto(addr395);
                                                }
                                                else
                                                {
                                                   §§push(param6);
                                                   if(!(_loc10_ && Boolean(param3)))
                                                   {
                                                      §§push(_2PI);
                                                      if(!(_loc10_ && Boolean(param2)))
                                                      {
                                                         §§goto(addr412);
                                                      }
                                                      addr468:
                                                      §§push(§§pop() * Math.sin((param1 * param4 - _loc7_) * _2PI / param6));
                                                      if(_loc9_ || Boolean(param1))
                                                      {
                                                         §§goto(addr449);
                                                      }
                                                      §§goto(addr493);
                                                   }
                                                   addr423:
                                                   §§push(§§pop());
                                                   if(_loc9_ || Elastic)
                                                   {
                                                      _loc7_ = §§pop();
                                                      if(!_loc10_)
                                                      {
                                                         §§goto(addr434);
                                                      }
                                                      addr502:
                                                      §§push(param5);
                                                      if(_loc9_ || Elastic)
                                                      {
                                                         §§push(§§pop() * Math.pow(2,-10 * (param1 = param1 - 1)));
                                                         if(_loc9_ || Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr576);
                                                      }
                                                      §§goto(addr557);
                                                   }
                                                }
                                                §§goto(addr531);
                                             }
                                             addr274:
                                             if(!§§pop())
                                             {
                                                if(!_loc10_)
                                                {
                                                   §§pop();
                                                   if(!(_loc10_ && Boolean(param3)))
                                                   {
                                                      §§goto(addr292);
                                                   }
                                                   §§goto(addr502);
                                                }
                                             }
                                             §§goto(addr343);
                                          }
                                          addr244:
                                          §§pop();
                                          if(_loc9_)
                                          {
                                             §§push(param5);
                                             if(_loc9_ || Elastic)
                                             {
                                                §§push(param3);
                                                if(_loc9_ || Boolean(param1))
                                                {
                                                   §§push(§§pop() < §§pop());
                                                   if(_loc10_ && Elastic)
                                                   {
                                                   }
                                                   §§goto(addr271);
                                                }
                                                §§goto(addr412);
                                             }
                                          }
                                          §§goto(addr502);
                                       }
                                       addr212:
                                       §§push(0);
                                       if(_loc10_ && Elastic)
                                       {
                                       }
                                       §§goto(addr371);
                                    }
                                    §§push(0);
                                    if(_loc9_ || Boolean(param1))
                                    {
                                    }
                                 }
                                 if(§§pop() < §§pop())
                                 {
                                    if(_loc9_)
                                    {
                                       §§goto(addr446);
                                    }
                                    §§goto(addr557);
                                 }
                                 §§goto(addr502);
                              }
                              §§push(§§pop() > §§pop());
                              if(!(_loc10_ && Elastic))
                              {
                                 §§push(§§pop());
                                 if(!(_loc10_ && Boolean(param3)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc10_ && Boolean(param3)))
                                       {
                                          §§goto(addr244);
                                       }
                                       §§goto(addr320);
                                    }
                                    §§goto(addr271);
                                 }
                                 §§goto(addr274);
                              }
                              §§goto(addr271);
                           }
                           return §§pop();
                           §§push(_loc8_);
                        }
                        §§push(§§pop() * Math.pow(2,10 * (param1 = param1 - 1)));
                        if(!_loc10_)
                        {
                           §§goto(addr468);
                        }
                        §§goto(addr449);
                     }
                     addr415:
                     §§push(§§pop() * Math.asin(param3 / param5));
                     if(!_loc10_)
                     {
                        §§goto(addr423);
                     }
                     §§goto(addr557);
                  }
                  §§push(param1);
                  if(!_loc10_)
                  {
                     §§push(param4);
                     if(!(_loc10_ && Boolean(param3)))
                     {
                        §§push(0.5);
                        if(_loc9_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc10_ && Boolean(param3)))
                           {
                              §§push(§§pop() / §§pop());
                              if(_loc9_ || Boolean(param3))
                              {
                                 §§goto(addr87);
                              }
                              §§goto(addr576);
                           }
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr576);
                  }
                  §§goto(addr415);
               }
               §§push(§§pop() < §§pop());
               if(_loc9_ || Boolean(param3))
               {
                  §§goto(addr317);
                  §§push(§§pop());
               }
               §§goto(addr320);
            }
            return §§pop();
         }
         §§push(param3);
         if(_loc9_ || Boolean(param3))
         {
            §§goto(addr212);
         }
         §§goto(addr557);
      }
      
      public static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0) : Number
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc7_:* = NaN;
         if(!(_loc10_ && Boolean(param2)))
         {
            §§push(param1);
            if(!(_loc10_ && Elastic))
            {
               §§push(0);
               if(!_loc10_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        §§push(param2);
                        if(!(_loc10_ && Boolean(param2)))
                        {
                           return §§pop();
                        }
                        addr177:
                        §§push(0);
                        if(_loc9_ || Boolean(param1))
                        {
                        }
                        addr263:
                        §§push(§§pop() < §§pop());
                        if(!_loc10_)
                        {
                           addr267:
                           if(§§pop())
                           {
                              if(!(_loc10_ && Boolean(param3)))
                              {
                                 addr275:
                                 §§pop();
                                 if(_loc9_ || Boolean(param3))
                                 {
                                 }
                                 addr385:
                                 §§push(param5);
                                 if(_loc9_ || Boolean(param2))
                                 {
                                    addr393:
                                    §§push(§§pop() * Math.pow(2,-10 * param1));
                                    if(_loc10_ && Boolean(param2))
                                    {
                                    }
                                    addr433:
                                    §§push(param3);
                                    if(!(_loc10_ && Boolean(param2)))
                                    {
                                       §§goto(addr451);
                                    }
                                    addr451:
                                    §§push(§§pop() + §§pop());
                                    if(_loc9_ || Elastic)
                                    {
                                       addr449:
                                       §§push(param2);
                                    }
                                    return §§pop();
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§push(§§pop() * Math.sin((param1 * param4 - _loc7_) * _2PI / param6));
                                 if(_loc9_ || Boolean(param1))
                                 {
                                    §§goto(addr433);
                                 }
                                 §§goto(addr451);
                              }
                           }
                        }
                        addr298:
                        if(§§pop())
                        {
                           if(_loc9_ || Boolean(param2))
                           {
                              addr306:
                              §§push(param3);
                              if(_loc9_)
                              {
                              }
                              addr329:
                              §§push(§§pop() / 4);
                              if(_loc9_ || Boolean(param3))
                              {
                                 §§push(§§pop());
                                 if(!(_loc10_ && Elastic))
                                 {
                                    addr345:
                                    _loc7_ = §§pop();
                                    if(_loc10_ && Boolean(param2))
                                    {
                                    }
                                    §§goto(addr385);
                                 }
                              }
                              §§goto(addr451);
                           }
                           addr353:
                           §§goto(addr385);
                        }
                        else
                        {
                           §§push(param6);
                           if(!(_loc10_ && Boolean(param3)))
                           {
                              §§push(_2PI);
                              if(_loc9_ || Elastic)
                              {
                                 addr370:
                                 §§push(§§pop() / §§pop());
                                 if(_loc9_)
                                 {
                                    addr373:
                                    §§push(§§pop() * Math.asin(param3 / param5));
                                    if(_loc9_)
                                    {
                                       addr381:
                                       §§push(§§pop());
                                       if(!_loc10_)
                                       {
                                          addr384:
                                          _loc7_ = §§pop();
                                          §§goto(addr385);
                                       }
                                       §§goto(addr393);
                                    }
                                    §§goto(addr385);
                                 }
                                 §§goto(addr449);
                              }
                              §§goto(addr393);
                           }
                        }
                        §§goto(addr393);
                     }
                     addr283:
                     §§push(param5);
                     if(_loc9_)
                     {
                        addr286:
                        §§push(param3);
                        if(_loc9_ || Elastic)
                        {
                           addr294:
                           §§push(-§§pop());
                           if(_loc9_)
                           {
                           }
                           §§goto(addr370);
                        }
                        §§goto(addr298);
                        §§push(§§pop() < §§pop());
                     }
                     §§goto(addr345);
                  }
                  else
                  {
                     §§push(param1);
                     if(_loc9_)
                     {
                        §§push(param4);
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           §§push(§§pop() / §§pop());
                           if(_loc9_)
                           {
                           }
                           §§goto(addr451);
                        }
                        addr107:
                        §§push(§§pop() + §§pop());
                        if(!_loc10_)
                        {
                           return §§pop();
                        }
                        addr222:
                        §§push(param3);
                        if(_loc9_)
                        {
                           §§push(§§pop() < §§pop());
                           if(_loc9_ || Boolean(param1))
                           {
                              addr233:
                              §§push(§§pop());
                              if(_loc9_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc9_)
                                    {
                                       addr239:
                                       §§pop();
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          addr247:
                                          §§push(param3);
                                          if(_loc9_ || Elastic)
                                          {
                                             §§push(0);
                                             if(!(_loc10_ && Elastic))
                                             {
                                                §§goto(addr263);
                                             }
                                             §§goto(addr329);
                                          }
                                       }
                                       §§goto(addr283);
                                    }
                                 }
                                 §§goto(addr263);
                              }
                           }
                           §§goto(addr267);
                        }
                        §§goto(addr451);
                     }
                  }
                  §§push(§§pop());
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     param5 = §§pop();
                     if(!(_loc10_ && Elastic))
                     {
                        §§push(param6);
                        if(_loc9_)
                        {
                           §§goto(addr329);
                        }
                        else
                        {
                           §§goto(addr381);
                        }
                     }
                     §§goto(addr385);
                  }
                  §§goto(addr393);
               }
               §§push(§§pop() > §§pop());
               if(_loc9_)
               {
                  addr188:
                  §§push(§§pop());
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     addr196:
                     if(§§pop())
                     {
                        if(_loc9_ || Elastic)
                        {
                           §§pop();
                           if(_loc9_)
                           {
                              addr207:
                              §§push(param5);
                              if(!(_loc10_ && Boolean(param2)))
                              {
                                 §§goto(addr222);
                              }
                              §§goto(addr329);
                           }
                           §§goto(addr247);
                        }
                     }
                     §§goto(addr233);
                  }
                  §§goto(addr267);
               }
               §§goto(addr275);
            }
            §§push(§§pop());
            if(_loc9_ || Boolean(param3))
            {
               var _loc8_:* = §§pop();
               if(!(_loc10_ && Boolean(param2)))
               {
                  §§push(§§pop());
                  if(_loc9_)
                  {
                  }
                  addr87:
                  if(_loc9_)
                  {
                     §§push(1);
                     if(_loc9_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!_loc10_)
                           {
                              §§push(param2);
                              if(!(_loc10_ && Boolean(param3)))
                              {
                                 §§push(param3);
                                 if(!_loc10_)
                                 {
                                    §§goto(addr107);
                                 }
                                 §§goto(addr451);
                              }
                              §§goto(addr222);
                           }
                           §§goto(addr247);
                        }
                        else
                        {
                           §§push(param6);
                           if(!(_loc10_ && Boolean(param3)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc10_)
                                 {
                                 }
                                 §§goto(addr306);
                              }
                              addr144:
                              §§push(param5);
                              if(!(_loc10_ && Elastic))
                              {
                                 §§push(!§§pop());
                                 if(!(_loc10_ && Elastic))
                                 {
                                    §§push(§§pop());
                                    if(!_loc10_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc10_)
                                          {
                                             §§pop();
                                             if(_loc9_ || Boolean(param3))
                                             {
                                                §§push(param3);
                                                if(_loc9_)
                                                {
                                                }
                                                §§goto(addr393);
                                             }
                                             §§goto(addr207);
                                          }
                                          §§goto(addr188);
                                       }
                                       §§goto(addr233);
                                    }
                                    §§goto(addr196);
                                 }
                                 §§goto(addr239);
                              }
                              §§goto(addr384);
                           }
                        }
                        §§goto(addr286);
                     }
                     §§goto(addr306);
                  }
                  §§goto(addr177);
               }
               param1 = §§pop();
               §§goto(addr87);
               §§push(_loc8_);
            }
            §§goto(addr393);
         }
         §§push(param4);
         if(!(_loc10_ && Boolean(param1)))
         {
            §§push(0.3);
            if(!_loc10_)
            {
               §§push(§§pop() * §§pop());
               if(!_loc10_)
               {
                  §§push(§§pop());
                  if(!_loc10_)
                  {
                     param6 = §§pop();
                     if(!_loc10_)
                     {
                        §§goto(addr144);
                     }
                     §§goto(addr353);
                  }
                  §§goto(addr373);
               }
               §§goto(addr275);
            }
            §§goto(addr294);
         }
         §§goto(addr393);
      }
   }
}

