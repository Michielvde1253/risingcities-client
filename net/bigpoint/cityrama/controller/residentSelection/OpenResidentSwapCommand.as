package net.bigpoint.cityrama.controller.residentSelection
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.residentSelection.ResidentSelectionMediator;
   import net.bigpoint.cityrama.view.residentSelection.ui.components.ResidentSelectionPopup;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenResidentSwapCommand extends SimpleCommand
   {
      public function OpenResidentSwapCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ResidentialFieldObject = param1.getBody() as ResidentialFieldObject;
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(!_loc5_)
         {
            _loc3_.modal = true;
            if(_loc4_)
            {
            }
            §§goto(addr49);
         }
         _loc3_.viewClass = ResidentSelectionPopup;
         if(!(_loc5_ && Boolean(this)))
         {
            §§goto(addr49);
         }
         addr49:
         _loc3_.mediatorClass = ResidentSelectionMediator;
         if(_loc4_ || Boolean(this))
         {
            _loc3_.mediatorName = ResidentSelectionMediator.NAME;
            if(_loc4_ || Boolean(_loc2_))
            {
            }
            §§goto(addr95);
         }
         _loc3_.data = MainLayerProxy(facade.retrieveProxy(MainLayerProxy.NAME)).getResidentSelectionVo(_loc2_,true);
         if(!_loc5_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
         }
         addr95:
      }
   }
}

