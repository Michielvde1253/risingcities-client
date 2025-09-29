package net.bigpoint.eventstream
{
   import flash.utils.ByteArray;
   
   public class Base64
   {
      private static const BASE64_CHARS:String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";
      
      public static const version:String = "1.1.0";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         BASE64_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";
         if(_loc2_)
         {
            version = "1.1.0";
         }
      }
      
      public function Base64()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
         throw new Error("Base64 class is static container only");
      }
      
      public static function encode(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ByteArray = new ByteArray();
         if(_loc4_ || Boolean(param1))
         {
            _loc2_.writeUTFBytes(param1);
         }
         return encodeByteArray(_loc2_);
      }
      
      public static function encodeByteArray(param1:ByteArray) : String
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:Array = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc2_:* = "";
         var _loc4_:Array = new Array(4);
         if(_loc8_)
         {
            param1.position = 0;
         }
         loop0:
         while(param1.bytesAvailable > 0)
         {
            _loc3_ = new Array();
            if(!_loc9_)
            {
               §§push(0);
               if(_loc8_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(_loc8_ || Boolean(param1))
                  {
                     _loc5_ = §§pop();
                     if(!_loc9_)
                     {
                        while(true)
                        {
                           §§push(_loc5_);
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                           break;
                        }
                        while(true)
                        {
                           §§push(§§pop() + 1);
                           if(_loc8_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 while(true)
                                 {
                                    _loc6_ = §§pop();
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                    }
                                    break;
                                 }
                                 loop5:
                                 while(true)
                                 {
                                    §§push(_loc7_);
                                    addr340:
                                    while(true)
                                    {
                                       if(§§pop() >= _loc4_.length)
                                       {
                                          continue loop0;
                                       }
                                       §§push(_loc2_);
                                       if(!_loc9_)
                                       {
                                          §§push(§§pop() + BASE64_CHARS.charAt(_loc4_[_loc7_]));
                                       }
                                       _loc2_ = §§pop();
                                       if(_loc9_ && Base64)
                                       {
                                          continue loop5;
                                       }
                                    }
                                 }
                                 addr339:
                              }
                              while(true)
                              {
                                 _loc7_ = §§pop();
                                 if(!_loc8_)
                                 {
                                    continue loop0;
                                 }
                                 §§goto(addr339);
                              }
                              addr336:
                           }
                           break;
                        }
                        while(true)
                        {
                           §§push(§§pop());
                           if(!_loc9_)
                           {
                              §§goto(addr336);
                           }
                           §§goto(addr340);
                        }
                        addr333:
                     }
                     while(true)
                     {
                        §§push(_loc7_);
                        if(_loc8_ || Boolean(param1))
                        {
                           while(true)
                           {
                              §§goto(addr333);
                           }
                        }
                        §§goto(addr340);
                     }
                  }
                  loop9:
                  while(true)
                  {
                     §§push(3);
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() < §§pop());
                        if(_loc8_)
                        {
                           if(§§pop())
                           {
                              if(_loc9_ && Boolean(_loc3_))
                              {
                              }
                           }
                           addr140:
                           if(!§§pop())
                           {
                              if(_loc8_ || Base64)
                              {
                                 _loc4_[0] = (_loc3_[0] & 0xFC) >> 2;
                                 if(!(_loc9_ && Base64))
                                 {
                                    _loc4_[1] = (_loc3_[0] & 3) << 4 | _loc3_[1] >> 4;
                                    if(_loc8_ || Boolean(_loc3_))
                                    {
                                       _loc4_[2] = (_loc3_[1] & 0x0F) << 2 | _loc3_[2] >> 6;
                                       if(_loc8_)
                                       {
                                          _loc4_[3] = _loc3_[2] & 0x3F;
                                          if(!_loc9_)
                                          {
                                             §§push(_loc3_.length);
                                             if(_loc8_)
                                             {
                                                addr228:
                                                _loc6_ = §§pop();
                                                if(!(_loc9_ && Boolean(_loc3_)))
                                                {
                                                   addr236:
                                                }
                                             }
                                             while(true)
                                             {
                                                break loop9;
                                             }
                                             addr281:
                                          }
                                          addr297:
                                          §§goto(addr270);
                                       }
                                    }
                                 }
                              }
                              addr285:
                              §§push(0);
                           }
                           else
                           {
                              _loc3_[_loc5_] = param1.readUnsignedByte();
                              if(!(_loc9_ && Boolean(param1)))
                              {
                                 §§push(_loc5_);
                                 if(_loc9_ && Boolean(_loc3_))
                                 {
                                    continue;
                                 }
                                 §§push(§§pop() + 1);
                                 if(!(_loc9_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(_loc8_)
                                    {
                                       _loc5_ = §§pop();
                                       if(_loc8_)
                                       {
                                          §§goto(addr100);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr228);
                                    }
                                    §§goto(addr236);
                                 }
                                 §§goto(addr333);
                              }
                           }
                           while(true)
                           {
                              §§push(_loc6_);
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§goto(addr259);
                              }
                              §§goto(addr270);
                           }
                           addr251:
                        }
                        §§pop();
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           §§goto(addr140);
                           §§push(param1.bytesAvailable > 0);
                        }
                        §§goto(addr285);
                     }
                     break;
                  }
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(_loc9_)
                        {
                        }
                        §§goto(addr317);
                     }
                     else
                     {
                        _loc4_[_loc6_ + 1] = 64;
                        if(!(_loc9_ && Base64))
                        {
                           §§goto(addr251);
                        }
                     }
                     §§goto(addr285);
                  }
               }
               §§push(§§pop());
               if(_loc8_)
               {
                  _loc7_ = §§pop();
                  if(_loc9_ && Base64)
                  {
                     continue;
                  }
                  §§goto(addr297);
               }
               §§goto(addr332);
            }
            while(true)
            {
               §§push(_loc6_);
               if(!_loc9_)
               {
                  §§goto(addr281);
               }
               break;
            }
            §§goto(addr270);
         }
         return _loc2_;
      }
      
      public static function decode(param1:String) : String
      {
         var _loc2_:ByteArray = decodeToByteArray(param1);
         return _loc2_.readUTFBytes(_loc2_.length);
      }
      
      public static function decodeToByteArray(param1:String) : ByteArray
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc2_:ByteArray = new ByteArray();
         var _loc3_:Array = new Array(4);
         var _loc4_:Array = new Array(3);
         var _loc5_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc5_);
            loop1:
            while(true)
            {
               if(§§pop() >= param1.length)
               {
                  if(_loc9_ && Boolean(_loc3_))
                  {
                  }
                  §§goto(addr331);
               }
               §§push(0);
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(_loc8_)
                  {
                     _loc6_ = §§pop();
                     if(_loc9_ && Boolean(param1))
                     {
                        continue loop0;
                     }
                     loop2:
                     while(true)
                     {
                        §§push(_loc6_);
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           loop3:
                           while(true)
                           {
                              §§push(4);
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop() < §§pop());
                                 if(_loc8_ || Boolean(_loc2_))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc9_)
                                       {
                                          §§pop();
                                          if(!_loc9_)
                                          {
                                             §§push(_loc5_);
                                             if(_loc8_ || Boolean(param1))
                                             {
                                             }
                                             addr222:
                                             _loc7_ = §§pop();
                                             if(_loc9_)
                                             {
                                             }
                                          }
                                          addr225:
                                          loop7:
                                          while(true)
                                          {
                                             §§push(_loc7_);
                                             if(_loc9_)
                                             {
                                                break;
                                             }
                                             while(true)
                                             {
                                                if(§§pop() >= _loc4_.length)
                                                {
                                                   if(_loc9_ && Boolean(param1))
                                                   {
                                                      continue loop0;
                                                   }
                                                   addr289:
                                                   §§push(_loc5_);
                                                   if(_loc9_ && Boolean(_loc3_))
                                                   {
                                                   }
                                                   _loc5_ = §§pop();
                                                   if(!_loc9_)
                                                   {
                                                      continue loop0;
                                                   }
                                                }
                                                else if(_loc3_[_loc7_ + 1] == 64)
                                                {
                                                   if(!_loc9_)
                                                   {
                                                      addr236:
                                                      §§goto(addr289);
                                                   }
                                                   else
                                                   {
                                                      addr249:
                                                      §§push(_loc7_);
                                                      if(_loc8_)
                                                      {
                                                         §§push(§§pop() + 1);
                                                         if(_loc8_ || Base64)
                                                         {
                                                            addr260:
                                                            §§push(§§pop());
                                                            if(!(_loc9_ && Boolean(param1)))
                                                            {
                                                               _loc7_ = §§pop();
                                                               if(!(_loc9_ && Base64))
                                                               {
                                                                  continue loop7;
                                                               }
                                                               continue loop0;
                                                            }
                                                         }
                                                         addr299:
                                                         §§push(§§pop());
                                                         if(!(_loc8_ || Base64))
                                                         {
                                                            break loop7;
                                                         }
                                                         §§goto(addr289);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   _loc2_.writeByte(_loc4_[_loc7_]);
                                                   if(_loc8_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr249);
                                                   }
                                                }
                                             }
                                          }
                                          continue loop1;
                                       }
                                    }
                                 }
                                 loop4:
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!(_loc8_ || Base64))
                                       {
                                          continue loop0;
                                       }
                                       _loc4_[0] = (_loc3_[0] << 2) + ((_loc3_[1] & 0x30) >> 4);
                                       if(!_loc9_)
                                       {
                                          _loc4_[1] = ((_loc3_[1] & 0x0F) << 4) + ((_loc3_[2] & 0x3C) >> 2);
                                          if(!_loc9_)
                                          {
                                             _loc4_[2] = ((_loc3_[2] & 3) << 6) + _loc3_[3];
                                             if(_loc8_ || Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr225);
                                          }
                                          §§push(0);
                                       }
                                    }
                                    else
                                    {
                                       _loc3_[_loc6_] = BASE64_CHARS.indexOf(param1.charAt(_loc5_ + _loc6_));
                                       if(!(_loc8_ || Base64))
                                       {
                                          break;
                                       }
                                       §§push(_loc6_);
                                       if(!_loc9_)
                                       {
                                          §§push(§§pop() + 1);
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                             if(_loc9_)
                                             {
                                                continue loop3;
                                             }
                                             _loc6_ = §§pop();
                                             if(_loc8_ || Boolean(_loc2_))
                                             {
                                                continue loop2;
                                             }
                                             §§goto(addr236);
                                          }
                                          else
                                          {
                                             while(true)
                                             {
                                                continue loop4;
                                             }
                                             addr141:
                                          }
                                       }
                                    }
                                    §§goto(addr289);
                                 }
                                 §§goto(addr249);
                              }
                              break;
                           }
                           addr298:
                           §§goto(addr299);
                           §§push(§§pop() + §§pop());
                        }
                        while(true)
                        {
                           §§push(§§pop() + _loc6_);
                           if(!(_loc9_ && Base64))
                           {
                              §§goto(addr141);
                           }
                           break;
                        }
                        §§goto(addr260);
                     }
                  }
                  §§goto(addr298);
                  §§push(4);
               }
               §§push(§§pop());
               if(!_loc9_)
               {
                  §§goto(addr222);
               }
               §§goto(addr279);
               _loc2_.position = 0;
               addr331:
               return _loc2_;
            }
         }
      }
   }
}

