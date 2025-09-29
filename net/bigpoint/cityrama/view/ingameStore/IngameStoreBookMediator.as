package net.bigpoint.cityrama.view.ingameStore
{
   import flash.events.Event;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.ingameStore.IngameStoreTabProxy;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.architectBook.*;
   import net.bigpoint.cityrama.view.boosterpackstore.BoosterpackStoreMainMediator;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ImprovementStoreMainMediator;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class IngameStoreBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "IngameStoreBookMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "IngameStoreBookMediator";
      }
      
      private var _storeTabProxy:IngameStoreTabProxy;
      
      private var _menuPopupProxy:MainMenuPopedUpProxy;
      
      private var _playfieldObjectProxy:PlayfieldObjectsProxy;
      
      private var _architectCategory:String = "";
      
      private var _architectItemConfigId:Number = -1;
      
      public function IngameStoreBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
            if(_loc3_)
            {
               this.prepareProxies();
               if(_loc4_ && Boolean(param2))
               {
               }
               §§goto(addr44);
            }
         }
         this.setupListeners();
         addr44:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRegister();
            if(_loc1_)
            {
               sendNotification(VirtualTaskNotificationInterest.INGAME_STORE_OPENED);
            }
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this._storeTabProxy = facade.retrieveProxy(IngameStoreTabProxy.NAME) as IngameStoreTabProxy;
            if(!_loc1_)
            {
               this._menuPopupProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
               if(_loc2_)
               {
                  this._menuPopupProxy.activePoppupConnectedWithMainMenu = NAME;
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
            }
            this._playfieldObjectProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         }
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.component.ingameStoreTabData = this._storeTabProxy.tabs;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.onRemove();
            if(!(_loc2_ && Boolean(this)))
            {
               this.removeListener();
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr56);
            }
            this._storeTabProxy.currentIndex = -1;
            if(!(_loc2_ && Boolean(this)))
            {
               addr56:
               this._menuPopupProxy.activePoppupConnectedWithMainMenu = null;
               if(_loc1_ || _loc2_)
               {
                  sendNotification(VirtualTaskNotificationInterest.INGAME_STORE_CLOSED);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr92);
               }
               facade.removeMediator(ArchitectBookMediator.NAME);
               if(_loc1_)
               {
               }
               §§goto(addr92);
            }
         }
         facade.removeMediator(BoosterpackStoreMainMediator.NAME);
         if(!_loc2_)
         {
            §§goto(addr92);
         }
         addr92:
         facade.removeMediator(ImprovementStoreMainMediator.NAME);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || Boolean(this))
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
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr63);
            }
            §§goto(addr58);
         }
         addr58:
         §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         addr63:
         this.component;
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  if(param1.newIndex != param1.oldIndex)
                  {
                     if(_loc3_)
                     {
                        §§push(this._storeTabProxy);
                        if(_loc3_)
                        {
                           §§pop().currentIndex = param1.newIndex;
                           if(_loc3_ || Boolean(param1))
                           {
                           }
                           addr92:
                           this.cleanContainer();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              facade.sendNotification(ApplicationNotificationConstants.INGAME_STORE_TAB_CHANGED,{
                                 "container":this.component,
                                 "cat":this._architectCategory,
                                 "itemConfigId":this._architectItemConfigId
                              });
                              if(_loc3_ || Boolean(param1))
                              {
                              }
                              this._architectCategory = "";
                              addr133:
                              if(_loc3_ || _loc2_)
                              {
                                 addr150:
                                 if(this._architectItemConfigId != -1)
                                 {
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                              addr161:
                              this._architectItemConfigId = -1;
                           }
                        }
                        addr53:
                        §§pop().lastViewedIndex = this._storeTabProxy.currentIndex;
                        if(_loc3_)
                        {
                           §§push(this.component);
                           if(_loc3_)
                           {
                              §§push(true);
                              if(!_loc2_)
                              {
                                 §§pop().showBackButton = §§pop();
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr161);
                              }
                              addr84:
                              §§pop().showBackButton = §§pop();
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§goto(addr92);
                              }
                           }
                           addr83:
                           §§goto(addr84);
                           §§push(false);
                        }
                     }
                     §§goto(addr83);
                     §§push(this.component);
                  }
               }
               if(this._architectCategory != "")
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr133);
                  }
               }
               §§goto(addr150);
            }
            §§goto(addr53);
            §§push(this._storeTabProxy);
         }
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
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
         return [ApplicationNotificationConstants.INGAME_STORE_CLOSE_REQUEST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr60);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr60:
         if(ApplicationNotificationConstants.INGAME_STORE_CLOSE_REQUEST !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.handleClose(null);
               if(!_loc4_)
               {
                  break;
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.setTabs();
            if(_loc2_)
            {
               §§push(param1.index == IngameStoreTabProxy.ARCHITECT_TAB_INDEX);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(!§§pop())
                     {
                        addr51:
                        if(!_loc3_)
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§push(param1.index == IngameStoreTabProxy.BOOSTERPACK_TAB_INDEX);
                              if(_loc2_)
                              {
                              }
                           }
                           addr101:
                           §§push(this._storeTabProxy);
                           if(_loc2_)
                           {
                              §§push(§§pop().currentIndex);
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(IngameStoreTabProxy.ARCHITECT_TAB_INDEX);
                                 if(_loc2_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc2_ || _loc2_)
                                       {
                                       }
                                       addr148:
                                       this._architectItemConfigId = param1.itemConfigId as Number;
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr180);
                                    }
                                    addr156:
                                    this.handleTabIndexChanged();
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr172:
                                       §§push(this._storeTabProxy);
                                    }
                                    §§goto(addr180);
                                 }
                                 §§goto(addr177);
                              }
                              addr175:
                              addr177:
                              if(§§pop() != §§pop())
                              {
                                 if(_loc2_)
                                 {
                                    §§goto(addr180);
                                 }
                              }
                              addr180:
                              this.component.tabBar.addEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
                              return;
                              §§push(IngameStoreTabProxy.ARCHITECT_TAB_INDEX);
                           }
                           §§goto(addr175);
                           §§push(§§pop().currentIndex);
                           addr78:
                        }
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(param1.index == IngameStoreTabProxy.IMPROVEMENT_TAB_INDEX);
                        }
                        §§goto(addr156);
                     }
                     §§push(§§pop());
                  }
                  if(!§§pop())
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr51);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(this._storeTabProxy);
                     if(_loc2_)
                     {
                        §§pop().currentIndex = param1.index as int;
                        if(_loc2_)
                        {
                           §§goto(addr78);
                        }
                     }
                  }
               }
               else
               {
                  §§push(this._storeTabProxy);
                  if(_loc2_)
                  {
                     §§pop().currentIndex = this._storeTabProxy.lastViewedIndex;
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr101);
                     }
                     §§goto(addr180);
                  }
               }
               §§goto(addr101);
            }
            addr143:
            if(param1.itemConfigId)
            {
               if(_loc2_)
               {
               }
               §§goto(addr148);
            }
            §§goto(addr156);
         }
         if(param1.cat)
         {
            if(!(_loc3_ && _loc2_))
            {
               this._architectCategory = param1.cat as String;
               if(_loc3_)
               {
               }
               §§goto(addr172);
            }
            §§goto(addr156);
         }
         §§goto(addr143);
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().tabBar.removeEventListener(FlexEvent.CREATION_COMPLETE,this.setTabBarSelectedIndex);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.component);
               }
            }
            §§pop().tabBar.selectedIndex = this._storeTabProxy.currentIndex;
         }
      }
      
      public function get component() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
   }
}

