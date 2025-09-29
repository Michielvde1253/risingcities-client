package net.bigpoint.cityrama.view.cityTreasury
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackUpsellingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentUpsellDTO;
   import net.bigpoint.cityrama.view.cityTreasury.event.CityTreasuryEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryTabView;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   
   public class CityTreasuryPackTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "CityTreasuryPackTabMediator";
      
      private static const UI_MEDIATOR_NAME:String;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "CityTreasuryPackTabMediator";
         if(_loc1_ || CityTreasuryPackTabMediator)
         {
            UI_MEDIATOR_NAME = UserInterfaceInfoLayerMediator.NAME + NAME;
         }
      }
      
      private var _component:CityTreasuryTabView;
      
      private var _lineContainer:Group;
      
      private var _cTP:CityTreasuryProxy;
      
      public function CityTreasuryPackTabMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super(NAME,param1);
         }
      }
      
      public function init(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!this.component)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr70);
            }
            §§goto(addr50);
         }
         this._component = new CityTreasuryTabView();
         if(_loc2_ || _loc3_)
         {
            addr50:
            this.setLayerData(param1);
            if(_loc2_ || _loc2_)
            {
               this.container.contentGroup.addElement(this.component);
               if(_loc2_)
               {
                  addr68:
                  this.addListener();
               }
            }
            addr70:
            return;
         }
         §§goto(addr68);
      }
      
      private function setLayerData(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.component.data = this.treasuryProxy.getCityTreasuryContentVo(CityTreasuryTabProxy.PACKS_TAB_INDEX,param1);
            if(_loc3_)
            {
            }
            §§goto(addr28);
         }
         this.createUIInfoLayer();
         addr28:
      }
      
      private function createUIInfoLayer() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            facade.removeMediator(UI_MEDIATOR_NAME);
         }
         var _loc1_:Vector.<UiInfolayerAlignmentLine> = new Vector.<UiInfolayerAlignmentLine>(0);
         if(!_loc3_)
         {
            if(this._lineContainer)
            {
               if(!_loc3_)
               {
                  this._lineContainer.removeAllElements();
                  if(_loc4_)
                  {
                  }
                  §§goto(addr63);
               }
            }
            this._lineContainer = new Group();
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this._lineContainer.percentHeight = 100;
               if(!_loc3_)
               {
                  addr63:
                  this._lineContainer.percentWidth = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr79:
            var _loc2_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
            if(!_loc3_)
            {
               _loc2_.setProperties(260,250,440,UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP,0);
               if(_loc4_)
               {
               }
               §§goto(addr123);
            }
            _loc1_.push(_loc2_);
            if(!_loc3_)
            {
               this._lineContainer.addElement(_loc2_);
               if(!_loc3_)
               {
                  facade.removeMediator(UI_MEDIATOR_NAME);
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr123);
            }
            addr123:
            facade.registerMediator(new UserInterfaceInfoLayerMediator(_loc1_,this));
            return;
         }
         this.component.addElement(this._lineContainer);
         §§goto(addr63);
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               §§push(CityTreasuryEvent.TREASURY_BUTTON_CLICKED);
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().addEventListener(§§pop(),this.handleButtonClicked);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(this.component);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr84:
                        §§pop().addEventListener(§§pop(),this.hideUIInfoLayer);
                        §§goto(addr87);
                     }
                  }
               }
               §§pop().addEventListener(§§pop(),this.showUIInfoLayer);
               if(_loc2_)
               {
               }
               addr87:
               return;
            }
            addr82:
            §§goto(addr84);
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
         }
         §§goto(addr82);
         §§push(this.component);
      }
      
      private function handleButtonClicked(param1:CityTreasuryEvent) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc4_:PlayerProxy = null;
         var _loc5_:TimerProxy = null;
         var _loc6_:PlayerPaymentUpsellDTO = null;
         var _loc7_:ConfigPaymentPackUpsellingDTO = null;
         if(!(_loc10_ && Boolean(param1)))
         {
            param1.stopPropagation();
         }
         var _loc2_:* = "";
         var _loc3_:Boolean = false;
         if(_loc11_)
         {
            §§push(param1.selectedPack);
            if(!_loc10_)
            {
               addr250:
               if(§§pop())
               {
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     §§push(param1.selectedPack);
                  }
               }
               sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,{
                  "category":CityTreasuryProxy.PAYMENT_CATEGORY_STARTER,
                  "itemKey":_loc2_,
                  "deeplink":_loc3_
               });
               return;
            }
            §§push(§§pop().key);
            if(!_loc10_)
            {
               §§push(§§pop());
            }
            _loc2_ = §§pop();
         }
         _loc4_ = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         _loc5_ = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         _loc6_ = _loc4_.player.playerPaymentPackInfo.upsellPaymentPack;
         §§push((_loc6_) && _loc5_.currentTimeStamp);
         if(_loc11_)
         {
            §§push(§§pop());
            if(_loc11_)
            {
               if(§§pop())
               {
                  if(_loc11_ || Boolean(this))
                  {
                     §§pop();
                     if(!(_loc10_ && _loc3_))
                     {
                        §§push(_loc5_.currentTimeStamp);
                        if(!(_loc10_ && Boolean(this)))
                        {
                           §§push(_loc6_.startTime);
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() >= §§pop());
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop());
                                 if(_loc11_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                           §§goto(addr200);
                        }
                        §§goto(addr196);
                     }
                     §§goto(addr194);
                  }
               }
               §§goto(addr177);
            }
            §§goto(addr178);
         }
         §§goto(addr186);
      }
      
      private function showUIInfoLayer(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.cid);
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!_loc4_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_)
            {
            }
            §§goto(addr71);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":0,
            "pt":_loc3_,
            "type":param1.callerType
         },this.getMediatorName());
         addr71:
      }
      
      private function hideUIInfoLayer(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.removeListener();
            if(!_loc2_)
            {
               super.onRemove();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               addr70:
               §§push(CityTreasuryEvent.TREASURY_BUTTON_CLICKED);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().removeEventListener(§§pop(),this.handleButtonClicked);
                  if(_loc1_)
                  {
                  }
                  addr80:
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.showUIInfoLayer);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr80);
               }
               §§goto(addr87);
            }
            §§goto(addr84);
         }
         §§push(this.component);
         if(!(_loc2_ && _loc1_))
         {
            §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr70);
            }
            §§goto(addr84);
         }
         addr84:
         §§pop().removeEventListener(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this.hideUIInfoLayer);
         addr87:
      }
      
      private function get container() : CityTreasuryLayer
      {
         return super.viewComponent as CityTreasuryLayer;
      }
      
      private function get component() : CityTreasuryTabView
      {
         return this._component as CityTreasuryTabView;
      }
      
      private function get treasuryProxy() : CityTreasuryProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._cTP);
            if(_loc2_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._cTP = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
                  }
               }
            }
            §§goto(addr62);
         }
         addr62:
         this._cTP;
         return §§pop();
      }
   }
}

