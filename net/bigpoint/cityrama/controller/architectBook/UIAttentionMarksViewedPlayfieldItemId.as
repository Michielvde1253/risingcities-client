package net.bigpoint.cityrama.controller.architectBook
{
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UIAttentionMarksViewedPlayfieldItemId extends SimpleCommand implements ICommand
   {
      public function UIAttentionMarksViewedPlayfieldItemId()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ServerStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         if(!_loc3_)
         {
            OptionsGlobalVariables.getInstance().viewedPlayfieldItemConfigIds = _loc2_.uiDataDTO.viewedPlayfieldItemConfigIds;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr48);
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_UPDATE_CLIENT_UI_DATA);
         addr48:
      }
   }
}

