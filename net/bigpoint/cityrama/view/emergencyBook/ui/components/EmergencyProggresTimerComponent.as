package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import flash.events.Event;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyTimerProggressVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class EmergencyProggresTimerComponent extends Group
   {
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      private var _data:EmergencyTimerProggressVo;
      
      private var _intervalID:uint;
      
      private var _dataIsDirty:Boolean;
      
      public function EmergencyProggresTimerComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._EmergencyProggresTimerComponent_HGroup1_c()];
                  if(_loc1_)
                  {
                     this.addEventListener("creationComplete",this.___EmergencyProggresTimerComponent_Group1_creationComplete);
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr71);
                  }
               }
            }
         }
         this.addEventListener("removedFromStage",this.___EmergencyProggresTimerComponent_Group1_removedFromStage);
         addr71:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     return;
                  }
               }
            }
            §§goto(addr49);
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyTimerProggressVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         this._dataIsDirty = true;
         if(_loc2_ || _loc3_)
         {
            this._data = param1;
            if(_loc2_ || Boolean(param1))
            {
               invalidateProperties();
            }
         }
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               if(this._dataIsDirty)
               {
                  if(_loc1_ || _loc2_)
                  {
                     this._dataIsDirty = false;
                     if(_loc1_)
                     {
                        clearInterval(this._intervalID);
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr73);
         }
         this._intervalID = setInterval(this.handleInterval,1000);
         if(!_loc2_)
         {
            addr73:
            this.handleInterval();
            §§goto(addr75);
         }
         addr75:
      }
      
      private function handleCreationComplete() : void
      {
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            clearInterval(this._intervalID);
         }
      }
      
      private function handleInterval() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = NaN;
         if(!_loc3_)
         {
            §§push(this._data);
            if(_loc2_ || _loc3_)
            {
               §§push(§§pop().targetTime);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§push(this._data);
                                 if(_loc2_)
                                 {
                                 }
                                 addr90:
                                 §§push(§§pop().currentTime);
                                 if(_loc2_)
                                 {
                                    §§push(this._data);
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr127:
                                       §§push(§§pop().startTime);
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§push(this._data);
                                          }
                                       }
                                       §§push(§§pop() / §§pop());
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc2_)
                                          {
                                             _loc1_ = §§pop();
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                §§push(this.revertProgress);
                                                if(_loc2_)
                                                {
                                                }
                                                addr320:
                                                addr319:
                                                if(§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      addr323:
                                                      this.endProgress();
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr375);
                                                   }
                                                   addr358:
                                                   §§push(this.progressBar);
                                                   §§push(LocaUtils);
                                                   §§push(this._data.cycleLength);
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      §§push(§§pop() / 1000);
                                                   }
                                                   §§pop().label = §§pop().getDuration(§§pop());
                                                }
                                                §§goto(addr375);
                                             }
                                             addr153:
                                             §§push(1 - _loc1_);
                                             if(_loc2_)
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || _loc2_)
                                                {
                                                   _loc1_ = §§pop();
                                                   addr255:
                                                   if(_loc2_)
                                                   {
                                                      addr169:
                                                      §§push(this.progressBar);
                                                      if(!_loc3_)
                                                      {
                                                         §§pop().progress = _loc1_;
                                                         if(_loc2_)
                                                         {
                                                            §§push(this.progressBar);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            addr227:
                                                            §§push(§§pop().progress);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      §§push(LocaUtils);
                                                      §§push(this._data.targetTime);
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() - this._data.currentTime);
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                         }
                                                         addr212:
                                                         §§push(§§pop().getDuration(§§pop()));
                                                         if(_loc2_)
                                                         {
                                                            §§pop().label = §§pop();
                                                            §§goto(addr279);
                                                         }
                                                         §§goto(addr358);
                                                      }
                                                      §§goto(addr212);
                                                      §§push(§§pop() / 1000);
                                                   }
                                                   §§push(this.revertProgress);
                                                   if(_loc2_)
                                                   {
                                                      §§push(!§§pop());
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         §§goto(addr267);
                                                      }
                                                      addr299:
                                                      if(§§pop())
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            addr302:
                                                            §§pop();
                                                            if(_loc2_ || _loc3_)
                                                            {
                                                            }
                                                            §§goto(addr358);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr320);
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§push(§§pop().targetTime);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§push(§§pop() - this._data.startTime);
                                    }
                                    §§goto(addr127);
                                 }
                                 §§push(1);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop() >= §§pop());
                                    if(_loc2_ || _loc3_)
                                    {
                                       §§push(§§pop());
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr299);
                                    }
                                    §§goto(addr320);
                                 }
                                 §§push(§§pop() <= §§pop());
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr299);
                                 }
                                 §§goto(addr302);
                              }
                              addr310:
                              §§push(this.revertProgress);
                              if(_loc2_ || Boolean(_loc1_))
                              {
                                 §§goto(addr319);
                              }
                              §§goto(addr320);
                           }
                           if(§§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr153);
                              }
                              §§goto(addr323);
                           }
                           §§goto(addr169);
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§goto(addr255);
                           }
                           §§goto(addr310);
                        }
                        §§goto(addr320);
                     }
                     addr267:
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr279);
                  }
                  addr71:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(this._data);
                        if(!_loc3_)
                        {
                           §§push(this._data.currentTime);
                           if(_loc2_)
                           {
                              §§push(§§pop() + 1000);
                           }
                           §§pop().currentTime = §§pop();
                           if(!_loc3_)
                           {
                              §§push(this._data);
                           }
                           §§goto(addr223);
                        }
                        §§goto(addr90);
                     }
                     §§goto(addr320);
                  }
                  else
                  {
                     §§push(this.progressBar);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr342);
                     }
                  }
                  §§goto(addr358);
               }
               addr289:
               §§goto(addr90);
               §§push(0);
            }
            §§push(§§pop().cycleLength);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr71);
               }
               §§goto(addr299);
            }
            §§goto(addr289);
         }
         this.endProgress();
         if(_loc2_ || _loc2_)
         {
            addr279:
            if(!(_loc3_ && Boolean(this)))
            {
               addr223:
               §§push(this.progressBar);
               if(!_loc3_)
               {
                  §§goto(addr227);
               }
               addr288:
               §§push(§§pop().progress);
            }
            §§push(this.progressBar);
            if(_loc2_ || _loc3_)
            {
               §§goto(addr288);
            }
            else
            {
               addr342:
               §§pop().progress = 1;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr358);
               }
            }
            addr375:
            return;
         }
         §§goto(addr358);
      }
      
      private function endProgress() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            clearInterval(this._intervalID);
            if(_loc1_)
            {
            }
            §§goto(addr40);
         }
         dispatchEvent(new Event(Event.CLOSE));
         addr40:
      }
      
      private function _EmergencyProggresTimerComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr86);
               }
            }
            _loc1_.mxmlContent = [this._EmergencyProggresTimerComponent_BriskImageDynaLib1_c(),this._EmergencyProggresTimerComponent_ProgressBarComponent1_i()];
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _EmergencyProggresTimerComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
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
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.height = 25;
               if(_loc3_ || _loc3_)
               {
                  addr69:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
            }
            _loc1_.document = this;
            addr77:
            return _loc1_;
         }
         _loc1_.width = 25;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr59);
         }
         §§goto(addr69);
      }
      
      private function _EmergencyProggresTimerComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.label = "00:00";
            if(!_loc2_)
            {
               _loc1_.progress = 0.5;
               if(!_loc2_)
               {
                  _loc1_.id = "progressBar";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr79:
                  BindingManager.executeBindings(this,"progressBar",this.progressBar);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr69:
               this.progressBar = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr79);
               }
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      public function ___EmergencyProggresTimerComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      public function ___EmergencyProggresTimerComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleRemoved();
         }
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
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this._1131509414progressBar = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
         addr73:
      }
   }
}

