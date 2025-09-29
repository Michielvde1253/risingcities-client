package com.adobe.utils
{
   public class IntUtil
   {
      private static var hexChars:String = "0123456789abcdef";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         hexChars = "0123456789abcdef";
      }
      
      public function IntUtil()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public static function toHex(param1:int, param2:Boolean = false) : String
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc3_:* = "";
         if(_loc6_ || IntUtil)
         {
            if(param2)
            {
               if(_loc7_ && IntUtil)
               {
               }
               addr37:
               loop1:
               while(true)
               {
                  §§push(_loc4_);
                  if(_loc6_ || Boolean(param1))
                  {
                     §§push(4);
                     if(_loc6_)
                     {
                        if(§§pop() >= §§pop())
                        {
                           if(_loc7_ && Boolean(_loc3_))
                           {
                           }
                        }
                        else
                        {
                           §§push(_loc3_);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              §§push(hexChars);
                              if(_loc6_)
                              {
                                 §§push(param1);
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(3);
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§push(_loc4_);
                                       if(!(_loc7_ && Boolean(param1)))
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(!_loc7_)
                                          {
                                             §§push(8);
                                             if(_loc6_)
                                             {
                                                §§push(§§pop() * §§pop());
                                                if(_loc6_)
                                                {
                                                   §§push(4);
                                                   if(_loc6_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(!(_loc7_ && IntUtil))
                                                      {
                                                         addr215:
                                                         §§push(§§pop() >> §§pop());
                                                         if(_loc7_)
                                                         {
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(15);
                                                            addr216:
                                                            while(true)
                                                            {
                                                               §§push(§§pop() & §§pop());
                                                               §§goto(addr217);
                                                            }
                                                         }
                                                         addr215:
                                                      }
                                                   }
                                                }
                                                while(true)
                                                {
                                                   §§push(4);
                                                }
                                                addr210:
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop() + §§pop());
                                             }
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop() >> §§pop());
                                             if(!_loc7_)
                                             {
                                                §§goto(addr215);
                                             }
                                             addr217:
                                             §§goto(addr259);
                                          }
                                          addr212:
                                       }
                                       while(true)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc7_ && IntUtil))
                                          {
                                             §§goto(addr210);
                                          }
                                          §§goto(addr212);
                                       }
                                       addr202:
                                    }
                                    addr105:
                                    §§push(§§pop() & §§pop());
                                    if(_loc6_)
                                    {
                                       §§push(§§pop() + (§§pop().charAt(§§pop()) + hexChars.charAt(param1 >> (3 - _loc4_) * 8 & 0x0F)));
                                       if(_loc6_)
                                       {
                                       }
                                       §§goto(addr259);
                                    }
                                    §§goto(addr215);
                                 }
                                 §§push(15);
                                 if(_loc6_ || param2)
                                 {
                                    §§goto(addr105);
                                 }
                                 while(true)
                                 {
                                    §§goto(addr202);
                                 }
                                 addr201:
                              }
                              while(true)
                              {
                                 §§push(param1);
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    §§push(_loc5_);
                                    if(_loc6_)
                                    {
                                       §§goto(addr201);
                                    }
                                    §§goto(addr216);
                                 }
                                 §§goto(addr217);
                              }
                              addr190:
                           }
                           _loc3_ = §§pop();
                           if(_loc6_ || IntUtil)
                           {
                              _loc4_++;
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 continue;
                              }
                              §§goto(addr255);
                           }
                        }
                        addr258:
                        addr259:
                        while(true)
                        {
                           §§push(§§pop() + (§§pop().charAt(§§pop()) + hexChars.charAt(param1 >> _loc5_ * 8 & 0x0F)));
                           if(_loc6_ || IntUtil)
                           {
                              _loc3_ = §§pop();
                              addr255:
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 _loc5_++;
                                 if(_loc6_)
                                 {
                                 }
                              }
                              while(true)
                              {
                                 §§push(_loc5_);
                                 break loop1;
                              }
                              addr255:
                           }
                           break;
                        }
                        return §§pop();
                        §§push(_loc3_);
                     }
                     while(true)
                     {
                        if(§§pop() < §§pop())
                        {
                           §§push(_loc3_);
                           if(!_loc7_)
                           {
                              §§goto(addr190);
                              §§push(hexChars);
                           }
                           §§goto(addr259);
                        }
                        §§goto(addr258);
                     }
                     addr257:
                  }
                  break;
               }
            }
            else
            {
               §§push(0);
               if(!(_loc7_ && param2))
               {
                  _loc5_ = §§pop();
                  if(_loc6_ || param2)
                  {
                  }
                  §§goto(addr255);
               }
            }
            while(true)
            {
               §§goto(addr257);
            }
         }
         _loc4_ = 0;
         §§goto(addr37);
      }
      
      public static function ror(param1:int, param2:int) : uint
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(32);
         if(!(_loc5_ && IntUtil))
         {
            §§push(int(§§pop() - param2));
         }
         var _loc3_:* = §§pop();
         §§push(param1);
         if(_loc4_ || Boolean(param1))
         {
            §§push(_loc3_);
            if(!_loc5_)
            {
               §§push(§§pop() << §§pop());
               if(_loc4_ || _loc3_)
               {
               }
               §§goto(addr64);
            }
            addr59:
            addr64:
            return §§pop();
            §§push(§§pop() | §§pop() >>> 32 - _loc3_);
         }
         §§goto(addr59);
         §§push(param1);
      }
      
      public static function rol(param1:int, param2:int) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         if(_loc3_ || Boolean(param2))
         {
            §§push(param2);
            if(_loc3_ || Boolean(param1))
            {
               §§push(§§pop() << §§pop());
               if(_loc4_)
               {
               }
               §§goto(addr45);
            }
            addr40:
            addr45:
            return §§pop();
            §§push(§§pop() | §§pop() >>> 32 - param2);
         }
         §§goto(addr40);
         §§push(param1);
      }
   }
}

