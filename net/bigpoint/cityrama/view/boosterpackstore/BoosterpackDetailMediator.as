package net.bigpoint.cityrama.view.boosterpackstore
{
   import flash.events.Event;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.boosterpack.BoosterpackBookProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackDetail;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoosterpackDetailMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "BoosterpackDetailMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "BoosterpackDetailMediator";
      }
      
      private var _boosterpackBookProxy:BoosterpackBookProxy;
      
      private var _component:BoosterpackDetail;
      
      private var _data:BoosterpackVo;
      
      private var _intervalId:uint;
      
      public function BoosterpackDetailMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.onRegister();
            if(!(_loc2_ && _loc1_))
            {
               this.prepareProxies();
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr84);
         }
         this.removeListeners();
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this._component);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop());
               if(!_loc1_)
               {
                  §§push(§§pop());
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_)
                           {
                              §§push(this.container);
                              if(_loc2_)
                              {
                                 §§push(§§pop().contentGroup);
                                 if(_loc2_)
                                 {
                                 }
                                 addr81:
                                 §§pop();
                                 if(_loc2_)
                                 {
                                    §§goto(addr84);
                                 }
                                 addr84:
                                 §§goto(addr98);
                              }
                           }
                           §§goto(addr108);
                        }
                        addr98:
                        §§goto(addr93);
                     }
                  }
                  addr78:
                  if(§§pop())
                  {
                     if(!_loc1_)
                     {
                        §§goto(addr81);
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr78);
               §§push(§§pop());
            }
            addr93:
            if(this._component.parent == this.container.contentGroup)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  addr108:
                  this.container.contentGroup.removeElement(this._component);
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr116);
            }
            this.enableBuyButton();
            §§goto(addr116);
         }
         addr116:
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._component);
            if(!_loc1_)
            {
               §§goto(addr132);
            }
            §§goto(addr66);
         }
         §§push(this._component);
         if(_loc2_ || _loc1_)
         {
            §§push(BoosterpackDetail.SCROLL_RIGHT);
            if(!_loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.handleNavigationClick);
               if(_loc2_)
               {
                  §§push(this._component);
                  if(!_loc1_)
                  {
                     addr66:
                     §§push(BoosterpackDetail.SCROLL_LEFT);
                     if(!(_loc1_ && _loc1_))
                     {
                        addr75:
                        §§pop().removeEventListener(§§pop(),this.handleNavigationClick);
                        if(_loc2_)
                        {
                           §§push(this._component);
                           if(_loc2_)
                           {
                              addr84:
                              §§push(BoosterpackDetail.BUY_BOOSTER_GOOD);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§pop().removeEventListener(§§pop(),this.handleBuyBoosterClick);
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr128);
                              }
                           }
                           §§goto(addr130);
                        }
                        §§goto(addr103);
                     }
                     addr132:
                     if(§§pop() == null)
                     {
                        if(_loc2_)
                        {
                           return;
                        }
                        addr103:
                        §§push(this._component);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§push(BoosterpackDetail.BUY_BOOSTER_RC);
                           if(!_loc1_)
                           {
                              §§pop().removeEventListener(§§pop(),this.handleBuyBoosterClick);
                              §§goto(addr135);
                           }
                        }
                        addr130:
                        §§push(BoosterpackDetail.OPEN_TREASURY);
                     }
                     §§pop().removeEventListener(§§pop(),this.handleOpenTreasury);
                     addr135:
                     if(!_loc1_)
                     {
                        addr128:
                        §§push(this._component);
                     }
                     return;
                  }
               }
               §§goto(addr103);
            }
            §§goto(addr75);
         }
         §§goto(addr84);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._component);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     return;
                  }
                  addr148:
                  §§push(this._component);
                  §§push(BoosterpackDetail.OPEN_TREASURY);
               }
               else
               {
                  §§push(this._component);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(BoosterpackDetail.SCROLL_RIGHT);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§pop().addEventListener(§§pop(),this.handleNavigationClick);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(this._component);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(BoosterpackDetail.SCROLL_LEFT);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§pop().addEventListener(§§pop(),this.handleNavigationClick);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push(this._component);
                                    if(_loc1_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                           §§push(BoosterpackDetail.BUY_BOOSTER_GOOD);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§pop().addEventListener(§§pop(),this.handleBuyBoosterClick);
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr148);
                  }
               }
               addr152:
               §§pop().addEventListener(§§pop(),this.handleOpenTreasury);
               §§goto(addr155);
            }
            addr139:
            §§push(BoosterpackDetail.BUY_BOOSTER_RC);
            if(_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleBuyBoosterClick);
               if(_loc2_)
               {
                  §§goto(addr148);
               }
               addr155:
               return;
            }
            §§goto(addr152);
         }
         §§push(this._component);
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr139);
         }
         §§goto(addr148);
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._boosterpackBookProxy = facade.retrieveProxy(BoosterpackBookProxy.NAME) as BoosterpackBookProxy;
         }
      }
      
      private function handleBuyBoosterClick(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:* = param1.type;
         if(_loc4_)
         {
            §§push(BoosterpackDetail.BUY_BOOSTER_GOOD);
            if(_loc4_)
            {
               if(§§pop() === _loc3_)
               {
                  if(!_loc5_)
                  {
                     §§push(0);
                     if(_loc4_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr126);
               }
               else
               {
                  §§push(BoosterpackDetail.BUY_BOOSTER_RC);
               }
            }
            if(§§pop() !== _loc3_)
            {
               §§push(2);
            }
            §§goto(addr126);
         }
         §§push(1);
         if(_loc4_)
         {
         }
         addr126:
         switch(§§pop())
         {
            case 0:
               §§push(this._data);
               if(!_loc5_)
               {
                  addr86:
                  §§push(this._data);
                  if(!_loc5_)
                  {
                     addr82:
                     §§push(§§pop().defaultCostUserStock);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        addr84:
                        §§push(this._data);
                        if(_loc4_)
                        {
                           §§push(§§pop().defaultCostAmount);
                           if(!_loc5_)
                           {
                              §§push(§§pop() - §§pop());
                              if(!_loc5_)
                              {
                                 §§pop().defaultCostUserStock = §§pop();
                                 if(_loc4_)
                                 {
                                    sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_BOOSTERPACK_BUY,{
                                       "booster":this._data,
                                       "rc":_loc2_
                                    });
                                    addr135:
                                    if(_loc4_)
                                    {
                                       addr154:
                                       sendNotification(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_IN);
                                       if(_loc5_ && Boolean(_loc3_))
                                       {
                                       }
                                       break;
                                    }
                                 }
                                 break;
                              }
                              addr165:
                              this.startDisableBuyButtonTimer();
                              break;
                           }
                           addr85:
                           §§push(§§pop() - §§pop());
                        }
                        §§goto(addr85);
                        §§push(§§pop().realCurrencyCostAmount);
                     }
                     §§goto(addr84);
                     §§push(this._data);
                  }
                  §§pop().realCurrencyUserStock = §§pop();
                  if(!_loc5_)
                  {
                     §§goto(addr135);
                  }
                  §§goto(addr165);
               }
               else
               {
                  addr65:
                  §§push(this._data);
               }
               §§push(§§pop().realCurrencyUserStock);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§goto(addr82);
               }
               §§goto(addr86);
            case 1:
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(_loc4_ || Boolean(_loc3_))
               {
                  _loc2_ = true;
                  if(!_loc5_)
                  {
                     §§goto(addr65);
                     §§push(this._data);
                  }
               }
               §§goto(addr154);
            default:
               §§goto(addr135);
         }
      }
      
      private function startDisableBuyButtonTimer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._component.goodBuyButton.enabled = false;
            if(_loc1_)
            {
               this._intervalId = setInterval(this.enableBuyButton,1000);
            }
         }
      }
      
      private function enableBuyButton() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            clearInterval(this._intervalId);
            if(!_loc1_)
            {
               §§push(this._component);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr43);
               }
               §§goto(addr38);
            }
         }
         addr38:
         §§pop().goodBuyButton.enabled = this._data.userCanAffordGoodPrice;
         addr43:
         this._component;
      }
      
      private function handleNavigationClick(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = param1.type;
         if(!_loc4_)
         {
            §§push(BoosterpackDetail.SCROLL_RIGHT);
            if(!_loc4_)
            {
               if(§§pop() === _loc3_)
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                        addr133:
                     }
                  }
                  §§goto(addr138);
               }
               else
               {
                  §§push(BoosterpackDetail.SCROLL_LEFT);
               }
            }
            if(§§pop() !== _loc3_)
            {
               §§push(2);
            }
            §§goto(addr138);
         }
         §§push(1);
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr133);
         }
         addr138:
         loop0:
         do
         {
            switch(§§pop())
            {
               case 0:
                  §§push(this._boosterpackBookProxy);
                  if(!(_loc5_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(this._data);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop().slotId);
                     if(_loc5_)
                     {
                        §§push(§§pop().getNextBoosterpackSlotId(§§pop()));
                        if(!(_loc5_ || Boolean(this)))
                        {
                           break loop0;
                        }
                        §§push(§§pop());
                        if(!_loc4_)
                        {
                           _loc2_ = §§pop();
                           if(!(_loc5_ || Boolean(_loc2_)))
                           {
                              addr86:
                           }
                           facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
                              "container":this.container,
                              "content":_loc2_
                           });
                           §§goto(addr152);
                        }
                        continue;
                     }
                  }
                  else
                  {
                     addr64:
                     §§push(§§pop().slotId);
                  }
                  §§push(§§pop().getPreviousBoosterpackSlotId(§§pop()));
                  if(!_loc5_)
                  {
                     break loop0;
                  }
                  continue;
               case 1:
                  §§push(this._boosterpackBookProxy);
                  break;
               default:
                  return;
            }
            §§goto(addr64);
         }
         while(§§push(§§pop()), !_loc5_);
         
         _loc2_ = §§pop();
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§goto(addr86);
         }
         addr152:
      }
      
      private function handleOpenTreasury(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         }
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._component);
            if(!_loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this._component = new BoosterpackDetail();
                     if(_loc1_ && _loc2_)
                     {
                     }
                     addr60:
                     this.container.contentGroup.addElement(this._component);
                  }
               }
               §§push(this._component);
            }
            §§pop().data = this._data;
            if(_loc2_)
            {
               §§goto(addr60);
            }
         }
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(param1 is BoosterpackVo)
            {
               if(!_loc2_)
               {
                  this._data = param1 as BoosterpackVo;
                  if(_loc2_)
                  {
                  }
               }
               addr50:
               this.setupListeners();
            }
            §§goto(addr52);
         }
         this.setInitialValues();
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr50);
         }
         addr52:
      }
      
      override public function getMediatorName() : String
      {
         return BoosterpackDetailMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
            if(_loc3_ || Boolean(param1))
            {
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr92);
               }
               §§goto(addr91);
            }
            addr91:
            if(§§pop() === §§pop())
            {
               addr92:
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr100);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
               }
               §§push(1);
               if(_loc4_)
               {
               }
               §§goto(addr100);
            }
            else
            {
               §§push(2);
            }
            addr100:
            switch(§§pop())
            {
               case 0:
                  this.updateData(false);
                  if(_loc3_ || _loc3_)
                  {
                     break;
                  }
                  addr37:
                  break;
               case 1:
                  this.updateData(true);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr37);
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc4_ && _loc3_)
         {
         }
         §§goto(addr100);
      }
      
      private function updateData(param1:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PlayerGoodsStockProxy = null;
         var _loc3_:PlayerResourceProxy = null;
         if(_loc5_)
         {
            if(!param1)
            {
               _loc3_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
               if(!_loc4_)
               {
                  this._data.realCurrencyUserStock = _loc3_.realCurrency;
               }
            }
            §§goto(addr94);
         }
         _loc2_ = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         if(_loc5_ || Boolean(this))
         {
            _loc2_.getGoodByConfigId(this._data.defaultCostConfig.configId);
            if(_loc4_ && Boolean(_loc2_))
            {
            }
            §§goto(addr108);
         }
         this._data.defaultCostUserStock = _loc2_.getGoodByConfigId(this._data.defaultCostConfig.configId).playerStock;
         if(_loc5_)
         {
            addr94:
            §§push(this._component);
            if(_loc5_ || Boolean(_loc2_))
            {
               §§pop().data = this._data;
               §§goto(addr111);
            }
            §§pop().updateData();
            §§goto(addr111);
         }
         addr111:
         if(!_loc4_)
         {
            addr108:
            §§push(this._component);
         }
      }
   }
}

