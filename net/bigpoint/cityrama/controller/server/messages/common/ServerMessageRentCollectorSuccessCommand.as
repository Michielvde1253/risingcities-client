package net.bigpoint.cityrama.controller.server.messages.common
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ResourceDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageRentCollectorSuccessCommand extends SimpleCommand
   {
      public function ServerMessageRentCollectorSuccessCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc17_:Boolean = true;
         var _loc18_:Boolean = false;
         var _loc4_:ResourceDTO = null;
         var _loc9_:Object = null;
         var _loc10_:MessageVo = null;
         var _loc11_:Object = null;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         var _loc3_:MessageVo = param1.getBody() as MessageVo;
         var _loc5_:Object = {
            "vc":0,
            "ep":0,
            "pp":0
         };
         §§push(_loc2_.ingameCurrency);
         if(_loc17_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc6_:* = §§pop();
         §§push(_loc2_.productionPoints);
         if(!_loc18_)
         {
            §§push(§§pop());
         }
         var _loc7_:* = §§pop();
         §§push(_loc2_.educationPoints);
         if(!(_loc18_ && Boolean(_loc2_)))
         {
            §§push(§§pop());
         }
         var _loc8_:* = §§pop();
         for each(_loc9_ in _loc3_.json.sm)
         {
            _loc10_ = new MessageVo();
            _loc10_.json = _loc9_.b;
            if(_loc17_)
            {
               _loc10_.header = _loc9_.h;
               if(!(_loc18_ && Boolean(param1)))
               {
                  sendNotification(ServerNotificationConstants.SERVER_MESSAGE_ + _loc10_.header,_loc10_);
                  if(_loc17_)
                  {
                     if(_loc10_.header == ServerMessageConstants.RESOURCES)
                     {
                        if(!(_loc18_ && Boolean(_loc3_)))
                        {
                           var _loc14_:int = 0;
                           if(_loc17_)
                           {
                              for each(_loc11_ in _loc10_.json.res)
                              {
                                 _loc4_ = ConfigFactory.buildResourceDTO(_loc11_);
                                 if(_loc17_)
                                 {
                                    var _loc16_:* = _loc4_.config.type;
                                    if(_loc17_)
                                    {
                                       §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                       if(_loc17_ || Boolean(param1))
                                       {
                                          §§push(_loc16_);
                                          if(!_loc18_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc17_)
                                                {
                                                   §§push(0);
                                                   if(!_loc17_)
                                                   {
                                                      addr262:
                                                   }
                                                }
                                                addr267:
                                                switch(§§pop())
                                                {
                                                   case 0:
                                                      _loc5_.vc = _loc4_.amount - _loc6_;
                                                      if(!(_loc17_ || Boolean(_loc3_)))
                                                      {
                                                         break;
                                                      }
                                                      continue;
                                                   case 1:
                                                      _loc5_.ep = _loc4_.amount - _loc8_;
                                                      if(_loc17_ || Boolean(param1))
                                                      {
                                                         break;
                                                      }
                                                      continue;
                                                   case 2:
                                                      _loc5_.pp = _loc4_.amount - _loc7_;
                                                      if(!(_loc18_ && Boolean(_loc3_)))
                                                      {
                                                         break;
                                                      }
                                                      continue;
                                                   default:
                                                      continue;
                                                }
                                                continue;
                                             }
                                             §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                             if(_loc17_)
                                             {
                                             }
                                             addr257:
                                             §§push(_loc16_);
                                          }
                                          addr258:
                                          if(§§pop() !== §§pop())
                                          {
                                             §§push(3);
                                          }
                                          §§goto(addr267);
                                       }
                                       §§push(_loc16_);
                                       if(_loc17_ || Boolean(_loc3_))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc17_)
                                             {
                                                §§push(1);
                                                if(_loc18_)
                                                {
                                                   §§goto(addr262);
                                                }
                                             }
                                             §§goto(addr267);
                                          }
                                          else
                                          {
                                             §§goto(addr257);
                                             §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                          }
                                       }
                                       §§goto(addr258);
                                    }
                                    §§push(2);
                                    if(_loc17_)
                                    {
                                       §§goto(addr262);
                                    }
                                    §§goto(addr267);
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(!_loc18_)
         {
            §§push(_loc5_.vc == 0);
            if(_loc17_)
            {
               §§push(§§pop());
               if(!(_loc18_ && Boolean(_loc2_)))
               {
                  if(§§pop())
                  {
                     if(_loc17_)
                     {
                        §§pop();
                        if(_loc17_ || Boolean(_loc3_))
                        {
                           §§push(_loc5_.pp == 0);
                           if(_loc17_ || Boolean(this))
                           {
                           }
                           addr343:
                           if(!§§pop())
                           {
                              if(_loc17_)
                              {
                                 sendNotification(ApplicationNotificationConstants.SHOW_RENTCOLLECTOR_SUCCESS,_loc5_);
                              }
                           }
                        }
                     }
                  }
               }
               addr316:
               if(§§pop())
               {
                  if(!(_loc18_ && Boolean(_loc2_)))
                  {
                     §§pop();
                     if(_loc17_ || Boolean(this))
                     {
                        §§push(_loc5_.ep == 0);
                     }
                  }
               }
               §§goto(addr343);
            }
            §§goto(addr316);
            §§push(§§pop());
         }
      }
   }
}

