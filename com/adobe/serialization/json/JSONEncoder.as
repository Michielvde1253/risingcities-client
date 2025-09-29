package com.adobe.serialization.json
{
   import flash.utils.describeType;
   
   public class JSONEncoder
   {
      private var jsonString:String;
      
      public function JSONEncoder(param1:*)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || param1)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         this.jsonString = this.convertToString(param1);
         addr29:
      }
      
      private function escapeString(param1:String) : String
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:* = null;
         var _loc6_:* = null;
         var _loc7_:* = null;
         var _loc2_:* = "";
         var _loc4_:Number = param1.length;
         var _loc5_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc5_);
            loop1:
            while(§§pop() < _loc4_)
            {
               §§push(param1);
               if(!_loc9_)
               {
                  §§push(_loc5_);
                  if(_loc10_ || Boolean(this))
                  {
                     §§push(§§pop().charAt(§§pop()));
                     if(_loc10_)
                     {
                        _loc3_ = §§pop();
                        if(!_loc9_)
                        {
                           §§push(_loc3_);
                           loop2:
                           while(true)
                           {
                              var _loc8_:* = §§pop();
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 §§push("\"");
                                 if(_loc10_ || Boolean(_loc2_))
                                 {
                                    §§push(_loc8_);
                                    if(_loc10_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc10_)
                                          {
                                             §§push(0);
                                             if(_loc9_ && Boolean(param1))
                                             {
                                                addr481:
                                             }
                                          }
                                          addr486:
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             loop14:
                                             switch(§§pop())
                                             {
                                                case 0:
                                                   §§push(_loc2_);
                                                   if(_loc10_ || Boolean(_loc2_))
                                                   {
                                                      §§push("\\\"");
                                                      if(!(_loc9_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(_loc9_)
                                                            {
                                                            }
                                                         }
                                                         addr523:
                                                         §§push(§§pop() + _loc2_);
                                                         if(!_loc9_)
                                                         {
                                                            addr527:
                                                            §§push(§§pop() + "\"");
                                                         }
                                                         break loop2;
                                                      }
                                                      addr83:
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc9_ && Boolean(_loc2_))
                                                      {
                                                         addr158:
                                                         _loc2_ = §§pop();
                                                         if(_loc9_)
                                                         {
                                                         }
                                                         break loop1;
                                                      }
                                                      _loc2_ = §§pop();
                                                      if(!_loc10_)
                                                      {
                                                         break;
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr228:
                                                      §§push(0);
                                                   }
                                                   addr497:
                                                   _loc5_++;
                                                   if(!(_loc10_ || Boolean(_loc3_)))
                                                   {
                                                      break loop1;
                                                   }
                                                   continue loop0;
                                                case 1:
                                                   addr296:
                                                   §§push(_loc2_);
                                                   if(_loc10_)
                                                   {
                                                      §§push("\\\\");
                                                      if(_loc10_)
                                                      {
                                                         §§goto(addr83);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr190:
                                                      §§push("\\t");
                                                      if(_loc10_)
                                                      {
                                                         addr304:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!(_loc10_ || Boolean(_loc2_)))
                                                            {
                                                               break;
                                                            }
                                                            addr204:
                                                            §§goto(addr497);
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(§§pop());
                                                            if(!_loc10_)
                                                            {
                                                               addr319:
                                                               while(true)
                                                               {
                                                                  §§push(_loc3_);
                                                                  addr320:
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop() + §§pop());
                                                                     if(!_loc10_)
                                                                     {
                                                                        continue loop2;
                                                                     }
                                                                     _loc2_ = §§pop();
                                                                     if(_loc10_)
                                                                     {
                                                                        addr327:
                                                                     }
                                                                  }
                                                               }
                                                               addr319:
                                                            }
                                                            §§goto(addr497);
                                                         }
                                                         addr304:
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc10_ || Boolean(param1))
                                                      {
                                                         §§goto(addr304);
                                                      }
                                                      §§goto(addr523);
                                                   }
                                                   break;
                                                   addr296:
                                                case 2:
                                                   §§push(_loc2_);
                                                   if(!(_loc9_ && Boolean(_loc2_)))
                                                   {
                                                      §§push("\\b");
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!_loc10_)
                                                            {
                                                               addr185:
                                                            }
                                                         }
                                                         §§goto(addr523);
                                                      }
                                                      else
                                                      {
                                                         addr217:
                                                         if(§§pop() < §§pop())
                                                         {
                                                            if(!(_loc9_ && Boolean(_loc3_)))
                                                            {
                                                               addr280:
                                                               §§push(_loc3_);
                                                               if(!_loc9_)
                                                               {
                                                                  §§goto(addr228);
                                                               }
                                                               while(true)
                                                               {
                                                                  §§push("\\u");
                                                                  if(!_loc9_)
                                                                  {
                                                                     §§push(_loc7_);
                                                                     if(_loc10_)
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc9_ && Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                        §§goto(addr296);
                                                                     }
                                                                     addr295:
                                                                     §§goto(addr296);
                                                                     §§push(§§pop() + §§pop());
                                                                  }
                                                                  §§goto(addr295);
                                                               }
                                                               addr280:
                                                            }
                                                            while(true)
                                                            {
                                                               §§push("00");
                                                               if(!_loc9_)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc10_)
                                                                     {
                                                                        _loc7_ = §§pop();
                                                                        if(_loc10_ || Boolean(_loc2_))
                                                                        {
                                                                           break loop14;
                                                                        }
                                                                        continue loop0;
                                                                     }
                                                                     §§goto(addr319);
                                                                  }
                                                                  addr266:
                                                               }
                                                               break loop2;
                                                            }
                                                            addr252:
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc2_);
                                                            if(_loc10_ || Boolean(param1))
                                                            {
                                                               §§goto(addr319);
                                                            }
                                                         }
                                                         §§goto(addr324);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr123:
                                                      §§push("\\f");
                                                      if(!(_loc9_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!_loc10_)
                                                            {
                                                               §§goto(addr204);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr150:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr497);
                                                   }
                                                   §§goto(addr304);
                                                case 3:
                                                   §§push(_loc2_);
                                                   if(!_loc9_)
                                                   {
                                                      §§goto(addr123);
                                                   }
                                                   else
                                                   {
                                                      addr214:
                                                      §§push(" ");
                                                      if(_loc10_)
                                                      {
                                                         §§goto(addr217);
                                                      }
                                                      §§goto(addr296);
                                                   }
                                                case 4:
                                                   §§push(_loc2_);
                                                   if(!(_loc9_ && Boolean(param1)))
                                                   {
                                                      §§push("\\n");
                                                      if(!_loc9_)
                                                      {
                                                         §§goto(addr150);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr217);
                                                      }
                                                   }
                                                   break;
                                                case 5:
                                                   §§push(_loc2_);
                                                   if(!(_loc9_ && Boolean(param1)))
                                                   {
                                                      §§push("\\r");
                                                      if(!_loc9_)
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc10_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            if(!(_loc9_ && Boolean(_loc3_)))
                                                            {
                                                               §§goto(addr185);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr327);
                                                            }
                                                         }
                                                         break loop2;
                                                      }
                                                      §§goto(addr296);
                                                      §§goto(addr497);
                                                   }
                                                   else
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc9_)
                                                         {
                                                            _loc6_ = §§pop();
                                                            if(!_loc10_)
                                                            {
                                                               continue loop2;
                                                            }
                                                         }
                                                      }
                                                      addr235:
                                                   }
                                                   §§goto(addr320);
                                                case 6:
                                                   §§push(_loc2_);
                                                   if(_loc10_)
                                                   {
                                                      §§goto(addr190);
                                                   }
                                                   §§goto(addr280);
                                                default:
                                                   §§push(_loc3_);
                                                   if(_loc10_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr214);
                                                   }
                                                   §§goto(addr280);
                                             }
                                             continue loop9;
                                          }
                                          continue loop1;
                                       }
                                       §§push("\\");
                                       if(!(_loc9_ && Boolean(_loc2_)))
                                       {
                                          §§push(_loc8_);
                                          if(_loc10_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!_loc9_)
                                                {
                                                   §§push(1);
                                                   if(_loc9_ && Boolean(this))
                                                   {
                                                      addr405:
                                                   }
                                                }
                                                else
                                                {
                                                   addr461:
                                                   §§push(5);
                                                   if(_loc9_ && Boolean(_loc2_))
                                                   {
                                                      §§goto(addr481);
                                                   }
                                                   else
                                                   {
                                                      addr469:
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push("\b");
                                                if(_loc9_ && Boolean(this))
                                                {
                                                }
                                                addr471:
                                                §§push(_loc8_);
                                             }
                                             §§goto(addr486);
                                          }
                                          addr435:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc9_ && Boolean(_loc3_)))
                                             {
                                                addr443:
                                                §§push(4);
                                                if(_loc10_ || Boolean(_loc3_))
                                                {
                                                   addr451:
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr461);
                                             }
                                             §§goto(addr469);
                                          }
                                          else
                                          {
                                             §§push("\r");
                                             if(_loc9_)
                                             {
                                             }
                                             §§goto(addr471);
                                          }
                                       }
                                       addr455:
                                       §§push(_loc8_);
                                       if(!_loc9_)
                                       {
                                          addr458:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc10_)
                                             {
                                                §§goto(addr461);
                                             }
                                             §§goto(addr486);
                                          }
                                          else
                                          {
                                             §§goto(addr471);
                                             §§push("\t");
                                          }
                                       }
                                       addr473:
                                       §§push(6);
                                       if(_loc10_ || Boolean(this))
                                       {
                                          §§goto(addr481);
                                       }
                                       §§goto(addr486);
                                    }
                                    addr472:
                                    if(§§pop() === §§pop())
                                    {
                                       §§goto(addr473);
                                    }
                                    else
                                    {
                                       §§push(7);
                                    }
                                    §§goto(addr486);
                                 }
                                 §§push(_loc8_);
                                 if(!_loc9_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc9_ && Boolean(param1)))
                                       {
                                          §§push(2);
                                          if(!_loc9_)
                                          {
                                             §§goto(addr405);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr443);
                                       }
                                       §§goto(addr451);
                                    }
                                    else
                                    {
                                       §§push("\f");
                                       if(_loc10_)
                                       {
                                          §§push(_loc8_);
                                          if(_loc10_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr458);
                                       }
                                       §§goto(addr455);
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr486);
                                 }
                                 else
                                 {
                                    §§push("\n");
                                    if(_loc10_)
                                    {
                                       §§push(_loc8_);
                                       if(!_loc9_)
                                       {
                                          §§goto(addr435);
                                       }
                                       §§goto(addr472);
                                    }
                                    §§goto(addr455);
                                 }
                              }
                              §§push(3);
                              if(!(_loc10_ || Boolean(_loc2_)))
                              {
                                 §§goto(addr481);
                              }
                              §§goto(addr486);
                           }
                           return §§pop();
                        }
                        addr310:
                        §§goto(addr327);
                     }
                     _loc2_ = §§pop();
                     if(!_loc9_)
                     {
                        §§goto(addr310);
                     }
                     break;
                  }
                  while(true)
                  {
                     §§push(§§pop().charCodeAt(§§pop()).toString(16));
                     if(!_loc9_)
                     {
                        §§goto(addr235);
                     }
                     §§goto(addr319);
                  }
               }
               while(true)
               {
                  if(§§pop().length == 2)
                  {
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        §§goto(addr252);
                     }
                     §§goto(addr497);
                  }
                  else
                  {
                     §§push("000");
                     if(_loc10_)
                     {
                        §§goto(addr266);
                     }
                  }
                  §§goto(addr523);
               }
            }
            §§push("\"");
            if(!(_loc9_ && Boolean(this)))
            {
               §§goto(addr523);
            }
            §§goto(addr527);
         }
      }
      
      private function arrayToString(param1:Array) : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            §§push(_loc2_);
            if(!_loc5_)
            {
               if(§§pop().length > 0)
               {
                  if(!(_loc4_ || Boolean(_loc3_)))
                  {
                     continue;
                  }
                  §§push(_loc2_);
                  if(!_loc5_)
                  {
                     §§push(§§pop() + ",");
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc2_ = §§pop();
                        if(_loc5_ && Boolean(param1))
                        {
                        }
                        break;
                     }
                     §§goto(addr94);
                  }
               }
               §§push(_loc2_);
               if(_loc4_)
               {
               }
               addr69:
               _loc2_ = §§pop();
               if(!_loc5_)
               {
                  _loc3_++;
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break;
                  }
               }
               continue;
            }
            §§goto(addr69);
            §§push(§§pop() + this.convertToString(param1[_loc3_]));
         }
         §§push("[");
         if(_loc4_)
         {
            addr94:
            §§push(§§pop() + _loc2_);
            if(_loc4_)
            {
               addr98:
               §§push(§§pop() + "]");
            }
            return §§pop();
         }
         §§goto(addr98);
      }
      
      public function getString() : String
      {
         return this.jsonString;
      }
      
      private function objectToString(param1:Object) : String
      {
         var value:Object;
         var s:String;
         var classInfo:XML;
         var key:String;
         var v:XML;
         var o:Object;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         §§push(§§newactivation());
         if(_loc11_ || Boolean(param1))
         {
            §§push(null);
            if(!_loc10_)
            {
               §§pop().§§slot[4] = §§pop();
               addr61:
               if(_loc11_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(!_loc10_)
                  {
                     §§push(null);
                     if(_loc11_ || _loc3_)
                     {
                        §§pop().§§slot[5] = §§pop();
                        if(_loc11_)
                        {
                           §§push(§§newactivation());
                           if(_loc10_)
                           {
                           }
                           addr69:
                           §§pop().§§slot[1] = param1;
                           if(_loc10_)
                           {
                           }
                           §§goto(addr97);
                        }
                        §§goto(addr73);
                     }
                  }
                  §§push(null);
               }
               §§push(§§newactivation());
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  §§goto(addr69);
               }
            }
            §§pop().§§slot[6] = §§pop();
            if(!_loc10_)
            {
               §§goto(addr61);
            }
            addr73:
            §§push(§§newactivation());
            if(_loc11_ || Boolean(_loc3_))
            {
            }
            addr97:
            §§goto(addr96);
         }
         §§pop().§§slot[2] = "";
         if(_loc11_)
         {
            §§push(§§newactivation());
            if(_loc11_)
            {
               §§pop().§§slot[3] = describeType(o);
               if(_loc10_)
               {
               }
               §§goto(addr102);
            }
            §§goto(addr69);
         }
         addr96:
         if(classInfo.@name.toString() == "Object")
         {
            addr102:
            var _loc3_:int = 0;
            var _loc4_:* = o;
            while(true)
            {
               §§push(§§hasnext(_loc4_,_loc3_));
               if(_loc11_)
               {
                  if(!§§pop())
                  {
                     if(!_loc10_)
                     {
                        if(_loc11_)
                        {
                           if(_loc11_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr583);
                     }
                  }
                  else
                  {
                     §§push(§§newactivation());
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        §§push(§§nextname(_loc3_,_loc4_));
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           §§pop().§§slot[5] = §§pop();
                           if(!(_loc10_ && Boolean(this)))
                           {
                              §§push(§§newactivation());
                              if(!_loc10_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    §§pop().§§slot[4] = §§pop().§§slot[1][key];
                                    if(_loc11_ || Boolean(this))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc10_)
                                       {
                                       }
                                       addr215:
                                       §§push(s);
                                       if(!(_loc10_ && Boolean(this)))
                                       {
                                          addr223:
                                          §§push(this.escapeString(key) + ":");
                                          if(!(_loc10_ && Boolean(this)))
                                          {
                                             addr236:
                                             §§push(§§pop() + this.convertToString(value));
                                          }
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§pop().§§slot[2] = §§pop();
                                       continue;
                                    }
                                 }
                                 addr196:
                                 §§push(§§pop().§§slot[2]);
                                 if(_loc10_)
                                 {
                                 }
                                 §§goto(addr223);
                              }
                           }
                           addr185:
                           §§push(§§newactivation());
                           if(!_loc10_)
                           {
                              §§push(§§newactivation());
                              if(!(_loc10_ && Boolean(param1)))
                              {
                                 §§goto(addr196);
                              }
                           }
                           §§goto(addr215);
                        }
                        §§push(",");
                        if(!_loc10_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc11_ || Boolean(this))
                           {
                              §§pop().§§slot[2] = §§pop();
                              if(_loc10_)
                              {
                                 continue;
                              }
                              addr213:
                              §§goto(addr215);
                              §§push(§§newactivation());
                           }
                           §§goto(addr223);
                        }
                        §§goto(addr236);
                     }
                     if(§§pop().§§slot[4] is Function)
                     {
                        if(_loc11_ || Boolean(this))
                        {
                        }
                        continue;
                     }
                     §§push(§§newactivation());
                     if(_loc11_)
                     {
                        if(§§pop().§§slot[2].length > 0)
                        {
                           if(!_loc10_)
                           {
                              §§goto(addr185);
                           }
                        }
                        §§goto(addr213);
                     }
                     §§goto(addr215);
                  }
               }
               else
               {
                  loop13:
                  while(true)
                  {
                     if(§§pop())
                     {
                        §§push(§§newactivation());
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           §§pop().§§slot[6] = §§nextvalue(_loc3_,_loc4_);
                           if(!(_loc10_ && _loc2_))
                           {
                              §§push(§§newactivation());
                              if(_loc11_ || _loc2_)
                              {
                                 §§push(Boolean(§§pop().§§slot[6].metadata));
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc11_)
                                       {
                                          §§pop();
                                          addr540:
                                          if(_loc11_ || Boolean(param1))
                                          {
                                          }
                                          while(true)
                                          {
                                             §§push(§§newactivation());
                                          }
                                          addr540:
                                       }
                                    }
                                 }
                                 addr494:
                                 if(§§pop())
                                 {
                                    addr579:
                                    if(!(_loc11_ || _loc2_))
                                    {
                                       addr512:
                                       while(true)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc11_)
                                          {
                                          }
                                       }
                                       addr512:
                                    }
                                    while(true)
                                    {
                                       continue loop13;
                                    }
                                    addr579:
                                 }
                                 else
                                 {
                                    §§push(§§newactivation());
                                    if(_loc11_)
                                    {
                                    }
                                 }
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc10_)
                                    {
                                       §§push(§§pop().§§slot[2]);
                                       if(!_loc10_)
                                       {
                                          §§push(",");
                                          if(_loc11_ || _loc2_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc10_ && Boolean(this)))
                                             {
                                                §§pop().§§slot[2] = §§pop();
                                                if(_loc11_)
                                                {
                                                   §§goto(addr540);
                                                }
                                                §§goto(addr579);
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop());
                                                addr578:
                                                while(true)
                                                {
                                                   §§pop().§§slot[2] = §§pop();
                                                   §§goto(addr579);
                                                }
                                             }
                                             addr577:
                                          }
                                          while(true)
                                          {
                                             §§goto(addr577);
                                          }
                                          addr576:
                                       }
                                       while(true)
                                       {
                                          §§push(this.escapeString(v.@name.toString()) + ":");
                                          if(!(_loc10_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() + this.convertToString(o[v.@name]));
                                          }
                                          §§goto(addr576);
                                       }
                                       addr545:
                                    }
                                    addr542:
                                    while(true)
                                    {
                                       §§push(§§pop().§§slot[2]);
                                       if(!_loc10_)
                                       {
                                          §§goto(addr545);
                                       }
                                       §§goto(addr578);
                                    }
                                 }
                              }
                              if(§§pop().§§slot[2].length > 0)
                              {
                                 if(_loc11_)
                                 {
                                    §§goto(addr512);
                                 }
                              }
                              §§goto(addr540);
                           }
                           var _loc6_:int = 0;
                           var _loc7_:* = §§checkfilter(v.metadata);
                           var _loc5_:* = new XMLList("");
                           if(_loc11_ || Boolean(_loc3_))
                           {
                           }
                           v.metadata.(if(!_loc10_)
                           {
                              if(@name != "Transient")
                              {
                                 continue loop2;
                              }
                              if(_loc10_)
                              {
                                 continue loop2;
                              }
                           }, _loc5_[_loc6_] = _loc8_, false);
                           §§goto(addr494);
                           §§push(_loc5_.length() > 0);
                        }
                        while(true)
                        {
                           §§goto(addr542);
                        }
                     }
                  }
               }
            }
         }
         else
         {
            _loc3_ = 0;
            if(!(_loc10_ && Boolean(param1)))
            {
               _loc6_ = 0;
               _loc7_ = §§checkfilter(classInfo..*);
               _loc5_ = new XMLList("");
               if(_loc11_ || Boolean(this))
               {
               }
               classInfo..*.(if(_loc11_)
               {
                  §§push(name() == "variable");
                  if(_loc11_)
                  {
                     §§push(§§pop());
                     if(_loc11_ || Boolean(param1))
                     {
                        addr359:
                        if(!§§pop())
                        {
                           if(_loc11_ || _loc2_)
                           {
                              §§pop();
                              if(_loc11_ || Boolean(this))
                              {
                                 §§push(name() == "accessor");
                                 if(_loc10_)
                                 {
                                 }
                              }
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              _loc5_[_loc6_] = _loc8_;
                           }
                        }
                        continue loop0;
                     }
                     if(§§pop())
                     {
                        if(_loc10_)
                        {
                        }
                     }
                     §§goto(addr359);
                  }
                  §§pop();
                  if(_loc10_)
                  {
                     continue loop0;
                  }
               }, §§goto(addr359), §§push(attribute("access").charAt(0) == "r"), false);
               _loc4_ = _loc5_;
               if(_loc11_ || Boolean(this))
               {
                  §§goto(addr579);
               }
               §§goto(addr512);
            }
         }
         addr583:
         §§push("{");
         if(!_loc10_)
         {
            §§push(§§pop() + s);
            if(!_loc10_)
            {
               §§push(§§pop() + "}");
            }
         }
         return §§pop();
      }
      
      private function convertToString(param1:*) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(param1 is String);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ || param1)
                  {
                     §§push(this.escapeString(param1 as String));
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                     addr74:
                     return §§pop();
                     addr65:
                  }
               }
               else
               {
                  §§push(param1 is Number);
                  if(_loc2_ || param1)
                  {
                  }
                  addr133:
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(this.arrayToString(param1 as Array));
                        if(!(_loc3_ && _loc3_))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr197);
                  }
                  else
                  {
                     addr161:
                     §§push(param1 is Object);
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr191);
                     }
                     §§pop();
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(param1 == null);
                        if(!_loc3_)
                        {
                           addr190:
                           §§push(!§§pop());
                        }
                        §§goto(addr191);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(isFinite(param1 as Number))
               {
                  if(_loc2_)
                  {
                     §§push(param1.toString());
                     if(!_loc3_)
                     {
                        §§goto(addr65);
                     }
                  }
                  else
                  {
                     §§goto(addr161);
                  }
                  §§goto(addr197);
               }
               else
               {
                  §§push("null");
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr74);
                  }
               }
               §§goto(addr191);
            }
            else
            {
               §§push(param1 is Boolean);
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        if(param1)
                        {
                           if(_loc2_)
                           {
                              §§push("true");
                              if(_loc3_ && _loc2_)
                              {
                              }
                              §§goto(addr124);
                           }
                        }
                        else
                        {
                           §§push("false");
                           if(_loc2_ || Boolean(this))
                           {
                              addr124:
                              return §§pop();
                           }
                        }
                        §§goto(addr191);
                     }
                  }
                  else
                  {
                     §§push(param1 is Array);
                     if(!_loc3_)
                     {
                        §§goto(addr133);
                     }
                     §§goto(addr190);
                  }
                  §§goto(addr191);
               }
            }
            addr191:
            if(§§pop())
            {
               if(_loc2_)
               {
               }
            }
            return "null";
         }
         addr197:
         this.objectToString(param1);
         return §§pop();
      }
   }
}

