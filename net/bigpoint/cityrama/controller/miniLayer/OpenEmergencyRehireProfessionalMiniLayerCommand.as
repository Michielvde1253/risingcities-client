package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.miniLayer.EmergencyMiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyRehireProfessionalMiniLayerVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.EmergencyRehireProfessionalMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.EmergencyRehireProfessionalMiniLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenEmergencyRehireProfessionalMiniLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenEmergencyRehireProfessionalMiniLayerCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:EmergencyRehireProfessionalMiniLayerVo = null;
         var _loc5_:PopupSettingsVo = null;
         var _loc2_:EmergencyMiniLayerProxy = facade.retrieveProxy(EmergencyMiniLayerProxy.NAME) as EmergencyMiniLayerProxy;
         var _loc3_:Number = param1.getBody() as Number;
         if(_loc6_)
         {
            if(isNaN(_loc3_))
            {
            }
            §§goto(addr107);
         }
         _loc4_ = _loc2_.getEmergencyRehireProfessionalVo(_loc3_);
         if(_loc4_)
         {
            _loc5_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
            _loc5_.modal = true;
            if(!_loc7_)
            {
               _loc5_.viewClass = EmergencyRehireProfessionalMiniLayer;
               if(_loc6_)
               {
                  _loc5_.mediatorClass = EmergencyRehireProfessionalMiniLayerMediator;
                  if(_loc7_)
                  {
                  }
                  addr87:
                  _loc5_.data = _loc4_;
                  if(_loc6_)
                  {
                  }
                  addr102:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc5_);
               }
               addr92:
               _loc5_.modal = true;
               if(_loc6_ || Boolean(param1))
               {
                  §§goto(addr102);
               }
            }
            _loc5_.mediatorName = EmergencyRehireProfessionalMiniLayerMediator.NAME;
            if(!_loc7_)
            {
               §§goto(addr87);
            }
            §§goto(addr92);
         }
         addr107:
      }
   }
}

