package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.application.ApplicationMediator;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.patterns.facade.Facade;
   import spark.components.Button;
   import spark.components.Group;
   
   public class ConfirmablePlusButton extends Button
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         _skinParts = {
            "plusIcon":false,
            "labelDisplay":false,
            "iconDisplay":false
         };
      }
      
      public var plusIcon:BriskImageDynaLib;
      
      private var _priceToConfirm:Number = -1;
      
      private var _useConfirmation:Boolean = false;
      
      protected var _showPlus:Boolean = false;
      
      private var _confirmLayer:ConfirmationInfoLayer;
      
      private var _confirmationContainer:Group;
      
      private var _justConfirmed:Boolean;
      
      private var _lastClickEvent:MouseEvent;
      
      public function ConfirmablePlusButton()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._showPlus);
            if(_loc2_)
            {
               §§push(!§§pop());
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr113);
                     }
                     addr58:
                     §§push(§§pop());
                     if(_loc3_)
                     {
                     }
                     addr92:
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr113);
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§pop();
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(this._priceToConfirm == -1);
                           if(_loc2_)
                           {
                              §§push(!§§pop());
                              if(_loc3_ && Boolean(this))
                              {
                              }
                           }
                        }
                        addr103:
                        §§push(this._justConfirmed);
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr113:
                        §§goto(addr112);
                     }
                     addr112:
                     if(!§§pop())
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           param1.stopImmediatePropagation();
                           if(_loc2_)
                           {
                              addr125:
                              this._lastClickEvent = param1;
                              if(!_loc3_)
                              {
                                 if(this.confirmationContainer.numElements > 0)
                                 {
                                    if(!_loc3_)
                                    {
                                       this.confirmationContainer.removeAllElements();
                                       if(_loc2_ || _loc2_)
                                       {
                                       }
                                       §§goto(addr382);
                                    }
                                 }
                                 §§push(this._confirmLayer);
                                 if(_loc2_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§push(this._confirmLayer);
                                          if(_loc2_)
                                          {
                                             §§push(ConfirmationInfoLayer.EVENT_ABORT_CLICKED);
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§pop().removeEventListener(§§pop(),this.handleConfirmationAbort);
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   §§push(this._confirmLayer);
                                                   if(_loc2_)
                                                   {
                                                      §§push(ConfirmationInfoLayer.EVENT_CONFIRM_CLICKED);
                                                      if(!(_loc3_ && Boolean(this)))
                                                      {
                                                         §§pop().removeEventListener(§§pop(),this.handleConfirmationClicked);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         addr350:
                                                         this._confirmLayer.visible = false;
                                                         addr348:
                                                         if(_loc2_)
                                                         {
                                                            addr361:
                                                            this.confirmationContainer.addElement(this._confirmLayer);
                                                            if(_loc3_)
                                                            {
                                                               addr374:
                                                               this._justConfirmed = false;
                                                               if(_loc2_)
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr368:
                                                            }
                                                         }
                                                         addr348:
                                                      }
                                                   }
                                                   addr222:
                                                   §§push(FlexEvent.UPDATE_COMPLETE);
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().addEventListener(§§pop(),this.handleConfirmLayerReady);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§push(this._confirmLayer);
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                            §§push(ConfirmationInfoLayer.EVENT_ABORT_CLICKED);
                                                            if(_loc2_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr374);
                                                   }
                                                   addr265:
                                                   §§pop().addEventListener(§§pop(),this.handleConfirmationClicked);
                                                   if(_loc3_ && Boolean(param1))
                                                   {
                                                   }
                                                }
                                                §§goto(addr382);
                                             }
                                             §§pop().addEventListener(§§pop(),this.handleConfirmationAbort);
                                             if(!_loc3_)
                                             {
                                                addr254:
                                                §§push(this._confirmLayer);
                                                if(!(_loc3_ && Boolean(param1)))
                                                {
                                                   §§goto(addr265);
                                                   §§push(ConfirmationInfoLayer.EVENT_CONFIRM_CLICKED);
                                                }
                                                §§pop().minHeight = this.height;
                                                if(_loc2_ || _loc3_)
                                                {
                                                   addr321:
                                                   if(this.width > this._confirmLayer.minWidth)
                                                   {
                                                      if(_loc2_ || Boolean(param1))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr348);
                                                }
                                                §§goto(addr368);
                                             }
                                          }
                                          addr338:
                                          §§pop().minWidth = this.width;
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§goto(addr348);
                                          }
                                          §§goto(addr361);
                                       }
                                       §§push(this._confirmLayer);
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr338);
                                    }
                                    this._confirmLayer = new ConfirmationInfoLayer();
                                    if(!_loc3_)
                                    {
                                       §§push(this._confirmLayer);
                                       if(_loc2_)
                                       {
                                          §§goto(addr222);
                                       }
                                    }
                                    §§goto(addr254);
                                 }
                                 §§pop().verificationAmount = this._priceToConfirm;
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr374);
                              }
                              if(this.height > this._confirmLayer.minHeight)
                              {
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                                 §§goto(addr382);
                              }
                              §§goto(addr321);
                           }
                           §§push(this._confirmLayer);
                           if(!_loc3_)
                           {
                              §§goto(addr254);
                           }
                           §§goto(addr350);
                        }
                        §§push(this._confirmLayer);
                        if(_loc2_)
                        {
                           §§goto(addr338);
                        }
                        §§goto(addr350);
                     }
                     else
                     {
                        super.clickHandler(param1);
                        if(_loc2_)
                        {
                           §§goto(addr374);
                        }
                     }
                     this._lastClickEvent = null;
                     addr382:
                     return;
                  }
                  §§goto(addr92);
                  §§push(§§pop());
               }
               §§pop();
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr103);
               }
               §§goto(addr254);
            }
            §§pop();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr125);
         }
         §§push(this.useConfirmation);
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§pop());
            if(_loc3_)
            {
            }
            §§goto(addr113);
         }
         §§goto(addr58);
      }
      
      private function handleConfirmationClicked(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopImmediatePropagation();
            if(_loc3_ || _loc3_)
            {
               this.cleanUpConfirmationLayer();
               if(!_loc2_)
               {
                  this._justConfirmed = true;
                  if(!_loc2_)
                  {
                     if(this._lastClickEvent)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            dispatchEvent(this._lastClickEvent);
         }
      }
      
      private function handleConfirmationAbort(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopImmediatePropagation();
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr45);
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
         if(_loc3_)
         {
            this.cleanUpConfirmationLayer();
         }
         addr45:
      }
      
      private function cleanUpConfirmationLayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._confirmLayer);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr73:
               if(this._confirmationContainer)
               {
                  if(!_loc2_)
                  {
                     addr78:
                     this._confirmationContainer.removeAllElements();
                  }
               }
               §§goto(addr81);
            }
            addr38:
            §§push(ConfirmationInfoLayer.EVENT_ABORT_CLICKED);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().removeEventListener(§§pop(),this.handleConfirmationAbort);
               if(!_loc2_)
               {
                  addr61:
                  §§push(this._confirmLayer);
                  §§push(ConfirmationInfoLayer.EVENT_CONFIRM_CLICKED);
               }
               addr81:
               return;
            }
            §§pop().removeEventListener(§§pop(),this.handleConfirmationClicked);
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr73);
            }
            §§goto(addr78);
         }
         §§push(this._confirmLayer);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr38);
         }
         §§goto(addr61);
      }
      
      private function handleConfirmLayerReady(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._confirmLayer.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleConfirmLayerReady);
         }
         var _loc2_:Point = new Point(this.width / 2,this.height / 2);
         _loc2_ = this.localToGlobal(_loc2_);
         _loc2_ = this.confirmationContainer.globalToLocal(_loc2_);
         if(_loc3_)
         {
            §§push(this._confirmLayer);
            if(_loc3_ || Boolean(this))
            {
               §§push(_loc2_.x - this._confirmLayer.width / 2);
               if(_loc3_ || Boolean(this))
               {
                  §§pop().x = §§pop();
                  addr113:
                  if(_loc3_)
                  {
                     §§push(this._confirmLayer);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(_loc2_.y - this._confirmLayer.height / 2);
                     }
                  }
                  §§push(this._confirmLayer);
               }
               §§pop().y = §§pop();
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr113);
               }
            }
            §§pop().visible = true;
         }
      }
      
      private function get confirmationContainer() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ApplicationMediator = null;
         if(!_loc2_)
         {
            if(this._confirmationContainer)
            {
            }
            §§goto(addr51);
         }
         _loc1_ = Facade.getInstance().retrieveMediator(ApplicationMediator.NAME) as ApplicationMediator;
         if(!(_loc2_ && _loc2_))
         {
            this._confirmationContainer = _loc1_.component.mainView.confirmationGroup;
         }
         addr51:
         return this._confirmationContainer;
      }
      
      private function handleRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.cleanUpConfirmationLayer();
         }
      }
      
      public function set useConfirmation(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._useConfirmation = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr47);
         }
         if(param1)
         {
            if(_loc2_ || param1)
            {
               addEventListener(Event.REMOVED_FROM_STAGE,this.handleRemoved);
            }
         }
         addr47:
      }
      
      public function get useConfirmation() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§goto(addr51);
         }
         §§push(OptionsGlobalVariables.getInstance().showRCVerification);
         if(!(_loc2_ && Boolean(this)))
         {
            return §§pop();
         }
         addr51:
         §§push(this._useConfirmation);
         if(!_loc2_)
         {
            if(§§pop())
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§push(false);
         }
         return §§pop();
      }
      
      public function set priceToConfirm(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(RandomUtilities.isUnEqual(param1,this._priceToConfirm))
            {
               if(!_loc2_)
               {
                  this._priceToConfirm = param1;
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr43);
         }
         this.cleanUpConfirmationLayer();
         addr43:
      }
      
      public function get showPlus() : Boolean
      {
         return this._showPlus;
      }
      
      public function set showPlus(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._showPlus = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            addr44:
            §§push(this.plusIcon);
            if(_loc2_ || param1)
            {
               §§push(param1);
               if(_loc2_)
               {
                  §§pop().visible = §§pop();
                  §§goto(addr79);
               }
               §§goto(addr69);
            }
            addr69:
            §§pop().includeInLayout = §§pop();
            if(_loc2_ || _loc2_)
            {
               addr77:
               invalidateProperties();
            }
            addr79:
            if(!_loc3_)
            {
               §§push(this.plusIcon);
            }
            return;
            §§push(param1);
         }
         §§push(this.plusIcon);
         if(_loc2_ || _loc2_)
         {
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§goto(addr44);
               }
            }
            §§goto(addr77);
         }
         §§goto(addr44);
      }
   }
}

