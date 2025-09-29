package net.bigpoint.cityrama.view.emergencyBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignListVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.EmergencyDataGridComponent;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.SpecialistDetailsListComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SpecialistDetailGridMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "SpecialistDetailGridMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && SpecialistDetailGridMediator))
      {
         NAME = "SpecialistDetailGridMediator";
      }
      
      public var slotNumber:Number;
      
      private var _eLP:EmergencyLayerProxy;
      
      private var _eBM:EmergencyBookMediator;
      
      public function SpecialistDetailGridMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super(NAME,param1);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr41);
         }
         this.component.addEventListener(EmergencyDataGridComponent.ITEM_SELECTED,this.handleItemSelected);
         addr41:
      }
      
      private function handleItemSelected(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ProfessionalListInfoVo = param1.target.selectedItem as ProfessionalListInfoVo;
         if(_loc3_)
         {
            if(_loc2_.operationsLeft > 0)
            {
               if(_loc3_ || Boolean(this))
               {
                  facade.sendNotification(ApplicationNotificationConstants.DATA_GRID_PROFESSIONAL_SELECT_TEMPORARY,_loc2_);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            else
            {
               facade.sendNotification(MiniLayerConstants.OPEN_MINI_EMERGENCY_REHIRE_PROFESSIONAL,_loc2_.profId);
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return SpecialistDetailGridMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.PROFESSIONALS_CHANGED];
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr27);
         }
         this.setupListeners();
         addr27:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.component.addEventListener(Event.REMOVED_FROM_STAGE,this.handleRemoved);
         }
      }
      
      private function handleRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.component.removeEventListener(Event.REMOVED_FROM_STAGE,this.handleRemoved);
            if(!_loc3_)
            {
               facade.removeMediator(NAME);
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:EmergencyAssignListVo = null;
         var _loc3_:* = param1.getName();
         if(!_loc4_)
         {
            §§goto(addr77);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr77:
         if(ApplicationNotificationConstants.PROFESSIONALS_CHANGED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = this.emergencyLayerProxy.getEmergencyAssignListVo(this.emergencyBookMediator.billboardObjectVo,this.component.data.slotIndex);
               if(_loc5_ || Boolean(param1))
               {
                  this.component.data = _loc2_;
               }
         }
      }
      
      private function get emergencyLayerProxy() : EmergencyLayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._eLP);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this._eLP = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         this._eLP;
         return §§pop();
      }
      
      private function get emergencyBookMediator() : EmergencyBookMediator
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._eBM);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._eBM = facade.retrieveMediator(EmergencyBookMediator.NAME) as EmergencyBookMediator;
                  }
               }
            }
            §§goto(addr62);
         }
         addr62:
         this._eBM;
         return §§pop();
      }
      
      public function get component() : SpecialistDetailsListComponent
      {
         return super.viewComponent as SpecialistDetailsListComponent;
      }
   }
}

