package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LockPlayfieldForSwitch extends SimpleCommand
   {
      public function LockPlayfieldForSwitch()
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            sendNotification(ApplicationNotificationConstants.ENABLE_USER_INTERACTION,false);
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr65);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_GUI,false);
         if(_loc2_ || Boolean(this))
         {
            sendNotification(ApplicationNotificationConstants.ADD_SCREENSHOT_TO_FOREGROUND,true);
            if(!_loc3_)
            {
               §§goto(addr65);
            }
            addr65:
            sendNotification(ApplicationNotificationConstants.SHOW_PLAYFIELD_LOADING_ANIMATION,param1.getBody().gfxId);
            if(_loc2_)
            {
               addr74:
               sendNotification(ApplicationNotificationConstants.POPUP_REMOVE_ALL);
            }
            return;
         }
         §§goto(addr74);
      }
   }
}

