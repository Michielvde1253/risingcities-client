package net.bigpoint.cityrama.view.shopBook
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.ShopDetailViewVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.UpgradeProgressComponent;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.shopBook.ui.components.NumericMaxStepperComponent;
   import net.bigpoint.cityrama.view.shopBook.ui.components.ShopPopup;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ShopBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ShopBookMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "ShopBookMediator";
      }
      
      private var _buildingData:ShopDetailViewVo;
      
      private var _soundProxy:SoundProxy;
      
      public function ShopBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         addr43:
         this.addEventListener();
      }
      
      private function addEventListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§push(ShopPopup.TO_STORE);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.handleToStore);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(_loc1_ || _loc2_)
                     {
                        §§push(ShopPopup.TO_STORAGE);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop().addEventListener(§§pop(),this.handleToStorage);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(this.component);
                              if(_loc2_ && _loc1_)
                              {
                              }
                              addr205:
                              §§pop().addEventListener(Event.CLOSE,this.handleClose);
                           }
                           addr161:
                           §§push(this.component);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(NumericMaxStepperComponent.MAX_PLUS_CLICKED);
                              if(_loc1_ || _loc1_)
                              {
                                 §§pop().addEventListener(§§pop(),this.handleMaxPlusClicked);
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                              }
                              addr198:
                              §§pop().addEventListener(§§pop(),this.handleUpgradeBuilding);
                              if(_loc1_)
                              {
                                 addr203:
                                 §§goto(addr205);
                                 §§push(this.component);
                              }
                           }
                           §§push(UpgradeProgressComponent.BUY_UPGRADE);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr198);
                        }
                     }
                  }
                  §§push(this.component);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(UpgradeProgressComponent.BUY_DD);
                     if(!_loc2_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleBuyDD);
                        if(!_loc2_)
                        {
                           addr152:
                           §§push(this.component);
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr161);
                           }
                        }
                     }
                  }
                  §§goto(addr205);
               }
               §§pop().addEventListener(§§pop(),this.handleBuyUpgrade);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.component);
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr198);
                     §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
                  }
                  §§goto(addr205);
               }
               §§goto(addr203);
            }
            §§push(NumericMaxStepperComponent.MAX_MINUS_CLICKED);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.handleMaxMinusClicked);
               if(_loc1_)
               {
                  §§goto(addr161);
               }
               §§goto(addr152);
            }
            §§goto(addr198);
         }
      }
      
      private function removeEventListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§push(UpgradeProgressComponent.BUY_UPGRADE);
               if(_loc2_ || _loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleBuyUpgrade);
                  if(!_loc1_)
                  {
                     §§push(this.component);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(UpgradeProgressComponent.BUY_DD);
                        if(_loc2_ || Boolean(this))
                        {
                           §§pop().removeEventListener(§§pop(),this.handleBuyDD);
                           if(_loc2_)
                           {
                              §§push(this.component);
                              if(_loc2_ || _loc2_)
                              {
                              }
                              addr86:
                              §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                              if(!_loc1_)
                              {
                                 §§push(this.component);
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    §§push(ShopPopup.TO_STORE);
                                    if(_loc1_)
                                    {
                                    }
                                    addr154:
                                    §§pop().removeEventListener(§§pop(),this.handleMaxMinusClicked);
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                 }
                              }
                              addr111:
                              §§push(this.component);
                              if(_loc1_)
                              {
                              }
                              addr138:
                              §§push(NumericMaxStepperComponent.MAX_MINUS_CLICKED);
                              if(_loc2_ || _loc1_)
                              {
                                 §§goto(addr154);
                              }
                              §§pop().removeEventListener(§§pop(),this.handleMaxPlusClicked);
                           }
                        }
                        addr106:
                        §§pop().removeEventListener(§§pop(),this.handleToStore);
                        if(_loc2_)
                        {
                           §§goto(addr111);
                        }
                     }
                     §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr106);
                  }
                  return;
               }
               §§pop().removeEventListener(§§pop(),this.handleUpgradeBuilding);
               if(!_loc1_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     §§goto(addr86);
                  }
                  §§goto(addr138);
               }
               §§goto(addr86);
            }
            §§push(ShopPopup.TO_STORAGE);
            if(!(_loc1_ && _loc2_))
            {
               §§pop().removeEventListener(§§pop(),this.handleToStorage);
               if(!_loc1_)
               {
                  §§push(this.component);
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr86);
                  }
                  addr166:
                  §§goto(addr86);
                  §§push(NumericMaxStepperComponent.MAX_PLUS_CLICKED);
               }
            }
            §§goto(addr154);
         }
         §§goto(addr166);
         §§push(this.component);
      }
      
      private function handleUpgradeBuilding(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && _loc3_))
         {
            param1.stopPropagation();
            if(_loc5_ || _loc3_)
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            }
         }
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:BillboardObject = _loc2_.getBillboardById(this._buildingData.buildingID) as BillboardObject;
         if(!_loc4_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc3_);
         }
      }
      
      private function handleBuyDD(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(!(_loc2_ && Boolean(param1)))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      private function handleBuyUpgrade(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(!(_loc2_ && Boolean(this)))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(_loc3_)
               {
               }
               addr59:
               this.handleClose();
            }
            §§goto(addr61);
         }
         sendNotification(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,this._buildingData.buildingID);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr61:
      }
      
      private function handleMaxMinusClicked(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               this._soundProxy.playButtonClick();
               if(!_loc3_)
               {
                  facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_UNSTACK_NEED,{
                     "amount":this.getMaxMinusAmount(),
                     "good":this.component.good,
                     "building":this._buildingData
                  });
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr67);
               }
            }
         }
         this.checkCloseLayerAutomatically();
         addr67:
      }
      
      private function getMaxMinusAmount() : int
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ShopStockGoodVo = null;
         for each(_loc1_ in this._buildingData.storeStock)
         {
            if(!_loc5_)
            {
               if(_loc1_.goodVo.config.id == this.component.good.config.id)
               {
                  if(_loc4_)
                  {
                     return _loc1_.stockCurrent;
                  }
               }
            }
         }
         return 0;
      }
      
      private function handleMaxPlusClicked(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_ && Boolean(this))
            {
            }
            addr60:
            this.checkCloseLayerAutomatically();
            §§goto(addr62);
         }
         this._soundProxy.playButtonClick();
         if(_loc2_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_STACK_NEED,{
               "amount":this.getMaxPlusAmount(),
               "good":this.component.good,
               "building":this._buildingData
            });
            if(_loc3_)
            {
            }
            addr62:
            return;
         }
         §§goto(addr60);
      }
      
      private function getMaxPlusAmount() : int
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:ShopStockGoodVo = null;
         var _loc3_:* = 0;
         var _loc4_:GoodObjectVo = null;
         var _loc1_:int = 0;
         var _loc5_:* = 0;
         for each(_loc2_ in this._buildingData.storeStock)
         {
            if(!(_loc8_ && Boolean(this)))
            {
               §§push(_loc2_.goodVo.config.id);
               if(!_loc8_)
               {
                  if(§§pop() == this.component.good.config.id)
                  {
                     if(_loc8_ && Boolean(_loc1_))
                     {
                     }
                     addr77:
                     break;
                  }
                  continue;
               }
               addr76:
               _loc1_ = §§pop();
               addr75:
               §§goto(addr77);
            }
            §§push(_loc2_.stockMax);
            if(_loc7_ || Boolean(_loc3_))
            {
               §§goto(addr75);
               §§push(§§pop() - _loc2_.stockCurrent);
            }
            §§goto(addr76);
         }
         if(!_loc8_)
         {
            if(_loc7_ || Boolean(_loc1_))
            {
               §§push(0);
               if(!_loc8_)
               {
                  _loc3_ = §§pop();
               }
               addr103:
               _loc5_ = §§pop();
            }
            §§goto(addr103);
            §§push(0);
         }
         for each(_loc4_ in this._buildingData.storageInterests)
         {
            if(_loc4_.config.id == this.component.good.config.id)
            {
               if(!(_loc8_ && Boolean(this)))
               {
                  §§push(_loc4_.playerStock);
                  if(_loc7_ || Boolean(this))
                  {
                     §§push(§§pop());
                  }
                  _loc3_ = §§pop();
               }
               break;
            }
         }
         if(_loc7_)
         {
            §§goto(addr179);
         }
         §§push(_loc1_);
         if(_loc7_ || Boolean(this))
         {
            return §§pop();
         }
         addr179:
         §§push(_loc3_);
         if(_loc7_ || Boolean(_loc3_))
         {
            if(§§pop() >= _loc1_)
            {
               if(_loc8_)
               {
               }
            }
            §§push(_loc3_);
         }
         return §§pop();
      }
      
      private function handleToStore(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(!_loc2_)
            {
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_STACK_NEED,{
                  "amount":this.component.amount,
                  "good":this.component.good,
                  "building":this._buildingData
               });
            }
         }
      }
      
      private function handleToStorage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_UNSTACK_NEED,{
            "amount":this.component.amount,
            "good":this.component.good,
            "building":this._buildingData
         });
         addr44:
      }
      
      private function checkCloseLayerAutomatically() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this._buildingData.storageInterests.length < 2)
            {
               if(!(_loc2_ && _loc1_))
               {
                  TweenMax.delayedCall(0.8,this.handleClose);
               }
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRegister();
            if(!(_loc1_ && _loc1_))
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr100);
            }
         }
         §§push(this.component);
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               if(!_loc1_)
               {
                  §§push(this.component);
               }
               §§goto(addr100);
            }
            §§goto(addr95);
         }
         addr95:
         §§pop().addEventListener(§§pop(),this.component_ITEM_OVERHandler);
         if(_loc2_)
         {
            §§goto(addr100);
         }
         addr100:
         sendNotification(VirtualTaskNotificationInterest.SHOPLAYER_OPENED);
         UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc2_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  §§goto(addr66);
               }
               addr54:
               §§pop().removeEventListener(§§pop(),this.component_ITEM_OVERHandler);
               if(_loc1_)
               {
                  addr66:
                  TweenMax.killDelayedCallsTo(this.handleClose);
                  if(!_loc2_)
                  {
                     addr72:
                     this.removeEventListener();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
                  super.onRemove();
                  if(_loc1_ || Boolean(this))
                  {
                     sendNotification(VirtualTaskNotificationInterest.SHOPLAYER_CLOSED);
                  }
                  addr89:
                  return;
               }
               §§goto(addr72);
            }
            addr52:
            §§goto(addr54);
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
         }
         §§goto(addr52);
         §§push(this.component);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.NEED_BUILDING_DATA_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:MainLayerProxy = null;
         var _loc3_:BillboardObject = null;
         var _loc4_:* = param1.getName();
         if(_loc6_)
         {
            §§goto(addr99);
         }
         §§push(0);
         if(_loc6_ || Boolean(param1))
         {
         }
         addr99:
         if(ApplicationNotificationConstants.NEED_BUILDING_DATA_CHANGED !== _loc4_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
               _loc3_ = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME)).getBillboardById(Number(this._buildingData.buildingID));
               if(_loc6_ || Boolean(param1))
               {
                  this.setData(_loc2_.getShopDetailViewVo(ShopFieldObject(_loc3_).shopFieldObjectVo));
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._buildingData = param1 as ShopDetailViewVo;
            if(!(_loc2_ && _loc2_))
            {
               this.component.data = this._buildingData;
            }
         }
      }
      
      public function get component() : ShopPopup
      {
         return super.viewComponent as ShopPopup;
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!(_loc5_ && _loc2_))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_ || _loc2_)
            {
            }
            §§goto(addr79);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":0,
            "pt":_loc3_,
            "type":param1.callerType
         },NAME);
         addr79:
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
   }
}

