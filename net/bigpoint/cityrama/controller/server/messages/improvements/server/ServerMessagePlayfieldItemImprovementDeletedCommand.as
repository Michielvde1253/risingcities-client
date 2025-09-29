package net.bigpoint.cityrama.controller.server.messages.improvements.server
{
   import net.bigpoint.cityrama.model.improvement.ImprovementProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayfieldItemImprovementDeletedCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessagePlayfieldItemImprovementDeletedCommand()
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
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:ImprovementProxy = facade.retrieveProxy(ImprovementProxy.NAME) as ImprovementProxy;
         if(!_loc4_)
         {
            _loc3_.removeImprovementFromBillboard(new ImprovementDTO(_loc2_.json.imp));
         }
      }
   }
}

