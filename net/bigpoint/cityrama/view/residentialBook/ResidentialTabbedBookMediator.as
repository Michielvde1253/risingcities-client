package net.bigpoint.cityrama.view.residentialBook
{
   import flash.events.Event;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.residentialBook.ResidentialTabProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialPopup;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class ResidentialTabbedBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ResidentialTabbedBookMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "ResidentialTabbedBookMediator";
      }
      
      private var _resTP:ResidentialTabProxy;
      
      private var _menuPopupProxy:MainMenuPopedUpProxy;
      
      public function ResidentialTabbedBookMediator(param1:String, param2:ResidentialPopup)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(!_loc4_)
            {
               this.prepareProxies();
               if(!(_loc4_ && Boolean(this)))
               {
                  this.setupListeners();
               }
            }
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._menuPopupProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
            if(_loc1_)
            {
            }
            §§goto(addr42);
         }
         this._menuPopupProxy.activePoppupConnectedWithMainMenu = NAME;
         addr42:
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.component.residentialTabData = this.tabProxy.tabs;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(!_loc1_)
            {
               this.removeListener();
               if(!_loc1_)
               {
                  §§push(this.tabProxy);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§pop().currentIndex = -1;
                     §§goto(addr50);
                  }
                  §§pop().currentResidential = null;
                  if(_loc2_)
                  {
                     §§goto(addr50);
                  }
               }
               addr74:
               facade.removeMediator(ResidentialImprovementContentMediator.NAME);
               if(_loc1_)
               {
               }
               §§goto(addr50);
            }
            §§goto(addr80);
         }
         facade.removeMediator(ResidentialOverviewContentMediator.NAME);
         if(_loc2_)
         {
            §§goto(addr74);
         }
         addr80:
         facade.sendNotification(VirtualTaskNotificationInterest.RESIDENTIALLAYED_CLOSED);
         addr50:
         if(!_loc1_)
         {
            §§push(this.tabProxy);
         }
         this._menuPopupProxy.activePoppupConnectedWithMainMenu = null;
         if(_loc1_ && _loc1_)
         {
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr50);
            }
            §§goto(addr45);
         }
         addr45:
         §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         addr50:
         this.component;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!_loc2_)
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
         if(_loc3_)
         {
            if(param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  if(param1.newIndex != param1.oldIndex)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr53);
         }
         this.tabProxy.currentIndex = param1.newIndex;
         if(_loc3_)
         {
            addr53:
            this.cleanContainer();
            if(_loc3_)
            {
               addr57:
               facade.sendNotification(ApplicationNotificationConstants.RESIDENTIAL_TAB_CHANGED,this.component);
            }
            return;
         }
         §§goto(addr57);
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               if(§§pop().contentGroup)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr28);
            }
            §§goto(addr26);
         }
         addr26:
         §§pop().contentGroup.removeAllElements();
         addr28:
         this.component;
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.USERLEVEL_CHANGED,ApplicationNotificationConstants.RESIDENTIAL_CLOSE_AND_HARVEST,ApplicationNotificationConstants.RESIDENTIAL_CLOSE_REQUEST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(ApplicationNotificationConstants.USERLEVEL_CHANGED);
            if(_loc3_ || Boolean(param1))
            {
               §§push(_loc2_);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(this))
                        {
                           addr132:
                        }
                     }
                     §§goto(addr137);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.RESIDENTIAL_CLOSE_REQUEST);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr137);
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.RESIDENTIAL_CLOSE_AND_HARVEST);
                           }
                        }
                     }
                  }
                  §§goto(addr129);
               }
               §§goto(addr128);
            }
            addr128:
            if(§§pop() === §§pop())
            {
               addr129:
               §§push(2);
               if(!_loc4_)
               {
                  §§goto(addr132);
               }
               §§goto(addr137);
            }
            else
            {
               §§push(3);
            }
            addr137:
            switch(§§pop())
            {
               case 0:
                  this.setTabs();
                  if(_loc3_)
                  {
                     break;
                  }
                  addr49:
                  break;
               case 1:
                  this.handleClose(null);
                  if(!(_loc4_ && _loc3_))
                  {
                     break;
                  }
                  §§goto(addr49);
                  break;
               case 2:
                  sendNotification(ApplicationNotificationConstants.HARVEST_BUILDING,this.tabProxy.currentResidential.buildingDTO.id);
                  if(_loc3_)
                  {
                     this.handleClose(null);
                     if(!_loc4_)
                     {
                        §§goto(addr49);
                     }
                     break;
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc4_)
         {
            §§goto(addr132);
         }
         §§goto(addr137);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(Boolean(param1.residential));
            if(_loc2_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop();
                     §§goto(addr146);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§push(this.tabProxy);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop().currentResidential = param1.residential as ResidentialFieldObjectVo;
                     if(!(_loc3_ && _loc3_))
                     {
                        this.setTabs();
                        if(_loc2_ || _loc3_)
                        {
                           if(param1.index)
                           {
                              if(_loc3_ && Boolean(param1))
                              {
                              }
                              addr133:
                              §§push(this.tabProxy);
                           }
                           else
                           {
                              §§push(this.tabProxy);
                              if(!_loc3_)
                              {
                                 §§pop().currentIndex = ResidentialTabProxy.OVERVIEW_TAB_INDEX;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                        }
                        §§push(this.tabProxy);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§pop().currentIndex = param1.index as int;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  if(§§pop().currentIndex != ResidentialTabProxy.OVERVIEW_TAB_INDEX)
                  {
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr146);
                     }
                  }
               }
            }
            §§goto(addr146);
         }
         this.handleTabIndexChanged();
         if(_loc2_)
         {
            §§goto(addr133);
         }
         addr146:
         if(!_loc3_)
         {
            §§push(param1.residential is ResidentialFieldObjectVo);
         }
         this.component.tabBar.addEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               §§pop().tabBar.removeEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
               if(!_loc3_)
               {
                  §§push(this.component);
               }
            }
            §§pop().tabBar.selectedIndex = this.tabProxy.currentIndex;
         }
      }
      
      public function get component() : ResidentialPopup
      {
         return super.viewComponent as ResidentialPopup;
      }
      
      private function get tabProxy() : ResidentialTabProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._resTP);
            if(_loc1_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr47:
               §§push(this._resTP);
            }
            return §§pop();
         }
         this._resTP = facade.retrieveProxy(ResidentialTabProxy.NAME) as ResidentialTabProxy;
         §§goto(addr47);
      }
   }
}

