package net.bigpoint.cityrama.controller.server.messages.cityTreasury
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentUpsellDTO;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryMediator;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayerPaymentUpsellUpdateCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessagePlayerPaymentUpsellUpdateCommand()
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
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:PlayerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         var _loc3_:MessageVo = param1.getBody() as MessageVo;
         var _loc4_:PlayerPaymentUpsellDTO = null;
         if(!(_loc8_ && Boolean(param1)))
         {
            if(_loc3_)
            {
               if(_loc9_ || Boolean(_loc3_))
               {
               }
               addr80:
               _loc4_ = new PlayerPaymentUpsellDTO(_loc3_.json.up);
               if(_loc4_.id == 0)
               {
                  _loc4_ = null;
               }
            }
            addr94:
            §§push(_loc4_ == null);
            if(_loc9_ || Boolean(param1))
            {
               §§push(!§§pop());
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  §§push(§§pop());
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§pop();
                           addr232:
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              addr136:
                              §§push(_loc2_.player);
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 §§push(§§pop().playerPaymentPackInfo);
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop().upsellPaymentPack);
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop() == null);
                                       if(!_loc8_)
                                       {
                                          §§push(§§pop());
                                          if(_loc9_)
                                          {
                                          }
                                          addr226:
                                          if(§§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                §§pop();
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr206);
                                 }
                                 addr198:
                                 §§push(§§pop().upsellPaymentPack);
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                    addr206:
                                    §§push(§§pop().id == _loc4_.id);
                                    if(_loc9_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr245);
                                 }
                                 §§push(§§pop().type == _loc4_.type);
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                    addr245:
                                    §§push(!§§pop());
                                    if(_loc8_)
                                    {
                                    }
                                    §§goto(addr249);
                                 }
                              }
                              addr195:
                              §§push(§§pop().playerPaymentPackInfo);
                              if(_loc9_)
                              {
                                 §§goto(addr198);
                              }
                              addr233:
                              §§goto(addr198);
                              §§push(§§pop().upsellPaymentPack);
                           }
                           §§goto(addr233);
                           §§push(_loc2_.player.playerPaymentPackInfo);
                        }
                        §§push(!§§pop());
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           addr225:
                           §§goto(addr226);
                           §§push(§§pop());
                        }
                        §§goto(addr206);
                     }
                  }
                  if(!§§pop())
                  {
                     if(!_loc8_)
                     {
                        addr178:
                        §§pop();
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           addr186:
                           §§push(_loc2_.player);
                           if(_loc9_ || Boolean(param1))
                           {
                              §§goto(addr195);
                           }
                        }
                        §§goto(addr232);
                     }
                     §§goto(addr225);
                  }
               }
            }
            addr249:
            var _loc5_:* = §§pop();
            if(!_loc8_)
            {
               _loc2_.player.playerPaymentPackInfo.upsellPaymentPack = _loc4_;
            }
            var _loc6_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
            _loc6_.cleanTreasuryIcons();
            var _loc7_:CityTreasuryTabProxy = facade.retrieveProxy(CityTreasuryTabProxy.NAME) as CityTreasuryTabProxy;
            _loc7_.cleanTabs();
            if(!_loc8_)
            {
               if(facade.hasMediator(CityTreasuryMediator.NAME))
               {
                  if(!_loc8_)
                  {
                     facade.sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY);
                     if(_loc9_)
                     {
                     }
                     §§goto(addr307);
                  }
               }
            }
            if(_loc5_)
            {
               if(!_loc8_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_UPSELL_OFFER_LAYER);
               }
            }
            addr307:
            return;
            §§push(§§pop());
         }
         §§push(_loc3_.json);
         if(_loc9_)
         {
            §§push(§§pop());
            if(_loc9_)
            {
               if(§§pop())
               {
                  if(!_loc8_)
                  {
                     §§pop();
                     if(_loc9_ || Boolean(this))
                     {
                        §§push(Boolean(_loc3_.json.up));
                        if(_loc9_ || Boolean(this))
                        {
                        }
                        §§goto(addr178);
                     }
                     §§goto(addr186);
                  }
                  §§goto(addr206);
               }
               if(§§pop())
               {
                  if(!_loc8_)
                  {
                     §§goto(addr80);
                  }
                  §§goto(addr136);
               }
               §§goto(addr94);
            }
            §§goto(addr226);
         }
         §§goto(addr206);
      }
   }
}

