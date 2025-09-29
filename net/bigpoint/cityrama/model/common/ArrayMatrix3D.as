package net.bigpoint.cityrama.model.common
{
   import flash.geom.Rectangle;
   
   public class ArrayMatrix3D
   {
      private var _matrix:Array;
      
      private var _maxX:int;
      
      private var _maxY:int;
      
      private var _maxZ:int;
      
      public function ArrayMatrix3D(param1:int = 2147483647, param2:int = 2147483647, param3:int = 2147483647)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(this)))
         {
            super();
            if(_loc4_ || Boolean(param2))
            {
               this._matrix = [];
               if(_loc4_ || Boolean(param3))
               {
                  this._maxX = param1;
                  if(_loc5_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this._maxY = param2;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr73);
         }
         addr73:
         this._maxZ = param3;
      }
      
      public function updateSize(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            this._maxX = param1;
            if(_loc4_ || Boolean(this))
            {
               this._maxY = param2;
               if(_loc4_ || Boolean(param2))
               {
                  this._maxZ = param3;
               }
            }
         }
      }
      
      public function getObject(param1:int, param2:int, param3:int) : Object
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!(_loc7_ && Boolean(param1)))
         {
            §§push(param1);
            if(_loc6_ || Boolean(param2))
            {
               §§push(0);
               if(_loc6_)
               {
                  §§push(§§pop() < §§pop());
                  if(!_loc7_)
                  {
                     §§push(§§pop());
                     if(_loc6_ || Boolean(this))
                     {
                        if(!§§pop())
                        {
                           §§goto(addr179);
                        }
                        §§push(§§pop());
                        if(!_loc7_)
                        {
                           if(!§§pop())
                           {
                              if(_loc6_ || Boolean(param2))
                              {
                                 §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(param3);
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§push(0);
                                       if(!_loc7_)
                                       {
                                          §§push(§§pop() < §§pop());
                                          if(_loc6_)
                                          {
                                          }
                                          addr118:
                                          §§pop();
                                          if(_loc6_)
                                          {
                                             §§goto(addr121);
                                          }
                                       }
                                    }
                                    §§goto(addr121);
                                 }
                                 §§goto(addr182);
                              }
                              addr157:
                              §§pop();
                              if(_loc6_ || Boolean(param1))
                              {
                                 §§push(param2);
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr121);
                              }
                           }
                           §§push(§§pop());
                           if(_loc7_ && Boolean(this))
                           {
                           }
                           addr149:
                           if(!§§pop())
                           {
                              if(_loc6_ || Boolean(param2))
                              {
                                 §§goto(addr157);
                              }
                              §§goto(addr179);
                           }
                           §§goto(addr175);
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc6_)
                        {
                           §§goto(addr118);
                        }
                        addr179:
                        if(!_loc7_)
                        {
                           §§pop();
                           if(!(_loc7_ && Boolean(param2)))
                           {
                              §§push(param2);
                              if(!(_loc7_ && Boolean(param2)))
                              {
                                 §§push(0);
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    §§push(§§pop() < §§pop());
                                    if(_loc7_)
                                    {
                                    }
                                    addr175:
                                    addr176:
                                    if(!§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc7_ && Boolean(param1)))
                                       {
                                          §§goto(addr194);
                                       }
                                    }
                                 }
                              }
                              addr124:
                              §§push(this._maxX);
                              if(_loc6_ || Boolean(param2))
                              {
                              }
                              §§push(§§pop() >= §§pop());
                              if(!_loc7_)
                              {
                                 §§goto(addr175);
                              }
                           }
                           addr121:
                           §§push(param1);
                           if(_loc6_)
                           {
                              §§goto(addr124);
                           }
                           addr183:
                           §§goto(addr175);
                           §§push(§§pop() >= this._maxZ);
                        }
                        §§pop();
                        if(_loc6_)
                        {
                           addr182:
                           §§goto(addr183);
                           §§push(param3);
                        }
                        addr194:
                        return null;
                     }
                  }
                  addr141:
                  §§push(§§pop());
                  if(!(_loc7_ && Boolean(param3)))
                  {
                     §§goto(addr149);
                  }
                  §§goto(addr176);
               }
               §§push(§§pop() >= §§pop());
               if(_loc6_ || Boolean(param1))
               {
                  §§goto(addr141);
               }
               §§goto(addr175);
            }
            §§push(this._maxY);
            if(!_loc7_)
            {
               §§goto(addr124);
            }
            §§goto(addr121);
         }
         var _loc4_:Array = this._matrix[param1];
         if(_loc4_ == null)
         {
            if(_loc6_ || Boolean(this))
            {
               return null;
            }
         }
         var _loc5_:Array = _loc4_[param2];
         if(_loc5_ == null)
         {
            if(!(_loc7_ && Boolean(param2)))
            {
               return null;
            }
         }
         return _loc5_[param3];
      }
      
      public function killColBy2DCoordinates(param1:int, param2:int) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_)
         {
            §§push(param1);
            if(_loc5_ || Boolean(param1))
            {
               §§push(0);
               if(_loc5_ || Boolean(param2))
               {
                  §§push(§§pop() < §§pop());
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(!_loc6_)
                     {
                        if(!§§pop())
                        {
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        addr62:
                        §§push(§§pop());
                        if(_loc5_)
                        {
                           if(!§§pop())
                           {
                              if(!_loc6_)
                              {
                                 §§pop();
                                 if(_loc5_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr132);
                              }
                           }
                           addr108:
                           §§push(§§pop());
                        }
                     }
                     if(!§§pop())
                     {
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           addr117:
                           §§pop();
                           if(!_loc6_)
                           {
                              addr121:
                              §§push(param2);
                              §§push(this._maxY);
                           }
                           §§goto(addr132);
                        }
                     }
                     §§goto(addr124);
                  }
                  §§pop();
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(param2);
                     if(_loc6_)
                     {
                     }
                  }
                  §§goto(addr121);
               }
               addr123:
               addr124:
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     addr132:
                     return;
                  }
               }
               var _loc3_:Array = this._matrix[param1];
               if(!(_loc6_ && Boolean(param2)))
               {
                  if(_loc3_ == null)
                  {
                     if(_loc5_)
                     {
                        return;
                     }
                  }
               }
               var _loc4_:Array = _loc3_[param2];
               if(_loc4_ == null)
               {
                  if(!_loc6_)
                  {
                     return;
                  }
               }
               _loc3_[param2] = [];
               return;
               §§push(§§pop() >= §§pop());
            }
            §§push(0);
            if(!_loc6_)
            {
               §§push(§§pop() < §§pop());
               if(_loc5_)
               {
                  §§goto(addr62);
               }
               §§goto(addr124);
            }
            §§goto(addr123);
         }
         §§push(param1);
         if(_loc5_ || Boolean(this))
         {
            §§push(this._maxX);
            if(!(_loc6_ && Boolean(param1)))
            {
               §§push(§§pop() >= §§pop());
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr108);
               }
               §§goto(addr117);
            }
            §§goto(addr123);
         }
         §§goto(addr121);
      }
      
      public function getObjectByCuboid(param1:Cuboid) : Object
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.depth;
         var _loc5_:int = param1.x;
         var _loc6_:int = param1.y;
         var _loc7_:int = param1.z;
         §§push(_loc5_);
         if(_loc11_)
         {
            §§push(§§pop());
         }
         var _loc8_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc8_);
            loop1:
            while(true)
            {
               §§push(_loc5_);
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
                        §§push(_loc6_);
                        if(!(_loc12_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop());
                           if(!_loc12_)
                           {
                              _loc9_ = §§pop();
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 loop5:
                                 while(true)
                                 {
                                    §§push(_loc9_);
                                    if(!(_loc12_ && Boolean(param1)))
                                    {
                                       loop6:
                                       while(true)
                                       {
                                          §§push(_loc6_);
                                          if(_loc12_)
                                          {
                                             break;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc3_);
                                             if(_loc12_)
                                             {
                                                break;
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!_loc11_)
                                                {
                                                   break;
                                                }
                                                while(true)
                                                {
                                                   if(§§pop() >= §§pop())
                                                   {
                                                      if(_loc11_ || Boolean(_loc3_))
                                                      {
                                                         break;
                                                      }
                                                      continue loop0;
                                                   }
                                                   addr162:
                                                   §§push(_loc7_);
                                                   if(!(_loc12_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc12_ && Boolean(_loc3_))
                                                      {
                                                         continue loop1;
                                                      }
                                                   }
                                                   _loc10_ = §§pop();
                                                   if(_loc11_ || Boolean(_loc3_))
                                                   {
                                                      do
                                                      {
                                                         §§push(_loc10_);
                                                      }
                                                      while(!_loc12_);
                                                      
                                                      continue loop6;
                                                      addr132:
                                                   }
                                                   while(true)
                                                   {
                                                      _loc9_++;
                                                      if(!(_loc12_ && Boolean(_loc2_)))
                                                      {
                                                         continue loop5;
                                                      }
                                                      continue loop0;
                                                   }
                                                }
                                                _loc8_++;
                                                if(_loc12_)
                                                {
                                                   break loop4;
                                                }
                                                continue loop0;
                                             }
                                             continue loop4;
                                          }
                                          continue loop3;
                                       }
                                       continue loop2;
                                    }
                                    continue loop1;
                                 }
                              }
                              §§goto(addr116);
                           }
                           continue loop1;
                        }
                        while(true)
                        {
                           §§push(_loc7_);
                           if(_loc11_)
                           {
                              §§push(_loc4_);
                              if(_loc11_ || Boolean(this))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc11_ || Boolean(this))
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       if(!(_loc11_ || Boolean(param1)))
                                       {
                                          continue loop0;
                                       }
                                    }
                                    else
                                    {
                                       if(this.getObject(_loc8_,_loc9_,_loc10_) != null)
                                       {
                                          if(_loc11_ || Boolean(this))
                                          {
                                             addr116:
                                             return this.getObject(_loc8_,_loc9_,_loc10_);
                                          }
                                       }
                                       else
                                       {
                                          _loc10_++;
                                          if(!(_loc12_ && Boolean(_loc2_)))
                                          {
                                             §§goto(addr132);
                                          }
                                       }
                                       §§goto(addr202);
                                    }
                                    §§goto(addr162);
                                 }
                                 §§goto(addr194);
                              }
                              §§goto(addr191);
                           }
                           §§goto(addr188);
                        }
                     }
                     return null;
                  }
               }
            }
         }
      }
      
      public function getObjectsByCuboid(param1:Cuboid) : Vector.<Object>
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.depth;
         var _loc5_:int = param1.x;
         var _loc6_:int = param1.y;
         var _loc7_:int = param1.z;
         var _loc8_:Vector.<Object> = new Vector.<Object>();
         §§push(_loc5_);
         if(!(_loc13_ && Boolean(_loc2_)))
         {
            §§push(§§pop());
         }
         var _loc9_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc9_);
            loop1:
            while(true)
            {
               §§push(_loc5_);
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
                        §§push(_loc6_);
                        if(!_loc13_)
                        {
                           §§push(§§pop());
                           if(!_loc13_)
                           {
                              _loc10_ = §§pop();
                              if(!_loc13_)
                              {
                                 while(true)
                                 {
                                    §§push(_loc10_);
                                    if(_loc13_ && Boolean(_loc2_))
                                    {
                                       continue loop1;
                                    }
                                    §§push(_loc6_);
                                    if(_loc13_ && Boolean(_loc2_))
                                    {
                                       continue loop2;
                                    }
                                    §§push(_loc3_);
                                    if(!_loc12_)
                                    {
                                       continue loop3;
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc12_ || Boolean(_loc2_)))
                                    {
                                       continue loop4;
                                    }
                                    if(§§pop() >= §§pop())
                                    {
                                       break;
                                    }
                                    §§push(_loc7_);
                                    if(_loc13_)
                                    {
                                       continue loop1;
                                    }
                                    §§push(§§pop());
                                    if(!(_loc13_ && Boolean(_loc2_)))
                                    {
                                       _loc11_ = §§pop();
                                       if(_loc12_)
                                       {
                                          addr119:
                                          while(true)
                                          {
                                             §§push(_loc11_);
                                             if(!(_loc12_ || Boolean(this)))
                                             {
                                                continue loop1;
                                             }
                                          }
                                          addr119:
                                       }
                                       while(true)
                                       {
                                          _loc11_++;
                                          if(!(_loc12_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                          §§goto(addr119);
                                       }
                                       continue loop0;
                                       addr111:
                                    }
                                 }
                                 if(!_loc12_)
                                 {
                                    break;
                                 }
                                 _loc9_++;
                                 if(_loc13_)
                                 {
                                    break;
                                 }
                                 continue loop0;
                                 addr162:
                              }
                              while(true)
                              {
                                 _loc10_++;
                                 if(_loc13_ && Boolean(_loc2_))
                                 {
                                    continue loop0;
                                 }
                                 §§goto(addr162);
                              }
                              addr154:
                           }
                        }
                        while(true)
                        {
                           §§push(_loc7_);
                           if(!(_loc12_ || Boolean(_loc3_)))
                           {
                              continue loop2;
                           }
                           §§push(_loc4_);
                           if(!(_loc12_ || Boolean(this)))
                           {
                              continue loop3;
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc12_)
                           {
                              continue loop4;
                           }
                           if(§§pop() > §§pop())
                           {
                              if(!(_loc12_ || Boolean(param1)))
                              {
                                 continue loop0;
                              }
                              §§goto(addr154);
                           }
                           else if(this.getObject(_loc9_,_loc10_,_loc11_) != null)
                           {
                              if(_loc12_)
                              {
                                 _loc8_.push(this.getObject(_loc9_,_loc10_,_loc11_));
                                 if(_loc13_)
                                 {
                                    continue loop0;
                                 }
                              }
                              §§goto(addr119);
                           }
                           §§goto(addr111);
                        }
                     }
                     return _loc8_;
                  }
               }
            }
         }
      }
      
      public function setObject(param1:Object, param2:int, param3:int, param4:int) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         if(!(_loc9_ && Boolean(this)))
         {
            §§push(param2);
            if(!_loc9_)
            {
               §§push(0);
               if(!_loc9_)
               {
                  §§push(§§pop() < §§pop());
                  if(_loc8_)
                  {
                     §§push(§§pop());
                     if(!(_loc9_ && Boolean(param2)))
                     {
                        if(!§§pop())
                        {
                           if(!(_loc9_ && Boolean(param1)))
                           {
                              §§pop();
                              if(!(_loc9_ && Boolean(param1)))
                              {
                                 addr94:
                                 §§push(param3);
                                 if(!(_loc9_ && Boolean(this)))
                                 {
                                    §§push(0);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§push(§§pop() < §§pop());
                                       if(_loc9_)
                                       {
                                       }
                                       addr126:
                                       addr161:
                                       §§push(§§pop());
                                       if(_loc8_)
                                       {
                                          addr129:
                                          if(!§§pop())
                                          {
                                             if(_loc8_ || Boolean(param2))
                                             {
                                                addr137:
                                                §§pop();
                                                if(_loc8_ || Boolean(param1))
                                                {
                                                   §§push(param3);
                                                   if(_loc9_)
                                                   {
                                                   }
                                                   addr178:
                                                   §§push(this._maxZ);
                                                }
                                             }
                                          }
                                       }
                                       if(!§§pop())
                                       {
                                          if(!(_loc9_ && Boolean(param1)))
                                          {
                                             §§pop();
                                             if(_loc8_ || Boolean(param3))
                                             {
                                             }
                                          }
                                       }
                                       §§goto(addr181);
                                    }
                                    addr180:
                                    addr181:
                                    if(§§pop())
                                    {
                                       if(_loc9_)
                                       {
                                       }
                                    }
                                    var _loc5_:Array = this._matrix[param2];
                                    if(_loc5_ == null)
                                    {
                                       this._matrix[param2] = _loc5_ = [];
                                    }
                                    var _loc6_:Array = _loc5_[param3];
                                    if(_loc6_ == null)
                                    {
                                       if(_loc8_)
                                       {
                                          _loc5_[param3] = _loc6_ = [];
                                       }
                                       §§goto(addr249);
                                    }
                                    _loc6_[param4] = param1;
                                    addr249:
                                    return;
                                    §§push(§§pop() >= §§pop());
                                 }
                                 §§push(0);
                                 if(_loc8_)
                                 {
                                    §§push(§§pop() < §§pop());
                                    if(!_loc9_)
                                    {
                                       addr100:
                                       §§push(§§pop());
                                       if(_loc8_)
                                       {
                                          addr103:
                                          if(!§§pop())
                                          {
                                             if(!_loc9_)
                                             {
                                                addr106:
                                                §§pop();
                                                if(_loc8_)
                                                {
                                                   §§push(param2);
                                                   if(_loc8_)
                                                   {
                                                      §§push(this._maxX);
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      §§goto(addr180);
                                                   }
                                                   §§goto(addr178);
                                                }
                                             }
                                          }
                                          §§goto(addr126);
                                       }
                                       §§goto(addr129);
                                    }
                                    §§goto(addr126);
                                 }
                              }
                              throw new ArgumentError("invalid index: " + param2 + "," + param3 + "," + param4);
                           }
                        }
                        §§push(§§pop());
                        if(_loc8_ || Boolean(param2))
                        {
                        }
                        §§goto(addr103);
                     }
                     if(!§§pop())
                     {
                        if(_loc8_)
                        {
                           §§pop();
                           if(!_loc9_)
                           {
                              §§push(param4);
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 §§goto(addr94);
                              }
                              §§goto(addr178);
                           }
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr100);
                  }
                  addr160:
                  §§goto(addr161);
                  §§push(§§pop());
               }
               §§push(§§pop() >= §§pop());
               if(_loc8_)
               {
                  §§goto(addr126);
               }
               §§goto(addr137);
            }
            §§push(this._maxY);
            if(_loc8_)
            {
               §§push(§§pop() >= §§pop());
               if(_loc8_ || Boolean(param1))
               {
                  §§goto(addr160);
               }
               §§goto(addr126);
            }
            §§goto(addr180);
         }
         §§goto(addr178);
         §§push(param4);
      }
      
      public function stackObjectByRect(param1:Object, param2:Rectangle) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc8_:* = 0;
         var _loc3_:int = param2.width;
         var _loc4_:int = param2.height;
         var _loc5_:int = param2.x;
         var _loc6_:int = param2.y;
         §§push(_loc5_);
         if(!(_loc9_ && Boolean(_loc3_)))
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
               §§push(_loc5_);
               loop2:
               while(true)
               {
                  §§push(_loc3_);
                  loop3:
                  while(true)
                  {
                     §§push(§§pop() + §§pop());
                     loop4:
                     while(§§pop() < §§pop())
                     {
                        §§push(_loc6_);
                        if(_loc10_ || Boolean(_loc3_))
                        {
                           §§push(§§pop());
                           if(_loc10_ || Boolean(this))
                           {
                           }
                           loop5:
                           while(true)
                           {
                              §§push(_loc6_);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 §§push(_loc4_);
                                 if(_loc10_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       if(§§pop() < §§pop())
                                       {
                                          this.stackObject(param1,_loc7_,_loc8_);
                                          if(_loc10_)
                                          {
                                             while(true)
                                             {
                                                _loc8_++;
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                   break loop5;
                                                }
                                                while(true)
                                                {
                                                   §§push(_loc8_);
                                                   if(_loc10_)
                                                   {
                                                      continue loop5;
                                                   }
                                                   continue loop1;
                                                }
                                             }
                                             addr84:
                                          }
                                          break;
                                       }
                                       if(!(_loc9_ && Boolean(this)))
                                       {
                                          break;
                                       }
                                       continue loop0;
                                    }
                                    continue loop4;
                                 }
                                 continue loop3;
                              }
                              continue loop2;
                           }
                           _loc7_++;
                           if(_loc9_)
                           {
                              break;
                           }
                           continue loop0;
                        }
                        _loc8_ = §§pop();
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           §§goto(addr92);
                        }
                        §§goto(addr84);
                     }
                     return;
                  }
               }
            }
         }
      }
      
      public function stackObject(param1:Object, param2:int, param3:int) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc6_:Array = null;
         var _loc7_:Object = null;
         if(_loc10_ || Boolean(param3))
         {
            §§push(param2);
            if(_loc10_ || Boolean(param1))
            {
               §§push(0);
               if(!(_loc11_ && Boolean(param2)))
               {
                  §§push(§§pop() < §§pop());
                  if(!(_loc11_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc10_ || Boolean(param3))
                     {
                        if(!§§pop())
                        {
                           addr130:
                           if(!(_loc11_ && Boolean(param3)))
                           {
                              §§pop();
                              addr126:
                              if(_loc10_ || Boolean(this))
                              {
                                 §§push(param3);
                                 if(_loc10_)
                                 {
                                 }
                                 addr127:
                                 §§push(§§pop() >= this._maxY);
                              }
                              §§goto(addr127);
                              §§push(param3);
                           }
                           if(§§pop())
                           {
                              if(_loc10_)
                              {
                                 return;
                              }
                           }
                        }
                        addr83:
                        §§push(§§pop());
                        if(_loc11_)
                        {
                        }
                        addr120:
                        if(!§§pop())
                        {
                           if(_loc10_)
                           {
                              §§pop();
                              if(!_loc11_)
                              {
                                 §§goto(addr126);
                              }
                           }
                        }
                        §§goto(addr130);
                     }
                     if(!§§pop())
                     {
                        if(_loc11_)
                        {
                        }
                        §§goto(addr130);
                     }
                     addr119:
                     §§goto(addr120);
                     §§push(§§pop());
                  }
                  §§pop();
                  if(!_loc11_)
                  {
                     §§push(param2);
                     if(!(_loc11_ && Boolean(this)))
                     {
                        §§push(this._maxX);
                        if(_loc11_ && Boolean(param2))
                        {
                        }
                     }
                     §§goto(addr127);
                  }
                  §§goto(addr126);
               }
               addr116:
               §§push(§§pop() >= §§pop());
               if(_loc10_)
               {
                  §§goto(addr119);
               }
               §§goto(addr130);
            }
            §§push(0);
            if(!_loc11_)
            {
               §§push(§§pop() < §§pop());
               if(_loc10_)
               {
                  §§goto(addr83);
               }
               §§goto(addr119);
            }
            §§goto(addr116);
         }
         var _loc4_:Array = this._matrix[param2];
         if(_loc4_ == null)
         {
            this._matrix[param2] = _loc4_ = [];
         }
         var _loc5_:Array = _loc4_[param3];
         if(_loc5_ == null)
         {
            _loc4_[param3] = _loc5_ = [];
         }
         else
         {
            _loc6_ = [];
            for each(_loc7_ in _loc5_)
            {
               if(_loc7_ != null)
               {
                  if(_loc10_)
                  {
                     _loc6_.push(_loc7_);
                  }
               }
            }
         }
         if(_loc6_)
         {
            if(_loc10_)
            {
               _loc6_.push(param1);
               if(!_loc11_)
               {
                  _loc4_[param3] = _loc6_;
                  if(_loc11_ && Boolean(param1))
                  {
                     addr233:
                     _loc4_[param3] = _loc5_;
                  }
               }
            }
         }
         else
         {
            _loc5_.push(param1);
            if(!_loc11_)
            {
               §§goto(addr233);
            }
         }
      }
      
      public function setObjectByCuboid(param1:Object, param2:Cuboid) : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc3_:int = param2.width;
         var _loc4_:int = param2.height;
         var _loc5_:int = param2.depth;
         var _loc6_:int = param2.x;
         var _loc7_:int = param2.y;
         var _loc8_:int = param2.z;
         §§push(_loc6_);
         if(!_loc13_)
         {
            §§push(§§pop());
         }
         var _loc9_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(_loc9_);
            loop1:
            while(true)
            {
               §§push(_loc6_);
               loop2:
               while(true)
               {
                  §§push(_loc3_);
                  loop3:
                  while(true)
                  {
                     §§push(§§pop() + §§pop());
                     loop4:
                     while(true)
                     {
                        if(§§pop() >= §§pop())
                        {
                           return;
                        }
                        §§push(_loc7_);
                        if(!_loc13_)
                        {
                           §§push(§§pop());
                           if(_loc12_ || Boolean(param1))
                           {
                              _loc10_ = §§pop();
                              if(_loc13_ && Boolean(param1))
                              {
                              }
                              while(true)
                              {
                                 §§push(_loc10_);
                                 if(_loc13_ && Boolean(_loc3_))
                                 {
                                    continue loop1;
                                 }
                              }
                           }
                           loop6:
                           while(true)
                           {
                              §§push(_loc7_);
                              if(_loc13_)
                              {
                                 break;
                              }
                              loop7:
                              while(true)
                              {
                                 §§push(_loc4_);
                                 if(!_loc12_)
                                 {
                                    continue loop3;
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc12_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 loop8:
                                 while(true)
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(_loc13_)
                                       {
                                       }
                                       break;
                                    }
                                    §§push(_loc8_);
                                    if(_loc12_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc12_ || Boolean(param2)))
                                       {
                                          continue loop1;
                                       }
                                       _loc11_ = §§pop();
                                       if(!_loc12_)
                                       {
                                          continue loop0;
                                       }
                                       do
                                       {
                                          §§push(_loc11_);
                                       }
                                       while(!(_loc13_ && Boolean(_loc3_)));
                                       
                                       continue loop6;
                                       addr108:
                                    }
                                    while(true)
                                    {
                                       §§push(_loc8_);
                                       if(!(_loc12_ || Boolean(param1)))
                                       {
                                          continue loop7;
                                       }
                                       §§push(_loc5_);
                                       if(_loc13_ && Boolean(_loc3_))
                                       {
                                          continue loop3;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc13_ && Boolean(param1))
                                       {
                                          continue loop8;
                                       }
                                       if(§§pop() > §§pop())
                                       {
                                          if(!(_loc13_ && Boolean(param2)))
                                          {
                                             break;
                                          }
                                          §§goto(addr156);
                                       }
                                       else
                                       {
                                          this.setObject(param1,_loc9_,_loc10_,_loc11_);
                                          if(_loc13_)
                                          {
                                             break;
                                          }
                                          _loc11_++;
                                          if(_loc12_ || Boolean(param1))
                                          {
                                             §§goto(addr108);
                                          }
                                       }
                                    }
                                    _loc10_++;
                                    if(_loc13_ && Boolean(this))
                                    {
                                       break;
                                    }
                                    §§goto(addr156);
                                    _loc9_++;
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                    continue loop0;
                                 }
                              }
                              continue loop4;
                           }
                           continue loop2;
                        }
                        continue loop1;
                     }
                  }
               }
            }
         }
      }
      
      public function getColBy2DCoordinates(param1:int, param2:int) : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || Boolean(param2))
         {
            §§push(param1);
            if(_loc5_ || _loc3_)
            {
               §§push(0);
               if(_loc5_ || Boolean(this))
               {
                  §§push(§§pop() < §§pop());
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(!§§pop())
                        {
                           if(!_loc6_)
                           {
                              §§pop();
                              §§goto(addr132);
                           }
                           §§goto(addr112);
                        }
                     }
                     addr104:
                     if(!§§pop())
                     {
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           addr112:
                           §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              addr121:
                              §§goto(addr123);
                              §§push(param2);
                              §§push(this._maxY);
                           }
                           §§goto(addr132);
                        }
                     }
                     §§goto(addr124);
                  }
                  addr62:
                  §§push(§§pop());
                  if(!_loc6_)
                  {
                     if(!§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§pop();
                           if(_loc5_)
                           {
                           }
                           addr132:
                           if(_loc5_)
                           {
                              §§push(param2);
                              if(_loc5_)
                              {
                              }
                              addr86:
                              §§push(this._maxX);
                              if(_loc5_ || _loc3_)
                              {
                                 §§goto(addr124);
                              }
                              addr123:
                              addr124:
                              §§push(§§pop() >= §§pop());
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 addr103:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc5_ || Boolean(this))
                                 {
                                 }
                              }
                              var _loc3_:Array = this._matrix[param1];
                              if(_loc5_)
                              {
                                 if(_loc3_ == null)
                                 {
                                    if(!_loc6_)
                                    {
                                       return null;
                                    }
                                 }
                              }
                              var _loc4_:Array = _loc3_[param2];
                              if(_loc4_ == null)
                              {
                                 if(!_loc6_)
                                 {
                                    return null;
                                 }
                              }
                              return _loc4_;
                              §§push(§§pop() >= §§pop());
                           }
                           return null;
                        }
                        §§goto(addr112);
                     }
                     §§goto(addr103);
                  }
                  §§goto(addr104);
               }
               addr59:
               §§push(§§pop() < §§pop());
               if(!_loc6_)
               {
                  §§goto(addr62);
               }
               §§goto(addr112);
            }
            §§push(0);
            if(!(_loc6_ && Boolean(param1)))
            {
               §§goto(addr59);
            }
            §§goto(addr123);
         }
         §§push(param1);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§goto(addr86);
         }
         §§goto(addr121);
      }
      
      public function isEmptySpace(param1:Cuboid) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(this.getObjectByCuboid(param1) == null)
            {
               if(_loc3_)
               {
               }
               §§goto(addr45);
            }
            addr45:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(_loc3_ || Boolean(this))
         {
            return §§pop();
         }
         §§goto(addr45);
      }
      
      public function get maxX() : int
      {
         return this._maxX;
      }
      
      public function get maxY() : int
      {
         return this._maxY;
      }
      
      public function get maxZ() : int
      {
         return this._maxZ;
      }
   }
}

