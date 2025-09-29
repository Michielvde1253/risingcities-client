package net.bigpoint.cityrama.controller.miniLayer
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.miniLayer.FriendInviteMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.FriendMiniLayer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenFriendInviteMiniLayerCommand extends SimpleCommand
   {
      public function OpenFriendInviteMiniLayerCommand()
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
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ExpansionFieldObject = ExpansionFieldObject(param1.getBody());
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
         if(_loc4_ || Boolean(param1))
         {
            _loc3_.modal = true;
            if(_loc4_)
            {
               _loc3_.viewClass = FriendMiniLayer;
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc3_.mediatorClass = FriendInviteMiniLayerMediator;
                  if(_loc4_)
                  {
                  }
                  addr72:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
               }
            }
            §§goto(addr77);
         }
         _loc3_.mediatorName = FriendInviteMiniLayerMediator.NAME;
         if(!_loc5_)
         {
            §§goto(addr72);
         }
         addr77:
      }
   }
}

