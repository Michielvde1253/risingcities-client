package net.bigpoint.cityrama.model.baseView.emergency
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EmergencyProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EmergencyProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "EmergencyProxy";
      }
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _applicationModeProxy:ApplicationModeProxy;
      
      private var _currentEmergency:EmergencyDTO;
      
      public function EmergencyProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            if(_loc1_)
            {
            }
            §§goto(addr46);
         }
         this._applicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         addr46:
      }
      
      public function set currentEmergency(param1:EmergencyDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._currentEmergency = param1;
            if(!_loc2_)
            {
               this.updateFieldObjects();
               if(!_loc2_)
               {
                  if(param1 == null)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr58:
                  sendNotification(ApplicationNotificationConstants.EMERGENCY_RUNNING_CHANGED);
               }
            }
            §§goto(addr62);
         }
         this.setApplicationToNormalMode();
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr58);
         }
         addr62:
      }
      
      private function setApplicationToNormalMode() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._applicationModeProxy.mode = ApplicationModeProxy.MODE_NORMAL;
         }
      }
      
      private function updateFieldObjects() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IEmergencyInfrastructure = null;
         var _loc3_:* = this._playfieldObjectsProxy.infrastructureInterfaceObjectsList;
         for each(_loc1_ in _loc3_)
         {
            if(!(_loc4_ || _loc3_))
            {
               continue;
            }
            §§push(_loc1_.emergencyFieldObjectVo);
            if(_loc4_)
            {
               §§push(this._currentEmergency);
               if(_loc4_ || _loc3_)
               {
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                        }
                     }
                     addr78:
                     §§pop().emergencyIsRunning = §§pop();
                     continue;
                  }
                  §§pop();
               }
               addr74:
               §§goto(addr78);
               §§push(§§pop().status == EmergencyConstants.EMERGENCY_STATUS_STARTED);
            }
            §§goto(addr74);
            §§push(this._currentEmergency);
         }
      }
      
      public function get emergencyActivelyRunning() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._currentEmergency);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  addr60:
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this._currentEmergency);
                  }
                  §§push(true);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     return §§pop();
                  }
                  §§goto(addr70);
               }
            }
            if(§§pop().status == EmergencyConstants.EMERGENCY_STATUS_STARTED)
            {
               if(!_loc1_)
               {
                  §§goto(addr60);
               }
               §§goto(addr70);
            }
         }
         addr70:
         false;
         return §§pop();
      }
   }
}

