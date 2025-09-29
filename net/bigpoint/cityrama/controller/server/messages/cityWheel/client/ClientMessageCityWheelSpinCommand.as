package net.bigpoint.cityrama.controller.server.messages.cityWheel.client
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageCityWheelSpinCommand extends SimpleCommand implements ICommand
   {
      public function ClientMessageCityWheelSpinCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ServerCommunicationProxy = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         var _loc3_:MessageVo = _loc2_.createMessage(new Object(),ServerMessageConstants.CITY_WHEEL_SPIN);
         if(!(_loc4_ && Boolean(param1)))
         {
            _loc2_.sendMessage(_loc3_);
         }
      }
   }
}

