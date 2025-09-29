package net.bigpoint.cityrama.controller.server.messages.improvements.client
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageEquipPlayfieldItemImprovementCommand extends SimpleCommand implements ICommand
   {
      public function ClientMessageEquipPlayfieldItemImprovementCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ServerCommunicationProxy = null;
         var _loc4_:Object = null;
         var _loc5_:MessageVo = null;
         var _loc2_:Object = param1.getBody();
         if(_loc6_ || Boolean(_loc2_))
         {
            if(!_loc2_)
            {
            }
            §§goto(addr94);
         }
         _loc3_ = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         _loc4_ = new Object();
         _loc4_.bid = _loc2_.bid;
         if(_loc6_)
         {
            _loc4_.imp = _loc2_.imp;
            if(_loc6_)
            {
               _loc4_.slot = _loc2_.slot;
            }
         }
         _loc5_ = _loc3_.createMessage(_loc4_,ServerMessageConstants.EQUIP_PLAYFIELDITEM_IMPROVEMENT);
         if(_loc6_ || Boolean(param1))
         {
            _loc3_.sendMessage(_loc5_);
         }
         addr94:
      }
   }
}

