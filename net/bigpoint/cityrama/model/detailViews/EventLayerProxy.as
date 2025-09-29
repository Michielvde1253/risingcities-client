package net.bigpoint.cityrama.model.detailViews
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.ServerBalanceParameterConstants;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.common.vo.StepMarkerVo;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeStepDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventDetailViewVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.interfaces.IQuestTaskItemDTO;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.CitySquareEventFailVo;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.CitySquareEventSelectionVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EventLayerProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EventLayerProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && EventLayerProxy))
      {
         NAME = "EventLayerProxy";
      }
      
      private var _eventProxy:EventProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _gsProxy:PlayerGoodsStockProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      public function EventLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      private static function getEventRewards(param1:Vector.<QuestRewardDTO>, param2:String = "smallskin") : ArrayCollection
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:RewardItemComponentVo = null;
         var _loc5_:QuestRewardDTO = null;
         var _loc3_:ArrayCollection = new ArrayCollection();
         for each(_loc5_ in param1)
         {
            _loc4_ = QuestGUIProxy.getRewardVoForQuestReward(_loc5_,param2);
            if(_loc4_)
            {
               if(_loc8_ || EventLayerProxy)
               {
                  _loc3_.addItem(_loc4_);
               }
            }
         }
         if(_loc8_ || Boolean(param2))
         {
            RewardLayerProxy.sortRewardList(_loc3_);
         }
         return _loc3_;
      }
      
      private static function getDrops(param1:QuestChallengeDTO) : Vector.<DropInfoVo>
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:DropInfoVo = null;
         var _loc4_:QuestRewardDTO = null;
         var _loc2_:Vector.<DropInfoVo> = new Vector.<DropInfoVo>();
         for each(_loc4_ in param1.rewards)
         {
            _loc3_ = QuestGUIProxy.getDropInfoForQuestReward(_loc4_);
            if(_loc8_ || Boolean(_loc3_))
            {
               if(!_loc3_)
               {
                  continue;
               }
               if(_loc7_ && EventLayerProxy)
               {
                  continue;
               }
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public static function getTaskUpsellingPrice(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         if(!(_loc8_ && Boolean(param3)))
         {
            if(Math.abs(param1) == 0)
            {
               if(!_loc8_)
               {
                  return 0;
               }
            }
         }
         §§push(param2);
         if(_loc7_ || Boolean(param1))
         {
            §§push(§§pop() / param3);
            if(_loc8_)
            {
            }
            addr42:
            var _loc4_:* = §§pop();
            var _loc5_:* = 1;
            if(_loc7_ || Boolean(param3))
            {
               §§push(_loc4_);
               if(_loc7_)
               {
                  §§push(0.5);
                  if(!(_loc8_ && Boolean(param3)))
                  {
                     §§push(§§pop() >= §§pop());
                     if(_loc7_ || Boolean(param2))
                     {
                        if(§§pop())
                        {
                           if(_loc8_)
                           {
                           }
                        }
                        addr91:
                        if(§§pop())
                        {
                           if(_loc7_ || EventLayerProxy)
                           {
                              §§push(0.9);
                              if(!(_loc8_ && Boolean(param3)))
                              {
                                 §§push(§§pop());
                                 if(_loc8_ && Boolean(param2))
                                 {
                                 }
                                 addr162:
                                 var _loc6_:* = §§pop();
                                 if(!(_loc8_ && Boolean(param2)))
                                 {
                                    §§push(Math.abs(_loc6_));
                                    if(!(_loc8_ && Boolean(param1)))
                                    {
                                       _loc6_ = §§pop();
                                       §§push(_loc6_);
                                       if(_loc7_)
                                       {
                                          if(§§pop() < 1)
                                          {
                                             if(!(_loc8_ && Boolean(param3)))
                                             {
                                                §§push(1);
                                                if(!_loc8_)
                                                {
                                                   _loc6_ = §§pop();
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr207);
                                 }
                                 addr207:
                                 return §§pop();
                                 §§push(_loc6_);
                              }
                              _loc5_ = §§pop();
                              if(_loc8_ && EventLayerProxy)
                              {
                                 addr138:
                                 §§push(0.75);
                                 if(_loc8_ && Boolean(param3))
                                 {
                                 }
                                 addr149:
                                 _loc5_ = §§pop();
                              }
                              addr150:
                              §§goto(addr162);
                              §§push(Math.ceil(_loc5_ * param1 * ((param3 - param2) / param3)));
                           }
                        }
                        else
                        {
                           §§push(_loc4_);
                           if(_loc7_)
                           {
                           }
                        }
                        §§push(§§pop());
                        if(!_loc8_)
                        {
                           §§goto(addr149);
                        }
                        §§goto(addr162);
                     }
                     §§pop();
                     if(_loc7_ || Boolean(param3))
                     {
                        §§push(_loc4_);
                        if(!_loc8_)
                        {
                           §§push(0.75);
                           if(_loc7_)
                           {
                              §§goto(addr91);
                              §§push(§§pop() < §§pop());
                           }
                        }
                        §§goto(addr162);
                     }
                     §§goto(addr150);
                  }
                  addr135:
                  if(§§pop() >= §§pop())
                  {
                     if(!_loc8_)
                     {
                        §§goto(addr138);
                     }
                  }
                  §§goto(addr150);
               }
               §§goto(addr135);
               §§push(0.75);
            }
            §§goto(addr150);
         }
         §§goto(addr42);
         §§push(§§pop());
      }
      
      private static function getUpsellingTotalPrice(param1:EventQuestVo) : Number
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc3_:QuestEventPlayerVo = null;
         var _loc4_:QuestChallengeDTO = null;
         var _loc5_:QuestTaskDTO = null;
         if(!(_loc12_ && Boolean(_loc3_)))
         {
            if(!isUpsellingAvailable(param1))
            {
               if(!(_loc12_ && Boolean(param1)))
               {
                  §§push(-1);
                  if(_loc13_ || EventLayerProxy)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr51);
            }
         }
         addr51:
         var _loc2_:* = §§pop();
         for each(_loc3_ in param1.quests)
         {
            if(!_loc12_)
            {
               var _loc8_:int = 0;
               if(!_loc12_)
               {
                  for each(_loc4_ in _loc3_.challenges)
                  {
                     §§push(_loc4_.elementState == QuestSystemStateConst.SUBMITTED);
                     if(_loc13_ || Boolean(_loc2_))
                     {
                        §§push(!§§pop());
                        if(!(_loc12_ && EventLayerProxy))
                        {
                           if(§§pop())
                           {
                              if(_loc13_)
                              {
                              }
                           }
                           addr130:
                           if(§§pop())
                           {
                              if(_loc13_)
                              {
                                 addr133:
                                 var _loc10_:int = 0;
                                 if(!(_loc12_ && Boolean(_loc2_)))
                                 {
                                    for each(_loc5_ in _loc4_.tasks)
                                    {
                                       §§push(_loc5_.elementState == QuestSystemStateConst.VALID);
                                       if(_loc13_)
                                       {
                                          §§push(!§§pop());
                                          if(!_loc12_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc12_)
                                                {
                                                }
                                             }
                                             addr188:
                                             if(!§§pop())
                                             {
                                                continue;
                                             }
                                             if(!_loc13_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc2_);
                                             if(!_loc12_)
                                             {
                                                §§push(§§pop() + getTaskUpsellingPrice(_loc5_.taskConfig.instantFinishStartPrice,_loc5_.currentValue,_loc5_.taskConfig.questTaskTarget.target));
                                                if(_loc12_ && Boolean(_loc3_))
                                                {
                                                }
                                                addr214:
                                                _loc2_ = §§pop();
                                                continue;
                                             }
                                             §§goto(addr214);
                                             §§push(§§pop());
                                          }
                                          §§pop();
                                          if(!(_loc13_ || Boolean(param1)))
                                          {
                                             continue;
                                          }
                                          §§push(_loc5_.elementState == QuestSystemStateConst.DONE);
                                          if(_loc12_ && Boolean(param1))
                                          {
                                          }
                                       }
                                       §§goto(addr188);
                                       §§push(!§§pop());
                                    }
                                 }
                              }
                           }
                           continue;
                        }
                     }
                     §§pop();
                     if(_loc13_ || Boolean(param1))
                     {
                        §§push(_loc4_.elementState == QuestSystemStateConst.DONE);
                        if(!_loc12_)
                        {
                           §§push(!§§pop());
                        }
                        §§goto(addr130);
                     }
                     §§goto(addr133);
                  }
               }
            }
         }
         if(!(_loc12_ && Boolean(_loc3_)))
         {
            §§push(_loc2_);
            if(_loc13_)
            {
               if(§§pop() == 0)
               {
                  if(_loc13_)
                  {
                  }
               }
               §§push(_loc2_);
            }
            return §§pop();
         }
         0;
         return -1;
      }
      
      private static function isUpsellingAvailable(param1:EventQuestVo) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:QuestChallengeDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.quests[0].challenges;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_)
               {
                  §§push(_loc2_.config.requiredForUpsell);
                  if(_loc5_)
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        §§push(§§pop());
                        if(_loc5_ || EventLayerProxy)
                        {
                           if(§§pop())
                           {
                              if(_loc5_ || EventLayerProxy)
                              {
                                 §§pop();
                                 if(_loc6_)
                                 {
                                    continue;
                                 }
                                 §§push(_loc2_.elementState == QuestSystemStateConst.EXPIRED);
                                 if(!_loc6_)
                                 {
                                    §§push(§§pop());
                                 }
                              }
                              break;
                           }
                           addr106:
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 addr114:
                                 §§push(true);
                                 break;
                              }
                           }
                           continue;
                        }
                        if(!§§pop())
                        {
                           if(_loc6_ && EventLayerProxy)
                           {
                           }
                        }
                        §§goto(addr106);
                     }
                  }
                  §§pop();
                  if(_loc5_ || Boolean(param1))
                  {
                  }
                  §§goto(addr114);
               }
               §§push(_loc2_.elementState == QuestSystemStateConst.DONE);
               if(!_loc6_)
               {
                  §§goto(addr106);
               }
               break;
            }
            return false;
         }
         return §§pop();
      }
      
      public static function getUpsellingMainReward(param1:EventQuestVo) : QuestRewardDTO
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:QuestChallengeDTO = null;
         var _loc3_:Vector.<QuestRewardDTO> = null;
         var _loc4_:QuestRewardDTO = null;
         for each(_loc2_ in param1.quests[0].challenges)
         {
            _loc3_ = _loc2_.rewards;
            if(!_loc10_)
            {
               var _loc7_:int = 0;
               if(!_loc10_)
               {
                  for each(_loc4_ in _loc3_)
                  {
                     if(_loc4_.isMainReward)
                     {
                        if(_loc9_ || EventLayerProxy)
                        {
                           return _loc4_;
                        }
                     }
                  }
               }
            }
         }
         return null;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
            if(_loc1_)
            {
            }
            §§goto(addr69);
         }
         this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         if(!(_loc2_ && _loc2_))
         {
            this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            if(_loc1_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
      }
      
      public function getCitySquareDetailViewVoById(param1:Number) : CitySquareDetailViewVo
      {
         return this.buildCitySquareDetailViewVo(new <EventQuestVo>[this._eventProxy.eventById(param1)]);
      }
      
      public function getCitySquareDetailViewVo(param1:Boolean = false, param2:Boolean = false, param3:Boolean = false) : CitySquareDetailViewVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:EventQuestVo = null;
         var _loc4_:Vector.<EventQuestVo> = new Vector.<EventQuestVo>();
         if(_loc8_)
         {
            §§push(param1);
            if(!(_loc9_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc8_)
                  {
                     _loc4_.push(this._eventProxy.runningEventQuest);
                     if(_loc8_)
                     {
                     }
                  }
                  else
                  {
                     addr54:
                     _loc4_.push(this._eventProxy.finishedEventQuest);
                     if(!_loc8_)
                     {
                        addr66:
                        _loc4_.push(this._eventProxy.expiredEventQuest);
                     }
                  }
                  addr71:
               }
               else
               {
                  §§push(param2);
                  if(!(_loc9_ && param3))
                  {
                     if(§§pop())
                     {
                        if(!_loc9_)
                        {
                           §§goto(addr54);
                        }
                        §§goto(addr71);
                     }
                     else
                     {
                        §§push(param3);
                     }
                  }
               }
               var _loc6_:int = 0;
               var _loc7_:* = _loc4_;
               §§goto(addr77);
            }
            if(§§pop())
            {
               if(_loc8_)
               {
                  §§goto(addr66);
               }
               §§goto(addr71);
            }
            else
            {
               _loc4_ = this._eventProxy.availableEventQuests;
            }
            §§goto(addr77);
         }
         addr77:
         while(true)
         {
            for each(_loc5_ in _loc7_)
            {
               if(_loc5_ == null)
               {
                  if(_loc8_)
                  {
                     §§push(null);
                     if(_loc8_ || param1)
                     {
                        return §§pop();
                     }
                     break;
                  }
                  continue;
               }
               §§push(param1);
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(_loc8_ || param1)
                  {
                  }
                  addr160:
                  if(§§pop())
                  {
                     if(_loc8_ || param2)
                     {
                        §§push(null);
                        break;
                     }
                  }
                  continue;
               }
               if(§§pop())
               {
                  if(_loc8_ || Boolean(this))
                  {
                     §§pop();
                     if(!(_loc8_ || Boolean(this)))
                     {
                        continue;
                     }
                     §§push(_loc5_.currentState == QuestSystemStateConst.VALID);
                     if(_loc8_)
                     {
                        §§push(!§§pop());
                     }
                  }
               }
               §§goto(addr160);
            }
            return this.buildCitySquareDetailViewVo(_loc4_);
         }
         return §§pop();
      }
      
      private function buildCitySquareDetailViewVo(param1:Vector.<EventQuestVo>) : CitySquareDetailViewVo
      {
         var _loc32_:Boolean = true;
         var _loc33_:Boolean = false;
         var _loc2_:CitySquareDetailViewVo = null;
         var _loc6_:EventQuestVo = null;
         var _loc7_:ArrayCollection = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:EventChallengeStepDetailViewVo = null;
         var _loc11_:QuestEventPlayerVo = null;
         var _loc12_:EventDetailViewVo = null;
         var _loc13_:* = 0;
         var _loc14_:QuestChallengeDTO = null;
         var _loc15_:String = null;
         var _loc16_:QuestTaskDTO = null;
         var _loc17_:* = NaN;
         var _loc18_:IQuestTaskItemDTO = null;
         var _loc19_:* = NaN;
         var _loc20_:GoodObjectVo = null;
         var _loc21_:* = 0;
         var _loc3_:Vector.<EventDetailViewVo> = new Vector.<EventDetailViewVo>();
         var _loc4_:Vector.<EventChallengeDetailViewVo> = new Vector.<EventChallengeDetailViewVo>();
         var _loc5_:Vector.<EventChallengeStepDetailViewVo> = new Vector.<EventChallengeStepDetailViewVo>();
         for each(_loc6_ in param1)
         {
            if(_loc6_ == null)
            {
               if(!_loc33_)
               {
                  return null;
               }
            }
            _loc7_ = getEventRewards(_loc6_.quests[0].challenges[_loc6_.quests[0].challenges.length - 1].rewards);
            if(_loc32_ || Boolean(param1))
            {
               §§push(0);
               if(_loc32_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(!_loc33_)
                  {
                     _loc8_ = §§pop();
                     if(!(_loc33_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(!_loc33_)
                        {
                           §§push(§§pop());
                           if(!(_loc33_ && Boolean(_loc3_)))
                           {
                              _loc9_ = §§pop();
                              if(_loc32_)
                              {
                                 §§push(_loc6_.configDto);
                                 if(!_loc33_)
                                 {
                                    if(§§pop() != null)
                                    {
                                       if(_loc32_)
                                       {
                                       }
                                       addr605:
                                       _loc12_ = new EventDetailViewVo(_loc11_.config.id,_loc11_.config.localizationIdentifier,_loc11_.config.gfxId,_loc8_,_loc9_,_loc4_,_loc7_);
                                       if(!(_loc33_ && Boolean(param1)))
                                       {
                                          _loc3_.push(_loc12_);
                                       }
                                       continue;
                                    }
                                 }
                                 addr191:
                                 §§push(§§pop().totalAvailabilityTime);
                                 if(!_loc33_)
                                 {
                                    addr194:
                                    §§push(_loc6_.configDto.availabilityTimeStart);
                                    if(_loc32_ || Boolean(_loc2_))
                                    {
                                       addr235:
                                       §§push(this._timerProxy);
                                       if(!_loc33_)
                                       {
                                          §§push(§§pop().eventTimer);
                                          if(!(_loc33_ && Boolean(param1)))
                                          {
                                             §§push(§§pop() * 1000);
                                             if(!(_loc33_ && Boolean(param1)))
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(_loc33_ && Boolean(param1))
                                                {
                                                }
                                                addr237:
                                                §§push(§§pop() - §§pop());
                                                if(_loc32_ || Boolean(_loc2_))
                                                {
                                                }
                                             }
                                          }
                                          addr236:
                                          §§goto(addr237);
                                          §§push(§§pop() - §§pop());
                                       }
                                       §§goto(addr236);
                                       §§push(§§pop().currentTimeStamp);
                                    }
                                    §§goto(addr235);
                                    §§push(this._timerProxy);
                                 }
                                 §§push(§§pop());
                              }
                              §§push(_loc6_.configDto);
                              if(!_loc33_)
                              {
                                 §§push(§§pop().totalAvailabilityTime);
                                 if(_loc32_ || Boolean(param1))
                                 {
                                    §§push(§§pop());
                                    if(_loc32_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr194);
                                 }
                              }
                              §§goto(addr191);
                           }
                           _loc9_ = §§pop();
                           if(_loc32_ || Boolean(this))
                           {
                           }
                           §§goto(addr605);
                        }
                     }
                  }
                  _loc8_ = §§pop();
                  if(_loc32_ || Boolean(_loc3_))
                  {
                     §§goto(addr191);
                     §§push(_loc6_.configDto);
                  }
                  §§goto(addr605);
               }
               addr255:
               var _loc24_:* = §§pop();
               if(_loc32_ || Boolean(_loc3_))
               {
                  for each(_loc11_ in _loc6_.quests)
                  {
                     if(!_loc33_)
                     {
                        §§push(0);
                        if(!_loc33_)
                        {
                           _loc13_ = §§pop();
                           if(!(_loc32_ || Boolean(this)))
                           {
                              continue;
                           }
                        }
                        addr288:
                        var _loc26_:* = §§pop();
                        if(_loc32_)
                        {
                           var _loc27_:* = _loc11_.challenges;
                           for(; §§hasnext(_loc27_,_loc26_); _loc5_ = new Vector.<EventChallengeStepDetailViewVo>())
                           {
                              _loc14_ = §§nextvalue(_loc26_,_loc27_);
                              if(!(_loc33_ && Boolean(param1)))
                              {
                                 _loc13_++;
                                 if(_loc32_)
                                 {
                                    _loc15_ = "";
                                    if(_loc32_)
                                    {
                                    }
                                 }
                                 var _loc28_:int = 0;
                                 if(_loc32_ || Boolean(_loc3_))
                                 {
                                    for each(_loc16_ in _loc14_.tasks)
                                    {
                                       if(!(_loc33_ && Boolean(_loc3_)))
                                       {
                                          §§push(0);
                                          if(_loc32_ || Boolean(this))
                                          {
                                             var _loc30_:* = §§pop();
                                             if(_loc32_)
                                             {
                                                for each(_loc18_ in _loc16_.taskConfig.questTaskTarget.questTaskItem)
                                                {
                                                   _loc20_ = this.goodStockProxy.getGoodByConfigId(_loc18_.questTaskItemID);
                                                   §§push(_loc20_.playerStock);
                                                   if(!_loc33_)
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                   _loc21_ = §§pop();
                                                }
                                             }
                                             addr448:
                                             if(!_loc33_)
                                             {
                                                §§push(_loc16_.taskConfig);
                                                if(!_loc33_)
                                                {
                                                   if(§§pop().questElementSubType == QuestSystemTypeConstants.SUB_TYPE_DEPOSIT_GOOD)
                                                   {
                                                      if(_loc32_)
                                                      {
                                                         §§push("SPEND_GOODS");
                                                         if(_loc33_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push("");
                                                   }
                                                   _loc15_ = §§pop();
                                                   if(_loc32_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                   addr449:
                                                   _loc10_ = new EventChallengeStepDetailViewVo(_loc20_.config.id,_loc20_.gfxId,_loc20_.localeId,_loc21_,_loc19_,_loc16_.taskConfig.questTaskTarget.target,_loc20_.config.isEventGood,this._eventProxy.currentRunningEventQuestLocaleId,this._eventProxy.currentRunningEventQuestGfxId);
                                                   _loc10_.questElementId = _loc16_.configQuestTaskID;
                                                   if(!(_loc33_ && Boolean(this)))
                                                   {
                                                      _loc10_.questType = _loc11_.questDto.config.questElementSubType;
                                                      if(!(_loc33_ && Boolean(_loc2_)))
                                                      {
                                                         _loc10_.questId = _loc11_.questDto.id;
                                                         if(_loc33_)
                                                         {
                                                            continue;
                                                         }
                                                         _loc10_.instantFinishPrice = getTaskUpsellingPrice(_loc16_.taskConfig.instantFinishStartPrice,_loc10_.eventStock,_loc10_.eventStockTarget);
                                                         if(!_loc32_)
                                                         {
                                                            continue;
                                                         }
                                                         _loc10_.upsellingAffordable = this._resourceProxy.realCurrency >= _loc10_.instantFinishPrice;
                                                         if(!_loc32_)
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      _loc5_.push(_loc10_);
                                                   }
                                                   continue;
                                                }
                                                addr445:
                                                §§push(§§pop().questTaskTarget.target);
                                             }
                                             §§push(_loc16_.currentValue);
                                             if(!(_loc33_ && Boolean(_loc2_)))
                                             {
                                                _loc19_ = §§pop();
                                                if(_loc32_)
                                                {
                                                }
                                                addr443:
                                                §§goto(addr445);
                                                §§push(_loc16_.taskConfig);
                                             }
                                             _loc19_ = §§pop();
                                             §§goto(addr449);
                                          }
                                          §§goto(addr448);
                                          §§push(§§pop());
                                       }
                                       if(_loc16_.elementState == QuestSystemStateConst.DONE)
                                       {
                                          if(_loc32_ || Boolean(this))
                                          {
                                             §§goto(addr443);
                                          }
                                       }
                                       §§goto(addr449);
                                    }
                                 }
                                 if(_loc33_)
                                 {
                                 }
                                 addr556:
                                 _loc4_.push(new EventChallengeDetailViewVo(_loc14_.config.id,_loc11_.config.gfxId,_loc11_.config.localizationIdentifier,_loc14_.config.localizationIdentifier,_loc11_.config.runtimeFull,_loc17_,_loc5_,getEventRewards(_loc14_.rewards),_loc14_.elementState,_loc15_,_loc11_.challenges.length,_loc13_,getDrops(_loc14_)));
                                 continue;
                              }
                              §§push(_loc11_.questDto.endTimeStamp - this._timerProxy.currentTimeStamp);
                              if(_loc32_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop());
                              }
                              _loc17_ = §§pop();
                              if(_loc33_)
                              {
                                 continue;
                              }
                              §§goto(addr556);
                           }
                        }
                        continue;
                     }
                     §§goto(addr288);
                     §§push(0);
                  }
               }
               §§goto(addr605);
            }
            §§goto(addr255);
            §§push(0);
         }
         return new CitySquareDetailViewVo(_loc3_,this._timerProxy.eventTimer);
      }
      
      public function getUpsellingCitySquareDetailViewVo() : CitySquareDetailViewVo
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:Vector.<EventDetailViewVo> = new Vector.<EventDetailViewVo>();
         var _loc2_:EventQuestVo = this._eventProxy.expiredEventQuest;
         var _loc3_:QuestEventPlayerVo = _loc2_.quests[0];
         var _loc4_:QuestRewardDTO = EventLayerProxy.getUpsellingMainReward(this._eventProxy.expiredEventQuest);
         var _loc5_:EventDetailViewVo = new EventDetailViewVo(_loc3_.config.id,_loc3_.config.localizationIdentifier,_loc3_.config.gfxId,0,0,null,getEventRewards(new <QuestRewardDTO>[_loc4_]));
         if(_loc8_)
         {
            _loc1_.push(_loc5_);
         }
         return new CitySquareDetailViewVo(_loc1_,this._timerProxy.eventTimer);
      }
      
      public function getCitySquareEventFailVo() : CitySquareEventFailVo
      {
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = true;
         var _loc7_:QuestChallengeDTO = null;
         var _loc8_:Vector.<QuestRewardDTO> = null;
         var _loc9_:QuestRewardDTO = null;
         var _loc10_:QuestTaskDTO = null;
         var _loc11_:ArrayCollection = null;
         var _loc12_:TimerBarComponentVo = null;
         var _loc1_:CitySquareEventFailVo = new CitySquareEventFailVo();
         var _loc2_:EventQuestVo = this._eventProxy.expiredEventQuest;
         if(_loc18_ || _loc3_)
         {
            if(_loc2_ == null)
            {
               if(_loc17_ && _loc3_)
               {
               }
            }
            var _loc3_:StepMarkerVo = new StepMarkerVo();
            var _loc4_:* = 0;
            var _loc5_:* = 0;
            var _loc6_:int = 0;
            for each(_loc7_ in _loc2_.quests[0].challenges)
            {
               if(!(_loc18_ || Boolean(_loc1_)))
               {
                  continue;
               }
               §§push(_loc6_);
               if(!(_loc17_ && Boolean(this)))
               {
                  if(§§pop() == _loc2_.quests[0].challenges.length - 1)
                  {
                     if(_loc18_)
                     {
                        _loc3_.stepInactiveStyles.push("challengeInactiveLastFail");
                        if(_loc18_)
                        {
                           _loc3_.stepActiveStyles.push("lastActive");
                           if(!(_loc18_ || Boolean(_loc3_)))
                           {
                              addr144:
                              _loc3_.stepActiveStyles.push("active");
                              if(_loc17_)
                              {
                                 continue;
                              }
                           }
                        }
                        addr332:
                        _loc6_++;
                        continue;
                     }
                     addr321:
                     _loc3_.progressSteps.push(_loc5_);
                     if(!(_loc18_ || Boolean(_loc3_)))
                     {
                        continue;
                     }
                     §§goto(addr332);
                  }
                  else
                  {
                     _loc3_.stepInactiveStyles.push("challengeInactiveFail");
                     if(_loc18_ || Boolean(_loc3_))
                     {
                        §§goto(addr144);
                     }
                  }
                  _loc3_.hasLastInterval = false;
                  if(!_loc17_)
                  {
                     §§push(0);
                  }
                  §§goto(addr332);
               }
               var _loc15_:* = §§pop();
               if(_loc18_ || Boolean(_loc1_))
               {
                  for each(_loc10_ in _loc7_.tasks)
                  {
                     if(!_loc17_)
                     {
                        §§push(_loc5_);
                        if(_loc18_)
                        {
                           addr273:
                           §§push(_loc10_.taskConfig);
                           if(!(_loc17_ && Boolean(this)))
                           {
                              §§push(§§pop().questTaskTarget);
                              if(_loc18_ || Boolean(_loc1_))
                              {
                                 §§push(§§pop().target);
                                 if(!(_loc17_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc17_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc17_)
                                       {
                                       }
                                       addr278:
                                       §§push(§§pop());
                                       if(!(_loc18_ || Boolean(_loc3_)))
                                       {
                                          addr314:
                                          _loc4_ = §§pop();
                                          continue;
                                       }
                                    }
                                    _loc4_ = §§pop();
                                    if(_loc17_ && Boolean(_loc3_))
                                    {
                                    }
                                    continue;
                                 }
                                 addr275:
                                 §§push(§§pop() + §§pop());
                                 if(!_loc17_)
                                 {
                                    §§goto(addr278);
                                 }
                                 else
                                 {
                                    addr303:
                                    §§push(§§pop() + _loc10_.currentValue);
                                    if(!(_loc17_ && Boolean(_loc2_)))
                                    {
                                       addr313:
                                       §§push(§§pop());
                                    }
                                 }
                                 §§goto(addr314);
                              }
                              addr274:
                              §§goto(addr275);
                              §§push(§§pop().target);
                           }
                           §§goto(addr274);
                           §§push(§§pop().questTaskTarget);
                        }
                        _loc5_ = §§pop();
                        if(_loc17_ && Boolean(this))
                        {
                           continue;
                        }
                        §§push(_loc7_.elementState == QuestSystemStateConst.DONE);
                        if(_loc18_ || Boolean(_loc3_))
                        {
                           if(!§§pop())
                           {
                              if(_loc18_)
                              {
                                 §§pop();
                                 if(_loc17_)
                                 {
                                 }
                                 addr263:
                                 §§push(_loc4_);
                                 if(_loc18_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr273);
                                    §§push(_loc10_.taskConfig);
                                 }
                                 §§goto(addr314);
                              }
                           }
                        }
                        addr255:
                        if(§§pop())
                        {
                           if(!(_loc18_ || Boolean(_loc1_)))
                           {
                              continue;
                           }
                           §§goto(addr263);
                        }
                        else
                        {
                           §§push(_loc4_);
                           if(_loc18_ || Boolean(_loc3_))
                           {
                              §§goto(addr303);
                           }
                        }
                        §§goto(addr313);
                     }
                     §§goto(addr255);
                     §§push(_loc7_.elementState == QuestSystemStateConst.SUBMITTED);
                  }
               }
               if(!_loc18_)
               {
                  continue;
               }
               §§goto(addr321);
            }
            if(!_loc17_)
            {
               _loc3_.currentProgress = _loc4_;
               if(_loc18_)
               {
                  _loc1_.eventProgress = _loc3_;
               }
            }
            _loc8_ = new Vector.<QuestRewardDTO>();
            _loc9_ = getUpsellingMainReward(_loc2_);
            if(_loc9_ != null)
            {
               if(_loc18_)
               {
                  _loc8_.push(_loc9_);
                  if(_loc18_ || Boolean(_loc3_))
                  {
                     _loc11_ = getEventRewards(_loc8_,RewardItemComponentVo.SIZE_BIG);
                     if(!_loc17_)
                     {
                        _loc1_.rewardData = _loc11_[0];
                     }
                     _loc12_ = new TimerBarComponentVo();
                     _loc12_.startTime = _loc2_.quests[0].questDto.endTimeStamp;
                     if(!(_loc17_ && Boolean(_loc3_)))
                     {
                        _loc12_.cycleLength = this._configProxy.config.balanceParameters[ServerBalanceParameterConstants.UPSELLING_OVERTIME].value;
                        if(!_loc17_)
                        {
                           §§push(_loc12_);
                           §§push(_loc12_.startTime);
                           if(!_loc17_)
                           {
                              §§push(§§pop() + _loc12_.cycleLength);
                           }
                           §§pop().targetTime = §§pop();
                           if(!_loc17_)
                           {
                              _loc12_.currentTime = this._timerProxy.currentTimeStamp;
                              if(!_loc17_)
                              {
                                 _loc1_.timerData = _loc12_;
                                 if(_loc18_)
                                 {
                                    if(_loc12_.currentTime > _loc12_.targetTime)
                                    {
                                       if(_loc18_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       _loc1_.price = getUpsellingTotalPrice(_loc2_);
                                       if(_loc18_)
                                       {
                                          _loc1_.affordable = this._resourceProxy.realCurrency >= _loc1_.price;
                                          if(_loc18_)
                                          {
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr513);
                        }
                        addr476:
                     }
                     _loc1_.price = -1;
                     if(_loc18_ || Boolean(_loc2_))
                     {
                        §§goto(addr476);
                     }
                     §§goto(addr513);
                  }
               }
               §§push(_loc1_);
               §§push(§§findproperty(BriskDynaVo));
               §§push(_loc2_.quests[0].config.gfxId + "_gui_popup_events");
               §§push("fail_");
               if(!_loc17_)
               {
                  §§push(§§pop() + _loc2_.currentRewardStage);
               }
               §§pop().polaroidData = new §§pop().BriskDynaVo(§§pop(),§§pop(),_loc2_.quests[0].config.gfxId.toString());
               addr513:
               return _loc1_;
            }
            throw new RamaCityError("Event Upselling: THERE IS NO MAIN REWARD! EVERY EVENT NEEDS A MAIN REWARD NOW");
         }
         throw new RamaCityError("Event Upselling: THERE IS NO EXPIRED EVENT QUEST");
      }
      
      public function getCitysquareEventSelectionVo() : CitySquareEventSelectionVo
      {
         return new CitySquareEventSelectionVo(this._eventProxy.allEventQuests,this._eventProxy.upcomingEventQuests,this._timerProxy.currentTimeStamp);
      }
      
      private function get goodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._gsProxy);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     this._gsProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            §§goto(addr40);
         }
         addr40:
         this._gsProxy;
         return §§pop();
      }
   }
}

