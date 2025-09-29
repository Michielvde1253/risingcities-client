package net.bigpoint.as3toolbox.pathwalkmanager.path
{
   import com.baseoneonline.flash.astar.AStar;
   import com.baseoneonline.flash.astar.AStarNode;
   import com.baseoneonline.flash.geom.IntPoint;
   import com.baseoneonline.flash.tile.AStarTileMap;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   
   public class Terrain
   {
      public static const TYPE_ALL_TERRAINS:String = "allTerrains";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         TYPE_ALL_TERRAINS = "allTerrains";
      }
      
      private var _aStarMap:AStarTileMap;
      
      private var _aStar:AStar;
      
      private var _tileSize:int;
      
      public function Terrain()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public function setMatrix(param1:Array, param2:Vector.<String>) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:* = 0;
         if(_loc6_)
         {
            this._aStarMap = new AStarTileMap(param1[0].length,param1.length);
         }
         var _loc3_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc3_);
            loop1:
            while(true)
            {
               §§push(this._aStarMap);
               loop2:
               while(true)
               {
                  §§push(§§pop().getWidth());
                  loop3:
                  while(§§pop() < §§pop())
                  {
                     §§push(0);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        _loc4_ = §§pop();
                        if(_loc5_)
                        {
                           break;
                        }
                        while(true)
                        {
                           §§push(_loc4_);
                           if(_loc6_ || Boolean(param2))
                           {
                              §§push(this._aStarMap);
                              if(_loc6_)
                              {
                                 §§push(§§pop().getHeight());
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(_loc6_)
                                       {
                                          break;
                                       }
                                       break loop3;
                                    }
                                    this._aStarMap.setUseable(_loc3_,_loc4_,param2[param1[_loc4_][_loc3_]]);
                                    if(_loc5_)
                                    {
                                       break;
                                    }
                                    _loc4_++;
                                    if(_loc5_)
                                    {
                                       break;
                                    }
                                    continue;
                                 }
                                 continue loop3;
                              }
                              continue loop2;
                           }
                           continue loop1;
                        }
                        _loc3_++;
                        if(!(_loc6_ || Boolean(param1)))
                        {
                           break;
                        }
                        continue loop0;
                     }
                     continue loop1;
                  }
                  return;
               }
            }
         }
      }
      
      public function setTileUsable(param1:int, param2:int, param3:String) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            this._aStarMap.setUseable(param1,param2,param3);
         }
      }
      
      public function setTileUnusable(param1:int, param2:int, param3:String) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            this._aStarMap.setUnuseable(param1,param2,param3);
         }
      }
      
      public function set tileSize(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 <= 0)
            {
               if(_loc2_ || Boolean(param1))
               {
                  throw new Error("tileSize value needs to be larger than 0 ");
               }
            }
            else
            {
               this._tileSize = param1;
            }
         }
      }
      
      public function get tileSize() : int
      {
         return this._tileSize;
      }
      
      public function calculatePath(param1:IWalker, param2:String) : Vector.<IntPoint>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:Vector.<IntPoint> = null;
         var _loc5_:IntPoint = null;
         var _loc3_:Vector.<IntPoint> = new Vector.<IntPoint>();
         if(!_loc6_)
         {
            if(param1.waypoints.length < 2)
            {
               if(_loc7_ || Boolean(this))
               {
                  return _loc3_;
               }
            }
         }
         while(param1.waypoints.length - 1 > 0)
         {
            _loc4_ = this.calculate2PointPath(param1.waypoints[0],param1.waypoints[1],param2);
            if(!_loc4_)
            {
               if(_loc6_)
               {
               }
               do
               {
                  if(!param1.waypoints.length)
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        return _loc3_;
                     }
                     break;
                  }
                  param1.waypoints.shift();
               }
               while(_loc7_);
               
            }
            while(_loc4_.length)
            {
               _loc5_ = _loc4_.shift();
               if(_loc7_ || Boolean(param1))
               {
                  if(!_loc3_.length)
                  {
                     _loc3_.push(_loc5_);
                     continue;
                  }
                  if(!_loc7_)
                  {
                     continue;
                  }
                  §§push(_loc5_.x);
                  if(_loc7_)
                  {
                     §§push(§§pop() == _loc3_[_loc3_.length - 1].x);
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        §§push(!§§pop());
                        if(_loc7_ || Boolean(_loc3_))
                        {
                        }
                        addr148:
                        §§pop();
                        if(!_loc6_)
                        {
                           §§push(_loc5_.y);
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc7_ || Boolean(param1))
                        {
                           §§goto(addr148);
                        }
                     }
                     addr168:
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           _loc3_.push(_loc5_);
                           if(_loc6_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                     }
                  }
                  §§push(§§pop() == _loc3_[_loc3_.length - 1].y);
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(!§§pop());
                  }
                  §§goto(addr168);
               }
            }
            if(!_loc6_)
            {
               param1.waypoints.shift();
            }
         }
         if(_loc7_ || Boolean(param2))
         {
            param1.waypoints.shift();
         }
         return _loc3_;
      }
      
      public function calculate2PointPath(param1:IntPoint, param2:IntPoint, param3:String) : Vector.<IntPoint>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:AStar = new AStar(this._aStarMap,param3);
         _loc4_.start = new AStarNode(param1.x,param1.y);
         if(!(_loc7_ && Boolean(this)))
         {
            _loc4_.goal = new AStarNode(param2.x,param2.y);
         }
         var _loc5_:Vector.<IntPoint> = _loc4_.solve();
         if(!_loc5_)
         {
            if(!(_loc7_ && Boolean(param2)))
            {
               §§push(null);
               if(!(_loc7_ && Boolean(param1)))
               {
                  return §§pop();
               }
               §§goto(addr84);
            }
            else
            {
               addr249:
               _loc5_.unshift(param1);
            }
         }
         else if(_loc5_.length < 2)
         {
            if(_loc6_ || Boolean(param3))
            {
               addr84:
               return §§pop();
               §§push(null);
            }
         }
         else
         {
            §§push(_loc5_[0].x == _loc4_.goal.x);
            if(!_loc7_)
            {
               addr222:
               §§push(§§pop());
               if(_loc6_ || Boolean(param2))
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param3)))
                     {
                        §§pop();
                        if(_loc6_ || Boolean(param3))
                        {
                           §§push(_loc5_[0].y == _loc4_.goal.y);
                           if(_loc7_)
                           {
                           }
                           addr245:
                           if(!§§pop())
                           {
                              if(_loc7_)
                              {
                              }
                           }
                        }
                        §§goto(addr249);
                     }
                     addr221:
                     §§push(§§pop());
                  }
               }
               if(!§§pop())
               {
                  if(!_loc7_)
                  {
                     addr232:
                     §§pop();
                     if(_loc6_)
                     {
                        addr235:
                        §§push(_loc5_[0].y == _loc4_.start.y);
                        if(_loc6_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr245);
            }
            if(§§pop())
            {
               if(!(_loc7_ && Boolean(param2)))
               {
                  _loc5_.reverse();
                  if(_loc7_)
                  {
                  }
                  addr199:
                  _loc5_.shift();
                  if(!_loc7_)
                  {
                     addr203:
                     §§push(_loc5_[0].x == _loc4_.start.x);
                     if(_loc6_)
                     {
                        §§push(!§§pop());
                        if(_loc6_ || Boolean(param1))
                        {
                           §§goto(addr221);
                        }
                        §§goto(addr245);
                     }
                     §§goto(addr232);
                  }
                  §§goto(addr235);
               }
               §§goto(addr249);
            }
            §§push(_loc5_[0].x == _loc5_[1].x);
            if(_loc6_)
            {
               §§push(§§pop());
               if(_loc6_)
               {
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        §§pop();
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(_loc5_[0].y == _loc5_[1].y);
                           if(_loc7_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr199);
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§goto(addr199);
                     }
                  }
                  §§goto(addr203);
               }
               §§goto(addr222);
            }
            §§goto(addr245);
         }
         return _loc5_;
      }
      
      public function get map() : AStarTileMap
      {
         return this._aStarMap;
      }
      
      public function getDistanceBasedPath(param1:IntPoint, param2:int, param3:String) : Vector.<IntPoint>
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc7_:IntPoint = null;
         var _loc8_:Vector.<IntPoint> = null;
         var _loc9_:* = 0;
         var _loc4_:Vector.<IntPoint> = this._aStarMap.usableTiles[param3] as Vector.<IntPoint>;
         var _loc5_:Vector.<IntPoint> = new Vector.<IntPoint>();
         var _loc6_:* = -1;
         for each(_loc7_ in _loc4_)
         {
            if(!(_loc13_ && Boolean(param1)))
            {
               _loc5_.push(_loc7_);
               if(!_loc13_)
               {
                  addr111:
                  §§push(_loc7_.x);
                  if(_loc12_)
                  {
                     §§push(param1.x);
                     if(_loc12_)
                     {
                        §§push(§§pop() == §§pop());
                        if(!(_loc13_ && Boolean(param2)))
                        {
                           if(§§pop())
                           {
                              if(_loc12_ || Boolean(param1))
                              {
                              }
                           }
                           addr104:
                           if(!§§pop())
                           {
                              _loc5_[_loc5_.length - 1].weight = -1;
                              continue;
                           }
                           addr114:
                           if(_loc12_)
                           {
                              addr107:
                              §§push(int(_loc5_.length - 1));
                           }
                           _loc5_[_loc6_].weight = 0;
                           if(!_loc12_)
                           {
                              continue;
                           }
                        }
                        §§pop();
                        if(_loc13_)
                        {
                        }
                        §§goto(addr107);
                     }
                     addr103:
                     §§goto(addr104);
                     §§push(§§pop() == §§pop());
                  }
                  _loc6_ = §§pop();
                  if(!_loc12_)
                  {
                     continue;
                  }
                  §§goto(addr114);
               }
               §§push(_loc7_.y);
               if(_loc12_ || Boolean(this))
               {
                  §§goto(addr103);
                  §§push(param1.y);
               }
               §§goto(addr111);
            }
         }
         if(_loc12_)
         {
            this.addWeights(_loc5_,_loc5_[_loc6_],1,param2);
         }
         _loc8_ = new Vector.<IntPoint>();
         if(_loc12_)
         {
            addr242:
            §§push(-1);
            if(!_loc13_)
            {
               _loc9_ = §§pop();
               if(_loc12_)
               {
               }
               addr241:
               §§push(0);
            }
            var _loc10_:* = §§pop();
            if(_loc12_ || Boolean(param1))
            {
               var _loc11_:* = _loc5_;
               addr250:
               loop1:
               while(true)
               {
                  §§push(§§hasnext(_loc11_,_loc10_));
                  addr277:
                  while(true)
                  {
                     if(!§§pop())
                     {
                        break loop1;
                     }
                     _loc7_ = §§nextvalue(_loc10_,_loc11_);
                     if(_loc7_.weight == _loc9_)
                     {
                        if(_loc12_)
                        {
                           _loc8_.push(_loc7_);
                        }
                     }
                     continue loop1;
                  }
               }
            }
            addr280:
            return _loc8_;
            addr279:
         }
         §§push(0);
         if(!_loc13_)
         {
            _loc10_ = §§pop();
            if(_loc12_ || Boolean(param3))
            {
               _loc11_ = _loc5_;
               while(true)
               {
                  §§push(§§hasnext(_loc11_,_loc10_));
                  if(!(_loc13_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        _loc7_ = §§nextvalue(_loc10_,_loc11_);
                        §§push(_loc7_.weight);
                        if(!(_loc13_ && Boolean(param2)))
                        {
                           if(§§pop() <= _loc9_)
                           {
                              continue;
                           }
                           if(!(_loc12_ || Boolean(this)))
                           {
                              continue;
                           }
                           §§push(_loc7_.weight);
                           if(_loc12_ || Boolean(param3))
                           {
                              §§push(§§pop());
                           }
                        }
                        _loc9_ = §§pop();
                        continue;
                     }
                     if(!(_loc13_ && Boolean(this)))
                     {
                        if(!(_loc13_ && Boolean(param3)))
                        {
                           if(!_loc13_)
                           {
                              §§goto(addr241);
                           }
                           §§goto(addr280);
                        }
                     }
                     §§goto(addr250);
                  }
                  break;
               }
               §§goto(addr277);
            }
            §§goto(addr279);
         }
         §§goto(addr242);
      }
      
      private function addWeights(param1:Vector.<IntPoint>, param2:IntPoint, param3:int, param4:int) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:IntPoint = null;
         if(!_loc8_)
         {
            §§push(param3);
            if(!(_loc8_ && Boolean(param1)))
            {
               §§push(§§pop() > param4);
               if(!(_loc8_ && Boolean(param1)))
               {
                  if(!§§pop())
                  {
                     if(_loc8_ && Boolean(param3))
                     {
                     }
                  }
                  addr58:
                  if(§§pop())
                  {
                     if(_loc9_)
                     {
                     }
                  }
                  §§push(0);
               }
               §§pop();
               if(_loc9_ || Boolean(param2))
               {
                  §§goto(addr58);
                  §§push(Boolean(param1.every(this.hasWeights)));
               }
            }
            for each(_loc5_ in param1)
            {
               §§push(_loc5_.x);
               if(_loc9_ || Boolean(param3))
               {
                  §§push(param2.x);
                  if(!_loc8_)
                  {
                     §§push(§§pop() - 1);
                     if(!_loc8_)
                     {
                        §§push(§§pop() == §§pop());
                        if(!_loc8_)
                        {
                           §§push(§§pop());
                           if(_loc9_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    §§pop();
                                    addr554:
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       §§push(_loc5_.y);
                                       if(!(_loc8_ && Boolean(param3)))
                                       {
                                          §§push(param2.y);
                                          if(_loc9_ || Boolean(this))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc9_)
                                             {
                                             }
                                             addr473:
                                             §§push(§§pop());
                                             if(!(_loc8_ && Boolean(param2)))
                                             {
                                                addr481:
                                                if(§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      addr484:
                                                      §§pop();
                                                      if(!(_loc8_ && Boolean(param1)))
                                                      {
                                                         §§push(_loc5_.weight);
                                                         if(_loc9_)
                                                         {
                                                         }
                                                         addr664:
                                                         if(§§pop() > param3)
                                                         {
                                                            if(!_loc8_)
                                                            {
                                                               addr667:
                                                               _loc5_.weight = param3;
                                                               if(!_loc9_)
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            addr672:
                                                            this.addWeights(param1,_loc5_,param3 + 1,param4);
                                                         }
                                                         continue;
                                                      }
                                                      addr631:
                                                      §§push(_loc5_.weight);
                                                      if(_loc9_ || Boolean(param1))
                                                      {
                                                         addr640:
                                                         §§push(-1);
                                                         if(_loc9_)
                                                         {
                                                            addr643:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc9_)
                                                            {
                                                               addr646:
                                                               if(!§§pop())
                                                               {
                                                                  if(!_loc8_)
                                                                  {
                                                                     addr650:
                                                                     §§pop();
                                                                     if(!_loc9_)
                                                                     {
                                                                        continue;
                                                                     }
                                                                     §§push(_loc5_.weight);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr664);
                                                   }
                                                   addr513:
                                                   §§pop();
                                                   if(!(_loc8_ && Boolean(param1)))
                                                   {
                                                      addr521:
                                                      §§push(_loc5_.weight);
                                                      if(!(_loc8_ && Boolean(param2)))
                                                      {
                                                         §§push(param3);
                                                         if(!_loc8_)
                                                         {
                                                            addr533:
                                                            §§push(§§pop() > §§pop());
                                                            if(_loc8_ && Boolean(param3))
                                                            {
                                                            }
                                                            §§goto(addr646);
                                                         }
                                                      }
                                                      §§goto(addr640);
                                                   }
                                                   §§goto(addr631);
                                                }
                                             }
                                             addr593:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                   addr596:
                                                   §§pop();
                                                   if(!(_loc8_ && Boolean(param3)))
                                                   {
                                                      addr604:
                                                      §§push(_loc5_.y);
                                                      if(_loc9_ || Boolean(param1))
                                                      {
                                                         addr613:
                                                         §§push(param2.y);
                                                         if(_loc9_)
                                                         {
                                                         }
                                                         §§goto(addr643);
                                                      }
                                                      §§goto(addr640);
                                                   }
                                                   §§goto(addr667);
                                                }
                                                §§goto(addr646);
                                             }
                                             §§push(§§pop());
                                             if(_loc9_)
                                             {
                                                addr625:
                                                if(§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      addr628:
                                                      §§pop();
                                                      if(!_loc9_)
                                                      {
                                                         continue;
                                                      }
                                                      §§goto(addr631);
                                                   }
                                                   §§goto(addr650);
                                                }
                                                §§goto(addr664);
                                             }
                                             §§goto(addr646);
                                          }
                                          addr617:
                                          §§push(§§pop() + 1);
                                       }
                                    }
                                    this.addWeights(param1,_loc5_,param3 + 1,param4);
                                    if(_loc9_ || Boolean(param2))
                                    {
                                       addr569:
                                       §§push(_loc5_.x);
                                       if(!_loc8_)
                                       {
                                          addr573:
                                          §§push(param2.x);
                                          if(_loc9_ || Boolean(param3))
                                          {
                                             addr582:
                                             §§push(§§pop() == §§pop());
                                             if(_loc9_ || Boolean(this))
                                             {
                                                §§push(§§pop());
                                                if(_loc9_)
                                                {
                                                   §§goto(addr593);
                                                }
                                                §§goto(addr646);
                                             }
                                             §§goto(addr596);
                                          }
                                          §§goto(addr617);
                                       }
                                       §§goto(addr613);
                                    }
                                    §§goto(addr672);
                                 }
                                 addr183:
                                 §§pop();
                                 if(!_loc8_)
                                 {
                                    §§push(_loc5_.weight);
                                    if(!_loc8_)
                                    {
                                       §§push(param3);
                                       if(_loc9_ || Boolean(this))
                                       {
                                          §§push(§§pop() > §§pop());
                                          if(!(_loc8_ && Boolean(param1)))
                                          {
                                             addr206:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                }
                                                §§goto(addr521);
                                             }
                                             addr229:
                                             §§push(_loc5_.x);
                                             if(_loc8_ && Boolean(param2))
                                             {
                                             }
                                          }
                                          §§goto(addr513);
                                       }
                                       §§goto(addr617);
                                    }
                                    addr238:
                                    §§push(param2.x);
                                    if(_loc9_ || Boolean(param1))
                                    {
                                       §§push(1);
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc8_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc9_)
                                             {
                                                §§push(§§pop());
                                                if(_loc9_ || Boolean(param1))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc9_)
                                                      {
                                                         §§pop();
                                                         if(_loc9_ || Boolean(param2))
                                                         {
                                                            §§push(_loc5_.y);
                                                            if(!_loc8_)
                                                            {
                                                               §§push(param2.y);
                                                               if(!(_loc8_ && Boolean(param1)))
                                                               {
                                                                  §§push(§§pop() == §§pop());
                                                                  if(_loc8_)
                                                                  {
                                                                  }
                                                                  §§goto(addr646);
                                                               }
                                                               addr388:
                                                               §§push(§§pop() > §§pop());
                                                               if(!(_loc8_ && Boolean(param2)))
                                                               {
                                                                  addr396:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc9_)
                                                                     {
                                                                        _loc5_.weight = param3;
                                                                        if(!_loc8_)
                                                                        {
                                                                           this.addWeights(param1,_loc5_,param3 + 1,param4);
                                                                           if(_loc9_ || Boolean(param2))
                                                                           {
                                                                           }
                                                                           §§goto(addr672);
                                                                        }
                                                                     }
                                                                     §§goto(addr569);
                                                                  }
                                                                  §§push(_loc5_.x);
                                                                  if(_loc9_)
                                                                  {
                                                                     §§push(param2.x);
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                        addr432:
                                                                        §§push(§§pop() == §§pop());
                                                                        if(!(_loc8_ && Boolean(param2)))
                                                                        {
                                                                           addr440:
                                                                           §§push(§§pop());
                                                                           if(_loc9_)
                                                                           {
                                                                              addr443:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc8_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr473);
                                                                        }
                                                                     }
                                                                     addr504:
                                                                     §§push(§§pop() == §§pop());
                                                                     if(_loc9_)
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(_loc8_)
                                                                        {
                                                                        }
                                                                        §§goto(addr625);
                                                                     }
                                                                     §§goto(addr628);
                                                                  }
                                                                  §§goto(addr613);
                                                               }
                                                               §§pop();
                                                               if(_loc9_ || Boolean(this))
                                                               {
                                                                  §§push(_loc5_.y);
                                                                  if(_loc9_ || Boolean(param1))
                                                                  {
                                                                     §§push(param2.y);
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                     §§goto(addr582);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr664);
                                                         }
                                                         §§goto(addr604);
                                                      }
                                                      §§goto(addr596);
                                                   }
                                                   §§push(§§pop());
                                                   if(!(_loc8_ && Boolean(param1)))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!(_loc8_ && Boolean(param2)))
                                                         {
                                                            addr317:
                                                            §§pop();
                                                            if(_loc9_ || Boolean(param3))
                                                            {
                                                               §§push(_loc5_.weight);
                                                               if(!(_loc8_ && Boolean(param3)))
                                                               {
                                                                  §§push(-1);
                                                                  if(!(_loc8_ && Boolean(param2)))
                                                                  {
                                                                     §§push(§§pop() == §§pop());
                                                                     if(!(_loc8_ && Boolean(param2)))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!(_loc8_ && Boolean(param2)))
                                                                        {
                                                                           addr365:
                                                                           if(!§§pop())
                                                                           {
                                                                              if(!(_loc8_ && Boolean(param3)))
                                                                              {
                                                                                 §§pop();
                                                                                 if(_loc9_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr521);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr646);
                                                                     }
                                                                     §§goto(addr628);
                                                                  }
                                                                  §§goto(addr432);
                                                               }
                                                               §§goto(addr640);
                                                            }
                                                            §§push(_loc5_.weight);
                                                            if(_loc9_ || Boolean(param2))
                                                            {
                                                               §§push(param3);
                                                               if(!_loc8_)
                                                               {
                                                                  §§goto(addr388);
                                                               }
                                                               §§goto(addr504);
                                                            }
                                                            §§goto(addr573);
                                                         }
                                                         §§goto(addr440);
                                                      }
                                                      §§goto(addr396);
                                                   }
                                                   §§goto(addr481);
                                                }
                                                if(!§§pop())
                                                {
                                                   if(!_loc8_)
                                                   {
                                                      §§goto(addr513);
                                                   }
                                                   §§goto(addr473);
                                                }
                                             }
                                             §§goto(addr650);
                                          }
                                          addr470:
                                          §§push(§§pop() == §§pop());
                                          if(_loc9_)
                                          {
                                          }
                                          §§goto(addr473);
                                       }
                                       §§goto(addr617);
                                    }
                                    §§goto(addr533);
                                 }
                                 _loc5_.weight = param3;
                                 if(_loc9_ || Boolean(param2))
                                 {
                                    this.addWeights(param1,_loc5_,param3 + 1,param4);
                                    if(_loc9_)
                                    {
                                       §§goto(addr229);
                                    }
                                    §§goto(addr569);
                                 }
                                 §§goto(addr521);
                              }
                              §§push(§§pop());
                              if(_loc8_ && Boolean(param3))
                              {
                              }
                              §§goto(addr443);
                           }
                           if(§§pop())
                           {
                              if(!_loc8_)
                              {
                                 §§pop();
                                 if(!_loc8_)
                                 {
                                    §§push(_loc5_.weight);
                                    if(_loc9_ || Boolean(param2))
                                    {
                                       §§push(-1);
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc8_ && Boolean(param3)))
                                          {
                                             §§push(§§pop());
                                             if(!(_loc8_ && Boolean(param3)))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§goto(addr183);
                                                   }
                                                   §§goto(addr317);
                                                }
                                             }
                                             §§goto(addr365);
                                          }
                                          §§goto(addr484);
                                       }
                                       §§goto(addr432);
                                    }
                                    §§goto(addr238);
                                 }
                                 addr549:
                                 _loc5_.weight = param3;
                                 if(!_loc8_)
                                 {
                                    §§goto(addr554);
                                 }
                                 §§goto(addr667);
                              }
                              §§goto(addr596);
                           }
                           §§goto(addr206);
                        }
                        if(§§pop())
                        {
                           if(!(_loc8_ && Boolean(param1)))
                           {
                              §§goto(addr549);
                           }
                        }
                        §§goto(addr569);
                     }
                     addr619:
                     §§push(§§pop() == §§pop());
                     if(!_loc8_)
                     {
                        §§goto(addr473);
                     }
                     §§goto(addr628);
                  }
                  §§push(§§pop() - 1);
                  if(!_loc8_)
                  {
                     §§goto(addr470);
                  }
                  §§goto(addr619);
               }
               §§push(-1);
               if(_loc9_ || Boolean(this))
               {
                  §§goto(addr504);
               }
               §§goto(addr533);
            }
            return;
         }
      }
      
      private function hasWeights(param1:IntPoint, param2:int, param3:Vector.<IntPoint>) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            if(param1.weight != -1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr48);
            }
            addr48:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(!(_loc5_ && Boolean(this)))
         {
            return §§pop();
         }
         §§goto(addr48);
      }
   }
}

