package net.bigpoint.field3d.controlls.mousecontrol
{
   import as3isolib.display.IsoView;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.popup.PopupProxy;
   import net.bigpoint.cityrama.view.field.FieldViewPortMediator;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MouseWheelZoomControl extends Proxy
   {
      private var _isoView:IsoView;
      
      private var _active:Boolean = false;
      
      private var _zoomSmoothTime:Number = 0.3;
      
      private var _mouseWheelMultiplier:Number = 100;
      
      private var _enableBetterPerformance:Boolean;
      
      private var _zoomStepArray:Array;
      
      private var _currentZoomPointer:int = 1;
      
      private var _zoomValue:Number = 1;
      
      private var _background:Sprite;
      
      private var _defaultStageX:Number;
      
      private var _defaultStageY:Number;
      
      private var _optionsProxy:OptionsMenuProxy;
      
      private var _popUpProxy:PopupProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      public function MouseWheelZoomControl(param1:IsoView, param2:Sprite)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            this._zoomStepArray = [0.7,1];
            if(_loc4_ || _loc3_)
            {
               super();
               if(_loc4_)
               {
                  this._optionsProxy = facade.retrieveProxy(OptionsMenuProxy.NAME) as OptionsMenuProxy;
                  if(_loc4_ || Boolean(this))
                  {
                     this._popUpProxy = facade.retrieveProxy(PopupProxy.NAME) as PopupProxy;
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                        if(_loc4_ || _loc3_)
                        {
                           this._background = param2;
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     §§goto(addr118);
                  }
               }
               this._isoView = param1;
               if(!_loc3_)
               {
                  this._defaultStageX = FieldViewPortMediator.FIELD_MIN_SIZE.width;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr115);
            }
         }
         this._defaultStageY = FieldViewPortMediator.FIELD_MIN_SIZE.height;
         if(!_loc3_)
         {
            addr115:
            this.active = true;
            §§goto(addr118);
         }
         addr118:
      }
      
      private function wheel(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1.delta > 0)
            {
               if(_loc3_)
               {
               }
               §§goto(addr48);
            }
            §§goto(addr39);
         }
         this.zoomIn(true);
         if(_loc3_)
         {
            addr39:
            if(param1.delta < 0)
            {
               if(!_loc2_)
               {
                  addr45:
                  this.zoomOut(true);
               }
            }
            addr48:
            return;
         }
         §§goto(addr45);
      }
      
      public function adjustField() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(!(_loc7_ && _loc3_))
         {
            §§push(this._isoView);
            if(_loc8_)
            {
               if(§§pop().stage == null)
               {
                  if(_loc8_)
                  {
                  }
               }
               §§push(this._isoView);
            }
            §§push(§§pop().stage.stageWidth * 0.5);
            if(!(_loc7_ && _loc3_))
            {
               §§push(§§pop() / this._isoView.currentZoom);
               if(_loc8_ || Boolean(this))
               {
                  §§push(§§pop());
               }
            }
            var _loc1_:* = §§pop();
            §§push(this._isoView.stage.stageHeight * 0.5);
            if(_loc8_ || _loc1_)
            {
               §§push(§§pop() / this._isoView.currentZoom);
               if(_loc8_)
               {
               }
               §§goto(addr77);
            }
            addr77:
            var _loc2_:* = §§pop();
            §§push(HorizionSettingsVo.maxWidthMotionLimit(this._playfieldProxy.config.gfxId));
            if(!(_loc7_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            var _loc3_:* = §§pop();
            §§push(HorizionSettingsVo.maxHeightMotionLimit(this._playfieldProxy.config.gfxId));
            if(!(_loc7_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            var _loc4_:* = §§pop();
            §§push(HorizionSettingsVo.minPositionX(this._playfieldProxy.config.gfxId));
            if(_loc8_)
            {
               §§push(§§pop());
            }
            var _loc5_:* = §§pop();
            §§push(HorizionSettingsVo.minPositionY(this._playfieldProxy.config.gfxId));
            if(!_loc7_)
            {
               §§push(§§pop());
            }
            var _loc6_:* = §§pop();
            if(!(_loc7_ && _loc1_))
            {
               §§push(this._isoView);
               if(_loc8_ || Boolean(this))
               {
                  §§push(§§pop().currentX);
                  if(_loc8_ || _loc2_)
                  {
                     §§push(_loc1_);
                     if(!_loc7_)
                     {
                        §§push(§§pop() - §§pop());
                        if(_loc8_)
                        {
                           §§push(_loc5_);
                           if(_loc8_)
                           {
                              addr212:
                              if(§§pop() < §§pop())
                              {
                                 if(!(_loc7_ && _loc1_))
                                 {
                                    §§push(this._isoView);
                                    if(_loc7_)
                                    {
                                    }
                                    addr359:
                                    §§push(this._isoView);
                                    if(_loc8_)
                                    {
                                       §§push(§§pop().currentX);
                                       if(!_loc7_)
                                       {
                                          addr445:
                                          §§push(_loc6_);
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             addr374:
                                             §§push(_loc2_);
                                             if(!_loc7_)
                                             {
                                                addr437:
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc7_ && Boolean(this)))
                                                {
                                                   §§pop().panTo(§§pop(),§§pop());
                                                   if(_loc8_ || _loc1_)
                                                   {
                                                      addr393:
                                                      §§push(this._isoView);
                                                      if(!(_loc7_ && _loc3_))
                                                      {
                                                         addr402:
                                                         §§push(§§pop().currentY);
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                         }
                                                         addr414:
                                                         §§push(_loc6_);
                                                         if(_loc8_)
                                                         {
                                                            addr424:
                                                            §§push(§§pop() + _loc4_);
                                                         }
                                                         if(§§pop() > §§pop())
                                                         {
                                                            if(_loc8_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      addr431:
                                                      §§push(this._isoView);
                                                   }
                                                }
                                                §§push(_loc4_);
                                                if(!_loc7_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc8_)
                                                   {
                                                      §§push(_loc2_);
                                                   }
                                                }
                                             }
                                             §§push(§§pop() - §§pop());
                                          }
                                          §§pop().panTo(§§pop(),§§pop());
                                       }
                                       addr434:
                                       §§push(_loc6_);
                                       if(!_loc7_)
                                       {
                                          §§goto(addr437);
                                       }
                                       §§goto(addr445);
                                    }
                                    §§goto(addr434);
                                    §§push(§§pop().currentX);
                                 }
                                 §§goto(addr431);
                                 §§push(this._isoView);
                              }
                              §§push(this._isoView);
                              if(!(_loc7_ && _loc2_))
                              {
                                 §§push(§§pop().currentX);
                                 if(_loc8_)
                                 {
                                 }
                              }
                              addr273:
                              §§push(_loc5_);
                              if(_loc8_ || _loc2_)
                              {
                                 §§push(_loc3_);
                                 if(_loc8_ || _loc3_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc8_)
                                    {
                                       §§push(_loc1_);
                                       if(!(_loc7_ && _loc2_))
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc8_)
                                          {
                                             addr305:
                                             §§push(this._isoView.currentY);
                                             if(!_loc7_)
                                             {
                                                §§pop().panTo(§§pop(),§§pop());
                                                if(!(_loc7_ && _loc3_))
                                                {
                                                   addr316:
                                                   §§push(this._isoView);
                                                   if(!(_loc7_ && _loc2_))
                                                   {
                                                      addr325:
                                                      §§push(§§pop().currentY);
                                                      if(_loc8_)
                                                      {
                                                         §§push(_loc2_);
                                                         if(_loc8_)
                                                         {
                                                         }
                                                         addr413:
                                                         §§push(§§pop() + §§pop());
                                                      }
                                                      §§goto(addr414);
                                                   }
                                                   §§goto(addr402);
                                                }
                                                addr350:
                                                §§push(this._isoView);
                                                if(_loc8_ || _loc1_)
                                                {
                                                   §§goto(addr359);
                                                }
                                                §§goto(addr402);
                                             }
                                             §§goto(addr445);
                                          }
                                       }
                                       §§goto(addr437);
                                    }
                                    §§goto(addr434);
                                 }
                                 §§goto(addr374);
                              }
                              §§goto(addr445);
                           }
                           addr342:
                           if(§§pop() < §§pop())
                           {
                              if(_loc8_ || Boolean(this))
                              {
                                 §§goto(addr350);
                              }
                           }
                           §§goto(addr393);
                        }
                        addr410:
                        §§push(_loc2_);
                        if(_loc8_)
                        {
                           §§goto(addr413);
                        }
                        §§goto(addr424);
                     }
                     §§push(§§pop() - §§pop());
                     if(!(_loc7_ && _loc3_))
                     {
                        addr339:
                        §§push(_loc6_);
                        if(!_loc7_)
                        {
                           §§goto(addr342);
                        }
                        §§goto(addr424);
                     }
                     §§goto(addr410);
                  }
                  §§push(_loc1_);
                  if(!(_loc7_ && _loc1_))
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc7_ && _loc2_))
                     {
                        §§push(_loc5_);
                        if(_loc8_)
                        {
                           §§push(_loc3_);
                           if(_loc8_ || _loc1_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc8_)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc8_)
                                    {
                                       §§push(this._isoView);
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          §§goto(addr273);
                                       }
                                       §§goto(addr325);
                                    }
                                 }
                                 §§goto(addr316);
                              }
                              §§goto(addr342);
                           }
                           §§goto(addr424);
                        }
                        §§goto(addr413);
                     }
                     §§goto(addr339);
                  }
                  §§goto(addr424);
               }
               §§push(_loc5_);
               if(!(_loc7_ && Boolean(this)))
               {
                  §§push(_loc1_);
                  if(!_loc7_)
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§push(this._isoView);
                        if(_loc8_ || _loc1_)
                        {
                           §§push(§§pop().currentY);
                           if(_loc8_)
                           {
                              §§pop().panTo(§§pop(),§§pop());
                              if(!(_loc7_ && _loc2_))
                              {
                                 §§goto(addr212);
                              }
                              §§goto(addr350);
                           }
                           §§goto(addr374);
                        }
                        §§goto(addr305);
                     }
                  }
                  §§goto(addr437);
               }
               §§goto(addr445);
            }
            return;
            §§push(§§pop());
         }
      }
      
      public function zoomIn(param1:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            if(!this._popUpProxy.isPopupOpen)
            {
               if(_loc5_)
               {
                  if(this._currentZoomPointer < this._zoomStepArray.length - 1)
                  {
                     if(_loc5_ || Boolean(this))
                     {
                        var _loc2_:* = this;
                        §§push(_loc2_._currentZoomPointer);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§push(§§pop() + 1);
                        }
                        var _loc3_:* = §§pop();
                        if(!_loc4_)
                        {
                           _loc2_._currentZoomPointer = _loc3_;
                        }
                        if(_loc5_)
                        {
                        }
                     }
                     addr135:
                     facade.sendNotification(ApplicationNotificationConstants.FIELD_ZOOMED,param1);
                  }
               }
               addr96:
               this._isoView.currentZoom = this._zoomValue;
               addr94:
               if(_loc5_ || param1)
               {
                  this.adjustField();
                  if(_loc5_ || param1)
                  {
                     addr122:
                     this._optionsProxy.buttonChanged(OptionsMenuNavigationConstants.TOGGLE_ZOOM,false);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr135);
            }
            §§goto(addr140);
         }
         this._zoomValue = this._zoomStepArray[this._currentZoomPointer];
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(this._isoView);
            if(!(_loc4_ && param1))
            {
               if(§§pop().currentZoom != this._zoomValue)
               {
                  if(!_loc4_)
                  {
                     §§goto(addr94);
                  }
               }
               addr140:
               return;
            }
            §§goto(addr96);
         }
         §§goto(addr122);
      }
      
      public function zoomOut(param1:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            if(!this._popUpProxy.isPopupOpen)
            {
               if(!(_loc4_ && _loc2_))
               {
                  if(this._currentZoomPointer > 0)
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        var _loc2_:* = this;
                        §§push(_loc2_._currentZoomPointer);
                        if(!_loc4_)
                        {
                           §§push(§§pop() - 1);
                        }
                        var _loc3_:* = §§pop();
                        if(_loc5_)
                        {
                           _loc2_._currentZoomPointer = _loc3_;
                        }
                        if(!_loc4_)
                        {
                           this._zoomValue = this._zoomStepArray[this._currentZoomPointer];
                           if(_loc5_ || Boolean(_loc2_))
                           {
                           }
                        }
                        §§push(this._isoView);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           if(§§pop().currentZoom != this._zoomValue)
                           {
                              if(_loc5_)
                              {
                              }
                           }
                        }
                        addr98:
                        §§pop().currentZoom = this._zoomValue;
                        if(_loc5_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr98);
                     §§push(this._isoView);
                  }
               }
               this.adjustField();
               if(_loc5_)
               {
                  this._optionsProxy.buttonChanged(OptionsMenuNavigationConstants.TOGGLE_ZOOM,true);
                  if(_loc5_)
                  {
                  }
               }
            }
            §§goto(addr132);
         }
         facade.sendNotification(ApplicationNotificationConstants.FIELD_ZOOMED,param1);
         addr132:
      }
      
      public function toggleBetterPerformance(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._enableBetterPerformance = param1;
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.active = false;
         }
      }
      
      public function get active() : Boolean
      {
         return this._active;
      }
      
      public function set active(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._active);
            if(_loc2_)
            {
               §§push(!§§pop());
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_ || _loc3_)
                           {
                              §§push(param1);
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 addr131:
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && param1))
                                    {
                                       addr141:
                                       this._isoView.removeEventListener(MouseEvent.MOUSE_WHEEL,this.wheel);
                                       addr139:
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                    }
                                    addr160:
                                    this._background.removeEventListener(MouseEvent.MOUSE_WHEEL,this.wheel);
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                 }
                                 this._active = param1;
                              }
                              addr97:
                              §§push(§§pop());
                              if(_loc2_ || _loc3_)
                              {
                              }
                              §§pop();
                              if(_loc3_ && _loc3_)
                              {
                              }
                              §§goto(addr139);
                           }
                           §§goto(addr177);
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(this._isoView);
                           if(_loc2_ || param1)
                           {
                              §§pop().addEventListener(MouseEvent.MOUSE_WHEEL,this.wheel);
                              if(_loc2_ || _loc2_)
                              {
                                 this._background.addEventListener(MouseEvent.MOUSE_WHEEL,this.wheel);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§goto(addr160);
                              }
                              addr177:
                              return;
                           }
                           §§goto(addr141);
                        }
                     }
                     else
                     {
                        §§push(this._active);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr97);
                        }
                        §§goto(addr131);
                     }
                     §§goto(addr131);
                  }
                  addr106:
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr97);
                     }
                  }
                  §§goto(addr131);
               }
            }
            §§goto(addr106);
            §§push(§§pop());
         }
         §§push(param1);
         if(_loc2_ || _loc3_)
         {
            §§push(!§§pop());
         }
         §§goto(addr131);
      }
      
      public function set zoomSmoothTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._zoomSmoothTime = param1;
         }
      }
      
      public function get mouseWheelMultiplier() : Number
      {
         return this._mouseWheelMultiplier;
      }
      
      public function set mouseWheelMultiplier(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._mouseWheelMultiplier = param1;
         }
      }
   }
}

