package net.bigpoint.cityrama.controller.external
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.FlashUpgradePromotionMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.FlashUpgradePromotionMiniLayer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenMiniFlashUpgradePromotionCommand extends SimpleCommand
   {
      public function OpenMiniFlashUpgradePromotionCommand()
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            facade.removeCommand(param1.getName());
         }
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
         if(_loc4_)
         {
            _loc2_.modal = true;
            if(_loc4_ || _loc3_)
            {
               _loc2_.viewClass = FlashUpgradePromotionMiniLayer;
               if(_loc4_)
               {
                  _loc2_.mediatorClass = FlashUpgradePromotionMiniLayerMediator;
                  if(_loc4_ || Boolean(this))
                  {
                     _loc2_.mediatorName = FlashUpgradePromotionMiniLayerMediator.NAME;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         addr88:
      }
   }
}

