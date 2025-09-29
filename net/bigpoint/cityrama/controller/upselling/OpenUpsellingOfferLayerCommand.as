package net.bigpoint.cityrama.controller.upselling
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.upselling.UpsellingOfferLayerMediator;
   import net.bigpoint.cityrama.view.upselling.ui.UpsellingOfferLayer;
   import net.bigpoint.cityrama.view.upselling.vo.UpsellingOfferLayerVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenUpsellingOfferLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenUpsellingOfferLayerCommand()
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
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc7_:PlayerProxy = null;
         var _loc8_:GameConfigProxy = null;
         var _loc9_:UpsellingOfferLayerVo = null;
         var _loc10_:PopupSettingsVo = null;
         var _loc2_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         if(_loc12_)
         {
            if(!_loc2_.upsellEnabled)
            {
               if(!(_loc11_ && Boolean(this)))
               {
                  return;
               }
            }
         }
         var _loc3_:LocalStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         var _loc4_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§push(1000 * 60);
         if(!(_loc11_ && Boolean(this)))
         {
            §§push(60);
            if(_loc12_)
            {
               §§push(§§pop() * §§pop());
               if(_loc12_)
               {
                  §§push(24);
                  if(!_loc11_)
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc11_)
                     {
                     }
                  }
               }
               addr95:
               var _loc5_:* = §§pop();
               var _loc6_:* = false;
               if(_loc12_ || Boolean(_loc3_))
               {
                  §§push(Boolean(param1.getBody()));
                  if(_loc12_)
                  {
                     §§push(§§pop());
                     if(!_loc11_)
                     {
                        addr125:
                        if(§§pop())
                        {
                           if(_loc11_)
                           {
                           }
                           addr158:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           addr226:
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(Boolean(param1.getBody().showAnyways));
                              if(!(_loc11_ && Boolean(_loc3_)))
                              {
                                 _loc6_ = §§pop();
                                 if(_loc11_)
                                 {
                                 }
                                 addr228:
                                 _loc7_ = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
                                 _loc8_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                                 if(_loc12_ || Boolean(this))
                                 {
                                    if(!_loc2_.isUpsellRunning())
                                    {
                                       if(!_loc11_)
                                       {
                                          return;
                                       }
                                    }
                                    else if(!_loc7_.player.playerPaymentPackInfo.upsellPaymentPack)
                                    {
                                    }
                                    §§goto(addr346);
                                 }
                                 _loc9_ = new UpsellingOfferLayerVo();
                                 _loc9_.packConfig = _loc8_.config.paymentPacks[_loc7_.player.playerPaymentPackInfo.upsellPaymentPack.id];
                                 if(!_loc11_)
                                 {
                                    _loc9_.currentUpsell = _loc7_.player.playerPaymentPackInfo.upsellPaymentPack;
                                 }
                                 _loc10_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
                                 _loc10_.mediatorName = UpsellingOfferLayerMediator.NAME;
                                 if(_loc12_ || Boolean(this))
                                 {
                                    _loc10_.mediatorClass = UpsellingOfferLayerMediator;
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       _loc10_.viewClass = UpsellingOfferLayer;
                                       if(_loc12_ || Boolean(_loc2_))
                                       {
                                          _loc10_.modal = true;
                                          if(_loc11_)
                                          {
                                          }
                                       }
                                       _loc10_.data = _loc9_;
                                       if(_loc12_)
                                       {
                                       }
                                    }
                                    §§goto(addr346);
                                 }
                                 facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc10_);
                                 §§goto(addr346);
                              }
                              addr155:
                              §§push(§§pop());
                              if(_loc12_)
                              {
                                 §§goto(addr158);
                              }
                              addr174:
                              §§pop();
                              if(_loc12_ || Boolean(_loc3_))
                              {
                                 addr216:
                                 §§push(_loc3_.userdata);
                                 if(_loc12_)
                                 {
                                    §§push(§§pop().lastTimeUpsellWasShown);
                                    if(_loc12_ || Boolean(param1))
                                    {
                                       §§goto(addr205);
                                    }
                                    addr205:
                                    §§push(_loc5_);
                                    if(_loc12_ || Boolean(this))
                                    {
                                       §§push(§§pop() + §§pop());
                                    }
                                    if(§§pop() <= §§pop())
                                    {
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    addr346:
                                    return;
                                    §§push(_loc4_.currentTimeStamp);
                                 }
                                 §§pop().lastTimeUpsellWasShown = _loc4_.currentTimeStamp;
                                 if(_loc11_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr228);
                              }
                              §§goto(addr216);
                              §§push(_loc3_.userdata);
                           }
                           _loc3_.flush();
                           §§goto(addr228);
                        }
                     }
                     if(!§§pop())
                     {
                        if(!(_loc11_ && Boolean(_loc3_)))
                        {
                           §§goto(addr174);
                        }
                     }
                     §§goto(addr205);
                  }
                  §§pop();
                  if(!_loc11_)
                  {
                     §§push(Boolean(param1.getBody().showAnyways));
                     if(_loc12_)
                     {
                        §§goto(addr125);
                     }
                     §§goto(addr205);
                  }
                  §§goto(addr226);
               }
               §§push(_loc6_);
               if(_loc12_ || Boolean(_loc3_))
               {
                  §§goto(addr155);
               }
               §§goto(addr158);
            }
            addr86:
            §§push(§§pop() * §§pop());
            if(!(_loc11_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
            }
            §§goto(addr95);
         }
         §§goto(addr86);
         §§push(3);
      }
   }
}

