package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.debug.SMockProvider;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class TimerBarComponent extends Group
   {
      public static const EVENT_TIMER_UP:String = "EVENT_TIMER_UP";
      
      private static const TICK_INTERVAL:int = 1000;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         EVENT_TIMER_UP = "EVENT_TIMER_UP";
         if(_loc2_)
         {
            TICK_INTERVAL = 1000;
         }
      }
      
      private var _1322365109boostButton:DynamicPlusButton;
      
      private var _1340618197prefixIcon:BriskImageDynaLib;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _activeTimer:Boolean = true;
      
      private var _showBoostButton:Boolean;
      
      private var _showTimeInDays:Boolean;
      
      private var _data:TimerBarComponentVo;
      
      private var _intervalID:uint;
      
      private var _dirty:Boolean;
      
      public function TimerBarComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  §§goto(addr86);
               }
            }
         }
         this.mxmlContent = [this._TimerBarComponent_HGroup1_c()];
         if(_loc1_)
         {
            this.addEventListener("creationComplete",this.___TimerBarComponent_Group1_creationComplete);
            if(_loc1_ || Boolean(this))
            {
               this.addEventListener("removedFromStage",this.___TimerBarComponent_Group1_removedFromStage);
            }
         }
         addr86:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
      }
      
      public function set data(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(RandomUtilities.isUnEqual(this._data,param1))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                     this._dirty = true;
                     if(_loc2_)
                     {
                     }
                     addr66:
                     invalidateProperties();
                     if(!_loc2_)
                     {
                        addr70:
                        this.updateBarProgress();
                     }
                  }
               }
            }
            return;
         }
         this.checkForRanUpTimer();
         if(!_loc2_)
         {
            this.checkforIntervall();
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr70);
         }
         §§goto(addr66);
      }
      
      private function checkForRanUpTimer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._data.timerRanOut)
            {
               if(_loc2_ || _loc1_)
               {
                  this.boostButton.enabled = false;
                  if(_loc2_ || _loc2_)
                  {
                     dispatchEvent(new Event(EVENT_TIMER_UP,true));
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._dirty);
            if(!(_loc3_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     this._dirty = false;
                     if(_loc2_ || _loc3_)
                     {
                        §§push(this.boostButton);
                        if(_loc2_ || _loc2_)
                        {
                           var _loc1_:*;
                           this.boostButton.includeInLayout = _loc1_ = this._showBoostButton;
                           §§push(_loc1_);
                           if(_loc2_ || _loc2_)
                           {
                              §§pop().visible = §§pop();
                              if(_loc2_)
                              {
                                 §§push(this.boostButton);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(false);
                                    if(_loc2_)
                                    {
                                       §§pop().showPlus = §§pop();
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    addr115:
                                    §§pop();
                                 }
                              }
                              addr153:
                              this.setProgressLabel();
                           }
                           addr103:
                           §§push(§§pop());
                           if(!_loc3_)
                           {
                              addr106:
                              if(§§pop())
                              {
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                              }
                              addr134:
                              §§pop().enabled = §§pop();
                              if(!_loc3_)
                              {
                                 §§push(this._activeTimer);
                              }
                           }
                           §§goto(addr115);
                        }
                        addr118:
                        §§push(this._data.timerRanOut);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(!§§pop());
                        }
                        §§goto(addr134);
                     }
                  }
                  §§push(this.boostButton);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(this._data);
                     if(_loc2_)
                     {
                        §§push(§§pop().userMayStart);
                        if(!_loc3_)
                        {
                           §§goto(addr103);
                        }
                        §§goto(addr106);
                     }
                  }
                  §§goto(addr118);
               }
               §§goto(addr155);
            }
            if(!§§pop())
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr155);
         }
         this.progressBar.progress = 1;
         if(!(_loc3_ && _loc1_))
         {
            §§goto(addr153);
         }
         addr155:
      }
      
      private function setProgressLabel() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = NaN;
         if(!(_loc4_ && _loc3_))
         {
            §§push(this._data);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(this._showTimeInDays);
                     if(!(_loc4_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(this._activeTimer);
                              if(_loc3_)
                              {
                                 §§push(!§§pop());
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc4_)
                                          {
                                             §§pop();
                                             if(!(_loc4_ && Boolean(_loc2_)))
                                             {
                                                §§push(this._data);
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   §§push(§§pop().waitingForStart);
                                                   if(!(_loc4_ && _loc3_))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             addr307:
                                             §§push(_loc1_);
                                             if(_loc3_)
                                             {
                                                addr310:
                                                addr311:
                                                if(§§pop() >= 2)
                                                {
                                                   if(!_loc4_)
                                                   {
                                                      addr314:
                                                      §§push(LocaUtils);
                                                      §§push(this._data.targetTime);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() - this._data.currentTime);
                                                         if(_loc3_)
                                                         {
                                                            §§push(§§pop() / 1000);
                                                         }
                                                      }
                                                      §§push(§§pop().getExactDaysFromSecond(§§pop()));
                                                      if(!_loc4_)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc3_ || Boolean(_loc2_))
                                                         {
                                                            addr344:
                                                            _loc2_ = §§pop();
                                                            if(!_loc4_)
                                                            {
                                                               §§push(_loc1_);
                                                            }
                                                            else
                                                            {
                                                               addr487:
                                                               §§push(this.progressBar);
                                                               if(_loc4_)
                                                               {
                                                               }
                                                               addr535:
                                                               §§pop().label = §§pop();
                                                            }
                                                            addr491:
                                                            §§push(LocaUtils.getDuration(Math.max(0,this._data.cycleLength / 1000)));
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               addr515:
                                                               §§pop().label = §§pop();
                                                               if(_loc3_)
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr535);
                                                            }
                                                         }
                                                      }
                                                      addr350:
                                                      if(§§pop() < 0)
                                                      {
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            addr359:
                                                            §§push(this.progressBar);
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               addr368:
                                                               §§push(LocaUtils);
                                                               §§push("rcl.misc.timeconventions");
                                                               §§push("rcl.misc.timeconventions.specificDays");
                                                               §§push(">");
                                                               if(_loc3_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop() + _loc1_);
                                                               }
                                                               §§push(§§pop().getString(§§pop(),§§pop(),null));
                                                               if(!_loc4_)
                                                               {
                                                                  addr385:
                                                                  §§pop().label = §§pop();
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr515);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(this.progressBar);
                                                         if(_loc3_ || Boolean(_loc1_))
                                                         {
                                                            addr398:
                                                            §§push(LocaUtils.getString("rcl.misc.timeconventions","rcl.misc.timeconventions.specificDays",[_loc1_]));
                                                            if(_loc3_)
                                                            {
                                                               §§pop().label = §§pop();
                                                               if(_loc4_ && Boolean(_loc1_))
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr435:
                                                               §§pop().label = §§pop();
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  addr443:
                                                               }
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr491);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(this.progressBar);
                                                   if(_loc3_)
                                                   {
                                                      addr419:
                                                      §§push(LocaUtils.getDuration(Math.max(0,(this._data.targetTime - this._data.currentTime) / 1000)));
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr435);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr515);
                                                      }
                                                   }
                                                }
                                                §§goto(addr535);
                                                §§push(LocaUtils.getDuration(Math.max(0,(this._data.targetTime - this._data.currentTime) / 1000)));
                                             }
                                             §§goto(addr350);
                                             §§push(§§pop() - _loc2_);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr462:
                                       if(!§§pop())
                                       {
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                          }
                                          addr483:
                                          §§push(§§pop());
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§push(LocaUtils);
                                       §§push(this._data.cycleLength);
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(§§pop() / 1000);
                                       }
                                       §§push(§§pop().getDaysFromSeconds(§§pop()));
                                       if(_loc3_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc4_)
                                          {
                                             _loc1_ = §§pop();
                                             if(_loc4_ && Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          else
                                          {
                                             addr296:
                                             §§push(§§pop());
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                       }
                                       addr299:
                                       _loc1_ = §§pop();
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§goto(addr307);
                                       }
                                       §§goto(addr359);
                                    }
                                    addr268:
                                    §§goto(addr443);
                                    addr220:
                                    addr241:
                                 }
                                 else
                                 {
                                    §§push(LocaUtils);
                                    §§push(this._data.targetTime);
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop() - this._data.currentTime);
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                       addr288:
                                       §§push(§§pop().getDaysFromSeconds(§§pop()));
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§goto(addr296);
                                       }
                                    }
                                    §§goto(addr288);
                                    §§push(§§pop() / 1000);
                                 }
                                 §§goto(addr310);
                              }
                              addr470:
                              §§pop();
                              if(_loc3_ || Boolean(_loc1_))
                              {
                              }
                           }
                           addr478:
                           §§push(this._data);
                        }
                        else
                        {
                           §§push(this._activeTimer);
                           if(_loc4_ && _loc3_)
                           {
                           }
                        }
                        addr484:
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr487);
                           }
                        }
                        else
                        {
                           §§push(this.progressBar);
                        }
                        §§goto(addr310);
                     }
                     §§push(!§§pop());
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr462);
                        §§push(§§pop());
                     }
                     §§goto(addr470);
                  }
                  §§goto(addr443);
               }
               §§goto(addr536);
            }
            §§push(§§pop().waitingForStart);
            if(!_loc4_)
            {
               §§goto(addr483);
            }
            §§goto(addr484);
         }
         §§push(_loc1_);
         if(_loc3_)
         {
            §§push(2);
            if(_loc3_ || Boolean(_loc1_))
            {
               if(§§pop() >= §§pop())
               {
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§push(LocaUtils);
                     §§push(this._data.cycleLength);
                     if(_loc3_ || _loc3_)
                     {
                        §§push(§§pop() / 1000);
                     }
                     §§push(§§pop().getExactDaysFromSecond(§§pop()));
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(!_loc4_)
                        {
                           _loc2_ = §§pop();
                           if(_loc3_)
                           {
                              §§push(_loc1_);
                              if(!_loc4_)
                              {
                                 §§push(_loc2_);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§push(§§pop() - §§pop());
                                    if(_loc3_)
                                    {
                                       §§push(0);
                                       if(!_loc4_)
                                       {
                                          if(§§pop() < §§pop())
                                          {
                                             if(!_loc4_)
                                             {
                                                §§push(this.progressBar);
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   §§push(LocaUtils);
                                                   §§push("rcl.misc.timeconventions");
                                                   §§push("rcl.misc.timeconventions.specificDays");
                                                   §§push(">");
                                                   if(!_loc4_)
                                                   {
                                                      §§push(§§pop() + _loc1_);
                                                   }
                                                   §§push(§§pop().getString(§§pop(),§§pop(),null));
                                                   if(!_loc4_)
                                                   {
                                                      §§pop().label = §§pop();
                                                      if(!(_loc3_ || Boolean(this)))
                                                      {
                                                         §§goto(addr314);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr265:
                                                      §§pop().label = §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr536);
                                                }
                                                else
                                                {
                                                   §§goto(addr419);
                                                }
                                             }
                                             §§goto(addr220);
                                          }
                                          else
                                          {
                                             §§push(this.progressBar);
                                             if(_loc3_)
                                             {
                                                §§push(LocaUtils.getString("rcl.misc.timeconventions","rcl.misc.timeconventions.specificDays",[_loc1_]));
                                                if(!_loc4_)
                                                {
                                                   §§pop().label = §§pop();
                                                   if(!(_loc4_ && _loc3_))
                                                   {
                                                      §§goto(addr241);
                                                   }
                                                   §§goto(addr536);
                                                }
                                                §§goto(addr443);
                                             }
                                             §§goto(addr385);
                                          }
                                       }
                                       §§goto(addr314);
                                    }
                                 }
                                 §§goto(addr307);
                              }
                              else
                              {
                                 §§goto(addr299);
                              }
                           }
                           §§goto(addr478);
                        }
                        §§goto(addr344);
                     }
                     §§goto(addr314);
                  }
                  §§goto(addr487);
               }
               else
               {
                  §§push(this.progressBar);
                  if(!_loc4_)
                  {
                     §§push(LocaUtils.getDuration(Math.max(0,this._data.cycleLength / 1000)));
                     if(!_loc4_)
                     {
                        §§goto(addr265);
                     }
                     addr536:
                     return;
                  }
                  §§goto(addr435);
               }
            }
            §§goto(addr311);
         }
         §§goto(addr307);
      }
      
      private function checkforIntervall() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            clearInterval(this._intervalID);
            if(_loc1_)
            {
               §§push(this._data);
               if(_loc1_ || Boolean(this))
               {
                  §§push(§§pop() == null);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(_loc1_)
                     {
                        addr110:
                        §§push(§§pop());
                        if(!(_loc2_ && _loc2_))
                        {
                           if(§§pop())
                           {
                              addr86:
                              if(!_loc2_)
                              {
                                 §§pop();
                                 if(_loc1_ || _loc2_)
                                 {
                                 }
                                 addr121:
                                 §§push(this._data);
                              }
                              §§pop();
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this._data);
                                 if(_loc1_ || Boolean(this))
                                 {
                                    §§push(§§pop().waitingForStart);
                                    if(_loc1_)
                                    {
                                    }
                                    addr113:
                                    §§pop();
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§goto(addr121);
                                    }
                                 }
                              }
                              §§goto(addr147);
                           }
                           addr109:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                              §§goto(addr113);
                           }
                        }
                        §§goto(addr132);
                     }
                     §§goto(addr106);
                  }
                  addr80:
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§goto(addr86);
                        }
                        addr106:
                        §§push(!§§pop());
                        if(_loc1_)
                        {
                           §§goto(addr109);
                        }
                        addr132:
                        if(§§pop())
                        {
                           if(_loc1_ || _loc1_)
                           {
                              §§goto(addr147);
                           }
                        }
                        addr147:
                        this._intervalID = setInterval(this.handleTick,TICK_INTERVAL);
                        if(_loc1_ || Boolean(this))
                        {
                        }
                        return;
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr110);
               }
               §§push(§§pop().timerRanOut);
               if(_loc1_ || _loc1_)
               {
                  addr131:
                  §§push(!§§pop());
               }
               §§goto(addr110);
            }
            §§push(this._activeTimer);
            if(_loc1_)
            {
               §§push(§§pop());
               if(_loc1_)
               {
                  §§goto(addr80);
               }
               §§goto(addr110);
            }
            §§goto(addr131);
         }
         this.handleTick();
         §§goto(addr86);
      }
      
      private function handleTick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._data);
            if(_loc1_ || _loc2_)
            {
               §§push(this._data.currentTime);
               if(_loc1_)
               {
                  §§push(§§pop() + 1000);
               }
               §§pop().currentTime = §§pop();
               if(!_loc2_)
               {
                  this._dirty = true;
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr73);
            }
            §§goto(addr60);
         }
         addr60:
         if(§§pop().timerRanOut)
         {
            if(_loc1_ || _loc2_)
            {
               invalidateProperties();
               if(_loc1_)
               {
                  addr73:
                  this.checkForRanUpTimer();
                  if(!_loc2_)
                  {
                     addr77:
                  }
                  §§goto(addr80);
               }
            }
            §§goto(addr77);
         }
         else
         {
            this.updateBarProgress();
         }
         addr80:
         this._data;
      }
      
      private function updateBarProgress() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.setProgressLabel();
            §§goto(addr102);
         }
         addr102:
         if(_loc2_)
         {
            if(this._data.waitingForStart)
            {
               if(_loc2_)
               {
                  §§push(this.progressBar);
                  if(!_loc1_)
                  {
                     §§pop().progress = 0;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            else
            {
               §§push(this.progressBar);
            }
            §§push(this._data.currentTime);
            if(_loc2_ || _loc1_)
            {
               addr88:
               §§push(this._data);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop().startTime);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc1_)
                     {
                     }
                     addr101:
                     §§pop().progress = §§pop();
                  }
                  addr100:
                  §§goto(addr101);
                  §§push(§§pop() / §§pop());
               }
               §§push(§§pop().targetTime);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(§§pop() - this._data.startTime);
               }
               §§goto(addr100);
            }
            §§goto(addr88);
            §§push(this._data);
         }
      }
      
      public function set activeTimer(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._activeTimer = param1;
            if(!(_loc2_ && param1))
            {
               this.checkforIntervall();
            }
         }
      }
      
      public function set showTimeInDays(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._showTimeInDays = param1;
         }
      }
      
      public function set showBoostButton(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            this._showBoostButton = param1;
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         this.boostButton.visible = this.boostButton.includeInLayout = param1;
         addr39:
      }
      
      public function set revertFlow(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.progressBar.revertProgress = param1;
         }
      }
      
      public function set iconBriskDynaVo(param1:BriskDynaVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.prefixIcon.briskDynaVo = param1;
         }
      }
      
      private function boostButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(SMockProvider.mockBoolean(true))
            {
            }
         }
      }
      
      public function get data() : TimerBarComponentVo
      {
         return this._data;
      }
      
      public function setDirty() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._dirty = true;
         }
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            clearInterval(this._intervalID);
         }
      }
      
      private function _TimerBarComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr79:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._TimerBarComponent_BriskImageDynaLib1_i(),this._TimerBarComponent_ProgressBarComponent1_i(),this._TimerBarComponent_DynamicPlusButton1_i()];
               if(_loc2_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _TimerBarComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "timer_clock";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 25;
                  if(!_loc2_)
                  {
                     _loc1_.height = 25;
                     if(_loc2_)
                     {
                     }
                     addr67:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr99:
                        BindingManager.executeBindings(this,"prefixIcon",this.prefixIcon);
                     }
                  }
                  addr89:
                  this.prefixIcon = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr99);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.id = "prefixIcon";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr67);
         }
         §§goto(addr89);
      }
      
      private function _TimerBarComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(_loc2_)
         {
            _loc1_.id = "progressBar";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         this.progressBar = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"progressBar",this.progressBar);
         }
         addr69:
         return _loc1_;
      }
      
      private function _TimerBarComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(_loc2_)
            {
               _loc1_.iconImageName = "dd_button_icon";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.iconLibName = "gui_resources_icons";
                  if(!_loc3_)
                  {
                     _loc1_.enabled = false;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr117);
               }
               addr62:
               _loc1_.addEventListener("click",this.__boostButton_click);
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "boostButton";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr106:
                  this.boostButton = _loc1_;
                  if(!_loc3_)
                  {
                     BindingManager.executeBindings(this,"boostButton",this.boostButton);
                  }
                  §§goto(addr117);
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr117);
               }
               §§goto(addr106);
            }
         }
         _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
         if(!_loc3_)
         {
            §§goto(addr62);
         }
         addr117:
         return _loc1_;
      }
      
      public function __boostButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.boostButton_clickHandler(param1);
         }
      }
      
      public function ___TimerBarComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___TimerBarComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.removedFromStageHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boostButton() : DynamicPlusButton
      {
         return this._1322365109boostButton;
      }
      
      public function set boostButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1322365109boostButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boostButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1322365109boostButton = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get prefixIcon() : BriskImageDynaLib
      {
         return this._1340618197prefixIcon;
      }
      
      public function set prefixIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1340618197prefixIcon;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1340618197prefixIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"prefixIcon",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1131509414progressBar = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
               }
            }
         }
         addr63:
      }
   }
}

