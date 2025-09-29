package net.bigpoint.cityrama.controller.server.messages.friend
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageSlayerInviteFriendFailedCommand extends SimpleCommand
   {
      public function ServerMessageSlayerInviteFriendFailedCommand()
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         if(!_loc4_)
         {
            §§push(Boolean(_loc2_.json.em));
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                  }
               }
               addr53:
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     addr61:
                     sendNotification(ApplicationNotificationConstants.FRIEND_INVITE_FAIL,true);
                     if(_loc3_)
                     {
                     }
                  }
               }
               else
               {
                  sendNotification(ApplicationNotificationConstants.FRIEND_INVITE_FAIL,false);
               }
            }
            §§pop();
            if(!_loc4_)
            {
               §§goto(addr53);
               §§push(_loc2_.json.em == "userIsAlreadyAFriend");
            }
            §§goto(addr61);
         }
      }
   }
}

