package net.bigpoint.cityrama.view.friendBook
{
   import mx.events.CloseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.externalInterface.ExternalInterfaceProxy;
   import net.bigpoint.cityrama.model.friends.FriendTabProxy;
   import net.bigpoint.cityrama.model.friends.FriendsProxy;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.TabBar;
   import spark.events.IndexChangeEvent;
   
   public class FriendPopupMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "FriendPopupMediator";
      
      public static const FRIENDS:String = "FRIENDS";
      
      public static const INVITE:String = "INVITE";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "FriendPopupMediator";
         if(!(_loc1_ && _loc1_))
         {
            FRIENDS = "FRIENDS";
            if(_loc2_)
            {
            }
         }
         INVITE = "INVITE";
         if(_loc2_ || _loc1_)
         {
         }
         §§goto(addr51);
      }
      
      public static const MESSAGES:String = "MESSAGES";
      
      addr51:
      
      private var _currentIndex:int = -1;
      
      private var _friendTabProxy:FriendTabProxy;
      
      private var _friendsProxy:FriendsProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      public function FriendPopupMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr28);
         }
         this.prepareProxies();
         addr28:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            §§goto(addr25);
         }
         this.setupListeners();
         if(!_loc2_)
         {
            this.setInitialValues();
         }
         addr25:
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.component.tabs = this._friendTabProxy.tabs;
            if(_loc1_ || _loc1_)
            {
               if(this._friendsProxy.newFriends)
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this._friendTabProxy.updateTabInfo(0,"","",true,true);
                  }
               }
            }
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._friendTabProxy = facade.retrieveProxy(FriendTabProxy.NAME) as FriendTabProxy;
            if(!_loc2_)
            {
               this._friendsProxy = facade.retrieveProxy(FriendsProxy.NAME) as FriendsProxy;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         addr62:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            facade.removeMediator(FriendsTabMediator.NAME);
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         facade.removeMediator(InviteTabMediator.NAME);
         if(_loc2_)
         {
            §§goto(addr40);
         }
         addr40:
         super.onRemove();
         if(!(_loc1_ && _loc1_))
         {
            this.removeListeners();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FRIEND_TAB_UPDATE,ApplicationNotificationConstants.FRIENDS_UPDATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(ApplicationNotificationConstants.FRIEND_TAB_UPDATE);
            if(!_loc3_)
            {
               §§goto(addr199);
            }
            addr199:
            §§push(_loc2_);
            if(_loc4_ || Boolean(_loc2_))
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr213);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.FRIENDS_UPDATE);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr213:
            switch(§§pop())
            {
               case 0:
                  §§push(this.component);
                  if(_loc4_)
                  {
                     §§push(false);
                     if(!_loc3_)
                     {
                        §§pop().tabEventEnabled = §§pop();
                        addr57:
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(this.component);
                           if(!_loc3_)
                           {
                              §§pop().tabs = this._friendTabProxy.tabs;
                              if(!_loc3_)
                              {
                                 §§push(this.component);
                                 if(_loc3_)
                                 {
                                 }
                                 addr145:
                                 §§pop().tabBar.selectedIndex = this._friendTabProxy.selectedIndex;
                                 if(_loc4_ || _loc3_)
                                 {
                                    addr157:
                                 }
                              }
                              break;
                           }
                           addr61:
                           §§push(true);
                        }
                        §§push(this.component);
                        if(!_loc3_)
                        {
                           §§goto(addr61);
                        }
                        §§goto(addr145);
                     }
                     §§pop().tabEventEnabled = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        break;
                     }
                     addr143:
                     §§goto(addr145);
                     §§push(this.component);
                  }
                  §§pop().tabBar.selectedIndex = this._friendTabProxy.selectedIndex;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr57);
                  }
                  else
                  {
                     addr78:
                     §§push(this._friendTabProxy);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr137:
                        §§push(0);
                        if(_loc4_ || Boolean(param1))
                        {
                           addr138:
                           §§push("");
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§push("");
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§push(true);
                                 if(_loc4_)
                                 {
                                    §§push(true);
                                    if(_loc4_)
                                    {
                                       §§pop().updateTabInfo(§§pop(),§§pop(),§§pop(),§§pop(),§§pop());
                                       if(!(_loc3_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr143);
                                       }
                                    }
                                 }
                                 addr140:
                                 §§pop().updateTabInfo(§§pop(),§§pop(),§§pop(),§§pop(),§§pop());
                                 if(_loc4_)
                                 {
                                    §§goto(addr143);
                                 }
                              }
                              addr139:
                              §§goto(addr140);
                              §§push(false);
                           }
                           §§goto(addr139);
                           §§push(true);
                        }
                        §§goto(addr138);
                        §§push("");
                     }
                     else
                     {
                        addr135:
                        §§push(0);
                     }
                     §§goto(addr137);
                     §§push("");
                  }
                  §§goto(addr157);
               case 1:
                  if(this._friendsProxy.newFriends)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr78);
                     }
                     §§goto(addr157);
                  }
                  else
                  {
                     §§push(this._friendTabProxy);
                  }
                  §§goto(addr135);
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc4_ || Boolean(this))
         {
         }
         §§goto(addr213);
      }
      
      public function get component() : FriendBook
      {
         return super.viewComponent as FriendBook;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(param1 is String)
            {
            }
            §§goto(addr170);
         }
         var _loc2_:* = param1 as String;
         if(_loc4_ || Boolean(param1))
         {
            §§push("invite");
            if(_loc4_)
            {
               if(§§pop() === _loc2_)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr168);
               }
               else
               {
                  §§push("messages");
               }
               §§goto(addr155);
            }
            if(§§pop() === _loc2_)
            {
               addr155:
               §§push(1);
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr163:
               }
               §§goto(addr168);
            }
            else
            {
               §§push(2);
            }
            §§goto(addr168);
         }
         §§push(0);
         if(!_loc4_)
         {
            §§goto(addr163);
         }
         addr168:
         switch(§§pop())
         {
            case 0:
               if(!this._flashVarsProxy.friendInviteDisabled)
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§push(this.component);
                     if(!_loc3_)
                     {
                        §§pop().tabBar.selectedIndex = 2;
                        if(_loc4_ || Boolean(this))
                        {
                           addr62:
                           this.handleIndexChange();
                           if(!(_loc3_ && _loc3_))
                           {
                              break;
                           }
                        }
                     }
                     addr103:
                     break;
                  }
                  addr94:
                  this.handleIndexChange();
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr103);
                  }
                  break;
               }
               §§push(this.component);
               if(!_loc3_)
               {
                  §§pop().tabBar.selectedIndex = 0;
                  if(!(_loc4_ || _loc3_))
                  {
                     addr117:
                     this.handleIndexChange();
                     if(!_loc3_)
                     {
                        addr121:
                     }
                     break;
                  }
                  §§goto(addr62);
               }
               §§goto(addr103);
               addr89:
               §§pop().tabBar.selectedIndex = 2;
               if(!_loc3_)
               {
                  §§goto(addr94);
               }
               §§goto(addr103);
            case 1:
               §§push(this.component);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr89);
               }
               else
               {
                  addr107:
                  §§pop().tabBar.selectedIndex = 2;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr117);
                  }
                  §§goto(addr121);
               }
            default:
               §§goto(addr107);
               §§push(this.component);
         }
         addr170:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().addEventListener(CloseEvent.CLOSE,this.handleClose);
               if(!_loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleIndexChange);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§pop().removeEventListener(CloseEvent.CLOSE,this.handleClose);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleIndexChange);
         }
      }
      
      private function handleClose(param1:CloseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      private function handleIndexChange(param1:IndexChangeEvent = null) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:TabBar = this.component.tabBar;
         if(!_loc5_)
         {
            if(_loc2_.selectedIndex != -1)
            {
               §§push(int(_loc2_.selectedIndex));
               if(_loc6_ || Boolean(param1))
               {
                  addr45:
                  §§push(§§pop());
               }
            }
            var _loc3_:* = §§pop();
            if(_loc6_)
            {
               this._friendTabProxy.selectedIndex = _loc3_;
               if(_loc6_)
               {
                  this.component.showBackButton = false;
                  if(_loc6_ || _loc3_)
                  {
                     if(this._currentIndex != _loc3_)
                     {
                        if(_loc6_ || _loc3_)
                        {
                        }
                        §§push(this._currentIndex);
                        if(_loc6_)
                        {
                           var _loc4_:* = §§pop();
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              §§push(0);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(_loc4_);
                                 if(!(_loc5_ && Boolean(_loc2_)))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc5_)
                                       {
                                          §§push(0);
                                          if(_loc5_)
                                          {
                                             addr212:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(1);
                                       if(_loc5_ && Boolean(this))
                                       {
                                       }
                                    }
                                    addr217:
                                 }
                                 addr208:
                                 if(§§pop() === §§pop())
                                 {
                                    addr209:
                                    §§push(2);
                                    if(_loc6_)
                                    {
                                       §§goto(addr212);
                                    }
                                 }
                                 else
                                 {
                                    §§push(3);
                                 }
                                 §§goto(addr217);
                              }
                              §§push(_loc4_);
                              if(!_loc5_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       §§goto(addr209);
                                    }
                                    §§goto(addr217);
                                 }
                                 else
                                 {
                                    §§push(2);
                                    if(!_loc5_)
                                    {
                                       §§push(_loc4_);
                                    }
                                 }
                                 §§goto(addr212);
                              }
                              §§goto(addr208);
                           }
                           §§push(1);
                           if(_loc5_)
                           {
                           }
                           §§goto(addr217);
                        }
                        switch(§§pop())
                        {
                           case 0:
                              facade.sendNotification(ApplicationNotificationConstants.FRIENDBOOK_TAB_CHANGE,{
                                 "container":this.component,
                                 "content":FRIENDS
                              });
                              if(!_loc5_)
                              {
                                 break;
                              }
                              addr118:
                              this.handleCallMessaging();
                              if(!_loc5_)
                              {
                                 addr135:
                                 break;
                              }
                              addr141:
                              break;
                           case 1:
                              if(this._flashVarsProxy.friendInviteDisabled)
                              {
                                 if(_loc6_)
                                 {
                                    §§goto(addr118);
                                 }
                                 §§goto(addr135);
                              }
                              else
                              {
                                 facade.sendNotification(ApplicationNotificationConstants.FRIENDBOOK_TAB_CHANGE,{
                                    "container":this.component,
                                    "content":INVITE
                                 });
                                 if(!_loc5_)
                                 {
                                    §§goto(addr135);
                                 }
                              }
                              §§goto(addr141);
                           case 2:
                              this.handleCallMessaging();
                              if(!_loc5_)
                              {
                                 §§goto(addr141);
                              }
                        }
                        addr89:
                     }
                     return;
                  }
               }
            }
            this._currentIndex = _loc3_;
            if(_loc6_ || Boolean(_loc2_))
            {
               this.cleanContainers();
            }
            §§goto(addr89);
         }
         §§push(0);
         if(_loc6_ || Boolean(param1))
         {
         }
         §§goto(addr45);
      }
      
      private function handleCallMessaging() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ExternalInterfaceProxy = facade.retrieveProxy(ExternalInterfaceProxy.NAME) as ExternalInterfaceProxy;
         if(!_loc3_)
         {
            _loc1_.openMessagingPHP();
         }
      }
      
      private function cleanContainers() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(!this.component.content)
            {
            }
            §§goto(addr56);
         }
         loop2:
         while(true)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               while(true)
               {
                  if(!§§pop().content.numElements)
                  {
                     if(!_loc2_)
                     {
                        addr56:
                        §§push(this.component);
                        if(_loc1_ || Boolean(this))
                        {
                           if(§§pop().sideMenu)
                           {
                              if(_loc1_ || Boolean(this))
                              {
                              }
                              while(true)
                              {
                                 §§push(this.component);
                              }
                              addr92:
                           }
                           §§goto(addr97);
                        }
                        loop1:
                        while(§§pop().sideMenu.numElements)
                        {
                           §§push(this.component);
                           if(!_loc1_)
                           {
                              continue;
                           }
                           while(true)
                           {
                              §§pop().sideMenu.removeElementAt(0);
                              if(!_loc1_)
                              {
                                 break loop1;
                              }
                              §§goto(addr92);
                           }
                        }
                        addr97:
                        return;
                     }
                     break;
                  }
                  §§push(this.component);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().content.removeElementAt(0);
                     if(_loc2_)
                     {
                        break;
                     }
                     continue loop2;
                  }
               }
               §§goto(addr94);
            }
            break;
         }
         §§goto(addr87);
      }
   }
}

