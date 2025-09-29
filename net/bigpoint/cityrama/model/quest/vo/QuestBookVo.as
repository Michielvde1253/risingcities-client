package net.bigpoint.cityrama.model.quest.vo
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestChallengeConfigDTO;
   
   public class QuestBookVo
   {
      private var _quests:Vector.<IQuestPlayerVo>;
      
      private var _type:String;
      
      public function QuestBookVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr31);
         }
         this._quests = new Vector.<IQuestPlayerVo>();
         addr31:
      }
      
      public function add(param1:QuestPlayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._quests.push(param1);
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         if(!this._type)
         {
            if(_loc2_)
            {
               §§goto(addr26);
            }
         }
         addr26:
         this._type = param1.type;
      }
      
      public function get quests() : Vector.<IQuestPlayerVo>
      {
         return this._quests;
      }
      
      public function get currentQuests() : Vector.<IQuestPlayerVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         var _loc1_:Vector.<IQuestPlayerVo> = new Vector.<IQuestPlayerVo>();
         var _loc3_:int = 0;
         for each(_loc2_ in this._quests)
         {
            if(_loc5_)
            {
               continue;
            }
            §§push(_loc2_.state);
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               §§push(QuestSystemStateConst.ACTIVE);
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        addr111:
                        if(!§§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§pop();
                              addr135:
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 §§push(_loc2_.state);
                                 if(_loc6_)
                                 {
                                    §§push(QuestSystemStateConst.DONE);
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr139:
                                    §§push(§§pop() == §§pop());
                                 }
                              }
                              §§push(_loc2_.state);
                           }
                        }
                        §§push(§§pop());
                     }
                     if(!§§pop())
                     {
                        if(!(_loc5_ && Boolean(this)))
                        {
                           addr120:
                           §§pop();
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              continue;
                           }
                           §§goto(addr135);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        _loc1_.push(_loc2_);
                     }
                  }
                  continue;
               }
               §§push(§§pop() == §§pop());
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§goto(addr111);
               }
               §§goto(addr120);
            }
            §§goto(addr139);
            §§push(QuestSystemStateConst.VALID);
         }
         return _loc1_;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function getTaskByElementSubType(param1:String) : Vector.<QuestTaskDTO>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:QuestPlayerVo = null;
         var _loc4_:QuestTaskDTO = null;
         var _loc2_:Vector.<QuestTaskDTO> = new Vector.<QuestTaskDTO>();
         for each(_loc3_ in this.quests)
         {
            if(_loc10_)
            {
               var _loc7_:int = 0;
               if(!_loc9_)
               {
                  for each(_loc4_ in _loc3_.tasks)
                  {
                     if(_loc4_.taskConfig.questElementSubType == param1)
                     {
                        if(_loc10_)
                        {
                           _loc2_.push(_loc4_);
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function updateQuestStateById(param1:Number, param2:String, param3:Number) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:QuestPlayerVo = null;
         for each(_loc4_ in this.quests)
         {
            if(_loc4_.id == param1)
            {
               if(_loc8_)
               {
                  _loc4_.state = param2;
                  if(!_loc7_)
                  {
                     _loc4_.questDto.endTimeStamp = param3;
                  }
               }
            }
         }
      }
      
      public function deleteQuestById(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         for each(_loc2_ in this.quests)
         {
            if(!_loc5_)
            {
               if(_loc2_.id != param1)
               {
                  continue;
               }
               if(_loc5_ && Boolean(param1))
               {
                  continue;
               }
            }
            this.quests.splice(this.quests.indexOf(_loc2_),1);
         }
      }
      
      public function getQuestsById(param1:Number) : QuestPlayerVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.quests;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc6_)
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
      
      public function getChallengeConfigByCId(param1:Number) : QuestChallengeConfigDTO
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         for each(_loc2_ in this.quests)
         {
            if(_loc8_)
            {
               var _loc6_:int = 0;
               if(_loc8_)
               {
                  var _loc7_:* = _loc2_.challenges;
                  loop1:
                  while(true)
                  {
                     for each(_loc3_ in _loc7_)
                     {
                        if(!_loc9_)
                        {
                           §§push(_loc3_.config);
                           if(!_loc8_)
                           {
                              break loop1;
                           }
                           if(§§pop().id == param1)
                           {
                              if(!(_loc9_ && Boolean(param1)))
                              {
                                 §§push(_loc3_.config);
                                 break loop1;
                              }
                           }
                        }
                        continue loop1;
                     }
                  }
                  return §§pop();
               }
            }
         }
         return null;
      }
      
      public function getParentQuestConfigIdByTaskConfigId(param1:Number) : Number
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:QuestPlayerVo = null;
         var _loc3_:QuestTaskDTO = null;
         for each(_loc2_ in this.quests)
         {
            if(_loc9_)
            {
               var _loc6_:int = 0;
               if(_loc9_ || Boolean(_loc2_))
               {
                  var _loc7_:* = _loc2_.tasks;
                  loop1:
                  while(true)
                  {
                     for each(_loc3_ in _loc7_)
                     {
                        if(_loc8_ && Boolean(_loc2_))
                        {
                           break loop1;
                        }
                        if(_loc3_.taskConfig.id == param1)
                        {
                           if(_loc9_ || Boolean(_loc3_))
                           {
                              break loop1;
                           }
                        }
                        continue loop1;
                     }
                  }
                  return _loc2_.config.id;
               }
            }
         }
         return 0;
      }
      
      public function getQuestByConfigId(param1:Number) : QuestDTO
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         for each(_loc2_ in this.quests)
         {
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               var _loc6_:int = 0;
               if(_loc8_ || Boolean(param1))
               {
                  for each(_loc3_ in _loc2_.challenges)
                  {
                     if(!_loc9_)
                     {
                        if(_loc3_.config.id == param1)
                        {
                           if(_loc8_)
                           {
                              return _loc2_.questDto;
                           }
                        }
                     }
                  }
               }
            }
         }
         return null;
      }
   }
}

