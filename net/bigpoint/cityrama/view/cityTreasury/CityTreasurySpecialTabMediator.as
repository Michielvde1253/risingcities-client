package net.bigpoint.cityrama.view.cityTreasury
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryTabVo;
   import net.bigpoint.cityrama.view.cityTreasury.event.BonusCodeEvent;
   import net.bigpoint.cityrama.view.cityTreasury.event.CityTreasuryEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryTabView;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CityTreasurySpecialTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "CityTreasurySpecialTabMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "CityTreasurySpecialTabMediator";
      }
      
      private var _component:CityTreasuryTabView;
      
      private var _data:CityTreasuryTabVo;
      
      private var _cTP:CityTreasuryProxy;
      
      public function CityTreasurySpecialTabMediator(param1:Object)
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
         if(_loc2_ || Boolean(param1))
         {
            if(!this.component)
            {
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr78);
            }
            this.setLayerData(param1);
            §§goto(addr48);
         }
         this._component = new CityTreasuryTabView();
         if(_loc2_ || Boolean(this))
         {
            addr48:
            if(_loc2_ || _loc3_)
            {
               this.container.contentGroup.addElement(this.component);
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr78);
         }
         addr78:
         this.addListener();
      }
      
      private function setLayerData(param1:int, param2:String = "") : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._data = this.treasuryProxy.getCityTreasuryContentVo(CityTreasuryTabProxy.SPECIALS_TAB_INDEX,param1,0,param2);
            if(_loc4_)
            {
            }
            §§goto(addr39);
         }
         this.component.data = this._data;
         addr39:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§push(CityTreasuryEvent.TREASURY_BUTTON_CLICKED);
               if(!(_loc1_ && _loc1_))
               {
                  §§pop().addEventListener(§§pop(),this.handleButtonClicked);
                  if(_loc1_ && Boolean(this))
                  {
                  }
                  §§goto(addr65);
               }
               §§goto(addr62);
            }
            addr60:
            addr62:
            §§pop().addEventListener(§§pop(),this.handleSendBonusCode);
            addr65:
            return;
            §§push(BonusCodeEvent.BONUS_CODE_SEND);
         }
         §§goto(addr60);
         §§push(this.component);
      }
      
      private function handleSendBonusCode(param1:BonusCodeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(param1)))
            {
               sendNotification(ApplicationNotificationConstants.PAYMENT_SEND_BONUSCODE,{
                  "bonus":param1.bonusCode,
                  "popup":false
               });
            }
         }
      }
      
      private function handleButtonClicked(param1:CityTreasuryEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:String = null;
         var _loc3_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            param1.stopPropagation();
            addr93:
            if(!_loc5_)
            {
               §§push(param1.contentType);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(CityTreasuryContentComponent.TYPE_CASH_FOR_ACTION);
                  if(!_loc5_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc5_ && Boolean(this)))
                        {
                           sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_BYJSCOMMAND,CityTreasuryProxy.PAYMENT_CATEGORY_CASH_FOR_ACTION);
                           if(!_loc4_)
                           {
                              addr84:
                              _loc3_ = false;
                              if(_loc4_ || _loc3_)
                              {
                              }
                           }
                           §§goto(addr143);
                        }
                     }
                     else
                     {
                        §§push(param1.contentType);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     addr128:
                     _loc2_ = §§pop();
                     addr127:
                     if(!_loc5_)
                     {
                        sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,{
                           "category":CityTreasuryProxy.PAYMENT_CATEGORY_EXTERNAL,
                           "itemKey":_loc2_,
                           "deeplink":_loc3_
                        });
                     }
                     §§goto(addr143);
                  }
                  §§goto(addr77);
               }
               addr77:
               if(§§pop() == §§pop())
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr84);
               }
               addr143:
               return;
               §§push(CityTreasuryContentComponent.TYPE_RENTCOLLECTOR);
            }
            §§push(param1.selectedPack);
            if(_loc4_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(param1.selectedPack);
                  }
               }
               §§goto(addr143);
            }
            §§push(§§pop().key);
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr127);
            }
            §§goto(addr128);
         }
         _loc2_ = "";
         if(_loc4_)
         {
            §§goto(addr84);
         }
         §§goto(addr93);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.BONUS_CODE_FAIL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr100);
         }
         §§push(0);
         if(_loc3_ && Boolean(this))
         {
         }
         addr100:
         if(ApplicationNotificationConstants.BONUS_CODE_FAIL !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               if(this.component)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this._data.categories[this.component.currentSelectedCategoryIndex].skinStyle == CityTreasuryContentComponent.TYPE_BONUS_CODE)
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.setLayerData(this.component.currentSelectedCategoryIndex,param1.getBody() as String);
                  if(_loc4_)
                  {
                  }
                  break;
               }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.removeListener();
            if(_loc1_)
            {
            }
            §§goto(addr26);
         }
         super.onRemove();
         addr26:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.component.removeEventListener(CityTreasuryEvent.TREASURY_BUTTON_CLICKED,this.handleButtonClicked);
         }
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._cTP);
            if(!(_loc2_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     this._cTP = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._cTP;
         return §§pop();
      }
   }
}

