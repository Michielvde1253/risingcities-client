package net.bigpoint.cityrama.model.events
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.events.vo.ServerEventTypeConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventLevel;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUpcomingEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUserLevelDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestPlayerVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EventProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EventProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || EventProxy)
      {
         NAME = "EventProxy";
      }
      
      private var _qproxy:QuestProxy;
      
      private var _cproxy:GameConfigProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _gSP:PlayerGoodsStockProxy;
      
      private var _prpproxy:PlayerResourceProxy;
      
      public function EventProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr46);
         }
         this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         addr46:
      }
      
      public function get targetAvailableTime() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this.availableEventQuests.length)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         if(this.availableEventQuests[0])
         {
            if(_loc1_ || _loc2_)
            {
               return this.availableEventQuests[0].configDto.availabilityTimeStart + this.availableEventQuests[0].configDto.totalAvailabilityTime;
            }
         }
         addr66:
         return 0;
      }
      
      public function get targetRunningTime() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.runningEventQuest);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               return 0;
            }
            §§goto(addr42);
         }
         addr42:
         this.runningEventQuest;
         return §§pop().quests[0].questDto.endTimeStamp;
      }
      
      public function get allEventQuests() : Vector.<EventQuestVo>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:IQuestPlayerVo = null;
         var _loc3_:EventQuestVo = null;
         var _loc1_:Vector.<EventQuestVo> = new Vector.<EventQuestVo>();
         for each(_loc2_ in this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT))
         {
            if(!_loc7_)
            {
               if(_loc2_.state == QuestSystemStateConst.SUBMITTED)
               {
                  continue;
               }
            }
            _loc3_ = new EventQuestVo();
            if(_loc6_ || Boolean(_loc3_))
            {
               _loc3_.configDto = _loc2_.questDto.eventConfig;
               if(!(_loc6_ || Boolean(this)))
               {
                  continue;
               }
               _loc3_.quests.push(_loc2_);
               if(_loc7_ && Boolean(_loc1_))
               {
                  continue;
               }
            }
            _loc1_.push(_loc3_);
         }
         return _loc1_;
      }
      
      public function get availableEventQuests() : Vector.<EventQuestVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:EventQuestVo = null;
         var _loc1_:Vector.<EventQuestVo> = new Vector.<EventQuestVo>();
         for each(_loc2_ in this.allEventQuests)
         {
            if(_loc6_)
            {
               if(_loc2_.currentState != QuestSystemStateConst.INACTIVE)
               {
                  continue;
               }
               if(!_loc6_)
               {
                  continue;
               }
            }
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get runningEventQuest() : EventQuestVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:EventQuestVo = null;
         var _loc3_:QuestPlayerVo = null;
         var _loc4_:int = 0;
         var _loc5_:* = this.allEventQuests;
         while(true)
         {
            for each(_loc1_ in _loc5_)
            {
               if(!_loc6_)
               {
                  break;
               }
               if(_loc1_.currentState == QuestSystemStateConst.VALID)
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     break;
                  }
               }
            }
            if(_loc6_)
            {
               if(this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT).length == 0)
               {
                  if(_loc6_)
                  {
                  }
               }
               var _loc2_:EventQuestVo = new EventQuestVo();
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  _loc4_ = 0;
                  if(_loc6_)
                  {
                     for each(_loc3_ in this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT))
                     {
                        if(_loc6_)
                        {
                           if(_loc3_.questDto.elementState == QuestSystemStateConst.VALID)
                           {
                              if(!(_loc7_ && Boolean(_loc1_)))
                              {
                                 _loc2_.quests.push(_loc3_);
                              }
                           }
                        }
                     }
                  }
                  if(!_loc7_)
                  {
                     if(_loc2_.quests.length == 0)
                     {
                        if(_loc7_ && Boolean(_loc2_))
                        {
                        }
                     }
                     return _loc2_;
                  }
               }
               return null;
            }
            return null;
         }
         return _loc1_;
      }
      
      public function get expiredEventQuest() : EventQuestVo
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:EventQuestVo = null;
         var _loc2_:EventQuestVo = null;
         var _loc3_:Boolean = false;
         var _loc4_:QuestPlayerVo = null;
         for each(_loc1_ in this.allEventQuests)
         {
            if(_loc8_)
            {
               if(_loc1_.currentState == QuestSystemStateConst.EXPIRED)
               {
                  if(!_loc7_)
                  {
                     return _loc1_;
                  }
               }
            }
         }
         _loc2_ = new EventQuestVo();
         if(_loc8_ || Boolean(this))
         {
            _loc3_ = false;
         }
         for each(_loc4_ in this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT))
         {
            if(_loc4_.state == QuestSystemStateConst.EXPIRED)
            {
               if(!(_loc7_ && Boolean(this)))
               {
                  _loc2_.quests.push(_loc4_);
                  if(!_loc7_)
                  {
                     _loc3_ = true;
                  }
               }
               break;
            }
         }
         if(_loc8_ || Boolean(_loc1_))
         {
            if(_loc3_)
            {
               if(!_loc7_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get finishedEventQuest() : EventQuestVo
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc1_:EventQuestVo = null;
         var _loc3_:QuestPlayerVo = null;
         var _loc4_:QuestChallengeDTO = null;
         var _loc5_:int = 0;
         var _loc6_:* = this.allEventQuests;
         while(true)
         {
            for each(_loc1_ in _loc6_)
            {
               if(_loc10_)
               {
                  break;
               }
               if(_loc1_.currentState == QuestSystemStateConst.DONE)
               {
                  if(_loc9_)
                  {
                     break;
                  }
               }
               if(_loc1_.hasFinishedChallenge)
               {
                  if(!_loc10_)
                  {
                     return _loc1_;
                  }
               }
            }
            if(!_loc10_)
            {
               if(this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT).length == 0)
               {
                  if(_loc10_)
                  {
                  }
               }
               var _loc2_:EventQuestVo = new EventQuestVo();
               if(_loc9_)
               {
                  _loc5_ = 0;
                  if(_loc9_)
                  {
                     for each(_loc3_ in this.questProxy.getAllQuestsByType(QuestSystemTypeConstants.EVENT))
                     {
                        for each(_loc4_ in _loc3_.challenges)
                        {
                           if(_loc4_.elementState == QuestSystemStateConst.DONE)
                           {
                              if(!_loc10_)
                              {
                                 _loc2_.quests.push(_loc3_);
                              }
                              break;
                           }
                        }
                     }
                  }
                  if(_loc9_)
                  {
                     if(_loc2_.quests.length == 0)
                     {
                        if(!_loc10_)
                        {
                           return null;
                        }
                     }
                  }
               }
               return _loc2_;
            }
            return null;
         }
         return _loc1_;
      }
      
      public function get availableEventQuestStartTime() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            if(this.availableEventQuests.length)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  return this.availableEventQuests[0].configDto.availabilityTimeStart;
               }
            }
         }
         return 0;
      }
      
      public function get runningEventQuestStartTime() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.runningEventQuest);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(this.runningEventQuest);
                  }
               }
            }
            return §§pop().quests[0].questDto.endTimeStamp - this.runningEventQuest.quests[0].config.runtimeFull;
         }
         return 0;
      }
      
      public function get runningEventQuestTimeLeft() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.runningEventQuest);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this.runningEventQuest);
                  }
               }
            }
            return §§pop().quests[0].questDto.endTimeStamp - this._timerProxy.currentTimeStamp;
         }
         return 0;
      }
      
      public function get availableEventQuestTotalDuration() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.availableEventQuests.length)
            {
               if(!_loc2_)
               {
                  return this.availableEventQuests[0].configDto.totalAvailabilityTime;
               }
            }
         }
         return 0;
      }
      
      public function get runningEventQuestTotalDuration() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.runningEventQuest);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.runningEventQuest);
                  }
               }
            }
            return §§pop().quests[0].config.runtimeFull;
         }
         return 0;
      }
      
      public function get currentRunningEventQuestGfxId() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.runningEventQuest);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               return 0;
            }
            §§goto(addr32);
         }
         addr32:
         this.runningEventQuest;
         return §§pop().quests[0].config.gfxId;
      }
      
      public function get currentRunningEventID() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.runningEventQuest);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.runningEventQuest);
                  }
               }
            }
            return §§pop().quests[0].config.id;
         }
         return 0;
      }
      
      public function get currentRunningEventStepProgress() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            addr41:
            §§push(this.runningEventQuest);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr50);
               }
               addr50:
               return §§pop();
               §§push(0);
            }
            §§push(§§pop().currentActiveStage);
            if(_loc1_)
            {
               return §§pop() / this.runningEventQuest.numberOfChallenges;
            }
            §§goto(addr50);
         }
         §§goto(addr41);
         §§push(this.runningEventQuest);
      }
      
      public function get currentListOfAvailableEventQuestGoodIds() : Vector.<Number>
      {
         var _loc16_:Boolean = true;
         var _loc17_:Boolean = false;
         var _loc2_:Vector.<QuestEventPlayerVo> = null;
         var _loc3_:Vector.<Number> = null;
         var _loc4_:QuestEventPlayerVo = null;
         var _loc5_:QuestEventPlayerVo = null;
         var _loc6_:Number = NaN;
         var _loc7_:QuestChallengeDTO = null;
         var _loc8_:ConfigGoodDTO = null;
         var _loc9_:* = NaN;
         var _loc1_:Vector.<Number> = new Vector.<Number>();
         if(!(_loc17_ && Boolean(_loc2_)))
         {
            if(!this.runningEventQuest)
            {
            }
            §§goto(addr334);
         }
         _loc2_ = new Vector.<QuestEventPlayerVo>();
         _loc3_ = new Vector.<Number>();
         var _loc10_:* = 0;
         var _loc11_:* = this.runningEventQuest.quests;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc11_,_loc10_));
            if(_loc16_)
            {
               if(§§pop())
               {
                  _loc4_ = §§nextvalue(_loc10_,_loc11_);
                  if(_loc4_.state == QuestSystemStateConst.VALID)
                  {
                     if(!_loc17_)
                     {
                        _loc2_.push(_loc4_);
                        if(!_loc16_)
                        {
                           continue;
                        }
                     }
                     _loc3_.push(_loc4_.id);
                  }
                  continue;
               }
               if(!(_loc17_ && Boolean(_loc3_)))
               {
                  if(_loc16_ || Boolean(_loc3_))
                  {
                     if(!_loc17_)
                     {
                        §§push(0);
                        if(_loc16_ || Boolean(this))
                        {
                           _loc10_ = §§pop();
                           if(_loc16_ || Boolean(_loc2_))
                           {
                              _loc11_ = _loc2_;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc11_,_loc10_));
                                 if(!(_loc17_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop())
                                    {
                                       _loc5_ = §§nextvalue(_loc10_,_loc11_);
                                       if(_loc16_ || Boolean(_loc2_))
                                       {
                                          var _loc12_:int = 0;
                                          if(!(_loc17_ && Boolean(_loc1_)))
                                          {
                                             for each(_loc7_ in _loc5_.challenges)
                                             {
                                                if(_loc7_.elementState == QuestSystemStateConst.VALID)
                                                {
                                                   if(!(_loc17_ && Boolean(_loc2_)))
                                                   {
                                                      _loc3_.push(_loc7_.config.id);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       continue;
                                    }
                                    if(!_loc17_)
                                    {
                                       if(_loc17_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr333);
                                    }
                                 }
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr224);
                     }
                     addr223:
                     addr224:
                     _loc10_ = §§pop();
                     if(_loc16_)
                     {
                        _loc11_ = _loc3_;
                        if(_loc16_ || Boolean(_loc2_))
                        {
                           while(true)
                           {
                              §§push(§§hasnext(_loc11_,_loc10_));
                              break loop0;
                           }
                           addr330:
                        }
                        while(true)
                        {
                           _loc12_ = 0;
                           if(!_loc17_)
                           {
                              for each(_loc8_ in this.configProxy.config.goods)
                              {
                                 if(!(_loc17_ && Boolean(_loc2_)))
                                 {
                                    var _loc14_:int = 0;
                                    if(!_loc17_)
                                    {
                                       var _loc15_:* = _loc8_.associatedEventIds;
                                       if(_loc17_ && Boolean(this))
                                       {
                                       }
                                       for each(_loc14_ in _loc15_)
                                       {
                                          §§push(_loc14_);
                                          if(_loc16_ || Boolean(_loc2_))
                                          {
                                             §§push(§§pop());
                                             if(_loc16_ || Boolean(this))
                                             {
                                                _loc9_ = §§pop();
                                             }
                                             addr315:
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc16_)
                                                {
                                                   _loc1_.push(_loc8_.id);
                                                }
                                             }
                                             continue;
                                          }
                                          §§goto(addr315);
                                          §§push(_loc6_);
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr330);
                        }
                        addr246:
                     }
                     addr333:
                     addr334:
                     return _loc1_;
                     §§push(0);
                  }
                  if(!(_loc17_ && Boolean(_loc3_)))
                  {
                     §§goto(addr223);
                  }
                  §§goto(addr334);
               }
               §§goto(addr333);
            }
            break;
         }
         while(§§pop())
         {
            _loc6_ = §§nextvalue(_loc10_,_loc11_);
            if(!_loc16_)
            {
               continue;
            }
            §§goto(addr246);
         }
         §§goto(addr332);
      }
      
      public function get currentRunningEventQuestLocaleId() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.runningEventQuest);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() != null)
               {
                  if(_loc2_)
                  {
                  }
               }
               return "0";
            }
            §§goto(addr37);
         }
         addr37:
         this.runningEventQuest;
         return §§pop().quests[0].config.localizationIdentifier as String;
      }
      
      public function get listOfRunningGlobalEvents() : Vector.<ConfigEventDTO>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigEventDTO = null;
         var _loc1_:Vector.<ConfigEventDTO> = new Vector.<ConfigEventDTO>();
         var _loc3_:int = 0;
         for each(_loc2_ in this.configProxy.config.runningEvents)
         {
            if(_loc5_)
            {
               if(_loc2_.availabilityTimeStart > this._timerProxy.currentTimeStamp)
               {
                  continue;
               }
               if(_loc6_ && Boolean(_loc3_))
               {
                  continue;
               }
            }
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function mayShowItem(param1:ConfigPlayfieldItemPermissionDTO) : Boolean
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc3_:ConfigEventDTO = null;
         if(!(_loc9_ && Boolean(this)))
         {
            if(param1.eventIdList.length == 0)
            {
               if(_loc8_ || Boolean(_loc2_))
               {
               }
            }
            for each(_loc2_ in param1.eventIdList)
            {
               if(!_loc9_)
               {
                  var _loc6_:int = 0;
                  if(_loc8_)
                  {
                     for each(_loc3_ in this.listOfRunningGlobalEvents)
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           if(_loc3_.id == _loc2_)
                           {
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 return true;
                              }
                           }
                        }
                     }
                  }
               }
            }
            if(_loc8_ || Boolean(param1))
            {
               if(this.goodStockProxy.getPermissionAmountByConfigId(param1.id) > 0)
               {
                  if(_loc8_)
                  {
                     §§push(true);
                     if(_loc8_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr132);
               }
            }
            addr132:
            return §§pop();
            §§push(false);
         }
         return true;
      }
      
      public function mayBuyItem(param1:ConfigPlayfieldItemPermissionDTO) : Boolean
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc3_:ConfigEventDTO = null;
         if(!(_loc9_ && Boolean(this)))
         {
            if(param1.eventIdList.length == 0)
            {
               if(_loc9_)
               {
               }
            }
            for each(_loc2_ in param1.eventIdList)
            {
               if(!(_loc9_ && Boolean(this)))
               {
                  var _loc6_:int = 0;
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     for each(_loc3_ in this.listOfRunningGlobalEvents)
                     {
                        if(_loc8_)
                        {
                           if(_loc3_.id == _loc2_)
                           {
                              if(_loc8_ || Boolean(this))
                              {
                                 return true;
                              }
                           }
                        }
                     }
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      public function eventById(param1:Number) : EventQuestVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:EventQuestVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.allEventQuests;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc6_)
               {
                  break;
               }
               if(_loc2_.configDto.id == param1)
               {
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function get upcomingEventQuests() : Vector.<ConfigUpcomingEventDTO>
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc2_:ConfigUpcomingEventDTO = null;
         var _loc3_:ConfigEventLevel = null;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc1_:Vector.<ConfigUpcomingEventDTO> = new Vector.<ConfigUpcomingEventDTO>(0);
         for each(_loc2_ in this.configProxy.config.upcomingEvents)
         {
            if(!(_loc12_ && Boolean(this)))
            {
               if(_loc2_.configEvent.eventType == ServerEventTypeConst.EVENTSQUARE)
               {
                  if(_loc13_ || Boolean(_loc2_))
                  {
                     var _loc10_:int = 0;
                     if(!(_loc12_ && Boolean(_loc1_)))
                     {
                        for each(_loc3_ in _loc2_.configEvent.levelRestricts)
                        {
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              §§push(_loc3_.minimum);
                              if(!_loc12_)
                              {
                                 §§push(§§pop());
                                 if(_loc13_ || Boolean(_loc3_))
                                 {
                                    _loc4_ = §§pop();
                                    if(!(_loc13_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                    §§push(_loc3_.maximum);
                                    if(!(_loc12_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop());
                                       if(!_loc12_)
                                       {
                                          _loc5_ = §§pop();
                                          addr200:
                                          if(!_loc12_)
                                          {
                                             §§push(_loc4_);
                                             if(_loc12_)
                                             {
                                             }
                                             addr218:
                                             _loc7_ = §§pop();
                                             if(_loc13_ || Boolean(_loc1_))
                                             {
                                                addr226:
                                             }
                                             §§push(this.playerResourceProxy);
                                             if(!(_loc12_ && Boolean(_loc1_)))
                                             {
                                                addr297:
                                                §§push(§§pop().userLevel);
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   §§push(_loc7_);
                                                   if(_loc13_)
                                                   {
                                                      §§push(§§pop() <= §§pop());
                                                      if(!(_loc12_ && Boolean(_loc3_)))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc12_ && Boolean(this))
                                                            {
                                                            }
                                                         }
                                                         addr299:
                                                         if(!§§pop())
                                                         {
                                                            continue;
                                                         }
                                                         if(_loc12_)
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      §§pop();
                                                      if(_loc12_ && Boolean(this))
                                                      {
                                                         continue;
                                                      }
                                                      addr294:
                                                      §§push(this.playerResourceProxy);
                                                   }
                                                   addr298:
                                                   §§goto(addr299);
                                                   §§push(§§pop() >= §§pop());
                                                }
                                                §§goto(addr298);
                                                §§push(_loc6_);
                                             }
                                             §§goto(addr297);
                                             §§push(§§pop().userLevel);
                                          }
                                          §§push(_loc5_);
                                          if(!_loc12_)
                                          {
                                             if(§§pop() == int.MAX_VALUE)
                                             {
                                                if(!_loc12_)
                                                {
                                                   addr208:
                                                   §§push(int.MAX_VALUE);
                                                   if(_loc13_ || Boolean(this))
                                                   {
                                                      §§goto(addr218);
                                                   }
                                                   else
                                                   {
                                                      addr238:
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr294);
                                                }
                                                §§goto(addr226);
                                             }
                                             else
                                             {
                                                §§push(ConfigUserLevelDTO(this.configProxy.config.levels[_loc5_]).level);
                                                if(!_loc12_)
                                                {
                                                   §§goto(addr238);
                                                }
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop() == 0)
                                    {
                                       if(_loc13_)
                                       {
                                          §§push(0);
                                          if(!_loc12_)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc12_ && Boolean(_loc1_)))
                                             {
                                                _loc6_ = §§pop();
                                                if(_loc13_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr200);
                                                }
                                             }
                                             else
                                             {
                                                addr192:
                                                _loc6_ = §§pop();
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   §§goto(addr200);
                                                }
                                             }
                                             §§goto(addr208);
                                          }
                                          §§goto(addr297);
                                       }
                                    }
                                    else
                                    {
                                       §§push(ConfigUserLevelDTO(this.configProxy.config.levels[_loc4_]).level);
                                       if(_loc12_ && Boolean(_loc1_))
                                       {
                                       }
                                    }
                                 }
                                 _loc7_ = §§pop();
                                 if(!_loc12_)
                                 {
                                    §§goto(addr218);
                                 }
                                 §§goto(addr294);
                              }
                              §§push(§§pop());
                              if(!(_loc12_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr192);
                              }
                              §§goto(addr238);
                           }
                           _loc1_.push(_loc2_);
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function get questProxy() : QuestProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._qproxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._qproxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._qproxy;
         return §§pop();
      }
      
      private function get goodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._gSP);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               addr48:
               §§push(this._gSP);
            }
            return §§pop();
         }
         this._gSP = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         §§goto(addr48);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._cproxy);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._cproxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._cproxy;
         return §§pop();
      }
      
      private function get playerResourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._prpproxy);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               addr48:
               §§push(this._prpproxy);
            }
            return §§pop();
         }
         this._prpproxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr48);
      }
   }
}

