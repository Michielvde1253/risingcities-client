package net.bigpoint.cityrama.view.featuredEvent
{
   import flash.events.Event;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedLayerTabProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.cityWheel.FeaturedEventCityWheelMediator;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventLayer;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.mysteryBuilding.FeaturedEventMysteryMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class FeaturedEventLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "FeaturedEventLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         NAME = "FeaturedEventLayerMediator";
      }
      
      private var _tabProxy:FeaturedLayerTabProxy;
      
      public function FeaturedEventLayerMediator(param1:String, param2:FeaturedEventLayer)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr26);
         }
         this.prepareProxies();
         if(_loc4_)
         {
            §§goto(addr26);
         }
         addr26:
         this.setupListeners();
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._tabProxy = facade.retrieveProxy(FeaturedLayerTabProxy.NAME) as FeaturedLayerTabProxy;
         }
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.component.tabs = this._tabProxy.tabs;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc1_ || _loc2_)
            {
               this.removeListener();
               if(_loc1_ || Boolean(this))
               {
                  this._tabProxy.selectedIndex = -1;
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
            }
            facade.removeMediator(FeaturedEventCityWheelMediator.NAME);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         facade.removeMediator(FeaturedEventMysteryMediator.NAME);
         addr73:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            sendNotification(VirtualTaskNotificationInterest.FEATURED_EVENT_LAYER_CLOSED);
            if(_loc2_ || _loc2_)
            {
               §§push(this.component);
               if(_loc2_)
               {
                  §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               addr59:
               §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
            }
            §§goto(addr59);
            §§push(this.component);
         }
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!_loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         }
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1)
            {
               if(_loc3_ || _loc3_)
               {
                  if(param1.newIndex != param1.oldIndex)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        this._tabProxy.selectedIndex = param1.newIndex;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr68);
            }
            this.cleanContainer();
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         facade.sendNotification(ApplicationNotificationConstants.FEATURED_LAYER_TAB_CHANGE,this.component);
         addr68:
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop().contentGroup)
               {
                  if(_loc1_)
                  {
                     §§push(this.component);
                  }
               }
            }
            §§pop().contentGroup.removeAllElements();
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.setTabs();
            if(_loc3_ || _loc2_)
            {
               if(param1)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(this._tabProxy);
                     if(!_loc2_)
                     {
                        §§pop().selectedIndex = param1 as int;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr95:
                        this.component.tabBar.addEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
                     }
                  }
                  §§goto(addr103);
               }
               else
               {
                  §§push(this._tabProxy);
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop().selectedIndex = FeaturedLayerTabProxy.CITYWHEEL_TAB_INDEX;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
            this.handleTabIndexChanged();
            if(_loc2_)
            {
            }
            §§goto(addr95);
         }
         addr84:
         if(§§pop().selectedIndex != FeaturedLayerTabProxy.CITYWHEEL_TAB_INDEX)
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr95);
            }
         }
         addr103:
         this._tabProxy;
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().tabBar.removeEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
               if(_loc2_)
               {
               }
               §§goto(addr52);
            }
            §§goto(addr47);
         }
         addr47:
         §§pop().tabBar.selectedIndex = this._tabProxy.selectedIndex;
         addr52:
         this.component;
      }
      
      public function get component() : FeaturedEventLayer
      {
         return super.viewComponent as FeaturedEventLayer;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            sendNotification(VirtualTaskNotificationInterest.FEATURED_EVENT_LAYER_OPENED);
         }
      }
   }
}

