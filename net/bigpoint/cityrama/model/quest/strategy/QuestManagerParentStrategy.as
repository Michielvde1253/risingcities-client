package net.bigpoint.cityrama.model.quest.strategy
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.quest.vo.QuestBookVo;
   import net.bigpoint.cityrama.model.server.vo.server.AbstractQuestSystemConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.QuestCompleteCostVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestTaskConfigDTO;
   import org.puremvc.as3.interfaces.IFacade;
   
   public class QuestManagerParentStrategy implements IQuestManagerStrategy
   {
      protected var _facade:IFacade;
      
      protected var _questBook:QuestBookVo;
      
      protected var _cvTagProxy:CvTagProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      protected var _playerProxy:PlayerProxy;
      
      protected var _tempTasks:Vector.<QuestTaskDTO>;
      
      protected var _playfieldProxy:PlayfieldProxy;
      
      public function QuestManagerParentStrategy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function updateTask(param1:Number, param2:String, param3:Number, param4:Number, param5:QuestCompleteCostVo) : void
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc7_:QuestPlayerVo = null;
         var _loc8_:QuestTaskDTO = null;
         var _loc6_:* = false;
         for each(_loc7_ in this._questBook.quests)
         {
            §§push(_loc7_.id);
            if(!_loc13_)
            {
               §§push(§§pop() == param4);
               if(!_loc13_)
               {
                  if(!§§pop())
                  {
                     if(_loc14_)
                     {
                     }
                  }
                  addr56:
                  if(§§pop())
                  {
                     addr230:
                     if(!_loc13_)
                     {
                        §§push(0);
                     }
                     break;
                  }
                  if(!_loc6_)
                  {
                     continue;
                  }
                  §§goto(addr230);
               }
               §§pop();
               if(!_loc13_)
               {
                  §§push(param4 == 0);
                  if(_loc14_)
                  {
                  }
                  §§goto(addr56);
               }
               §§goto(addr230);
            }
            for each(_loc8_ in _loc7_.tasks)
            {
               if(_loc8_.taskConfig.id != param1)
               {
                  continue;
               }
               if(!_loc13_)
               {
                  if(_loc8_.currentValue != param3)
                  {
                     if(!(_loc13_ && Boolean(param2)))
                     {
                        _loc8_.currentValue = param3;
                        if(_loc14_ || Boolean(param3))
                        {
                           §§push(true);
                           if(_loc14_)
                           {
                              _loc6_ = §§pop();
                              if(_loc14_)
                              {
                              }
                           }
                           addr131:
                           if(§§pop())
                           {
                              if(_loc14_ || Boolean(param3))
                              {
                                 §§pop();
                                 if(_loc14_)
                                 {
                                    §§push(_loc8_.questCompleteCostVo == param5);
                                    if(_loc14_ || Boolean(param2))
                                    {
                                    }
                                    addr203:
                                    if(§§pop())
                                    {
                                       if(!(_loc13_ && Boolean(this)))
                                       {
                                          addr218:
                                          this._facade.sendNotification(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
                                       }
                                       break;
                                    }
                                    continue;
                                 }
                                 addr202:
                                 §§goto(addr203);
                                 §§push(_loc6_);
                              }
                              §§push(!§§pop());
                              if(_loc14_ || Boolean(param1))
                              {
                              }
                              §§goto(addr203);
                           }
                           if(§§pop())
                           {
                              if(_loc14_)
                              {
                                 _loc8_.questCompleteCostVo = param5;
                                 if(_loc13_ && Boolean(param3))
                                 {
                                 }
                              }
                              §§goto(addr202);
                           }
                        }
                        addr191:
                        §§push(true);
                        if(!_loc13_)
                        {
                           addr194:
                           _loc6_ = §§pop();
                           if(!(_loc13_ && Boolean(param2)))
                           {
                              §§goto(addr202);
                           }
                           §§goto(addr218);
                        }
                        §§goto(addr203);
                     }
                     if(_loc8_.elementState != param2)
                     {
                        if(_loc13_ && Boolean(param2))
                        {
                        }
                        §§goto(addr191);
                     }
                     §§goto(addr202);
                  }
                  §§push(param5 == null);
                  if(!(_loc13_ && Boolean(param2)))
                  {
                     §§push(!§§pop());
                     if(_loc14_ || Boolean(param3))
                     {
                        §§goto(addr131);
                     }
                     §§goto(addr203);
                  }
                  §§goto(addr194);
               }
               _loc8_.elementState = param2;
               if(_loc14_)
               {
                  §§goto(addr191);
               }
               §§goto(addr218);
            }
            §§goto(addr56);
         }
      }
      
      public function updateQuestState(param1:Number, param2:String, param3:Number, param4:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_)
         {
            §§push(param2);
            if(_loc6_)
            {
               addr50:
               §§push(QuestSystemStateConst.DELETED);
               if(!(_loc7_ && Boolean(param3)))
               {
                  addr51:
                  §§push(§§pop() == §§pop());
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc7_ && Boolean(param2)))
                        {
                           §§pop();
                           if(!_loc7_)
                           {
                              §§push(param2);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        §§push(this._questBook);
                        if(!_loc7_)
                        {
                           §§push(param1);
                           if(!(_loc7_ && Boolean(param2)))
                           {
                              §§pop().deleteQuestById(§§pop());
                              if(!_loc7_)
                              {
                                 this._facade.sendNotification(ApplicationNotificationConstants.QUEST_DELETED);
                                 if(_loc7_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              addr89:
                              §§pop().updateQuestStateById(§§pop(),param2,param3);
                           }
                        }
                        else
                        {
                           addr86:
                           §§push(param1);
                           if(!_loc7_)
                           {
                              §§goto(addr89);
                           }
                        }
                        addr95:
                        var _loc5_:QuestPlayerVo = §§pop().getQuestsById(§§pop());
                        if(_loc6_)
                        {
                           §§push(param4);
                           if(_loc6_)
                           {
                              §§push(!§§pop());
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 §§push(§§pop());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc7_)
                                       {
                                          §§pop();
                                          if(_loc6_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr218);
                                       }
                                       §§goto(addr201);
                                    }
                                 }
                                 addr153:
                                 if(§§pop())
                                 {
                                    if(_loc6_)
                                    {
                                       §§pop();
                                       if(!_loc7_)
                                       {
                                          §§push(param2);
                                          if(_loc6_ || Boolean(param2))
                                          {
                                             §§push(QuestSystemStateConst.DONE);
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop() == §§pop());
                                                if(_loc7_)
                                                {
                                                }
                                                §§goto(addr201);
                                             }
                                          }
                                          §§goto(addr217);
                                       }
                                       addr181:
                                       §§push(_loc5_.questDto.rewardList.length == 0);
                                       if(_loc6_ || Boolean(param1))
                                       {
                                          §§goto(addr201);
                                       }
                                    }
                                    §§goto(addr201);
                                 }
                              }
                              addr150:
                              §§push(§§pop());
                              if(_loc6_)
                              {
                                 §§goto(addr153);
                              }
                              §§goto(addr175);
                           }
                           addr175:
                           if(§§pop())
                           {
                              if(!_loc7_)
                              {
                                 addr178:
                                 §§pop();
                                 if(_loc6_)
                                 {
                                    §§goto(addr181);
                                 }
                                 §§goto(addr213);
                              }
                              §§goto(addr201);
                           }
                           addr201:
                           if(!§§pop())
                           {
                              if(_loc6_)
                              {
                                 this._facade.sendNotification(ApplicationNotificationConstants.QUEST_REWARD_OPEN,_loc5_);
                                 if(_loc7_)
                                 {
                                 }
                              }
                              addr213:
                           }
                           else
                           {
                              addr217:
                              if(param2 == QuestSystemStateConst.DONE)
                              {
                              }
                           }
                           addr218:
                           return;
                           §§push(§§pop());
                        }
                        §§push(_loc5_ == null);
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(!§§pop());
                           if(!_loc7_)
                           {
                              §§goto(addr150);
                           }
                        }
                        §§goto(addr178);
                     }
                  }
                  else
                  {
                     §§push(this._questBook);
                     if(_loc6_ || Boolean(param2))
                     {
                        §§goto(addr86);
                     }
                  }
                  §§goto(addr95);
                  §§push(param1);
               }
               §§goto(addr51);
               §§push(§§pop() == §§pop());
            }
            §§goto(addr50);
            §§push(QuestSystemStateConst.CANCELLED);
         }
         §§goto(addr51);
         §§push(this._questBook);
      }
      
      public function set questBook(param1:QuestBookVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._questBook = param1;
         }
      }
      
      public function get questBook() : QuestBookVo
      {
         return this._questBook;
      }
      
      public function addQuest(param1:QuestDTO) : IQuestPlayerVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:AbstractQuestSystemConfigDTO = null;
         var _loc2_:QuestPlayerVo = new QuestPlayerVo(param1,this.gameConfigProxy,this.cvTagProxy,this.playerProxy,this.playfieldProxy);
         if(!(_loc7_ && Boolean(param1)))
         {
            if(_loc2_.tasks.length < _loc2_.config.downstreamQuestElements.length)
            {
               if(_loc6_ || Boolean(_loc3_))
               {
               }
               addr64:
               for each(_loc3_ in _loc2_.config.downstreamQuestElements)
               {
                  if(!_loc7_)
                  {
                     this.gatherDownStreamElementsRecursive(_loc3_);
                  }
               }
               if(_loc6_)
               {
                  _loc2_.tasks = this._tempTasks;
                  if(_loc6_)
                  {
                  }
                  §§goto(addr114);
               }
               §§goto(addr108);
            }
            this._questBook.add(_loc2_);
            if(!_loc7_)
            {
               addr108:
               this._facade.sendNotification(ApplicationNotificationConstants.QUEST_NEW_ADDED,_loc2_);
               §§goto(addr114);
            }
            addr114:
            return _loc2_;
         }
         this._tempTasks = new Vector.<QuestTaskDTO>();
         §§goto(addr64);
      }
      
      private function gatherDownStreamElementsRecursive(param1:AbstractQuestSystemConfigDTO) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:AbstractQuestSystemConfigDTO = null;
         if(_loc6_)
         {
            this._tempTasks.push(new QuestTaskDTO(null,param1 as QuestTaskConfigDTO));
            if(_loc6_)
            {
               if(param1.downstreamQuestElements.length != 0)
               {
               }
               §§goto(addr76);
            }
         }
         var _loc3_:int = 0;
         for each(_loc2_ in param1.downstreamQuestElements)
         {
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               this.gatherDownStreamElementsRecursive(_loc2_);
            }
         }
         addr76:
      }
      
      public function prepare(param1:IFacade, param2:GameConfigProxy, param3:CvTagProxy, param4:PlayerProxy, param5:PlayfieldProxy) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            this._facade = param1;
            if(!(_loc7_ && Boolean(param1)))
            {
               this._gameConfigProxy = param2;
               if(_loc7_)
               {
               }
            }
            §§goto(addr59);
         }
         this._cvTagProxy = param3;
         if(_loc6_ || Boolean(this))
         {
            this._playerProxy = param4;
            if(!_loc7_)
            {
               §§goto(addr59);
            }
         }
         addr59:
         this._playfieldProxy = param5;
      }
      
      protected function get facade() : IFacade
      {
         return this._facade;
      }
      
      protected function get cvTagProxy() : CvTagProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._cvTagProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this._cvTagProxy = this.facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
                  }
               }
            }
            §§goto(addr52);
         }
         addr52:
         this._cvTagProxy;
         return §§pop();
      }
      
      protected function get gameConfigProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._gameConfigProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._gameConfigProxy = this._facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr52);
         }
         addr52:
         this._gameConfigProxy;
         return §§pop();
      }
      
      protected function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._playerProxy);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr49:
               §§push(this._playerProxy);
            }
            return §§pop();
         }
         this._playerProxy = this._facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         §§goto(addr49);
      }
      
      protected function get playfieldProxy() : PlayfieldProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._playfieldProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr40:
               §§push(this._playfieldProxy);
            }
            return §§pop();
         }
         this._playfieldProxy = this._facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         §§goto(addr40);
      }
   }
}

