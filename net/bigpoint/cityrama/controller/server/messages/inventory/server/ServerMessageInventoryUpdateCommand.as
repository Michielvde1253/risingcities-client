package net.bigpoint.cityrama.controller.server.messages.inventory.server
{
   import net.bigpoint.cityrama.model.inventory.InventoryProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageInventoryUpdateCommand extends SimpleCommand
   {
      public function ServerMessageInventoryUpdateCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:InventoryItemDTO = null;
         var _loc2_:InventoryProxy = facade.retrieveProxy(InventoryProxy.NAME) as InventoryProxy;
         var _loc3_:MessageVo = MessageVo(param1.getBody());
         if(_loc6_)
         {
            if(!_loc3_.json.i)
            {
            }
            §§goto(addr68);
         }
         _loc4_ = ConfigFactory.buildInventoryItemDTO(_loc3_.json.i);
         if(_loc6_ || Boolean(this))
         {
            _loc2_.updateInventoryItem(_loc4_);
         }
         addr68:
      }
   }
}

