package net.bigpoint.cityrama.view.field.ui.components.strategy
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   
   public class DirectionStrategy extends EventDispatcher
   {
      private var _exDirection:String = "none";
      
      private var _direction:String = "none";
      
      public function DirectionStrategy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      public function playDirectionAnimation(param1:Point) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this._exDirection);
         if(_loc4_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_ || _loc3_)
         {
            §§push(param1.x == 1);
            if(_loc4_ || _loc2_)
            {
               §§push(§§pop());
               if(!(_loc3_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc4_ || _loc2_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(param1.y == 0);
                           if(_loc3_)
                           {
                           }
                           addr196:
                           §§push(§§pop());
                           if(!(_loc3_ && _loc2_))
                           {
                              if(§§pop())
                              {
                                 addr413:
                                 if(_loc4_)
                                 {
                                    addr207:
                                    §§pop();
                                    if(_loc4_)
                                    {
                                       §§push(param1.y == 1);
                                       if(_loc4_ || Boolean(this))
                                       {
                                       }
                                    }
                                    addr409:
                                    §§push(param1.y == -1);
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr429:
                                       _loc2_ = "north_west";
                                       addr428:
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr446);
                                    }
                                 }
                                 §§goto(addr437);
                              }
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    addr231:
                                    §§push("south_east");
                                    if(!_loc3_)
                                    {
                                       _loc2_ = §§pop();
                                       if(!(_loc3_ && Boolean(_loc2_)))
                                       {
                                          addr242:
                                          §§goto(addr437);
                                       }
                                       else
                                       {
                                          addr258:
                                          §§push(param1.y == 0);
                                          if(!(_loc3_ && Boolean(param1)))
                                          {
                                             addr269:
                                             if(§§pop())
                                             {
                                                if(_loc3_)
                                                {
                                                   addr318:
                                                   §§push("south_west");
                                                   if(!_loc3_)
                                                   {
                                                      addr321:
                                                      _loc2_ = §§pop();
                                                      if(!(_loc4_ || Boolean(this)))
                                                      {
                                                         §§goto(addr409);
                                                      }
                                                      §§goto(addr437);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(param1.x == -1);
                                                if(_loc4_)
                                                {
                                                }
                                                addr401:
                                                §§pop();
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   §§goto(addr409);
                                                }
                                             }
                                             §§goto(addr428);
                                          }
                                       }
                                       §§goto(addr428);
                                    }
                                    addr377:
                                    _loc2_ = §§pop();
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr385);
                                    }
                                    else
                                    {
                                       §§goto(addr428);
                                    }
                                 }
                                 addr272:
                                 §§push("south");
                                 if(_loc4_)
                                 {
                                    _loc2_ = §§pop();
                                    if(!_loc4_)
                                    {
                                       addr374:
                                       §§push("west");
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    §§goto(addr429);
                                 }
                                 §§goto(addr377);
                              }
                              else
                              {
                                 §§push(param1.x == -1);
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                    if(_loc4_)
                                    {
                                    }
                                    addr349:
                                    if(§§pop())
                                    {
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr392:
                                       if(§§pop())
                                       {
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr401);
                                          }
                                       }
                                       §§goto(addr413);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§goto(addr374);
                                       }
                                       §§goto(addr413);
                                    }
                                    else
                                    {
                                       §§push(param1.x == 1);
                                       if(_loc4_)
                                       {
                                          §§goto(addr392);
                                       }
                                       §§goto(addr401);
                                    }
                                 }
                              }
                              §§push(§§pop());
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 addr293:
                                 if(§§pop())
                                 {
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       addr301:
                                       §§pop();
                                       if(_loc4_)
                                       {
                                          §§push(param1.y == -1);
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr401);
                                       }
                                       §§goto(addr413);
                                    }
                                    addr341:
                                    §§push(§§pop());
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    §§goto(addr392);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr318);
                                    }
                                    else
                                    {
                                       §§goto(addr374);
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1.x == 0);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§goto(addr341);
                                    }
                                 }
                                 §§goto(addr413);
                              }
                              §§goto(addr349);
                           }
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§pop();
                                 if(_loc4_)
                                 {
                                    §§goto(addr258);
                                 }
                                 addr360:
                                 §§push(param1.y == -1);
                                 if(_loc4_)
                                 {
                                    §§goto(addr349);
                                 }
                              }
                              §§goto(addr413);
                           }
                           §§goto(addr269);
                        }
                        §§goto(addr413);
                     }
                     §§pop();
                     if(_loc4_)
                     {
                        §§goto(addr360);
                     }
                     §§goto(addr429);
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push("north");
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           _loc2_ = §§pop();
                           if(_loc3_)
                           {
                              §§goto(addr242);
                           }
                        }
                        else
                        {
                           addr176:
                           _loc2_ = §§pop();
                           if(_loc3_ && Boolean(param1))
                           {
                              §§goto(addr385);
                           }
                        }
                     }
                     else
                     {
                        addr108:
                        §§push(param1.y == 1);
                        if(_loc4_)
                        {
                           addr114:
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§push("north_east");
                                 if(!_loc3_)
                                 {
                                    _loc2_ = §§pop();
                                    if(!(_loc4_ || Boolean(this)))
                                    {
                                       §§goto(addr231);
                                    }
                                    §§goto(addr429);
                                 }
                                 §§goto(addr321);
                              }
                              §§goto(addr272);
                           }
                           else
                           {
                              §§push(param1.x == 0);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(_loc2_)))
                                       {
                                          §§pop();
                                          if(_loc4_)
                                          {
                                             §§push(param1.y == 1);
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr392);
                                          }
                                          §§goto(addr429);
                                       }
                                    }
                                 }
                                 §§goto(addr293);
                              }
                              §§goto(addr196);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§push("east");
                              if(_loc4_)
                              {
                                 §§goto(addr176);
                              }
                              else
                              {
                                 §§goto(addr231);
                              }
                              addr446:
                              return;
                           }
                           §§goto(addr443);
                        }
                        else
                        {
                           §§push(param1.x == -1);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr196);
                           }
                           §§goto(addr207);
                        }
                     }
                     §§goto(addr413);
                  }
                  else
                  {
                     §§push(param1.x == 1);
                     if(_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr196);
                     }
                  }
                  §§goto(addr301);
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr349);
               }
               §§goto(addr114);
            }
            §§pop();
            if(_loc4_)
            {
               §§goto(addr108);
            }
            §§goto(addr374);
         }
         §§goto(addr413);
      }
      
      private function applyDirection(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._direction = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr43);
         }
         dispatchEvent(new Event(Event.CHANGE));
         addr43:
      }
      
      public function get direction() : String
      {
         return this._direction;
      }
   }
}

