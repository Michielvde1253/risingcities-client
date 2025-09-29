package net.bigpoint.cityrama.model.quest
{
   import com.greensock.TweenMax;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.quest.ClickTaskNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.controller.quest.SolveClickTaskCommand;
   import net.bigpoint.cityrama.controller.quest.SolveVirtualTaskCommand;
   import net.bigpoint.cityrama.controller.quest.UnsolveVirtualTaskCommand;
   import net.bigpoint.cityrama.controller.quest.infrastructure.InfrastructureIntroductionQuestHandleTownhallBehaviorCommand;
   import net.bigpoint.cityrama.model.detailViews.EventLayerProxy;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.quest.strategy.IQuestManagerStrategy;
   import net.bigpoint.cityrama.model.quest.strategy.QuestManagerEventStrategy;
   import net.bigpoint.cityrama.model.quest.strategy.QuestManagerIncentiveStrategy;
   import net.bigpoint.cityrama.model.quest.strategy.QuestManagerParentStrategy;
   import net.bigpoint.cityrama.model.quest.vo.QuestBookVo;
   import net.bigpoint.cityrama.model.quest.vo.QuestVirtualTaskVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerDTO;
   import net.bigpoint.cityrama.model.server.vo.server.QuestCompleteCostVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestBookManagerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestBookDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestChallengeConfigDTO;
   import net.bigpoint.cityrama.view.citysquare.CitySquareEventPopupMediator;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquareEventPopup;
   import net.bigpoint.cityrama.view.miniLayer.CitySquareRewardMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.CitySquareRewardMiniLayer;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class QuestProxy extends Proxy
   {
      public static const NAME:String = "QuestProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "QuestProxy";
      }
      
      private var _virtualTaskDescriptor:VirtualTasksDescriptorSetting;
      
      private var _virtualTaskUnsolveDict:Dictionary;
      
      private var _virtualTaskSolveDict:Dictionary;
      
      private var _currentScreenQuestConfigId:Number;
      
      private var _currentScreenTaskConfigId:Number;
      
      private var _clickTasks:Dictionary;
      
      private var _previousScreenTaskId:Number;
      
      private var _lastChange:int = -1;
      
      private var _playerProxy:PlayerProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _cvTagProxy:CvTagProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _questManager:IQuestManagerStrategy;
      
      private var _eventManager:IQuestManagerStrategy;
      
      private var _socialManager:IQuestManagerStrategy;
      
      private var _bridgeRepairQuestActive:Boolean;
      
      public function QuestProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
            if(!_loc3_)
            {
               this._clickTasks = new Dictionary();
               if(!_loc3_)
               {
                  this._virtualTaskUnsolveDict = new Dictionary();
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               this._virtualTaskSolveDict = new Dictionary();
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr118);
            }
            this._playerProxy = PlayerProxy(facade.retrieveProxy(PlayerProxy.NAME));
            §§goto(addr83);
         }
         this._virtualTaskDescriptor = new VirtualTasksDescriptorSetting();
         if(!(_loc3_ && Boolean(param1)))
         {
            this._gameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr100);
         }
         addr83:
         if(_loc4_)
         {
            addr100:
            this._cvTagProxy = CvTagProxy(facade.retrieveProxy(CvTagProxy.NAME));
            if(_loc4_)
            {
               this._playfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
            }
         }
         addr118:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.prepareStrategies();
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr27);
         }
         super.onRegister();
         addr27:
      }
      
      public function init(param1:PlayerDTO) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:IQuestBookDTO = null;
         var _loc3_:QuestDTO = null;
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            this.prepareQuestBooks();
         }
         for each(_loc2_ in param1.questBooks.questBookList)
         {
            if(!_loc8_)
            {
               var _loc6_:int = 0;
               if(!(_loc8_ && Boolean(this)))
               {
                  for each(_loc3_ in _loc2_.list)
                  {
                     if(_loc9_)
                     {
                        this.addQuest(_loc3_);
                     }
                  }
               }
            }
         }
         if(_loc9_)
         {
            sendNotification(ApplicationNotificationConstants.QUEST_SYSTEM_INITIALIZED);
         }
      }
      
      private function prepareStrategies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._questManager = new QuestManagerParentStrategy();
            if(_loc2_)
            {
               §§push(this._questManager);
               if(!(_loc1_ && _loc1_))
               {
                  §§pop().prepare(facade,this._gameConfigProxy,this._cvTagProxy,this._playerProxy,this._playfieldProxy);
                  addr99:
                  addr101:
                  if(_loc2_ || _loc1_)
                  {
                     §§push(this._questManager);
                  }
                  this._eventManager.questBook = new QuestBookVo();
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr155);
               }
               §§pop().questBook = new QuestBookVo();
               if(!(_loc1_ && Boolean(this)))
               {
                  this._eventManager = new QuestManagerEventStrategy();
                  if(_loc1_)
                  {
                  }
               }
               addr152:
               this._socialManager.questBook = new QuestBookVo();
               §§goto(addr150);
            }
            §§push(this._eventManager);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().prepare(facade,this._gameConfigProxy,this._cvTagProxy,this._playerProxy,this._playfieldProxy);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr99);
               }
               §§goto(addr150);
            }
            §§goto(addr101);
         }
         this._socialManager = new QuestManagerIncentiveStrategy();
         if(!_loc1_)
         {
            §§push(this._socialManager);
            if(_loc2_ || _loc2_)
            {
               §§pop().prepare(facade,this._gameConfigProxy,this._cvTagProxy,this._playerProxy,this._playfieldProxy);
               if(_loc2_ || _loc1_)
               {
                  addr150:
                  addr155:
                  return;
               }
            }
            §§goto(addr152);
         }
         §§goto(addr99);
      }
      
      public function addQuest(param1:QuestDTO, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || param2)
         {
            if(this.getStrategyByQuestType(param1.config.questElementSubType) != null)
            {
               if(_loc4_)
               {
                  this.checkForScreenTask(this.getStrategyByQuestType(param1.config.questElementSubType).addQuest(param1));
                  if(!(_loc3_ && _loc3_))
                  {
                     this.checkForVirtualTasks(this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id));
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr93:
                  §§push(param1.config.questElementSubType == QuestSystemTypeConstants.EVENT);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr139:
                     if(§§pop())
                     {
                        if(_loc4_ || param2)
                        {
                        }
                        addr138:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc4_ || _loc3_)
                        {
                           sendNotification(ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED);
                        }
                     }
                  }
                  §§pop();
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               this.checkForClickTasks(this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id));
               if(!_loc3_)
               {
                  this.checkEventState();
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr93);
            }
            return;
         }
         §§push(param2);
         if(_loc4_ || _loc3_)
         {
            §§goto(addr138);
         }
         §§goto(addr139);
      }
      
      private function checkEventState() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = null;
         var _loc2_:FileRuntimeLoadServiceDynamic = null;
         if(_loc3_)
         {
            §§push(this.getStrategyByQuestType(QuestSystemTypeConstants.EVENT));
            if(!_loc4_)
            {
               §§push(§§pop().questBook);
               if(_loc3_ || Boolean(_loc2_))
               {
                  if(§§pop().quests.length > 0)
                  {
                  }
                  §§goto(addr87);
               }
               _loc1_ = [§§pop().quests[0].config.gfxId];
               _loc2_ = FileRuntimeLoadServiceDynamic.getInstance();
               §§goto(addr51);
            }
            addr50:
            addr51:
            if(_loc3_ || Boolean(_loc2_))
            {
               if(!_loc2_.libAllReadyLoaded("gui_popups_paperPopup"))
               {
                  if(_loc3_)
                  {
                     _loc2_.checkSWFArrayLoaded(_loc1_,"dfsacfasd");
                  }
               }
            }
            addr87:
            return;
            §§push(§§pop().questBook);
         }
         §§goto(addr50);
         §§push(this.getStrategyByQuestType(QuestSystemTypeConstants.EVENT));
      }
      
      public function recheckClickTasks() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IQuestPlayerVo = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.getStrategyByQuestType(QuestSystemTypeConstants.TUTORIAL).questBook.quests)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               this.checkForClickTasks(_loc1_);
            }
         }
      }
      
      private function checkForClickTasks(param1:IQuestPlayerVo) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:* = false;
         var _loc3_:QuestTaskDTO = null;
         var _loc4_:PlayfieldObjectsProxy = null;
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            §§push(param1 == null);
            if(_loc8_)
            {
               §§push(§§pop());
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  if(!§§pop())
                  {
                     if(_loc8_)
                     {
                        §§pop();
                        if(!_loc9_)
                        {
                           §§push(param1.type);
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§push(QuestSystemTypeConstants.EVENT);
                              if(_loc8_ || Boolean(this))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc9_)
                                 {
                                 }
                                 §§goto(addr143);
                              }
                              addr135:
                              §§push(§§pop() == §§pop());
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 addr143:
                                 if(§§pop())
                                 {
                                    if(_loc8_ || Boolean(this))
                                    {
                                    }
                                 }
                                 if(param1.config.localizationIdentifier == "1568")
                                 {
                                    addr219:
                                    if(_loc8_)
                                    {
                                       addr161:
                                       §§push(param1.state);
                                       if(_loc8_)
                                       {
                                       }
                                       addr193:
                                       §§push(§§pop() == QuestSystemStateConst.DONE);
                                       if(_loc8_ || Boolean(this))
                                       {
                                          addr201:
                                          if(§§pop())
                                          {
                                             if(_loc8_ || Boolean(this))
                                             {
                                                addr209:
                                                §§push(this._bridgeRepairQuestActive);
                                             }
                                          }
                                       }
                                    }
                                    this._bridgeRepairQuestActive = true;
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       addr229:
                                       sendNotification(ApplicationNotificationConstants.BRIDGE_CHANGED);
                                    }
                                 }
                                 §§goto(addr233);
                              }
                              addr177:
                              §§push(§§pop());
                           }
                           §§push(QuestSystemStateConst.VALID);
                           if(!_loc9_)
                           {
                              addr169:
                              §§push(§§pop() == §§pop());
                              if(_loc8_ || Boolean(param1))
                              {
                                 §§goto(addr177);
                              }
                           }
                           §§goto(addr193);
                        }
                     }
                     §§goto(addr211);
                  }
                  §§push(§§pop());
                  if(!(_loc9_ && _loc2_))
                  {
                     if(!§§pop())
                     {
                        if(_loc8_ || Boolean(_loc3_))
                        {
                        }
                     }
                     addr108:
                     §§push(§§pop());
                     if(_loc9_ && Boolean(_loc3_))
                     {
                     }
                  }
                  if(!§§pop())
                  {
                     if(!_loc9_)
                     {
                        §§pop();
                        if(_loc8_ || Boolean(param1))
                        {
                           §§push(param1.state);
                           if(!_loc9_)
                           {
                              addr131:
                              §§push(QuestSystemStateConst.INACTIVE);
                              if(!_loc9_)
                              {
                                 §§goto(addr135);
                              }
                              §§goto(addr169);
                           }
                           §§goto(addr193);
                        }
                        §§goto(addr161);
                     }
                     §§goto(addr135);
                  }
                  §§goto(addr143);
               }
               if(!§§pop())
               {
                  if(!_loc9_)
                  {
                     addr181:
                     §§pop();
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        §§goto(addr161);
                        §§push(param1.state);
                     }
                     §§goto(addr209);
                  }
                  addr211:
                  if(!§§pop())
                  {
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§goto(addr219);
                     }
                     §§goto(addr229);
                  }
                  addr233:
                  for each(_loc3_ in param1.tasks)
                  {
                     if(_loc8_)
                     {
                        §§push(_loc3_.taskConfig);
                        if(!_loc9_)
                        {
                           if(§§pop().questElementSubType != QuestSystemTypeConstants.CLICK)
                           {
                              continue;
                           }
                           if(!_loc9_)
                           {
                              §§push(param1.state);
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 §§push(QuestSystemStateConst.DONE);
                                 if(!_loc9_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc8_ || Boolean(_loc3_))
                                    {
                                       _loc2_ = §§pop();
                                       if(!(_loc9_ && Boolean(param1)))
                                       {
                                          §§push(param1.state);
                                          if(_loc8_ || _loc2_)
                                          {
                                             §§push(QuestSystemStateConst.SUBMITTED);
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                             }
                                             addr534:
                                             §§push(§§pop() == §§pop());
                                             if(!_loc9_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc8_)
                                                {
                                                }
                                                addr352:
                                                addr353:
                                                if(!§§pop())
                                                {
                                                   if(!(_loc9_ && _loc2_))
                                                   {
                                                      addr361:
                                                      §§pop();
                                                      if(_loc9_ && Boolean(_loc3_))
                                                      {
                                                      }
                                                      facade.removeCommand(ClickTaskNotificationConstants.BASEMENT_ENABLED);
                                                      if(!_loc9_)
                                                      {
                                                         addr641:
                                                         continue;
                                                      }
                                                   }
                                                   addr451:
                                                   if(!§§pop())
                                                   {
                                                      if(_loc8_ || Boolean(this))
                                                      {
                                                         this._clickTasks[ClickTaskNotificationConstants.STORAGE] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      this._clickTasks[ClickTaskNotificationConstants.STORAGE] = null;
                                                      if(_loc8_ || Boolean(this))
                                                      {
                                                         addr506:
                                                         facade.removeCommand(ClickTaskNotificationConstants.STORAGE);
                                                         if(_loc8_ || Boolean(_loc3_))
                                                         {
                                                            addr524:
                                                         }
                                                         else
                                                         {
                                                            addr590:
                                                         }
                                                         continue;
                                                      }
                                                      addr614:
                                                      facade.registerCommand(ClickTaskNotificationConstants.BASEMENT_ENABLED,SolveClickTaskCommand);
                                                      if(_loc9_)
                                                      {
                                                         addr747:
                                                         facade.removeCommand(ClickTaskNotificationConstants.TOWNHALL_CLICKED);
                                                         if(_loc9_ && _loc2_)
                                                         {
                                                            continue;
                                                         }
                                                         addr758:
                                                         facade.removeCommand(ClickTaskNotificationConstants.TOWNHALL_ANIMATION_HANDLER);
                                                         if(!_loc8_)
                                                         {
                                                            continue;
                                                         }
                                                         addr764:
                                                         _loc4_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                                                         §§push(_loc4_.getTownHall());
                                                         if(!(_loc9_ && _loc2_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               addr849:
                                                               if(_loc8_ || _loc2_)
                                                               {
                                                                  §§push(_loc4_.getTownHall());
                                                               }
                                                               facade.removeCommand(ClickTaskNotificationConstants.MASTERY_TRAIT_SELECTED);
                                                               continue;
                                                            }
                                                            addr801:
                                                            continue;
                                                         }
                                                         §§pop().townHallFieldObjectVo.userInteractionLocked = false;
                                                         if(!(_loc9_ && _loc2_))
                                                         {
                                                            §§goto(addr801);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr849);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr641);
                                                }
                                                addr376:
                                                if(§§pop())
                                                {
                                                   if(_loc8_)
                                                   {
                                                      §§push(true);
                                                      if(_loc8_ || _loc2_)
                                                      {
                                                         _loc2_ = §§pop();
                                                         if(_loc8_ || _loc2_)
                                                         {
                                                         }
                                                         addr446:
                                                         continue;
                                                      }
                                                      §§goto(addr451);
                                                   }
                                                   addr652:
                                                   if(facade.hasCommand(ClickTaskNotificationConstants.TOWNHALL_CLICKED))
                                                   {
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         addr664:
                                                         continue;
                                                      }
                                                   }
                                                   else
                                                   {
                                                      this._clickTasks[ClickTaskNotificationConstants.TOWNHALL_CLICKED] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                                      if(_loc9_ && Boolean(_loc3_))
                                                      {
                                                         continue;
                                                      }
                                                   }
                                                   §§goto(addr747);
                                                }
                                                §§push(_loc3_.taskConfig);
                                             }
                                             if(!§§pop())
                                             {
                                                if(_loc8_ || Boolean(this))
                                                {
                                                   this._clickTasks[ClickTaskNotificationConstants.CITYSQUARE_EVENT_STARTED] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                                   if(!(_loc9_ && _loc2_))
                                                   {
                                                      facade.registerCommand(ClickTaskNotificationConstants.CITYSQUARE_EVENT_STARTED,SolveClickTaskCommand);
                                                      if(_loc9_)
                                                      {
                                                         continue;
                                                      }
                                                      addr570:
                                                      §§goto(addr590);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr614);
                                                   }
                                                }
                                                else
                                                {
                                                   addr725:
                                                }
                                                §§goto(addr764);
                                             }
                                             else
                                             {
                                                this._clickTasks[ClickTaskNotificationConstants.CITYSQUARE_EVENT_STARTED] = null;
                                                if(!(_loc9_ && Boolean(param1)))
                                                {
                                                   facade.removeCommand(ClickTaskNotificationConstants.CITYSQUARE_EVENT_STARTED);
                                                   if(_loc8_)
                                                   {
                                                      §§goto(addr590);
                                                   }
                                                }
                                             }
                                             §§goto(addr747);
                                          }
                                       }
                                       §§push(_loc3_.elementState == QuestSystemStateConst.DONE);
                                       if(!_loc9_)
                                       {
                                          §§goto(addr376);
                                       }
                                       addr400:
                                       if(!§§pop())
                                       {
                                          if(_loc8_)
                                          {
                                             this._clickTasks[ClickTaskNotificationConstants.FULLSCREEN] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                             if(_loc8_)
                                             {
                                                facade.registerCommand(ClickTaskNotificationConstants.FULLSCREEN,SolveClickTaskCommand);
                                                if(!_loc9_)
                                                {
                                                   §§goto(addr446);
                                                }
                                                else
                                                {
                                                   §§goto(addr570);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             addr492:
                                          }
                                          §§goto(addr524);
                                       }
                                       else
                                       {
                                          this._clickTasks[ClickTaskNotificationConstants.FULLSCREEN] = null;
                                          if(!_loc9_)
                                          {
                                             facade.removeCommand(ClickTaskNotificationConstants.FULLSCREEN);
                                             if(!(_loc9_ && _loc2_))
                                             {
                                                §§goto(addr446);
                                             }
                                             else
                                             {
                                                §§goto(addr506);
                                             }
                                          }
                                       }
                                       §§goto(addr590);
                                    }
                                    §§push(§§pop());
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc8_)
                                          {
                                             §§pop();
                                             if(_loc8_)
                                             {
                                                §§push(_loc3_.elementState == QuestSystemStateConst.VALID);
                                                if(_loc8_)
                                                {
                                                   §§goto(addr352);
                                                }
                                                §§goto(addr451);
                                             }
                                          }
                                          §§goto(addr534);
                                       }
                                       §§goto(addr352);
                                    }
                                    §§goto(addr353);
                                 }
                                 §§push(§§pop() == §§pop());
                                 if(!(_loc9_ && Boolean(_loc3_)))
                                 {
                                    _loc2_ = §§pop();
                                    if(!(_loc9_ && Boolean(param1)))
                                    {
                                       §§push(param1.state);
                                    }
                                 }
                                 §§goto(addr361);
                              }
                              §§goto(addr534);
                              §§push(QuestSystemStateConst.DONE);
                           }
                           facade.registerCommand(ClickTaskNotificationConstants.TOWNHALL_CLICKED,SolveClickTaskCommand);
                           if(!(_loc9_ && _loc2_))
                           {
                              addr698:
                              facade.registerCommand(ClickTaskNotificationConstants.TOWNHALL_ANIMATION_HANDLER,InfrastructureIntroductionQuestHandleTownhallBehaviorCommand);
                              if(!(_loc9_ && _loc2_))
                              {
                                 addr710:
                                 facade.sendNotification(ClickTaskNotificationConstants.TOWNHALL_ANIMATION_HANDLER,{
                                    "questId":param1.config.id,
                                    "localeId":_loc3_.taskConfig.localizationIdentifier
                                 });
                                 if(!_loc9_)
                                 {
                                    §§goto(addr725);
                                 }
                                 §§goto(addr764);
                              }
                              §§goto(addr758);
                           }
                           else
                           {
                              addr739:
                              this._clickTasks[ClickTaskNotificationConstants.TOWNHALL_CLICKED] = null;
                              if(_loc9_)
                              {
                                 continue;
                              }
                           }
                           §§goto(addr747);
                        }
                        var _loc7_:* = §§pop().localizationIdentifier;
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           §§push("1702");
                           if(!(_loc9_ && _loc2_))
                           {
                              if(§§pop() === _loc7_)
                              {
                                 if(_loc8_ || Boolean(this))
                                 {
                                    §§push(0);
                                    if(!(_loc8_ || _loc2_))
                                    {
                                       addr939:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push("1691");
                                 if(_loc8_ || _loc2_)
                                 {
                                    if(§§pop() === _loc7_)
                                    {
                                       if(_loc8_ || _loc2_)
                                       {
                                          §§push(1);
                                          if(!(_loc8_ || Boolean(_loc3_)))
                                          {
                                             addr976:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push("973");
                                       if(_loc8_ || Boolean(param1))
                                       {
                                          if(§§pop() === _loc7_)
                                          {
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                                §§push(2);
                                                if(!_loc9_)
                                                {
                                                   §§goto(addr939);
                                                }
                                                else
                                                {
                                                   addr1008:
                                                }
                                             }
                                             else
                                             {
                                                addr1005:
                                                §§push(6);
                                                if(!_loc9_)
                                                {
                                                   §§goto(addr1008);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push("463");
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                             }
                                             addr1033:
                                             if(§§pop() === _loc7_)
                                             {
                                                addr1035:
                                                §§push(8);
                                                if(!(_loc9_ && Boolean(_loc3_)))
                                                {
                                                   addr1043:
                                                }
                                             }
                                             else
                                             {
                                                §§push(9);
                                             }
                                          }
                                       }
                                       addr1012:
                                       if(§§pop() === _loc7_)
                                       {
                                          if(_loc8_ || _loc2_)
                                          {
                                             addr1021:
                                             §§push(7);
                                             if(_loc8_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr1033);
                                          §§push("2063");
                                       }
                                       §§goto(addr1035);
                                    }
                                 }
                              }
                              addr1048:
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(_loc2_);
                                    if(_loc8_)
                                    {
                                       §§goto(addr400);
                                    }
                                    else
                                    {
                                       §§goto(addr534);
                                    }
                                 case 1:
                                    §§push(_loc2_);
                                    if(!_loc9_)
                                    {
                                       §§goto(addr451);
                                    }
                                    else
                                    {
                                       addr644:
                                       if(!§§pop())
                                       {
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             §§goto(addr652);
                                          }
                                          §§goto(addr698);
                                       }
                                       else
                                       {
                                          facade.sendNotification(ClickTaskNotificationConstants.TOWNHALL_ANIMATION_HANDLER,{
                                             "questId":param1.config.id,
                                             "localeId":0
                                          });
                                          if(!_loc9_)
                                          {
                                             §§goto(addr739);
                                          }
                                       }
                                    }
                                    §§goto(addr747);
                                 case 2:
                                 case 3:
                                    §§push(_loc2_);
                                    if(!(_loc9_ && _loc2_))
                                    {
                                       §§goto(addr534);
                                    }
                                    else
                                    {
                                       addr595:
                                       if(!§§pop())
                                       {
                                          if(_loc8_)
                                          {
                                             this._clickTasks[ClickTaskNotificationConstants.BASEMENT_ENABLED] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                             if(_loc8_)
                                             {
                                                §§goto(addr614);
                                             }
                                             else
                                             {
                                                §§goto(addr664);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr710);
                                          }
                                          §§goto(addr758);
                                       }
                                       else
                                       {
                                          this._clickTasks[ClickTaskNotificationConstants.BASEMENT_ENABLED] = null;
                                          if(_loc8_ || Boolean(this))
                                          {
                                             §§goto(addr361);
                                          }
                                       }
                                       §§goto(addr747);
                                    }
                                 case 4:
                                    §§push(_loc2_);
                                    if(!_loc9_)
                                    {
                                       §§goto(addr595);
                                    }
                                    else
                                    {
                                       §§goto(addr644);
                                    }
                                 case 5:
                                 case 6:
                                 case 7:
                                    §§goto(addr644);
                                    §§push(_loc2_);
                                 case 8:
                                    if(!_loc2_)
                                    {
                                       if(!(_loc9_ && Boolean(_loc3_)))
                                       {
                                          this._clickTasks[ClickTaskNotificationConstants.MASTERY_TRAIT_SELECTED] = this.getStrategyByQuestType(param1.config.questElementSubType).questBook.getQuestsById(param1.id);
                                          if(_loc8_)
                                          {
                                             facade.registerCommand(ClickTaskNotificationConstants.MASTERY_TRAIT_SELECTED,SolveClickTaskCommand);
                                             if(_loc9_)
                                             {
                                                break;
                                             }
                                          }
                                       }
                                    }
                                    else
                                    {
                                       this._clickTasks[ClickTaskNotificationConstants.MASTERY_TRAIT_SELECTED] = null;
                                       if(_loc8_ || Boolean(this))
                                       {
                                          break;
                                       }
                                    }
                                    §§goto(addr849);
                                 default:
                                    continue;
                              }
                              §§goto(addr849);
                           }
                           if(§§pop() === _loc7_)
                           {
                              if(_loc9_ && Boolean(param1))
                              {
                                 addr973:
                                 §§push(4);
                                 if(_loc8_)
                                 {
                                    §§goto(addr976);
                                 }
                              }
                           }
                           else
                           {
                              §§push("1082");
                              if(!(_loc9_ && _loc2_))
                              {
                                 if(§§pop() === _loc7_)
                                 {
                                    if(!_loc9_)
                                    {
                                       §§goto(addr973);
                                    }
                                    else
                                    {
                                       §§goto(addr1021);
                                    }
                                 }
                                 else
                                 {
                                    §§push("471");
                                    if(_loc9_ && _loc2_)
                                    {
                                    }
                                    addr1001:
                                    if(§§pop() === _loc7_)
                                    {
                                       if(_loc8_)
                                       {
                                          §§goto(addr1005);
                                       }
                                    }
                                    else
                                    {
                                       §§push("474");
                                       if(_loc8_)
                                       {
                                          §§goto(addr1012);
                                       }
                                       §§goto(addr1033);
                                    }
                                    §§goto(addr1035);
                                 }
                              }
                              if(§§pop() === _loc7_)
                              {
                                 if(_loc8_)
                                 {
                                    §§push(5);
                                    if(!(_loc8_ || _loc2_))
                                    {
                                       §§goto(addr1008);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr1021);
                                 }
                              }
                              else
                              {
                                 §§push("473");
                                 if(!_loc9_)
                                 {
                                    §§goto(addr1001);
                                 }
                                 §§goto(addr1012);
                              }
                           }
                           §§goto(addr1048);
                        }
                        §§push(3);
                        if(_loc9_)
                        {
                           §§goto(addr1043);
                        }
                        §§goto(addr1048);
                     }
                     facade.registerCommand(ClickTaskNotificationConstants.STORAGE,SolveClickTaskCommand);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§goto(addr492);
                     }
                     §§goto(addr524);
                  }
                  return;
               }
               §§goto(addr201);
            }
            §§pop();
            if(!(_loc9_ && Boolean(param1)))
            {
               §§push(param1.state);
               if(_loc8_ || Boolean(this))
               {
                  §§push(QuestSystemStateConst.NEW);
                  if(!_loc9_)
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc8_)
                     {
                        §§goto(addr108);
                     }
                     §§goto(addr181);
                  }
                  §§goto(addr161);
               }
               §§goto(addr131);
            }
            §§goto(addr209);
         }
      }
      
      private function checkForCitySquareInvalidation(param1:String, param2:String = "", param3:String = "") : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:PopupSettingsVo = null;
         var _loc5_:EventLayerProxy = null;
         if(!(_loc6_ && Boolean(param3)))
         {
            sendNotification(ApplicationNotificationConstants.EVENTS_CHANGED);
            if(_loc7_)
            {
               if(param1 == QuestSystemTypeConstants.EVENT)
               {
               }
               §§goto(addr218);
            }
         }
         _loc5_ = facade.retrieveProxy(EventLayerProxy.NAME) as EventLayerProxy;
         if(_loc7_ || Boolean(param3))
         {
            §§push(param2);
            if(_loc7_ || Boolean(param3))
            {
               §§push(QuestSystemStateConst.INACTIVE);
               if(_loc7_)
               {
                  §§push(§§pop() == §§pop());
                  if(!_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc7_ || Boolean(param3))
                        {
                        }
                     }
                     §§goto(addr92);
                  }
                  §§pop();
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     §§push(param3);
                     if(_loc7_)
                     {
                        §§push(QuestSystemStateConst.VALID);
                        if(!_loc6_)
                        {
                           addr92:
                           if(§§pop())
                           {
                              if(_loc7_)
                              {
                                 _loc4_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
                                 _loc4_.modal = true;
                                 addr95:
                                 if(_loc7_)
                                 {
                                    _loc4_.viewClass = CitySquareEventPopup;
                                    if(!_loc6_)
                                    {
                                       _loc4_.mediatorClass = CitySquareEventPopupMediator;
                                       if(_loc7_)
                                       {
                                          _loc4_.mediatorName = CitySquareEventPopupMediator.NAME;
                                          if(_loc6_ && Boolean(param2))
                                          {
                                          }
                                          addr141:
                                          facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc4_);
                                       }
                                    }
                                    _loc4_.data = _loc5_.getCitySquareDetailViewVo(true);
                                    if(_loc7_)
                                    {
                                       §§goto(addr141);
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§push(param3);
                           }
                           addr218:
                           return;
                           §§push(§§pop() == §§pop());
                        }
                     }
                  }
                  §§goto(addr95);
               }
               addr150:
               if(§§pop() == §§pop())
               {
               }
               §§goto(addr218);
            }
            §§goto(addr150);
            §§push(QuestSystemStateConst.DONE);
         }
         (_loc4_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP)).modal = true;
         if(_loc7_ || Boolean(param2))
         {
            _loc4_.viewClass = CitySquareRewardMiniLayer;
            if(_loc7_ || Boolean(param1))
            {
            }
            addr213:
            facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc4_);
            §§goto(addr218);
         }
         _loc4_.mediatorClass = CitySquareRewardMiniLayerMediator;
         if(_loc7_ || Boolean(this))
         {
            _loc4_.mediatorName = CitySquareRewardMiniLayerMediator.NAME;
            if(!_loc6_)
            {
               _loc4_.data = _loc5_.getCitySquareDetailViewVo(false,true);
               if(_loc7_ || Boolean(param3))
               {
                  §§goto(addr213);
               }
            }
         }
         §§goto(addr218);
      }
      
      private function checkForVirtualTasks(param1:QuestPlayerVo) : void
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc2_:QuestTaskDTO = null;
         var _loc3_:QuestVirtualTaskVo = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         if(!(_loc12_ && Boolean(_loc3_)))
         {
            §§push(param1 == null);
            if(!_loc12_)
            {
               if(!§§pop())
               {
                  if(_loc12_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr60);
            }
            §§pop();
            if(!(_loc12_ && Boolean(this)))
            {
               addr60:
               if(§§pop())
               {
                  if(_loc12_)
                  {
                  }
               }
               for each(_loc2_ in param1.tasks)
               {
                  if(!(_loc12_ && Boolean(param1)))
                  {
                     if(this._virtualTaskDescriptor.virtualTasks[_loc2_.taskConfig.localizationIdentifier] == null)
                     {
                        continue;
                     }
                     if(!_loc13_)
                     {
                        continue;
                     }
                  }
                  var _loc8_:int = 0;
                  if(_loc13_ || Boolean(_loc3_))
                  {
                     loop1:
                     for each(_loc3_ in this._virtualTaskDescriptor.virtualTasks[_loc2_.taskConfig.localizationIdentifier])
                     {
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           if(_loc3_.targetItemGfxId != 0)
                           {
                              if(_loc13_)
                              {
                                 _loc3_.targetItemGfxId = ConfigPlayfieldItemDTO(this.gameConfigProxy.config.items[_loc2_.taskConfig.questTaskTarget.questTaskItem[0].questTaskItemID]).gfxId;
                                 if(!(_loc13_ || Boolean(_loc3_)))
                                 {
                                    continue;
                                 }
                              }
                           }
                        }
                        §§push(0);
                        if(!(_loc12_ && Boolean(param1)))
                        {
                           var _loc10_:* = §§pop();
                           if(!(_loc12_ && Boolean(_loc2_)))
                           {
                              var _loc11_:* = _loc3_.notificationCancelInterest;
                              if(!(_loc12_ && Boolean(param1)))
                              {
                                 loop2:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc11_,_loc10_));
                                    if(_loc13_ || Boolean(param1))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc12_)
                                          {
                                             if(!_loc12_)
                                             {
                                                if(!(_loc13_ || Boolean(_loc3_)))
                                                {
                                                   continue loop1;
                                                }
                                                §§push(0);
                                             }
                                             addr385:
                                             continue loop1;
                                          }
                                          addr384:
                                          §§goto(addr385);
                                       }
                                       else
                                       {
                                          §§push(§§nextvalue(_loc10_,_loc11_));
                                          if(!_loc12_)
                                          {
                                             _loc4_ = §§pop();
                                             addr219:
                                             if(!(_loc12_ && Boolean(param1)))
                                             {
                                                §§push(param1.state);
                                             }
                                             if(this._virtualTaskUnsolveDict[_loc4_] == null)
                                             {
                                                if(_loc13_ || Boolean(_loc2_))
                                                {
                                                   this._virtualTaskUnsolveDict[_loc4_] = new Vector.<QuestVirtualTaskVo>(0);
                                                   addr258:
                                                   if(_loc13_)
                                                   {
                                                   }
                                                   while(true)
                                                   {
                                                      continue loop2;
                                                   }
                                                   addr258:
                                                }
                                             }
                                          }
                                          if(§§pop() == QuestSystemStateConst.DONE)
                                          {
                                             facade.removeCommand(_loc4_);
                                             continue;
                                          }
                                          if(_loc13_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr219);
                                          }
                                          §§goto(addr258);
                                       }
                                    }
                                    break;
                                 }
                                 loop3:
                                 while(§§pop())
                                 {
                                    §§push(§§nextvalue(_loc10_,_loc11_));
                                    if(_loc13_ || Boolean(this))
                                    {
                                       _loc5_ = §§pop();
                                       if(!(_loc12_ && Boolean(_loc2_)))
                                       {
                                          §§push(param1.state);
                                       }
                                       while(true)
                                       {
                                          this._virtualTaskSolveDict[_loc5_] = new Vector.<QuestVirtualTaskVo>(0);
                                          if(_loc13_)
                                          {
                                             while(true)
                                             {
                                                facade.registerCommand(_loc5_,SolveVirtualTaskCommand);
                                                if(!(_loc12_ && Boolean(param1)))
                                                {
                                                   this._virtualTaskSolveDict[_loc5_].push(_loc3_);
                                                   if(_loc12_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr352:
                                          }
                                          addr382:
                                          while(true)
                                          {
                                             continue loop3;
                                          }
                                       }
                                       addr340:
                                    }
                                    if(§§pop() != QuestSystemStateConst.DONE)
                                    {
                                       if(!(_loc12_ && Boolean(this)))
                                       {
                                          while(true)
                                          {
                                             if(this._virtualTaskSolveDict[_loc5_] == null)
                                             {
                                                if(_loc13_)
                                                {
                                                   §§goto(addr340);
                                                }
                                             }
                                          }
                                          addr332:
                                       }
                                       §§goto(addr352);
                                    }
                                    else
                                    {
                                       facade.removeCommand(_loc5_);
                                    }
                                    §§goto(addr382);
                                 }
                                 §§goto(addr384);
                                 addr262:
                              }
                              while(true)
                              {
                                 facade.registerCommand(_loc4_,UnsolveVirtualTaskCommand);
                                 if(_loc13_)
                                 {
                                    this._virtualTaskUnsolveDict[_loc4_].push(_loc3_);
                                    if(_loc13_)
                                    {
                                       §§goto(addr258);
                                    }
                                 }
                                 §§goto(addr262);
                              }
                           }
                           addr288:
                           _loc11_ = _loc3_.notificationInterest;
                           if(!(_loc12_ && Boolean(param1)))
                           {
                              §§goto(addr382);
                           }
                           §§goto(addr332);
                        }
                        _loc10_ = §§pop();
                        if(!_loc12_)
                        {
                           §§goto(addr288);
                        }
                        §§goto(addr385);
                     }
                  }
               }
               return;
               §§push(param1.type == QuestSystemTypeConstants.EVENT);
            }
         }
      }
      
      private function get gameConfigProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._gameConfigProxy);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr43:
               §§push(this._gameConfigProxy);
            }
            return §§pop();
         }
         this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr43);
      }
      
      public function reset(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(param1);
            if(_loc2_ || Boolean(param1))
            {
               §§push(QuestSystemTypeConstants.TUTORIAL);
               if(!_loc3_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        this._questManager = new QuestManagerParentStrategy();
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(this._questManager);
                           if(_loc2_)
                           {
                              §§pop().prepare(facade,this._gameConfigProxy,this._cvTagProxy,this._playerProxy,this._playfieldProxy);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(this._questManager);
                              }
                           }
                           §§pop().questBook = new QuestBookVo();
                           if(_loc2_)
                           {
                           }
                        }
                        else
                        {
                           addr134:
                           this._eventManager.questBook = new QuestBookVo();
                           addr132:
                        }
                     }
                  }
                  else
                  {
                     §§push(param1);
                  }
                  §§goto(addr137);
               }
               §§goto(addr90);
            }
            addr90:
            if(§§pop() == §§pop())
            {
               if(_loc2_)
               {
               }
               addr104:
               §§push(this._eventManager);
               if(!(_loc3_ && _loc2_))
               {
                  §§pop().prepare(facade,this._gameConfigProxy,this._cvTagProxy,this._playerProxy,this._playfieldProxy);
                  if(!_loc3_)
                  {
                     §§goto(addr132);
                  }
               }
               §§goto(addr134);
            }
            addr137:
            return;
            §§push(QuestSystemTypeConstants.EVENT);
         }
         this._eventManager = new QuestManagerEventStrategy();
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr104);
         }
         §§goto(addr137);
      }
      
      private function prepareQuestBooks() : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:IQuestBookDTO = null;
         var _loc3_:QuestDTO = null;
         var _loc1_:QuestBookManagerVo = this._playerProxy.player.questBooks;
         for each(_loc2_ in _loc1_.questBookTutorial)
         {
            if(!(_loc8_ && Boolean(_loc1_)))
            {
               var _loc6_:int = 0;
               if(!_loc8_)
               {
                  for each(_loc3_ in _loc2_.list)
                  {
                     if(!_loc8_)
                     {
                        this.addQuest(_loc3_);
                     }
                  }
               }
            }
         }
         if(_loc9_)
         {
            sendNotification(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
         }
      }
      
      public function get currentQuests() : Vector.<QuestPlayerVo>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:QuestPlayerVo = null;
         var _loc1_:Vector.<QuestPlayerVo> = new Vector.<QuestPlayerVo>();
         for each(_loc2_ in this._questManager.questBook.currentQuests)
         {
            if(_loc5_ || Boolean(this))
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function updateQuestState(param1:String, param2:Number, param3:String, param4:Number, param5:Number, param6:Boolean = false) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc8_:* = null;
         if(!_loc11_)
         {
            if(facade.hasCommand(ApplicationNotificationConstants.INIT_QUEST_SYSTEM))
            {
               if(!_loc11_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.INIT_QUEST_SYSTEM);
               }
            }
         }
         var _loc7_:QuestBookVo = this.getStrategyByQuestType(param1).questBook;
         var _loc9_:QuestPlayerVo = _loc7_.getQuestsById(param2);
         if(_loc9_)
         {
            if(_loc10_)
            {
               §§push(_loc9_.state);
               if(!(_loc11_ && Boolean(param3)))
               {
                  §§push(§§pop());
                  if(_loc10_)
                  {
                     _loc8_ = §§pop();
                     if(!_loc11_)
                     {
                        _loc9_.lastUpdated = param5;
                        addr126:
                        if(_loc10_ || Boolean(param2))
                        {
                           this.getStrategyByQuestType(param1).updateQuestState(param2,param3,param4,param6);
                           if(!(_loc11_ && Boolean(param1)))
                           {
                              §§push(param3);
                              if(_loc11_)
                              {
                              }
                           }
                           addr144:
                           §§push(_loc8_);
                        }
                        §§push(param3);
                        if(_loc10_)
                        {
                           addr131:
                           if(§§pop() == QuestSystemStateConst.DONE)
                           {
                              if(!_loc11_)
                              {
                                 this.checkForVirtualTasks(_loc9_);
                                 if(_loc10_ || Boolean(param1))
                                 {
                                 }
                              }
                              addr182:
                              TweenMax.delayedCall(0.5,this.sendChangeDelayed);
                              if(_loc10_ || Boolean(param1))
                              {
                                 this._lastChange = getTimer();
                              }
                           }
                           §§goto(addr144);
                        }
                     }
                     addr116:
                     this.checkForClickTasks(_loc9_);
                     if(_loc10_ || Boolean(this))
                     {
                        §§goto(addr126);
                     }
                     §§goto(addr144);
                  }
                  §§push(QuestSystemStateConst.DELETED);
                  if(_loc10_ || Boolean(param1))
                  {
                     if(§§pop() != §§pop())
                     {
                        if(!(_loc11_ && Boolean(param3)))
                        {
                           this.checkForScreenTask(_loc9_);
                           if(_loc10_)
                           {
                           }
                           §§goto(addr182);
                        }
                        §§goto(addr116);
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr131);
               }
               if(§§pop())
               {
                  if(!_loc11_)
                  {
                     this.checkForCitySquareInvalidation(param1,_loc8_,param3);
                     if(_loc10_)
                     {
                     }
                  }
               }
               if(getTimer() - this._lastChange < 500)
               {
                  if(_loc10_ || Boolean(param2))
                  {
                  }
               }
               §§goto(addr182);
            }
            TweenMax.killDelayedCallsTo(this.sendChangeDelayed);
            if(_loc11_)
            {
            }
            §§goto(addr182);
         }
      }
      
      private function sendChangeDelayed() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
         }
      }
      
      public function updateTask(param1:String, param2:Number, param3:String, param4:Number, param5:Number, param6:QuestCompleteCostVo) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(this.getStrategyByQuestType(param1));
            if(!(_loc8_ && Boolean(param3)))
            {
               if(§§pop() == null)
               {
                  if(_loc7_)
                  {
                     return;
                  }
                  addr72:
                  this.checkForScreenTask(this.getStrategyByQuestType(param1).questBook.getQuestsById(param5));
                  if(_loc7_ || Boolean(param2))
                  {
                     addr87:
                     this.checkForCitySquareInvalidation(param1);
                  }
               }
               else
               {
                  §§push(this.getStrategyByQuestType(param1));
               }
               §§goto(addr90);
            }
            §§pop().updateTask(param2,param3,param4,param5,param6);
            if(_loc8_)
            {
            }
            addr90:
            return;
         }
         this.checkForClickTasks(this.getStrategyByQuestType(param1).questBook.getQuestsById(param5));
         if(!_loc8_)
         {
            §§goto(addr72);
         }
         §§goto(addr87);
      }
      
      public function updateChallenge(param1:QuestChallengeDTO) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:QuestChallengeDTO = (this._eventManager as QuestManagerEventStrategy).getChallengeByCid(param1.config.id);
         var _loc3_:QuestEventPlayerVo = (this._eventManager as QuestManagerEventStrategy).updateChallenge(param1);
         if(_loc5_)
         {
            this.checkForCitySquareInvalidation(_loc3_.config.questElementSubType,_loc2_.elementState,param1.elementState);
         }
      }
      
      private function getStrategyByQuestType(param1:String) : IQuestManagerStrategy
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:IQuestManagerStrategy = null;
         var _loc3_:* = param1;
         if(_loc5_ || Boolean(param1))
         {
            §§push(QuestSystemTypeConstants.TUTORIAL);
            if(_loc5_)
            {
               §§push(_loc3_);
               if(_loc5_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        addr98:
                        §§push(1);
                        if(_loc4_)
                        {
                           addr121:
                        }
                     }
                  }
                  else
                  {
                     §§push(QuestSystemTypeConstants.EVENT);
                     if(_loc5_ || Boolean(this))
                     {
                     }
                     addr111:
                     if(§§pop() !== _loc3_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr126);
               }
               addr95:
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr98);
                  }
                  §§goto(addr126);
               }
               else
               {
                  §§goto(addr111);
                  §§push(QuestSystemTypeConstants.SOCIAL);
               }
            }
            §§push(_loc3_);
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr95);
            }
            §§goto(addr111);
         }
         §§push(2);
         if(_loc5_ || Boolean(param1))
         {
            §§goto(addr121);
         }
         addr126:
         switch(§§pop())
         {
            case 0:
               _loc2_ = this._questManager;
               break;
            case 1:
               _loc2_ = this._eventManager;
               break;
            case 2:
               _loc2_ = this._socialManager;
         }
         return _loc2_;
      }
      
      public function getAllQuestsByType(param1:String) : Vector.<IQuestPlayerVo>
      {
         return this.getStrategyByQuestType(param1).questBook.quests;
      }
      
      public function get virtualTaskDescriptor() : VirtualTasksDescriptorSetting
      {
         return this._virtualTaskDescriptor;
      }
      
      public function get virtualTaskSolveDict() : Dictionary
      {
         return this._virtualTaskSolveDict;
      }
      
      public function get virtualTaskUnsolveDict() : Dictionary
      {
         return this._virtualTaskUnsolveDict;
      }
      
      private function checkForScreenTask(param1:IQuestPlayerVo) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:QuestTaskDTO = null;
         var _loc3_:* = null;
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         if(_loc9_)
         {
            §§push(param1 == null);
            if(_loc9_)
            {
               §§push(!§§pop());
               if(_loc9_)
               {
               }
               §§goto(addr83);
            }
            §§push(§§pop());
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     §§pop();
                     if(_loc9_)
                     {
                        §§push(param1.type);
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           §§push(QuestSystemTypeConstants.EVENT);
                           if(!_loc10_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc9_ || Boolean(this))
                              {
                                 §§push(!§§pop());
                                 if(_loc9_ || Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr92);
                           }
                        }
                     }
                     §§goto(addr99);
                  }
               }
               addr83:
               §§goto(addr84);
            }
            addr84:
            if(§§pop())
            {
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  addr92:
                  §§pop();
                  if(_loc9_)
                  {
                     addr99:
                     §§push(param1.state == QuestSystemStateConst.VALID);
                  }
               }
            }
            if(!§§pop())
            {
            }
            return;
         }
         for each(_loc2_ in param1.tasks)
         {
            if(!_loc10_)
            {
               §§push(_loc2_.taskConfig.questElementSubType == QuestSystemTypeConstants.SCREEN);
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  if(§§pop())
                  {
                     if(_loc10_ && Boolean(_loc2_))
                     {
                     }
                  }
                  addr146:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(_loc9_ || Boolean(this))
                  {
                     addr154:
                     this._currentScreenQuestConfigId = param1.config.id;
                     if(!_loc10_)
                     {
                        this._currentScreenTaskConfigId = _loc2_.taskConfig.id;
                     }
                  }
                  _loc5_ = {};
                  if(!_loc10_)
                  {
                     var _loc8_:* = _loc2_.taskConfig.gfxId;
                     if(_loc9_)
                     {
                        §§push(QuestGFXIDLayerConstants.TUTORIALREWARD);
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           if(§§pop() === _loc8_)
                           {
                              if(_loc9_ || Boolean(_loc2_))
                              {
                                 §§push(0);
                                 if(!_loc9_)
                                 {
                                    addr421:
                                 }
                              }
                              else
                              {
                                 addr599:
                                 §§push(8);
                                 if(!(_loc9_ || Boolean(this)))
                                 {
                                    addr848:
                                 }
                              }
                           }
                           else
                           {
                              §§push(QuestGFXIDLayerConstants.INTRODUCTION);
                              if(_loc9_ || Boolean(param1))
                              {
                                 if(§§pop() === _loc8_)
                                 {
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       §§push(1);
                                       if(_loc9_ || Boolean(this))
                                       {
                                          §§goto(addr421);
                                       }
                                       else
                                       {
                                          addr814:
                                       }
                                    }
                                    else
                                    {
                                       addr572:
                                       §§push(7);
                                       if(_loc10_ && Boolean(this))
                                       {
                                          addr770:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION);
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                       if(§§pop() === _loc8_)
                                       {
                                          if(!(_loc10_ && Boolean(_loc2_)))
                                          {
                                             §§push(2);
                                             if(_loc9_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          else
                                          {
                                             addr545:
                                             §§push(6);
                                             if(_loc10_ && Boolean(this))
                                             {
                                                addr870:
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN);
                                          if(!(_loc10_ && Boolean(param1)))
                                          {
                                             if(§§pop() === _loc8_)
                                             {
                                                if(_loc9_)
                                                {
                                                   §§push(3);
                                                   if(_loc10_ && Boolean(_loc2_))
                                                   {
                                                      addr687:
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr572);
                                                }
                                             }
                                             else
                                             {
                                                §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN_FRIENDS);
                                                if(_loc9_ || Boolean(_loc3_))
                                                {
                                                   if(§§pop() === _loc8_)
                                                   {
                                                      if(!(_loc10_ && Boolean(this)))
                                                      {
                                                         §§push(4);
                                                         if(_loc10_ && Boolean(_loc3_))
                                                         {
                                                            addr631:
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr745:
                                                         §§push(16);
                                                         if(_loc10_)
                                                         {
                                                            §§goto(addr814);
                                                         }
                                                         else
                                                         {
                                                            addr748:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_EDUCATION);
                                                      if(!(_loc10_ && Boolean(param1)))
                                                      {
                                                         if(§§pop() === _loc8_)
                                                         {
                                                            if(_loc9_ || Boolean(_loc2_))
                                                            {
                                                               §§push(5);
                                                               if(!(_loc9_ || Boolean(_loc3_)))
                                                               {
                                                                  §§goto(addr814);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr599);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICE);
                                                            if(_loc10_)
                                                            {
                                                            }
                                                            addr692:
                                                            if(§§pop() === _loc8_)
                                                            {
                                                               if(_loc9_)
                                                               {
                                                                  addr696:
                                                                  §§push(14);
                                                                  if(_loc9_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr784:
                                                                  §§push(18);
                                                                  if(!(_loc9_ || Boolean(_loc3_)))
                                                                  {
                                                                     addr831:
                                                                  }
                                                               }
                                                               addr792:
                                                            }
                                                            else
                                                            {
                                                               §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_EFFECTS);
                                                               if(_loc10_)
                                                               {
                                                               }
                                                               addr780:
                                                               if(§§pop() === _loc8_)
                                                               {
                                                                  if(!_loc10_)
                                                                  {
                                                                     §§goto(addr784);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr806:
                                                                     §§push(19);
                                                                     if(_loc9_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr814);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr870);
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PF2_COASTAL_BUILDINGS);
                                                                  if(_loc9_)
                                                                  {
                                                                     if(§§pop() === _loc8_)
                                                                     {
                                                                        if(!(_loc10_ && Boolean(this)))
                                                                        {
                                                                           §§goto(addr806);
                                                                        }
                                                                        else
                                                                        {
                                                                           addr845:
                                                                           §§push(21);
                                                                           if(!_loc10_)
                                                                           {
                                                                              §§goto(addr848);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr905:
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(QuestGFXIDLayerConstants.BIG_FEATURE_SUBLEVEL);
                                                                        if(!_loc10_)
                                                                        {
                                                                           if(§§pop() === _loc8_)
                                                                           {
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§push(20);
                                                                                 if(!(_loc10_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    §§goto(addr831);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr870);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr845);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(QuestGFXIDLayerConstants.BIG_FEATURE_MASTERY);
                                                                              if(_loc9_ || Boolean(_loc3_))
                                                                              {
                                                                                 addr841:
                                                                                 if(§§pop() === _loc8_)
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§goto(addr845);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr862:
                                                                                       §§push(22);
                                                                                       if(!(_loc10_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          §§goto(addr870);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(QuestGFXIDLayerConstants.FEATURE_NEEDS);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       addr853:
                                                                                       if(§§pop() === _loc8_)
                                                                                       {
                                                                                          if(!(_loc10_ && Boolean(_loc2_)))
                                                                                          {
                                                                                             §§goto(addr862);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(QuestGFXIDLayerConstants.FEATURE_PERMISSIONS);
                                                                                          if(_loc9_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       addr897:
                                                                                       §§push(24);
                                                                                       if(!(_loc10_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr905);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        addr895:
                                                                        if(§§pop() === _loc8_)
                                                                        {
                                                                           §§goto(addr897);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(25);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      if(§§pop() === _loc8_)
                                                      {
                                                         if(_loc9_ || Boolean(this))
                                                         {
                                                            §§push(23);
                                                            if(_loc9_ || Boolean(_loc3_))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr895);
                                                         §§push(QuestGFXIDLayerConstants.FEATURE_BALANCE);
                                                      }
                                                      §§goto(addr897);
                                                   }
                                                }
                                                addr709:
                                                if(§§pop() === _loc8_)
                                                {
                                                   if(!(_loc10_ && Boolean(param1)))
                                                   {
                                                      §§push(15);
                                                      if(!(_loc9_ || Boolean(_loc2_)))
                                                      {
                                                         §§goto(addr770);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr845);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(QuestGFXIDLayerConstants.BIG_FEATURE_CAPITALISTS);
                                                   if(_loc10_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr853);
                                                }
                                             }
                                          }
                                          addr641:
                                          if(§§pop() === _loc8_)
                                          {
                                             if(_loc9_)
                                             {
                                                addr645:
                                                §§push(11);
                                                if(_loc10_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr696);
                                             }
                                          }
                                          else
                                          {
                                             §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_BOOSTERPACKS);
                                             if(!(_loc10_ && Boolean(param1)))
                                             {
                                                addr658:
                                                if(§§pop() === _loc8_)
                                                {
                                                   if(_loc9_ || Boolean(_loc2_))
                                                   {
                                                      §§push(12);
                                                      if(_loc10_ && Boolean(_loc3_))
                                                      {
                                                         §§goto(addr770);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr696);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_CURSOR_MODE);
                                                   if(_loc10_)
                                                   {
                                                   }
                                                   §§goto(addr853);
                                                }
                                             }
                                             if(§§pop() === _loc8_)
                                             {
                                                if(_loc9_)
                                                {
                                                   addr684:
                                                   §§push(13);
                                                   if(_loc9_)
                                                   {
                                                      §§goto(addr687);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr792);
                                                   }
                                                }
                                                else
                                                {
                                                   addr762:
                                                   §§push(17);
                                                   if(!(_loc10_ && Boolean(this)))
                                                   {
                                                      §§goto(addr770);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr831);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_MANAGEMENT_LAYER);
                                                if(!_loc10_)
                                                {
                                                   §§goto(addr692);
                                                }
                                                §§goto(addr895);
                                             }
                                          }
                                       }
                                    }
                                    addr563:
                                    if(§§pop() === _loc8_)
                                    {
                                       if(_loc9_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr572);
                                       }
                                       else
                                       {
                                          §§goto(addr762);
                                       }
                                    }
                                    else
                                    {
                                       §§push(QuestGFXIDLayerConstants.CHARACTER_SARIKA_INTRODUCTION);
                                       if(_loc9_ || Boolean(_loc2_))
                                       {
                                          if(§§pop() === _loc8_)
                                          {
                                             if(!(_loc10_ && Boolean(this)))
                                             {
                                                §§goto(addr599);
                                             }
                                             else
                                             {
                                                §§goto(addr645);
                                             }
                                          }
                                          else
                                          {
                                             §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_GRADES);
                                             if(!_loc10_)
                                             {
                                                if(§§pop() === _loc8_)
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§push(9);
                                                      if(!_loc9_)
                                                      {
                                                         §§goto(addr814);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr684);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SUCCESS_CHANCE);
                                                   if(_loc9_)
                                                   {
                                                      if(§§pop() === _loc8_)
                                                      {
                                                         if(!_loc9_)
                                                         {
                                                            §§goto(addr684);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_DEVICES);
                                                         if(!(_loc10_ && Boolean(param1)))
                                                         {
                                                            §§goto(addr641);
                                                         }
                                                         §§goto(addr658);
                                                      }
                                                   }
                                                   §§goto(addr780);
                                                }
                                             }
                                             §§goto(addr709);
                                          }
                                       }
                                       §§goto(addr895);
                                    }
                                 }
                              }
                              if(§§pop() === _loc8_)
                              {
                                 if(_loc9_ || Boolean(this))
                                 {
                                    §§goto(addr745);
                                 }
                                 else
                                 {
                                    §§goto(addr845);
                                 }
                              }
                              else
                              {
                                 §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PRODUCTION_POINTS);
                                 if(!_loc10_)
                                 {
                                    if(§§pop() === _loc8_)
                                    {
                                       if(!(_loc10_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr762);
                                       }
                                       else
                                       {
                                          §§goto(addr862);
                                       }
                                    }
                                    else
                                    {
                                       §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PF2_BRIDGE);
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          §§goto(addr780);
                                       }
                                       §§goto(addr841);
                                    }
                                 }
                                 §§goto(addr853);
                              }
                           }
                           addr910:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(MiniLayerConstants.OPEN_MINI_TUTORIALREWARD);
                                 if(_loc9_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc9_)
                                    {
                                       addr190:
                                       _loc3_ = §§pop();
                                       addr189:
                                       if(_loc9_)
                                       {
                                          _loc4_ = param1.rewards;
                                          if(!(_loc10_ && Boolean(param1)))
                                          {
                                             break;
                                          }
                                          addr219:
                                          _loc5_.screen = _loc2_.taskConfig.gfxId;
                                          if(!(_loc10_ && Boolean(_loc2_)))
                                          {
                                             _loc5_.quest = true;
                                          }
                                          _loc4_ = _loc5_;
                                          if(_loc9_ || Boolean(this))
                                          {
                                             break;
                                          }
                                          addr271:
                                          _loc5_.quest = true;
                                          addr274:
                                          _loc4_ = _loc5_;
                                          if(!_loc10_)
                                          {
                                             break;
                                          }
                                          addr294:
                                          _loc5_.feature = FeatureScreenProxy.FEATURE_NEEDS;
                                          if(_loc9_)
                                          {
                                             addr300:
                                             _loc5_.quest = true;
                                          }
                                          _loc4_ = _loc5_;
                                          if(!_loc10_)
                                          {
                                             break;
                                          }
                                          addr327:
                                          _loc4_ = _loc5_;
                                          if(_loc9_)
                                          {
                                             break;
                                          }
                                          addr352:
                                          _loc5_.feature = FeatureScreenProxy.FEATURE_BALANCE;
                                          if(_loc9_)
                                          {
                                             _loc5_.quest = true;
                                          }
                                          _loc4_ = _loc5_;
                                       }
                                       break;
                                    }
                                 }
                                 _loc3_ = §§pop();
                                 if(_loc10_)
                                 {
                                 }
                                 break;
                              case 1:
                                 §§push(MiniLayerConstants.OPEN_MINI_INTRODUCTION);
                                 if(_loc9_)
                                 {
                                    §§goto(addr189);
                                 }
                                 §§goto(addr190);
                              case 2:
                              case 3:
                              case 4:
                              case 5:
                              case 6:
                              case 7:
                              case 8:
                                 §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc3_ = §§pop();
                                 if(_loc9_)
                                 {
                                 }
                                 §§goto(addr219);
                              case 9:
                              case 10:
                              case 11:
                              case 12:
                              case 13:
                              case 14:
                              case 15:
                              case 16:
                              case 17:
                              case 18:
                              case 19:
                              case 20:
                              case 21:
                                 §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc3_ = §§pop();
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                    _loc5_.feature = _loc2_.taskConfig.gfxId;
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr274);
                                 }
                                 §§goto(addr271);
                              case 22:
                                 §§push(ApplicationNotificationConstants.OPEN_FEATURESCREEN);
                                 if(_loc9_)
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc3_ = §§pop();
                                 if(!(_loc10_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr294);
                                 }
                                 §§goto(addr300);
                              case 23:
                                 §§push(ApplicationNotificationConstants.OPEN_FEATURESCREEN);
                                 if(!_loc10_)
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc3_ = §§pop();
                                 if(!_loc10_)
                                 {
                                    _loc5_.feature = FeatureScreenProxy.FEATURE_PERMISSIONS;
                                    if(!_loc10_)
                                    {
                                       _loc5_.quest = true;
                                    }
                                 }
                                 §§goto(addr327);
                              case 24:
                                 §§push(ApplicationNotificationConstants.OPEN_FEATURESCREEN);
                                 if(!(_loc10_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc3_ = §§pop();
                                 if(_loc10_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr352);
                           }
                           if(this._previousScreenTaskId != this._currentScreenTaskConfigId)
                           {
                              if(_loc9_)
                              {
                              }
                              addr939:
                              TweenMax.delayedCall(1,this.openScreenDelayed,[{
                                 "command":_loc3_,
                                 "feature":_loc4_
                              }]);
                           }
                           continue;
                        }
                        if(§§pop() === _loc8_)
                        {
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              §§goto(addr545);
                           }
                           §§goto(addr910);
                        }
                        else
                        {
                           §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICECHIEF);
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              §§goto(addr563);
                           }
                           §§goto(addr658);
                        }
                     }
                     §§push(10);
                     if(_loc9_)
                     {
                        §§goto(addr631);
                     }
                     else
                     {
                        §§goto(addr748);
                     }
                  }
                  this._previousScreenTaskId = this._currentScreenTaskConfigId;
                  if(_loc10_)
                  {
                     continue;
                  }
                  §§goto(addr939);
               }
               §§pop();
               if(_loc10_)
               {
               }
               §§goto(addr154);
            }
            §§goto(addr146);
            §§push(_loc2_.elementState == QuestSystemStateConst.ACTIVE);
         }
         §§goto(addr83);
      }
      
      private function openScreenDelayed(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            sendNotification(param1.command,param1.feature);
         }
      }
      
      public function activateVirtualTaskByLocaleId(param1:String) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestVirtualTaskVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.virtualTaskList;
         do
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  if(_loc2_.localeId == param1)
                  {
                     if(_loc6_)
                     {
                     }
                     break;
                  }
                  continue;
               }
               _loc2_.isActive = true;
            }
            return;
         }
         while(_loc5_ && Boolean(this));
         
      }
      
      private function get virtualTaskList() : Vector.<QuestVirtualTaskVo>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:Vector.<QuestVirtualTaskVo> = null;
         var _loc3_:QuestVirtualTaskVo = null;
         var _loc1_:Vector.<QuestVirtualTaskVo> = new Vector.<QuestVirtualTaskVo>();
         for each(_loc2_ in this._virtualTaskSolveDict)
         {
            if(!_loc8_)
            {
               var _loc6_:int = 0;
               if(_loc9_ || Boolean(_loc3_))
               {
                  for each(_loc3_ in _loc2_)
                  {
                     if(!_loc8_)
                     {
                        _loc1_.push(_loc3_);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function getQuestByID(param1:Number) : QuestPlayerVo
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         var _loc3_:QuestPlayerVo = null;
         var _loc4_:int = 0;
         var _loc5_:* = this._eventManager.questBook.quests;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!_loc6_)
            {
               if(!§§pop())
               {
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     if(_loc7_)
                     {
                        if(!_loc6_)
                        {
                           _loc4_ = 0;
                           if(!_loc6_)
                           {
                              _loc5_ = this._questManager.questBook.quests;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc5_,_loc4_));
                                 break loop0;
                              }
                              §§goto(addr111);
                           }
                        }
                        §§goto(addr117);
                     }
                     §§goto(addr116);
                  }
                  addr116:
                  addr117:
               }
               _loc2_ = §§nextvalue(_loc4_,_loc5_);
               if(!_loc6_)
               {
                  if(_loc2_.id == param1)
                  {
                     if(_loc7_)
                     {
                        return _loc2_;
                     }
                  }
               }
               continue;
               return null;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc4_,_loc5_);
               if(_loc7_ || Boolean(this))
               {
                  if(_loc3_.id != param1)
                  {
                     continue;
                  }
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     continue;
                  }
               }
               addr111:
               return _loc3_;
            }
            §§goto(addr115);
         }
      }
      
      public function getEventByID(param1:Number) : QuestPlayerVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._eventManager.questBook.quests;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_ && Boolean(_loc2_))
               {
                  break;
               }
               if(_loc2_.id == param1)
               {
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function getCurrentQuestByID(param1:Number) : QuestPlayerVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:QuestPlayerVo = null;
         var _loc3_:QuestPlayerVo = null;
         var _loc4_:int = 0;
         var _loc5_:* = this.currentQuests;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc4_,_loc5_);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     if(_loc2_.id == param1)
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           return _loc2_;
                        }
                     }
                  }
                  continue;
               }
               if(_loc6_ || Boolean(this))
               {
                  if(!_loc7_)
                  {
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        _loc4_ = 0;
                        if(_loc6_ || Boolean(_loc2_))
                        {
                        }
                        addr138:
                     }
                     return null;
                  }
                  _loc5_ = this._eventManager.questBook.quests;
                  while(true)
                  {
                     §§push(§§hasnext(_loc5_,_loc4_));
                     break loop0;
                  }
               }
               §§goto(addr138);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc4_,_loc5_);
               if(!(_loc7_ && Boolean(param1)))
               {
                  if(_loc3_.id == param1)
                  {
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        return _loc3_;
                     }
                  }
               }
               continue;
            }
            §§goto(addr137);
         }
      }
      
      public function get currentScreenQuestConfigId() : Number
      {
         return this._currentScreenQuestConfigId;
      }
      
      public function get currentScreenTaskConfigId() : Number
      {
         return this._currentScreenTaskConfigId;
      }
      
      public function get clickTasks() : Dictionary
      {
         return this._clickTasks;
      }
      
      public function getChallengeConfigByConfigId(param1:Number) : QuestChallengeConfigDTO
      {
         return this._eventManager.questBook.getChallengeConfigByCId(param1);
      }
      
      public function getQuestByChallengeCId(param1:Number) : QuestDTO
      {
         return this._eventManager.questBook.getQuestByConfigId(param1);
      }
      
      public function getChallengeIDByQuestIDAndState(param1:Number, param2:String) : Number
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:QuestChallengeDTO = null;
         var _loc3_:QuestPlayerVo = this.getQuestByID(param1);
         if(_loc8_ || Boolean(this))
         {
            if(_loc3_ == null)
            {
               if(!(_loc7_ && Boolean(param1)))
               {
                  §§push(-1);
                  if(!_loc7_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr51);
            }
         }
         addr51:
         for each(_loc4_ in _loc3_.challenges)
         {
            if(_loc4_.elementState == param2)
            {
               if(_loc8_ || Boolean(param1))
               {
                  return _loc4_.config.id;
               }
            }
         }
         0;
         return -1;
      }
      
      public function get bridgeRepairQuestActive() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IQuestPlayerVo = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._questManager.questBook.currentQuests;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  if(_loc1_.config.localizationIdentifier == "1960")
                  {
                     if(_loc5_)
                     {
                        §§push(_loc1_.state);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§push(QuestSystemStateConst.VALID);
                           if(!_loc4_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc4_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                 }
                                 addr90:
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(!_loc5_)
                                 {
                                    continue;
                                 }
                              }
                              §§pop();
                              if(_loc4_ && Boolean(_loc2_))
                              {
                                 continue;
                              }
                           }
                           addr87:
                           §§push(§§pop() == §§pop());
                           if(_loc5_)
                           {
                              §§goto(addr90);
                           }
                           break;
                        }
                        addr85:
                        §§goto(addr87);
                        §§push(QuestSystemStateConst.DONE);
                     }
                     §§push(true);
                     break;
                  }
                  continue;
               }
               §§goto(addr85);
               §§push(_loc1_.state);
            }
            return false;
         }
         return §§pop();
      }
      
      public function get getBridgeRepairQuestId() : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IQuestPlayerVo = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._questManager.questBook.currentQuests;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_)
               {
                  break;
               }
               if(_loc1_.config.localizationIdentifier == "1960")
               {
                  if(_loc5_)
                  {
                     §§push(_loc1_.state);
                     if(!_loc4_)
                     {
                        §§push(QuestSystemStateConst.VALID);
                        if(!_loc4_)
                        {
                           addr88:
                           §§push(§§pop() == §§pop());
                           if(_loc5_)
                           {
                              if(!§§pop())
                              {
                                 if(_loc5_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(_loc1_.state);
                                    }
                                    break;
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 break;
                              }
                           }
                           continue;
                        }
                        addr87:
                        §§goto(addr88);
                        §§push(§§pop() == §§pop());
                     }
                     §§goto(addr87);
                     §§push(QuestSystemStateConst.DONE);
                  }
                  break;
               }
            }
            return 0;
         }
         return _loc1_.id;
      }
      
      public function getActiveQuestByLocaleIdentifier(param1:String) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IQuestPlayerVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._questManager.questBook.currentQuests;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc6_)
               {
                  if(_loc2_.config.localizationIdentifier == param1)
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§push(_loc2_.state);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§push(QuestSystemStateConst.VALID);
                           if(_loc5_ || Boolean(param1))
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc5_)
                              {
                                 if(!§§pop())
                                 {
                                    if(!(_loc6_ && Boolean(param1)))
                                    {
                                       §§pop();
                                       if(_loc6_ && Boolean(_loc3_))
                                       {
                                          continue;
                                       }
                                    }
                                 }
                                 addr104:
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc6_)
                                 {
                                    continue;
                                 }
                              }
                              break;
                           }
                           addr101:
                           §§push(§§pop() == §§pop());
                           if(!_loc6_)
                           {
                              §§goto(addr104);
                           }
                           break;
                        }
                        addr99:
                        §§goto(addr101);
                        §§push(QuestSystemStateConst.DONE);
                     }
                     §§push(true);
                     break;
                  }
                  continue;
               }
               §§goto(addr99);
               §§push(_loc2_.state);
            }
            return false;
         }
         return §§pop();
      }
      
      public function getActiveQuestIdByLocaleIdentifier(param1:String) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IQuestPlayerVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._questManager.questBook.currentQuests;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  if(_loc2_.config.localizationIdentifier != param1)
                  {
                     continue;
                  }
                  if(!(_loc6_ || Boolean(this)))
                  {
                     continue;
                  }
                  §§push(_loc2_.state);
                  if(_loc6_ || Boolean(param1))
                  {
                     addr107:
                     §§push(QuestSystemStateConst.VALID);
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           §§pop();
                           if(!_loc5_)
                           {
                              §§push(_loc2_.state);
                           }
                        }
                        if(!§§pop())
                        {
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                        }
                        addr108:
                        if(§§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              break;
                           }
                        }
                        continue;
                        break;
                     }
                     §§goto(addr108);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr107);
                  §§push(QuestSystemStateConst.DONE);
               }
               break;
            }
            return 0;
         }
         return _loc2_.id;
      }
   }
}

