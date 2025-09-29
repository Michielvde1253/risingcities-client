package net.bigpoint.cityrama.controller.server.messages.professionals.client
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageProfessionalFireCommand extends SimpleCommand implements ICommand
   {
      public function ClientMessageProfessionalFireCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ServerCommunicationProxy = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         var _loc3_:Object = new Object();
         if(_loc6_ || Boolean(param1))
         {
            if(param1.getBody().pid)
            {
               if(_loc6_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr60);
         }
         _loc3_.pid = param1.getBody().pid as Number;
         if(!(_loc5_ && Boolean(this)))
         {
            addr60:
            if(param1.getBody().bid)
            {
               if(!_loc5_)
               {
                  addr73:
                  _loc3_.bid = param1.getBody().bid as Number;
                  §§goto(addr80);
               }
            }
            addr80:
            var _loc4_:MessageVo = _loc2_.createMessage(_loc3_,ServerMessageConstants.PROFESSIONAL_DISMISS);
            if(_loc6_)
            {
               _loc2_.sendMessage(_loc4_);
            }
            return;
         }
         §§goto(addr73);
      }
   }
}

