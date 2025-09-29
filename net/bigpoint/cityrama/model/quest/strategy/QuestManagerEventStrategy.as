package net.bigpoint.cityrama.model.quest.strategy
{
   import com.greensock.TweenMax;
   import flash.utils.getTimer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.server.vo.server.AbstractQuestSystemConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.QuestCompleteCostVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestChallengeConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestTaskConfigDTO;
   import org.puremvc.as3.interfaces.IFacade;
   
   public class QuestManagerEventStrategy extends QuestManagerParentStrategy
   {
      private var _tempChallenges:Vector.<QuestChallengeDTO>;
      
      private var _lastChange:int = -1;
      
      public function QuestManagerEventStrategy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function updateTask(param1:Number, param2:String, param3:Number, param4:Number, param5:QuestCompleteCostVo) : void
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc7_:QuestEventPlayerVo = null;
         var _loc8_:QuestChallengeDTO = null;
         var _loc9_:QuestTaskDTO = null;
         var _loc6_:* = false;
         for each(_loc7_ in _questBook.quests)
         {
            §§push(_loc7_.id == param4);
            if(_loc17_)
            {
               if(!§§pop())
               {
                  if(!_loc16_)
                  {
                     §§pop();
                     if(!(_loc16_ && Boolean(param2)))
                     {
                        §§push(param4 == 0);
                        if(_loc16_)
                        {
                        }
                     }
                     addr277:
                     break;
                  }
               }
               if(§§pop())
               {
                  if(!(_loc16_ && Boolean(param3)))
                  {
                     var _loc12_:int = 0;
                     if(!(_loc16_ && Boolean(param1)))
                     {
                        for each(_loc8_ in _loc7_.challenges)
                        {
                           for each(_loc9_ in _loc8_.tasks)
                           {
                              if(_loc9_.taskConfig.id != param1)
                              {
                                 continue;
                              }
                              if(!_loc16_)
                              {
                                 if(_loc9_.currentValue != param3)
                                 {
                                    if(_loc17_)
                                    {
                                       _loc9_.currentValue = param3;
                                       if(_loc17_ || Boolean(this))
                                       {
                                          §§push(true);
                                          if(_loc17_)
                                          {
                                             _loc6_ = §§pop();
                                             if(_loc16_)
                                             {
                                             }
                                          }
                                          addr155:
                                          §§pop();
                                          if(_loc17_)
                                          {
                                             §§push(_loc9_.questCompleteCostVo == param5);
                                             if(!_loc16_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc17_ || Boolean(param3))
                                                {
                                                }
                                                addr204:
                                                _loc6_ = §§pop();
                                                if(!_loc16_)
                                                {
                                                   addr208:
                                                   if(!_loc6_)
                                                   {
                                                      continue;
                                                   }
                                                   if(!(_loc16_ && Boolean(param2)))
                                                   {
                                                      if(getTimer() - this._lastChange < 500)
                                                      {
                                                         if(_loc17_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             addr172:
                                             if(§§pop())
                                             {
                                                if(_loc16_)
                                                {
                                                }
                                             }
                                             addr180:
                                             if(_loc9_.elementState != param2)
                                             {
                                                if(_loc17_ || Boolean(this))
                                                {
                                                   addr191:
                                                   _loc9_.elementState = param2;
                                                   if(_loc17_ || Boolean(param1))
                                                   {
                                                      §§push(true);
                                                      if(_loc17_)
                                                      {
                                                         §§goto(addr204);
                                                      }
                                                      §§goto(addr208);
                                                   }
                                                   break;
                                                }
                                             }
                                             §§goto(addr208);
                                          }
                                          _loc9_.questCompleteCostVo = param5;
                                          if(!_loc16_)
                                          {
                                             §§goto(addr180);
                                          }
                                          §§goto(addr191);
                                       }
                                       addr248:
                                       this._lastChange = getTimer();
                                       §§goto(addr191);
                                    }
                                    addr241:
                                    TweenMax.delayedCall(0.5,this.sendChangeDelayed);
                                    if(_loc17_)
                                    {
                                       §§goto(addr248);
                                    }
                                    §§goto(addr191);
                                 }
                                 §§push(param5 == null);
                                 if(_loc17_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc17_ || Boolean(param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc16_)
                                          {
                                             §§goto(addr155);
                                          }
                                       }
                                       §§goto(addr172);
                                    }
                                 }
                                 §§goto(addr208);
                              }
                              TweenMax.killDelayedCallsTo(this.sendChangeDelayed);
                              if(!(_loc16_ && Boolean(param3)))
                              {
                                 §§goto(addr241);
                              }
                              §§goto(addr248);
                           }
                        }
                     }
                     if(_loc16_ && Boolean(param3))
                     {
                     }
                  }
                  §§goto(addr277);
               }
               §§push(_loc6_);
            }
            if(!§§pop())
            {
               continue;
            }
            §§goto(addr277);
         }
      }
      
      private function sendChangeDelayed() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            _facade.sendNotification(ApplicationNotificationConstants.EVENT_QUEST_STATE_CHANGED);
         }
      }
      
      override public function updateQuestState(param1:Number, param2:String, param3:Number, param4:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || Boolean(this))
         {
            super.updateQuestState(param1,param2,param3,param4);
         }
      }
      
      public function getChallengeByCid(param1:Number) : QuestChallengeDTO
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         for each(_loc2_ in _questBook.quests)
         {
            if(!(_loc9_ && Boolean(param1)))
            {
               var _loc6_:int = 0;
               if(_loc8_ || Boolean(_loc2_))
               {
                  var _loc7_:* = _loc2_.challenges;
                  loop1:
                  while(true)
                  {
                     for each(_loc3_ in _loc7_)
                     {
                        if(_loc9_ && Boolean(param1))
                        {
                           break loop1;
                        }
                        if(param1 == _loc3_.config.id)
                        {
                           if(_loc8_)
                           {
                              break loop1;
                           }
                        }
                        continue loop1;
                     }
                  }
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function updateChallenge(param1:QuestChallengeDTO) : QuestEventPlayerVo
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         for each(_loc2_ in _questBook.quests)
         {
            if(_loc9_ || Boolean(_loc3_))
            {
               var _loc6_:int = 0;
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  var _loc7_:* = _loc2_.challenges;
                  loop1:
                  while(true)
                  {
                     for each(_loc3_ in _loc7_)
                     {
                        if(_loc8_ && Boolean(this))
                        {
                           _loc3_.elementState = param1.elementState;
                           if(_loc9_)
                           {
                              §§goto(addr108);
                           }
                        }
                        if(param1.config.id == _loc3_.config.id)
                        {
                           if(_loc8_ && Boolean(param1))
                           {
                              break loop1;
                           }
                           if(_loc3_.elementState != param1.elementState)
                           {
                              if(_loc9_)
                              {
                              }
                              addr108:
                              this.facade.sendNotification(ApplicationNotificationConstants.EVENTS_CHANGED);
                              if(_loc9_ || Boolean(this))
                              {
                                 break loop1;
                              }
                           }
                        }
                        continue loop1;
                        break loop1;
                     }
                  }
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      override public function addQuest(param1:QuestDTO) : IQuestPlayerVo
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:AbstractQuestSystemConfigDTO = null;
         var _loc2_:QuestEventPlayerVo = new QuestEventPlayerVo(param1,this.gameConfigProxy,this.cvTagProxy,this.playerProxy,playfieldProxy);
         if(_loc7_)
         {
            if(this.newQuestMustBeBuild(_loc2_))
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  this._tempChallenges = _loc2_.challenges;
               }
            }
            addr102:
            _questBook.add(_loc2_);
            if(_loc7_)
            {
               addr107:
               if(getTimer() - this._lastChange < 500)
               {
                  if(_loc7_)
                  {
                  }
                  §§goto(addr145);
               }
               §§goto(addr134);
            }
            TweenMax.killDelayedCallsTo(this.sendChangeDelayed);
            if(_loc7_ || Boolean(this))
            {
               addr134:
               TweenMax.delayedCall(0.5,this.sendChangeDelayed);
               if(!_loc6_)
               {
                  addr141:
                  this._lastChange = getTimer();
               }
               §§goto(addr145);
            }
            §§goto(addr141);
         }
         for each(_loc3_ in _loc2_.config.downstreamQuestElements)
         {
            if(_loc7_)
            {
               this.buildChallenges(_loc3_);
            }
         }
         if(!_loc6_)
         {
            _loc2_.challenges = this._tempChallenges;
            if(_loc7_)
            {
               this._tempChallenges = new Vector.<QuestChallengeDTO>();
               if(_loc7_)
               {
                  _tempTasks = new Vector.<QuestTaskDTO>(0);
                  if(_loc7_)
                  {
                     §§goto(addr102);
                  }
               }
               addr145:
               return _loc2_;
            }
            §§goto(addr107);
         }
         §§goto(addr102);
      }
      
      private function newQuestMustBeBuild(param1:QuestEventPlayerVo) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:QuestChallengeDTO = null;
         if(!(_loc6_ && _loc3_))
         {
            if(param1.challenges.length != param1.config.downstreamQuestElements.length)
            {
               if(_loc5_)
               {
               }
            }
            for each(_loc2_ in param1.challenges)
            {
               if(_loc5_)
               {
                  if(_loc2_.tasks.length != _loc2_.config.downstreamQuestElements.length)
                  {
                     if(!_loc6_)
                     {
                        return true;
                     }
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      private function buildChallenges(param1:AbstractQuestSystemConfigDTO) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:QuestChallengeDTO = null;
         var _loc3_:AbstractQuestSystemConfigDTO = null;
         var _loc4_:Boolean = false;
         var _loc5_:QuestChallengeDTO = null;
         _loc2_ = new QuestChallengeDTO(null,param1 as QuestChallengeConfigDTO);
         if(_loc9_)
         {
            _tempTasks = new Vector.<QuestTaskDTO>(0);
         }
         var _loc6_:int = 0;
         var _loc7_:* = _loc2_.config.downstreamQuestElements;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(_loc8_ && Boolean(_loc2_))
            {
               break;
            }
            if(!§§pop())
            {
               if(_loc9_)
               {
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     if(_loc9_ || Boolean(this))
                     {
                        _loc2_.tasks = _tempTasks;
                        if(_loc8_ && Boolean(param1))
                        {
                        }
                        addr108:
                        _loc6_ = 0;
                     }
                     _loc4_ = false;
                     §§goto(addr108);
                  }
                  _loc7_ = this._tempChallenges;
                  while(true)
                  {
                     §§push(§§hasnext(_loc7_,_loc6_));
                     break loop0;
                  }
               }
               §§goto(addr157);
            }
            _loc3_ = §§nextvalue(_loc6_,_loc7_);
            if(_loc9_)
            {
               this.gatherDownStreamElementsRecursive(_loc3_);
            }
         }
         while(true)
         {
            if(§§pop())
            {
               _loc5_ = §§nextvalue(_loc6_,_loc7_);
               if(_loc5_.config.id != _loc2_.config.id)
               {
                  continue;
               }
               if(_loc9_)
               {
                  if(_loc5_.tasks.length != _loc2_.tasks.length)
                  {
                     if(_loc9_)
                     {
                     }
                  }
                  addr145:
                  _loc4_ = true;
               }
               _loc5_.tasks = _loc2_.tasks;
               if(_loc9_)
               {
               }
               §§goto(addr145);
            }
            addr157:
            if(_loc9_ || Boolean(_loc3_))
            {
               if(!_loc4_)
               {
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     this._tempChallenges.push(_loc2_);
                  }
               }
            }
            return;
         }
      }
      
      private function gatherDownStreamElementsRecursive(param1:AbstractQuestSystemConfigDTO) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:AbstractQuestSystemConfigDTO = null;
         if(!(_loc5_ && _loc3_))
         {
            _tempTasks.push(new QuestTaskDTO(null,param1 as QuestTaskConfigDTO));
            if(_loc5_ && Boolean(_loc2_))
            {
            }
            §§goto(addr58);
         }
         if(param1.downstreamQuestElements.length != 0)
         {
            §§goto(addr58);
         }
         addr58:
         for each(_loc2_ in param1.downstreamQuestElements)
         {
            if(_loc6_)
            {
               this.gatherDownStreamElementsRecursive(_loc2_);
            }
         }
      }
      
      override public function prepare(param1:IFacade, param2:GameConfigProxy, param3:CvTagProxy, param4:PlayerProxy, param5:PlayfieldProxy) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_)
         {
            super.prepare(param1,param2,param3,param4,param5);
         }
      }
      
      override protected function get facade() : IFacade
      {
         return super.facade;
      }
      
      override protected function get cvTagProxy() : CvTagProxy
      {
         return super.cvTagProxy;
      }
      
      override protected function get gameConfigProxy() : GameConfigProxy
      {
         return super.gameConfigProxy;
      }
      
      override protected function get playerProxy() : PlayerProxy
      {
         return super.playerProxy;
      }
   }
}

