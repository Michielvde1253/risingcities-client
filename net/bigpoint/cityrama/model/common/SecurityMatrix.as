package net.bigpoint.cityrama.model.common
{
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.model.infrastructure.vo.SecurityStatusVo;
   
   public class SecurityMatrix
   {
      private var _dataMatrix:ArrayMatrix3D;
      
      public function SecurityMatrix(param1:int = 2147483647, param2:int = 2147483647)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super();
            if(_loc3_)
            {
               this._dataMatrix = new ArrayMatrix3D(param1,param2);
            }
         }
      }
      
      public function setObject(param1:SecurityStatusVo, param2:int, param3:int) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            this._dataMatrix.stackObject(param1,param2,param3);
         }
      }
      
      public function setObjectByRect(param1:SecurityStatusVo, param2:Rectangle) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            this._dataMatrix.stackObjectByRect(param1,param2);
         }
      }
      
      public function getOverallStatusByRect(param1:Rectangle) : Vector.<SecurityStatusVo>
      {
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = true;
         var _loc10_:SecurityStatusVo = null;
         var _loc11_:* = 0;
         var _loc12_:Array = null;
         var _loc13_:SecurityStatusVo = null;
         var _loc14_:SecurityStatusVo = null;
         var _loc2_:int = param1.width;
         var _loc3_:int = param1.height;
         var _loc4_:int = param1.x;
         var _loc5_:int = param1.y;
         var _loc6_:Dictionary = new Dictionary();
         var _loc7_:Dictionary = new Dictionary();
         §§push(_loc4_);
         if(!(_loc19_ && Boolean(this)))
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
                        if(_loc20_)
                        {
                           §§push(§§pop());
                           if(_loc20_ || Boolean(_loc2_))
                           {
                           }
                           loop5:
                           while(true)
                           {
                              §§push(_loc5_);
                              if(_loc19_)
                              {
                                 break;
                              }
                              §§push(_loc3_);
                              if(_loc19_)
                              {
                                 continue loop3;
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc19_)
                              {
                                 continue loop4;
                              }
                              if(§§pop() >= §§pop())
                              {
                                 if(_loc20_ || Boolean(param1))
                                 {
                                    addr292:
                                    _loc8_++;
                                    if(_loc19_)
                                    {
                                       break loop4;
                                    }
                                 }
                                 continue loop0;
                              }
                              addr267:
                              _loc12_ = this._dataMatrix.getColBy2DCoordinates(_loc8_,_loc11_);
                              if(!(_loc19_ && Boolean(param1)))
                              {
                                 §§push(0);
                                 if(_loc20_)
                                 {
                                    var _loc15_:* = §§pop();
                                    if(_loc20_)
                                    {
                                       var _loc16_:* = _loc12_;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc16_,_loc15_));
                                          if(_loc20_ || Boolean(_loc3_))
                                          {
                                             if(§§pop())
                                             {
                                                _loc13_ = §§nextvalue(_loc15_,_loc16_);
                                                if(_loc20_ || Boolean(param1))
                                                {
                                                   if(_loc7_[_loc13_.securtiyType] == null)
                                                   {
                                                      if(_loc20_)
                                                      {
                                                         _loc7_[_loc13_.securtiyType] = _loc13_.clone();
                                                         if(_loc20_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      var _loc17_:* = _loc7_[_loc13_.securtiyType];
                                                      var _loc18_:* = _loc17_.level + 1;
                                                      if(!(_loc19_ && Boolean(_loc3_)))
                                                      {
                                                         _loc17_.level = _loc18_;
                                                      }
                                                   }
                                                }
                                                continue;
                                             }
                                             if(!_loc19_)
                                             {
                                                if(_loc20_)
                                                {
                                                }
                                                addr254:
                                             }
                                             §§goto(addr254);
                                          }
                                          break;
                                       }
                                       loop7:
                                       while(§§pop())
                                       {
                                          _loc14_ = §§nextvalue(_loc15_,_loc16_);
                                          if(_loc20_ || Boolean(this))
                                          {
                                             §§push(_loc6_[_loc14_.securtiyType] == null);
                                             if(!(_loc19_ && Boolean(_loc2_)))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc20_)
                                                   {
                                                   }
                                                }
                                                addr238:
                                                if(§§pop())
                                                {
                                                   if(!(_loc19_ && Boolean(_loc2_)))
                                                   {
                                                      addr246:
                                                      _loc6_[_loc14_.securtiyType] = _loc14_;
                                                   }
                                                }
                                             }
                                             §§pop();
                                             if(_loc20_)
                                             {
                                                §§goto(addr238);
                                                §§push(_loc6_[_loc14_.securtiyType].level < _loc14_.level);
                                             }
                                             §§goto(addr246);
                                          }
                                          while(true)
                                          {
                                             continue loop7;
                                          }
                                       }
                                       §§goto(addr253);
                                    }
                                    if(_loc20_)
                                    {
                                       §§push(0);
                                    }
                                 }
                                 _loc15_ = §§pop();
                                 if(_loc20_ || Boolean(param1))
                                 {
                                    _loc16_ = _loc7_;
                                    §§goto(addr251);
                                 }
                                 §§goto(addr254);
                              }
                              _loc7_ = new Dictionary();
                              if(!(_loc19_ && Boolean(_loc3_)))
                              {
                                 _loc11_++;
                              }
                              while(true)
                              {
                                 §§push(_loc11_);
                                 if(!(_loc19_ && Boolean(_loc2_)))
                                 {
                                    continue loop5;
                                 }
                                 continue loop1;
                              }
                           }
                           continue loop2;
                        }
                        _loc11_ = §§pop();
                        if(!_loc19_)
                        {
                           §§goto(addr267);
                        }
                        §§goto(addr292);
                     }
                     var _loc9_:Vector.<SecurityStatusVo> = new Vector.<SecurityStatusVo>();
                     if(!_loc19_)
                     {
                        _loc15_ = 0;
                        if(!_loc19_)
                        {
                           _loc16_ = _loc6_;
                           addr339:
                           for each(_loc10_ in _loc16_)
                           {
                              if(_loc10_.level != SecurityStatusVo.BLOCKED_BY_DEVICE)
                              {
                                 if(_loc20_)
                                 {
                                    _loc9_.push(_loc10_);
                                 }
                              }
                              §§goto(addr339);
                           }
                        }
                     }
                     return _loc9_;
                  }
               }
            }
         }
      }
      
      public function killObjectByIDAndRect(param1:Number, param2:Rectangle) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc8_:* = 0;
         var _loc9_:Array = null;
         var _loc10_:SecurityStatusVo = null;
         var _loc11_:Object = null;
         var _loc3_:int = param2.width;
         var _loc4_:int = param2.height;
         var _loc5_:int = param2.x;
         var _loc6_:int = param2.y;
         §§push(_loc5_);
         if(_loc15_ || Boolean(_loc3_))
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
                        if(!(_loc14_ && Boolean(param2)))
                        {
                           §§push(§§pop());
                           if(!(_loc14_ && Boolean(_loc3_)))
                           {
                              _loc8_ = §§pop();
                              if(!(_loc14_ && Boolean(param1)))
                              {
                                 addr193:
                                 while(true)
                                 {
                                    §§push(_loc8_);
                                    if(!_loc15_)
                                    {
                                       continue loop1;
                                    }
                                 }
                                 addr193:
                              }
                              break;
                           }
                           continue loop1;
                        }
                        while(true)
                        {
                           §§push(_loc6_);
                           if(_loc14_)
                           {
                              break;
                           }
                           §§push(_loc4_);
                           if(_loc14_)
                           {
                              continue loop3;
                           }
                           §§push(§§pop() + §§pop());
                           if(!(_loc15_ || Boolean(_loc3_)))
                           {
                              continue loop4;
                           }
                           if(§§pop() >= §§pop())
                           {
                              if(_loc14_)
                              {
                                 break loop4;
                              }
                              _loc7_++;
                              if(_loc14_)
                              {
                                 break loop4;
                              }
                              continue loop0;
                           }
                           _loc9_ = [];
                           if(!_loc14_)
                           {
                              §§push(0);
                              if(_loc15_)
                              {
                                 var _loc12_:* = §§pop();
                                 if(!_loc14_)
                                 {
                                    var _loc13_:* = this._dataMatrix.getColBy2DCoordinates(_loc7_,_loc8_);
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc13_,_loc12_));
                                       if(!(_loc14_ && Boolean(param1)))
                                       {
                                          if(§§pop())
                                          {
                                             _loc10_ = §§nextvalue(_loc12_,_loc13_);
                                             if(_loc10_.originID != param1)
                                             {
                                                if(!_loc14_)
                                                {
                                                   _loc9_.push(_loc10_);
                                                }
                                             }
                                             continue;
                                          }
                                          if(_loc15_ || Boolean(this))
                                          {
                                             if(!(_loc14_ && Boolean(param2)))
                                             {
                                                if(!_loc14_)
                                                {
                                                   this._dataMatrix.killColBy2DCoordinates(_loc7_,_loc8_);
                                                   if(_loc14_ && Boolean(this))
                                                   {
                                                   }
                                                   addr192:
                                                   _loc8_++;
                                                }
                                                §§goto(addr193);
                                             }
                                             addr184:
                                             if(_loc15_ || Boolean(param2))
                                             {
                                                §§goto(addr192);
                                             }
                                             §§goto(addr193);
                                          }
                                          §§goto(addr184);
                                       }
                                       break;
                                    }
                                    loop8:
                                    while(§§pop())
                                    {
                                       _loc11_ = §§nextvalue(_loc12_,_loc13_);
                                       if(_loc15_)
                                       {
                                          this._dataMatrix.stackObject(_loc11_,_loc7_,_loc8_);
                                       }
                                       while(true)
                                       {
                                          continue loop8;
                                       }
                                    }
                                    §§goto(addr183);
                                 }
                                 addr163:
                                 _loc13_ = _loc9_;
                                 §§goto(addr181);
                              }
                              addr160:
                              _loc12_ = §§pop();
                              if(_loc15_)
                              {
                                 §§goto(addr163);
                              }
                              §§goto(addr184);
                           }
                           §§goto(addr160);
                           §§push(0);
                        }
                        continue loop2;
                     }
                     return;
                  }
               }
            }
         }
      }
      
      public function killObjectByTypeAndRect(param1:String, param2:Rectangle) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc8_:* = 0;
         var _loc9_:Array = null;
         var _loc10_:SecurityStatusVo = null;
         var _loc11_:Object = null;
         var _loc3_:int = param2.width;
         var _loc4_:int = param2.height;
         var _loc5_:int = param2.x;
         var _loc6_:int = param2.y;
         §§push(_loc5_);
         if(_loc14_)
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
                        if(_loc14_ || Boolean(this))
                        {
                           §§push(§§pop());
                           if(_loc14_)
                           {
                              _loc8_ = §§pop();
                              if(!_loc15_)
                              {
                                 addr192:
                                 while(true)
                                 {
                                    §§push(_loc8_);
                                    if(_loc15_)
                                    {
                                       continue loop1;
                                    }
                                 }
                                 addr192:
                              }
                              break;
                           }
                           continue loop1;
                        }
                        while(true)
                        {
                           §§push(_loc6_);
                           if(_loc15_ && Boolean(this))
                           {
                              break;
                           }
                           §§push(_loc4_);
                           if(_loc15_)
                           {
                              continue loop3;
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc15_ && Boolean(this))
                           {
                              continue loop4;
                           }
                           if(§§pop() >= §§pop())
                           {
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 _loc7_++;
                                 if(_loc15_ && Boolean(param1))
                                 {
                                    break loop4;
                                 }
                              }
                              continue loop0;
                           }
                           _loc9_ = [];
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              §§push(0);
                              if(!(_loc15_ && Boolean(param2)))
                              {
                                 var _loc12_:* = §§pop();
                                 if(!_loc15_)
                                 {
                                    var _loc13_:* = this._dataMatrix.getColBy2DCoordinates(_loc7_,_loc8_);
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc13_,_loc12_));
                                       if(!(_loc15_ && Boolean(_loc3_)))
                                       {
                                          if(§§pop())
                                          {
                                             _loc10_ = §§nextvalue(_loc12_,_loc13_);
                                             if(_loc10_.securtiyType != param1)
                                             {
                                                if(_loc14_ || Boolean(this))
                                                {
                                                   _loc9_.push(_loc10_);
                                                }
                                             }
                                             continue;
                                          }
                                          if(!(_loc15_ && Boolean(_loc3_)))
                                          {
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                if(!(_loc15_ && Boolean(param1)))
                                                {
                                                   this._dataMatrix.killColBy2DCoordinates(_loc7_,_loc8_);
                                                   if(!_loc15_)
                                                   {
                                                      §§push(0);
                                                   }
                                                   §§goto(addr192);
                                                }
                                             }
                                          }
                                          if(_loc15_ && Boolean(param1))
                                          {
                                          }
                                          §§goto(addr192);
                                       }
                                       break;
                                    }
                                    loop8:
                                    while(§§pop())
                                    {
                                       _loc11_ = §§nextvalue(_loc12_,_loc13_);
                                       if(!_loc15_)
                                       {
                                          this._dataMatrix.stackObject(_loc11_,_loc7_,_loc8_);
                                       }
                                       while(true)
                                       {
                                          continue loop8;
                                       }
                                    }
                                    §§goto(addr182);
                                 }
                                 addr162:
                                 _loc13_ = _loc9_;
                                 §§goto(addr180);
                              }
                              _loc12_ = §§pop();
                              if(_loc14_)
                              {
                                 §§goto(addr162);
                              }
                              §§goto(addr183);
                           }
                           _loc8_++;
                           §§goto(addr192);
                        }
                        continue loop2;
                     }
                     return;
                  }
               }
            }
         }
      }
      
      public function get maxX() : int
      {
         return this._dataMatrix.maxX;
      }
      
      public function get maxY() : int
      {
         return this._dataMatrix.maxY;
      }
      
      public function getTileInformation(param1:int, param2:int, param3:String) : SecurityStatusVo
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:SecurityStatusVo = null;
         var _loc4_:SecurityStatusVo = new SecurityStatusVo(param1,param2,param3);
         var _loc5_:Dictionary = new Dictionary();
         var _loc7_:int = 0;
         var _loc8_:* = this._dataMatrix.getColBy2DCoordinates(param1,param2);
         while(true)
         {
            for each(_loc6_ in _loc8_)
            {
               if(_loc6_.securtiyType == _loc4_.securtiyType)
               {
                  if(_loc9_)
                  {
                     break;
                  }
                  _loc4_.level += _loc6_.level;
                  if(!(_loc10_ || Boolean(param2)))
                  {
                     break;
                  }
                  if(_loc6_.level == SecurityStatusVo.BLOCKED_BY_DEVICE)
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        break;
                     }
                  }
               }
            }
            return _loc4_;
         }
         return _loc6_;
      }
   }
}

