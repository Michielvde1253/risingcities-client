package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.miniLayer.EmergencyMiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyTimeUpMiniLayerVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import net.bigpoint.cityrama.view.miniLayer.EmergencyTimeUpMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.EmergencyTimeUpMiniLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenEmergencyTimeUpMiniLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenEmergencyTimeUpMiniLayerCommand()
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
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:EmergencyTimeUpMiniLayerVo = null;
         var _loc5_:PopupSettingsVo = null;
         var _loc2_:EmergencyMiniLayerProxy = facade.retrieveProxy(EmergencyMiniLayerProxy.NAME) as EmergencyMiniLayerProxy;
         var _loc3_:EmergencyDTO = param1.getBody() as EmergencyDTO;
         if(_loc7_)
         {
            if(!_loc3_)
            {
            }
            §§goto(addr111);
         }
         _loc4_ = _loc2_.getEmergencyTimeUpVo(_loc3_);
         if(_loc4_)
         {
            _loc5_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
            _loc5_.modal = true;
            if(_loc7_)
            {
               _loc5_.viewClass = EmergencyTimeUpMiniLayer;
               if(!_loc6_)
               {
                  _loc5_.mediatorClass = EmergencyTimeUpMiniLayerMediator;
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     _loc5_.mediatorName = EmergencyTimeUpMiniLayerMediator.NAME;
                     if(_loc7_)
                     {
                        _loc5_.data = _loc4_;
                        if(_loc6_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               addr106:
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc5_);
            }
            _loc5_.modal = true;
            if(!_loc6_)
            {
               §§goto(addr106);
            }
         }
         addr111:
      }
   }
}

