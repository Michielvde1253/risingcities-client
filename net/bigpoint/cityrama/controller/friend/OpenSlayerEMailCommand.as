package net.bigpoint.cityrama.controller.friend
{
   import flash.external.ExternalInterface;
   import mx.controls.Alert;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenSlayerEMailCommand extends SimpleCommand implements ICommand
   {
      public function OpenSlayerEMailCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var note:INotification;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         note = param1;
         try
         {
            ExternalInterface.call("SLAYER.renderInviteDialog()");
         }
         catch(e:Error)
         {
            if(!(_loc4_ && _loc2_))
            {
               Alert.show("Js CALL slayer Invite","only live");
            }
         }
      }
   }
}

