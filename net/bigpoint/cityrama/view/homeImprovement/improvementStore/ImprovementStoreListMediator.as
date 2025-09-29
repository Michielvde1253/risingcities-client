package net.bigpoint.cityrama.view.homeImprovement.improvementStore
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementStoreProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementBoosterpackVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.ImprovementStoreDataGrid;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.vo.ImprovementStoreDataGridLayerVo;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ImprovementStoreListMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ImprovementStoreListMediator";
      
      private static const UI_MEDIATOR_NAME:String;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "ImprovementStoreListMediator";
         if(_loc1_)
         {
            UI_MEDIATOR_NAME = UserInterfaceInfoLayerMediator.NAME + NAME;
         }
      }
      
      private var _component:ImprovementStoreDataGrid;
      
      private var _data:ImprovementStoreDataGridLayerVo;
      
      private var _featureProxy:FeatureProxy;
      
      private var _intervalId:uint;
      
      public function ImprovementStoreListMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.onRemove();
            addr123:
            if(!_loc1_)
            {
               this.removeListener();
               if(_loc2_ || _loc1_)
               {
                  §§push(this._component);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(§§pop());
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(§§pop());
                        if(!_loc1_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§pop();
                                 if(_loc1_)
                                 {
                                 }
                                 §§goto(addr127);
                              }
                           }
                           addr87:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc2_ || _loc2_)
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§push(this._component);
                              }
                              §§goto(addr127);
                           }
                        }
                     }
                     §§goto(addr113);
                  }
                  addr113:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
                  addr127:
                  return;
                  §§push(§§pop().parent == this.container.contentGroup);
               }
            }
            this.container.contentGroup.removeElement(this._component);
            §§goto(addr127);
         }
         §§push(this.container);
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(§§pop().contentGroup);
            if(_loc2_)
            {
               §§goto(addr87);
            }
            §§goto(addr113);
         }
         §§goto(addr123);
      }
      
      public function removeRelevantListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.removeListener();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         var _loc3_:ImprovementStoreDataGridLayerVo = new ImprovementStoreDataGridLayerVo();
         if(!(_loc6_ && Boolean(this)))
         {
            _loc3_.improvementPacks = this._data.improvementPacks;
            if(_loc5_)
            {
               _loc3_.realCurrency = this._data.realCurrency;
               if(_loc5_)
               {
               }
            }
            _loc3_.virtualCurrency = this._data.virtualCurrency;
         }
         var _loc4_:* = param1.getName();
         if(!_loc6_)
         {
            §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
            if(_loc5_ || Boolean(this))
            {
               §§push(_loc4_);
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                        }
                     }
                     §§goto(addr118);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED);
                  }
               }
               §§goto(addr109);
            }
            addr109:
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr118:
            switch(§§pop())
            {
               case 0:
                  _loc3_.realCurrency = _loc2_.realCurrency;
                  if(_loc5_)
                  {
                     break;
                  }
                  addr74:
                  break;
               case 1:
                  _loc3_.virtualCurrency = _loc2_.ingameCurrency;
                  if(!_loc6_)
                  {
                     §§goto(addr74);
                  }
            }
            §§push(this._component);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§pop().data = _loc3_;
               §§goto(addr151);
            }
            §§pop().visible = true;
            addr151:
            if(_loc5_ || Boolean(_loc2_))
            {
               §§push(this._component);
            }
            return;
            §§push(_loc4_);
         }
         §§push(1);
         if(_loc6_)
         {
         }
         §§goto(addr118);
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._component);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._component = new ImprovementStoreDataGrid();
                     if(_loc2_ && _loc1_)
                     {
                     }
                     addr59:
                     §§push(this._component);
                     if(!_loc2_)
                     {
                        §§pop().visible = true;
                        if(_loc1_)
                        {
                        }
                        §§goto(addr104);
                     }
                     addr87:
                     §§pop().locked(this._featureProxy.improvementFeatureUnlockLevel);
                     if(!(_loc2_ && _loc2_))
                     {
                        addr98:
                        this.container.contentGroup.addElement(this._component);
                     }
                     §§goto(addr104);
                  }
                  if(!this._featureProxy.improvementFeatureUnlocked)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr98);
               }
               §§push(this._component);
               if(_loc2_)
               {
               }
               §§goto(addr87);
            }
            §§pop().data = this._data;
            if(!_loc2_)
            {
               §§goto(addr59);
            }
            addr104:
            return;
         }
         §§goto(addr59);
         §§push(this._component);
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._component);
            if(!_loc2_)
            {
               §§push(ImprovementStoreDataGrid.BUY_PACK);
               if(!(_loc2_ && _loc1_))
               {
                  §§pop().addEventListener(§§pop(),this.handleBuy);
                  addr140:
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._component);
                     if(_loc1_)
                     {
                        §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_REAL);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr86:
                        §§pop().addEventListener(§§pop(),this.handleCurrencyRebuy);
                        if(_loc1_)
                        {
                        }
                        addr115:
                        §§push(this._component);
                        if(_loc1_ || _loc2_)
                        {
                           §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                           if(!_loc2_)
                           {
                              addr135:
                              §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr147);
                           }
                           §§goto(addr144);
                        }
                        addr142:
                        addr144:
                        §§pop().addEventListener(§§pop(),this.component_ITEM_OVERHandler);
                        addr147:
                        return;
                        §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                     }
                  }
                  §§goto(addr142);
                  §§push(this._component);
               }
               §§pop().addEventListener(§§pop(),this.handleCurrencyRebuy);
               if(_loc1_ || Boolean(this))
               {
                  §§push(this._component);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr142);
               }
               §§goto(addr115);
            }
            §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL);
            if(!_loc2_)
            {
               §§goto(addr86);
            }
            §§goto(addr135);
         }
         facade.removeMediator(UI_MEDIATOR_NAME);
         if(_loc1_)
         {
            facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.uiInfolayerAlignmentLine],this));
            if(_loc2_)
            {
            }
            §§goto(addr140);
         }
         §§goto(addr86);
      }
      
      private function handleBuy(param1:Event) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc6_)
            {
            }
            §§goto(addr29);
         }
         this._component.visible = false;
         addr29:
         var _loc2_:ImprovementStoreProxy = facade.retrieveProxy(ImprovementStoreProxy.NAME) as ImprovementStoreProxy;
         var _loc3_:ImprovementBoosterpackVo = this._component.selectedItem;
         if(_loc6_ || Boolean(param1))
         {
            _loc2_.boughtImprovementPackVo = _loc3_;
         }
         var _loc4_:* = _loc3_.currencyType == ServerResConst.RESOURCE_REALCURRENCY;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_IMPROVEMENT_BOOSTER_BUY,{
               "boosterId":_loc3_.config.id,
               "real":_loc4_
            });
            if(!_loc5_)
            {
               this.startDisableBuyButtonTimer();
               if(!_loc5_)
               {
                  if(_loc4_)
                  {
                     if(_loc5_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr109);
            }
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
         addr109:
      }
      
      private function handleCurrencyRebuy(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               if(param1.type == ImprovementStoreDataGrid.OPEN_CURRENCY_REAL)
               {
                  if(!_loc3_)
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                     if(_loc2_)
                     {
                     }
                  }
               }
               else if(param1.type == ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL)
               {
                  if(_loc2_)
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
                  }
               }
               §§goto(addr67);
            }
         }
         addr67:
      }
      
      private function startDisableBuyButtonTimer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._component.enableBuyButton(false);
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr40);
         }
         this._intervalId = setInterval(this.enableBuyButton,1000);
         addr40:
      }
      
      private function enableBuyButton() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            clearInterval(this._intervalId);
            if(_loc1_ || _loc1_)
            {
               §§push(this._component);
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr59:
               §§pop().enableBuyButton(true);
            }
            §§goto(addr59);
            §§push(this._component);
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._component);
            if(!_loc1_)
            {
               §§push(ImprovementStoreDataGrid.BUY_PACK);
               if(_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleBuy);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this._component);
                     if(_loc1_)
                     {
                     }
                     addr98:
                     §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr111);
                  }
                  addr107:
                  addr111:
                  §§pop().removeEventListener(§§pop(),this.component_ITEM_OVERHandler);
                  return;
                  §§push(this._component);
                  §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
               }
               §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               if(!_loc1_)
               {
                  §§goto(addr107);
               }
               §§goto(addr111);
            }
            §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_REAL);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.handleCurrencyRebuy);
               if(_loc1_ && Boolean(this))
               {
               }
               addr94:
               §§push(this._component);
               if(!_loc1_)
               {
                  §§goto(addr98);
               }
               §§goto(addr107);
            }
            §§goto(addr98);
         }
         §§push(this._component);
         if(_loc2_)
         {
            §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().addEventListener(§§pop(),this.handleCurrencyRebuy);
               if(_loc2_)
               {
                  §§goto(addr94);
               }
            }
            §§goto(addr98);
         }
         §§goto(addr107);
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!_loc5_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr75);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
            "pt":_loc3_,
            "type":UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT_BOOSTER
         },NAME);
         addr75:
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayerResourceProxy = null;
         if(_loc4_ || Boolean(this))
         {
            if(param1 is Vector.<ImprovementBoosterpackVo>)
            {
               if(_loc4_)
               {
                  this._data = new ImprovementStoreDataGridLayerVo();
                  if(_loc4_ || _loc3_)
                  {
                     this._data.improvementPacks = param1 as Vector.<ImprovementBoosterpackVo>;
                  }
               }
            }
            §§goto(addr114);
         }
         _loc2_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(_loc4_ || Boolean(param1))
         {
            §§push(this._data);
            if(!_loc3_)
            {
               §§push(_loc2_.realCurrency);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§pop().realCurrency = §§pop();
                  §§goto(addr108);
               }
               §§goto(addr100);
            }
            addr100:
            §§pop().virtualCurrency = §§pop();
            if(_loc4_ || Boolean(param1))
            {
               addr108:
               if(!_loc3_)
               {
                  §§push(this._data);
               }
               this.setInitialValues();
               if(_loc4_)
               {
               }
               §§goto(addr114);
            }
            addr114:
            return;
            §§push(_loc2_.ingameCurrency);
         }
         this.setupListener();
         §§goto(addr114);
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         }
      }
   }
}

