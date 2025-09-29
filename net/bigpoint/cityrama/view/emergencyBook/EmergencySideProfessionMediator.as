package net.bigpoint.cityrama.view.emergencyBook
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.SideProfessionalComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencySideProfessionMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "EmergencySideProfessionMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "EmergencySideProfessionMediator";
      }
      
      private var _originalData:EmergencyAssignVo;
      
      public function EmergencySideProfessionMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super(NAME,param1);
         }
      }
      
      override public function getMediatorName() : String
      {
         return EmergencySideProfessionMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECTED,ApplicationNotificationConstants.PROFESSIONAL_SLOT_REMOVED,ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECT_TEMPORARY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:EmergencyLayerProxy = null;
         var _loc3_:EmergencyBookMediator = null;
         var _loc4_:SpecialistDetailGridMediator = null;
         var _loc5_:EmergencyAssignVo = null;
         var _loc6_:ProfessionalSlotVo = null;
         var _loc7_:ProfessionalSlotVo = null;
         var _loc8_:ProfessionalListInfoVo = null;
         var _loc9_:* = param1.getName();
         if(!(_loc12_ && Boolean(param1)))
         {
            §§push(ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECTED);
            if(_loc11_)
            {
               §§push(_loc9_);
               if(!_loc12_)
               {
                  §§goto(addr339);
               }
               addr338:
               if(§§pop() === §§pop())
               {
                  addr339:
                  if(§§pop() === §§pop())
                  {
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(!_loc11_)
                        {
                           addr334:
                        }
                     }
                     §§goto(addr347);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECT_TEMPORARY);
                     if(_loc12_ && Boolean(_loc2_))
                     {
                     }
                     addr337:
                     §§push(_loc9_);
                  }
                  §§push(2);
                  if(_loc12_)
                  {
                  }
                  §§goto(addr347);
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr347);
            }
            §§push(_loc9_);
            if(_loc11_ || Boolean(this))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc11_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr347);
               }
               else
               {
                  §§goto(addr337);
                  §§push(ApplicationNotificationConstants.PROFESSIONAL_SLOT_REMOVED);
               }
               §§goto(addr339);
            }
            §§goto(addr338);
         }
         §§push(1);
         if(!_loc12_)
         {
            §§goto(addr334);
         }
         addr347:
         switch(§§pop())
         {
            case 0:
               _loc2_ = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
               _loc3_ = facade.retrieveMediator(EmergencyBookMediator.NAME) as EmergencyBookMediator;
               _loc4_ = facade.retrieveMediator(SpecialistDetailGridMediator.NAME) as SpecialistDetailGridMediator;
               if(_loc11_)
               {
                  _loc2_.assignProfToSlot(_loc3_.billboardObjectVo,_loc4_.slotNumber);
               }
               _loc5_ = _loc2_.getEmergencyAssignVo(_loc3_.billboardObjectVo);
               for each(_loc7_ in _loc5_.professionalSlots)
               {
                  if(_loc7_.slotNumber == _loc4_.slotNumber)
                  {
                     _loc6_ = _loc7_;
                     break;
                  }
               }
               if(_loc11_ || Boolean(_loc2_))
               {
                  §§push(this.component);
                  if(_loc11_)
                  {
                     §§pop().currentData = _loc5_;
                     if(_loc11_ || Boolean(param1))
                     {
                     }
                     addr124:
                     break;
                  }
                  addr122:
                  §§pop().professionalData = _loc6_;
                  §§goto(addr124);
               }
               §§goto(addr122);
               §§push(this.component);
            case 1:
               _loc8_ = param1.getBody() as ProfessionalListInfoVo;
               if(_loc8_.profId == this.component.professionalId)
               {
                  break;
               }
               _loc2_ = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
               _loc3_ = facade.retrieveMediator(EmergencyBookMediator.NAME) as EmergencyBookMediator;
               _loc4_ = facade.retrieveMediator(SpecialistDetailGridMediator.NAME) as SpecialistDetailGridMediator;
               if(!(_loc12_ && Boolean(param1)))
               {
                  _loc2_.assignTemporaryProfToSlot(_loc3_.billboardObjectVo,_loc4_.slotNumber,_loc8_.profId);
               }
               _loc5_ = _loc2_.getEmergencyAssignVo(_loc3_.billboardObjectVo);
               for each(_loc7_ in _loc5_.professionalSlots)
               {
                  if(_loc7_.slotNumber == _loc4_.slotNumber)
                  {
                     _loc6_ = _loc7_;
                     break;
                  }
               }
               if(!_loc12_)
               {
                  §§push(this.component);
                  if(_loc11_)
                  {
                     §§pop().currentData = _loc5_;
                     if(!(_loc12_ && Boolean(_loc2_)))
                     {
                        §§push(this.component);
                     }
                  }
                  §§pop().professionalData = _loc6_;
               }
               break;
            case 2:
               _loc2_ = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
               _loc3_ = facade.retrieveMediator(EmergencyBookMediator.NAME) as EmergencyBookMediator;
               _loc5_ = _loc2_.getEmergencyAssignVo(_loc3_.billboardObjectVo);
               if(_loc11_)
               {
                  this.component.originalData = _loc5_;
               }
         }
      }
      
      public function get component() : SideProfessionalComponent
      {
         return super.viewComponent as SideProfessionalComponent;
      }
      
      public function get originalData() : EmergencyAssignVo
      {
         return this._originalData;
      }
      
      public function set originalData(param1:EmergencyAssignVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._originalData = param1;
         }
      }
   }
}

