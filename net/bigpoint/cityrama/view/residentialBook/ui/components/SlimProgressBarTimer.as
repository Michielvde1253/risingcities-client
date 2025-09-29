package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import flash.events.Event;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class SlimProgressBarTimer extends Group
   {
      private var _1131509414progressBar:SlimProgressBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      private var _data:TimerBarComponentVo;
      
      private var _intervalID:uint;
      
      private var _dataIsDirty:Boolean;
      
      private var _progressBarStyle:String;
      
      public function SlimProgressBarTimer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr53);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && Boolean(this)))
         {
            this.mxmlContent = [this._SlimProgressBarTimer_HGroup1_c()];
            if(_loc1_)
            {
            }
            §§goto(addr53);
         }
         this.addEventListener("removedFromStage",this.___SlimProgressBarTimer_Group1_removedFromStage);
         addr53:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
                  this._dataIsDirty = true;
                  if(!(_loc3_ && _loc3_))
                  {
                     this._data = param1;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr64);
         }
         invalidateProperties();
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
            }
            §§goto(addr60);
         }
         if(this._dataIsDirty)
         {
            if(_loc2_ || _loc2_)
            {
               this._dataIsDirty = false;
               if(_loc2_ || Boolean(this))
               {
                  clearInterval(this._intervalID);
                  if(!_loc1_)
                  {
                     §§goto(addr60);
                  }
               }
               §§goto(addr69);
            }
         }
         addr60:
         this._intervalID = setInterval(this.handleInterval,1000);
         if(!_loc1_)
         {
            addr69:
            this.handleInterval();
         }
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            clearInterval(this._intervalID);
         }
      }
      
      private function handleInterval() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(!_loc2_)
         {
            §§push(this._data);
            if(!_loc2_)
            {
               §§push(§§pop().waitingForStart);
               if(_loc3_)
               {
                  §§push(!§§pop());
                  if(_loc3_ || _loc2_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        §§push(§§pop());
                        if(!_loc2_)
                        {
                           if(§§pop())
                           {
                              if(!_loc2_)
                              {
                                 §§pop();
                                 if(!(_loc2_ && Boolean(_loc1_)))
                                 {
                                    §§push(this._data);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(§§pop().targetTime);
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr215:
                                       §§push(§§pop());
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          addr223:
                                          _loc1_ = §§pop();
                                          if(_loc3_)
                                          {
                                             addr226:
                                             §§push(this.progressBar);
                                             if(_loc3_)
                                             {
                                                §§pop().progress = _loc1_;
                                                addr286:
                                                if(!_loc2_)
                                                {
                                                   addr319:
                                                   §§push(this.progressBar);
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§push(§§pop().progress);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                      }
                                                      addr320:
                                                      §§push(§§pop() <= 0);
                                                      if(!(_loc2_ && Boolean(_loc1_)))
                                                      {
                                                         addr329:
                                                         §§push(§§pop());
                                                      }
                                                   }
                                                   §§goto(addr320);
                                                   §§push(§§pop().progress);
                                                }
                                                §§push(this.revertProgress);
                                                if(!(_loc2_ && Boolean(_loc1_)))
                                                {
                                                   §§push(!§§pop());
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   §§goto(addr329);
                                                }
                                                addr298:
                                                if(§§pop())
                                                {
                                                   if(_loc3_)
                                                   {
                                                      this.endProgress();
                                                      if(_loc3_ || _loc3_)
                                                      {
                                                      }
                                                      addr370:
                                                   }
                                                   addr361:
                                                   this.endProgress();
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                      §§goto(addr370);
                                                   }
                                                }
                                                §§push(this.progressBar);
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   §§goto(addr319);
                                                }
                                             }
                                             addr373:
                                             §§pop().progress = 1;
                                          }
                                       }
                                       §§push(1);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(§§pop() >= §§pop());
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr298);
                                       }
                                       §§goto(addr320);
                                    }
                                    addr123:
                                    §§push(this._data.currentTime);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(§§pop() + 1000);
                                    }
                                    §§pop().currentTime = §§pop();
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr370);
                                 }
                                 §§goto(addr375);
                              }
                           }
                           §§push(§§pop());
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr329);
                              }
                              addr111:
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§push(this._data);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr123);
                                    }
                                 }
                                 §§goto(addr370);
                              }
                              else
                              {
                                 §§push(this.progressBar);
                              }
                              §§goto(addr373);
                           }
                           addr270:
                           if(§§pop())
                           {
                              if(!(_loc2_ && Boolean(_loc1_)))
                              {
                                 §§pop();
                                 if(!(_loc2_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr286);
                                 }
                                 §§goto(addr361);
                              }
                              addr357:
                              §§push(§§pop());
                           }
                           §§goto(addr286);
                        }
                        addr330:
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(this.revertProgress);
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr361);
                           }
                           §§goto(addr357);
                        }
                     }
                     §§pop();
                     if(_loc3_)
                     {
                        §§push(this._data);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(§§pop().cycleLength);
                           if(_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr111);
                              }
                              §§goto(addr357);
                           }
                           §§goto(addr223);
                        }
                        §§goto(addr123);
                     }
                     addr198:
                     §§push(this.revertProgress);
                     if(!(_loc2_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(1 - _loc1_);
                              if(!_loc2_)
                              {
                                 §§goto(addr215);
                              }
                              §§goto(addr223);
                           }
                           §§goto(addr319);
                        }
                        §§goto(addr226);
                     }
                     §§goto(addr286);
                  }
                  §§push(§§pop());
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr270);
                  }
                  §§goto(addr330);
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr361);
                  }
                  addr375:
                  return;
               }
               §§goto(addr370);
            }
            addr145:
            §§push(§§pop().currentTime);
            if(_loc3_ || _loc3_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop().startTime);
                  if(!_loc2_)
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc3_)
                     {
                        §§push(this._data);
                     }
                     §§goto(addr215);
                  }
                  addr172:
                  §§push(§§pop() / §§pop());
                  if(_loc3_)
                  {
                  }
                  §§goto(addr215);
               }
               §§push(§§pop().targetTime);
               if(_loc3_)
               {
                  §§push(§§pop() - this._data.startTime);
               }
               §§goto(addr172);
            }
            §§push(§§pop());
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_ = §§pop();
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr198);
               }
               §§goto(addr226);
            }
            §§goto(addr223);
         }
         §§goto(addr145);
         §§push(this._data);
      }
      
      public function set progressBarWidth(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.progressBar.width = param1;
         }
      }
      
      private function endProgress() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            clearInterval(this._intervalID);
            if(_loc1_)
            {
               dispatchEvent(new Event(Event.CLOSE));
            }
         }
      }
      
      public function set progressBarTint(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.progressBar.tint = param1;
         }
      }
      
      private function _SlimProgressBarTimer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr93);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            _loc1_.mxmlContent = [this._SlimProgressBarTimer_SlimProgressBarComponent1_i()];
            if(!(_loc3_ && Boolean(this)))
            {
               addr80:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _SlimProgressBarTimer_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "progressBar";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr70);
                  }
               }
            }
            this.progressBar = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr70);
         }
         BindingManager.executeBindings(this,"progressBar",this.progressBar);
         addr70:
         return _loc1_;
      }
      
      public function ___SlimProgressBarTimer_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleRemoved();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : SlimProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1131509414progressBar = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
         addr50:
      }
   }
}

