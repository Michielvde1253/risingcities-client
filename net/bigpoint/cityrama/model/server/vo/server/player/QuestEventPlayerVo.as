package net.bigpoint.cityrama.model.server.vo.server.player
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemRewardTypeConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.server.vo.server.AbstractQuestSystemConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestTaskConfigDTO;
   
   public class QuestEventPlayerVo extends QuestPlayerVo
   {
      private var _challenges:Vector.<QuestChallengeDTO>;
      
      private var gcP:GameConfigProxy;
      
      private var pP:PlayerProxy;
      
      private var pfP:PlayfieldProxy;
      
      public function QuestEventPlayerVo(param1:QuestDTO, param2:GameConfigProxy, param3:CvTagProxy, param4:PlayerProxy, param5:PlayfieldProxy)
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:QuestChallengeDTO = null;
         if(!(_loc9_ && Boolean(param1)))
         {
            _questDto = param1;
            if(_loc9_)
            {
            }
            §§goto(addr35);
         }
         this._challenges = new Vector.<QuestChallengeDTO>();
         addr35:
         for each(_loc6_ in param1.downstreamQuestElement)
         {
            if(_loc10_ || Boolean(param3))
            {
               this._challenges.push(_loc6_);
            }
         }
         if(!(_loc9_ && Boolean(param3)))
         {
            this.gcP = param2;
            if(!(_loc9_ && Boolean(param3)))
            {
               this.pP = param4;
               if(_loc9_ && Boolean(this))
               {
               }
               addr114:
               super(param1,param2,param3,param4,param5);
            }
            §§goto(addr121);
         }
         this.pfP = param5;
         if(_loc10_ || Boolean(this))
         {
            §§goto(addr114);
         }
         addr121:
      }
      
      override public function get tasks() : Vector.<QuestTaskDTO>
      {
         return null;
      }
      
      override public function set tasks(param1:Vector.<QuestTaskDTO>) : void
      {
      }
      
      override public function get challenges() : Vector.<QuestChallengeDTO>
      {
         return this._challenges;
      }
      
      override public function set challenges(param1:Vector.<QuestChallengeDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._challenges = param1;
            if(_loc2_)
            {
               _propertiesBuilt = false;
               if(_loc3_)
               {
               }
            }
            §§push(this.gcP == null);
            if(!_loc3_)
            {
               §§push(!§§pop());
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr74:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
               §§pop();
               if(!_loc3_)
               {
                  §§push(this.pP == null);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(!§§pop());
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            §§pop();
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr103);
         }
         §§push(this.pfP == null);
         if(_loc2_)
         {
            §§push(!§§pop());
         }
         addr100:
         if(§§pop())
         {
            if(!_loc3_)
            {
               addr103:
               this.buildProperties(this.gcP,null,this.pP,this.pfP);
            }
         }
      }
      
      override protected function buildProperties(param1:GameConfigProxy, param2:CvTagProxy, param3:PlayerProxy, param4:PlayfieldProxy) : void
      {
         var _loc17_:Boolean = true;
         var _loc18_:Boolean = false;
         var _loc5_:QuestChallengeDTO = null;
         var _loc6_:Boolean = false;
         var _loc7_:AbstractQuestSystemConfigDTO = null;
         var _loc8_:IQuestRewardDTO = null;
         var _loc9_:QuestTaskDTO = null;
         var _loc10_:ConfigPlayfieldItemDTO = null;
         if(!(_loc18_ && Boolean(param3)))
         {
            §§push(_propertiesBuilt);
            if(_loc17_ || Boolean(param1))
            {
               §§push(§§pop());
               if(!_loc18_)
               {
                  if(!§§pop())
                  {
                     if(!_loc18_)
                     {
                        §§pop();
                        §§goto(addr91);
                     }
                     §§goto(addr75);
                  }
               }
               if(!§§pop())
               {
                  if(_loc17_)
                  {
                     addr75:
                     §§pop();
                     if(!(_loc18_ && Boolean(this)))
                     {
                        §§push(this._challenges.length == 0);
                     }
                     §§goto(addr91);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc17_)
               {
                  addr91:
                  if(!(_loc18_ && Boolean(param2)))
                  {
                     §§push(this._challenges == null);
                     if(_loc17_ || Boolean(param1))
                     {
                        §§push(§§pop());
                     }
                  }
                  return;
               }
            }
         }
         loop0:
         for each(_loc5_ in this._challenges)
         {
            if(!(_loc18_ && Boolean(param1)))
            {
               _loc6_ = false;
               if(_loc18_ && Boolean(this))
               {
               }
               addr216:
               var _loc13_:* = 0;
               addr215:
               if(!(_loc18_ && Boolean(param3)))
               {
                  addr224:
                  var _loc14_:* = _loc5_.rewards;
                  loop1:
                  while(true)
                  {
                     §§push(§§hasnext(_loc14_,_loc13_));
                     addr411:
                     while(true)
                     {
                        if(!§§pop())
                        {
                           break loop1;
                        }
                        _loc8_ = §§nextvalue(_loc13_,_loc14_);
                        §§push(_loc8_.rewardType);
                        if(_loc17_ || Boolean(param3))
                        {
                           §§push(QuestSystemRewardTypeConstants.RESOURCE);
                           if(!(_loc18_ && Boolean(this)))
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc18_)
                                 {
                                    _loc8_.resourceConfig = param1.resources[_loc8_.rewardConfigID];
                                    if(_loc18_ && Boolean(param3))
                                    {
                                    }
                                    addr311:
                                    var _loc15_:int = 0;
                                    if(!(_loc18_ && Boolean(param3)))
                                    {
                                       for each(_loc10_ in param1.getConfigPlayfieldItemsByPermissionId(_loc8_.rewardConfigID))
                                       {
                                          if(!_loc10_.isUpgrade)
                                          {
                                             if(_loc17_)
                                             {
                                                _loc8_.configPlayfieldItem = _loc10_;
                                             }
                                          }
                                       }
                                    }
                                    if(!_loc18_)
                                    {
                                       addr347:
                                       §§push(_loc8_.rewardType);
                                       if(_loc17_ || Boolean(param3))
                                       {
                                          addr387:
                                          §§push(QuestSystemRewardTypeConstants.IMPROVEMENT);
                                          if(_loc17_)
                                          {
                                             addr360:
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc18_ && Boolean(this))
                                                {
                                                }
                                                addr402:
                                                _loc8_.assistConfig = param1.config.assists[_loc8_.rewardConfigID];
                                                continue;
                                             }
                                             addr383:
                                             §§push(_loc8_.rewardType);
                                          }
                                          if(§§pop() != §§pop())
                                          {
                                             continue;
                                          }
                                          if(!(_loc17_ || Boolean(param2)))
                                          {
                                             continue;
                                          }
                                          §§goto(addr402);
                                       }
                                       §§goto(addr387);
                                       §§push(QuestSystemRewardTypeConstants.ASSIST);
                                    }
                                    _loc8_.improvementConfig = param1.config.improvements[_loc8_.rewardConfigID];
                                    if(_loc18_ && Boolean(param3))
                                    {
                                       continue;
                                    }
                                    §§goto(addr383);
                                 }
                                 addr295:
                                 §§push(_loc8_.rewardType);
                                 if(_loc18_)
                                 {
                                 }
                                 §§goto(addr387);
                              }
                              §§push(_loc8_.rewardType);
                              if(!(_loc18_ && Boolean(param1)))
                              {
                                 §§push(QuestSystemRewardTypeConstants.GOOD);
                                 if(_loc18_)
                                 {
                                 }
                                 addr308:
                                 if(§§pop() == §§pop())
                                 {
                                    if(!_loc18_)
                                    {
                                       §§goto(addr311);
                                    }
                                    §§goto(addr383);
                                 }
                                 §§goto(addr347);
                              }
                           }
                           if(§§pop() == §§pop())
                           {
                              if(!_loc17_)
                              {
                                 continue;
                              }
                              _loc8_.goodConfig = param1.goods[_loc8_.rewardConfigID];
                              if(!_loc17_)
                              {
                                 continue;
                              }
                           }
                           §§goto(addr295);
                        }
                        §§push(QuestSystemRewardTypeConstants.PERMISSION);
                        if(!(_loc18_ && Boolean(param3)))
                        {
                           §§goto(addr308);
                        }
                        §§goto(addr360);
                        continue loop1;
                     }
                  }
               }
               continue;
            }
            §§push(0);
            if(_loc17_)
            {
               _loc13_ = §§pop();
               if(_loc17_ || Boolean(this))
               {
                  _loc14_ = _loc5_.config.downstreamQuestElements;
                  while(true)
                  {
                     §§push(§§hasnext(_loc14_,_loc13_));
                     if(_loc17_)
                     {
                        if(§§pop())
                        {
                           _loc7_ = §§nextvalue(_loc13_,_loc14_);
                           for each(_loc9_ in _loc5_.tasks)
                           {
                              if(_loc9_.configQuestTaskID == _loc7_.id)
                              {
                                 if(!_loc18_)
                                 {
                                    _loc6_ = true;
                                 }
                                 break;
                              }
                           }
                           if(!(_loc18_ && Boolean(param1)))
                           {
                              if(_loc7_)
                              {
                                 continue;
                              }
                              if(!_loc17_)
                              {
                                 continue;
                              }
                           }
                           _loc5_.tasks.push(new QuestTaskDTO(null,QuestTaskConfigDTO(_loc7_)));
                           continue;
                        }
                        if(_loc17_)
                        {
                           if(!_loc18_)
                           {
                              if(_loc18_ && Boolean(param1))
                              {
                                 continue loop0;
                              }
                              §§goto(addr215);
                           }
                        }
                        §§goto(addr224);
                     }
                     break;
                  }
                  §§goto(addr411);
               }
               §§goto(addr215);
            }
            §§goto(addr216);
         }
         if(_loc17_)
         {
            _propertiesBuilt = true;
         }
      }
      
      override protected function validate() : void
      {
      }
   }
}

