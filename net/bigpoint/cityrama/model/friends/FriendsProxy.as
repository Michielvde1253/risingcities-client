package net.bigpoint.cityrama.model.friends
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.view.friendBook.FriendPopupMediator;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FriendsProxy extends Proxy
   {
      public static const NAME:String = "FriendsProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && FriendsProxy))
      {
         NAME = "FriendsProxy";
      }
      
      private var _pmsEnabled:Boolean;
      
      private var _addFriend:FriendVo;
      
      private var _mySelf:FriendVo;
      
      private var _friends:ArrayCollection;
      
      private var _currentFriend:FriendVo;
      
      private var _localStorageProxy:LocalStorageProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _newMessages:Boolean;
      
      public function FriendsProxy(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._friends = new ArrayCollection();
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr39);
         }
         super(FriendsProxy.NAME,param1);
         addr39:
      }
      
      public static function sortFriends(param1:FriendVo, param2:FriendVo) : int
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         §§push(param1.status);
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(param2.status);
         if(_loc7_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         var _loc5_:uint = uint(param1.lvl);
         var _loc6_:uint = uint(param2.lvl);
         if(_loc7_ || Boolean(param1))
         {
            §§push(_loc3_);
            if(!_loc8_)
            {
               addr244:
               §§push(FriendVo.PENDING);
               if(!_loc8_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc7_ || Boolean(param2))
                     {
                        §§push(99);
                        if(!_loc8_)
                        {
                           §§push(§§pop());
                           if(_loc7_ || Boolean(param2))
                           {
                              _loc3_ = §§pop();
                              if(!(_loc8_ && FriendsProxy))
                              {
                                 addr124:
                                 §§push(_loc3_);
                                 if(!_loc8_)
                                 {
                                    §§push(_loc4_);
                                    if(_loc7_ || Boolean(param2))
                                    {
                                       addr142:
                                       if(§§pop() < §§pop())
                                       {
                                          if(_loc7_ || FriendsProxy)
                                          {
                                             §§push(-1);
                                             if(!(_loc8_ && Boolean(param2)))
                                             {
                                                return §§pop();
                                             }
                                          }
                                          else
                                          {
                                             addr242:
                                             §§push(_loc3_);
                                          }
                                          §§goto(addr280);
                                       }
                                       else
                                       {
                                          §§push(_loc4_);
                                          if(!(_loc8_ && Boolean(param1)))
                                          {
                                             §§push(_loc3_);
                                             if(_loc8_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop() < §§pop())
                                    {
                                       if(!_loc7_)
                                       {
                                          §§goto(addr242);
                                       }
                                       §§goto(addr282);
                                    }
                                    else
                                    {
                                       §§push(_loc3_);
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                 }
                              }
                              §§push(1);
                              if(!_loc8_)
                              {
                                 return §§pop();
                              }
                              §§goto(addr282);
                           }
                        }
                        else
                        {
                           addr108:
                           §§push(§§pop());
                           if(!(_loc8_ && _loc3_))
                           {
                              _loc4_ = §§pop();
                              if(!(_loc8_ && Boolean(param2)))
                              {
                                 §§goto(addr124);
                              }
                              addr267:
                              §§push(_loc5_);
                              if(_loc7_ || Boolean(param2))
                              {
                                 §§push(_loc6_);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop() > §§pop());
                                    if(!_loc8_)
                                    {
                                       addr228:
                                       if(§§pop())
                                       {
                                          if(!(_loc7_ || FriendsProxy))
                                          {
                                             addr272:
                                             §§push(1);
                                             if(!(_loc8_ && Boolean(param2)))
                                             {
                                                addr280:
                                                return §§pop();
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr242);
                                       }
                                       §§goto(addr282);
                                    }
                                    addr269:
                                    if(§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                          §§goto(addr272);
                                       }
                                       §§goto(addr282);
                                    }
                                 }
                                 addr268:
                                 §§goto(addr269);
                                 §§push(§§pop() > §§pop());
                              }
                              §§goto(addr268);
                              §§push(_loc5_);
                           }
                        }
                     }
                     addr281:
                     addr282:
                     return §§pop();
                     §§push(0);
                  }
                  else
                  {
                     §§push(_loc4_);
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        §§push(FriendVo.PENDING);
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc7_ || FriendsProxy)
                              {
                                 §§push(99);
                                 if(_loc7_)
                                 {
                                    §§goto(addr108);
                                 }
                                 §§goto(addr282);
                              }
                           }
                           §§goto(addr124);
                        }
                        §§goto(addr142);
                     }
                  }
                  §§push(_loc4_);
               }
               §§push(§§pop() == §§pop());
               if(!_loc8_)
               {
                  addr248:
                  if(§§pop())
                  {
                     if(_loc7_)
                     {
                     }
                  }
                  §§goto(addr269);
               }
               §§pop();
               if(_loc7_ || _loc3_)
               {
                  §§goto(addr267);
                  §§push(_loc6_);
               }
               §§goto(addr281);
            }
            §§push(_loc4_);
            if(_loc7_)
            {
               §§push(§§pop() == §§pop());
               if(_loc7_)
               {
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           §§pop();
                           if(!(_loc8_ && _loc3_))
                           {
                              §§goto(addr267);
                           }
                           §§goto(addr242);
                        }
                     }
                     §§goto(addr228);
                  }
               }
               §§goto(addr248);
            }
            §§goto(addr244);
         }
         §§push(-1);
         if(_loc7_)
         {
            return §§pop();
         }
         §§goto(addr282);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._localStorageProxy = LocalStorageProxy(facade.retrieveProxy(LocalStorageProxy.NAME));
            if(_loc1_)
            {
               this._flashVarsProxy = FlashVarsProxy(facade.retrieveProxy(FlashVarsProxy.NAME));
               if(_loc2_)
               {
               }
               §§goto(addr75);
            }
            this._newMessages = this._flashVarsProxy.unreadMessages;
            if(!_loc2_)
            {
               §§push(this);
               §§push(this._flashVarsProxy.pmsMaintenance);
               if(_loc1_)
               {
                  §§push(!§§pop());
               }
               §§pop()._pmsEnabled = §§pop();
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr75);
            }
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_INVITE_REQUESTFRIENDLIST);
         addr75:
      }
      
      override public function onRemove() : void
      {
      }
      
      public function createDummyFriend() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CvTagProxy = facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
         if(_loc2_)
         {
            this._addFriend = new FriendVo({
               "avatar":0,
               "t":FriendVo.NO_FRIEND
            });
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr75);
         }
         this._mySelf = new FriendVo({
            "avatar":0,
            "t":FriendVo.FINISHED
         });
         if(_loc2_ || Boolean(this))
         {
            this._mySelf.isMe = true;
         }
         addr75:
      }
      
      public function acceptFriend(param1:FriendVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(param1.status == FriendVo.PENDING)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr42);
         }
         super.facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_ACCEPT_FRIEND,param1.fId);
         addr42:
      }
      
      public function denyFriend(param1:FriendVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1.status == FriendVo.PENDING)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr47);
         }
         super.facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_DECLINE_FRIEND,param1.fId);
         addr47:
      }
      
      public function removeFriend(param1:FriendVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.status == FriendVo.FINISHED)
            {
               if(_loc2_ || _loc3_)
               {
                  super.facade.sendNotification(ApplicationNotificationConstants.OPEN_FRIEND_DELETE_CONFIRM_POPUP,param1);
               }
            }
         }
      }
      
      public function sendGift(param1:FriendVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1.status == FriendVo.FINISHED)
            {
            }
         }
      }
      
      public function hasOutstandingInvites() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:FriendVo = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this._friends)
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               if(_loc1_.status == FriendVo.PENDING)
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function set friends(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._friends = new ArrayCollection();
            if(!_loc2_)
            {
               this._friends.addAll(param1);
               if(_loc2_)
               {
               }
               §§goto(addr54);
            }
         }
         this._friends.source.sort(sortFriends);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr54);
         }
         addr54:
         this._friends.refresh();
         if(_loc3_ || _loc3_)
         {
            super.facade.sendNotification(ApplicationNotificationConstants.FRIENDS_UPDATE);
         }
      }
      
      public function get friends() : ArrayCollection
      {
         return this._friends;
      }
      
      public function getFriendById(param1:int) : FriendVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:FriendVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._friends;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc6_)
               {
                  break;
               }
               if(_loc2_.fId == param1)
               {
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function get friendsPending() : ArrayCollection
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:FriendVo = null;
         var _loc3_:* = false;
         if(!_loc7_)
         {
            if(this._friends.length > 2)
            {
               if(!_loc7_)
               {
                  this._friends.source.sort(sortFriends);
                  if(_loc7_ && _loc1_)
                  {
                  }
               }
            }
            §§goto(addr42);
         }
         this._friends.refresh();
         addr42:
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in this._friends)
         {
            if(_loc6_)
            {
               §§push(this._localStorageProxy.userdata.viewedFriendListUserIDs.indexOf(_loc2_.fId) == -1);
               if(_loc6_ || Boolean(_loc2_))
               {
                  _loc3_ = §§pop();
                  if(_loc6_ || _loc3_)
                  {
                  }
                  addr102:
                  _loc2_.isItemNew = false;
                  if(_loc6_)
                  {
                     addr114:
                  }
                  if(_loc2_.status == FriendVo.PENDING)
                  {
                     if(_loc6_)
                     {
                        _loc1_.addItem(_loc2_);
                     }
                  }
                  continue;
               }
               addr94:
               if(§§pop())
               {
                  if(_loc6_ || Boolean(_loc1_))
                  {
                     §§goto(addr102);
                  }
                  §§goto(addr114);
               }
               else
               {
                  _loc2_.isItemNew = _loc3_;
                  if(!_loc6_)
                  {
                     continue;
                  }
               }
               §§goto(addr102);
            }
            §§goto(addr94);
            §§push(_loc2_.isMe);
         }
         return _loc1_;
      }
      
      public function get friendsActive() : ArrayCollection
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:FriendVo = null;
         var _loc3_:* = false;
         if(_loc7_ || _loc1_)
         {
            if(this._friends.length > 2)
            {
               if(_loc7_)
               {
                  this._friends.source.sort(sortFriends);
                  if(_loc7_)
                  {
                  }
               }
            }
            §§goto(addr43);
         }
         this._friends.refresh();
         addr43:
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in this._friends)
         {
            if(!_loc7_)
            {
               continue;
            }
            §§push(this._localStorageProxy.userdata.viewedFriendListUserIDs.indexOf(_loc2_.fId) == -1);
            if(_loc7_)
            {
               _loc3_ = §§pop();
               addr103:
               if(_loc7_)
               {
                  §§push(_loc2_.isMe);
               }
               if(_loc2_.status == FriendVo.FINISHED)
               {
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     addr133:
                     _loc1_.addItem(_loc2_);
                  }
               }
               continue;
            }
            if(§§pop())
            {
               if(_loc7_ || Boolean(_loc1_))
               {
                  _loc2_.isItemNew = false;
                  if(_loc7_ || _loc3_)
                  {
                  }
                  §§goto(addr103);
               }
            }
            else
            {
               _loc2_.isItemNew = _loc3_;
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  §§goto(addr103);
               }
            }
            §§goto(addr133);
         }
         return _loc1_;
      }
      
      public function get currentFriend() : FriendVo
      {
         return this._currentFriend;
      }
      
      public function set currentFriend(param1:FriendVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._currentFriend = param1;
         }
      }
      
      public function get inFriendMode() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._currentFriend == null);
         if(_loc2_ || _loc2_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function addFriend(param1:FriendVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._friends.addItem(param1);
         }
      }
      
      public function get newMessages() : Boolean
      {
         return this._newMessages;
      }
      
      public function set newMessages(param1:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FriendTabProxy = null;
         var _loc3_:FriendPopupMediator = null;
         if(!_loc4_)
         {
            if(param1 != this._newMessages)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               _loc2_ = facade.retrieveProxy(FriendTabProxy.NAME) as FriendTabProxy;
               addr36:
               if(_loc5_)
               {
                  _loc2_.updateTabInfo(2,"","",this._pmsEnabled,this._newMessages);
               }
               _loc3_ = facade.retrieveMediator(FriendPopupMediator.NAME) as FriendPopupMediator;
               if(!_loc4_)
               {
                  if(_loc3_)
                  {
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        _loc3_.component.tabBar.selectedIndex = _loc2_.selectedIndex;
                     }
                  }
               }
            }
            return;
         }
         this._newMessages = param1;
         §§goto(addr36);
      }
      
      public function get newFriends() : Boolean
      {
         return this.hasOutstandingInvites();
      }
      
      public function get pmsEnabled() : Boolean
      {
         return this._pmsEnabled;
      }
      
      public function set pmsEnabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._pmsEnabled = param1;
         }
      }
   }
}

