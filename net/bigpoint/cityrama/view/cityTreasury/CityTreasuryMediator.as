package net.bigpoint.cityrama.view.cityTreasury
{
   import flash.events.Event;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.cityTreasury.event.CityTreasuryEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryTabContent;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class CityTreasuryMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CityTreasuryMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || CityTreasuryMediator)
      {
         NAME = "CityTreasuryMediator";
      }
      
      private var _tP:CityTreasuryTabProxy;
      
      private var _categoryIndex:int = 0;
      
      private var _packIndex:int = 0;
      
      public function CityTreasuryMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            super(NAME,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.onRegister();
            if(!(_loc2_ && Boolean(this)))
            {
               this.setupListener();
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr49);
         }
         sendNotification(VirtualTaskNotificationInterest.CITY_TREASURY_OPENED);
         addr49:
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.component.treasuryTabData = this.tabProxy.tabs;
         }
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            addr64:
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ && Boolean(this))
               {
               }
               addr62:
               §§push(this.component);
            }
            §§pop().addEventListener(CityTreasuryEvent.USER_CANT_AFFORD,this.handleUserCantAfford);
            §§goto(addr69);
         }
         §§push(this.component);
         if(_loc2_)
         {
            §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr62);
            }
            addr69:
            return;
         }
         §§goto(addr64);
      }
      
      private function handleUserCantAfford(param1:CityTreasuryEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr123);
            }
            addr71:
            §§push(this.component);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(true);
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§pop().showBackButton = §§pop();
                  if(_loc3_ || Boolean(this))
                  {
                     addr96:
                     §§push(this.component);
                  }
                  §§goto(addr123);
               }
               §§goto(addr99);
            }
            addr99:
            §§pop().showBackButton = §§pop();
            if(!(_loc2_ && Boolean(param1)))
            {
               addr114:
               this.cleanContainer();
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr123);
               }
            }
            addr123:
            facade.sendNotification(ApplicationNotificationConstants.CITY_TREASURY_TAB_CHANGED,{
               "container":this.component,
               "category":this._categoryIndex,
               "pack":this._packIndex
            });
            return;
            §§push(false);
         }
         if(param1.newIndex != param1.oldIndex)
         {
            if(_loc3_ || Boolean(param1))
            {
               this.tabProxy.currentTabIndex = param1.newIndex;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr96);
            }
            this._categoryIndex = 0;
            if(!_loc2_)
            {
               this._packIndex = 0;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr123);
            }
            §§goto(addr114);
         }
         §§goto(addr71);
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               if(§§pop().contentGroup)
               {
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.component);
                  }
               }
            }
            §§pop().contentGroup.removeAllElements();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(_loc2_)
            {
               this.removeListener();
               if(!(_loc1_ && _loc2_))
               {
                  this.tabProxy.currentTabIndex = -1;
                  if(_loc2_ || _loc2_)
                  {
                     this.removeAllChildMediator();
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr62);
               }
            }
         }
         sendNotification(VirtualTaskNotificationInterest.CITY_TREASURY_CLOSED);
         addr62:
      }
      
      private function removeAllChildMediator() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            facade.removeMediator(CityTreasuryCurrencyTabMediator.NAME);
            if(_loc1_ || Boolean(this))
            {
               facade.removeMediator(CityTreasuryGoodsTabMediator.NAME);
               if(_loc1_)
               {
                  facade.removeMediator(CityTreasurySpecialTabMediator.NAME);
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               facade.removeMediator(CityTreasuryPackTabMediator.NAME);
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr50);
         }
         §§push(this.component);
         if(_loc2_)
         {
            addr50:
            §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
            if(!_loc1_)
            {
               addr59:
               this.component.removeEventListener(CityTreasuryEvent.USER_CANT_AFFORD,this.handleUserCantAfford);
            }
            addr64:
            return;
         }
         §§goto(addr59);
      }
      
      private function get component() : CityTreasuryLayer
      {
         return super.viewComponent as CityTreasuryLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.setTabs();
            if(_loc3_)
            {
               this.tabProxy.currentTabIndex = param1.index as int;
               if(!_loc2_)
               {
                  this._categoryIndex = param1.cat as int;
                  if(_loc3_)
                  {
                     this._packIndex = param1.pack as int;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr61:
                     §§push(this.component);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop().tabBar.addEventListener(FlexEvent.UPDATE_COMPLETE,this.setTabBarSelectedIndex);
                        if(_loc2_)
                        {
                        }
                     }
                     addr87:
                     §§pop().tabBar.selectedIndex = this.tabProxy.currentTabIndex;
                  }
                  §§goto(addr92);
               }
            }
            §§goto(addr87);
            §§push(this.component);
         }
         this.handleTabIndexChanged();
         if(_loc3_)
         {
            §§goto(addr61);
         }
         addr92:
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this.component);
            if(_loc3_)
            {
               §§pop().tabBar.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.setTabBarSelectedIndex);
               if(_loc3_ || Boolean(param1))
               {
                  §§push(this.component);
               }
            }
            §§pop().tabBar.selectedIndex = this.tabProxy.currentTabIndex;
         }
      }
      
      private function get tabProxy() : CityTreasuryTabProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._tP);
            if(_loc1_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._tP = facade.retrieveProxy(CityTreasuryTabProxy.NAME) as CityTreasuryTabProxy;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._tP;
         return §§pop();
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:CityTreasuryTabContent = null;
         if(_loc4_)
         {
            if(param1.index == this.tabProxy.currentTabIndex)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               §§goto(addr104);
            }
            addr101:
            this.setData(param1);
            §§goto(addr104);
         }
         §§push(this.component);
         if(_loc4_)
         {
            if(§§pop().contentGroup.numElements > 0)
            {
               if(_loc4_ || Boolean(this))
               {
                  §§push(this.component);
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr85:
                  _loc2_ = §§pop().contentGroup.getElementAt(0) as CityTreasuryTabContent;
                  if(_loc4_ || Boolean(this))
                  {
                     _loc2_.resetIndexes();
                  }
               }
               §§goto(addr104);
            }
            §§goto(addr101);
         }
         if(§§pop().contentGroup.getElementAt(0) is CityTreasuryTabContent)
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr85);
               §§push(this.component);
            }
            addr104:
            return;
         }
         §§goto(addr101);
      }
   }
}

