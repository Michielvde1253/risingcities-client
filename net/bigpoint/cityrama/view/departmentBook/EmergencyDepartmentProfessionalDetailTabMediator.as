package net.bigpoint.cityrama.view.departmentBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.DepartmentProfessionalDetailInfoVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.AddSkillpointEvent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.ProfessionalDetailTabComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyDepartmentProfessionalDetailTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "EmergencyDepartmentProfessionalDetailTabMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "EmergencyDepartmentProfessionalDetailTabMediator";
      }
      
      private var _dTP:DepartmentTabProxy;
      
      private var _component:ProfessionalDetailTabComponent;
      
      private var _data:DepartmentProfessionalDetailInfoVo;
      
      public function EmergencyDepartmentProfessionalDetailTabMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super(NAME,param1);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(!this._component)
            {
               if(_loc1_)
               {
               }
               this.setLayerData();
               §§goto(addr35);
            }
            addr31:
            this.removeListener();
            if(_loc1_)
            {
               §§goto(addr35);
            }
            §§goto(addr51);
         }
         this._component = new ProfessionalDetailTabComponent();
         if(_loc1_ || _loc1_)
         {
            §§goto(addr31);
         }
         addr35:
         if(!(_loc2_ && _loc1_))
         {
            addr51:
            this.container.contentGroup.addElement(this._component);
            if(!_loc2_)
            {
               this.setupListener();
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr88);
            }
         }
         if(this._data.department == ServerTagConstants.FIRE_DEPARTMENT)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr88);
            }
         }
         addr88:
         sendNotification(VirtualTaskNotificationInterest.FIRE_DEPARTMENT_DETAIL_LAYER_OPENED);
      }
      
      private function setLayerData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._data = this.departmentTabProxy.displayedProfessionalVo;
            if(_loc2_)
            {
               this._component.data = this._data;
            }
         }
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._component);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr47);
         }
         §§push(this._component);
         if(_loc2_)
         {
            addr47:
            §§pop().addEventListener(AddSkillpointEvent.ADD,this.handleSkillPointAdded);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this._component);
               if(!_loc1_)
               {
                  addr86:
                  §§push("buyOperation");
                  if(_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleByOperation);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(this._component);
                     }
                  }
                  §§pop().addEventListener(§§pop(),this.handleFire);
               }
               §§goto(addr86);
               §§push("fireProfessional");
            }
            return;
         }
         §§goto(addr86);
      }
      
      private function handleByOperation(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr31);
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_EMERGENCY_REHIRE_PROFESSIONAL,this._data.profId);
         addr31:
      }
      
      private function handleFire(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_FIRE,this._data.profId);
         addr26:
      }
      
      private function handleSkillPointAdded(param1:AddSkillpointEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SPEND_SKILLPOINT,{
               "profId":param1.professionalId,
               "attributeType":param1.attributeType,
               "amount":1
            });
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.onRemove();
            if(_loc2_)
            {
               this.removeListener();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._component);
            if(!(_loc2_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  §§push(this._component);
                  if(_loc1_ || _loc1_)
                  {
                     §§pop().removeEventListener(AddSkillpointEvent.ADD,this.handleSkillPointAdded);
                     if(!_loc2_)
                     {
                        §§push(this._component);
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr88);
                  }
               }
               addr85:
               §§pop().removeEventListener("fireProfessional",this.handleFire);
               §§goto(addr88);
            }
            §§push("buyOperation");
            if(_loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.handleByOperation);
               if(_loc2_)
               {
               }
               addr88:
               return;
            }
         }
         §§goto(addr85);
         §§push(this._component);
      }
      
      public function get container() : EmergencyDepartmentBook
      {
         return super.viewComponent as EmergencyDepartmentBook;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.DEPARTMENT_PROFESIONAL_UPDATE,ApplicationNotificationConstants.PROFESSIONALS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && _loc3_))
         {
            §§push(ApplicationNotificationConstants.DEPARTMENT_PROFESIONAL_UPDATE);
            if(_loc3_)
            {
               §§goto(addr75);
            }
            addr75:
            §§push(_loc2_);
            if(!_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        addr79:
                     }
                  }
                  §§goto(addr84);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.PROFESSIONALS_CHANGED);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr84:
            switch(§§pop())
            {
               case 0:
                  this.setLayerData();
                  if(_loc3_)
                  {
                     break;
                  }
                  addr26:
                  break;
               case 1:
                  this.departmentTabProxy.updateDisplayedProfessional();
                  if(!_loc4_)
                  {
                     §§goto(addr26);
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_)
         {
            §§goto(addr79);
         }
         §§goto(addr84);
      }
      
      private function get departmentTabProxy() : DepartmentTabProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._dTP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr42:
               §§push(this._dTP);
            }
            return §§pop();
         }
         this._dTP = facade.retrieveProxy(DepartmentTabProxy.NAME) as DepartmentTabProxy;
         §§goto(addr42);
      }
   }
}

