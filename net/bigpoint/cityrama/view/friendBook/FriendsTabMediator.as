package net.bigpoint.cityrama.view.friendBook
{
   import flash.events.Event;
   import mx.collections.ArrayCollection;
   import mx.events.ItemClickEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.friends.FriendBookConstants;
   import net.bigpoint.cityrama.model.friends.FriendsProxy;
   import net.bigpoint.cityrama.model.friends.SideMenuFriendBookProxy;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBook;
   import net.bigpoint.cityrama.view.friendBook.ui.components.GroupList;
   import net.bigpoint.cityrama.view.friendBook.ui.components.SideMenuFriendBook;
   import net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent.FriendTemplateDataGrid;
   import net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent.FriendTemplateDataGridPending;
   import net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent.FriendTemplateDetailview;
   import net.bigpoint.cityrama.view.friendBook.ui.event.Friend_Action_Event;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class FriendsTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FriendsTabMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && FriendsTabMediator))
      {
         NAME = "FriendsTabMediator";
      }
      
      private var _sideMenuProxy:SideMenuFriendBookProxy;
      
      private var _sideMenu:SideMenuFriendBook;
      
      private var _friendsProxy:FriendsProxy;
      
      private var _component:GroupList;
      
      private var _localStorageProxy:LocalStorageProxy;
      
      private var _friendDetailView:FriendTemplateDetailview;
      
      private var _friendsListPending:FriendTemplateDataGridPending;
      
      private var _friendsList:FriendTemplateDataGrid;
      
      private var _soundProxy:SoundProxy;
      
      public function FriendsTabMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.onRegister();
            if(_loc1_)
            {
            }
            §§goto(addr26);
         }
         this.prepareProxies();
         addr26:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.container);
            if(_loc2_ || _loc1_)
            {
               §§push(PaperPopupWindow.BACK);
               if(!(_loc1_ && _loc2_))
               {
                  §§pop().addEventListener(§§pop(),this.handleBack);
                  if(_loc2_)
                  {
                     §§push(this.container);
                     if(_loc2_ || _loc2_)
                     {
                        addr129:
                        §§push(Friend_Action_Event.ACCEPT_FRIEND_EVENT);
                        if(!_loc1_)
                        {
                           §§pop().addEventListener(§§pop(),this.doSendAcceptToServer);
                           if(_loc1_)
                           {
                           }
                           addr125:
                           §§push(this.container);
                           §§push(FriendBookConstants.EVENT_FRIEND_BUTTON_SLAYER_EMAIL);
                        }
                        §§pop().addEventListener(§§pop(),this.openInviteSlayerInvite);
                        §§goto(addr132);
                     }
                     addr91:
                     §§push(Friend_Action_Event.CANCEL_FRIEND_EVENT);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     addr120:
                     §§pop().addEventListener(§§pop(),this.openInviteMiniLayer);
                     if(_loc2_)
                     {
                        §§goto(addr125);
                     }
                     §§goto(addr132);
                  }
               }
               §§pop().addEventListener(§§pop(),this.doSendCancelToServer);
               if(!_loc1_)
               {
                  addr112:
                  §§push(this.container);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr125);
               }
               addr132:
               return;
            }
            addr116:
            §§push(FriendBookConstants.EVENT_FRIEND_BUTTON_INGAME_INVITE);
            if(!_loc1_)
            {
               §§goto(addr120);
            }
            §§goto(addr129);
         }
         §§push(this.container);
         if(_loc2_ || _loc1_)
         {
            §§push(Friend_Action_Event.REJECT_FRIEND_EVENT);
            if(_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.doSendRejectToServer);
               if(_loc2_)
               {
                  §§push(this.container);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§goto(addr91);
                  }
                  §§goto(addr125);
               }
               §§goto(addr112);
            }
            §§goto(addr129);
         }
         §§goto(addr116);
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._sideMenuProxy = facade.retrieveProxy(SideMenuFriendBookProxy.NAME) as SideMenuFriendBookProxy;
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr55);
         }
         this._friendsProxy = facade.retrieveProxy(FriendsProxy.NAME) as FriendsProxy;
         if(!_loc1_)
         {
            addr55:
            this._localStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
            if(!(_loc1_ && Boolean(this)))
            {
               addr70:
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            }
            return;
         }
         §§goto(addr70);
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.setupSideMenu();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr26);
         }
         this.removeListeners();
         addr26:
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.container);
            if(_loc1_ || _loc2_)
            {
               §§push(PaperPopupWindow.BACK);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleBack);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(this.container);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(Friend_Action_Event.ACCEPT_FRIEND_EVENT);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§pop().removeEventListener(§§pop(),this.doSendAcceptToServer);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr158);
                        }
                        addr86:
                        §§pop().removeEventListener(§§pop(),this.doSendRejectToServer);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(this.container);
                           if(!_loc2_)
                           {
                              §§push(Friend_Action_Event.CANCEL_FRIEND_EVENT);
                              if(_loc1_ || _loc2_)
                              {
                              }
                              addr158:
                              this.container.removeEventListener(FriendBookConstants.EVENT_FRIEND_BUTTON_SLAYER_EMAIL,this.openInviteSlayerInvite);
                              §§goto(addr156);
                           }
                           addr156:
                           §§goto(addr154);
                        }
                     }
                  }
                  §§push(this.container);
                  if(_loc1_)
                  {
                     §§push(Friend_Action_Event.REJECT_FRIEND_EVENT);
                     if(_loc1_)
                     {
                        §§goto(addr86);
                     }
                  }
               }
               §§pop().removeEventListener(§§pop(),this.doSendCancelToServer);
               if(_loc1_ || _loc1_)
               {
               }
               addr154:
               if(_loc1_ || _loc1_)
               {
                  this.removeComponentListeners();
               }
               return;
            }
            addr128:
            §§push(FriendBookConstants.EVENT_FRIEND_BUTTON_INGAME_INVITE);
            if(_loc1_ || _loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.openInviteMiniLayer);
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr158);
         }
         §§push(this.container);
         if(_loc1_ || _loc1_)
         {
            §§goto(addr128);
         }
         §§goto(addr158);
      }
      
      override public function getMediatorName() : String
      {
         return FriendsTabMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FRIENDBOOK_SIDE_ENTRIES_AVAILABLE,ApplicationNotificationConstants.FRIENDS_UPDATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(ApplicationNotificationConstants.FRIENDBOOK_SIDE_ENTRIES_AVAILABLE);
            if(_loc4_)
            {
               §§push(_loc2_);
               if(!_loc3_)
               {
                  §§goto(addr119);
               }
               §§goto(addr118);
            }
            addr118:
            if(§§pop() === §§pop())
            {
               addr119:
               if(§§pop() === §§pop())
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  §§goto(addr127);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.FRIENDS_UPDATE);
               }
               §§push(1);
               if(_loc3_)
               {
               }
               §§goto(addr127);
            }
            else
            {
               §§push(2);
            }
            addr127:
            switch(§§pop())
            {
               case 0:
                  break;
               case 1:
                  §§push(this._friendsList);
                  if(_loc4_ || Boolean(param1))
                  {
                     addr48:
                     if(§§pop())
                     {
                        addr70:
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           §§push(this._friendsList);
                        }
                        break;
                     }
                     §§push(this._friendsListPending);
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(this._friendsListPending);
                           }
                        }
                        §§goto(addr70);
                     }
                     §§pop().data = this._friendsProxy.friendsPending;
                     if(_loc4_)
                     {
                        §§goto(addr70);
                     }
                     break;
                  }
                  §§pop().data = this._friendsProxy.friendsActive;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§goto(addr48);
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc3_ && _loc3_)
         {
         }
         §§goto(addr127);
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.setInitialValues();
            if(_loc1_)
            {
            }
            §§goto(addr26);
         }
         this.setupListeners();
         addr26:
      }
      
      public function get container() : FriendBook
      {
         return super.viewComponent as FriendBook;
      }
      
      public function get component() : GroupList
      {
         return this._component;
      }
      
      private function setupSideMenu() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         if(!(_loc4_ && _loc3_))
         {
            if(this._friendsProxy.newFriends)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.push(FriendBookConstants.PENDING_FRIENDS_OVERVIEW);
                  if(_loc3_ || Boolean(this))
                  {
                     _loc2_ = 1;
                     if(_loc4_)
                     {
                     }
                     addr137:
                     addr175:
                     addr176:
                     §§push(this._sideMenu);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleSideMenuIndexChange);
                        if(_loc3_ || _loc3_)
                        {
                           addr165:
                           this.container.sideMenu.addElement(this._sideMenu);
                           if(_loc4_)
                           {
                           }
                        }
                        addr173:
                        §§push(this._sideMenu);
                     }
                     §§pop().selectedIndex = _loc2_;
                     if(_loc4_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr187);
                  }
                  addr62:
                  §§push(this._sideMenu);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(!§§pop())
                     {
                        if(!_loc4_)
                        {
                           addr74:
                           this._sideMenu = new SideMenuFriendBook();
                           if(!_loc4_)
                           {
                              §§push(this._sideMenu);
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 §§push(100);
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop().percentWidth = §§pop();
                                    if(_loc3_)
                                    {
                                    }
                                    addr187:
                                    return;
                                 }
                                 addr114:
                                 §§pop().percentHeight = §§pop();
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(this._sideMenu);
                                    if(!_loc4_)
                                    {
                                       addr126:
                                       §§pop().dataProvider = this._sideMenuProxy.entries;
                                       if(_loc3_ || Boolean(_loc1_))
                                       {
                                       }
                                       §§goto(addr137);
                                    }
                                 }
                              }
                           }
                        }
                        §§goto(addr173);
                     }
                     §§goto(addr165);
                  }
                  §§goto(addr175);
               }
               §§push(this._sideMenu);
               if(_loc3_)
               {
                  §§push(100);
                  if(_loc3_)
                  {
                     §§goto(addr114);
                  }
                  §§goto(addr176);
               }
               §§goto(addr126);
            }
            this._sideMenuProxy.addNewIconAt(_loc1_);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr62);
            }
            §§goto(addr74);
         }
         this.handleSideMenuIndexChange(null);
         §§goto(addr137);
      }
      
      private function handleSideMenuIndexChange(param1:IndexChangeEvent = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:int = int(this._sideMenu.selectedIndex);
         if(_loc4_ || Boolean(_loc2_))
         {
            this.container.showBackButton = false;
            if(_loc5_ && Boolean(this))
            {
            }
            §§push(_loc2_);
            if(_loc4_)
            {
               var _loc3_:* = §§pop();
               if(_loc4_)
               {
                  §§push(1);
                  if(_loc4_ || _loc3_)
                  {
                     §§push(_loc3_);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§push(0);
                              if(_loc5_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(0);
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§push(_loc3_);
                           }
                        }
                        addr142:
                     }
                     if(§§pop() !== §§pop())
                     {
                        §§push(2);
                     }
                     §§goto(addr142);
                  }
                  addr137:
                  §§goto(addr142);
               }
               §§push(1);
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr137);
               }
               §§goto(addr142);
            }
            switch(§§pop())
            {
               case 0:
                  this.setupPendingFriendsList();
                  if(_loc4_ || Boolean(this))
                  {
                     this.setupComponentListeners();
                     if(!(_loc4_ || _loc3_))
                     {
                        addr75:
                        break;
                     }
                  }
                  break;
               case 1:
                  this.setupFriendsList();
                  if(_loc4_)
                  {
                     this.setupComponentListeners();
                     if(_loc4_)
                     {
                        §§goto(addr75);
                     }
                     break;
                  }
            }
            return;
            addr38:
         }
         this.removeComponentListeners();
         §§goto(addr38);
      }
      
      private function removeComponentListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                     §§push(this.component);
                  }
               }
            }
            §§pop().removeEventListener(ItemClickEvent.ITEM_CLICK,this.handleFriendClick);
         }
      }
      
      private function setupComponentListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.component.addEventListener(ItemClickEvent.ITEM_CLICK,this.handleFriendClick);
         }
      }
      
      private function setupFriendsList() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(true)
         {
            §§push(this.container);
            if(!_loc1_)
            {
               if(§§pop().content.numElements)
               {
                  §§push(this.container);
                  if(!_loc1_)
                  {
                     §§pop().content.removeElementAt(0);
                     if(_loc2_ || _loc1_)
                     {
                        continue;
                     }
                  }
                  break;
               }
               if(_loc2_)
               {
                  if(!this._friendsList)
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  this._component = this._friendsList;
                  addr62:
                  if(_loc2_)
                  {
                     this._component.data = this._friendsProxy.friendsActive;
                     if(_loc1_ && _loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
                  §§push(this.container);
                  break;
               }
               this._friendsList = new FriendTemplateDataGrid();
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr62);
               }
               §§goto(addr94);
            }
            break;
         }
         §§pop().content.addElement(this._component);
         addr94:
      }
      
      private function setupPendingFriendsList() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(true)
         {
            §§push(this.container);
            if(_loc2_)
            {
               if(!§§pop().content.numElements)
               {
                  if(!_loc1_)
                  {
                     if(!this._friendsListPending)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr80);
                     }
                     addr62:
                     this._component = this._friendsListPending;
                     if(_loc2_ || _loc1_)
                     {
                        §§goto(addr80);
                     }
                  }
                  addr93:
                  §§push(this.container);
                  break;
               }
               §§push(this.container);
               if(!(_loc1_ && _loc1_))
               {
                  §§pop().content.removeElementAt(0);
                  if(!_loc1_)
                  {
                     continue;
                  }
               }
               break;
               this._friendsListPending = new FriendTemplateDataGridPending();
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr62);
               }
               §§goto(addr93);
            }
            break;
         }
         §§pop().content.addElement(this._component);
         addr80:
         this._component.data = this._friendsProxy.friendsPending;
         if(_loc2_ || _loc1_)
         {
         }
      }
      
      private function handleFriendClick(param1:ItemClickEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.updateFriendDetails(param1.item as FriendVo);
         }
      }
      
      public function updateFriendDetails(param1:FriendVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(param1)
            {
               if(!_loc2_)
               {
                  §§push(this._localStorageProxy);
                  if(_loc3_)
                  {
                     §§push(§§pop().userdata);
                     if(_loc3_)
                     {
                        if(§§pop().viewedFriendListUserIDs.indexOf(param1.fId) == -1)
                        {
                           if(_loc3_)
                           {
                           }
                           addr84:
                           this._friendsList.data = this._friendsProxy.friendsActive;
                           addr82:
                           if(!_loc2_)
                           {
                              addr90:
                              §§push(this._friendsListPending);
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    addr180:
                                    addr182:
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(this._friendsListPending);
                                    }
                                    if(!this._friendDetailView.parent)
                                    {
                                       addr184:
                                       loop0:
                                       while(true)
                                       {
                                          §§push(this.container);
                                          if(_loc3_)
                                          {
                                             do
                                             {
                                                if(§§pop().content.numElements)
                                                {
                                                   §§push(this.container);
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§pop().content.removeElementAt(0);
                                                      if(!_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      continue loop0;
                                                   }
                                                   continue;
                                                }
                                             }
                                             while(!(_loc3_ || _loc2_));
                                             
                                             §§push(this.container);
                                             if(!_loc2_)
                                             {
                                                break;
                                             }
                                             addr233:
                                             §§pop().showBackButton = true;
                                          }
                                          break;
                                       }
                                       §§pop().content.addElement(this._friendDetailView);
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    §§goto(addr233);
                                    §§push(this.container);
                                 }
                              }
                              §§pop().data = this._friendsProxy.friendsPending;
                              if(_loc2_ && _loc2_)
                              {
                              }
                              §§goto(addr184);
                           }
                        }
                        addr122:
                        §§push(this._friendDetailView);
                        if(_loc3_)
                        {
                           if(!§§pop())
                           {
                              if(_loc3_ || Boolean(this))
                              {
                                 addr134:
                                 this._friendDetailView = new FriendTemplateDetailview();
                                 if(_loc3_ || Boolean(param1))
                                 {
                                 }
                                 addr157:
                                 §§push(this._friendDetailView);
                                 if(!_loc2_)
                                 {
                                    addr162:
                                    §§pop().addEventListener("right",this.handleDetailRight);
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr180);
                                 }
                              }
                              §§push(this._friendDetailView);
                              if(_loc3_)
                              {
                                 §§push("left");
                                 if(!_loc2_)
                                 {
                                    §§pop().addEventListener(§§pop(),this.handleDetailLeft);
                                    if(_loc3_)
                                    {
                                       §§goto(addr157);
                                    }
                                 }
                                 §§goto(addr162);
                              }
                              addr176:
                              §§pop().setData(param1);
                              if(_loc3_)
                              {
                                 §§goto(addr180);
                              }
                              §§goto(addr184);
                           }
                           addr172:
                           §§push(this._friendDetailView);
                           if(_loc3_)
                           {
                              §§goto(addr176);
                           }
                        }
                        §§goto(addr182);
                     }
                     addr45:
                     §§pop().viewedFriendListUserIDs.push(param1.fId);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr172);
                  }
                  addr53:
                  §§pop().flush();
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     this._friendsProxy.getFriendById(param1.fId).isItemNew = false;
                     if(_loc3_)
                     {
                        §§push(this._friendsList);
                        if(!_loc2_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc2_ && Boolean(param1)))
                              {
                                 §§goto(addr82);
                              }
                              §§goto(addr134);
                           }
                           §§goto(addr90);
                        }
                        §§goto(addr84);
                     }
                     §§goto(addr122);
                  }
                  §§goto(addr172);
               }
               §§goto(addr53);
               §§push(this._localStorageProxy);
            }
            return;
         }
         §§push(this._localStorageProxy);
         if(_loc3_)
         {
            §§goto(addr45);
            §§push(§§pop().userdata);
         }
         §§goto(addr53);
      }
      
      private function handleDetailLeft(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || _loc3_)
         {
            §§goto(addr45);
         }
         §§push(this._friendsProxy);
         if(_loc5_)
         {
            §§push(§§pop().friendsPending);
         }
         else
         {
            addr45:
            §§goto(addr47);
         }
         addr47:
         if(this._friendDetailView.data.status != FriendVo.PENDING)
         {
            §§push(this._friendsProxy);
         }
         var _loc2_:ArrayCollection = §§pop().friendsActive;
         var _loc3_:int = int(_loc2_.getItemIndex(this._friendDetailView.data));
         if(_loc5_ || Boolean(_loc2_))
         {
            if(_loc3_ > 0)
            {
               if(_loc5_)
               {
                  this.updateFriendDetails(_loc2_.getItemAt(_loc3_ - 1) as FriendVo);
               }
            }
         }
      }
      
      private function handleDetailRight(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§goto(addr39);
         }
         §§push(this._friendsProxy);
         if(!_loc5_)
         {
            §§push(§§pop().friendsPending);
         }
         else
         {
            addr39:
            §§goto(addr41);
         }
         addr41:
         if(this._friendDetailView.data.status != FriendVo.PENDING)
         {
            §§push(this._friendsProxy);
         }
         var _loc2_:ArrayCollection = §§pop().friendsActive;
         var _loc3_:int = int(_loc2_.getItemIndex(this._friendDetailView.data));
         if(!_loc5_)
         {
            if(_loc3_ < _loc2_.length - 1)
            {
               if(!_loc5_)
               {
                  this.updateFriendDetails(_loc2_.getItemAt(_loc3_ + 1) as FriendVo);
               }
            }
         }
      }
      
      private function handleBack(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         loop0:
         while(true)
         {
            §§push(this.container);
            while(true)
            {
               if(!§§pop().content.numElements)
               {
                  if(!_loc3_)
                  {
                     this.handleSideMenuIndexChange(null);
                  }
                  break;
               }
               §§push(this.container);
               if(!_loc3_)
               {
                  §§pop().content.removeElementAt(0);
                  if(!_loc2_)
                  {
                     break;
                  }
                  continue loop0;
               }
            }
            return;
         }
      }
      
      private function doSendAcceptToServer(param1:Friend_Action_Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            param1.stopImmediatePropagation();
            if(!_loc3_)
            {
               this._soundProxy.playButtonClick();
               if(_loc3_)
               {
               }
               §§goto(addr43);
            }
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_ACCEPT_FRIEND,param1.friendVo.fId);
         addr43:
      }
      
      private function doSendRejectToServer(param1:Friend_Action_Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopImmediatePropagation();
            if(_loc3_)
            {
               this._soundProxy.playButtonClick();
               if(_loc2_)
               {
               }
               §§goto(addr39);
            }
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_DECLINE_FRIEND,param1.friendVo.fId);
         addr39:
      }
      
      private function doSendCancelToServer(param1:Friend_Action_Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            param1.stopImmediatePropagation();
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr54);
         }
         this._soundProxy.playButtonClick();
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr54);
         }
         addr54:
         facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_CANCEL_FRIEND,param1.friendVo.fId);
      }
      
      private function openInviteMiniLayer(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.stopImmediatePropagation();
            if(_loc3_)
            {
               this._soundProxy.playButtonClick();
               if(_loc3_)
               {
                  facade.sendNotification(MiniLayerConstants.OPEN_MINI_FRIENDINVITE);
               }
            }
         }
      }
      
      private function openInviteSlayerInvite(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.stopImmediatePropagation();
            if(!(_loc2_ && Boolean(this)))
            {
               this._soundProxy.playButtonClick();
               if(!_loc2_)
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_SLAYER_EMAIL_DIALOG);
               }
            }
         }
      }
   }
}

