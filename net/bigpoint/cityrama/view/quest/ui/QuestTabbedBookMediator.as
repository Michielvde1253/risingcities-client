package net.bigpoint.cityrama.view.quest.ui
{
   import flash.events.Event;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.QuestTabProxy;
   import net.bigpoint.cityrama.model.residentialBook.ResidentialTabProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestTabbedPopup;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class QuestTabbedBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "QuestTabbedBookMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "QuestTabbedBookMediator";
      }
      
      private var _questTabProxy:QuestTabProxy;
      
      private var _menuPopupProxy:MainMenuPopedUpProxy;
      
      public function QuestTabbedBookMediator(param1:String, param2:QuestTabbedPopup)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
               this.prepareProxies();
               if(_loc4_)
               {
               }
            }
            §§goto(addr28);
         }
         this.setupListeners();
         addr28:
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this._questTabProxy = facade.retrieveProxy(QuestTabProxy.NAME) as QuestTabProxy;
            if(_loc2_)
            {
               this._menuPopupProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
               if(_loc2_)
               {
                  this._menuPopupProxy.activePoppupConnectedWithMainMenu = NAME;
               }
            }
         }
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.component.questTabData = this._questTabProxy.tabs;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.onRemove();
            if(_loc2_ || _loc1_)
            {
               this.removeListener();
               if(_loc1_)
               {
               }
               addr68:
               this._questTabProxy.currentQuest = null;
               addr66:
               if(!_loc1_)
               {
                  addr72:
                  this._menuPopupProxy.activePoppupConnectedWithMainMenu = null;
                  if(_loc2_ || _loc1_)
                  {
                     facade.removeMediator(QuestDetailViewMediator.NAME);
                  }
               }
            }
            return;
         }
         §§push(this._questTabProxy);
         if(!(_loc1_ && _loc2_))
         {
            §§pop().currentIndex = -1;
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr66);
            }
            §§goto(addr72);
         }
         §§goto(addr68);
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         }
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr58);
         }
         addr58:
         §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         addr63:
         this.component;
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         if(param1.newIndex != param1.oldIndex)
         {
            if(!_loc2_)
            {
               this._questTabProxy.currentIndex = param1.newIndex;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         addr53:
         this.cleanContainer();
         if(_loc3_ || Boolean(this))
         {
            addr62:
            facade.sendNotification(ApplicationNotificationConstants.QUEST_TAB_CHANGED,this.component);
         }
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               if(§§pop().contentGroup)
               {
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr45);
            }
            §§goto(addr43);
         }
         addr43:
         §§pop().contentGroup.removeAllElements();
         addr45:
         this.component;
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.quest)
            {
               if(_loc2_)
               {
                  §§push(this._questTabProxy);
                  if(!_loc3_)
                  {
                     §§pop().currentQuest = param1.quest as QuestDetailViewVo;
                     if(!_loc3_)
                     {
                        this.setTabs();
                        if(!_loc3_)
                        {
                           if(param1.index)
                           {
                              if(!_loc3_)
                              {
                                 §§push(this._questTabProxy);
                                 if(_loc3_)
                                 {
                                    addr73:
                                    §§pop().currentIndex = ResidentialTabProxy.OVERVIEW_TAB_INDEX;
                                    if(_loc2_ || _loc3_)
                                    {
                                    }
                                 }
                              }
                              addr63:
                           }
                           else
                           {
                              §§push(this._questTabProxy);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§goto(addr73);
                              }
                           }
                           addr101:
                           if(§§pop().currentIndex != ResidentialTabProxy.OVERVIEW_TAB_INDEX)
                           {
                              if(_loc3_ && Boolean(param1))
                              {
                              }
                           }
                        }
                     }
                  }
                  §§pop().currentIndex = param1.index as int;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr63);
                  }
               }
               this.component.tabBar.addEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
            }
            §§goto(addr120);
         }
         this.handleTabIndexChanged();
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr101);
            §§push(this._questTabProxy);
         }
         addr120:
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().tabBar.removeEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
               if(!_loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().tabBar.selectedIndex = this._questTabProxy.currentIndex;
         }
      }
      
      public function get component() : QuestTabbedPopup
      {
         return super.viewComponent as QuestTabbedPopup;
      }
   }
}

