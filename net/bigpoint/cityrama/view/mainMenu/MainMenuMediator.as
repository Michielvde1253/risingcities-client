package net.bigpoint.cityrama.view.mainMenu
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.friends.FriendsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryMediator;
   import net.bigpoint.cityrama.view.friendBook.FriendPopupMediator;
   import net.bigpoint.cityrama.view.ingameStore.IngameStoreBookMediator;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.MainMenuComponent;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.QuadToggleButton;
   import net.bigpoint.cityrama.view.mainMenu.ui.events.QuadButtonEvent;
   import net.bigpoint.cityrama.view.storageBook.StoragePopupMediator;
   import net.bigpoint.cityrama.view.worldmap.WorldMapLayerMediator;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MainMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "MainMenuMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "MainMenuMediator";
      }
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _flashvarsProxy:FlashVarsProxy;
      
      private var _friendProxy:FriendsProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _cookieProxy:LocalStorageProxy;
      
      private var _featureProxy:FeatureProxy;
      
      private var _dead:Boolean;
      
      public function MainMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.onRegister();
            if(_loc1_ || _loc1_)
            {
               this.prepareProxies();
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
            this.setupListeners();
            if(!_loc2_)
            {
               §§goto(addr51);
            }
         }
         this.setToolTip();
         addr51:
         this.setupInitialProperties();
         if(_loc2_ && _loc2_)
         {
         }
      }
      
      private function setupInitialProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§push(§§pop().market);
               if(_loc1_)
               {
                  §§push(this._featureProxy.marketplaceFeatureUnlocked);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(!§§pop());
                     if(_loc1_)
                     {
                        addr159:
                        if(!§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              if(_loc1_ || Boolean(this))
                              {
                              }
                              addr126:
                              §§push(this._flashvarsProxy.offerSold);
                           }
                        }
                        §§pop().inactive = §§pop();
                        if(_loc1_ || _loc2_)
                        {
                           §§push(this.component);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(§§pop().friends);
                              if(_loc1_)
                              {
                                 §§push(this._friendProxy);
                                 if(_loc1_)
                                 {
                                    §§goto(addr118);
                                 }
                                 §§goto(addr114);
                              }
                              addr114:
                              §§push(§§pop().newMessages);
                              if(_loc1_)
                              {
                                 §§goto(addr117);
                              }
                              addr118:
                              §§push(§§pop().newFriends);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(§§pop());
                                 if(_loc1_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc2_)
                                       {
                                          §§pop();
                                       }
                                       addr117:
                                       §§push(§§pop());
                                    }
                                 }
                              }
                              §§pop().showBadge = §§pop();
                              if(_loc1_)
                              {
                                 §§push(this.component);
                                 if(_loc1_)
                                 {
                                 }
                              }
                              return;
                              §§push(this._friendProxy);
                           }
                           §§goto(addr126);
                           §§push(§§pop().market);
                        }
                        this.setButtonStates();
                        §§goto(addr118);
                     }
                  }
                  addr129:
                  §§pop().showBadge = §§pop();
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr159);
               }
               §§push(this._gameConfigProxy.marketPlaceMaintenance);
               if(_loc1_ || _loc1_)
               {
                  §§push(§§pop());
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr159);
                  }
               }
               §§goto(addr129);
            }
            addr146:
            §§pop().cursorGroup.hipButton.enabled = this._featureProxy.improvementFeatureUnlocked;
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr159);
            }
            §§goto(addr118);
         }
         §§goto(addr146);
         §§push(this.component);
      }
      
      private function setButtonStates() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = true;
         var _loc2_:PlayfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(!_loc3_)
         {
            §§push(Boolean(_loc2_));
            if(!_loc3_)
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr54:
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     addr63:
                     _loc1_ = _loc2_.config.id == HorizionSettingsVo.CITY_PLAYFIELD_ID;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr235);
               }
               addr66:
               §§push(this.component);
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§pop().viewmodes);
                  if(!_loc3_)
                  {
                     §§push(this._featureProxy.isFeatureEnabled(ServerFeatureConstants.EMERGENCY));
                     if(_loc4_)
                     {
                        addr101:
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§pop();
                              }
                           }
                           addr116:
                           §§push(!§§pop());
                        }
                        §§push(§§pop());
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr116);
                        }
                     }
                     §§goto(addr117);
                  }
                  §§push(_loc1_);
                  if(!_loc3_)
                  {
                     §§goto(addr101);
                  }
                  addr117:
                  §§pop().inactive = §§pop();
                  if(_loc4_)
                  {
                     §§push(this.component);
                  }
                  §§goto(addr235);
               }
               §§push(§§pop().playfieldSwitch);
               if(!(_loc3_ && _loc1_))
               {
                  §§push(this._featureProxy);
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§push(ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH);
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§pop().isFeatureEnabled(§§pop()));
                        if(!_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc4_)
                           {
                              §§push(§§pop());
                              if(_loc4_ || _loc3_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§pop();
                                       if(_loc4_)
                                       {
                                          §§push(this._featureProxy);
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                          }
                                          addr213:
                                          addr204:
                                          §§push(§§pop().isFeatureEnabled(ServerFeatureConstants.MOUNTAIN_PLAYFIELD_SWITCH));
                                          if(_loc3_ && Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr230);
                                       }
                                    }
                                 }
                                 addr197:
                                 §§push(§§pop());
                              }
                              if(!§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§pop();
                                 }
                                 §§goto(addr230);
                              }
                           }
                           addr229:
                           addr230:
                           §§pop().inactive = §§pop();
                           if(!_loc3_)
                           {
                              this.setToolTip();
                           }
                           addr235:
                           return;
                           §§push(!§§pop());
                        }
                        §§push(§§pop());
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           §§goto(addr229);
                        }
                        §§goto(addr230);
                     }
                     addr186:
                     §§push(§§pop().isFeatureEnabled(§§pop()));
                     if(_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr197);
                        }
                     }
                     §§goto(addr229);
                  }
                  §§push(ServerFeatureConstants.SUBURBAN_PLAYFIELD_SWITCH);
                  if(_loc4_)
                  {
                     §§goto(addr186);
                  }
                  §§goto(addr213);
               }
               §§goto(addr204);
               §§push(this._featureProxy);
            }
            §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         §§push(_loc2_.config);
         if(_loc4_)
         {
            §§push(§§pop());
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr54);
            }
         }
         §§goto(addr63);
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            if(!(_loc2_ && Boolean(this)))
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc1_)
               {
                  this._cookieProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
                  if(!_loc2_)
                  {
                     this._flashvarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
                     if(!(_loc2_ && _loc1_))
                     {
                        this._friendProxy = facade.retrieveProxy(FriendsProxy.NAME) as FriendsProxy;
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
            }
            this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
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
               this.removeListeners();
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return MainMenuMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.POPUP_REMOVE,ApplicationNotificationConstants.POPUP_REMOVE_ALL,ApplicationNotificationConstants.APPLICATION_MODE_BUILD_DEINITIALIZE,ApplicationNotificationConstants.MARKETPLACE_MAINTENANCE_CHANGED,ApplicationNotificationConstants.USERLEVEL_CHANGED,ApplicationNotificationConstants.NEW_MESSAGES,ApplicationNotificationConstants.ALL_MESSAGES_READ,ApplicationNotificationConstants.APPLICATION_MODE_BUILD_INITIALIZE,ApplicationNotificationConstants.FRIENDS_UPDATE,ApplicationNotificationConstants.MARKET_OFFER_SOLD,ApplicationNotificationConstants.POPUP_CREATE,ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED,ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED,ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.SHOW_GUI_MAIN_MENU,ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ApplicationNotificationConstants.QUEST_LAYER_OPENED,ApplicationNotificationConstants
         .OPEN_NEWSSCREEN_POPUP,ApplicationNotificationConstants.HIDE_PLAYFIELD_LOADING_ANIMATION,ApplicationNotificationConstants.MAINMENUE_RESETBUTTONS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PopupSettingsVo = null;
         var _loc3_:* = param1.getName();
         if(_loc5_)
         {
            §§push(ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(_loc3_);
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(!_loc5_)
                        {
                           addr1322:
                        }
                     }
                     else
                     {
                        addr1595:
                        §§push(19);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.HIDE_PLAYFIELD_LOADING_ANIMATION);
                     if(!_loc4_)
                     {
                        §§push(_loc3_);
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc5_)
                              {
                                 §§push(1);
                                 if(_loc4_ && Boolean(param1))
                                 {
                                 }
                              }
                              else
                              {
                                 addr1209:
                                 §§push(3);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr1408:
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.SHOW_GUI);
                              if(_loc5_)
                              {
                                 §§push(_loc3_);
                                 if(_loc5_ || Boolean(_loc3_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          §§push(2);
                                          if(_loc4_ && Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ApplicationNotificationConstants.SHOW_GUI_MAIN_MENU);
                                       if(!_loc4_)
                                       {
                                          §§push(_loc3_);
                                          if(_loc5_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc5_)
                                                {
                                                   §§goto(addr1209);
                                                }
                                             }
                                             else
                                             {
                                                §§push(ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED);
                                                if(_loc5_)
                                                {
                                                   §§push(_loc3_);
                                                   if(!(_loc4_ && Boolean(_loc2_)))
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc4_)
                                                         {
                                                            §§push(4);
                                                            if(_loc4_ && Boolean(param1))
                                                            {
                                                               addr1389:
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr1295:
                                                            §§push(7);
                                                            if(!(_loc4_ && Boolean(param1)))
                                                            {
                                                               addr1303:
                                                            }
                                                            else
                                                            {
                                                               addr1611:
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ApplicationNotificationConstants.APPLICATION_MODE_BUILD_INITIALIZE);
                                                         if(_loc5_)
                                                         {
                                                            §§push(_loc3_);
                                                            if(!(_loc4_ && Boolean(this)))
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(!(_loc4_ && Boolean(this)))
                                                                  {
                                                                     §§push(5);
                                                                     if(_loc4_)
                                                                     {
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1295);
                                                                  }
                                                                  §§goto(addr1303);
                                                               }
                                                               else
                                                               {
                                                                  §§push(ApplicationNotificationConstants.POPUP_REMOVE);
                                                                  if(_loc5_ || Boolean(_loc2_))
                                                                  {
                                                                     §§push(_loc3_);
                                                                     if(_loc5_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc5_)
                                                                           {
                                                                              §§push(6);
                                                                              if(_loc4_)
                                                                              {
                                                                                 §§goto(addr1303);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr1559:
                                                                              §§push(18);
                                                                              if(_loc5_ || Boolean(_loc3_))
                                                                              {
                                                                                 addr1567:
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ApplicationNotificationConstants.POPUP_CREATE);
                                                                           if(!(_loc4_ && Boolean(param1)))
                                                                           {
                                                                              §§push(_loc3_);
                                                                              if(_loc5_)
                                                                              {
                                                                              }
                                                                              addr1513:
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(!(_loc5_ || Boolean(param1)))
                                                                                 {
                                                                                    §§goto(addr1595);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE);
                                                                                 if(_loc5_ || Boolean(this))
                                                                                 {
                                                                                 }
                                                                                 addr1601:
                                                                                 §§push(_loc3_);
                                                                              }
                                                                           }
                                                                           addr1418:
                                                                           §§push(_loc3_);
                                                                           if(_loc5_ || Boolean(_loc2_))
                                                                           {
                                                                              addr1426:
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(!(_loc4_ && Boolean(param1)))
                                                                                 {
                                                                                    addr1434:
                                                                                    §§push(13);
                                                                                    if(_loc5_ || Boolean(this))
                                                                                    {
                                                                                       addr1442:
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr1466:
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr1595);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(ApplicationNotificationConstants.MARKET_OFFER_SOLD);
                                                                                 if(_loc5_)
                                                                                 {
                                                                                 }
                                                                                 addr1577:
                                                                                 §§push(_loc3_);
                                                                                 if(_loc4_ && Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  addr1308:
                                                                  §§push(_loc3_);
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                                  addr1402:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc5_)
                                                                     {
                                                                        §§push(12);
                                                                        if(!_loc4_)
                                                                        {
                                                                           §§goto(addr1408);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr1611);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr1559);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(ApplicationNotificationConstants.FRIENDS_UPDATE);
                                                                     if(!(_loc4_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§goto(addr1418);
                                                                     }
                                                                     §§goto(addr1601);
                                                                  }
                                                               }
                                                            }
                                                            addr1556:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!_loc4_)
                                                               {
                                                                  §§goto(addr1559);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ApplicationNotificationConstants.QUEST_LAYER_OPENED);
                                                               if(!(_loc4_ && Boolean(_loc2_)))
                                                               {
                                                                  §§goto(addr1577);
                                                               }
                                                               §§goto(addr1601);
                                                            }
                                                            §§push(20);
                                                            if(!(_loc4_ && Boolean(_loc3_)))
                                                            {
                                                               §§goto(addr1611);
                                                            }
                                                         }
                                                         §§push(_loc3_);
                                                         if(_loc4_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                         §§goto(addr1556);
                                                      }
                                                   }
                                                   addr1585:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc5_)
                                                      {
                                                         §§goto(addr1595);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr1601);
                                                      §§push(ApplicationNotificationConstants.OPEN_NEWSSCREEN_POPUP);
                                                   }
                                                   §§goto(addr1556);
                                                }
                                                addr1394:
                                                §§push(_loc3_);
                                                if(!(_loc4_ && Boolean(param1)))
                                                {
                                                   §§goto(addr1402);
                                                }
                                             }
                                          }
                                          addr1602:
                                          if(§§pop() === §§pop())
                                          {
                                             §§goto(addr1556);
                                          }
                                          else
                                          {
                                             §§push(21);
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc5_ || Boolean(_loc3_))
                                    {
                                       §§push(8);
                                       if(_loc5_)
                                       {
                                          §§goto(addr1322);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.MARKETPLACE_MAINTENANCE_CHANGED);
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr1418);
                                 }
                                 §§goto(addr1556);
                              }
                              §§push(_loc3_);
                              if(_loc5_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(9);
                                       if(_loc4_ && Boolean(param1))
                                       {
                                          §§goto(addr1442);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr1595);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.USERLEVEL_CHANGED);
                                    if(_loc5_)
                                    {
                                       §§push(_loc3_);
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc5_)
                                             {
                                                addr1362:
                                                §§push(10);
                                                if(!_loc5_)
                                                {
                                                   §§goto(addr1389);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr1434);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.NEW_MESSAGES);
                                             if(_loc5_ || Boolean(param1))
                                             {
                                                §§push(_loc3_);
                                                if(_loc5_)
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc5_ || Boolean(param1))
                                                      {
                                                         §§push(11);
                                                         if(_loc5_)
                                                         {
                                                            §§goto(addr1389);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr1567);
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.ALL_MESSAGES_READ);
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr1394);
                                                      }
                                                   }
                                                   §§goto(addr1556);
                                                }
                                                addr1484:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!(_loc4_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(15);
                                                      if(!_loc5_)
                                                      {
                                                         §§goto(addr1567);
                                                      }
                                                      else
                                                      {
                                                         addr1495:
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.MAINMENUE_RESETBUTTONS);
                                                   if(_loc4_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr1601);
                                                }
                                                §§goto(addr1556);
                                             }
                                             §§push(_loc3_);
                                             if(!(_loc4_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr1513);
                                             }
                                          }
                                       }
                                       §§goto(addr1585);
                                    }
                                 }
                              }
                              §§goto(addr1426);
                           }
                        }
                        addr1542:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(17);
                              if(!_loc4_)
                              {
                                 addr1548:
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE);
                           if(!_loc4_)
                           {
                              addr1553:
                              §§push(_loc3_);
                              if(_loc5_)
                              {
                                 §§goto(addr1556);
                              }
                              §§goto(addr1602);
                           }
                           §§goto(addr1601);
                        }
                        §§goto(addr1556);
                     }
                     §§push(_loc3_);
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(14);
                              if(!(_loc4_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr1466);
                              }
                              else
                              {
                                 §§goto(addr1495);
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.POPUP_REMOVE_ALL);
                           if(_loc4_ && Boolean(param1))
                           {
                           }
                           §§goto(addr1577);
                        }
                     }
                     §§goto(addr1513);
                  }
                  §§goto(addr1616);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr1295);
                  }
                  else
                  {
                     §§goto(addr1362);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.APPLICATION_MODE_BUILD_DEINITIALIZE);
                  if(_loc5_)
                  {
                     §§goto(addr1308);
                  }
                  §§goto(addr1553);
               }
               §§goto(addr1616);
            }
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               §§goto(addr1484);
            }
            §§goto(addr1542);
         }
         §§push(16);
         if(!_loc5_)
         {
            §§goto(addr1548);
         }
         addr1616:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(this.component);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(§§pop().viewmodes);
                     if(_loc5_)
                     {
                        §§push(this._featureProxy.isFeatureEnabled(ServerFeatureConstants.EMERGENCY));
                        if(_loc5_ || Boolean(param1))
                        {
                           §§push(!§§pop());
                        }
                        §§pop().inactive = §§pop();
                        if(!_loc4_)
                        {
                           this.setToolTip();
                           if(!_loc4_)
                           {
                              break loop0;
                           }
                           addr138:
                           §§push(this.component);
                           if(!_loc4_)
                           {
                              addr142:
                              §§push(§§pop().cursorGroup);
                              if(_loc5_)
                              {
                                 §§push(false);
                                 if(_loc5_)
                                 {
                                    §§pop().visible = §§pop();
                                    if(_loc5_)
                                    {
                                       addr318:
                                       §§push(this.component);
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop().cursorGroup);
                                       }
                                       §§pop().playfieldSwitch.selected = false;
                                       if(_loc5_ || Boolean(param1))
                                       {
                                       }
                                       break loop0;
                                    }
                                    addr449:
                                    break loop0;
                                    addr328:
                                 }
                                 addr162:
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc4_)
                                 {
                                 }
                              }
                              §§goto(addr162);
                              §§push(false);
                           }
                           else
                           {
                              addr197:
                              §§push(§§pop().options);
                              if(!_loc4_)
                              {
                                 §§push(false);
                                 if(!_loc4_)
                                 {
                                    §§pop().selected = §§pop();
                                    if(_loc5_ || Boolean(param1))
                                    {
                                    }
                                    break loop0;
                                 }
                                 addr286:
                                 §§pop().selected = §§pop();
                                 if(_loc4_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr244:
                                 §§push(false);
                                 if(!_loc4_)
                                 {
                                    §§pop().selected = §§pop();
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       addr255:
                                    }
                                    break loop0;
                                 }
                              }
                              §§goto(addr449);
                              §§goto(addr449);
                           }
                           addr306:
                           §§pop().selected = §§pop();
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§goto(addr314);
                           }
                           break loop0;
                        }
                        addr271:
                        §§push(this.component);
                        if(_loc5_)
                        {
                           addr275:
                           §§push(§§pop().options);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§push(false);
                              if(!_loc4_)
                              {
                                 §§goto(addr286);
                              }
                              §§goto(addr314);
                           }
                           §§goto(addr306);
                        }
                        else
                        {
                           §§goto(addr318);
                        }
                     }
                     else
                     {
                        addr111:
                        §§pop().dispatchChangeFlag = param1.getBody();
                        if(!_loc4_)
                        {
                           break loop0;
                        }
                     }
                     addr165:
                     break loop0;
                  }
                  addr236:
                  §§push(§§pop().options);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§goto(addr244);
                  }
                  §§goto(addr306);
                  addr305:
                  §§goto(addr306);
                  §§push(false);
               case 1:
                  this.setButtonStates();
                  if(!(_loc4_ && Boolean(this)))
                  {
                     break loop0;
                  }
                  addr188:
                  §§push(this.component);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§goto(addr197);
                  }
                  else
                  {
                     §§goto(addr275);
                  }
                  break;
               case 2:
               case 3:
                  §§push(this.component);
                  if(_loc5_)
                  {
                     §§pop().visible = param1.getBody();
                     if(!_loc4_)
                     {
                        §§push(this.component);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(§§pop().cursor);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§push(false);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().selected = §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(this.component);
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr111);
                                       §§push(§§pop().viewmodes);
                                    }
                                    else
                                    {
                                       §§goto(addr142);
                                    }
                                    §§goto(addr165);
                                 }
                                 break loop0;
                              }
                              §§goto(addr318);
                           }
                           else
                           {
                              addr134:
                              §§push(true);
                           }
                           §§pop().selected = §§pop();
                           if(_loc5_)
                           {
                              §§goto(addr138);
                           }
                           else
                           {
                              addr300:
                              §§push(this.component);
                              if(_loc5_)
                              {
                                 addr304:
                                 §§goto(addr305);
                                 §§push(§§pop().options);
                              }
                              §§goto(addr449);
                           }
                        }
                     }
                     §§goto(addr197);
                  }
                  §§goto(addr275);
               case 4:
                  this.setButtonStates();
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     break loop0;
                  }
                  §§goto(addr138);
                  break;
               case 5:
                  §§push(this.component);
                  if(_loc5_)
                  {
                     §§goto(addr134);
                     §§push(§§pop().cursor);
                  }
                  else
                  {
                     §§goto(addr236);
                  }
                  §§goto(addr305);
               case 6:
                  _loc3_ = param1.getBody() as String;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(IngameStoreBookMediator.NAME);
                     if(_loc5_)
                     {
                        if(§§pop() === _loc3_)
                        {
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§push(0);
                              if(!_loc5_)
                              {
                                 addr403:
                              }
                           }
                        }
                        else
                        {
                           §§push(StoragePopupMediator.NAME);
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              if(§§pop() === _loc3_)
                              {
                                 if(_loc4_)
                                 {
                                    addr417:
                                    §§push(3);
                                    if(!_loc5_)
                                    {
                                       addr428:
                                    }
                                 }
                                 addr420:
                              }
                              else
                              {
                                 §§push(FriendPopupMediator.NAME);
                                 if(_loc4_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           if(§§pop() === _loc3_)
                           {
                              if(!_loc4_)
                              {
                                 §§push(2);
                                 if(_loc5_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr403);
                                 }
                              }
                           }
                           else
                           {
                              §§push(CityTreasuryMediator.NAME);
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 if(§§pop() === _loc3_)
                                 {
                                    if(!_loc4_)
                                    {
                                       §§goto(addr417);
                                    }
                                 }
                                 else
                                 {
                                    §§push(WorldMapLayerMediator.NAME);
                                 }
                              }
                           }
                           addr425:
                           §§push(4);
                           if(_loc5_)
                           {
                              §§goto(addr428);
                           }
                        }
                        addr433:
                        if(_loc4_ && Boolean(param1))
                        {
                           continue;
                        }
                        switch(§§pop())
                        {
                           case 0:
                              §§push(this.component);
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§pop().ingameStore.selected = false;
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr188);
                                 }
                                 §§goto(addr255);
                              }
                              else
                              {
                                 §§goto(addr236);
                              }
                           case 1:
                              §§push(this.component);
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§pop().inventory.selected = false;
                                 if(!_loc4_)
                                 {
                                    §§push(this.component);
                                    if(_loc5_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr236);
                                    }
                                    else
                                    {
                                       addr295:
                                       §§pop().majorvilla.selected = false;
                                       if(!_loc4_)
                                       {
                                          §§goto(addr300);
                                       }
                                    }
                                    §§goto(addr305);
                                 }
                                 §§goto(addr328);
                              }
                              §§goto(addr318);
                           case 2:
                              §§push(this.component);
                              if(_loc5_)
                              {
                                 §§pop().friends.selected = false;
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr271);
                                 }
                                 else
                                 {
                                    §§goto(addr300);
                                 }
                              }
                              §§goto(addr304);
                           case 3:
                              §§push(this.component);
                              if(!_loc4_)
                              {
                                 §§goto(addr295);
                              }
                              §§goto(addr304);
                           case 4:
                              §§goto(addr318);
                              §§push(this.component);
                        }
                        §§goto(addr449);
                     }
                     if(§§pop() === _loc3_)
                     {
                        §§goto(addr425);
                     }
                     else
                     {
                        §§push(5);
                     }
                     §§goto(addr433);
                  }
                  §§push(1);
                  if(!(_loc5_ || Boolean(_loc2_)))
                  {
                     §§goto(addr420);
                  }
                  §§goto(addr433);
               case 7:
                  _loc2_ = param1.getBody() as PopupSettingsVo;
                  if(!_loc4_)
                  {
                     addr712:
                     §§push(this.component);
                     if(_loc5_)
                     {
                        §§push(§§pop().options);
                        if(_loc5_)
                        {
                           if(§§pop().selected)
                           {
                              if(!_loc4_)
                              {
                                 §§push(this.component);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop().options);
                                    if(!_loc4_)
                                    {
                                       §§push(false);
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          §§pop().selected = §§pop();
                                          if(_loc5_ || Boolean(_loc2_))
                                          {
                                          }
                                          addr1066:
                                          break loop0;
                                       }
                                       addr934:
                                       §§pop().selected = §§pop();
                                       addr1057:
                                       if(_loc5_)
                                       {
                                          addr937:
                                          §§push(this.component);
                                          if(_loc5_)
                                          {
                                             addr941:
                                             §§push(§§pop().cursor);
                                             if(_loc5_)
                                             {
                                                addr970:
                                                addr944:
                                                §§push(Boolean(§§pop().selected));
                                                if(!_loc4_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc5_ || Boolean(_loc2_))
                                                      {
                                                         §§pop();
                                                         if(_loc5_ || Boolean(_loc3_))
                                                         {
                                                            §§push(param1.getName() == ApplicationNotificationConstants.MAINMENUE_RESETBUTTONS);
                                                         }
                                                      }
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc5_ || Boolean(_loc3_))
                                                   {
                                                      addr978:
                                                      §§push(this.component);
                                                      if(_loc5_)
                                                      {
                                                      }
                                                   }
                                                   addr1006:
                                                   §§push(this.component);
                                                   if(!_loc4_)
                                                   {
                                                      §§push(§§pop().majorvilla);
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§push(false);
                                                         if(!_loc4_)
                                                         {
                                                            §§pop().selected = §§pop();
                                                            if(_loc5_)
                                                            {
                                                               addr1024:
                                                               §§push(this.component);
                                                               if(_loc5_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               addr1077:
                                                               §§push(§§pop().majorvilla);
                                                               if(!(_loc5_ || Boolean(_loc2_)))
                                                               {
                                                                  break;
                                                               }
                                                               §§push(true);
                                                               if(!(_loc4_ && Boolean(_loc2_)))
                                                               {
                                                                  §§pop().selected = §§pop();
                                                                  if(!(_loc4_ && Boolean(param1)))
                                                                  {
                                                                     break loop0;
                                                                  }
                                                               }
                                                            }
                                                            addr1108:
                                                            break loop0;
                                                         }
                                                         addr1107:
                                                         §§pop().selected = §§pop();
                                                         §§goto(addr1108);
                                                      }
                                                      break;
                                                   }
                                                   addr1033:
                                                   §§pop().inventory.selected = false;
                                                   if(!(_loc4_ && Boolean(param1)))
                                                   {
                                                      §§push(this.component);
                                                      if(!_loc4_)
                                                      {
                                                         addr1049:
                                                         §§pop().friends.selected = false;
                                                         if(_loc4_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr1077);
                                                   }
                                                   §§goto(addr1066);
                                                }
                                                addr992:
                                                §§push(this.component);
                                                if(_loc4_ && Boolean(_loc3_))
                                                {
                                                }
                                                §§goto(addr1033);
                                             }
                                             addr984:
                                             §§pop().selected = false;
                                             addr983:
                                             if(!(_loc4_ && Boolean(param1)))
                                             {
                                                §§goto(addr992);
                                             }
                                             §§goto(addr1024);
                                          }
                                          §§goto(addr983);
                                          §§push(§§pop().cursor);
                                       }
                                       §§push(this.component);
                                       if(_loc5_)
                                       {
                                          addr1063:
                                          §§pop().market.selected = false;
                                          addr1062:
                                          if(_loc5_)
                                          {
                                             §§goto(addr1066);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr1024);
                                       }
                                       §§goto(addr1108);
                                    }
                                    addr924:
                                    if(§§pop().selected)
                                    {
                                       if(_loc5_)
                                       {
                                          addr928:
                                          §§push(this.component);
                                          if(!_loc4_)
                                          {
                                             §§push(§§pop().options);
                                          }
                                       }
                                    }
                                    §§goto(addr937);
                                 }
                                 addr1001:
                                 §§pop().ingameStore.selected = false;
                                 if(_loc5_)
                                 {
                                    §§goto(addr1006);
                                 }
                                 §§goto(addr1057);
                              }
                              addr575:
                              §§push(this.component);
                              if(_loc5_ || Boolean(param1))
                              {
                                 addr585:
                                 §§pop().viewmodes.selected = false;
                                 if(!_loc4_)
                                 {
                                    addr589:
                                    break loop0;
                                 }
                                 §§goto(addr978);
                              }
                              §§goto(addr937);
                           }
                           §§push(this.component);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§push(§§pop().cursor);
                              if(_loc5_ || Boolean(param1))
                              {
                                 if(§§pop().selected)
                                 {
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§push(_loc2_.noModeReset);
                                       if(!_loc4_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc4_ && Boolean(param1))
                                             {
                                             }
                                             §§goto(addr575);
                                          }
                                       }
                                       §§goto(addr970);
                                    }
                                    §§goto(addr978);
                                 }
                                 addr554:
                                 §§push(this.component);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop().viewmodes);
                                    if(_loc5_ || Boolean(this))
                                    {
                                       if(§§pop().selected)
                                       {
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             §§goto(addr575);
                                          }
                                          §§goto(addr1057);
                                       }
                                       §§goto(addr589);
                                    }
                                    §§goto(addr585);
                                 }
                                 §§goto(addr1001);
                              }
                              addr603:
                              if(§§pop().selected)
                              {
                                 if(_loc5_)
                                 {
                                    §§push(this.component);
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop().cursor);
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          §§push(false);
                                          if(!_loc4_)
                                          {
                                             §§pop().selected = §§pop();
                                             if(_loc5_)
                                             {
                                             }
                                          }
                                          §§goto(addr1066);
                                       }
                                       else
                                       {
                                          §§goto(addr983);
                                       }
                                    }
                                    else
                                    {
                                       addr921:
                                       §§push(§§pop().options);
                                       if(_loc5_)
                                       {
                                          §§goto(addr924);
                                       }
                                    }
                                    §§goto(addr1057);
                                 }
                                 §§goto(addr970);
                              }
                              break loop0;
                           }
                           §§goto(addr585);
                        }
                        §§goto(addr934);
                        §§push(false);
                     }
                     §§push(§§pop().friends);
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(this._friendProxy);
                        if(_loc5_)
                        {
                           §§push(§§pop().newMessages);
                           if(_loc5_)
                           {
                              §§pop().showBadge = §§pop();
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 break loop0;
                              }
                           }
                           else
                           {
                              addr869:
                              §§push(§§pop());
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 addr877:
                                 §§pop().showBadge = §§pop();
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    break loop0;
                                 }
                                 §§goto(addr970);
                              }
                              §§goto(addr1049);
                           }
                           §§goto(addr1066);
                        }
                        §§goto(addr1001);
                     }
                     else
                     {
                        addr749:
                        §§push(this._friendProxy);
                        if(_loc5_)
                        {
                           §§push(§§pop().newMessages);
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                              addr849:
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 addr853:
                                 if(!§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       addr856:
                                       §§pop();
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          addr866:
                                          §§push(this._friendProxy.newFriends);
                                          if(!_loc4_)
                                          {
                                             §§goto(addr869);
                                          }
                                       }
                                       §§goto(addr1049);
                                    }
                                 }
                                 §§goto(addr877);
                              }
                              §§goto(addr1049);
                           }
                           §§push(§§pop());
                           if(_loc5_ || Boolean(this))
                           {
                              if(!§§pop())
                              {
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§pop();
                                    if(!_loc4_)
                                    {
                                       §§push(this._friendProxy);
                                       if(!(_loc5_ || Boolean(_loc2_)))
                                       {
                                          addr841:
                                          §§push(§§pop().newMessages);
                                          if(!(_loc4_ && Boolean(_loc2_)))
                                          {
                                             §§goto(addr849);
                                          }
                                          §§goto(addr856);
                                       }
                                       §§goto(addr1049);
                                    }
                                    else
                                    {
                                       addr837:
                                       §§push(this._friendProxy);
                                       if(_loc5_)
                                       {
                                          §§goto(addr841);
                                       }
                                    }
                                    §§goto(addr866);
                                 }
                                 §§goto(addr869);
                              }
                              addr815:
                              §§pop().showBadge = §§pop();
                              if(_loc5_ || Boolean(this))
                              {
                                 break loop0;
                              }
                              §§goto(addr928);
                           }
                           §§goto(addr853);
                        }
                     }
                     §§push(§§pop().newFriends);
                     if(_loc5_)
                     {
                        §§push(§§pop());
                        if(!(_loc5_ || Boolean(this)))
                        {
                           §§goto(addr877);
                        }
                        §§goto(addr970);
                     }
                     §§goto(addr815);
                  }
                  §§push(this.component);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(§§pop().cursor);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§push(false);
                        if(!_loc4_)
                        {
                           §§pop().selected = §§pop();
                           if(!_loc4_)
                           {
                              §§goto(addr554);
                           }
                           else
                           {
                              addr697:
                              this.setToolTip();
                              if(!(_loc4_ && Boolean(_loc3_)))
                              {
                                 break loop0;
                              }
                           }
                           §§goto(addr1108);
                        }
                        §§goto(addr984);
                     }
                     else
                     {
                        §§goto(addr603);
                     }
                  }
                  §§goto(addr941);
               case 8:
                  §§push(this.component);
                  if(_loc4_)
                  {
                     addr1105:
                     §§push(§§pop().majorvilla);
                     break;
                  }
                  §§push(§§pop().cursor);
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr603);
                  }
                  §§goto(addr944);
                  break;
               case 9:
               case 10:
                  §§push(this.component);
                  if(!_loc4_)
                  {
                     §§push(§§pop().market);
                     if(_loc5_)
                     {
                        §§push(this._featureProxy.marketplaceFeatureUnlocked);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(!§§pop());
                           if(_loc5_)
                           {
                              if(!§§pop())
                              {
                                 if(_loc5_)
                                 {
                                 }
                              }
                              addr672:
                              §§pop().inactive = §§pop();
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§push(this.component);
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§pop().cursorGroup.hipButton.enabled = this._featureProxy.improvementFeatureUnlocked;
                                    if(_loc5_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    addr834:
                                    §§push(§§pop().friends);
                                    if(_loc5_)
                                    {
                                       §§goto(addr837);
                                    }
                                    §§goto(addr1049);
                                 }
                                 §§goto(addr1108);
                              }
                              §§goto(addr697);
                           }
                           §§pop();
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§push(this._gameConfigProxy.marketPlaceMaintenance);
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                                 if(!_loc4_)
                                 {
                                    §§goto(addr672);
                                 }
                                 §§goto(addr934);
                              }
                           }
                           §§goto(addr1062);
                        }
                        addr902:
                        §§pop().showBadge = §§pop();
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           break loop0;
                        }
                        §§goto(addr934);
                     }
                     else
                     {
                        addr899:
                        §§push(true);
                        if(_loc5_)
                        {
                           §§goto(addr902);
                        }
                     }
                     §§goto(addr1063);
                  }
                  §§goto(addr1024);
               case 11:
                  §§push(this.component);
                  if(_loc5_)
                  {
                     §§goto(addr712);
                  }
                  §§goto(addr1006);
               case 12:
                  §§push(this.component);
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(§§pop().friends);
                     if(!_loc4_)
                     {
                        §§goto(addr749);
                     }
                     §§goto(addr837);
                  }
                  §§goto(addr941);
               case 13:
                  §§push(this.component);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§goto(addr834);
                  }
                  else
                  {
                     §§goto(addr941);
                  }
               case 14:
                  §§push(this.component);
                  if(_loc5_)
                  {
                     §§push(§§pop().market);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§goto(addr899);
                     }
                     §§goto(addr1063);
                  }
                  else
                  {
                     §§goto(addr1001);
                  }
               case 15:
               case 16:
                  §§push(this.component);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr921);
                  }
                  §§goto(addr1001);
               case 17:
               case 18:
                  §§push(this.component);
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§goto(addr1024);
                  }
                  else
                  {
                     §§goto(addr1105);
                  }
               case 19:
               case 20:
                  §§goto(addr1105);
                  §§push(this.component);
            }
            §§goto(addr1107);
         }
      }
      
      public function get component() : MainMenuComponent
      {
         return super.viewComponent as MainMenuComponent;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_ || _loc1_)
            {
               §§pop().cursor.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleCursorSelectionChanged);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§pop().ingameStore.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleIngameStoreSelectionChanged);
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr125:
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§pop().options.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleOptionsSelectionChanged);
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this.component);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr163);
                        }
                        addr161:
                        addr163:
                        §§pop().playfieldSwitch.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handlePlayfieldSwitchSelectionChanged);
                        return;
                        §§push(this.component);
                     }
                     §§pop().viewmodes.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleViewModeSelectionChanged);
                     if(_loc2_)
                     {
                        §§goto(addr161);
                     }
                     §§goto(addr163);
                  }
                  addr95:
                  §§pop().friends.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleFriendsSelectionChanged);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr108:
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§pop().majorvilla.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleMajorVillaSelectionChanged);
                        if(_loc2_ || _loc1_)
                        {
                           §§goto(addr125);
                        }
                     }
                  }
                  §§goto(addr163);
               }
               addr86:
               §§push(this.component);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr95);
               }
               §§goto(addr125);
            }
            §§pop().market.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleMarketSelectionChanged);
            addr71:
            if(_loc2_)
            {
               §§goto(addr86);
            }
            §§goto(addr161);
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§pop().inventory.addEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleInventorySelectionChanged);
            if(_loc2_)
            {
               §§push(this.component);
               if(_loc2_)
               {
                  §§goto(addr71);
               }
               §§goto(addr125);
            }
            §§goto(addr108);
         }
         §§goto(addr163);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || _loc1_)
            {
               §§pop().cursor.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleCursorSelectionChanged);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§pop().ingameStore.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleIngameStoreSelectionChanged);
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this.component);
                        if(!_loc1_)
                        {
                           §§pop().inventory.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleInventorySelectionChanged);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(this.component);
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                        §§goto(addr134);
                     }
                  }
                  §§pop().market.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleMarketSelectionChanged);
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               §§push(this.component);
               if(_loc2_ || _loc2_)
               {
                  §§pop().friends.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleFriendsSelectionChanged);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr134);
                  }
                  addr130:
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§goto(addr134);
                  }
                  §§goto(addr168);
               }
               §§pop().majorvilla.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleMajorVillaSelectionChanged);
               if(!_loc1_)
               {
                  §§goto(addr130);
               }
               §§goto(addr142);
            }
            §§pop().viewmodes.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleViewModeSelectionChanged);
            if(_loc1_)
            {
            }
            addr134:
            §§pop().options.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handleOptionsSelectionChanged);
            if(_loc2_)
            {
               addr142:
               §§push(this.component);
               if(_loc2_ || Boolean(this))
               {
               }
               addr168:
               §§pop().playfieldSwitch.removeEventListener(QuadButtonEvent.SELECTION_CHANGED,this.handlePlayfieldSwitchSelectionChanged);
            }
            return;
         }
         §§goto(addr142);
         §§push(this.component);
      }
      
      private function handleIngameStoreSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(_loc4_)
         {
            if(_loc2_.selected)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            else
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,IngameStoreBookMediator.NAME);
               if(!(_loc3_ && Boolean(param1)))
               {
                  addr64:
                  §§push(this.component);
                  if(!_loc3_)
                  {
                     §§push(§§pop().majorvilla);
                     if(!(_loc3_ && _loc3_))
                     {
                        if(§§pop().selected)
                        {
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr97);
                     }
                     §§goto(addr95);
                  }
                  addr94:
                  addr95:
                  §§pop().selected = false;
                  addr97:
                  return;
                  §§push(§§pop().majorvilla);
               }
            }
            addr92:
            §§goto(addr94);
            §§push(this.component);
         }
         facade.sendNotification(ApplicationNotificationConstants.OPEN_INGAME_STORE_POPUP);
         if(_loc4_ || _loc3_)
         {
            §§goto(addr64);
         }
         §§goto(addr92);
      }
      
      private function handleInventorySelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_.selected)
            {
               if(!_loc4_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_STORAGE_POPUP);
                  if(!_loc4_)
                  {
                     addr60:
                     §§push(this.component);
                     if(_loc3_)
                     {
                        §§push(§§pop().majorvilla);
                        if(!_loc4_)
                        {
                           if(§§pop().selected)
                           {
                              if(_loc3_ || _loc3_)
                              {
                              }
                           }
                        }
                        addr79:
                        §§pop().selected = false;
                     }
                     §§goto(addr79);
                     §§push(§§pop().majorvilla);
                  }
               }
               return;
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,StoragePopupMediator.NAME);
            if(_loc3_)
            {
               §§goto(addr60);
            }
         }
         §§goto(addr60);
         §§push(this.component);
      }
      
      private function handleMarketSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(_loc4_)
         {
            §§push(this._gameConfigProxy);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               addr125:
               §§push(§§pop().marketPlaceMaintenance);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        _loc2_.selected = false;
                        if(!_loc3_)
                        {
                           facade.sendNotification(MiniLayerConstants.OPEN_MINI_MARKET_MAINTANCE);
                           addr143:
                           if(!(_loc3_ && Boolean(_loc2_)))
                           {
                              addr259:
                              addr87:
                              if(_loc2_.selected)
                              {
                                 if(!_loc3_)
                                 {
                                    §§push(this._gameConfigProxy);
                                 }
                              }
                              §§push(this.component);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 addr268:
                                 §§push(§§pop().majorvilla);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr280);
                                 }
                                 §§pop().selected = false;
                                 §§goto(addr278);
                              }
                              addr277:
                              addr278:
                              addr280:
                              if(§§pop().selected)
                              {
                                 if(_loc4_)
                                 {
                                    addr275:
                                    §§push(this.component);
                                 }
                              }
                              return;
                              §§push(§§pop().majorvilla);
                           }
                           facade.sendNotification(ApplicationNotificationConstants.OPEN_MARKETPLACE_PHP);
                           if(!_loc3_)
                           {
                              _loc2_.showBadge = false;
                              if(_loc4_ || _loc3_)
                              {
                                 §§push(this.component);
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    §§pop().cursor.selected = false;
                                    if(_loc4_)
                                    {
                                       addr173:
                                       §§push(this.component);
                                       if(_loc4_)
                                       {
                                          §§pop().ingameStore.selected = false;
                                          if(_loc3_)
                                          {
                                          }
                                          addr205:
                                          §§push(this.component);
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr268);
                                       }
                                       §§pop().friends.selected = false;
                                       if(_loc4_)
                                       {
                                          addr214:
                                          §§push(this.component);
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr277);
                                       }
                                       addr232:
                                       §§push(this.component);
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§pop().options.selected = false;
                                          if(_loc4_)
                                          {
                                             addr246:
                                             facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE_ALL);
                                             if(_loc3_)
                                             {
                                             }
                                             §§goto(addr275);
                                          }
                                       }
                                       §§goto(addr268);
                                    }
                                    §§push(this.component);
                                    if(!_loc3_)
                                    {
                                       §§pop().inventory.selected = false;
                                       if(!_loc3_)
                                       {
                                          addr191:
                                          §§push(this.component);
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§pop().market.selected = false;
                                             if(!_loc3_)
                                             {
                                                §§goto(addr205);
                                             }
                                             §§goto(addr214);
                                          }
                                       }
                                       §§goto(addr232);
                                    }
                                    §§goto(addr277);
                                 }
                                 addr218:
                                 §§push(§§pop().majorvilla);
                                 if(_loc4_)
                                 {
                                    §§push(false);
                                    if(_loc4_)
                                    {
                                       §§pop().selected = §§pop();
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§goto(addr232);
                                       }
                                       §§goto(addr275);
                                    }
                                 }
                                 §§goto(addr268);
                              }
                              §§goto(addr280);
                           }
                           §§goto(addr259);
                        }
                        §§goto(addr140);
                     }
                     addr121:
                     §§goto(addr259);
                  }
                  else
                  {
                     §§push(this._featureProxy);
                     if(!_loc3_)
                     {
                        §§push(§§pop().marketplaceFeatureUnlocked);
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           if(!§§pop())
                           {
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 return;
                              }
                              §§goto(addr246);
                           }
                           else
                           {
                              §§goto(addr87);
                           }
                           §§goto(addr259);
                        }
                        addr97:
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(_loc2_))
                           {
                           }
                           §§goto(addr275);
                        }
                        else
                        {
                           §§push(this._featureProxy);
                        }
                        §§goto(addr259);
                     }
                  }
                  §§push(§§pop().marketplaceFeatureUnlocked);
               }
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                     _loc2_.selected = false;
                     if(_loc4_)
                     {
                        addr140:
                        return;
                     }
                  }
                  else
                  {
                     §§goto(addr173);
                  }
                  §§goto(addr280);
               }
               else
               {
                  §§goto(addr143);
               }
            }
            §§push(§§pop().marketPlaceMaintenance);
            if(_loc4_)
            {
               §§goto(addr97);
            }
            §§goto(addr125);
         }
         _loc2_.selected = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            facade.sendNotification(MiniLayerConstants.OPEN_MINI_MARKET_MAINTANCE);
            if(!_loc3_)
            {
               §§goto(addr121);
            }
            else
            {
               §§goto(addr214);
            }
         }
         else
         {
            §§goto(addr191);
         }
         §§goto(addr218);
      }
      
      private function handleFriendsSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_.selected)
            {
               if(!_loc4_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_FRIENDBOOK_POPUP);
                  if(_loc4_)
                  {
                  }
               }
               addr53:
               §§push(this.component);
               if(!(_loc4_ && _loc3_))
               {
                  §§push(§§pop().majorvilla);
                  if(_loc3_)
                  {
                     if(§§pop().selected)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr86);
                  }
                  §§goto(addr84);
               }
               addr84:
               §§pop().selected = false;
               addr86:
               return;
               §§push(§§pop().majorvilla);
            }
            else
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,FriendPopupMediator.NAME);
               if(!_loc4_)
               {
                  §§goto(addr53);
               }
            }
         }
         §§goto(addr53);
         §§push(this.component);
      }
      
      private function handleMajorVillaSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(!_loc4_)
         {
            if(_loc2_.selected)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            else
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,CityTreasuryMediator.NAME);
            }
            §§goto(addr75);
         }
         if(!facade.hasMediator(CityTreasuryMediator.NAME))
         {
            if(_loc3_ || Boolean(this))
            {
               facade.sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY);
               if(_loc4_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr75);
         }
         addr75:
      }
      
      private function handleCursorSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ApplicationModeProxy = null;
         if(!_loc4_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:QuadToggleButton = param1.target as QuadToggleButton;
         if(_loc5_ || Boolean(_loc3_))
         {
            if(!_loc2_.selected)
            {
               if(_loc4_)
               {
               }
            }
            else
            {
               sendNotification(VirtualTaskNotificationInterest.MAINMENUE_CURSORSUBMENUE_OPENED);
            }
            §§goto(addr79);
         }
         sendNotification(VirtualTaskNotificationInterest.MAINMENUE_CURSORSUBMENUE_CLOSED);
         if(_loc5_)
         {
            _loc3_ = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
            if(!_loc4_)
            {
               _loc3_.mode = ApplicationModeProxy.MODE_NORMAL;
            }
         }
         addr79:
      }
      
      private function handleOptionsSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._soundProxy.playButtonClick();
            if(_loc3_)
            {
            }
            §§goto(addr91);
         }
         §§push(this.component);
         if(!_loc3_)
         {
            if(§§pop().options.selected)
            {
               if(_loc2_)
               {
                  sendNotification(VirtualTaskNotificationInterest.OPTIONS_MENU_EXPANDED);
                  if(!_loc3_)
                  {
                     §§push(this.component);
                     if(_loc3_)
                     {
                     }
                     addr77:
                     §§pop().viewmodes.selected = false;
                     addr76:
                     if(_loc2_ || _loc2_)
                     {
                        addr86:
                     }
                  }
               }
               addr74:
               §§goto(addr76);
               §§push(this.component);
            }
            else
            {
               sendNotification(VirtualTaskNotificationInterest.OPTIONS_MENU_COLLAPSED);
            }
            addr91:
            return;
         }
         §§push(§§pop().viewmodes);
         if(!(_loc3_ && _loc2_))
         {
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr86);
         }
         §§goto(addr77);
      }
      
      private function handleViewModeSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = null;
         if(!_loc5_)
         {
            §§push(this.component);
            if(!_loc5_)
            {
               §§push(§§pop().viewmodes);
               if(_loc4_)
               {
                  §§goto(addr222);
               }
               if(§§pop().selected == true)
               {
                  if(_loc5_ && Boolean(this))
                  {
                  }
                  var _loc3_:* = _loc2_;
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§push(ServerTagConstants.POLICE_DEPARTMENT);
                     if(_loc4_)
                     {
                        §§push(_loc3_);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(0);
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr163:
                                 §§push(1);
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    addr179:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.HOSPITAL);
                              if(_loc4_ || Boolean(param1))
                              {
                              }
                              addr174:
                              §§push(_loc3_);
                           }
                           addr184:
                           switch(§§pop())
                           {
                              case 0:
                              case 1:
                              case 2:
                                 sendNotification(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP,_loc2_);
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    addr188:
                                    §§push(this.component);
                                    if(!_loc5_)
                                    {
                                       addr213:
                                       §§push(§§pop().options);
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          addr217:
                                          if(§§pop())
                                          {
                                             if(!_loc5_)
                                             {
                                                §§push(this.component);
                                             }
                                          }
                                          break;
                                       }
                                       §§pop().selected = false;
                                       if(_loc4_)
                                       {
                                          §§goto(addr217);
                                       }
                                       break;
                                    }
                                    §§goto(addr213);
                                    §§push(§§pop().options);
                                 }
                                 break;
                              default:
                                 sendNotification(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP,ServerTagConstants.FIRE_DEPARTMENT);
                                 if(_loc4_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr188);
                                 }
                           }
                        }
                        addr175:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr184);
                     }
                     §§push(_loc3_);
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              §§goto(addr163);
                           }
                           §§goto(addr184);
                        }
                        else
                        {
                           §§goto(addr174);
                           §§push(ServerTagConstants.FIRE_DEPARTMENT);
                        }
                     }
                     §§goto(addr175);
                  }
                  addr77:
                  §§push(2);
                  if(_loc4_)
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr184);
                  addr77:
               }
               else
               {
                  sendNotification(ApplicationNotificationConstants.HIDE_HEATMAP);
               }
               addr222:
               if(!§§pop().inactive)
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     this._soundProxy.playButtonClick();
                     addr56:
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(this.component);
                        if(_loc4_)
                        {
                        }
                        addr58:
                        §§push(§§pop().viewmodes);
                     }
                     §§goto(addr58);
                     §§push(this.component);
                  }
               }
               return;
            }
            §§pop().determineShowViewModeGroup();
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§goto(addr56);
            }
            §§goto(addr77);
         }
         §§push(this._cookieProxy.userdata.lastViewedHeatMap);
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         _loc2_ = §§pop();
         §§goto(addr77);
      }
      
      private function handlePlayfieldSwitchSelectionChanged(param1:QuadButtonEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayfieldProxy = null;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.component);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop().playfieldSwitch);
               if(!_loc3_)
               {
                  §§goto(addr117);
               }
               §§goto(addr55);
            }
            addr55:
            if(§§pop().selected)
            {
               if(_loc3_)
               {
               }
               addr64:
               facade.sendNotification(ApplicationNotificationConstants.OPEN_WORLD_MAP,true);
               if(!_loc4_)
               {
                  addr77:
                  _loc2_ = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                  if(!_loc3_)
                  {
                     §§push(Boolean(_loc2_));
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr108:
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              addr111:
                              facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,WorldMapLayerMediator.NAME);
                           }
                        }
                     }
                     §§pop();
                     if(!_loc3_)
                     {
                        §§goto(addr108);
                        §§push(Boolean(_loc2_.playfieldDTO));
                     }
                     §§goto(addr111);
                  }
               }
               else
               {
                  addr71:
               }
            }
            else if(facade.hasMediator(WorldMapLayerMediator.NAME))
            {
               §§goto(addr77);
            }
            addr117:
            if(!§§pop().inactive)
            {
               if(_loc4_ || _loc3_)
               {
                  §§push(this.component);
               }
            }
            return;
            §§push(§§pop().playfieldSwitch);
         }
         this._soundProxy.playButtonClick();
         if(!_loc3_)
         {
            §§goto(addr64);
         }
         §§goto(addr71);
      }
      
      public function get inventoryElement() : Sprite
      {
         return this.component.inventorySparkleSprite;
      }
      
      private function setToolTip() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().ingameStore.toolTip = LocaUtils.getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.ingameStore"));
               if(_loc2_ || _loc2_)
               {
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§pop().friends.toolTip = LocaUtils.getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.friends"));
                     if(!_loc1_)
                     {
                        §§push(this.component);
                        if(_loc2_)
                        {
                           §§pop().inventory.toolTip = LocaUtils.getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.storage"));
                           if(!_loc1_)
                           {
                              §§push(this.component);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§pop().majorvilla.toolTip = LocaUtils.getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.payment"));
                                 if(_loc1_)
                                 {
                                 }
                              }
                              addr186:
                              §§push(§§pop().market);
                              if(_loc2_)
                              {
                                 addr251:
                                 §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.marketPlaceLevelLock",[this._featureProxy.marketplaceFeatureUnlockLevel]));
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§pop().toolTip = §§pop();
                                    if(_loc1_)
                                    {
                                    }
                                    addr230:
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                       addr234:
                                       §§push(§§pop().playfieldSwitch);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          addr243:
                                          if(§§pop().inactive)
                                          {
                                             if(_loc1_ && _loc1_)
                                             {
                                             }
                                             addr307:
                                             §§push(this.component);
                                             if(!_loc1_)
                                             {
                                                addr311:
                                                §§pop().cursor.toolTip = LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.cursor");
                                                if(_loc2_)
                                                {
                                                   §§push(this.component);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(this.component);
                                             if(_loc2_ || _loc2_)
                                             {
                                             }
                                          }
                                          addr321:
                                          §§pop().options.toolTip = LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.options");
                                       }
                                       §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.playfieldSwitch.inactive"));
                                       if(_loc2_ || Boolean(this))
                                       {
                                          §§pop().toolTip = §§pop();
                                          if(_loc2_ || _loc2_)
                                          {
                                             addr277:
                                          }
                                          §§goto(addr307);
                                       }
                                       else
                                       {
                                          addr292:
                                          §§pop().toolTip = §§pop();
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§goto(addr307);
                                          }
                                       }
                                    }
                                    §§goto(addr292);
                                    §§push(§§pop().playfieldSwitch);
                                    §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.playfieldSwitch"));
                                 }
                                 §§push(this.component);
                                 if(_loc1_)
                                 {
                                 }
                                 §§goto(addr311);
                              }
                              else
                              {
                                 addr218:
                                 §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.marketPlace"));
                              }
                              §§pop().toolTip = §§pop();
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§goto(addr230);
                              }
                              §§goto(addr251);
                           }
                           §§push(this.component);
                           if(_loc1_)
                           {
                           }
                           §§goto(addr234);
                        }
                        §§push(§§pop().playfieldSwitch);
                        if(_loc2_)
                        {
                           §§goto(addr234);
                        }
                        else
                        {
                           §§goto(addr230);
                        }
                     }
                     addr113:
                     §§push(this.component);
                     if(!_loc1_)
                     {
                        §§push(§§pop().viewmodes);
                        if(!_loc1_)
                        {
                           §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.viewmodes.inactive"));
                           if(!_loc1_)
                           {
                              §§pop().toolTip = §§pop();
                              if(_loc2_ || _loc1_)
                              {
                              }
                              addr152:
                              §§push(this._featureProxy.marketplaceFeatureUnlocked);
                              if(!(_loc1_ && _loc1_))
                              {
                                 addr169:
                                 if(!§§pop())
                                 {
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§push(this.component);
                                       if(_loc2_ || Boolean(this))
                                       {
                                          §§goto(addr186);
                                       }
                                       §§goto(addr321);
                                    }
                                    §§goto(addr251);
                                 }
                                 else
                                 {
                                    §§push(this.component);
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§goto(addr218);
                                       §§push(§§pop().market);
                                    }
                                 }
                                 §§goto(addr311);
                              }
                              §§goto(addr243);
                           }
                           §§goto(addr277);
                        }
                        else
                        {
                           addr140:
                           §§push(LocaUtils.getString("rcl.tooltips.menubar","rcl.tooltips.menubar.viewmodes"));
                        }
                        §§pop().toolTip = §§pop();
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§goto(addr152);
                        }
                        §§goto(addr277);
                     }
                     §§goto(addr230);
                  }
               }
            }
            §§push(§§pop().viewmodes);
            if(!_loc1_)
            {
               §§push(§§pop().inactive);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        §§goto(addr113);
                     }
                     §§goto(addr307);
                  }
                  else
                  {
                     §§push(this.component);
                     if(!_loc1_)
                     {
                        §§push(§§pop().viewmodes);
                     }
                  }
                  §§goto(addr234);
               }
               §§goto(addr169);
            }
            §§goto(addr140);
         }
      }
      
      public function kill() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.component.visible = false;
            if(!_loc2_)
            {
               this._dead = true;
            }
         }
      }
      
      public function visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!this._dead)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr30);
         }
         this.component.visible = param1;
         addr30:
      }
   }
}

