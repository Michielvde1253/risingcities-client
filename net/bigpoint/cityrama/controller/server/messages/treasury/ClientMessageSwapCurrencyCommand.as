package net.bigpoint.cityrama.controller.server.messages.treasury
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageSwapCurrencyCommand extends SimpleCommand implements ICommand
   {
      public function ClientMessageSwapCurrencyCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc2_:ServerCommunicationProxy = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         var _loc3_:GameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         var _loc4_:Object = new Object();
         var _loc5_:int = param1.getBody().amount as int;
         var _loc6_:int = param1.getBody().type as int;
         §§push(_loc6_);
         if(_loc10_)
         {
            var _loc8_:* = §§pop();
            if(_loc10_)
            {
               §§push(0);
               if(!_loc9_)
               {
                  §§push(_loc8_);
                  if(!_loc9_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc9_ && Boolean(this))
                        {
                           addr150:
                           §§push(1);
                           if(_loc9_ && Boolean(_loc2_))
                           {
                           }
                        }
                        addr184:
                     }
                     else
                     {
                        §§push(1);
                        if(_loc10_)
                        {
                           §§push(_loc8_);
                           if(!(_loc9_ && Boolean(param1)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    §§goto(addr150);
                                 }
                                 else
                                 {
                                    addr164:
                                    §§push(2);
                                    if(_loc9_ && Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(2);
                                 if(_loc9_)
                                 {
                                 }
                              }
                              §§goto(addr184);
                           }
                        }
                     }
                  }
                  addr163:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr164);
                  }
                  else
                  {
                     §§push(3);
                  }
                  §§goto(addr184);
               }
               addr162:
               §§goto(addr163);
               §§push(_loc8_);
            }
            §§push(0);
            if(!(_loc10_ || Boolean(param1)))
            {
               §§goto(addr162);
            }
            §§goto(addr184);
         }
         switch(§§pop())
         {
            case 0:
               _loc4_.cri = Number(_loc3_.resourcesIds[ServerResConst.RESOURCE_VIRTUALCURRENCY]);
               if(_loc9_)
               {
                  addr99:
               }
               addr188:
               _loc4_.a = _loc5_ as int;
               break;
            case 1:
               _loc4_.cri = Number(_loc3_.resourcesIds[ServerResConst.RESOURCE_PRODUCTIONPOINTS]);
               if(!_loc9_)
               {
                  §§goto(addr188);
               }
               break;
            case 2:
               _loc4_.cri = Number(_loc3_.resourcesIds[ServerResConst.RESOURCE_EDUCATIONPOINTS]);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§goto(addr99);
               }
               §§goto(addr188);
            default:
               §§goto(addr188);
         }
         var _loc7_:MessageVo = _loc2_.createMessage(_loc4_,ServerMessageConstants.PAYMENT_SWAP_CURRENCY);
         if(!_loc9_)
         {
            _loc2_.sendMessage(_loc7_);
         }
      }
   }
}

