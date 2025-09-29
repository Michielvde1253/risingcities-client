package com.greensock.motionPaths
{
   import flash.display.Shape;
   import flash.events.Event;
   
   public class MotionPath extends Shape
   {
      protected static const _RAD2DEG:Number = 57.29577951308232;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _RAD2DEG = 180 / Math.PI;
         if(_loc1_)
         {
         }
         §§goto(addr29);
      }
      
      protected static const _DEG2RAD:Number = Math.PI / 180;
      
      addr29:
      
      protected var _progress:Number;
      
      protected var _scaleMode:String;
      
      protected var _redrawLine:Boolean;
      
      protected var _rawProgress:Number;
      
      protected var _caps:String;
      
      protected var _lineAlpha:Number;
      
      protected var _joints:String;
      
      protected var _miterLimit:Number;
      
      protected var _color:uint;
      
      protected var _pixelHinting:Boolean;
      
      protected var _thickness:Number;
      
      protected var _rootFollower:PathFollower;
      
      public function MotionPath()
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super();
            if(!_loc3_)
            {
               var _loc1_:int;
               _rawProgress = _loc1_ = 0;
               _progress = _loc1_;
               if(_loc2_)
               {
                  lineStyle(1,6710886,1,false,"none",null,null,3,true);
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr70);
               }
            }
         }
         this.addEventListener(Event.ADDED_TO_STAGE,onAddedToStage,false,0,true);
         addr70:
      }
      
      override public function set y(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.y = param1;
            if(_loc2_)
            {
               update();
            }
         }
      }
      
      public function get targets() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:uint = 0;
         var _loc3_:PathFollower = _rootFollower;
         while(_loc3_)
         {
            var _loc4_:*;
            _loc1_[_loc4_ = _loc2_++] = _loc3_.target;
            _loc3_ = _loc3_.cachedNext;
         }
         return _loc1_;
      }
      
      public function get rawProgress() : Number
      {
         return _rawProgress;
      }
      
      public function renderObjectAt(param1:Object, param2:Number, param3:Boolean = false, param4:Number = 0) : void
      {
      }
      
      override public function set width(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.width = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr27);
         }
         update();
         addr27:
      }
      
      public function getFollower(param1:Object) : PathFollower
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            if(param1 is PathFollower)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            var _loc2_:PathFollower = _rootFollower;
            while(_loc2_)
            {
               if(_loc2_.target == param1)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     return _loc2_;
                  }
                  break;
               }
               _loc2_ = _loc2_.cachedNext;
            }
            return null;
         }
         return param1 as PathFollower;
      }
      
      protected function _normalize(param1:Number) : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(param1);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(1);
               if(!(_loc2_ && Boolean(param1)))
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr111);
                     }
                  }
                  else
                  {
                     §§push(param1);
                     if(_loc3_)
                     {
                        §§goto(addr81);
                     }
                  }
                  addr110:
                  param1 = §§pop();
                  §§goto(addr111);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr111);
            }
            §§push(§§pop() - int(param1));
            if(_loc3_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  param1 = §§pop();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr111);
            }
            §§goto(addr107);
         }
         §§push(param1);
         if(_loc3_)
         {
            §§push(§§pop() - (int(param1) - 1));
            if(_loc3_)
            {
               addr107:
               §§push(§§pop());
               if(!_loc2_)
               {
                  §§goto(addr110);
               }
               addr111:
               §§push(param1);
               if(_loc2_ && _loc2_)
               {
                  addr81:
                  §§push(0);
               }
               return param1;
            }
         }
         §§goto(addr110);
      }
      
      public function lineStyle(param1:Number = 1, param2:uint = 6710886, param3:Number = 1, param4:Boolean = false, param5:String = "none", param6:String = null, param7:String = null, param8:Number = 3, param9:Boolean = false) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         if(!_loc10_)
         {
            _thickness = param1;
            if(_loc11_)
            {
               _color = param2;
               if(!_loc10_)
               {
                  _lineAlpha = param3;
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     _pixelHinting = param4;
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        _scaleMode = param5;
                        if(_loc11_ || Boolean(this))
                        {
                        }
                     }
                     _caps = param6;
                     if(_loc10_)
                     {
                     }
                  }
                  addr109:
                  update();
               }
               _joints = param7;
               if(_loc11_ || Boolean(param1))
               {
               }
               addr95:
               _redrawLine = true;
               if(!(_loc10_ && Boolean(param1)))
               {
                  if(!param9)
                  {
                     if(!_loc10_)
                     {
                        §§goto(addr109);
                     }
                  }
               }
            }
            _miterLimit = param8;
            if(!(_loc10_ && Boolean(param1)))
            {
               §§goto(addr95);
            }
            §§goto(addr109);
         }
      }
      
      override public function set scaleY(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.scaleY = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               update();
            }
         }
      }
      
      public function removeAllFollowers() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PathFollower = null;
         var _loc1_:PathFollower = _rootFollower;
         while(_loc1_)
         {
            _loc2_ = _loc1_.cachedNext;
            if(_loc4_)
            {
               var _loc3_:*;
               _loc1_.cachedPrev = _loc3_ = null;
               _loc1_.cachedNext = _loc3_;
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  _loc1_.path = null;
               }
            }
            _loc1_ = _loc2_;
         }
         if(!_loc5_)
         {
            _rootFollower = null;
         }
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            update();
         }
      }
      
      override public function set scaleX(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.scaleX = param1;
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         update();
         addr27:
      }
      
      public function get followers() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:uint = 0;
         var _loc3_:PathFollower = _rootFollower;
         while(_loc3_)
         {
            var _loc4_:*;
            _loc1_[_loc4_ = _loc2_++] = _loc3_;
            _loc3_ = _loc3_.cachedNext;
         }
         return _loc1_;
      }
      
      override public function get height() : Number
      {
         return super.height;
      }
      
      public function get progress() : Number
      {
         return _progress;
      }
      
      public function removeFollower(param1:*) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PathFollower = getFollower(param1);
         if(!_loc5_)
         {
            if(_loc2_ == null)
            {
               if(!_loc5_)
               {
                  return;
               }
            }
            else
            {
               §§push(_loc2_.cachedNext);
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ || _loc3_)
                     {
                        §§push(_loc2_.cachedNext);
                     }
                  }
               }
               §§pop().cachedPrev = _loc2_.cachedPrev;
               if(_loc5_)
               {
               }
               addr78:
               _loc2_.cachedPrev.cachedNext = _loc2_.cachedNext;
               addr76:
               if(!_loc5_)
               {
                  addr107:
                  _loc2_.cachedNext = _loc2_.cachedPrev = null;
                  if(_loc4_)
                  {
                     addr118:
                     _loc2_.path = null;
                  }
               }
               §§goto(addr121);
            }
            _rootFollower = _loc2_.cachedNext;
            §§goto(addr89);
         }
         §§push(_loc2_.cachedPrev);
         if(_loc4_ || param1)
         {
            if(§§pop())
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr76);
               }
               §§goto(addr118);
            }
            else if(_rootFollower == _loc2_)
            {
               if(!_loc5_)
               {
                  addr89:
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     §§goto(addr107);
                  }
                  addr121:
                  return;
               }
               §§goto(addr118);
            }
            §§goto(addr107);
         }
         §§goto(addr78);
      }
      
      override public function get width() : Number
      {
         return super.width;
      }
      
      public function update(param1:Event = null) : void
      {
      }
      
      override public function get scaleX() : Number
      {
         return super.scaleX;
      }
      
      override public function get scaleY() : Number
      {
         return super.scaleY;
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && _loc3_))
         {
            §§push(param1);
            if(_loc4_)
            {
               §§push(1);
               if(!(_loc5_ && Boolean(this)))
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        _rawProgress = param1;
                        if(_loc5_)
                        {
                        }
                        addr176:
                        addr194:
                        §§push(param1);
                        if(!(_loc5_ && _loc2_))
                        {
                           addr185:
                           §§push(§§pop() - _progress);
                           if(_loc4_ || Boolean(param1))
                           {
                              addr193:
                              §§push(§§pop());
                           }
                        }
                        var _loc2_:* = §§pop();
                        var _loc3_:PathFollower = _rootFollower;
                        while(true)
                        {
                           if(!_loc3_)
                           {
                              if(_loc5_ && _loc2_)
                              {
                              }
                              break;
                           }
                           §§push(_loc3_);
                           §§push(_loc3_.cachedProgress);
                           if(!(_loc5_ && _loc2_))
                           {
                              §§push(§§pop() + _loc2_);
                           }
                           §§pop().cachedProgress = §§pop();
                           if(_loc4_ || Boolean(param1))
                           {
                              §§push(_loc3_);
                              §§push(_loc3_.cachedRawProgress);
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() + _loc2_);
                              }
                              §§pop().cachedRawProgress = §§pop();
                              if(_loc4_)
                              {
                                 §§push(_loc3_.cachedProgress);
                                 if(!_loc5_)
                                 {
                                    addr280:
                                    §§push(1);
                                    if(_loc4_ || Boolean(this))
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          if(!(_loc4_ || _loc2_))
                                          {
                                             break;
                                          }
                                          §§push(_loc3_);
                                          §§push(_loc3_.cachedProgress);
                                          if(_loc4_)
                                          {
                                             §§push(§§pop() - int(_loc3_.cachedProgress));
                                          }
                                          §§pop().cachedProgress = §§pop();
                                          if(_loc5_)
                                          {
                                             break;
                                          }
                                          §§push(_loc3_.cachedProgress);
                                          if(_loc4_)
                                          {
                                          }
                                          addr292:
                                          if(§§pop() < §§pop())
                                          {
                                             if(_loc4_ || Boolean(param1))
                                             {
                                                §§push(_loc3_);
                                                §§push(_loc3_.cachedProgress);
                                                if(!(_loc5_ && _loc2_))
                                                {
                                                   §§push(§§pop() - (int(_loc3_.cachedProgress) - 1));
                                                }
                                                §§pop().cachedProgress = §§pop();
                                                if(!_loc5_)
                                                {
                                                   continue;
                                                }
                                             }
                                             break;
                                          }
                                          continue;
                                       }
                                       §§push(_loc3_.cachedProgress);
                                       §§goto(addr292);
                                       §§push(0);
                                    }
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc5_)
                                       {
                                       }
                                       addr349:
                                       update();
                                       break;
                                    }
                                    continue;
                                 }
                                 §§push(0);
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    §§goto(addr280);
                                 }
                                 else
                                 {
                                    §§goto(addr292);
                                 }
                              }
                              _loc3_.cachedProgress = 1;
                              if(_loc4_)
                              {
                                 §§goto(addr280);
                              }
                           }
                           break;
                           _progress = param1;
                           if(_loc4_ || Boolean(param1))
                           {
                              §§goto(addr349);
                           }
                           break;
                           _loc3_ = _loc3_.cachedNext;
                        }
                        return;
                        addr105:
                     }
                     §§push(param1);
                     if(!(_loc5_ && _loc2_))
                     {
                        §§push(§§pop() - int(param1));
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr193);
                     }
                     param1 = §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(param1);
                        if(!(_loc5_ && _loc2_))
                        {
                           §§push(0);
                           if(_loc5_)
                           {
                           }
                           §§goto(addr176);
                        }
                        else
                        {
                           addr109:
                           §§push(0);
                        }
                        if(§§pop() < §§pop())
                        {
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                           addr128:
                           §§push(param1);
                           if(_loc4_ || Boolean(param1))
                           {
                              §§push(int(param1) - 1);
                              if(!_loc5_)
                              {
                                 §§push(§§pop() - §§pop());
                                 if(_loc5_ && Boolean(param1))
                                 {
                                 }
                                 §§goto(addr194);
                              }
                           }
                           §§goto(addr185);
                        }
                        else
                        {
                           _rawProgress = int(_rawProgress) + param1;
                        }
                        §§goto(addr176);
                     }
                  }
                  else
                  {
                     §§push(param1);
                     if(!_loc5_)
                     {
                        §§goto(addr109);
                     }
                  }
                  §§push(§§pop());
                  if(_loc4_)
                  {
                  }
                  §§goto(addr185);
               }
               if(§§pop() == §§pop())
               {
                  if(_loc4_ || _loc2_)
                  {
                     §§push(1);
                     if(_loc4_ || Boolean(param1))
                     {
                        param1 = §§pop();
                        if(_loc5_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr185);
                  }
                  §§goto(addr176);
               }
               §§goto(addr105);
            }
            param1 = §§pop();
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               addr161:
            }
            §§goto(addr176);
         }
         _rawProgress = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr128);
         }
         §§goto(addr161);
      }
      
      override public function set height(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.height = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               update();
            }
         }
      }
      
      public function addFollower(param1:*, param2:Number = 0, param3:Boolean = false, param4:Number = 0) : PathFollower
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:PathFollower = getFollower(param1);
         if(_loc5_ == null)
         {
            if(!_loc6_)
            {
               _loc5_ = new PathFollower(param1);
            }
            §§goto(addr110);
         }
         _loc5_.autoRotate = param3;
         if(!(_loc6_ && param1))
         {
            _loc5_.rotationOffset = param4;
            if(!(_loc6_ && Boolean(param2)))
            {
               if(_loc5_.path != this)
               {
                  if(!_loc6_)
                  {
                     §§push(_rootFollower);
                     if(!_loc6_)
                     {
                        §§goto(addr83);
                     }
                     §§pop().cachedPrev = _loc5_;
                     if(!(_loc6_ && Boolean(this)))
                     {
                        addr83:
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(param2)))
                           {
                              §§push(_rootFollower);
                           }
                        }
                        _loc5_.cachedNext = _rootFollower;
                        if(_loc7_ || Boolean(param2))
                        {
                        }
                        §§goto(addr110);
                     }
                     §§goto(addr120);
                  }
               }
            }
            §§goto(addr110);
         }
         _rootFollower = _loc5_;
         if(!(_loc6_ && param1))
         {
            §§goto(addr110);
         }
         addr110:
         _loc5_.path = this;
         if(!(_loc6_ && Boolean(this)))
         {
            addr120:
            _loc5_.progress = param2;
         }
         return _loc5_;
      }
      
      public function distribute(param1:Array = null, param2:Number = 0, param3:Number = 1, param4:Boolean = false, param5:Number = 0) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc6_:PathFollower = null;
         if(_loc11_ || Boolean(param1))
         {
            addr45:
            §§push(param1);
            if(!(_loc10_ && Boolean(param1)))
            {
               if(§§pop() == null)
               {
                  if(_loc10_)
                  {
                  }
                  §§goto(addr70);
               }
               addr47:
               §§push(_normalize(param2));
               if(_loc11_)
               {
                  §§push(§§pop());
                  if(_loc11_ || Boolean(param3))
                  {
                     param2 = §§pop();
                     if(!_loc10_)
                     {
                        §§push(_normalize(param3));
                        if(_loc11_)
                        {
                        }
                     }
                     §§goto(addr70);
                  }
                  §§goto(addr69);
               }
               addr69:
               param3 = §§pop();
               addr70:
               addr71:
               var _loc7_:* = int(param1.length);
               §§push(_loc7_);
               if(!(_loc10_ && Boolean(param2)))
               {
                  if(§§pop() > 1)
                  {
                     §§push(param3);
                     if(_loc11_ || Boolean(param2))
                     {
                        §§push(param2);
                        if(_loc11_ || Boolean(param3))
                        {
                           addr128:
                           §§push(§§pop() - §§pop());
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              §§push(_loc7_ - 1);
                           }
                           §§push(§§pop());
                        }
                        §§push(§§pop() / §§pop());
                        if(_loc11_ || Boolean(this))
                        {
                           §§push(§§pop());
                           if(_loc10_)
                           {
                           }
                        }
                        §§goto(addr128);
                     }
                  }
                  else
                  {
                     §§push(1);
                  }
                  §§goto(addr134);
               }
               §§push(§§pop());
               if(_loc11_)
               {
                  §§goto(addr128);
               }
               addr134:
               var _loc8_:* = §§pop();
               while(true)
               {
                  §§push(_loc7_);
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     §§push(§§pop() - 1);
                     if(_loc11_ || Boolean(param3))
                     {
                        §§push(§§pop());
                        if(!(_loc10_ && Boolean(param3)))
                        {
                           §§push(§§pop());
                           if(_loc11_)
                           {
                              _loc7_ = §§pop();
                           }
                        }
                        addr234:
                        if(§§pop() <= §§pop())
                        {
                           break;
                        }
                        _loc6_ = getFollower(param1[_loc7_]);
                        if(_loc6_ == null)
                        {
                           if(_loc11_)
                           {
                              _loc6_ = this.addFollower(param1[_loc7_],0,param4,param5);
                           }
                           addr190:
                           this.renderObjectAt(_loc6_.target,_loc6_.cachedProgress,param4,param5);
                           continue;
                        }
                        §§push(_loc6_);
                        §§push(_loc6_);
                        §§push(param2);
                        if(!_loc10_)
                        {
                           §§push(_loc8_);
                           if(_loc11_ || Boolean(param3))
                           {
                              §§push(§§pop() * _loc7_);
                              if(_loc11_)
                              {
                              }
                              addr178:
                              var _loc9_:* = §§pop();
                              §§pop().cachedRawProgress = §§pop();
                              §§pop().cachedProgress = _loc9_;
                              if(_loc10_ && Boolean(param1))
                              {
                                 continue;
                              }
                              §§goto(addr190);
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§goto(addr178);
                        §§push(§§pop());
                     }
                  }
                  §§goto(addr234);
               }
               return;
               §§push(§§pop());
            }
            param1 = §§pop();
            §§goto(addr47);
         }
         §§push(this.followers);
         if(_loc11_ || Boolean(param2))
         {
            §§goto(addr45);
         }
         §§goto(addr71);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.visible = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr38);
         }
         _redrawLine = true;
         if(!_loc2_)
         {
            §§goto(addr38);
         }
         addr38:
         update();
      }
      
      override public function set x(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.x = param1;
            if(!(_loc3_ && _loc2_))
            {
               update();
            }
         }
      }
      
      public function set rawProgress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.progress = param1;
         }
      }
      
      override public function get visible() : Boolean
      {
         return super.visible;
      }
      
      override public function get x() : Number
      {
         return super.x;
      }
      
      override public function get y() : Number
      {
         return super.y;
      }
      
      override public function set rotation(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.rotation = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               update();
            }
         }
      }
      
      override public function get rotation() : Number
      {
         return super.rotation;
      }
   }
}

