package net.bigpoint.cityrama.model.construction
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   
   public class ConstructionLayerStepVo
   {
      public static var STATE_AVAILABLE:String = "STATE_AVAILABLE";
      
      public static var STATE_RUNNING:String = "STATE_RUNNING";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && ConstructionLayerStepVo))
      {
         STATE_AVAILABLE = "STATE_AVAILABLE";
         if(_loc1_)
         {
            STATE_RUNNING = "STATE_RUNNING";
            if(_loc1_)
            {
            }
         }
         §§goto(addr42);
      }
      
      public static var STATE_DONE:String = "STATE_DONE";
      
      if(_loc1_)
      {
         §§goto(addr42);
      }
      addr42:
      
      public static var STATE_UNAVAILABLE:String = "STATE_UNAVAILABLE";
      
      private var _state:String;
      
      private var _configOutput:ConfigOutputDTO;
      
      private var _currentStock:int;
      
      private var _phaseID:Number;
      
      private var _runningPhase:PhaseDTO;
      
      private var _currentTime:Number;
      
      private var _duration:int;
      
      private var _instantFinishCost:Number = 0;
      
      private var _rcStock:Number;
      
      private var _isUpgrade:Boolean;
      
      private var _stepIndex:int;
      
      private var _numIndices:int;
      
      private var _displayInstantButton:Boolean = true;
      
      public function ConstructionLayerStepVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function set state(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._state = param1;
         }
      }
      
      public function set configOutput(param1:ConfigOutputDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._configOutput = param1;
         }
      }
      
      public function get configOutput() : ConfigOutputDTO
      {
         return this._configOutput;
      }
      
      public function get icon() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._state == STATE_DONE)
            {
               if(_loc3_ && _loc3_)
               {
                  var _loc1_:* = this._configOutput.resourceConfig.type;
                  if(_loc2_)
                  {
                     §§push(ServerResConst.RESOURCE_REALCURRENCY);
                     if(_loc2_ || _loc3_)
                     {
                        §§push(_loc1_);
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(0);
                                 if(_loc3_)
                                 {
                                    addr253:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(_loc1_);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc2_ || _loc3_)
                                       {
                                          §§push(1);
                                          if(_loc3_)
                                          {
                                             §§goto(addr253);
                                          }
                                       }
                                       else
                                       {
                                          addr225:
                                          §§push(2);
                                          if(_loc2_ || _loc2_)
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    §§goto(addr258);
                                 }
                              }
                              addr243:
                              if(§§pop() !== _loc1_)
                              {
                                 §§push(4);
                              }
                           }
                           §§goto(addr258);
                        }
                        addr217:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr225);
                           }
                           §§goto(addr258);
                        }
                        else
                        {
                           §§goto(addr243);
                           §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                        }
                     }
                     §§push(_loc1_);
                     if(!_loc3_)
                     {
                        §§goto(addr217);
                     }
                     §§goto(addr243);
                  }
                  addr87:
                  §§push(3);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr253);
                  }
                  addr258:
                  switch(§§pop())
                  {
                     case 0:
                        §§push("task50016");
                        if(_loc2_)
                        {
                           return §§pop();
                        }
                        §§goto(addr104);
                        break;
                     case 1:
                        §§push("task50014");
                        if(_loc2_)
                        {
                           addr104:
                           return §§pop();
                        }
                        break;
                     case 2:
                        §§push("task50030");
                        if(!_loc3_)
                        {
                           return §§pop();
                        }
                        break;
                     case 3:
                        §§push("task50035");
                        if(_loc2_)
                        {
                           break;
                        }
                        §§goto(addr261);
                  }
                  return §§pop();
                  addr87:
               }
            }
            else
            {
               §§push(this._configOutput);
               if(_loc2_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this._configOutput);
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           if(§§pop().goodConfig)
                           {
                              if(_loc2_)
                              {
                                 §§push("small_");
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    addr75:
                                    return §§pop() + this._configOutput.goodConfig.gfxId;
                                 }
                              }
                           }
                           §§push(this._configOutput);
                        }
                     }
                     §§goto(addr87);
                  }
               }
               if(§§pop().resourceConfig)
               {
                  §§goto(addr87);
               }
            }
            addr261:
            return §§pop();
            §§push("");
         }
         §§push("task_checkmark_grey");
         if(!(_loc3_ && _loc3_))
         {
            return §§pop();
         }
         §§goto(addr75);
      }
      
      public function get iconLibName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._state == STATE_DONE)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§push("gui_popups_questPopup");
                  if(_loc1_ || _loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr116);
            }
            else
            {
               addr80:
               §§push(this._configOutput);
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr113:
                     §§push("gui_popups_questPopup");
                     if(_loc1_)
                     {
                        §§goto(addr116);
                     }
                     else
                     {
                        §§goto(addr118);
                     }
                  }
                  addr117:
                  addr118:
                  return §§pop();
                  §§push("");
               }
               if(§§pop().goodConfig)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push("gui_popups_smallGoodIcons");
                     if(_loc1_)
                     {
                        return §§pop();
                     }
                  }
                  addr116:
                  return §§pop();
               }
            }
            addr109:
            if(this._configOutput.resourceConfig)
            {
               if(_loc1_)
               {
                  §§goto(addr113);
               }
               §§goto(addr118);
            }
            §§goto(addr117);
         }
         §§push(this._configOutput);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr80);
         }
         §§goto(addr109);
      }
      
      public function get resourceIcon() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._configOutput);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr43);
         }
         §§push(this._configOutput);
         if(!_loc2_)
         {
            §§goto(addr43);
         }
         addr43:
         if(§§pop().goodConfig)
         {
            if(_loc1_)
            {
               §§push("product_icon_small");
               if(!_loc2_)
               {
                  return §§pop();
               }
            }
            §§goto(addr81);
         }
         if(this._configOutput.resourceConfig)
         {
            if(_loc1_ || _loc1_)
            {
               §§push("");
               if(_loc1_ || Boolean(this))
               {
                  return §§pop();
               }
            }
            §§goto(addr81);
         }
         addr81:
         return "";
      }
      
      public function get resourceIconLibName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            addr36:
            §§push(this._configOutput);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr75:
                  if(this._configOutput.resourceConfig)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push("");
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr94);
                        }
                     }
                     §§goto(addr96);
                  }
               }
               addr96:
               return §§pop();
               §§push("");
            }
            if(§§pop().goodConfig)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push("gui_resources_icons");
                  if(_loc1_ || _loc2_)
                  {
                     return §§pop();
                  }
               }
               addr94:
               return §§pop();
            }
            §§goto(addr75);
         }
         §§push(this._configOutput);
         if(!_loc2_)
         {
            §§goto(addr36);
         }
         §§goto(addr75);
      }
      
      public function get progressTarget() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._configOutput)
            {
               if(_loc2_)
               {
                  return Math.abs(this._configOutput.outputAmount);
               }
            }
         }
         return 1;
      }
      
      public function get currentProgress() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(this.state == STATE_DONE)
            {
               if(_loc1_)
               {
               }
               §§goto(addr39);
            }
            §§goto(addr45);
         }
         if(this._configOutput)
         {
            if(_loc2_)
            {
               addr39:
               return Math.abs(this._configOutput.outputAmount);
            }
         }
         addr45:
         return this._currentStock;
      }
      
      public function set currentStock(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._currentStock = param1;
         }
      }
      
      public function get timerBarData() : TimerBarComponentVo
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§push(this.state == STATE_RUNNING);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(Boolean(this._runningPhase));
                     }
                  }
               }
            }
            if(!§§pop())
            {
            }
            §§goto(addr126);
         }
         _loc1_ = new TimerBarComponentVo();
         if(!_loc3_)
         {
            _loc1_.userMayStart = false;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.cycleLength = this._runningPhase.config.durationConfig.duration;
         if(_loc2_ || _loc3_)
         {
            addr87:
            §§push(_loc1_);
            §§push(this._runningPhase.expirationTime);
            if(_loc2_)
            {
               §§push(§§pop() - _loc1_.cycleLength);
            }
            §§pop().startTime = §§pop();
            if(_loc2_)
            {
               addr106:
               _loc1_.targetTime = this._runningPhase.expirationTime;
               if(!_loc3_)
               {
                  _loc1_.currentTime = this._currentTime;
                  if(!(_loc2_ || _loc3_))
                  {
                     addr126:
                     return null;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr106);
      }
      
      public function set runningPhase(param1:PhaseDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._runningPhase = param1;
         }
      }
      
      public function get currentTime() : Number
      {
         return this._currentTime;
      }
      
      public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._currentTime = param1;
         }
      }
      
      public function set duration(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._duration = param1;
         }
      }
      
      public function get duration() : int
      {
         return this._duration;
      }
      
      public function get instantFinishCost() : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(_loc4_ || _loc1_)
         {
            if(this.state == STATE_DONE)
            {
               if(_loc4_ || Boolean(this))
               {
                  return 0;
               }
            }
         }
         var _loc1_:* = Math.abs(this._instantFinishCost);
         if(_loc4_)
         {
            addr194:
            §§push(_loc1_);
            if(!_loc5_)
            {
               if(§§pop() == 0)
               {
                  if(!_loc5_)
                  {
                     §§push(_loc1_);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        return §§pop();
                     }
                     §§goto(addr77);
                  }
                  addr202:
                  §§push(_loc1_);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     §§goto(addr218);
                     §§push(_loc3_);
                  }
                  §§goto(addr218);
               }
               addr232:
               §§goto(addr236);
               §§push(Math.floor(_loc1_));
            }
            _loc3_ = §§pop();
            if(_loc4_ || Boolean(_loc3_))
            {
               §§goto(addr202);
            }
            §§goto(addr218);
         }
         if(this.state == STATE_RUNNING)
         {
            if(!_loc5_)
            {
               §§push(_loc1_);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  addr77:
                  §§push(0.5);
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§push(§§pop() * §§pop());
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           _loc1_ = §§pop();
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              addr109:
                              §§push(this._runningPhase);
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                 }
                              }
                              addr130:
                              §§push(§§pop().expirationTime);
                              if(!_loc5_)
                              {
                                 §§push(this._runningPhase.config.durationConfig.duration);
                                 if(_loc5_ && Boolean(this))
                                 {
                                 }
                                 addr218:
                                 §§push(§§pop() * §§pop());
                                 if(_loc5_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr229);
                              }
                           }
                           §§goto(addr130);
                           §§push(this._runningPhase);
                        }
                     }
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        §§goto(addr229);
                     }
                     addr236:
                     _loc1_ = §§pop();
                     §§goto(addr229);
                  }
                  §§push(§§pop() - §§pop());
                  if(!_loc5_)
                  {
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        _loc2_ = §§pop();
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§push(1);
                           §§push(this._currentTime);
                           if(_loc4_)
                           {
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§pop() - §§pop());
                                 if(_loc4_)
                                 {
                                 }
                                 addr183:
                                 §§push(§§pop() - §§pop());
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              addr182:
                              §§goto(addr183);
                              §§push(§§pop() / §§pop());
                           }
                           §§push(this._runningPhase.expirationTime);
                           if(_loc4_)
                           {
                              §§push(§§pop() - _loc2_);
                           }
                           §§goto(addr182);
                        }
                     }
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                  }
                  addr229:
                  _loc1_ = §§pop();
                  if(_loc4_)
                  {
                  }
                  return Math.max(_loc1_,1);
               }
               §§goto(addr194);
            }
            §§goto(addr109);
         }
         §§goto(addr232);
      }
      
      public function set instantFinishCost(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._instantFinishCost = param1;
         }
      }
      
      public function get phaseID() : Number
      {
         return this._phaseID;
      }
      
      public function set phaseID(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._phaseID = param1;
         }
      }
      
      public function get isUpgrade() : Boolean
      {
         return this._isUpgrade;
      }
      
      public function set isUpgrade(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._isUpgrade = param1;
         }
      }
      
      public function get stepIndex() : int
      {
         return this._stepIndex;
      }
      
      public function set stepIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._stepIndex = param1;
         }
      }
      
      public function get numIndices() : int
      {
         return this._numIndices;
      }
      
      public function set numIndices(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._numIndices = param1;
         }
      }
      
      public function get rcStock() : Number
      {
         return this._rcStock;
      }
      
      public function set rcStock(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._rcStock = param1;
         }
      }
      
      public function get displayInstantButton() : Boolean
      {
         return this._displayInstantButton;
      }
      
      public function set displayInstantButton(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && param1))
         {
            this._displayInstantButton = param1;
         }
      }
   }
}

