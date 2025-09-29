package net.bigpoint.cityrama.view.citysquare.ui.vo
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUpcomingEventDTO;
   
   public class CitySquareEventSelectionVo
   {
      private var _listOfEvents:Vector.<EventQuestVo>;
      
      private var _currentTimestamp:Number;
      
      private var _listOfUpcomingEvents:Vector.<ConfigUpcomingEventDTO>;
      
      public function CitySquareEventSelectionVo(param1:Vector.<EventQuestVo>, param2:Vector.<ConfigUpcomingEventDTO>, param3:Number)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            super();
            if(!_loc5_)
            {
               this._listOfEvents = param1;
               if(_loc5_)
               {
               }
            }
            this._listOfUpcomingEvents = param2;
            if(_loc4_ || Boolean(param1))
            {
            }
            §§goto(addr49);
         }
         this._currentTimestamp = param3;
         addr49:
      }
      
      public function get allEvents() : Vector.<EventSelectionVo>
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:EventQuestVo = null;
         var _loc3_:ConfigUpcomingEventDTO = null;
         var _loc4_:EventSelectionVo = null;
         var _loc5_:EventSelectionVo = null;
         var _loc1_:Vector.<EventSelectionVo> = new Vector.<EventSelectionVo>(0);
         var _loc6_:int = 0;
         var _loc7_:* = this._listOfEvents;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     if(_loc8_)
                     {
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           _loc6_ = 0;
                           if(_loc9_ && Boolean(this))
                           {
                           }
                           addr243:
                           if(_loc8_)
                           {
                              _loc1_.sort(this.sortEvents);
                              if(!_loc9_)
                              {
                                 while(_loc1_.length < 3)
                                 {
                                    _loc5_ = new EventSelectionVo(EventSelectionVo.EMPTY_SLOT,0,0,null,0,0,0);
                                    if(_loc8_ || Boolean(_loc3_))
                                    {
                                       _loc1_.push(_loc5_);
                                    }
                                 }
                              }
                           }
                        }
                        return _loc1_;
                     }
                     _loc7_ = this._listOfUpcomingEvents;
                     while(true)
                     {
                        §§push(§§hasnext(_loc7_,_loc6_));
                        break loop0;
                     }
                  }
                  addr242:
                  §§goto(addr243);
               }
               else
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  if(_loc8_ || Boolean(this))
                  {
                     §§push(_loc2_.currentState);
                     if(_loc8_ || Boolean(this))
                     {
                        §§push(QuestSystemStateConst.INACTIVE);
                        if(!(_loc9_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc8_)
                           {
                              if(§§pop())
                              {
                                 if(_loc8_ || Boolean(_loc1_))
                                 {
                                    §§pop();
                                    if(!_loc9_)
                                    {
                                       §§push(_loc2_.configDto);
                                       if(_loc8_)
                                       {
                                          §§push(§§pop().availabilityTimeStart);
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             addr124:
                                             §§push(this._currentTimestamp);
                                             if(!_loc9_)
                                             {
                                                §§push(§§pop() <= §§pop());
                                             }
                                             if(§§pop() > §§pop())
                                             {
                                                if(_loc8_)
                                                {
                                                   _loc1_.push(this.getEventSelectionVo(_loc2_,EventSelectionVo.STATE_AVAILABLE));
                                                   if(_loc9_)
                                                   {
                                                   }
                                                   addr155:
                                                   _loc1_.push(this.getEventSelectionVo(_loc2_,EventSelectionVo.STATE_RUNNING));
                                                   continue;
                                                }
                                             }
                                          }
                                          addr116:
                                          §§push(_loc2_.configDto.totalAvailabilityTime);
                                          if(_loc8_)
                                          {
                                             addr122:
                                             §§push(§§pop() + §§pop());
                                             §§push(this._currentTimestamp);
                                          }
                                          §§goto(addr124);
                                       }
                                       addr108:
                                       §§push(§§pop().availabilityTimeStart);
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr116);
                                       }
                                       §§goto(addr122);
                                    }
                                    addr143:
                                    §§push(_loc2_.currentState);
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc9_)
                              {
                              }
                           }
                           §§goto(addr143);
                        }
                        addr147:
                        if(§§pop() != §§pop())
                        {
                           continue;
                        }
                        if(!(_loc8_ || Boolean(this)))
                        {
                           continue;
                        }
                        §§goto(addr155);
                     }
                     §§goto(addr147);
                     §§push(QuestSystemStateConst.VALID);
                  }
                  §§goto(addr108);
                  §§push(_loc2_.configDto);
               }
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc6_,_loc7_);
               §§push(§§findproperty(EventSelectionVo));
               §§push(EventSelectionVo.STATE_UPCOMING);
               §§push(-1);
               §§push(_loc3_.gfxId);
               §§push(_loc3_.locaId);
               §§push(-1);
               §§push(_loc3_.configEvent.availabilityTimeStart);
               if(_loc8_)
               {
                  §§push(§§pop() - this._currentTimestamp);
               }
               _loc4_ = new §§pop().EventSelectionVo(§§pop(),§§pop(),§§pop(),§§pop(),§§pop(),§§pop(),0);
               if(_loc8_ || Boolean(_loc3_))
               {
                  _loc1_.push(_loc4_);
               }
               continue;
            }
            §§goto(addr242);
         }
      }
      
      private function sortEvents(param1:EventSelectionVo, param2:EventSelectionVo) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(param1.state);
            if(!_loc3_)
            {
               §§push(EventSelectionVo.STATE_RUNNING);
               if(!_loc3_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(-1);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr70:
                        §§push(param1.state);
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr181);
                  }
                  else
                  {
                     §§push(param2.state);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(EventSelectionVo.STATE_RUNNING);
                        if(!_loc3_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(1);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    return §§pop();
                                 }
                              }
                              else
                              {
                                 addr105:
                                 §§push(param2.state);
                                 if(_loc4_ || Boolean(param1))
                                 {
                                 }
                                 addr186:
                                 §§push(param2.state);
                              }
                              §§goto(addr245);
                           }
                           else
                           {
                              §§goto(addr70);
                           }
                        }
                        addr188:
                        if(§§pop() == §§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(param1.remainingTime);
                              if(_loc4_)
                              {
                                 addr229:
                                 §§push(param2.remainingTime);
                                 if(!_loc3_)
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§push(1);
                                          if(_loc4_ || Boolean(this))
                                          {
                                             return §§pop();
                                          }
                                       }
                                       §§goto(addr247);
                                    }
                                    §§push(param1.remainingTime);
                                 }
                                 if(§§pop() < §§pop())
                                 {
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr237:
                                       §§push(-1);
                                       if(_loc4_ || Boolean(param2))
                                       {
                                          addr245:
                                          return §§pop();
                                       }
                                    }
                                    §§goto(addr247);
                                 }
                              }
                              §§goto(addr229);
                              §§push(param2.remainingTime);
                           }
                        }
                     }
                  }
                  §§push(EventSelectionVo.STATE_AVAILABLE);
                  if(!_loc3_)
                  {
                     addr125:
                     §§push(§§pop() == §§pop());
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        §§push(!§§pop());
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                        addr170:
                        if(!§§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              addr178:
                              §§push(-1);
                              if(!_loc3_)
                              {
                                 addr181:
                                 return §§pop();
                              }
                           }
                           §§goto(addr247);
                        }
                        else
                        {
                           §§goto(addr186);
                           §§push(param1.state);
                        }
                     }
                     addr142:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           addr145:
                           §§pop();
                           if(_loc4_)
                           {
                              §§push(param2.state);
                              if(_loc4_)
                              {
                                 §§push(EventSelectionVo.STATE_RUNNING);
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                                 §§goto(addr188);
                              }
                              §§goto(addr186);
                           }
                           §§goto(addr178);
                        }
                     }
                     §§goto(addr170);
                  }
               }
               §§push(§§pop() == §§pop());
               if(_loc3_ && Boolean(param2))
               {
               }
               §§goto(addr170);
            }
            §§push(EventSelectionVo.STATE_AVAILABLE);
            if(!_loc3_)
            {
               §§push(§§pop() == §§pop());
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc4_ || _loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(param2))
                        {
                           §§pop();
                           if(_loc4_)
                           {
                              §§goto(addr105);
                           }
                           §§goto(addr237);
                        }
                        §§goto(addr145);
                     }
                  }
               }
               §§goto(addr142);
            }
            §§goto(addr125);
         }
         addr247:
         0;
         return §§pop();
      }
      
      private function getEventSelectionVo(param1:EventQuestVo, param2:String) : EventSelectionVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = NaN;
         if(!(_loc5_ && Boolean(this)))
         {
            if(param2 == EventSelectionVo.STATE_RUNNING)
            {
               if(!(_loc5_ && Boolean(param2)))
               {
                  §§push(param1.currentActiveStage - 1);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§push(§§pop() / param1.numberOfChallenges);
                     if(_loc5_)
                     {
                     }
                  }
                  §§push(§§pop());
                  if(_loc4_)
                  {
                     _loc3_ = §§pop();
                     if(_loc5_ && Boolean(param1))
                     {
                     }
                  }
               }
               return new EventSelectionVo(param2,param1.configDto.id,param1.quests[0].config.gfxId,param1.quests[0].config.localizationIdentifier,param1.configDto.totalAvailabilityTime,param1.configDto.totalAvailabilityTime - (this._currentTimestamp - param1.configDto.availabilityTimeStart),_loc3_);
               addr83:
            }
            else
            {
               §§push(Math.abs(1 - (this._currentTimestamp - param1.configDto.availabilityTimeStart) / param1.configDto.totalAvailabilityTime));
            }
            _loc3_ = §§pop();
         }
         §§goto(addr83);
      }
   }
}

