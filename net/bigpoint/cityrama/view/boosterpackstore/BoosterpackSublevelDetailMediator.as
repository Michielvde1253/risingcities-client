package net.bigpoint.cityrama.view.boosterpackstore
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.boosterpack.BoosterpackBookProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackDetail;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackSublevelDetail;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoosterpackSublevelDetailMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "BoosterpackSublevelDetailMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && BoosterpackSublevelDetailMediator))
      {
         NAME = "BoosterpackSublevelDetailMediator";
      }
      
      private var _boosterpackBookProxy:BoosterpackBookProxy;
      
      private var _component:BoosterpackSublevelDetail;
      
      private var _data:BoosterpackVo;
      
      private var _boosterType:String;
      
      public function BoosterpackSublevelDetailMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._boosterType = BoosterpackBookProxy.SUBLEVEL_BOOSTER;
            if(!(_loc2_ && _loc2_))
            {
               super(NAME,param1);
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.onRegister();
            if(_loc1_ || _loc2_)
            {
               this.prepareProxies();
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.onRemove();
            if(!_loc2_)
            {
               this.removeListeners();
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this._component);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(§§pop());
                     if(_loc1_ || _loc2_)
                     {
                        §§push(§§pop());
                        if(!(_loc2_ && _loc1_))
                        {
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                                 §§pop();
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    addr127:
                                    §§push(this.container);
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop().contentGroup);
                                       if(_loc1_ || Boolean(this))
                                       {
                                       }
                                       addr100:
                                       §§pop();
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§push(this._component);
                                       }
                                    }
                                    §§pop().contentGroup.removeElement(this._component);
                                 }
                              }
                           }
                        }
                        addr92:
                        if(§§pop())
                        {
                           if(!(_loc2_ && _loc1_))
                           {
                              §§goto(addr100);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr92);
                     §§push(§§pop());
                  }
                  §§goto(addr92);
                  §§push(§§pop().parent == this.container.contentGroup);
               }
            }
            §§goto(addr127);
            §§push(this.container);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._component);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            addr95:
            §§pop().removeEventListener(BoosterpackDetail.BUY_BOOSTER_GOOD,this.handleBuyBoosterClick);
            return;
            addr93:
         }
         §§push(this._component);
         if(_loc1_)
         {
            §§push(BoosterpackDetail.SCROLL_RIGHT);
            if(_loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.handleNavigationClick);
               if(_loc1_ || _loc2_)
               {
                  §§push(this._component);
                  if(!_loc2_)
                  {
                     §§push(BoosterpackDetail.SCROLL_LEFT);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
               addr91:
               §§push(this._component);
            }
            §§pop().removeEventListener(§§pop(),this.handleNavigationClick);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr91);
            }
            §§goto(addr95);
         }
         §§goto(addr93);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._component);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     addr91:
                     §§push(this._component);
                  }
               }
               else
               {
                  §§push(this._component);
                  if(!_loc2_)
                  {
                     §§push(BoosterpackDetail.SCROLL_RIGHT);
                     if(!_loc2_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleNavigationClick);
                        if(!_loc2_)
                        {
                           §§push(this._component);
                           if(_loc1_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr98);
                     }
                     §§goto(addr95);
                  }
               }
               addr95:
               §§pop().addEventListener(§§pop(),this.handleBuyBoosterClick);
               addr98:
               return;
               §§push(BoosterpackDetail.BUY_BOOSTER_GOOD);
            }
            §§push(BoosterpackDetail.SCROLL_LEFT);
            if(!_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleNavigationClick);
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr91);
               }
               §§goto(addr98);
            }
            §§goto(addr95);
         }
      }
      
      private function handleNavigationClick(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = param1.type;
         if(_loc4_ || Boolean(param1))
         {
            §§push(BoosterpackDetail.SCROLL_RIGHT);
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop() === _loc3_)
               {
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§push(0);
                     if(!(_loc4_ || Boolean(_loc3_)))
                     {
                        addr141:
                     }
                  }
                  §§goto(addr153);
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
            §§goto(addr153);
         }
         §§push(1);
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr141);
         }
         addr153:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(this._boosterpackBookProxy);
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  §§push(this._data);
                  if(_loc4_)
                  {
                     §§push(§§pop().slotId);
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(this._boosterType);
                        if(_loc4_)
                        {
                           §§push(§§pop().getNextBoosterpackSlotId(§§pop(),§§pop()));
                           if(_loc4_)
                           {
                              §§push(§§pop());
                              if(!_loc5_)
                              {
                                 _loc2_ = §§pop();
                                 if(!_loc4_)
                                 {
                                    addr74:
                                 }
                                 facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
                                    "container":this.container,
                                    "content":_loc2_,
                                    "type":this._boosterType
                                 });
                                 §§goto(addr175);
                              }
                              break loop0;
                           }
                        }
                        addr68:
                        §§push(§§pop());
                        if(!_loc5_)
                        {
                           break loop0;
                        }
                        continue;
                     }
                     addr60:
                     §§push(§§pop().getPreviousBoosterpackSlotId(§§pop(),§§pop()));
                     if(!(_loc4_ || Boolean(this)))
                     {
                        continue;
                     }
                     §§goto(addr68);
                  }
                  else
                  {
                     addr57:
                     §§push(§§pop().slotId);
                  }
                  §§goto(addr60);
                  §§push(this._boosterType);
                  break;
               case 1:
                  §§push(this._boosterpackBookProxy);
                  break;
               default:
                  return;
            }
            §§goto(addr57);
         }
         _loc2_ = §§pop();
         if(!_loc5_)
         {
            §§goto(addr74);
         }
         addr175:
      }
      
      private function handleBuyBoosterClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._data);
            §§push(this._data.defaultCostUserStock);
            if(_loc3_)
            {
               §§push(§§pop() - this._data.defaultCostAmount);
            }
            §§pop().defaultCostUserStock = §§pop();
            if(!(_loc2_ && _loc2_))
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_BOOSTERPACK_BUY,{
                  "booster":this._data,
                  "rc":false
               });
            }
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._boosterpackBookProxy = facade.retrieveProxy(BoosterpackBookProxy.NAME) as BoosterpackBookProxy;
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
         if(!_loc2_)
         {
            if(param1 is BoosterpackVo)
            {
               if(_loc2_ && _loc2_)
               {
               }
               addr45:
               this.setupListeners();
            }
            §§goto(addr47);
         }
         this._data = param1 as BoosterpackVo;
         if(!_loc2_)
         {
            this.setInitialValues();
            if(_loc2_)
            {
            }
            addr47:
            return;
         }
         §§goto(addr45);
      }
      
      private function updateData() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:PlayerGoodsStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         var _loc2_:GoodObjectVo = _loc1_.getGoodByConfigId(this._data.defaultCostConfig.configId);
         if(_loc3_ || Boolean(_loc2_))
         {
            this._data.defaultCostUserStock = _loc2_.playerStock;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(this._component);
               if(_loc3_)
               {
                  §§pop().data = this._data;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr78);
            }
         }
         addr78:
         §§pop().checkButtonStates();
         addr79:
         this._component;
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(!this._component)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._component = new BoosterpackSublevelDetail();
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            this.updateData();
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr71);
         }
         this.container.contentGroup.addElement(this._component);
         addr71:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr69);
         }
         §§push(0);
         if(_loc3_ && Boolean(_loc2_))
         {
         }
         addr69:
         if(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.updateData();
               if(_loc4_ || Boolean(param1))
               {
                  break;
               }
         }
      }
   }
}

