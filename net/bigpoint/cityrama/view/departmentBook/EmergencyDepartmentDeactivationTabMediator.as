package net.bigpoint.cityrama.view.departmentBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentDeactivationTab;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyDepartmentDeactivationTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "EmergencyDepartmentDeactivationTabMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && EmergencyDepartmentDeactivationTabMediator))
      {
         NAME = "EmergencyDepartmentDeactivationTabMediator";
      }
      
      private var _pfOP:PlayfieldObjectsProxy;
      
      private var _eP:EmergencyProxy;
      
      private var _component:EmergencyDepartmentDeactivationTab;
      
      private var _currentLayerState:String;
      
      public function EmergencyDepartmentDeactivationTabMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super(NAME,param1);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(!this._component)
            {
               if(!(_loc1_ && _loc1_))
               {
                  this._component = new EmergencyDepartmentDeactivationTab();
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr63:
                  this.setupListener();
               }
               §§goto(addr65);
            }
            this.setLayerData();
            if(_loc2_)
            {
            }
            §§goto(addr65);
         }
         this.container.contentGroup.addElement(this._component);
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr65:
      }
      
      private function setLayerData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._currentLayerState = this.currentLayerState;
            if(!(_loc1_ && _loc1_))
            {
               if(this._currentLayerState != "")
               {
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr45);
            }
         }
         this.component.data = this._currentLayerState;
         addr45:
      }
      
      private function get currentLayerState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(this.playfieldObjectsProxy.infrastructureBuildingList.length == 0)
            {
               if(_loc2_)
               {
                  §§push(EmergencyDepartmentDeactivationTab.STATE_DEACTIVATED);
                  if(_loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr70);
            }
            if(this.emergencyProxy.emergencyActivelyRunning)
            {
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr73);
            }
            addr73:
            return §§pop();
            §§push(EmergencyDepartmentDeactivationTab.STATE_ACTIVE);
         }
         §§push(EmergencyDepartmentDeactivationTab.STATE_ACTIVE_EMERGENCY_RUNNING);
         if(_loc2_)
         {
            addr70:
            return §§pop();
         }
         §§goto(addr73);
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.component.addEventListener(EmergencyDepartmentDeactivationTab.EVENT_DEACTIVATE_EMERGENCIES,this.handleDeactivate);
         }
      }
      
      private function handleDeactivate(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr42);
         }
         sendNotification(ApplicationNotificationConstants.DEACTIVATE_EMERGENCY_FEATURE);
         if(!_loc3_)
         {
            §§goto(addr42);
         }
         addr42:
         this.component.data = EmergencyDepartmentDeactivationTab.STATE_DEACTIVATED;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.removeListener();
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         super.onRemove();
         addr26:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr47);
            }
            §§goto(addr42);
         }
         addr42:
         §§pop().removeEventListener(EmergencyDepartmentDeactivationTab.EVENT_DEACTIVATE_EMERGENCIES,this.handleDeactivate);
         addr47:
         this.component;
      }
      
      public function get container() : EmergencyDepartmentBook
      {
         return super.viewComponent as EmergencyDepartmentBook;
      }
      
      public function get component() : EmergencyDepartmentDeactivationTab
      {
         return this._component;
      }
      
      private function get emergencyProxy() : EmergencyProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._eP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr42:
               §§push(this._eP);
            }
            return §§pop();
         }
         this._eP = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
         §§goto(addr42);
      }
      
      private function get playfieldObjectsProxy() : PlayfieldObjectsProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._pfOP);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               addr47:
               §§push(this._pfOP);
            }
            return §§pop();
         }
         this._pfOP = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         §§goto(addr47);
      }
   }
}

