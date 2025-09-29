package net.bigpoint.cityrama.model.server.vo.server.player
{
   import flash.errors.IllegalOperationError;
   import flash.events.EventDispatcher;
   import net.bigpoint.cityrama.constants.quest.*;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.*;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.preloader.*;
   import net.bigpoint.cityrama.model.server.vo.server.AbstractQuestSystemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.*;
   import net.bigpoint.cityrama.model.server.vo.server.quest.*;
   
   public class QuestPlayerVo extends EventDispatcher implements IQuestPlayerVo
   {
      private static const _STATE:String = "_STATE";
      
      public static const DATA_CHANGED_EVENT:String = "DATA_CHANGED_EVENT";
      
      public static const _VIEWED:String = "_VIEWED";
      
      public static const _TASK:String = "_TASK";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _STATE = "_STATE";
         if(!(_loc2_ && _loc2_))
         {
            DATA_CHANGED_EVENT = "DATA_CHANGED_EVENT";
            if(!_loc2_)
            {
               _VIEWED = "_VIEWED";
               if(_loc2_)
               {
               }
            }
         }
         _TASK = "_TASK";
      }
      
      protected var _questDto:QuestDTO;
      
      private var _config:ConfigQuestDTO;
      
      protected var _propertiesBuilt:Boolean;
      
      private var _tasks:Vector.<QuestTaskDTO>;
      
      private var _rewards:Vector.<QuestRewardInfoVo>;
      
      public function QuestPlayerVo(param1:QuestDTO, param2:GameConfigProxy, param3:CvTagProxy, param4:PlayerProxy, param5:PlayfieldProxy)
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!(_loc7_ && Boolean(param1)))
         {
            super();
            if(_loc6_)
            {
               this._questDto = param1;
               if(_loc6_ || Boolean(param1))
               {
               }
            }
            this._config = this._questDto.config;
            if(_loc6_ || Boolean(param3))
            {
               this._tasks = new Vector.<QuestTaskDTO>();
               if(_loc7_ && Boolean(param1))
               {
               }
               §§goto(addr79);
            }
         }
         this.buildProperties(param2,param3,param4,param5);
         addr79:
      }
      
      protected function buildProperties(param1:GameConfigProxy, param2:CvTagProxy, param3:PlayerProxy, param4:PlayfieldProxy) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc5_:IQuestRewardDTO = null;
         var _loc6_:ConfigPlayfieldItemDTO = null;
         if(_loc12_ || Boolean(this))
         {
            if(this._propertiesBuilt)
            {
               if(_loc12_ || Boolean(param1))
               {
                  return;
               }
            }
            this._rewards = new Vector.<QuestRewardInfoVo>();
         }
         for each(_loc5_ in this.questDto.rewardList)
         {
            §§push(_loc5_.rewardType);
            if(!(_loc11_ && Boolean(param1)))
            {
               §§push(QuestSystemRewardTypeConstants.RESOURCE);
               if(_loc12_ || Boolean(param2))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc12_)
                     {
                        _loc5_.resourceConfig = param1.resources[_loc5_.rewardConfigID];
                        if(_loc11_)
                        {
                        }
                        addr215:
                        _loc5_.improvementConfig = param1.config.improvements[_loc5_.rewardConfigID];
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           addr230:
                           §§push(_loc5_.rewardType);
                           §§push(QuestSystemRewardTypeConstants.ASSIST);
                        }
                        _loc5_.assistConfig = param1.config.assists[_loc5_.rewardConfigID];
                        if(!_loc11_)
                        {
                           addr259:
                           this._rewards.push(new QuestRewardInfoVo(_loc5_));
                        }
                        continue;
                     }
                     addr194:
                     §§push(_loc5_.rewardType);
                     if(!(_loc11_ && Boolean(param2)))
                     {
                        addr203:
                        §§push(QuestSystemRewardTypeConstants.IMPROVEMENT);
                        if(_loc12_ || Boolean(param1))
                        {
                           addr212:
                           if(§§pop() == §§pop())
                           {
                              if(_loc12_)
                              {
                              }
                              §§goto(addr215);
                           }
                           §§goto(addr230);
                        }
                     }
                     §§goto(addr230);
                  }
                  §§push(_loc5_.rewardType);
                  if(_loc12_ || Boolean(param1))
                  {
                  }
                  addr141:
                  §§push(QuestSystemRewardTypeConstants.PERMISSION);
                  if(!(_loc11_ && Boolean(param1)))
                  {
                     addr150:
                     if(§§pop() == §§pop())
                     {
                        if(!_loc11_)
                        {
                           addr153:
                           var _loc9_:int = 0;
                           if(!_loc11_)
                           {
                              for each(_loc6_ in param1.getConfigPlayfieldItemsByPermissionId(_loc5_.rewardConfigID))
                              {
                                 if(!_loc6_.isUpgrade)
                                 {
                                    if(!(_loc11_ && Boolean(param2)))
                                    {
                                       _loc5_.configPlayfieldItem = _loc6_;
                                    }
                                 }
                              }
                           }
                           if(_loc11_ && Boolean(param1))
                           {
                           }
                           §§goto(addr215);
                        }
                        §§goto(addr259);
                     }
                     §§goto(addr194);
                  }
                  §§goto(addr212);
               }
               if(§§pop() == §§pop())
               {
                  if(_loc12_ || Boolean(param1))
                  {
                     §§goto(addr215);
                  }
               }
               §§goto(addr259);
            }
            §§push(QuestSystemRewardTypeConstants.GOOD);
            if(_loc12_ || Boolean(param2))
            {
               if(§§pop() == §§pop())
               {
                  if(_loc12_ || Boolean(param1))
                  {
                     _loc5_.goodConfig = param1.goods[_loc5_.rewardConfigID];
                     if(_loc11_)
                     {
                     }
                     §§goto(addr153);
                  }
                  §§goto(addr215);
               }
               §§push(_loc5_.rewardType);
               if(_loc12_ || Boolean(param2))
               {
                  §§goto(addr141);
               }
               §§goto(addr203);
            }
            §§goto(addr150);
         }
         if(_loc12_ || Boolean(param2))
         {
            this._propertiesBuilt = true;
         }
      }
      
      public function get type() : String
      {
         return this.config.questElementSubType;
      }
      
      public function get state() : String
      {
         return this.questDto.elementState;
      }
      
      public function set state(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.questDto.elementState = param1;
         }
      }
      
      public function get id() : int
      {
         return this.config.id;
      }
      
      public function get tasks() : Vector.<QuestTaskDTO>
      {
         return this._tasks;
      }
      
      private function buildUserTasks() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:QuestTaskDTO = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this._questDto.downstreamQuestElement)
         {
            if(_loc4_)
            {
               if(_loc1_)
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.modifyUserQuest(_loc1_);
                  }
               }
            }
         }
      }
      
      private function modifyUserQuest(param1:AbstractQuestSystemDTO) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:QuestTaskDTO = null;
         var _loc3_:AbstractQuestSystemDTO = null;
         var _loc4_:int = 0;
         var _loc5_:* = this._tasks;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc4_,_loc5_);
                  if(!_loc6_)
                  {
                     if(!(param1 is QuestTaskDTO))
                     {
                        continue;
                     }
                     if(_loc6_)
                     {
                        continue;
                     }
                     if(_loc2_.configQuestTaskID != (param1 as QuestTaskDTO).configQuestTaskID)
                     {
                        continue;
                     }
                     if(_loc7_)
                     {
                        _loc2_.currentValue = (param1 as QuestTaskDTO).currentValue;
                        if(_loc6_ && Boolean(_loc2_))
                        {
                           continue;
                        }
                     }
                  }
                  _loc2_.elementState = (param1 as QuestTaskDTO).elementState;
                  continue;
               }
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        _loc4_ = 0;
                        if(_loc6_)
                        {
                        }
                        addr138:
                     }
                     return;
                  }
                  _loc5_ = param1.downstreamQuestElement;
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
               if(!_loc6_)
               {
                  this.modifyUserQuest(_loc3_);
               }
               continue;
            }
            §§goto(addr137);
         }
      }
      
      public function get config() : ConfigQuestDTO
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.validate();
         }
         return this._config;
      }
      
      protected function validate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._questDto == null);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(_loc1_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop();
                        if(_loc1_ || Boolean(this))
                        {
                        }
                        §§goto(addr77);
                     }
                  }
                  addr58:
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     addr62:
                     §§pop();
                     if(_loc1_ || _loc1_)
                     {
                        §§goto(addr77);
                     }
                     addr77:
                     §§push(this._propertiesBuilt);
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr87);
                  }
               }
               addr87:
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     throw new Error("QuestVo Error data,config is null");
                  }
               }
               return;
            }
            §§goto(addr77);
            §§push(!§§pop());
         }
         §§push(this._config == null);
         if(!_loc2_)
         {
            §§goto(addr58);
         }
         §§goto(addr62);
      }
      
      public function get questDto() : QuestDTO
      {
         return this._questDto;
      }
      
      public function set questDto(param1:QuestDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._questDto = param1;
         }
      }
      
      public function get rewards() : Vector.<QuestRewardInfoVo>
      {
         return this._rewards;
      }
      
      public function set tasks(param1:Vector.<QuestTaskDTO>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._tasks = param1;
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         this.buildUserTasks();
         addr23:
      }
      
      public function get questGiverGfxId() : int
      {
         return this.questDto.config.questGiverGFXid;
      }
      
      public function get challenges() : Vector.<QuestChallengeDTO>
      {
         throw new IllegalOperationError("I am a quest and not an event !!");
      }
      
      public function set challenges(param1:Vector.<QuestChallengeDTO>) : void
      {
         throw new IllegalOperationError("I am a quest and not an event !!");
      }
      
      public function get lastUpdated() : Number
      {
         return this._questDto.lastUpdated;
      }
      
      public function set lastUpdated(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._questDto.lastUpdated = param1;
         }
      }
   }
}

