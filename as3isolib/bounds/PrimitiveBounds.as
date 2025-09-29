package as3isolib.bounds
{
   import as3isolib.core.IIsoDisplayObject;
   import as3isolib.geom.Pt;
   
   public class PrimitiveBounds implements IBounds
   {
      private var _target:IIsoDisplayObject;
      
      public function PrimitiveBounds(param1:IIsoDisplayObject)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               this._target = param1;
            }
         }
      }
      
      public function get volume() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._target.width);
         if(_loc2_ || _loc1_)
         {
            addr48:
            §§push(this._target);
            if(!_loc1_)
            {
               §§push(§§pop().length);
               if(_loc2_ || _loc1_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc1_)
                  {
                  }
                  §§goto(addr50);
               }
               addr49:
               addr50:
               return §§pop();
               §§push(§§pop() * §§pop());
            }
            §§goto(addr49);
            §§push(§§pop().height);
         }
         §§goto(addr48);
         §§push(this._target);
      }
      
      public function get width() : Number
      {
         return this._target.width;
      }
      
      public function get length() : Number
      {
         return this._target.length;
      }
      
      public function get height() : Number
      {
         return this._target.height;
      }
      
      public function get left() : Number
      {
         return this._target.x;
      }
      
      public function get right() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._target.x);
         if(!_loc1_)
         {
            §§push(§§pop() + this._target.width);
         }
         return §§pop();
      }
      
      public function get back() : Number
      {
         return this._target.y;
      }
      
      public function get front() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._target.y);
         if(!(_loc1_ && _loc1_))
         {
            §§push(§§pop() + this._target.length);
         }
         return §§pop();
      }
      
      public function get bottom() : Number
      {
         return this._target.z;
      }
      
      public function get top() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._target.z);
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(§§pop() + this._target.height);
         }
         return §§pop();
      }
      
      public function get centerPt() : Pt
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Pt = null;
         _loc1_ = new Pt();
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(_loc1_);
            §§push(this._target.x);
            if(_loc3_ || _loc2_)
            {
               §§push(this._target.width);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop() / 2);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().x = §§pop();
            if(_loc2_)
            {
            }
            §§goto(addr86);
         }
         §§push(_loc1_);
         §§push(this._target.y);
         if(!_loc2_)
         {
            §§push(this._target.length);
            if(!_loc2_)
            {
               §§push(§§pop() / 2);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().y = §§pop();
         if(!_loc2_)
         {
            §§goto(addr86);
         }
         addr86:
         §§push(_loc1_);
         §§push(this._target.z);
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push(this._target.height);
            if(_loc3_)
            {
               §§push(§§pop() / 2);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop().z = §§pop();
         return _loc1_;
      }
      
      public function getPts() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.push(new Pt(this.left,this.back,this.bottom));
            if(_loc3_)
            {
               _loc1_.push(new Pt(this.right,this.back,this.bottom));
               if(_loc2_)
               {
               }
            }
            _loc1_.push(new Pt(this.right,this.front,this.bottom));
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.push(new Pt(this.left,this.front,this.bottom));
               if(_loc3_)
               {
                  _loc1_.push(new Pt(this.left,this.back,this.top));
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr125:
                  _loc1_.push(new Pt(this.right,this.front,this.top));
                  if(_loc2_)
                  {
                  }
                  §§goto(addr147);
               }
            }
            §§goto(addr137);
         }
         _loc1_.push(new Pt(this.right,this.back,this.top));
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr125);
         }
         addr137:
         _loc1_.push(new Pt(this.left,this.front,this.top));
         addr147:
         return _loc1_;
      }
      
      public function intersects(param1:IBounds) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(Math.abs(this.centerPt.x - param1.centerPt.x) <= this._target.width / 2 + param1.width / 2);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(Math.abs(this.centerPt.y - param1.centerPt.y) <= this._target.length / 2 + param1.length / 2);
                           if(_loc3_)
                           {
                           }
                           addr90:
                           §§pop();
                           if(_loc3_)
                           {
                           }
                        }
                        §§push(Math.abs(this.centerPt.z - param1.centerPt.z) <= this._target.height / 2 + param1.height / 2);
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr138);
                     }
                     §§goto(addr140);
                  }
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr138);
               }
            }
            if(§§pop())
            {
               if(_loc2_)
               {
               }
               §§goto(addr140);
            }
            addr140:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(!(_loc2_ && _loc2_))
         {
            addr138:
            return §§pop();
         }
         §§goto(addr140);
      }
      
      public function containsPt(param1:Pt) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.left);
            if(!_loc3_)
            {
               §§push(§§pop() <= param1.x);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§push(param1.x <= this.right);
                              if(_loc3_)
                              {
                              }
                              addr155:
                              §§pop();
                              if(_loc3_ && _loc2_)
                              {
                              }
                              addr195:
                              return false;
                              addr194:
                           }
                           addr172:
                           §§push(param1.z <= this.top);
                           if(!_loc3_)
                           {
                              addr177:
                              if(§§pop())
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr194);
                           }
                           §§goto(addr195);
                        }
                        addr122:
                        §§pop();
                        if(_loc2_ || _loc3_)
                        {
                           §§push(this.bottom);
                           if(_loc2_ || _loc3_)
                           {
                           }
                           §§goto(addr172);
                        }
                        §§goto(addr195);
                     }
                     §§push(§§pop());
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§push(this.back);
                                 if(_loc2_ || Boolean(param1))
                                 {
                                    §§push(§§pop() <= param1.y);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(_loc2_)
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§push(param1.y <= this.front);
                                                   if(_loc2_ || Boolean(param1))
                                                   {
                                                   }
                                                   addr151:
                                                   §§push(§§pop());
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr177);
                                 }
                                 §§goto(addr172);
                              }
                              §§goto(addr195);
                           }
                        }
                        §§push(§§pop());
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr122);
                        }
                        §§goto(addr195);
                     }
                     §§goto(addr177);
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§goto(addr155);
                     }
                  }
                  §§goto(addr177);
               }
               §§goto(addr193);
            }
            §§push(param1.z);
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop() <= §§pop());
               if(!_loc3_)
               {
                  §§goto(addr151);
               }
               §§goto(addr155);
            }
            §§goto(addr172);
         }
         §§push(true);
         if(_loc2_ || _loc3_)
         {
            addr193:
            return §§pop();
         }
         §§goto(addr155);
      }
   }
}

