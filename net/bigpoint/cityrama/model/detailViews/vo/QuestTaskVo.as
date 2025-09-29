package net.bigpoint.cityrama.model.detailViews.vo
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.quest.QuestSystemTaskTargetTypeConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class QuestTaskVo
   {
      private static const DEPOSIT_TASK_NONE:String = "DEPOSIT_TASK_NONE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && QuestTaskVo))
      {
         DEPOSIT_TASK_NONE = "DEPOSIT_TASK_NONE";
      }
      
      private var _taskDTO:QuestTaskDTO;
      
      private var _questSubType:String;
      
      private var _questId:Number;
      
      private var _configQuestId:Number;
      
      private var _gfxId:int;
      
      private var _taskText:String;
      
      private var _finishedTaskText:String;
      
      private var _flavour:String;
      
      private var _isActive:Boolean;
      
      private var _isCompleted:Boolean;
      
      private var _isVirtual:Boolean;
      
      private var _isLocked:Boolean;
      
      private var _instantFinishCosts:Number = 0;
      
      private var _currentRealCurrency:Number = 0;
      
      private var _currentDepositStock:Number = 0;
      
      private var _depositGood:ConfigGoodDTO;
      
      private var _depositResource:ConfigResourceDTO;
      
      private var _linkParameter:Array;
      
      public function QuestTaskVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public function checkChanged(param1:QuestTaskVo) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this._isActive);
            if(_loc2_ || Boolean(param1))
            {
               §§push(param1.isActive);
               if(!_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(!§§pop());
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(_loc2_)
                        {
                           if(!§§pop())
                           {
                              if(_loc2_)
                              {
                                 §§pop();
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr113);
                              }
                              addr102:
                              §§push(param1.isCompleted);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc2_ || _loc3_)
                                 {
                                    addr86:
                                    §§push(!§§pop());
                                    if(_loc3_ && Boolean(param1))
                                    {
                                    }
                                 }
                                 addr110:
                                 §§pop();
                                 if(_loc2_)
                                 {
                                    addr113:
                                    §§push(this._taskText == param1.taskText);
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    addr133:
                                    §§push(§§pop());
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr158);
                                 }
                                 §§push(this._isLocked);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    addr156:
                                    addr158:
                                    §§push(§§pop() == §§pop());
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                    return §§pop();
                                    §§push(param1.isLocked);
                                 }
                              }
                              if(!§§pop())
                              {
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr110);
                                 }
                              }
                              §§goto(addr133);
                           }
                           §§push(§§pop());
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr102);
                           }
                           §§goto(addr113);
                        }
                     }
                  }
                  §§push(!§§pop());
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr156);
               }
               if(!§§pop())
               {
                  if(!_loc3_)
                  {
                     §§pop();
                     §§goto(addr110);
                  }
               }
            }
            §§goto(addr113);
            §§push(!§§pop());
         }
         §§push(this._isCompleted);
         if(_loc2_)
         {
            §§goto(addr102);
         }
         §§goto(addr86);
      }
      
      public function get depositedItemAmount() : Number
      {
         return this._taskDTO.currentValue;
      }
      
      public function get currentDepositStock() : Number
      {
         return this._currentDepositStock;
      }
      
      public function set currentDepositStock(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._currentDepositStock = param1;
         }
      }
      
      public function get currentRealCurrency() : Number
      {
         return this._currentRealCurrency;
      }
      
      public function set currentRealCurrency(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._currentRealCurrency = param1;
         }
      }
      
      public function set instantFinishCosts(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._instantFinishCosts = param1;
         }
      }
      
      public function get isDepositTask() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._depositGood == null);
            if(_loc2_ || _loc2_)
            {
               §§push(!§§pop());
               if(_loc1_ && _loc2_)
               {
               }
               addr58:
               §§pop();
            }
            §§goto(addr71);
         }
         §§push(this._depositResource == null);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr70);
         }
         addr71:
         if(!§§pop())
         {
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr58);
            }
            addr70:
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get gfxId() : int
      {
         return this._gfxId;
      }
      
      public function get taskText() : String
      {
         return this._taskText;
      }
      
      public function get flavour() : String
      {
         return this._flavour;
      }
      
      public function get isActive() : Boolean
      {
         return this._isActive;
      }
      
      public function get isCompleted() : Boolean
      {
         return this._isCompleted;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._isActive = param1;
         }
      }
      
      public function set isCompleted(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._isCompleted = param1;
         }
      }
      
      public function get isVirtual() : Boolean
      {
         return this._isVirtual;
      }
      
      public function get isLocked() : Boolean
      {
         return this._isLocked;
      }
      
      public function set isLocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._isLocked = param1;
         }
      }
      
      public function get isSkippable() : Boolean
      {
         return this._instantFinishCosts > 0;
      }
      
      public function set gfxId(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._gfxId = param1;
         }
      }
      
      public function set taskText(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._taskText = param1;
         }
      }
      
      public function set flavour(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._flavour = param1;
         }
      }
      
      public function set isVirtual(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._isVirtual = param1;
         }
      }
      
      public function get instantFinishCosts() : Number
      {
         return this._instantFinishCosts;
      }
      
      public function get neededItemDepositAmount() : Number
      {
         return this.taskDTO.taskConfig.questTaskTarget.target;
      }
      
      public function set depositGood(param1:ConfigGoodDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._depositGood = param1;
         }
      }
      
      public function set depositResource(param1:ConfigResourceDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._depositResource = param1;
         }
      }
      
      public function get configQuestTaskId() : Number
      {
         return this._taskDTO.configQuestTaskID;
      }
      
      public function get questSubType() : String
      {
         return this._questSubType;
      }
      
      public function set questSubType(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._questSubType = param1;
         }
      }
      
      public function get questId() : Number
      {
         return this._questId;
      }
      
      public function set questId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._questId = param1;
         }
      }
      
      public function get finishedTaskText() : String
      {
         return this._finishedTaskText;
      }
      
      public function set finishedTaskText(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._finishedTaskText = param1;
         }
      }
      
      public function set taskDTO(param1:QuestTaskDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._taskDTO = param1;
         }
      }
      
      public function get taskDTO() : QuestTaskDTO
      {
         return this._taskDTO;
      }
      
      public function set configQuestId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._configQuestId = param1;
         }
      }
      
      public function get configQuestId() : Number
      {
         return this._configQuestId;
      }
      
      public function get depositItemConfigId() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._depositGood);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  §§goto(addr70);
               }
               addr69:
               addr70:
               return _loc2_ || Boolean(this) ? this._depositGood : this._depositResource;
               §§push(§§pop().id);
            }
            §§push(§§pop().id);
            if(_loc2_ || _loc1_)
            {
               return §§pop();
            }
            §§goto(addr70);
         }
         §§push(this._depositResource);
         if(_loc2_ || _loc2_)
         {
            if(§§pop())
            {
               if(!_loc1_)
               {
                  §§goto(addr67);
               }
            }
            return NaN;
         }
         §§goto(addr69);
      }
      
      public function get depositBarTooltip() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._depositGood)
            {
               if(_loc1_ || _loc1_)
               {
                  §§push(LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.deposit.progress.tooltip",[this.depositItemName,LocaUtils.getThousendSeperatedNumber(this.currentDepositStock)]));
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr81);
            }
            if(this._depositResource)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            return "";
         }
         addr81:
         LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.deposit.resource.progress.tooltip",[this.depositItemName,LocaUtils.getThousendSeperatedNumber(this.currentDepositStock)]);
         return §§pop();
      }
      
      public function get depositButtonLabel() : String
      {
         return LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.deposit.button.label.capital");
      }
      
      public function get depositButtonTooltip() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._depositGood)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.deposit.button.tooltip"));
                  if(_loc2_)
                  {
                     return §§pop();
                  }
                  §§goto(addr63);
               }
            }
            §§goto(addr64);
         }
         if(this._depositResource)
         {
            if(!_loc1_)
            {
               addr63:
               return §§pop();
               §§push(LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.deposit.resource.button.tooltip"));
            }
         }
         addr64:
         return "";
      }
      
      public function get skipText() : String
      {
         return LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.skipText",[LocaUtils.getThousendSeperatedNumber(this.instantFinishCosts)]);
      }
      
      private function get depositItemName() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._depositGood)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§push(LocaUtils);
                  §§push("rcl.goods.goodname");
                  §§push("rcl.goods.goodname.");
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop() + this._depositGood.localeId);
                  }
                  return §§pop().getString(§§pop(),§§pop());
               }
            }
            else if(!this._depositResource)
            {
            }
            §§goto(addr215);
         }
         §§push(this._depositResource.type);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               §§push(ServerResConst.RESOURCE_REALCURRENCY);
               if(!(_loc3_ && _loc1_))
               {
                  §§push(_loc1_);
                  if(_loc2_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_)
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                              addr154:
                           }
                        }
                        else
                        {
                           addr180:
                           §§push(2);
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                        if(!(_loc3_ && _loc1_))
                        {
                           §§push(_loc1_);
                           if(_loc2_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§goto(addr180);
                                 }
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 addr198:
                                 §§push(_loc1_);
                              }
                           }
                           addr172:
                           if(§§pop() === §§pop())
                           {
                              if(_loc2_ || Boolean(this))
                              {
                                 §§goto(addr180);
                              }
                           }
                           else
                           {
                              §§goto(addr198);
                              §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                           }
                           addr200:
                           §§push(3);
                           if(_loc2_ || Boolean(this))
                           {
                              addr208:
                           }
                        }
                     }
                     addr213:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.realcurrency"));
                           if(_loc2_)
                           {
                              return §§pop();
                           }
                           break loop0;
                        case 1:
                           §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.virtualcurrency"));
                           if(_loc2_)
                           {
                              break loop0;
                           }
                           break;
                        case 2:
                           §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.productionpoints"));
                           if(!_loc3_)
                           {
                              return §§pop();
                           }
                           break;
                        case 3:
                           §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.educationpoints"));
                           if(_loc2_)
                           {
                              return §§pop();
                           }
                           break;
                        default:
                           addr215:
                           return "";
                     }
                  }
                  addr199:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr200);
                  }
                  else
                  {
                     §§push(4);
                  }
                  §§goto(addr213);
               }
               §§push(_loc1_);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr172);
               }
               §§goto(addr199);
            }
            §§push(1);
            if(!_loc3_)
            {
               §§goto(addr154);
            }
            else
            {
               §§goto(addr208);
            }
         }
         return §§pop();
      }
      
      public function get linkParameter() : Array
      {
         return this._linkParameter;
      }
      
      public function set linkParameter(param1:Array) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._linkParameter = param1;
         }
      }
      
      public function get depositType() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this._depositGood)
            {
               if(_loc1_)
               {
                  §§push(QuestSystemTaskTargetTypeConstants.GOOD);
                  if(_loc1_ || _loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr51);
            }
         }
         if(this._depositResource)
         {
            if(!_loc2_)
            {
               addr51:
               return §§pop();
               §§push(QuestSystemTaskTargetTypeConstants.RESOURCE);
            }
         }
         return "";
      }
      
      public function getTaskIconVo(param1:Boolean = false) : BriskDynaVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this.isCompleted);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(_loc3_ || _loc3_)
               {
               }
               addr52:
               §§push(!§§pop());
               if(!_loc4_)
               {
                  addr55:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        return new BriskDynaVo("gui_popups_questPopup","task_checkmark_grey");
                     }
                  }
                  §§push(this.isDepositTask);
               }
               if(!§§pop())
               {
                  §§push(§§findproperty(BriskDynaVo));
                  §§push("gui_popups_questPopup");
                  §§push("task");
                  if(_loc3_)
                  {
                     §§push(§§pop() + this.gfxId.toString());
                  }
                  return new §§pop().BriskDynaVo(§§pop(),§§pop());
               }
               if(!_loc4_)
               {
                  if(this._depositGood)
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr75);
                     }
                     else
                     {
                        var _loc2_:* = this._depositResource.type;
                        if(_loc3_ || param1)
                        {
                           §§push(ServerResConst.RESOURCE_REALCURRENCY);
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§push(0);
                                       if(!_loc3_)
                                       {
                                          addr225:
                                       }
                                    }
                                    else
                                    {
                                       addr222:
                                       §§push(2);
                                       if(_loc3_)
                                       {
                                          §§goto(addr225);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                    if(!_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(_loc3_ || param1)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc4_ && param1)
                                             {
                                                §§goto(addr222);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                             if(_loc4_)
                                             {
                                             }
                                             addr228:
                                             §§push(_loc2_);
                                          }
                                       }
                                       addr229:
                                       if(§§pop() === §§pop())
                                       {
                                          addr230:
                                          §§push(3);
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push(4);
                                       }
                                    }
                                 }
                                 addr245:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       return new BriskDynaVo("gui_popups_questPopup","task50016");
                                    case 1:
                                       return new BriskDynaVo("gui_popups_questPopup","task50014");
                                    case 2:
                                       return new BriskDynaVo("gui_popups_questPopup","task50030");
                                    case 3:
                                       return new BriskDynaVo("gui_popups_questPopup","task50035");
                                 }
                              }
                              addr214:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr222);
                                 }
                                 §§goto(addr245);
                              }
                              else
                              {
                                 §§goto(addr228);
                                 §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                              }
                              §§goto(addr230);
                           }
                           §§push(_loc2_);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr214);
                           }
                           §§goto(addr229);
                        }
                        §§push(1);
                        if(_loc4_ && _loc3_)
                        {
                        }
                        §§goto(addr245);
                        addr96:
                     }
                  }
                  return null;
                  addr249:
               }
               if(this._depositResource)
               {
                  §§goto(addr96);
               }
               §§goto(addr249);
            }
            if(§§pop())
            {
               if(!(_loc4_ && param1))
               {
                  §§pop();
                  if(_loc3_)
                  {
                  }
                  addr75:
                  §§push(§§findproperty(BriskDynaVo));
                  §§push("gui_popups_smallGoodIcons");
                  §§push("small_");
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(§§pop() + this._depositGood.gfxId);
                  }
                  return new §§pop().BriskDynaVo(§§pop(),§§pop());
               }
               §§goto(addr52);
            }
            §§goto(addr55);
         }
         §§push(param1);
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr52);
         }
         §§goto(addr55);
      }
   }
}

