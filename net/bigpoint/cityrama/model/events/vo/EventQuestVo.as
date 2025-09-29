package net.bigpoint.cityrama.model.events.vo
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestEventPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   
   public class EventQuestVo
   {
      private var _configDto:ConfigEventDTO;
      
      private var _quests:Vector.<QuestEventPlayerVo>;
      
      public function EventQuestVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr31);
         }
         this._quests = new Vector.<QuestEventPlayerVo>();
         addr31:
      }
      
      public function get currentState() : String
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:QuestPlayerVo = null;
         var _loc2_:QuestChallengeDTO = null;
         if(_loc7_)
         {
            if(this._quests.length == 0)
            {
               if(_loc7_)
               {
               }
            }
            var _loc3_:int = 0;
            var _loc4_:* = this._quests;
            while(true)
            {
               for each(_loc1_ in _loc4_)
               {
                  if(_loc8_)
                  {
                     return "";
                  }
                  if(_loc1_ != null)
                  {
                     §§push(_loc1_.state);
                     if(!_loc8_)
                     {
                        §§push(QuestSystemStateConst.VALID);
                        if(_loc7_ || Boolean(this))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc8_ && Boolean(_loc1_)))
                              {
                                 §§push(_loc1_.state);
                                 if(_loc7_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                           §§goto(addr160);
                        }
                     }
                     return §§pop();
                  }
                  if(!(_loc7_ || Boolean(_loc1_)))
                  {
                     §§goto(addr160);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc7_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                     var _loc5_:int = 0;
                     if(!_loc8_)
                     {
                        for each(_loc2_ in _loc1_.challenges)
                        {
                           if(!_loc8_)
                           {
                              if(_loc2_.elementState == QuestSystemStateConst.DONE)
                              {
                                 if(_loc7_)
                                 {
                                    return QuestSystemStateConst.DONE;
                                 }
                              }
                           }
                        }
                     }
                     if(_loc7_)
                     {
                        break;
                     }
                  }
               }
               return _loc1_.state;
            }
            addr160:
            §§push(_loc1_.state);
            if(!_loc8_)
            {
               §§push(QuestSystemStateConst.EXPIRED);
            }
            return §§pop();
            §§push(_loc1_.state);
         }
         return "";
      }
      
      public function get configDto() : ConfigEventDTO
      {
         return this._configDto;
      }
      
      public function set configDto(param1:ConfigEventDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._configDto = param1;
         }
      }
      
      public function get quests() : Vector.<QuestEventPlayerVo>
      {
         return this._quests;
      }
      
      public function set quests(param1:Vector.<QuestEventPlayerVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._quests = param1;
         }
      }
      
      public function get hasFinishedChallenge() : Boolean
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:QuestEventPlayerVo = null;
         var _loc2_:QuestChallengeDTO = null;
         for each(_loc1_ in this.quests)
         {
            if(!(_loc8_ && Boolean(_loc1_)))
            {
               if(_loc1_ != null)
               {
                  if(!_loc8_)
                  {
                     var _loc5_:int = 0;
                     if(!(_loc8_ && Boolean(_loc2_)))
                     {
                        var _loc6_:* = _loc1_.challenges;
                        loop1:
                        while(true)
                        {
                           for each(_loc2_ in _loc6_)
                           {
                              if(_loc8_ && Boolean(_loc2_))
                              {
                                 break loop1;
                              }
                              if(_loc2_.elementState == QuestSystemStateConst.DONE)
                              {
                                 if(_loc7_)
                                 {
                                    break loop1;
                                 }
                              }
                              continue loop1;
                           }
                        }
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      public function get currentChallenge() : QuestChallengeDTO
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:QuestEventPlayerVo = null;
         var _loc2_:QuestChallengeDTO = null;
         for each(_loc1_ in this.quests)
         {
            if(!_loc7_)
            {
               var _loc5_:int = 0;
               if(!_loc7_)
               {
                  var _loc6_:* = _loc1_.challenges;
                  loop1:
                  while(true)
                  {
                     for each(_loc2_ in _loc6_)
                     {
                        if(_loc7_)
                        {
                           break loop1;
                        }
                        if(_loc2_.elementState == QuestSystemStateConst.VALID)
                        {
                           if(_loc8_)
                           {
                              break loop1;
                           }
                        }
                        continue loop1;
                     }
                  }
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get currentActiveStage() : int
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.quests)
         {
            if(_loc8_)
            {
               if(_loc2_.state == QuestSystemStateConst.DONE)
               {
                  if(_loc8_)
                  {
                     return _loc2_.challenges.length;
                  }
               }
               var _loc6_:int = 0;
               if(!_loc9_)
               {
                  var _loc7_:* = _loc2_.challenges;
                  loop1:
                  while(true)
                  {
                     for each(_loc3_ in _loc7_)
                     {
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           §§push(_loc3_.elementState == QuestSystemStateConst.VALID);
                           if(_loc8_)
                           {
                              §§push(§§pop());
                              if(_loc8_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc8_ || Boolean(_loc3_))
                                    {
                                       §§pop();
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                       }
                                       addr146:
                                       if(_loc3_.elementState == QuestSystemStateConst.VALID)
                                       {
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             break loop1;
                                          }
                                       }
                                       continue loop1;
                                    }
                                    addr133:
                                    if(§§pop())
                                    {
                                       if(!_loc9_)
                                       {
                                          _loc1_++;
                                          if(_loc9_)
                                          {
                                          }
                                          break loop1;
                                       }
                                    }
                                    §§goto(addr146);
                                 }
                              }
                              addr112:
                              if(!§§pop())
                              {
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                    addr120:
                                    §§pop();
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc3_.elementState == QuestSystemStateConst.SUBMITTED);
                                    }
                                    §§goto(addr146);
                                 }
                              }
                              §§goto(addr133);
                           }
                           addr111:
                           §§goto(addr112);
                           §§push(§§pop());
                        }
                        §§push(_loc3_.elementState == QuestSystemStateConst.DONE);
                        if(_loc8_)
                        {
                           §§goto(addr111);
                        }
                        §§goto(addr120);
                     }
                  }
                  return _loc1_;
               }
            }
         }
         return _loc1_;
      }
      
      public function get currentRewardStage() : int
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:QuestEventPlayerVo = null;
         var _loc3_:QuestChallengeDTO = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:* = this.quests;
         while(true)
         {
            for each(_loc2_ in _loc5_)
            {
               if(_loc8_)
               {
                  if(_loc2_.state != QuestSystemStateConst.DONE)
                  {
                     §§push(0);
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        var _loc6_:* = §§pop();
                        if(_loc8_ || Boolean(_loc1_))
                        {
                           var _loc7_:* = _loc2_.challenges;
                           loop1:
                           while(true)
                           {
                              for each(_loc3_ in _loc7_)
                              {
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    _loc1_++;
                                    if(_loc9_)
                                    {
                                       break loop1;
                                    }
                                    if(_loc3_.elementState == QuestSystemStateConst.DONE)
                                    {
                                       if(!_loc9_)
                                       {
                                          break loop1;
                                       }
                                    }
                                 }
                                 continue loop1;
                              }
                           }
                           return _loc1_;
                        }
                        if(_loc9_)
                        {
                           continue;
                        }
                     }
                     break;
                  }
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     return _loc2_.challenges.length;
                  }
                  §§push(_loc1_);
                  break;
               }
            }
            return _loc1_;
         }
         return §§pop();
      }
      
      public function get numberOfChallenges() : int
      {
         return this.quests[0].challenges.length;
      }
   }
}

