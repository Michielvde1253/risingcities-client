package net.bigpoint.cityrama.model.common
{
   import flash.geom.Rectangle;
   
   public class ArrayMatrix
   {
      private var _matrix:Array;
      
      private var _maxX:int;
      
      private var _maxY:int;
      
      public function ArrayMatrix(param1:int = 2147483647, param2:int = 2147483647)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super();
            if(!_loc4_)
            {
               this._matrix = [];
               if(!(_loc4_ && _loc3_))
               {
                  this._maxX = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         this._maxY = param2;
         addr49:
      }
      
      public function updateSize(param1:int, param2:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            this._maxX = param1;
            if(!_loc4_)
            {
               this._maxY = param2;
            }
         }
      }
      
      public function getObject(param1:int, param2:int) : Object
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            addr92:
            §§push(param1);
            if(_loc5_)
            {
               §§push(0);
               if(!_loc4_)
               {
                  §§push(§§pop() < §§pop());
                  if(_loc5_ || Boolean(param2))
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(!§§pop())
                        {
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        addr68:
                        §§push(§§pop());
                        if(!_loc4_)
                        {
                           if(!§§pop())
                           {
                              if(!_loc4_)
                              {
                                 addr81:
                                 §§pop();
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr137);
                              }
                           }
                           addr99:
                           §§push(§§pop());
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           addr108:
                           §§pop();
                           §§goto(addr128);
                        }
                     }
                     §§goto(addr120);
                  }
                  §§pop();
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(param2);
                     if(!_loc4_)
                     {
                        §§push(0);
                        if(!_loc4_)
                        {
                           §§push(§§pop() < §§pop());
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§goto(addr68);
                           }
                           §§goto(addr81);
                        }
                        addr96:
                        §§push(§§pop() >= §§pop());
                        if(!_loc4_)
                        {
                           §§goto(addr99);
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr117);
                  }
                  §§goto(addr81);
               }
               addr119:
               addr120:
               if(§§pop())
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     addr128:
                     if(_loc5_ || Boolean(this))
                     {
                        addr117:
                        §§push(param2);
                        §§push(this._maxY);
                     }
                     return null;
                  }
               }
               addr137:
               var _loc3_:Array = this._matrix[param1];
               if(!_loc4_)
               {
                  if(_loc3_ == null)
                  {
                     if(_loc4_ && Boolean(param2))
                     {
                     }
                  }
                  return _loc3_[param2];
               }
               return null;
               §§push(§§pop() >= §§pop());
            }
            §§push(this._maxX);
            if(_loc5_)
            {
               §§goto(addr96);
            }
            §§goto(addr119);
         }
         §§push(param1);
         if(!(_loc4_ && Boolean(param2)))
         {
            §§goto(addr92);
         }
         §§goto(addr117);
      }
      
      public function getObjectByRect(param1:Rectangle) : Object
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc7_:Array = null;
         var _loc8_:* = 0;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.x;
         var _loc5_:int = param1.y;
         var _loc6_:int = 0;
         loop0:
         while(true)
         {
            if(_loc6_ >= _loc2_)
            {
               return null;
            }
            _loc7_ = this._matrix[_loc4_ + _loc6_];
            if(_loc7_ != null)
            {
               if(_loc10_)
               {
                  §§push(0);
                  if(_loc10_)
                  {
                     _loc8_ = §§pop();
                     if(_loc10_ || Boolean(_loc2_))
                     {
                     }
                     break;
                  }
                  loop1:
                  while(true)
                  {
                     if(§§pop() >= _loc3_)
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           break;
                        }
                        continue loop0;
                     }
                     if(_loc7_[_loc5_ + _loc8_] != null)
                     {
                        if(!_loc9_)
                        {
                           break loop0;
                        }
                        continue loop0;
                     }
                     _loc8_++;
                     if(!(_loc10_ || Boolean(this)))
                     {
                        break;
                     }
                     while(true)
                     {
                        continue loop1;
                     }
                  }
               }
               §§goto(addr104);
            }
            _loc6_++;
         }
         return _loc7_[_loc5_ + _loc8_];
      }
      
      public function getObjectsByRect(param1:Rectangle) : Vector.<Object>
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc8_:* = 0;
         var _loc9_:Object = null;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.x;
         var _loc5_:int = param1.y;
         var _loc6_:Vector.<Object> = new Vector.<Object>();
         §§push(_loc4_);
         if(_loc10_ || Boolean(this))
         {
            §§push(§§pop());
         }
         var _loc7_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc7_);
            loop1:
            while(true)
            {
               §§push(_loc4_);
               loop2:
               while(true)
               {
                  §§push(_loc2_);
                  loop3:
                  while(true)
                  {
                     §§push(§§pop() + §§pop());
                     loop4:
                     while(§§pop() < §§pop())
                     {
                        §§push(_loc5_);
                        if(!_loc11_)
                        {
                           §§push(§§pop());
                           if(_loc11_ && Boolean(this))
                           {
                              continue loop1;
                           }
                        }
                        _loc8_ = §§pop();
                        if(!(_loc10_ || Boolean(_loc3_)))
                        {
                           break;
                        }
                        while(true)
                        {
                           §§push(_loc8_);
                           if(!_loc11_)
                           {
                              §§push(_loc5_);
                              if(!(_loc10_ || Boolean(_loc2_)))
                              {
                                 break;
                              }
                              §§push(_loc3_);
                              if(_loc10_ || Boolean(this))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc11_)
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(_loc11_)
                                       {
                                          break loop4;
                                       }
                                       _loc7_++;
                                       if(!_loc10_)
                                       {
                                          break loop4;
                                       }
                                       continue loop0;
                                    }
                                    _loc9_ = this.getObject(_loc7_,_loc8_);
                                    if(_loc9_ != null)
                                    {
                                       if(!_loc11_)
                                       {
                                          _loc6_.push(_loc9_);
                                          if(!_loc10_)
                                          {
                                             continue;
                                          }
                                       }
                                    }
                                    _loc8_++;
                                    continue;
                                 }
                                 continue loop4;
                              }
                              continue loop3;
                           }
                           continue loop1;
                        }
                        continue loop2;
                     }
                     return _loc6_;
                  }
               }
            }
         }
      }
      
      public function setObject(param1:Object, param2:int, param3:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || Boolean(param1))
         {
            §§push(param2);
            if(_loc7_)
            {
               §§push(0);
               if(!(_loc6_ && Boolean(param3)))
               {
                  §§push(§§pop() < §§pop());
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(_loc7_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc6_ && Boolean(param2)))
                           {
                              §§pop();
                              if(!_loc6_)
                              {
                                 §§push(param3);
                                 if(_loc7_ || Boolean(param3))
                                 {
                                 }
                                 §§goto(addr117);
                              }
                              throw new ArgumentError("invalid index: " + param2 + "," + param3);
                           }
                           addr110:
                           if(!§§pop())
                           {
                              if(_loc7_)
                              {
                                 §§pop();
                                 if(_loc7_)
                                 {
                                    addr117:
                                    addr120:
                                    addr119:
                                    if(§§pop() >= this._maxY)
                                    {
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                    addr133:
                                    var _loc4_:Array = this._matrix[param2];
                                    if(_loc4_ == null)
                                    {
                                       if(!_loc6_)
                                       {
                                          this._matrix[param2] = _loc4_ = [];
                                       }
                                       §§goto(addr166);
                                    }
                                    _loc4_[param3] = param1;
                                    addr166:
                                    return;
                                    §§push(param3);
                                 }
                                 §§goto(addr133);
                              }
                           }
                           §§goto(addr120);
                        }
                        addr80:
                        §§push(§§pop());
                        if(_loc7_)
                        {
                        }
                        §§goto(addr110);
                     }
                     if(!§§pop())
                     {
                        if(_loc6_)
                        {
                        }
                        §§goto(addr117);
                     }
                     §§goto(addr110);
                  }
                  §§pop();
                  if(_loc7_)
                  {
                  }
                  §§goto(addr117);
               }
               addr65:
               §§push(§§pop() < §§pop());
               if(_loc7_ || Boolean(param3))
               {
                  §§goto(addr80);
               }
               §§goto(addr117);
            }
            §§push(0);
            if(!_loc6_)
            {
               §§goto(addr65);
            }
            §§goto(addr119);
         }
         §§push(param2);
         if(_loc7_)
         {
            §§push(this._maxX);
            if(_loc7_ || Boolean(param3))
            {
               §§push(§§pop() >= §§pop());
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§goto(addr110);
               }
            }
         }
         §§goto(addr117);
      }
      
      public function setObjectByRect(param1:Object, param2:Rectangle) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:Array = null;
         var _loc5_:* = 0;
         var _loc3_:int = 0;
         loop0:
         while(_loc3_ < param2.width)
         {
            _loc4_ = this._matrix[param2.x + _loc3_];
            if(_loc4_ == null)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
                  §§push(this._matrix);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop()[param2.x + _loc3_] = []);
                  }
                  _loc4_ = §§pop();
               }
               loop1:
               while(true)
               {
                  §§push(_loc5_);
                  addr108:
                  while(true)
                  {
                     if(§§pop() >= param2.height)
                     {
                        if(!_loc7_)
                        {
                           break loop1;
                        }
                        continue loop0;
                     }
                     _loc4_[param2.y + _loc5_] = param1;
                     if(!_loc7_)
                     {
                        _loc5_++;
                        if(_loc7_ && Boolean(this))
                        {
                           break loop1;
                        }
                     }
                     continue loop1;
                  }
               }
               addr113:
               _loc3_++;
               continue;
               addr107:
            }
            §§push(0);
            if(_loc8_ || Boolean(this))
            {
               _loc5_ = §§pop();
               if(_loc8_)
               {
                  §§goto(addr107);
               }
               §§goto(addr113);
            }
            §§goto(addr108);
         }
      }
      
      public function isEmptySpace(param1:Rectangle) : Boolean
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:Object = null;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.x;
         var _loc5_:int = param1.y;
         if(_loc10_ || Boolean(_loc3_))
         {
            addr148:
            §§push(_loc4_);
            if(!_loc9_)
            {
               §§push(0);
               if(!_loc9_)
               {
                  §§push(§§pop() < §§pop());
                  if(_loc10_)
                  {
                     §§push(§§pop());
                     if(!_loc9_)
                     {
                        if(!§§pop())
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                              §§pop();
                              addr149:
                              if(!_loc9_)
                              {
                                 §§push(_loc5_);
                                 if(_loc10_)
                                 {
                                    §§push(0);
                                    if(_loc10_)
                                    {
                                       §§push(§§pop() < §§pop());
                                       if(_loc10_)
                                       {
                                       }
                                       addr87:
                                       §§pop();
                                       if(!_loc9_)
                                       {
                                          addr133:
                                          §§push(_loc4_);
                                          if(_loc10_)
                                          {
                                             §§push(_loc2_);
                                             if(!_loc9_)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc9_ && Boolean(_loc2_)))
                                                {
                                                   §§push(this._maxX);
                                                   if(_loc10_)
                                                   {
                                                      §§push(§§pop() >= §§pop());
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         addr124:
                                                         addr123:
                                                         if(!§§pop())
                                                         {
                                                            if(_loc10_)
                                                            {
                                                            }
                                                         }
                                                         addr140:
                                                         if(§§pop())
                                                         {
                                                            if(_loc9_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                   }
                                                   addr137:
                                                   §§push(§§pop() >= §§pop());
                                                   if(!_loc9_)
                                                   {
                                                      §§goto(addr140);
                                                   }
                                                }
                                                addr135:
                                                §§goto(addr137);
                                                §§push(this._maxY);
                                             }
                                          }
                                          §§push(_loc3_);
                                       }
                                       §§push(false);
                                    }
                                 }
                              }
                              loop0:
                              while(true)
                              {
                                 §§push(_loc6_);
                                 loop1:
                                 while(true)
                                 {
                                    §§push(_loc2_);
                                    loop2:
                                    while(true)
                                    {
                                       if(§§pop() >= §§pop())
                                       {
                                          return true;
                                       }
                                       §§push(0);
                                       if(!(_loc9_ && Boolean(_loc3_)))
                                       {
                                          _loc7_ = §§pop();
                                          if(_loc9_ && Boolean(_loc2_))
                                          {
                                             break;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc7_);
                                             if(!(_loc10_ || Boolean(param1)))
                                             {
                                                continue loop1;
                                             }
                                             §§push(_loc3_);
                                             if(!_loc10_)
                                             {
                                                break;
                                             }
                                             if(§§pop() < §§pop())
                                             {
                                                _loc8_ = this.getObject(_loc6_ + _loc4_,_loc7_ + _loc5_);
                                                if(_loc8_ != null)
                                                {
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      return false;
                                                   }
                                                }
                                                continue;
                                             }
                                             if(!(_loc10_ || Boolean(_loc2_)))
                                             {
                                                break loop2;
                                             }
                                             _loc6_++;
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                break loop2;
                                             }
                                             _loc7_++;
                                          }
                                          continue;
                                       }
                                       continue loop1;
                                    }
                                    continue loop0;
                                 }
                              }
                           }
                           §§goto(addr144);
                        }
                        §§push(§§pop());
                        if(_loc9_ && Boolean(this))
                        {
                        }
                        §§goto(addr124);
                     }
                     if(!§§pop())
                     {
                        if(!_loc9_)
                        {
                           §§goto(addr87);
                        }
                        addr144:
                        return §§pop();
                     }
                     §§goto(addr123);
                  }
                  §§pop();
                  if(!_loc9_)
                  {
                     §§push(_loc5_);
                     if(!_loc9_)
                     {
                        §§goto(addr133);
                     }
                  }
                  §§goto(addr149);
               }
               §§goto(addr135);
               §§push(§§pop() + §§pop());
            }
            _loc6_ = §§pop();
            §§goto(addr149);
         }
         §§goto(addr148);
         §§push(0);
      }
      
      public function get maxX() : int
      {
         return this._maxX;
      }
      
      public function get maxY() : int
      {
         return this._maxY;
      }
   }
}

