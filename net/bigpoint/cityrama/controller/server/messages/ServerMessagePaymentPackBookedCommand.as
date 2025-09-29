package net.bigpoint.cityrama.controller.server.messages
{
   import flash.utils.getTimer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.externalInterface.ExternalInterfaceProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.rewards.vo.RewardDataVo;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.view.rewardLayer.RewardLayerMediator;
   import net.bigpoint.cityrama.view.rewardLayer.ui.RewardLayerPopup;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePaymentPackBookedCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessagePaymentPackBookedCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:RewardLayerProxy = null;
         var _loc6_:PopupSettingsVo = null;
         var _loc7_:RewardDataVo = null;
         var _loc8_:ExternalInterfaceProxy = null;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc4_:ConfigPaymentPackDTO = _loc3_.config.paymentPacks[_loc2_.json.pid];
         if(_loc4_ != null)
         {
            if(_loc9_)
            {
               §§push(_loc4_.type);
               if(_loc9_ || Boolean(_loc2_))
               {
                  §§push(ServerPaymentPackConst.EVOUCHER);
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§push(§§pop() == §§pop());
                     if(!_loc10_)
                     {
                        §§push(§§pop());
                        if(!_loc10_)
                        {
                           if(!§§pop())
                           {
                              addr172:
                              addr171:
                              if(!_loc10_)
                              {
                                 §§pop();
                                 if(!_loc10_)
                                 {
                                    §§push(_loc4_.type);
                                    if(!_loc10_)
                                    {
                                       §§push(ServerPaymentPackConst.STARTERPACK);
                                       if(!_loc10_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc10_)
                                          {
                                          }
                                       }
                                       addr310:
                                       if(§§pop() == §§pop())
                                       {
                                          addr311:
                                          _loc8_ = facade.retrieveProxy(ExternalInterfaceProxy.NAME) as ExternalInterfaceProxy;
                                          _loc8_.closeExternalCinema();
                                          if(!_loc10_)
                                          {
                                             sendNotification(MiniLayerConstants.OPEN_MINI_CINEMA_REWARDS_LAYER);
                                          }
                                       }
                                    }
                                    addr308:
                                    §§goto(addr310);
                                    §§push(ServerPaymentPackConst.CINEMA);
                                 }
                              }
                              if(!§§pop())
                              {
                                 if(_loc9_)
                                 {
                                    addr175:
                                    §§pop();
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                       §§push(_loc4_.type);
                                       if(!_loc10_)
                                       {
                                          §§push(ServerPaymentPackConst.EXPANSION_REFUND);
                                          if(_loc9_ || Boolean(_loc2_))
                                          {
                                             addr196:
                                             §§push(§§pop() == §§pop());
                                          }
                                          §§goto(addr310);
                                       }
                                       §§goto(addr308);
                                    }
                                    addr205:
                                    _loc5_ = facade.retrieveProxy(RewardLayerProxy.NAME) as RewardLayerProxy;
                                    _loc6_ = new PopupSettingsVo(PopupSettingsVo.STACK_POPUP);
                                    _loc6_.modal = true;
                                    if(!_loc10_)
                                    {
                                       _loc6_.viewClass = RewardLayerPopup;
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          _loc6_.mediatorClass = RewardLayerMediator;
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr261:
                                          _loc7_ = _loc5_.getRewardForPaymentPack(Number(_loc2_.json.pid),RewardItemComponentVo.SIZE_BIG);
                                          if(!(_loc10_ && Boolean(_loc3_)))
                                          {
                                             _loc6_.data = _loc7_;
                                             if(_loc9_ || Boolean(_loc2_))
                                             {
                                                if(_loc7_)
                                                {
                                                   if(_loc10_)
                                                   {
                                                   }
                                                }
                                                addr305:
                                             }
                                          }
                                          facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc6_);
                                          §§goto(addr305);
                                       }
                                    }
                                    _loc6_.mediatorName = RewardLayerMediator.NAME + getTimer();
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       _loc6_.openedByUserAxn = false;
                                    }
                                    §§goto(addr261);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(!(_loc10_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr205);
                                 }
                                 else
                                 {
                                    §§goto(addr311);
                                 }
                              }
                              else
                              {
                                 §§goto(addr308);
                                 §§push(_loc4_.type);
                              }
                           }
                           §§push(§§pop());
                           if(_loc10_ && Boolean(param1))
                           {
                           }
                           §§goto(addr172);
                        }
                        if(!§§pop())
                        {
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              §§pop();
                              if(!_loc10_)
                              {
                                 §§push(_loc4_.type);
                                 if(_loc9_ || Boolean(this))
                                 {
                                    §§push(ServerPaymentPackConst.AID_PACK);
                                    if(_loc9_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc9_)
                                       {
                                       }
                                       §§goto(addr175);
                                    }
                                    §§goto(addr310);
                                 }
                                 §§goto(addr308);
                              }
                              §§goto(addr175);
                           }
                        }
                        §§push(§§pop());
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           if(!§§pop())
                           {
                              if(_loc10_)
                              {
                              }
                              §§goto(addr175);
                           }
                           §§goto(addr171);
                        }
                        §§goto(addr172);
                     }
                     §§pop();
                     if(_loc10_)
                     {
                     }
                     §§goto(addr311);
                  }
                  addr168:
                  §§push(§§pop() == §§pop());
                  if(_loc9_)
                  {
                  }
                  §§goto(addr172);
               }
               addr152:
               §§push(ServerPaymentPackConst.PREMIUMPACK_A);
               if(!(_loc10_ && Boolean(param1)))
               {
                  §§goto(addr168);
               }
               §§goto(addr196);
            }
            §§push(_loc4_.type);
            if(_loc9_ || Boolean(this))
            {
               §§goto(addr152);
            }
            §§goto(addr308);
         }
      }
   }
}

