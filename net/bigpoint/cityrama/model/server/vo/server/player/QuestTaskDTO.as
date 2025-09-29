package net.bigpoint.cityrama.model.server.vo.server.player
{
   import net.bigpoint.cityrama.constants.quest.QuestSystemCompositePatternSucksConstants;
   import net.bigpoint.cityrama.model.server.vo.server.AbstractQuestSystemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.QuestCompleteCostVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.interfaces.IQuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.QuestTaskConfigDTO;
   
   public class QuestTaskDTO extends AbstractQuestSystemDTO implements IQuestTaskDTO
   {
      private var _currentValue:uint;
      
      private var _taskConfig:QuestTaskConfigDTO;
      
      private var _questCompleteCostVo:QuestCompleteCostVo;
      
      public function QuestTaskDTO(param1:Object, param2:QuestTaskConfigDTO = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(param1);
            if(_loc4_ || _loc3_)
            {
               §§push(this);
               if(!(_loc3_ && Boolean(this)))
               {
                  addr56:
                  if(param1 != null)
                  {
                     §§push(uint(param1.v));
                  }
                  §§pop()._currentValue = §§pop();
                  if(_loc4_ || _loc3_)
                  {
                     §§push(!param2);
                     if(!_loc3_)
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§pop();
                                 if(_loc4_ || Boolean(param2))
                                 {
                                    §§push(param1 == null);
                                    if(_loc4_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc3_ && Boolean(param1))
                                       {
                                       }
                                       addr184:
                                       §§push(!§§pop());
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr192:
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                                addr203:
                                                §§pop();
                                                addr220:
                                                if(!_loc3_)
                                                {
                                                   addr206:
                                                   §§push(param1.u.et == QuestSystemCompositePatternSucksConstants.COST);
                                                }
                                                this._questCompleteCostVo = new QuestCompleteCostVo(param1.u);
                                             }
                                          }
                                       }
                                       addr212:
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && Boolean(param2)))
                                          {
                                             §§goto(addr220);
                                          }
                                       }
                                    }
                                 }
                                 addr120:
                                 this._taskConfig = new QuestTaskConfigDTO(param1.c);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr174:
                              §§pop();
                              if(_loc4_)
                              {
                              }
                           }
                           if(§§pop())
                           {
                              if(!(_loc3_ && Boolean(param2)))
                              {
                                 §§goto(addr120);
                              }
                              §§goto(addr206);
                           }
                           else
                           {
                              this._taskConfig = param2;
                              if(_loc3_ && Boolean(param1))
                              {
                              }
                           }
                        }
                        addr166:
                        if(§§pop())
                        {
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr174);
                           }
                           §§goto(addr212);
                        }
                        §§goto(addr192);
                     }
                     addr150:
                     §§push(!§§pop());
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(param1))
                        {
                           §§goto(addr166);
                        }
                     }
                     §§goto(addr192);
                  }
                  if(param1 != null)
                  {
                     if(!_loc3_)
                     {
                        §§push(param1.u == null);
                        if(_loc4_)
                        {
                           §§goto(addr150);
                        }
                        §§goto(addr203);
                     }
                     §§goto(addr206);
                  }
               }
               §§push(0);
               if(_loc4_ || _loc3_)
               {
               }
               §§goto(addr56);
            }
            §§push(param1.u.et == null);
            if(_loc3_)
            {
            }
            §§goto(addr184);
         }
      }
      
      public function get currentValue() : uint
      {
         return this._currentValue;
      }
      
      public function get configQuestTaskID() : uint
      {
         return this._taskConfig.id;
      }
      
      public function get taskConfig() : QuestTaskConfigDTO
      {
         return this._taskConfig;
      }
      
      public function set currentValue(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._currentValue = param1;
         }
      }
      
      public function get questCompleteCostVo() : QuestCompleteCostVo
      {
         return this._questCompleteCostVo;
      }
      
      public function set questCompleteCostVo(param1:QuestCompleteCostVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._questCompleteCostVo = param1;
         }
      }
   }
}

