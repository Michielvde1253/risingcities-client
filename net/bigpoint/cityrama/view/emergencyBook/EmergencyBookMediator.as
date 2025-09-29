package net.bigpoint.cityrama.view.emergencyBook
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import mx.core.UIComponent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencySuccessBarVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.*;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "EmergencyBookMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "EmergencyBookMediator";
      }
      
      private var _billboardObjectVo:BillboardObjectVo;
      
      private var _slotMode:Boolean;
      
      public function EmergencyBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      override public function getMediatorName() : String
      {
         return EmergencyBookMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.EMERGENCY_SUB_CONTENT_READY,ApplicationNotificationConstants.EMERGENCY_SIDE_CONTENT_READY,ApplicationNotificationConstants.EMERGENCY_END,ApplicationNotificationConstants.EMERGENCY_VALUES_CHANGED,ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECT_TEMPORARY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(ApplicationNotificationConstants.EMERGENCY_SUB_CONTENT_READY);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ || Boolean(param1)))
                     {
                        addr218:
                        §§push(1);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                     addr255:
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.EMERGENCY_SIDE_CONTENT_READY);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr265:
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        addr268:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              addr283:
                              §§push(3);
                              if(_loc4_ && Boolean(this))
                              {
                              }
                           }
                        }
                        else
                        {
                           addr294:
                           §§push(ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECT_TEMPORARY);
                           §§push(_loc2_);
                        }
                        addr296:
                        §§push(4);
                        if(_loc3_)
                        {
                           addr299:
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        §§goto(addr296);
                     }
                     else
                     {
                        §§push(5);
                     }
                  }
                  §§goto(addr304);
               }
               addr244:
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(2);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§goto(addr255);
                     }
                     else
                     {
                        §§goto(addr299);
                     }
                  }
                  §§goto(addr304);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.EMERGENCY_END);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr265);
                  }
                  §§goto(addr294);
               }
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr218);
                  }
                  else
                  {
                     §§goto(addr283);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.EMERGENCY_VALUES_CHANGED);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(_loc2_);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§goto(addr244);
                     }
                     §§goto(addr265);
                  }
                  §§goto(addr294);
               }
               §§goto(addr304);
            }
            §§goto(addr268);
         }
         §§push(0);
         if(_loc4_ && _loc3_)
         {
            §§goto(addr255);
         }
         addr304:
         loop4:
         switch(§§pop())
         {
            case 0:
               loop0:
               while(true)
               {
                  §§push(this.component);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(!§§pop().contentLeft.numElements)
                     {
                        if(_loc3_)
                        {
                           §§push(this.component);
                           if(!_loc4_)
                           {
                              §§pop().contentLeft.addElement(param1.getBody() as UIComponent);
                              if(_loc4_)
                              {
                                 addr114:
                              }
                              break loop4;
                           }
                           addr140:
                           while(true)
                           {
                              §§pop().sideContainer.removeElementAt(0);
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              break;
                           }
                           addr140:
                           break loop4;
                           addr75:
                        }
                        while(true)
                        {
                           §§push(this.component);
                           if(_loc4_)
                           {
                           }
                           break loop0;
                        }
                        addr85:
                     }
                     else
                     {
                        §§push(this.component);
                        if(_loc3_ || Boolean(this))
                        {
                           §§pop().contentLeft.removeElementAt(0);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              continue;
                           }
                        }
                        §§goto(addr140);
                     }
                     while(true)
                     {
                        if(!§§pop().sideContainer.numElements)
                        {
                           if(!(_loc4_ && _loc3_))
                           {
                              §§push(this.component);
                              break loop0;
                           }
                           break loop4;
                        }
                        §§push(this.component);
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr75);
                        }
                        break loop0;
                     }
                  }
                  break;
               }
               §§pop().sideContainer.addElement(param1.getBody() as UIComponent);
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr114);
               }
               else
               {
                  §§goto(addr140);
               }
            case 1:
               §§goto(addr85);
            case 2:
               if(!this._slotMode)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.startEnabledCheck();
                     if(_loc3_ || Boolean(_loc2_))
                     {
                     }
                     break;
                  }
               }
               else
               {
                  this.previewValues();
                  if(_loc4_)
                  {
                     addr160:
                     break;
                  }
               }
               §§goto(addr140);
            case 3:
               this.handleClose(null);
               if(_loc3_)
               {
               }
               break;
            case 4:
               this.previewValues();
               if(!_loc4_)
               {
                  §§goto(addr160);
               }
         }
      }
      
      private function previewValues() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         var _loc2_:EmergencyAssignVo = _loc1_.getEmergencyAssignVo(this.billboardObjectVo);
         var _loc3_:EmergencySuccessBarVo = new EmergencySuccessBarVo(_loc2_.maxSuccessChance);
         if(_loc4_)
         {
            _loc3_.advanceVisible = true;
            if(_loc5_)
            {
            }
            addr64:
            this.component.successBarComponent.advanceProgress = _loc2_.currentSuccessChance;
            addr68:
            return;
            addr62:
         }
         §§push(this.component);
         if(!_loc5_)
         {
            §§pop().successProgress = _loc3_;
            if(!_loc5_)
            {
               §§goto(addr62);
            }
            §§goto(addr68);
         }
         §§goto(addr64);
      }
      
      public function startEnabledCheck() : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:ProfessionalSlotVo = null;
         var _loc5_:EmergencySuccessBarVo = null;
         var _loc1_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         var _loc2_:EmergencyAssignVo = _loc1_.getEmergencyAssignVo(this.billboardObjectVo);
         if(_loc9_)
         {
            §§push(this._slotMode);
            if(_loc9_)
            {
               if(§§pop())
               {
               }
               addr78:
               §§push(false);
            }
            var _loc3_:* = §§pop();
            for each(_loc4_ in _loc2_.professionalSlots)
            {
               §§push(_loc4_.empty);
               if(_loc9_)
               {
                  if(!§§pop())
                  {
                     addr107:
                     if(_loc9_ || Boolean(_loc1_))
                     {
                        §§push(true);
                     }
                     break;
                  }
                  continue;
               }
               _loc3_ = §§pop();
               §§goto(addr107);
            }
            if(!_loc8_)
            {
               if(_loc3_)
               {
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     §§push(this.component);
                     if(!_loc8_)
                     {
                        §§pop().startEnabled();
                        if(_loc8_ && Boolean(_loc2_))
                        {
                        }
                     }
                     §§goto(addr146);
                  }
               }
               else
               {
                  §§push(this.component);
               }
               §§pop().startDisabled();
               §§goto(addr146);
            }
            addr146:
            return;
         }
         _loc5_ = new EmergencySuccessBarVo(_loc2_.maxSuccessChance);
         _loc5_.advanceVisible = false;
         if(_loc9_)
         {
            §§push(this.component);
            if(_loc9_)
            {
               §§pop().successProgress = _loc5_;
               if(!(_loc8_ && Boolean(this)))
               {
                  §§push(this.component);
               }
            }
            §§pop().successBarComponent.successProgress = _loc2_.currentSuccessChance;
         }
         §§goto(addr78);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._billboardObjectVo = param1 as BillboardObjectVo;
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
               this.setupListeners();
               if(_loc2_ || Boolean(this))
               {
                  this.setupInitialValues();
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               sendNotification(VirtualTaskNotificationInterest.EMERGENCY_BOOK_OPENED);
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc1_ || _loc1_)
            {
               sendNotification(VirtualTaskNotificationInterest.EMERGENCY_BOOK_CLOSED);
            }
         }
      }
      
      private function setupInitialValues() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:LocalStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         var _loc2_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         var _loc3_:EmergencyZoneLayerVo = _loc2_.getEmergencyZoneLayerVo(this.billboardObjectVo);
         if(_loc4_ || Boolean(_loc3_))
         {
            §§push(this.component);
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               §§pop().data = _loc3_;
               §§goto(addr94);
            }
            §§pop().successProgress = new EmergencySuccessBarVo(_loc3_.maxSolvingPossibility);
            if(!(_loc5_ && Boolean(this)))
            {
               if(_loc1_.userdata.showEmergencyZoneLayer)
               {
                  if(!_loc5_)
                  {
                     §§goto(addr94);
                  }
               }
               else
               {
                  facade.sendNotification(ApplicationNotificationConstants.SHOW_SPECIALIST_SLOTS_IN_EMERGENCY_LAYER);
               }
               §§goto(addr94);
            }
         }
         addr94:
         if(_loc4_ || Boolean(this))
         {
            §§push(this.component);
         }
         facade.sendNotification(ApplicationNotificationConstants.SHOW_COVERAGE_IN_EMERGENCY_LAYER);
         if(_loc5_)
         {
         }
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_)
               {
                  §§push(this.component);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(EmergencyBook.NEXT);
                     if(_loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleNextClick);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           addr190:
                           §§push(this.component);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(EmergencyBook.START);
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              addr97:
                              §§pop().addEventListener(§§pop(),this.handleSelectClick);
                              if(!_loc2_)
                              {
                                 §§push(this.component);
                                 if(_loc2_)
                                 {
                                 }
                                 addr175:
                                 §§pop().addEventListener(EmergencyDataGridComponent.SELECT_ITEM_EVENT.type,this.handleSelectClick);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    addr188:
                                    §§push(this.component);
                                 }
                              }
                           }
                           §§pop().backButton.addEventListener(MouseEvent.CLICK,this.handleBackClicked);
                        }
                        addr138:
                        §§push(this.component);
                        if(_loc1_ || Boolean(this))
                        {
                        }
                        §§goto(addr175);
                     }
                     §§pop().addEventListener(§§pop(),this.handleStartClick);
                     if(!_loc2_)
                     {
                        §§push(this.component);
                        if(!_loc2_)
                        {
                           §§push(EmergencyBook.SELECT);
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr97);
                           }
                           addr128:
                           §§pop().addEventListener(§§pop(),this.handleSlotClick);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr138);
                           }
                           §§goto(addr188);
                        }
                     }
                     addr159:
                     §§push(this.component);
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr175);
                     }
                     §§goto(addr190);
                  }
                  addr149:
                  §§pop().addEventListener(EmergencyDataGridComponent.ITEM_SELECTED,this.handleSpecialistSelected);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr159);
                  }
                  §§goto(addr188);
               }
               return;
            }
            §§push(EmergencySuccessBarComponent.BUBBLE_CLICKED);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.handleShowCoverage);
               if(_loc2_)
               {
               }
               §§goto(addr188);
            }
            §§goto(addr149);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§push(SpecialistSlotItemrenderer.SPECIALIST_SLOT_CLICKED);
            if(_loc1_)
            {
               §§goto(addr128);
            }
         }
         §§goto(addr149);
      }
      
      private function handleStartClick(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.START_EMERGENCY_HANDLING,this.billboardObjectVo);
         }
         var _loc2_:Point = new Point(this.component.width / 2,this.component.height / 2);
         _loc2_ = this.component.localToGlobal(_loc2_);
         if(_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,new DropIconVO(ServerResConst.RESOURCE_EXPERIENCE,_loc2_));
            if(_loc4_ && _loc3_)
            {
            }
            §§goto(addr85);
         }
         this.component.startButton.enabled = false;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr85);
         }
         addr85:
         TweenMax.delayedCall(1,this.handleClose,[null]);
      }
      
      private function handleSelectClick(param1:Event) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_)
         {
            facade.sendNotification(ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECTED);
            if(_loc6_ || Boolean(this))
            {
            }
            var _loc2_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
            var _loc3_:EmergencyAssignVo = _loc2_.getEmergencyAssignVo(this.billboardObjectVo);
            var _loc4_:EmergencySuccessBarVo = new EmergencySuccessBarVo(_loc3_.maxSuccessChance);
            _loc4_.advanceVisible = false;
            §§goto(addr31);
         }
         facade.sendNotification(ApplicationNotificationConstants.SHOW_SPECIALIST_SLOTS_IN_EMERGENCY_LAYER);
         addr31:
         if(!_loc5_)
         {
            this.component.successProgress = _loc4_;
            if(_loc6_ || Boolean(_loc3_))
            {
               this._slotMode = false;
               if(_loc6_ || Boolean(_loc3_))
               {
               }
            }
            this.startEnabledCheck();
         }
      }
      
      private function handleSpecialistSelected(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            sendNotification(VirtualTaskNotificationInterest.EMERGENCY_BOOK_PROFESSIONAL_SELECTED);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr41);
         }
         this.component.selectEnabled();
         addr41:
      }
      
      private function handleSlotClick(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(!_loc6_)
         {
            this._slotMode = true;
            if(!_loc6_)
            {
               sendNotification(VirtualTaskNotificationInterest.EMERGENCY_BOOK_PROFESSIONAL_SLOT_CLICKED);
            }
         }
         var _loc2_:ProfessionalSlotVo = param1.target.data as ProfessionalSlotVo;
         if(_loc7_ || Boolean(param1))
         {
            facade.sendNotification(ApplicationNotificationConstants.SHOW_SPECIALIST_DETAILS_IN_EMERGENCY_LAYER,_loc2_);
         }
         var _loc3_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         var _loc4_:EmergencyAssignVo = _loc3_.getEmergencyAssignVo(this.billboardObjectVo);
         var _loc5_:EmergencySuccessBarVo = new EmergencySuccessBarVo(_loc4_.maxSuccessChance);
         _loc5_.advanceVisible = true;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(this.component);
            if(_loc7_)
            {
               §§pop().successProgress = _loc5_;
               if(_loc7_)
               {
                  §§push(this.component);
               }
            }
            §§pop().selectDisabled();
         }
      }
      
      private function handleShowCoverage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            facade.sendNotification(ApplicationNotificationConstants.SHOW_COVERAGE_IN_EMERGENCY_LAYER);
         }
      }
      
      private function handleNextClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.SHOW_SPECIALIST_SLOTS_IN_EMERGENCY_LAYER);
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      public function get component() : EmergencyBook
      {
         return super.viewComponent as EmergencyBook;
      }
      
      public function get billboardObjectVo() : BillboardObjectVo
      {
         return this._billboardObjectVo;
      }
      
      private function handleBackClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            sendNotification(ApplicationNotificationConstants.SHOW_SPECIALIST_SLOTS_IN_EMERGENCY_LAYER);
         }
      }
   }
}

