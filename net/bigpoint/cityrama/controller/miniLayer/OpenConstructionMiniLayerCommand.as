package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.miniLayer.ConstructionMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ConstructionMiniLayer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenConstructionMiniLayerCommand extends SimpleCommand
   {
      public function OpenConstructionMiniLayerCommand()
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
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
         if(_loc4_ || Boolean(param1))
         {
            _loc2_.modal = true;
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc2_.viewClass = ConstructionMiniLayer;
               if(_loc4_ || _loc3_)
               {
               }
               §§goto(addr88);
            }
            _loc2_.mediatorClass = ConstructionMiniLayerMediator;
            if(!_loc3_)
            {
               _loc2_.mediatorName = ConstructionMiniLayerMediator.NAME;
               if(!_loc3_)
               {
                  _loc2_.data = param1.getBody();
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr88);
               }
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         addr88:
      }
   }
}

