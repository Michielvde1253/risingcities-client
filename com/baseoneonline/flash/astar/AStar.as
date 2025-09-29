package com.baseoneonline.flash.astar
{
   import com.baseoneonline.flash.geom.IntPoint;
   
   public class AStar
   {
      private static const COST_ORTHOGONAL:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         COST_ORTHOGONAL = 1;
      }
      
      private var width:int;
      
      private var height:int;
      
      private var _start:AStarNode;
      
      private var _goal:AStarNode;
      
      private var _map:Vector.<Vector.<AStarNode>>;
      
      public var open:Vector.<AStarNode>;
      
      public var closed:Vector.<AStarNode>;
      
      private var dist:Function;
      
      private var _type:String;
      
      public function AStar(param1:IAStarSearchable, param2:String)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.dist = this.distManhattanLinearTieBreak;
            if(_loc4_)
            {
               super();
               if(_loc3_)
               {
               }
               addr62:
               this._type = param2;
               if(_loc4_ || Boolean(this))
               {
                  addr72:
                  this._map = this.createMap(param1,this._type);
               }
            }
            this.width = param1.getWidth();
            if(_loc4_ || Boolean(this))
            {
               this.height = param1.getHeight();
               if(!_loc3_)
               {
                  §§goto(addr62);
               }
               §§goto(addr72);
            }
         }
      }
      
      private static function hasElement(param1:Vector.<AStarNode>, param2:Object) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:* = param1;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(_loc7_)
               {
                  break;
               }
               if(_loc3_ == param2)
               {
                  if(_loc6_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      private static function removeFromArray(param1:Vector.<AStarNode>, param2:Object) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               if(_loc5_)
               {
                  param1.splice(_loc3_,1);
                  if(_loc4_ && Boolean(param2))
                  {
                     continue;
                  }
               }
               §§push(true);
               if(_loc5_ || Boolean(_loc3_))
               {
                  return §§pop();
               }
               addr74:
               return §§pop();
            }
            _loc3_++;
            if(_loc4_)
            {
               break;
            }
         }
         §§goto(addr74);
         §§push(false);
      }
      
      public function solve() : Vector.<IntPoint>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:AStarNode = null;
         var _loc4_:* = NaN;
         var _loc5_:* = false;
         var _loc6_:Vector.<IntPoint> = null;
         if(_loc10_ || _loc2_)
         {
            this.open = new Vector.<AStarNode>();
            if(_loc10_ || _loc1_)
            {
               this.closed = new Vector.<AStarNode>();
            }
         }
         var _loc1_:AStarNode = this.start;
         if(!_loc9_)
         {
            _loc1_.h = this.dist(this.goal);
            if(_loc10_ || _loc2_)
            {
               this.open.push(_loc1_);
            }
         }
         var _loc2_:Boolean = false;
         while(true)
         {
            §§push(_loc2_);
            if(_loc10_ || Boolean(_loc1_))
            {
               §§push(!§§pop());
               if(_loc9_)
               {
               }
               §§goto(addr411);
            }
            if(§§pop())
            {
               this.open.sort(this.sortOnF);
               if(_loc10_ || Boolean(this))
               {
                  if(this.open.length <= 0)
                  {
                     if(_loc10_ || Boolean(_loc1_))
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc1_ = this.open.shift();
                     if(!(_loc9_ && Boolean(this)))
                     {
                        this.closed.push(_loc1_);
                        if(_loc10_)
                        {
                        }
                        addr162:
                        _loc2_ = true;
                        addr161:
                        if(_loc10_ || _loc2_)
                        {
                           break;
                        }
                        continue;
                     }
                     §§push(_loc1_.x == this.goal.x);
                     if(!(_loc9_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc10_)
                           {
                              §§pop();
                              if(_loc10_)
                              {
                                 §§push(_loc1_.y == this.goal.y);
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                              §§goto(addr161);
                           }
                        }
                        if(!§§pop())
                        {
                           var _loc7_:int = 0;
                           if(!(_loc9_ && _loc2_))
                           {
                              for each(_loc3_ in this.neighbors(_loc1_))
                              {
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                    §§push(_loc1_.g);
                                    if(_loc10_)
                                    {
                                       §§push(COST_ORTHOGONAL);
                                       if(!(_loc9_ && Boolean(this)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(_loc10_ || Boolean(this))
                                          {
                                          }
                                          addr227:
                                          _loc4_ = §§pop();
                                          if(!_loc9_)
                                          {
                                             §§push(hasElement(this.open,_loc3_));
                                             if(!_loc9_)
                                             {
                                                §§push(§§pop());
                                                if(_loc9_)
                                                {
                                                }
                                                addr330:
                                                §§push(!§§pop());
                                                if(!(_loc9_ && _loc2_))
                                                {
                                                   addr363:
                                                   if(§§pop())
                                                   {
                                                      if(_loc10_)
                                                      {
                                                      }
                                                      addr362:
                                                      §§push(!§§pop());
                                                   }
                                                   if(!§§pop())
                                                   {
                                                      continue;
                                                   }
                                                   if(_loc10_)
                                                   {
                                                      _loc3_.parent = _loc1_;
                                                      if(_loc9_ && _loc2_)
                                                      {
                                                      }
                                                   }
                                                   addr381:
                                                   _loc3_.h = this.dist(_loc3_);
                                                   if(!_loc10_)
                                                   {
                                                      continue;
                                                   }
                                                }
                                                §§pop();
                                                if(_loc10_ || Boolean(_loc1_))
                                                {
                                                   addr350:
                                                   §§push(hasElement(this.closed,_loc3_));
                                                   if(!(_loc9_ && _loc2_))
                                                   {
                                                      §§goto(addr362);
                                                   }
                                                   §§goto(addr363);
                                                }
                                             }
                                             §§push(§§pop());
                                             if(!(_loc9_ && Boolean(_loc3_)))
                                             {
                                                _loc5_ = §§pop();
                                                if(!(_loc9_ && _loc2_))
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc9_ && _loc2_))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc10_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc10_ || Boolean(this))
                                                            {
                                                               §§pop();
                                                               if(_loc9_ && Boolean(this))
                                                               {
                                                                  continue;
                                                               }
                                                               addr291:
                                                               §§push(_loc4_);
                                                               §§push(_loc3_.g);
                                                            }
                                                            §§goto(addr363);
                                                         }
                                                         addr296:
                                                         if(§§pop())
                                                         {
                                                            if(_loc10_)
                                                            {
                                                               removeFromArray(this.open,_loc3_);
                                                               if(_loc9_ && Boolean(_loc1_))
                                                               {
                                                                  continue;
                                                               }
                                                               §§push(false);
                                                               if(_loc10_)
                                                               {
                                                               }
                                                               §§goto(addr362);
                                                            }
                                                         }
                                                         addr322:
                                                         §§push(_loc5_);
                                                         if(_loc10_ || _loc2_)
                                                         {
                                                            §§goto(addr330);
                                                         }
                                                         §§goto(addr362);
                                                      }
                                                   }
                                                   §§goto(addr363);
                                                }
                                                addr314:
                                                _loc5_ = §§pop();
                                                if(_loc10_ || _loc2_)
                                                {
                                                   §§goto(addr322);
                                                }
                                                §§goto(addr350);
                                             }
                                             §§goto(addr363);
                                          }
                                          this.open.push(_loc3_);
                                          continue;
                                       }
                                       §§push(§§pop() < §§pop());
                                       if(_loc10_)
                                       {
                                          §§goto(addr296);
                                       }
                                       §§goto(addr314);
                                    }
                                    §§push(§§pop());
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr227);
                                    }
                                    §§goto(addr291);
                                 }
                                 _loc3_.g = _loc4_;
                                 if(_loc9_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr381);
                              }
                           }
                           continue;
                        }
                        if(!(_loc10_ || _loc2_))
                        {
                           continue;
                        }
                        §§goto(addr161);
                     }
                     §§goto(addr162);
                  }
               }
               break;
            }
            if(!_loc9_)
            {
               break;
            }
            §§goto(addr412);
         }
         addr411:
         if(§§pop())
         {
            addr412:
            _loc6_ = new Vector.<IntPoint>();
            _loc6_.push(new IntPoint(_loc1_.x,_loc1_.y));
            if(!_loc9_)
            {
               loop2:
               while(true)
               {
                  §§push(_loc1_.parent);
                  if(!_loc9_)
                  {
                     §§push(§§pop());
                     if(_loc10_ || _loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc9_)
                           {
                           }
                           while(true)
                           {
                              §§push(!§§pop());
                           }
                           addr477:
                        }
                        while(§§pop())
                        {
                           §§push(_loc1_.parent);
                           if(_loc10_)
                           {
                              _loc1_ = §§pop();
                              if(!_loc9_)
                              {
                                 _loc6_.push(new IntPoint(_loc1_.x,_loc1_.y));
                              }
                              continue loop2;
                           }
                        }
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           break;
                        }
                        addr478:
                     }
                     §§pop();
                     if(_loc10_)
                     {
                        §§push(_loc1_.parent);
                     }
                     break;
                  }
                  while(true)
                  {
                     §§push(§§pop() == this.start);
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§goto(addr477);
                     }
                     §§goto(addr478);
                  }
               }
            }
            _loc6_.push(new IntPoint(_loc1_.x,_loc1_.y));
            if(_loc10_ || Boolean(_loc3_))
            {
               return _loc6_;
            }
         }
         _loc2_;
         return null;
      }
      
      private function distManhattan(param1:AStarNode, param2:AStarNode = null) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            if(param2 == null)
            {
            }
            §§goto(addr35);
         }
         param2 = this.goal;
         addr35:
         return Math.abs(param1.x - param2.x) + Math.abs(param1.y - param2.y);
      }
      
      private function distManhattanLinearTieBreak(param1:AStarNode, param2:AStarNode = null) : Number
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         if(!_loc9_)
         {
            if(param2 == null)
            {
            }
            §§goto(addr23);
         }
         param2 = this.goal;
         addr23:
         §§push(this.distManhattan(param1,param2));
         if(_loc10_ || Boolean(param2))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(param1.x - param2.x);
         if(!(_loc9_ && Boolean(param2)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(param1.y - param2.y);
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         §§push(this.start.x - param2.x);
         if(!(_loc9_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc6_:* = §§pop();
         §§push(this.start.y - param2.y);
         if(_loc10_ || Boolean(this))
         {
            §§push(§§pop());
         }
         var _loc7_:* = §§pop();
         var _loc8_:Number = Math.abs(_loc4_ * _loc7_ - _loc6_ * _loc5_);
         §§push(_loc3_);
         if(_loc10_)
         {
            §§push(_loc8_);
            if(!(_loc9_ && Boolean(this)))
            {
               §§push(§§pop() * 0.001);
            }
            §§push(§§pop() + §§pop());
         }
         return §§pop();
      }
      
      private function neighbors(param1:AStarNode) : Vector.<AStarNode>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:AStarNode = null;
         var _loc2_:int = param1.x;
         var _loc3_:int = param1.y;
         var _loc5_:Vector.<AStarNode> = new Vector.<AStarNode>();
         if(!_loc6_)
         {
            §§push(_loc2_);
            if(_loc7_ || Boolean(_loc2_))
            {
               §§push(0);
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc6_)
                     {
                        _loc4_ = this._map[_loc2_ - 1][_loc3_];
                        if(_loc4_.walkable)
                        {
                           if(_loc7_)
                           {
                              §§push(_loc4_);
                              §§push(_loc4_.g);
                              if(!_loc6_)
                              {
                                 §§push(§§pop() + COST_ORTHOGONAL);
                              }
                              §§pop().g = §§pop();
                              if(_loc7_)
                              {
                                 _loc5_.push(_loc4_);
                              }
                           }
                        }
                     }
                  }
                  §§push(_loc2_);
                  if(_loc7_ || Boolean(param1))
                  {
                  }
                  addr160:
                  §§push(0);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr206);
               }
               if(§§pop() > §§pop())
               {
                  if(_loc6_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr208);
               }
               addr204:
               addr206:
               addr207:
               if(§§pop() < §§pop() - 1)
               {
                  addr208:
                  _loc4_ = this._map[_loc2_][_loc3_ + 1];
                  if(_loc4_.walkable)
                  {
                     if(!_loc6_)
                     {
                        §§push(_loc4_);
                        §§push(_loc4_.g);
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(§§pop() + COST_ORTHOGONAL);
                        }
                        §§pop().g = §§pop();
                        if(_loc6_)
                        {
                        }
                     }
                     _loc5_.push(_loc4_);
                  }
               }
               return _loc5_;
               §§push(_loc3_);
               §§push(this.height);
            }
            §§push(this.width);
            if(_loc7_)
            {
               §§push(§§pop() - 1);
               if(!(_loc6_ && Boolean(this)))
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        _loc4_ = this._map[_loc2_ + 1][_loc3_];
                        if(_loc4_.walkable)
                        {
                           if(!_loc6_)
                           {
                              §§push(_loc4_);
                              §§push(_loc4_.g);
                              if(_loc7_ || Boolean(this))
                              {
                                 §§push(§§pop() + COST_ORTHOGONAL);
                              }
                              §§pop().g = §§pop();
                              if(_loc7_ || Boolean(_loc2_))
                              {
                              }
                           }
                           _loc5_.push(_loc4_);
                        }
                     }
                     §§goto(addr208);
                  }
                  §§push(_loc3_);
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     §§goto(addr160);
                  }
                  §§goto(addr204);
               }
               §§goto(addr207);
            }
            §§goto(addr160);
         }
         _loc4_ = this._map[_loc2_][_loc3_ - 1];
         if(_loc4_.walkable)
         {
            if(!_loc6_)
            {
               §§push(_loc4_);
               §§push(_loc4_.g);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(§§pop() + COST_ORTHOGONAL);
               }
               §§pop().g = §§pop();
               if(!_loc6_)
               {
                  _loc5_.push(_loc4_);
               }
            }
         }
         §§goto(addr204);
      }
      
      private function createMap(param1:IAStarSearchable, param2:String) : Vector.<Vector.<AStarNode>>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:AStarNode = null;
         var _loc3_:Vector.<Vector.<AStarNode>> = new Vector.<Vector.<AStarNode>>();
         var _loc4_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            while(true)
            {
               §§push(this.width);
               loop2:
               while(true)
               {
                  if(§§pop() < §§pop())
                  {
                     _loc3_[_loc4_] = new Vector.<AStarNode>(this.height);
                     if(_loc8_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(0);
                     if(_loc8_ && Boolean(_loc3_))
                     {
                        continue loop1;
                     }
                     _loc5_ = §§pop();
                     if(_loc7_)
                     {
                        while(true)
                        {
                           §§push(_loc5_);
                           if(_loc8_ && Boolean(param2))
                           {
                              continue loop1;
                           }
                           §§push(this.height);
                           if(_loc8_ && Boolean(this))
                           {
                              break;
                           }
                           if(§§pop() < §§pop())
                           {
                              _loc6_ = new AStarNode(_loc4_,_loc5_,param1.isUseable(_loc4_,_loc5_,param2));
                              if(!_loc8_)
                              {
                                 _loc3_[_loc4_][_loc5_] = _loc6_;
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    _loc5_++;
                                 }
                              }
                              continue;
                           }
                           if(_loc7_)
                           {
                              _loc4_++;
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 break loop2;
                              }
                           }
                        }
                        continue;
                     }
                  }
                  return _loc3_;
               }
               continue loop0;
            }
         }
      }
      
      private function sortOnF(param1:AStarNode, param2:AStarNode) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(param1.f);
            if(!_loc3_)
            {
               addr51:
               §§push(param2.f);
               if(_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(1);
                        if(!_loc3_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr67);
                  }
                  §§push(param1.f);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  §§goto(addr69);
               }
               addr69:
               return §§pop();
               §§push(0);
            }
            §§goto(addr51);
            §§push(param2.f);
         }
         §§push(-1);
         if(_loc4_ || Boolean(param2))
         {
            addr67:
            return §§pop();
         }
         §§goto(addr69);
      }
      
      public function get goal() : AStarNode
      {
         return this._goal;
      }
      
      public function set goal(param1:AStarNode) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._goal = param1;
         }
      }
      
      public function get start() : AStarNode
      {
         return this._start;
      }
      
      public function set start(param1:AStarNode) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._start = param1;
         }
      }
      
      public function toString() : String
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:Vector.<AStarNode> = null;
         var _loc3_:AStarNode = null;
         §§push("ASTAR MAP: ");
         if(!_loc8_)
         {
            §§push(§§pop() + this._type);
            if(_loc8_ && Boolean(_loc2_))
            {
            }
            §§goto(addr35);
         }
         addr35:
         var _loc1_:* = §§pop();
         for each(_loc2_ in this._map)
         {
            if(_loc9_ || Boolean(_loc3_))
            {
               var _loc6_:int = 0;
               if(_loc9_)
               {
                  for each(_loc3_ in _loc2_)
                  {
                     if(!(_loc9_ || Boolean(_loc2_)))
                     {
                        continue;
                     }
                     if(_loc3_.walkable)
                     {
                        if(_loc9_)
                        {
                           §§push(_loc1_);
                           if(_loc9_)
                           {
                              §§push("x");
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    _loc1_ = §§pop();
                                    if(_loc8_ && Boolean(this))
                                    {
                                       continue;
                                    }
                                 }
                              }
                              else
                              {
                                 addr133:
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    _loc1_ = §§pop();
                                    if(_loc8_ && _loc1_)
                                    {
                                       continue;
                                    }
                                 }
                              }
                              addr159:
                              _loc1_ = §§pop();
                              continue;
                           }
                        }
                        §§push(_loc1_);
                     }
                     else
                     {
                        §§push(_loc1_);
                        if(!(_loc8_ && _loc1_))
                        {
                           §§push("o");
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              §§goto(addr133);
                           }
                           addr158:
                           §§goto(addr159);
                           §§push(§§pop() + §§pop());
                        }
                     }
                     §§goto(addr158);
                     §§push(" ");
                  }
               }
               if(!_loc9_)
               {
                  continue;
               }
            }
            _loc1_ += "\n";
         }
         §§pop() + "\n";
         return _loc1_;
      }
   }
}

