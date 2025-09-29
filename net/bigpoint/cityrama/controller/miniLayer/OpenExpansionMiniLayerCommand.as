package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.miniLayer.ExpansionMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ExpansionMiniLayer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenExpansionMiniLayerCommand extends SimpleCommand
   {
      public function OpenExpansionMiniLayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ExpansionFieldObject = ExpansionFieldObject(param1.getBody());
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
         if(_loc4_ || Boolean(param1))
         {
            _loc3_.modal = true;
            if(!_loc5_)
            {
               _loc3_.viewClass = ExpansionMiniLayer;
               if(_loc4_)
               {
               }
            }
            _loc3_.mediatorClass = ExpansionMiniLayerMediator;
            if(_loc4_)
            {
            }
            §§goto(addr67);
         }
         _loc3_.mediatorName = ExpansionMiniLayerMediator.NAME;
         if(_loc4_)
         {
            addr67:
            _loc3_.data = _loc2_;
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               addr77:
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
            }
            return;
         }
         §§goto(addr77);
      }
   }
}

