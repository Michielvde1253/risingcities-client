package com.greensock.plugins
{
   import com.greensock.*;
   import flash.filters.ColorMatrixFilter;
   
   public class ColorMatrixFilterPlugin extends FilterPlugin
   {
      public static const API:Number = 1;
      
      private static var _propNames:Array;
      
      protected static var _lumR:Number = 0.212671;
      
      protected static var _idMatrix:Array;
      
      protected static var _lumB:Number = 0.072169;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         API = 1;
         if(_loc2_)
         {
            _propNames = [];
            if(_loc2_ || _loc2_)
            {
               _idMatrix = [1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0];
               if(_loc2_)
               {
               }
               addr85:
               _lumB = 0.072169;
               §§goto(addr88);
            }
         }
         _lumR = 0.212671;
         if(_loc1_)
         {
         }
         addr88:
         return;
      }
      
      protected static var _lumG:Number = 0.71516;
      
      if(_loc2_ || _loc2_)
      {
      }
      §§goto(addr85);
      
      protected var _matrix:Array;
      
      protected var _matrixTween:EndArrayPlugin;
      
      public function ColorMatrixFilterPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               this.propName = "colorMatrixFilter";
               if(!(_loc2_ && _loc2_))
               {
                  this.overwriteProps = ["colorMatrixFilter"];
               }
            }
         }
      }
      
      public static function setSaturation(param1:Array, param2:Number) : Array
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         if(!_loc9_)
         {
            if(isNaN(param2))
            {
               if(_loc8_ || ColorMatrixFilterPlugin)
               {
               }
            }
            §§push(1 - param2);
            if(!_loc9_)
            {
               §§push(§§pop());
            }
            var _loc3_:* = §§pop();
            §§push(_loc3_);
            if(!_loc9_)
            {
               §§push(§§pop() * _lumR);
               if(_loc8_)
               {
               }
               addr43:
               var _loc4_:* = §§pop();
               §§push(_loc3_);
               if(_loc8_ || _loc3_)
               {
                  §§push(§§pop() * _lumG);
                  if(_loc8_)
                  {
                  }
                  addr64:
                  var _loc5_:* = §§pop();
                  §§push(_loc3_);
                  if(!_loc9_)
                  {
                     §§push(§§pop() * _lumB);
                     if(_loc8_)
                     {
                        §§push(§§pop());
                     }
                  }
                  var _loc6_:* = §§pop();
                  §§push(_loc4_);
                  if(_loc8_)
                  {
                     addr82:
                     §§push(param2);
                     if(_loc8_)
                     {
                        §§push(§§pop() + §§pop());
                     }
                     §§push(_loc6_);
                     §§push(0);
                     §§push(0);
                     §§push(_loc4_);
                     §§push(_loc5_);
                     if(!(_loc9_ && Boolean(param2)))
                     {
                        §§goto(addr106);
                     }
                     addr106:
                     §§push(param2);
                     if(!_loc9_)
                     {
                        §§push(§§pop() + §§pop());
                     }
                     §§push(0);
                     §§push(0);
                     §§push(_loc4_);
                     §§push(_loc5_);
                     §§push(_loc6_);
                     if(!_loc9_)
                     {
                        §§push(§§pop() + param2);
                     }
                     var _loc7_:Array = null;
                     return applyMatrix(_loc7_,param1);
                     §§push(_loc6_);
                  }
                  §§goto(addr82);
                  §§push(_loc5_);
               }
               §§goto(addr64);
               §§push(§§pop());
            }
            §§goto(addr43);
            §§push(§§pop());
         }
         return param1;
      }
      
      public static function setHue(param1:Array, param2:Number) : Array
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || _loc3_)
         {
            if(isNaN(param2))
            {
               if(_loc7_ || ColorMatrixFilterPlugin)
               {
                  return param1;
               }
            }
         }
         §§push(param2);
         if(_loc7_ || ColorMatrixFilterPlugin)
         {
            §§push(§§pop() * (Math.PI / 180));
            if(_loc6_)
            {
            }
            addr59:
            var _loc3_:* = §§pop();
            var _loc4_:Number = Math.sin(param2);
            §§push(_lumR);
            if(!_loc6_)
            {
               §§push(_loc3_);
               if(_loc7_)
               {
                  §§push(1 - _lumR);
                  if(!_loc6_)
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(_loc4_);
                           if(_loc7_)
                           {
                           }
                        }
                     }
                     §§push(_lumR);
                     if(_loc7_)
                     {
                        §§push(-§§pop());
                        if(_loc7_)
                        {
                        }
                        addr202:
                        §§push(0);
                        §§push(0);
                        §§push(_lumR);
                        if(_loc7_ || Boolean(param2))
                        {
                           §§push(_loc3_);
                           if(!_loc6_)
                           {
                              §§push(_lumR);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 addr275:
                                 §§push(-§§pop());
                                 if(!(_loc6_ && _loc3_))
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc7_ || _loc3_)
                                       {
                                          §§push(_loc4_);
                                          if(_loc6_ && Boolean(param2))
                                          {
                                          }
                                          addr323:
                                          §§push(_lumB);
                                          if(_loc6_)
                                          {
                                          }
                                          addr351:
                                          addr357:
                                          addr356:
                                          addr358:
                                          §§push(_loc4_);
                                          if(_loc7_)
                                          {
                                             addr355:
                                             §§push(§§pop() * -0.283);
                                          }
                                          §§push(§§pop() + §§pop());
                                          §§push(0);
                                          §§push(0);
                                          §§push(_lumR);
                                          if(_loc7_ || _loc3_)
                                          {
                                             §§push(_loc3_);
                                             if(!(_loc6_ && _loc3_))
                                             {
                                                §§push(_lumR);
                                                if(!_loc6_)
                                                {
                                                   §§push(-§§pop());
                                                   if(_loc7_ || ColorMatrixFilterPlugin)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc6_)
                                                      {
                                                      }
                                                      §§goto(addr485);
                                                   }
                                                   addr410:
                                                   §§push(-§§pop());
                                                   if(!_loc6_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc7_ || ColorMatrixFilterPlugin)
                                                      {
                                                         addr422:
                                                         §§push(§§pop() + §§pop());
                                                         §§push(_lumG);
                                                         if(_loc6_)
                                                         {
                                                         }
                                                         §§goto(addr485);
                                                      }
                                                      §§push(_loc3_);
                                                      if(_loc7_ || _loc3_)
                                                      {
                                                         §§push(_lumG);
                                                         if(!(_loc6_ && Boolean(param2)))
                                                         {
                                                            §§push(-§§pop());
                                                            if(_loc7_ || _loc3_)
                                                            {
                                                               §§push(§§pop() * §§pop());
                                                               if(_loc7_ || Boolean(param1))
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!(_loc6_ && ColorMatrixFilterPlugin))
                                                                  {
                                                                     §§push(_loc4_);
                                                                     if(_loc7_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr485);
                                                               }
                                                               addr485:
                                                               §§push(_lumB);
                                                               if(_loc7_)
                                                               {
                                                                  addr488:
                                                                  §§push(_loc3_);
                                                                  if(!(_loc6_ && Boolean(param2)))
                                                                  {
                                                                     §§goto(addr530);
                                                                  }
                                                                  addr509:
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc7_)
                                                                  {
                                                                  }
                                                                  §§goto(addr530);
                                                               }
                                                               §§push(_loc4_);
                                                               if(_loc7_ || ColorMatrixFilterPlugin)
                                                               {
                                                                  §§goto(addr527);
                                                               }
                                                            }
                                                            §§goto(addr530);
                                                         }
                                                         §§goto(addr509);
                                                      }
                                                   }
                                                   §§goto(addr530);
                                                }
                                                §§push(_lumG);
                                                if(_loc7_ || ColorMatrixFilterPlugin)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc7_)
                                                   {
                                                      §§goto(addr485);
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§goto(addr485);
                                                }
                                                addr530:
                                                §§push(1 - _lumB);
                                                if(!(_loc6_ && _loc3_))
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc7_)
                                                   {
                                                   }
                                                   addr527:
                                                   §§push(_lumB);
                                                }
                                                var _loc5_:Array = null;
                                                return applyMatrix(_loc5_,param1);
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc7_)
                                             {
                                             }
                                             §§goto(addr422);
                                          }
                                          §§push(_loc4_);
                                          if(_loc7_ || _loc3_)
                                          {
                                             §§push(1 - _lumR);
                                             if(_loc7_ || Boolean(param1))
                                             {
                                                §§goto(addr410);
                                             }
                                             §§goto(addr488);
                                          }
                                          §§goto(addr422);
                                       }
                                    }
                                    addr298:
                                    §§push(_loc4_);
                                    if(_loc7_ || _loc3_)
                                    {
                                       §§push(0.14);
                                       if(!(_loc6_ && ColorMatrixFilterPlugin))
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc7_ || Boolean(param1))
                                          {
                                          }
                                       }
                                       addr329:
                                       §§push(_lumB);
                                       if(!_loc6_)
                                       {
                                          §§push(-§§pop());
                                          if(!_loc6_)
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc7_ || Boolean(param1))
                                             {
                                                addr343:
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc6_ && Boolean(param2)))
                                                {
                                                   §§goto(addr351);
                                                }
                                                §§goto(addr357);
                                             }
                                             §§goto(addr356);
                                          }
                                       }
                                       §§goto(addr355);
                                    }
                                    §§goto(addr323);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§push(1);
                                 if(_loc7_ || Boolean(param1))
                                 {
                                    §§push(§§pop() - _lumG);
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(!(_loc6_ && Boolean(param2)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc6_)
                                          {
                                             §§goto(addr298);
                                          }
                                       }
                                       §§goto(addr323);
                                    }
                                    §§goto(addr355);
                                 }
                                 §§goto(addr358);
                              }
                              §§push(_loc3_);
                              if(!_loc6_)
                              {
                                 §§goto(addr329);
                              }
                              §§goto(addr343);
                           }
                           §§push(0.143);
                           if(!_loc6_)
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc7_)
                              {
                                 §§push(§§pop() + §§pop());
                              }
                           }
                           §§goto(addr323);
                        }
                        §§push(_lumG);
                        if(_loc7_)
                        {
                           §§push(_loc3_);
                           if(!(_loc6_ && _loc3_))
                           {
                              §§goto(addr275);
                           }
                        }
                        §§goto(addr323);
                     }
                     addr125:
                     §§push(§§pop() + §§pop());
                     if(_loc7_ || Boolean(param2))
                     {
                        addr133:
                        §§push(_loc4_);
                        if(_loc7_)
                        {
                           §§push(_lumG);
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(-§§pop());
                              if(!_loc6_)
                              {
                                 addr147:
                                 §§push(§§pop() * §§pop());
                                 if(!(_loc6_ && Boolean(param2)))
                                 {
                                    addr155:
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§goto(addr202);
                              }
                           }
                           addr186:
                           §§push(§§pop() + §§pop());
                           if(!_loc6_)
                           {
                              addr201:
                              §§push(_loc4_);
                              if(!(_loc6_ && Boolean(param2)))
                              {
                                 addr200:
                                 §§push(§§pop() * (1 - _lumB));
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§goto(addr202);
                        }
                        §§push(_loc3_);
                        if(_loc7_)
                        {
                           addr167:
                           §§push(_lumB);
                           if(_loc7_ || ColorMatrixFilterPlugin)
                           {
                              §§push(-§§pop());
                              if(_loc6_ && _loc3_)
                              {
                              }
                              §§goto(addr200);
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc7_)
                           {
                              §§goto(addr186);
                           }
                           §§goto(addr200);
                        }
                        §§goto(addr201);
                     }
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc6_)
                  {
                     §§push(§§pop() + §§pop());
                  }
                  §§goto(addr133);
               }
               addr156:
               §§push(_lumB);
               if(_loc7_ || Boolean(param2))
               {
                  §§goto(addr133);
               }
               §§goto(addr201);
            }
            §§push(_lumG);
            if(_loc7_)
            {
               §§push(_loc3_);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(_lumG);
                  if(!_loc6_)
                  {
                     §§push(-§§pop());
                     if(!_loc6_)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc7_)
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr133);
                     }
                     §§goto(addr167);
                  }
                  §§goto(addr147);
               }
               §§goto(addr155);
            }
            §§goto(addr156);
         }
         §§push(§§pop());
         if(!_loc6_)
         {
            param2 = §§pop();
            §§push(Math.cos(param2));
         }
         §§goto(addr59);
      }
      
      public static function setContrast(param1:Array, param2:Number) : Array
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            if(isNaN(param2))
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§push(param2);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(§§pop() + 0.01);
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc5_ && Boolean(param2))
                  {
                  }
                  var _loc3_:Array = null;
                  return applyMatrix(_loc3_,param1);
                  addr69:
               }
            }
            param2 = §§pop();
            §§goto(addr69);
            §§push(param2);
         }
         return param1;
      }
      
      public static function applyMatrix(param1:Array, param2:Array) : Array
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         if(!(_loc9_ && Boolean(param2)))
         {
            §§push(param1);
            if(_loc8_ || _loc3_)
            {
               §§push(§§pop() is Array);
               if(!(_loc9_ && Boolean(param2)))
               {
                  §§push(!§§pop());
                  if(_loc8_)
                  {
                  }
                  addr64:
                  addr63:
                  if(!§§pop())
                  {
                     if(_loc8_ || Boolean(param2))
                     {
                     }
                  }
                  var _loc3_:Array = [];
                  var _loc4_:* = 0;
                  var _loc5_:* = 0;
                  if(!(_loc9_ && Boolean(param2)))
                  {
                     _loc6_ = 0;
                  }
                  loop0:
                  while(true)
                  {
                     §§push(_loc6_);
                     loop1:
                     while(true)
                     {
                        §§push(4);
                        loop2:
                        while(§§pop() < §§pop())
                        {
                           §§push(0);
                           if(_loc8_)
                           {
                              _loc7_ = §§pop();
                              if(_loc8_ || Boolean(param2))
                              {
                                 do
                                 {
                                    §§push(_loc7_);
                                 }
                                 while(!(_loc9_ && Boolean(param1)));
                                 
                                 continue loop1;
                                 addr226:
                              }
                              addr272:
                              §§push(_loc6_);
                              if(!(_loc9_ && ColorMatrixFilterPlugin))
                              {
                                 §§push(1);
                                 if(!_loc8_)
                                 {
                                    continue;
                                 }
                                 addr284:
                                 §§push(int(§§pop() + §§pop()));
                                 if(!_loc8_)
                                 {
                                    continue loop1;
                                 }
                              }
                              _loc6_ = §§pop();
                              if(_loc9_)
                              {
                                 break;
                              }
                              continue loop0;
                           }
                           loop4:
                           while(true)
                           {
                              §§push(5);
                              if(!_loc8_)
                              {
                                 break;
                              }
                              while(true)
                              {
                                 if(§§pop() >= §§pop())
                                 {
                                    if(!_loc9_)
                                    {
                                       §§push(_loc4_);
                                       if(_loc9_)
                                       {
                                          continue loop1;
                                       }
                                       addr243:
                                       §§push(5);
                                       if(_loc9_ && Boolean(_loc3_))
                                       {
                                          break loop4;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!_loc9_)
                                       {
                                          addr254:
                                          §§push(§§pop());
                                          if(_loc8_ || Boolean(param1))
                                          {
                                             addr262:
                                             _loc4_ = §§pop();
                                             if(!_loc8_)
                                             {
                                                continue loop0;
                                             }
                                          }
                                          §§goto(addr272);
                                       }
                                       §§goto(addr284);
                                    }
                                    break loop2;
                                 }
                                 §§push(_loc7_);
                                 if(_loc9_)
                                 {
                                    continue loop1;
                                 }
                                 §§push(4);
                                 if(!_loc9_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc9_ && Boolean(param2))
                                       {
                                          continue loop0;
                                       }
                                       §§push(int(param1[_loc4_ + 4]));
                                       if(!_loc9_)
                                       {
                                          _loc5_ = §§pop();
                                          if(!_loc9_)
                                          {
                                             addr144:
                                             _loc3_[_loc4_ + _loc7_] = param1[_loc4_] * param2[_loc7_] + param1[_loc4_ + 1] * param2[_loc7_ + 5] + param1[_loc4_ + 2] * param2[_loc7_ + 10] + param1[_loc4_ + 3] * param2[_loc7_ + 15] + _loc5_;
                                             if(_loc9_ && Boolean(param2))
                                             {
                                                continue loop0;
                                             }
                                             addr201:
                                             §§push(_loc7_);
                                             if(!_loc8_)
                                             {
                                                break;
                                             }
                                             §§push(1);
                                             if(_loc9_)
                                             {
                                                continue;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc8_ || Boolean(param2))
                                             {
                                                §§push(§§pop());
                                                if(!(_loc9_ && Boolean(_loc3_)))
                                                {
                                                   _loc7_ = §§pop();
                                                   if(_loc9_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr272);
                                             }
                                             else
                                             {
                                                §§goto(addr254);
                                             }
                                          }
                                          §§goto(addr226);
                                       }
                                       else
                                       {
                                          §§goto(addr243);
                                       }
                                    }
                                    else
                                    {
                                       §§push(0);
                                       if(!_loc9_)
                                       {
                                          _loc5_ = §§pop();
                                          if(!_loc9_)
                                          {
                                             §§goto(addr144);
                                          }
                                          §§goto(addr201);
                                       }
                                    }
                                    §§goto(addr262);
                                 }
                                 §§goto(addr284);
                              }
                           }
                        }
                        return _loc3_;
                     }
                  }
               }
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(param1))
                  {
                     §§pop();
                     if(!_loc9_)
                     {
                        §§push(param2);
                        if(_loc9_)
                        {
                        }
                        §§goto(addr73);
                     }
                  }
               }
               §§goto(addr64);
            }
            §§push(§§pop() is Array);
            if(!_loc9_)
            {
               §§goto(addr63);
            }
            §§goto(addr64);
         }
         addr73:
         param2;
         return §§pop();
      }
      
      public static function setThreshold(param1:Array, param2:Number) : Array
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            if(isNaN(param2))
            {
               if(!_loc4_)
               {
                  return param1;
               }
            }
         }
         §§push(_lumR);
         if(_loc5_)
         {
            §§push(§§pop() * 256);
         }
         §§push(_lumG);
         if(_loc5_ || Boolean(param2))
         {
            §§push(§§pop() * 256);
         }
         §§push(_lumB);
         if(_loc5_ || Boolean(param2))
         {
            addr62:
            §§push(256);
            if(!(_loc4_ && _loc3_))
            {
               §§push(§§pop() * §§pop());
            }
            §§push(-256 * param2);
            §§push(_lumR);
            if(!_loc4_)
            {
               §§push(§§pop() * 256);
            }
            §§push(_lumG);
            if(!_loc4_)
            {
               §§push(§§pop() * 256);
            }
            §§push(_lumB);
            if(_loc5_)
            {
               addr95:
               §§push(256);
               if(!(_loc4_ && Boolean(param2)))
               {
                  §§push(§§pop() * §§pop());
               }
               §§push(-256 * param2);
               §§push(_lumR);
               if(_loc5_ || ColorMatrixFilterPlugin)
               {
                  §§push(§§pop() * 256);
               }
               §§push(_lumG);
               if(_loc5_)
               {
                  §§push(§§pop() * 256);
               }
               §§push(_lumB);
               if(!_loc4_)
               {
                  §§goto(addr133);
               }
               addr133:
               §§push(256);
               if(_loc5_ || Boolean(param1))
               {
                  §§push(§§pop() * §§pop());
               }
               var _loc3_:Array = null;
               return applyMatrix(_loc3_,param1);
               §§push(0);
            }
            §§goto(addr95);
            §§push(0);
         }
         §§goto(addr62);
         §§push(0);
      }
      
      public static function colorize(param1:Array, param2:Number, param3:Number = 1) : Array
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         if(_loc9_)
         {
            if(isNaN(param2))
            {
               if(!(_loc10_ && Boolean(param1)))
               {
                  return param1;
               }
               addr41:
               §§push(1);
               if(_loc9_ || Boolean(param2))
               {
                  §§push(§§pop());
                  if(!(_loc10_ && Boolean(param3)))
                  {
                     param3 = §§pop();
                  }
                  addr61:
                  §§push(§§pop() >> 16);
                  if(!_loc10_)
                  {
                     addr70:
                     addr74:
                     §§push(255);
                     if(!_loc10_)
                     {
                        §§push(§§pop() & §§pop());
                     }
                     §§push(§§pop() / §§pop());
                     if(!_loc10_)
                     {
                        §§push(§§pop());
                     }
                     var _loc4_:* = §§pop();
                     §§push(param2);
                     if(!_loc10_)
                     {
                        §§push(§§pop() >> 8);
                        if(!(_loc10_ && Boolean(param2)))
                        {
                           addr97:
                           §§push(255);
                           if(!(_loc10_ && Boolean(param3)))
                           {
                              §§push(§§pop() & §§pop());
                           }
                           §§push(§§pop() / §§pop());
                           if(!_loc10_)
                           {
                              §§push(§§pop());
                           }
                        }
                        §§goto(addr97);
                        §§push(255);
                     }
                     var _loc5_:* = §§pop();
                     §§push(param2);
                     if(_loc9_)
                     {
                        §§push((§§pop() & 0xFF) / 255);
                        if(_loc9_ || Boolean(param1))
                        {
                        }
                        addr117:
                        var _loc6_:* = §§pop();
                        §§push(1 - param3);
                        if(_loc9_ || Boolean(param1))
                        {
                           §§push(§§pop());
                        }
                        var _loc7_:* = §§pop();
                        §§push(_loc7_);
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           §§push(param3);
                           if(_loc9_)
                           {
                              §§push(_loc4_);
                              if(!(_loc10_ && Boolean(param3)))
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc10_)
                                 {
                                 }
                                 addr223:
                                 §§push(_lumG);
                                 if(!(_loc10_ && Boolean(param2)))
                                 {
                                    addr204:
                                    §§push(§§pop() * §§pop());
                                    §§push(param3);
                                    if(!(_loc10_ && Boolean(param2)))
                                    {
                                       addr212:
                                       §§push(_loc4_);
                                       if(_loc9_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc9_ || ColorMatrixFilterPlugin)
                                          {
                                          }
                                       }
                                       addr224:
                                       §§push(§§pop() * §§pop());
                                    }
                                 }
                                 §§goto(addr224);
                                 §§push(_lumB);
                              }
                              §§push(0);
                              §§push(0);
                              §§push(param3);
                              if(!_loc10_)
                              {
                                 §§push(_loc5_);
                                 if(_loc9_)
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(!_loc10_)
                                    {
                                       addr248:
                                       §§push(_lumR);
                                       if(!(_loc10_ && Boolean(param3)))
                                       {
                                          §§push(§§pop() * §§pop());
                                       }
                                       §§push(param3);
                                       if(_loc9_ || Boolean(param3))
                                       {
                                          §§push(_loc5_);
                                          if(!(_loc10_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc9_ || ColorMatrixFilterPlugin)
                                             {
                                                §§push(_lumG);
                                                if(_loc10_)
                                                {
                                                }
                                                addr300:
                                                addr290:
                                                §§push(§§pop() * §§pop());
                                                if(!(_loc10_ && Boolean(param3)))
                                                {
                                                   addr299:
                                                   §§push(§§pop() * _lumB);
                                                }
                                                §§push(0);
                                                §§push(0);
                                                §§push(param3);
                                                if(!(_loc10_ && Boolean(param3)))
                                                {
                                                   §§push(_loc6_);
                                                   if(_loc9_)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc10_ && Boolean(param3))
                                                      {
                                                      }
                                                      addr325:
                                                      §§push(param3);
                                                      if(_loc9_)
                                                      {
                                                         addr328:
                                                         §§push(_loc6_);
                                                         if(!_loc10_)
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            if(_loc10_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr346);
                                                      }
                                                      §§goto(addr343);
                                                   }
                                                   §§push(_lumG);
                                                   if(!(_loc10_ && ColorMatrixFilterPlugin))
                                                   {
                                                      addr343:
                                                      §§push(_loc7_);
                                                      if(!_loc10_)
                                                      {
                                                         §§goto(addr346);
                                                      }
                                                      addr346:
                                                      §§push(param3);
                                                      if(_loc9_)
                                                      {
                                                         §§push(_loc6_);
                                                         if(_loc9_ || ColorMatrixFilterPlugin)
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            if(!_loc10_)
                                                            {
                                                               §§push(_lumB);
                                                            }
                                                         }
                                                         §§push(§§pop() * §§pop());
                                                      }
                                                      var _loc8_:Array = null;
                                                      return applyMatrix(_loc8_,param1);
                                                      §§push(§§pop() * §§pop());
                                                   }
                                                   §§goto(addr346);
                                                }
                                                §§push(_lumR);
                                                if(_loc9_)
                                                {
                                                   §§goto(addr325);
                                                   §§push(§§pop() * §§pop());
                                                }
                                                §§goto(addr328);
                                             }
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc9_ || Boolean(param2))
                                          {
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§goto(addr300);
                                       }
                                       addr287:
                                       §§push(_loc5_);
                                       if(!_loc10_)
                                       {
                                          §§goto(addr290);
                                       }
                                       §§goto(addr299);
                                    }
                                 }
                                 addr284:
                                 §§push(param3);
                                 if(_loc9_)
                                 {
                                    §§goto(addr287);
                                 }
                                 §§goto(addr300);
                              }
                              §§push(_loc7_);
                              if(!_loc10_)
                              {
                                 §§goto(addr248);
                              }
                              §§goto(addr284);
                           }
                           §§push(_lumR);
                           if(!(_loc10_ && ColorMatrixFilterPlugin))
                           {
                              §§push(§§pop() * §§pop());
                              if(!(_loc10_ && Boolean(param1)))
                              {
                                 §§push(§§pop() + §§pop());
                              }
                              §§goto(addr204);
                           }
                           §§goto(addr223);
                        }
                        §§push(param3);
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           §§push(_loc4_);
                           if(!(_loc10_ && Boolean(param2)))
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc9_)
                              {
                                 §§goto(addr223);
                              }
                           }
                           §§goto(addr212);
                        }
                        §§goto(addr204);
                     }
                     §§goto(addr117);
                     §§push(§§pop());
                  }
               }
               §§goto(addr70);
               §§push(255);
            }
            else if(isNaN(param3))
            {
               if(_loc9_)
               {
                  §§goto(addr41);
               }
            }
         }
         §§push(param2);
         if(_loc9_)
         {
            §§goto(addr61);
         }
         §§goto(addr74);
      }
      
      public static function setBrightness(param1:Array, param2:Number) : Array
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            if(isNaN(param2))
            {
               if(!_loc4_)
               {
                  §§push(param1);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
               }
               §§goto(addr110);
            }
            else
            {
               §§push(param2);
               if(_loc3_)
               {
                  §§push(100);
                  if(!_loc4_)
                  {
                     addr73:
                     §§push(§§pop() * §§pop());
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(100);
                     }
                     param2 = §§pop();
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc4_ && Boolean(param2))
                  {
                  }
               }
               §§goto(addr73);
               §§push(§§pop());
            }
         }
         addr110:
         applyMatrix([1,0,0,0,param2,0,1,0,0,param2,0,0,1,0,param2,0,0,0,1,0,0,0,0,0,1],param1);
         return §§pop();
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            _target = param1;
            if(_loc6_ || Boolean(this))
            {
               _type = ColorMatrixFilter;
            }
         }
         var _loc4_:Object = param2;
         if(!_loc7_)
         {
            initFilter({
               "remove":param2.remove,
               "index":param2.index,
               "addFilter":param2.addFilter
            },new ColorMatrixFilter(_idMatrix.slice()),_propNames);
            if(_loc6_)
            {
               _matrix = ColorMatrixFilter(_filter).matrix;
            }
         }
         var _loc5_:Array = [];
         if(_loc6_ || Boolean(param3))
         {
            §§push(_loc4_.matrix == null);
            if(_loc6_)
            {
               §§push(!§§pop());
               if(!_loc7_)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param3)))
                     {
                        §§pop();
                        §§goto(addr103);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc6_)
               {
                  addr103:
                  if(!_loc7_)
                  {
                     §§push(_loc4_.matrix is Array);
                  }
                  _loc5_ = _loc4_.matrix;
                  if(_loc6_)
                  {
                     addr193:
                     _matrixTween = new EndArrayPlugin();
                     if(_loc6_)
                     {
                     }
                     §§goto(addr203);
                  }
                  _matrixTween.init(_matrix,_loc5_);
                  addr203:
                  return true;
               }
            }
            else
            {
               addr127:
               if(_loc4_.relative != true)
               {
                  §§push(_idMatrix);
               }
               _loc5_ = §§pop().slice();
               addr130:
               _loc5_ = setBrightness(_loc5_,_loc4_.brightness);
               _loc5_ = setContrast(_loc5_,_loc4_.contrast);
               _loc5_ = setHue(_loc5_,_loc4_.hue);
               _loc5_ = setSaturation(_loc5_,_loc4_.saturation);
               _loc5_ = setThreshold(_loc5_,_loc4_.threshold);
               if(!(_loc7_ && param2))
               {
                  if(isNaN(_loc4_.colorize))
                  {
                  }
                  §§goto(addr193);
               }
               _loc5_ = colorize(_loc5_,_loc4_.colorize,_loc4_.amount);
            }
            §§goto(addr193);
         }
         §§push(_matrix);
         if(_loc6_ || param2)
         {
            _loc5_ = §§pop().slice();
         }
         else
         {
            §§goto(addr127);
         }
         §§goto(addr130);
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            _matrixTween.changeFactor = param1;
            if(!(_loc2_ && _loc2_))
            {
               ColorMatrixFilter(_filter).matrix = _matrix;
               if(_loc2_ && Boolean(param1))
               {
               }
               §§goto(addr48);
            }
         }
         super.changeFactor = param1;
         addr48:
      }
   }
}

