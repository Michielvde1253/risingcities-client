package as3isolib.bounds
{
   import as3isolib.core.IIsoDisplayObject;
   import as3isolib.display.scene.IIsoScene;
   import as3isolib.geom.Pt;
   
   public class SceneBounds implements IBounds
   {
      private var _left:Number;
      
      private var _right:Number;
      
      private var _back:Number;
      
      private var _front:Number;
      
      private var _bottom:Number;
      
      private var _top:Number;
      
      private var _target:IIsoScene;
      
      private var excludeAnimated:Boolean = false;
      
      public function SceneBounds(param1:IIsoScene)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc3_ || _loc2_)
            {
               this._target = param1;
               if(!_loc2_)
               {
                  this.calculateBounds();
               }
            }
         }
      }
      
      public function get volume() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this.width);
         if(!_loc1_)
         {
            §§push(this.length);
            if(_loc2_)
            {
               §§push(§§pop() * §§pop());
               if(_loc1_)
               {
               }
               §§goto(addr28);
            }
            addr27:
            addr28:
            return §§pop();
            §§push(§§pop() * §§pop());
         }
         §§goto(addr27);
         §§push(this.height);
      }
      
      public function get width() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._right);
         if(_loc1_ || Boolean(this))
         {
            §§push(§§pop() - this._left);
         }
         return §§pop();
      }
      
      public function get length() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._front);
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(§§pop() - this._back);
         }
         return §§pop();
      }
      
      public function get height() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._top);
         if(_loc2_)
         {
            §§push(§§pop() - this._bottom);
         }
         return §§pop();
      }
      
      public function get left() : Number
      {
         return this._left;
      }
      
      public function get right() : Number
      {
         return this._right;
      }
      
      public function get back() : Number
      {
         return this._back;
      }
      
      public function get front() : Number
      {
         return this._front;
      }
      
      public function get bottom() : Number
      {
         return this._bottom;
      }
      
      public function get top() : Number
      {
         return this._top;
      }
      
      public function get centerPt() : Pt
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Pt = new Pt();
         if(_loc3_ || Boolean(this))
         {
            §§push(_loc1_);
            §§push(this._right);
            if(_loc3_ || _loc2_)
            {
               §§push(§§pop() - this._left);
               if(!_loc2_)
               {
                  §§push(§§pop() / 2);
               }
            }
            §§pop().x = §§pop();
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(_loc1_);
               §§push(this._front);
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop() - this._back);
                  if(!_loc2_)
                  {
                     §§push(§§pop() / 2);
                  }
               }
               §§pop().y = §§pop();
               if(_loc2_)
               {
               }
               §§goto(addr102);
            }
         }
         §§push(_loc1_);
         §§push(this._top);
         if(!_loc2_)
         {
            §§push(§§pop() - this._bottom);
            if(_loc3_ || Boolean(this))
            {
               §§push(§§pop() / 2);
            }
         }
         §§pop().z = §§pop();
         addr102:
         return _loc1_;
      }
      
      public function getPts() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_ || _loc3_)
         {
            _loc1_.push(new Pt(this._left,this._back,this._bottom));
            if(_loc3_)
            {
               _loc1_.push(new Pt(this._right,this._back,this._bottom));
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr101);
         }
         _loc1_.push(new Pt(this._right,this._front,this._bottom));
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.push(new Pt(this._left,this._front,this._bottom));
            if(_loc2_)
            {
            }
            §§goto(addr101);
         }
         _loc1_.push(new Pt(this._left,this._back,this._top));
         if(!_loc2_)
         {
            addr101:
            _loc1_.push(new Pt(this._right,this._back,this._top));
            if(!(_loc2_ && Boolean(this)))
            {
               addr125:
               _loc1_.push(new Pt(this._right,this._front,this._top));
               if(!_loc2_)
               {
                  _loc1_.push(new Pt(this._left,this._front,this._top));
               }
            }
            return _loc1_;
         }
         §§goto(addr125);
      }
      
      public function intersects(param1:IBounds) : Boolean
      {
         return false;
      }
      
      public function containsPt(param1:Pt) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            addr143:
            §§push(this._left);
            if(!_loc2_)
            {
               §§push(§§pop() <= param1.x);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(param1.x <= this._right);
                              if(_loc3_ || _loc3_)
                              {
                              }
                              addr52:
                              §§pop();
                              if(!_loc2_)
                              {
                                 §§push(this._back);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop() <= param1.y);
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop());
                                       if(_loc3_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc3_)
                                             {
                                                §§pop();
                                                if(_loc3_ || _loc2_)
                                                {
                                                   §§push(param1.y <= this._front);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr131);
                                                }
                                             }
                                          }
                                          addr92:
                                          §§push(§§pop());
                                          if(!_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!_loc2_)
                                                {
                                                   §§pop();
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§push(this._bottom);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§push(param1.z);
                                                         if(_loc3_)
                                                         {
                                                            §§push(§§pop() <= §§pop());
                                                            if(_loc2_ && Boolean(param1))
                                                            {
                                                            }
                                                            §§goto(addr131);
                                                         }
                                                         addr145:
                                                         §§push(§§pop() <= §§pop());
                                                         if(_loc3_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr131);
                                             }
                                             addr153:
                                             if(§§pop())
                                             {
                                                if(_loc3_ || _loc2_)
                                                {
                                                }
                                             }
                                             §§goto(addr131);
                                          }
                                       }
                                       addr128:
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr131);
                                       }
                                       §§goto(addr153);
                                    }
                                    §§goto(addr164);
                                 }
                              }
                              §§push(true);
                              if(_loc3_)
                              {
                                 addr164:
                                 return §§pop();
                              }
                              addr131:
                              §§pop();
                              if(_loc3_)
                              {
                              }
                              return false;
                           }
                        }
                     }
                     §§push(§§pop());
                     if(_loc2_)
                     {
                     }
                     §§goto(addr128);
                  }
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr52);
                     }
                  }
                  §§goto(addr92);
               }
               §§goto(addr128);
               §§push(§§pop());
            }
            §§goto(addr145);
            §§push(this._top);
         }
         §§goto(addr143);
         §§push(param1.z);
      }
      
      public function get excludeAnimatedChildren() : Boolean
      {
         return this.excludeAnimated;
      }
      
      public function set excludeAnimatedChildren(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.excludeAnimated = param1;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr40);
         }
         this.calculateBounds();
         addr40:
      }
      
      private function calculateBounds() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IIsoDisplayObject = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._target.displayListChildren;
         for each(_loc1_ in _loc3_)
         {
            if(!_loc4_)
            {
               §§push(this.excludeAnimated);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(!(_loc4_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§pop();
                              if(!_loc4_)
                              {
                                 §§push(_loc1_.isAnimated);
                                 if(_loc5_)
                                 {
                                    §§push(§§pop());
                                    if(_loc5_ || _loc3_)
                                    {
                                    }
                                    addr408:
                                    §§pop();
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       addr422:
                                       if(_loc1_.isoBounds.top > this._top)
                                       {
                                          if(!(_loc4_ && Boolean(_loc1_)))
                                          {
                                             addr430:
                                             this._top = _loc1_.isoBounds.top;
                                          }
                                       }
                                    }
                                    continue;
                                 }
                              }
                              addr397:
                              §§push(isNaN(this._top));
                              if(_loc5_)
                              {
                              }
                              §§goto(addr422);
                           }
                           addr360:
                           §§pop();
                           if(!_loc4_)
                           {
                              addr363:
                              §§push(_loc1_.isoBounds);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(§§pop().bottom);
                                 if(_loc5_)
                                 {
                                    addr375:
                                    §§push(this._bottom);
                                    if(_loc5_)
                                    {
                                       addr379:
                                       §§push(§§pop() < §§pop());
                                       if(!_loc4_)
                                       {
                                          addr382:
                                          if(§§pop())
                                          {
                                             if(!(_loc4_ && Boolean(_loc2_)))
                                             {
                                                addr390:
                                                this._bottom = _loc1_.isoBounds.bottom;
                                                if(!_loc5_)
                                                {
                                                   continue;
                                                }
                                             }
                                          }
                                          §§goto(addr397);
                                       }
                                       §§goto(addr408);
                                    }
                                 }
                              }
                              §§goto(addr422);
                           }
                           §§goto(addr430);
                        }
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              continue;
                           }
                           addr210:
                           §§push(isNaN(this._back));
                           if(_loc4_)
                           {
                           }
                           addr349:
                           §§push(§§pop());
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              addr357:
                              if(!§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    §§goto(addr360);
                                 }
                              }
                              §§goto(addr382);
                           }
                           if(!§§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§goto(addr408);
                              }
                           }
                           §§goto(addr422);
                        }
                        else
                        {
                           §§push(isNaN(this._left));
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(_loc4_)
                              {
                              }
                              §§goto(addr357);
                           }
                        }
                        §§push(§§pop());
                        if(_loc5_ || _loc3_)
                        {
                           if(!§§pop())
                           {
                              if(_loc5_ || _loc3_)
                              {
                                 addr233:
                                 §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(_loc1_.isoBounds);
                                    if(_loc5_ || Boolean(_loc1_))
                                    {
                                       addr245:
                                       §§push(§§pop().back);
                                       if(_loc5_)
                                       {
                                          §§push(this._back);
                                          if(!(_loc4_ && Boolean(_loc2_)))
                                          {
                                             addr257:
                                             §§push(§§pop() < §§pop());
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          §§goto(addr422);
                                       }
                                       §§goto(addr375);
                                    }
                                    §§goto(addr422);
                                 }
                                 §§goto(addr390);
                              }
                              §§goto(addr349);
                           }
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 this._back = _loc1_.isoBounds.back;
                                 if(_loc5_)
                                 {
                                 }
                                 §§goto(addr397);
                              }
                              addr308:
                              §§push(_loc1_.isoBounds);
                              if(!_loc4_)
                              {
                                 §§push(§§pop().front);
                                 if(!_loc4_)
                                 {
                                    §§push(this._front);
                                    if(_loc5_)
                                    {
                                       §§push(§§pop() > §§pop());
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          addr327:
                                          if(§§pop())
                                          {
                                             if(_loc5_)
                                             {
                                                this._front = _loc1_.isoBounds.front;
                                                if(_loc4_ && Boolean(_loc1_))
                                                {
                                                }
                                                §§goto(addr422);
                                             }
                                          }
                                          §§push(isNaN(this._bottom));
                                          if(!_loc4_)
                                          {
                                             §§goto(addr349);
                                          }
                                          §§goto(addr408);
                                       }
                                       §§goto(addr382);
                                    }
                                    §§goto(addr379);
                                 }
                              }
                              §§goto(addr422);
                           }
                           addr282:
                           §§push(isNaN(this._front));
                           if(!_loc4_)
                           {
                              addr289:
                              §§push(§§pop());
                              if(_loc5_)
                              {
                                 if(!§§pop())
                                 {
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§pop();
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr308);
                                       }
                                       §§goto(addr430);
                                    }
                                    §§goto(addr360);
                                 }
                                 §§goto(addr327);
                              }
                           }
                           §§goto(addr408);
                        }
                        §§goto(addr357);
                     }
                     if(!§§pop())
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr289);
                     }
                     addr130:
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                        }
                        addr203:
                        this._right = _loc1_.isoBounds.right;
                        if(!_loc4_)
                        {
                           §§goto(addr210);
                        }
                        §§goto(addr363);
                     }
                     addr140:
                     §§push(isNaN(this._right));
                     if(_loc5_)
                     {
                        §§push(§§pop());
                        if(!(_loc4_ && _loc3_))
                        {
                           if(!§§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    §§push(_loc1_.isoBounds);
                                    if(_loc5_ || Boolean(_loc1_))
                                    {
                                       addr180:
                                       §§push(§§pop().right);
                                       if(!_loc4_)
                                       {
                                          §§push(this._right);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             addr192:
                                             §§push(§§pop() > §§pop());
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr408);
                                          }
                                          §§goto(addr257);
                                       }
                                       §§goto(addr375);
                                    }
                                    §§goto(addr245);
                                 }
                                 §§goto(addr327);
                              }
                              §§goto(addr233);
                           }
                        }
                        §§goto(addr357);
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr203);
                        }
                        §§goto(addr282);
                     }
                     §§goto(addr210);
                  }
                  §§pop();
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(_loc1_.isoBounds);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(§§pop().left);
                        if(_loc5_)
                        {
                           §§push(this._left);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§pop() < §§pop());
                              if(!_loc4_)
                              {
                                 §§goto(addr130);
                              }
                              §§goto(addr408);
                           }
                           §§goto(addr192);
                        }
                        §§goto(addr375);
                     }
                     §§goto(addr180);
                  }
                  §§goto(addr327);
               }
               §§goto(addr210);
               §§push(§§pop());
            }
            this._left = _loc1_.isoBounds.left;
            if(!_loc4_)
            {
               §§goto(addr140);
            }
            §§goto(addr308);
         }
         if(!_loc4_)
         {
            if(isNaN(this._left))
            {
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  this._left = 0;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr509);
               }
               addr480:
               if(isNaN(this._back))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this._back = 0;
                     if(_loc5_)
                     {
                     }
                     addr509:
                     this._front = 0;
                     if(!(_loc4_ && _loc3_))
                     {
                        addr519:
                        if(isNaN(this._bottom))
                        {
                           if(_loc5_)
                           {
                              addr533:
                              this._bottom = 0;
                              if(_loc4_)
                              {
                              }
                              §§goto(addr550);
                           }
                        }
                     }
                     if(isNaN(this._top))
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr550);
                        }
                     }
                     §§goto(addr550);
                  }
                  §§goto(addr519);
               }
            }
            if(isNaN(this._right))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._right = 0;
                  if(_loc5_)
                  {
                  }
                  addr550:
                  this._top = 0;
                  return;
               }
            }
            §§goto(addr480);
         }
         if(isNaN(this._front))
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               §§goto(addr509);
            }
            §§goto(addr533);
         }
         §§goto(addr519);
      }
   }
}

