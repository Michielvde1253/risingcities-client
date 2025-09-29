package net.bigpoint.cityrama.controller.client.messages
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.developertools.DeveloperSettingsProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageLoginCommand extends SimpleCommand
   {
      public function ClientMessageLoginCommand()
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
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:ServerCommunicationProxy = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         var _loc3_:FlashVarsProxy = FlashVarsProxy(facade.retrieveProxy(FlashVarsProxy.NAME));
         var _loc4_:MessageVo = new MessageVo();
         var _loc5_:DeveloperSettingsProxy = DeveloperSettingsProxy(facade.retrieveProxy(DeveloperSettingsProxy.NAME));
         var _loc6_:Object = new Object();
         if(_loc7_)
         {
            if(_loc3_.userId > 0)
            {
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  _loc6_.uid = _loc3_.userId;
                  if(!_loc8_)
                  {
                     addr83:
                     if(_loc3_.sid)
                     {
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           _loc6_.ses = _loc3_.sid;
                           if(_loc8_ && Boolean(_loc3_))
                           {
                           }
                        }
                     }
                     else
                     {
                        _loc6_.ses = "davidhaselhoff";
                        if(_loc8_ && Boolean(_loc3_))
                        {
                        }
                     }
                     §§goto(addr148);
                  }
                  §§goto(addr145);
               }
               §§goto(addr133);
            }
            else
            {
               _loc6_.uid = _loc5_.devUserId;
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§goto(addr83);
               }
            }
         }
         _loc4_.header = ServerMessageConstants.LOGIN;
         if(_loc7_ || Boolean(this))
         {
            addr133:
            _loc4_.json = JSON.stringify(_loc6_);
            if(!(_loc8_ && Boolean(this)))
            {
               addr145:
               _loc2_.sendMessage(_loc4_);
               §§goto(addr148);
            }
            addr148:
            return;
         }
         §§goto(addr145);
      }
   }
}

