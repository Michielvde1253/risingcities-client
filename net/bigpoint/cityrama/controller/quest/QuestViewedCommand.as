package net.bigpoint.cityrama.controller.quest
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QuestViewedCommand extends SimpleCommand implements ICommand
   {
      public function QuestViewedCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:Number = Number(param1.getBody());
         var _loc3_:ServerStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         if(!(_loc4_ && Boolean(this)))
         {
            if(!_loc3_.isQuestViewed(_loc2_))
            {
               if(_loc5_)
               {
                  _loc3_.addViewedQuest(_loc2_);
                  if(_loc5_ || Boolean(this))
                  {
                  }
                  addr84:
                  facade.sendNotification(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
               }
               addr73:
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_UPDATE_CLIENT_UI_DATA);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr84);
               }
            }
            return;
         }
         OptionsGlobalVariables.getInstance().viewedQuests = _loc3_.uiDataDTO.viewedQuest;
         if(_loc5_)
         {
            §§goto(addr73);
         }
         §§goto(addr84);
      }
   }
}

