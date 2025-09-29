package net.bigpoint.field3d.controlls.mousecontrol
{
   import as3isolib.display.IsoView;
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.horizon.HorizonProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import spark.components.Group;
   
   public class MouseDragFieldMoveControl extends Proxy
   {
      private const SKIP_EVENT_AMOUNT:int = 10;
      
      private var _isoView:IsoView;
      
      private var _active:Boolean = false;
      
      private var _isDragging:Boolean = false;
      
      private var _tolerancePoint:Point;
      
      private var _skipEventFactor:int = 0;
      
      private var _enableBetterPerformance:Boolean;
      
      private var _panPt:Pt;
      
      private var _flexLayer:Group;
      
      private var _background:Sprite;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      public function MouseDragFieldMoveControl(param1:IsoView, param2:Sprite)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super();
            if(_loc4_)
            {
               this._background = param2;
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._isoView = param1;
                  if(_loc4_)
                  {
                  }
                  addr64:
                  this.active = true;
               }
               §§goto(addr67);
            }
         }
         this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr64);
         }
         addr67:
      }
      
      private function get horizonProxy() : HorizonProxy
      {
         return facade.retrieveProxy(HorizonProxy.NAME) as HorizonProxy;
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._tolerancePoint = new Point(param1.stageX,param1.stageY);
            if(_loc3_ || Boolean(this))
            {
               this._panPt = new Pt(this._tolerancePoint.x,this._tolerancePoint.y);
               if(!_loc2_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr81);
               }
               if(this._active)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this._isDragging = true;
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr81);
                     }
                  }
               }
               addr81:
               this._background.stage.addEventListener(MouseEvent.MOUSE_UP,this.OnGlobalUP);
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr110);
            }
            this._background.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
            if(_loc3_ || _loc2_)
            {
               addr110:
               this._background.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
               if(_loc3_)
               {
                  §§push(this._isoView);
                  if(_loc3_)
                  {
                     §§pop().addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr144:
                  §§pop().addEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
               }
               return;
            }
         }
         §§goto(addr144);
         §§push(this._isoView);
      }
      
      private function onMouseMoveHandler(param1:MouseEvent) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:Pt = null;
         if(!(_loc9_ && _loc2_))
         {
            facade.sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
            if(_loc8_ || _loc2_)
            {
               if(this._enableBetterPerformance)
               {
                  if(!_loc9_)
                  {
                     var _loc6_:* = this;
                     §§push(_loc6_._skipEventFactor);
                     if(_loc8_)
                     {
                        §§push(§§pop() - 1);
                     }
                     var _loc7_:* = §§pop();
                     if(_loc8_)
                     {
                        _loc6_._skipEventFactor = _loc7_;
                     }
                     if(_loc8_)
                     {
                        if(this._skipEventFactor >= 0)
                        {
                           if(_loc9_ && Boolean(param1))
                           {
                           }
                        }
                     }
                  }
                  this._skipEventFactor = this.SKIP_EVENT_AMOUNT;
               }
               var _loc2_:Point = new Point(Math.abs(param1.stageX),Math.abs(param1.stageY));
               §§push(this._panPt.x - _loc2_.x);
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
               }
               var _loc3_:* = §§pop();
               §§push(this._panPt.y - _loc2_.y);
               if(_loc8_)
               {
                  §§push(§§pop());
               }
               var _loc4_:* = §§pop();
               if(_loc8_)
               {
                  if(Point.distance(this._tolerancePoint,_loc2_) > 30)
                  {
                  }
                  §§goto(addr204);
               }
               §§push(§§findproperty(Pt));
               §§push(this._isoView.currentX);
               if(!(_loc9_ && Boolean(this)))
               {
                  §§goto(addr152);
               }
               §§push(this._isoView.currentY);
               if(!_loc9_)
               {
                  §§goto(addr152);
               }
               addr152:
               §§push(_loc3_);
               if(_loc8_)
               {
                  §§push(§§pop() + §§pop());
               }
               _loc5_ = new §§pop().Pt(§§pop(),§§pop() + _loc4_);
               if(!(_loc9_ && _loc3_))
               {
                  this.showPosition(_loc5_);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§push(this._panPt);
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§pop().x = Math.abs(_loc2_.x);
                        if(_loc8_)
                        {
                        }
                     }
                     addr199:
                     §§pop().y = Math.abs(_loc2_.y);
                  }
                  §§goto(addr199);
                  §§push(this._panPt);
               }
               addr204:
               return;
            }
         }
      }
      
      public function clampPositionToPlayfield(param1:Pt) : Pt
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         if(_loc9_ || Boolean(param1))
         {
            §§push(this._isoView);
            if(_loc9_ || _loc3_)
            {
               §§push(§§pop() == null);
               if(!_loc8_)
               {
                  if(!§§pop())
                  {
                     if(_loc8_)
                     {
                     }
                  }
                  addr53:
                  if(§§pop())
                  {
                     if(_loc8_ && Boolean(this))
                     {
                     }
                  }
                  addr65:
                  §§push(this._isoView.stage.stageWidth * 0.5);
                  if(!(_loc8_ && _loc3_))
                  {
                     §§push(§§pop() / this._isoView.currentZoom);
                     if(_loc9_)
                     {
                        §§push(§§pop());
                     }
                  }
                  var _loc2_:* = §§pop();
                  §§push(this._isoView.stage.stageHeight * 0.5);
                  if(!_loc8_)
                  {
                     §§push(§§pop() / this._isoView.currentZoom);
                     if(_loc8_)
                     {
                     }
                     addr99:
                     var _loc3_:* = §§pop();
                     §§push(HorizionSettingsVo.maxWidthMotionLimit(this._playfieldProxy.config.gfxId));
                     if(_loc9_)
                     {
                        §§push(§§pop());
                     }
                     var _loc4_:* = §§pop();
                     §§push(HorizionSettingsVo.maxHeightMotionLimit(this._playfieldProxy.config.gfxId));
                     if(!(_loc8_ && Boolean(this)))
                     {
                        §§push(§§pop());
                     }
                     var _loc5_:* = §§pop();
                     §§push(HorizionSettingsVo.minPositionX(this._playfieldProxy.config.gfxId));
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                     }
                     var _loc6_:* = §§pop();
                     §§push(HorizionSettingsVo.minPositionY(this._playfieldProxy.config.gfxId));
                     if(_loc9_ || _loc2_)
                     {
                        §§push(§§pop());
                     }
                     var _loc7_:* = §§pop();
                     if(_loc9_)
                     {
                        §§push(param1.x - _loc2_);
                        if(_loc9_)
                        {
                           §§push(_loc6_);
                           if(_loc9_)
                           {
                              if(§§pop() < §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    §§push(param1);
                                    §§push(_loc6_);
                                    if(!_loc8_)
                                    {
                                       §§push(§§pop() + _loc2_);
                                    }
                                    §§pop().x = §§pop();
                                    if(_loc9_ || Boolean(param1))
                                    {
                                    }
                                    §§goto(addr248);
                                 }
                                 addr205:
                                 §§push(param1);
                                 §§push(_loc6_);
                                 if(_loc9_ || Boolean(param1))
                                 {
                                    §§push(_loc4_);
                                    if(!_loc8_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc9_ || Boolean(this))
                                       {
                                          §§push(_loc2_);
                                       }
                                    }
                                    §§push(§§pop() - §§pop());
                                 }
                                 §§pop().x = §§pop();
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    addr235:
                                    §§push(param1.y - _loc3_);
                                 }
                                 §§goto(addr262);
                              }
                              if(param1.x + _loc2_ > _loc6_ + _loc4_)
                              {
                                 if(!(_loc8_ && _loc3_))
                                 {
                                    §§goto(addr205);
                                 }
                              }
                              §§goto(addr235);
                           }
                           addr240:
                           if(§§pop() < §§pop())
                           {
                              if(_loc8_ && _loc3_)
                              {
                              }
                              §§goto(addr248);
                           }
                           §§goto(addr262);
                        }
                        §§goto(addr240);
                        §§push(_loc7_);
                     }
                     §§push(param1);
                     §§push(_loc7_);
                     if(_loc9_)
                     {
                        §§push(_loc5_);
                        if(!(_loc8_ && Boolean(this)))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc9_)
                           {
                           }
                           §§goto(addr301);
                        }
                        addr300:
                        addr301:
                        §§pop().y = §§pop();
                        addr248:
                        §§push(param1);
                        §§push(_loc7_);
                        if(_loc9_)
                        {
                           §§push(§§pop() + _loc3_);
                        }
                        §§pop().y = §§pop();
                        if(_loc9_ || _loc3_)
                        {
                           addr262:
                           if(param1.y + _loc3_ > _loc7_ + _loc5_)
                           {
                              if(_loc8_ && Boolean(this))
                              {
                              }
                           }
                        }
                        return param1;
                        §§push(§§pop() - §§pop());
                     }
                     §§goto(addr300);
                     §§push(_loc3_);
                  }
                  §§goto(addr99);
                  §§push(§§pop());
               }
               §§pop();
               if(_loc9_ || _loc3_)
               {
                  §§push(this._isoView);
                  if(_loc8_)
                  {
                  }
                  §§goto(addr65);
               }
            }
            §§goto(addr53);
            §§push(§§pop().stage == null);
         }
         return param1;
      }
      
      public function showPosition(param1:Pt) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            §§push(this._isoView);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(§§pop() == null);
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        §§goto(addr50);
                     }
                  }
               }
               §§goto(addr46);
            }
            addr43:
            addr46:
            if(§§pop())
            {
               if(!_loc4_)
               {
                  return;
               }
            }
            addr50:
            var _loc2_:Pt = this.clampPositionToPlayfield(param1);
            if(!_loc4_)
            {
               this._isoView.panTo(_loc2_.x,_loc2_.y);
            }
            var _loc3_:Point = IsoMath.isoToScreen(new Pt(0,0,0));
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               this._flexLayer.x = -this._isoView.currentX * this._isoView.currentZoom + _loc3_.x + this._isoView.stage.stageWidth / 2;
               if(_loc5_ || Boolean(_loc2_))
               {
                  this._flexLayer.y = -this._isoView.currentY * this._isoView.currentZoom + _loc3_.y + this._isoView.stage.stageHeight / 2;
                  if(_loc5_)
                  {
                     this.horizonProxy.updatePosition(this._flexLayer.x,this._flexLayer.y,this._isoView.currentZoom);
                  }
               }
            }
            return;
            §§push(§§pop().stage == null);
         }
         §§goto(addr43);
         §§push(this._isoView);
      }
      
      private function OnGlobalUP(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._isDragging = false;
            if(_loc2_ || _loc3_)
            {
               this._background.stage.removeEventListener(MouseEvent.MOUSE_UP,this.OnGlobalUP);
               if(_loc2_)
               {
                  §§push(this._isoView);
                  if(_loc2_ || Boolean(param1))
                  {
                     §§pop().removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                     §§goto(addr105);
                  }
                  §§pop().removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr105);
               }
               §§goto(addr98);
            }
         }
         this._background.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
         if(_loc2_ || _loc3_)
         {
            addr98:
            this._background.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
            §§goto(addr105);
         }
         addr105:
         if(_loc2_ || _loc3_)
         {
            §§push(this._isoView);
         }
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._isDragging = false;
            if(_loc3_)
            {
               §§push(this._isoView);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop().removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                  if(_loc2_ && _loc2_)
                  {
                  }
                  this._background.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                  addr63:
                  if(_loc3_)
                  {
                     addr79:
                     this._background.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        facade.sendNotification(ApplicationNotificationConstants.FIELD_RESET);
                     }
                  }
               }
               addr51:
               §§pop().removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr63);
               }
               §§goto(addr79);
            }
            return;
         }
         §§goto(addr51);
         §§push(this._isoView);
      }
      
      public function destroy() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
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
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc2_ || param1)
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && param1))
                        {
                           §§pop();
                           if(_loc2_ || _loc2_)
                           {
                              §§push(param1);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 addr107:
                                 §§push(§§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 addr119:
                                 §§pop();
                                 if(!(_loc3_ && param1))
                                 {
                                    addr127:
                                    §§push(param1);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr172);
                              }
                           }
                           addr88:
                           this._background.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
                           if(_loc3_ && _loc2_)
                           {
                              this._isoView.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
                              addr139:
                              if(_loc3_ && param1)
                              {
                              }
                           }
                           addr169:
                           this._active = param1;
                           §§goto(addr172);
                        }
                        addr131:
                        if(§§pop())
                        {
                           if(_loc2_ || param1)
                           {
                              §§goto(addr139);
                           }
                           addr172:
                           return;
                        }
                        §§goto(addr169);
                     }
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(this._isoView);
                           if(!_loc3_)
                           {
                              §§pop().addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr88);
                              }
                           }
                           §§goto(addr139);
                        }
                        else
                        {
                           §§goto(addr127);
                        }
                     }
                     else
                     {
                        §§push(this._active);
                        if(_loc2_)
                        {
                           §§goto(addr107);
                        }
                        §§goto(addr119);
                     }
                     §§goto(addr107);
                  }
                  addr111:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr107);
                     }
                  }
               }
               §§goto(addr131);
               §§push(!§§pop());
            }
            §§goto(addr111);
            §§push(§§pop());
         }
         this._background.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         §§goto(addr107);
      }
      
      public function toggleBetterPerformance(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._enableBetterPerformance = param1;
         }
      }
      
      public function set flexLayer(param1:Group) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._flexLayer = param1;
         }
      }
   }
}

