package net.bigpoint.cityrama.model.server.vo.server
{
   import flash.utils.getTimer;
   import net.bigpoint.cityrama.constants.quest.QuestSystemCompositePatternSucksConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.server.interfaces.ILoggableObject;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestChallengeConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestTaskConfigDTO;
   
   public class AbstractQuestSystemDTO implements ILoggableObject
   {
      private var _elementState:String;
      
      protected var _downstreamQuestElement:Vector.<AbstractQuestSystemDTO>;
      
      private var _questRequirementvo:QuestRequirementDTO;
      
      private var _endTimeStamp:Number;
      
      private var _endTimeStampSetted:Number;
      
      private var _timeLeft:Number;
      
      public function AbstractQuestSystemDTO(param1:Object)
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:AbstractQuestSystemConfigDTO = null;
         var _loc3_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         if(_loc11_)
         {
            super();
            addr159:
            if(_loc11_)
            {
               §§push(this);
               if(_loc11_)
               {
                  §§goto(addr47);
               }
               addr47:
               if(param1 != null)
               {
                  §§push(String(param1.s));
               }
               §§pop()._elementState = §§pop();
               if(_loc11_ || Boolean(this))
               {
               }
               addr156:
               if(!param1.c)
               {
               }
               return;
               §§push("NEW");
            }
            loop0:
            for each(_loc4_ in param1.c.ds)
            {
               if(!(_loc12_ && _loc3_))
               {
                  _loc3_ = false;
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     if(_loc4_ == null)
                     {
                        continue;
                     }
                     if(_loc11_)
                     {
                     }
                     addr201:
                     _loc2_ = new QuestChallengeConfigDTO(_loc4_);
                     if(_loc11_ || Boolean(this))
                     {
                        addr231:
                        §§push(0);
                        if(_loc11_)
                        {
                           var _loc9_:* = §§pop();
                           if(!_loc12_)
                           {
                              var _loc10_:* = param1.ds;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc10_,_loc9_));
                                 if(!(_loc12_ && Boolean(this)))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc11_)
                                       {
                                          addr435:
                                          if(_loc11_)
                                          {
                                             if(_loc11_ || Boolean(this))
                                             {
                                             }
                                             addr357:
                                             §§push(0);
                                          }
                                          continue loop0;
                                       }
                                       addr434:
                                       §§goto(addr435);
                                    }
                                    else
                                    {
                                       _loc5_ = §§nextvalue(_loc9_,_loc10_);
                                       if(!_loc12_)
                                       {
                                          if(_loc4_.id == _loc5_.cid)
                                          {
                                             if(_loc11_)
                                             {
                                             }
                                             addr317:
                                             this._downstreamQuestElement.push(new QuestTaskDTO(_loc5_,_loc2_ as QuestTaskConfigDTO));
                                          }
                                          continue;
                                       }
                                       _loc3_ = true;
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          _loc5_.c = _loc4_;
                                          if(!(_loc12_ && Boolean(param1)))
                                          {
                                             if(_loc4_.t == QuestSystemTypeConstants.CHALLENGE)
                                             {
                                                if(_loc12_ && _loc3_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                if(_loc4_.t != QuestSystemTypeConstants.TASK)
                                                {
                                                   continue;
                                                }
                                                if(_loc12_ && Boolean(param1))
                                                {
                                                   continue;
                                                }
                                             }
                                          }
                                          this._downstreamQuestElement.push(new QuestChallengeDTO(_loc5_,_loc2_ as QuestChallengeConfigDTO));
                                          if(_loc11_ || _loc3_)
                                          {
                                          }
                                          continue;
                                       }
                                       §§goto(addr317);
                                    }
                                 }
                                 break;
                              }
                              loop2:
                              while(§§pop())
                              {
                                 _loc6_ = §§nextvalue(_loc9_,_loc10_);
                                 if(_loc6_.id == _loc2_.id)
                                 {
                                    if(_loc11_)
                                    {
                                       if(_loc6_.t == QuestSystemTypeConstants.CHALLENGE)
                                       {
                                          if(!_loc12_)
                                          {
                                             this._downstreamQuestElement.push(new QuestChallengeDTO(null,_loc2_ as QuestChallengeConfigDTO));
                                             if(_loc12_)
                                             {
                                             }
                                          }
                                       }
                                       else if(_loc6_.t == QuestSystemTypeConstants.TASK)
                                       {
                                          if(_loc11_ || _loc3_)
                                          {
                                          }
                                       }
                                    }
                                    this._downstreamQuestElement.push(new QuestTaskDTO(null,_loc2_ as QuestTaskConfigDTO));
                                 }
                                 while(true)
                                 {
                                    continue loop2;
                                 }
                              }
                              §§goto(addr434);
                           }
                           addr366:
                           _loc10_ = param1.c.ds;
                           §§goto(addr432);
                        }
                        _loc9_ = §§pop();
                        if(!(_loc12_ && _loc3_))
                        {
                           §§goto(addr366);
                        }
                        §§goto(addr435);
                     }
                     if(_loc3_)
                     {
                        continue;
                     }
                     if(!(_loc11_ || _loc3_))
                     {
                        continue;
                     }
                     §§goto(addr357);
                  }
               }
               if(_loc4_.t == QuestSystemTypeConstants.CHALLENGE)
               {
                  if(_loc11_)
                  {
                     §§goto(addr201);
                  }
                  else
                  {
                     addr226:
                     _loc2_ = new QuestTaskConfigDTO(_loc4_);
                  }
               }
               else if(_loc4_.t == QuestSystemTypeConstants.TASK)
               {
                  §§goto(addr226);
               }
               §§goto(addr231);
            }
            §§goto(addr47);
         }
         this._downstreamQuestElement = new Vector.<AbstractQuestSystemDTO>();
         if(_loc11_)
         {
            if(param1 != null)
            {
               if(!_loc12_)
               {
                  this.endTimeStamp = param1.et;
                  if(!(_loc12_ && _loc3_))
                  {
                     addr129:
                     §§push(param1.u == null);
                     if(_loc11_ || Boolean(this))
                     {
                        §§push(!§§pop());
                        if(!(_loc12_ && Boolean(this)))
                        {
                           §§push(§§pop());
                           if(_loc11_ || _loc3_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc12_)
                                 {
                                    §§pop();
                                    if(_loc12_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                           }
                           addr133:
                           if(§§pop())
                           {
                              if(!_loc12_)
                              {
                                 addr136:
                                 §§pop();
                                 if(_loc11_)
                                 {
                                    §§push(param1.u.et == QuestSystemCompositePatternSucksConstants.QUEST_REQUIREMENT);
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc12_)
                              {
                              }
                           }
                           §§goto(addr156);
                        }
                        addr132:
                        §§goto(addr133);
                        §§push(§§pop());
                     }
                     §§push(!§§pop());
                     if(!_loc12_)
                     {
                        §§goto(addr132);
                     }
                     §§goto(addr136);
                  }
                  §§goto(addr159);
               }
               this._questRequirementvo = new QuestRequirementDTO(param1.u);
               if(_loc11_)
               {
                  §§goto(addr47);
               }
               §§goto(addr159);
            }
            §§goto(addr47);
         }
         §§push(param1.u.et == null);
         if(_loc11_ || _loc3_)
         {
            §§goto(addr129);
         }
         §§goto(addr133);
      }
      
      public function get elementState() : String
      {
         return this._elementState;
      }
      
      public function set elementState(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._elementState = param1;
         }
      }
      
      public function get downstreamQuestElement() : Vector.<AbstractQuestSystemDTO>
      {
         return this._downstreamQuestElement;
      }
      
      public function log(param1:int, param2:int) : void
      {
      }
      
      public function get questRequirementvo() : QuestRequirementDTO
      {
         return this._questRequirementvo;
      }
      
      public function get endTimeStamp() : Number
      {
         return this._endTimeStamp;
      }
      
      public function set endTimeStamp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._endTimeStampSetted = getTimer();
            if(!(_loc2_ && Boolean(param1)))
            {
               this._endTimeStamp = param1;
            }
         }
      }
   }
}

