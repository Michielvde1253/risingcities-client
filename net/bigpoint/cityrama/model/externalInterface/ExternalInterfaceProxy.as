package net.bigpoint.cityrama.model.externalInterface
{
   import flash.display.StageDisplayState;
   import flash.external.ExternalInterface;
   import flash.system.Security;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LayoutProxy;
   import net.bigpoint.cityrama.model.friends.FriendsProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.mainMenu.MainMenuMediator;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ExternalInterfaceProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ExternalInterfaceProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ExternalInterfaceProxy";
      }
      
      private var _friendProxy:FriendsProxy;
      
      public function ExternalInterfaceProxy(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            Security.allowDomain("*");
            if(_loc2_ || Boolean(this))
            {
               if(ExternalInterface.available)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     ExternalInterface.addCallback("jsCallbackPlaySound",this.playSound);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        ExternalInterface.addCallback("jsCallbackOpenTab",this.openTab);
                        if(!_loc1_)
                        {
                           ExternalInterface.addCallback("jsCallbackPmsRead",this.allMessagesRead);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     ExternalInterface.addCallback("jsCallbackOpenTreasury",this.openTreasury);
                     if(_loc1_ && Boolean(this))
                     {
                     }
                     §§goto(addr108);
                  }
               }
            }
            ExternalInterface.addCallback("jsCallbackMouseWheel",this.mouseWheel);
            if(_loc1_)
            {
            }
            §§goto(addr108);
         }
         this._friendProxy = FriendsProxy(facade.retrieveProxy(FriendsProxy.NAME));
         addr108:
      }
      
      private function mouseWheel(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(param1 > 0)
            {
               if(!_loc3_)
               {
                  sendNotification(OptionsMenuNavigationConstants.TOGGLE_ZOOM_IN);
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            else
            {
               sendNotification(OptionsMenuNavigationConstants.TOGGLE_ZOOM_OUT);
            }
            §§goto(addr48);
         }
         addr48:
      }
      
      private function openTreasury() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY);
         }
      }
      
      public function playSound(param1:String) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc3_:* = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr74);
         }
         §§push(0);
         if(_loc4_ || Boolean(_loc2_))
         {
         }
         addr74:
         if("buttonClick" !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_.playButtonClick();
               if(!(_loc5_ && Boolean(this)))
               {
                  break;
               }
         }
      }
      
      public function openTab(param1:String) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:LayoutProxy = null;
         var _loc3_:MainMenuMediator = null;
         var _loc4_:* = param1;
         if(_loc6_)
         {
            §§push("friends");
            if(_loc6_)
            {
               addr165:
               §§push(_loc4_);
               if(_loc6_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(_loc5_)
                        {
                           addr174:
                        }
                     }
                     §§goto(addr179);
                  }
                  else
                  {
                     §§push("invite");
                     if(_loc6_ || Boolean(_loc3_))
                     {
                     }
                     addr164:
                     §§push(_loc4_);
                  }
               }
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               §§goto(addr179);
            }
            §§push(_loc4_);
            if(_loc6_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(1);
                     if(_loc5_)
                     {
                        §§goto(addr174);
                     }
                  }
                  §§goto(addr179);
               }
               else
               {
                  §§goto(addr164);
                  §§push("close");
               }
            }
            §§goto(addr165);
         }
         §§push(2);
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            §§goto(addr174);
         }
         addr179:
         switch(§§pop())
         {
            case 0:
            case 1:
               facade.sendNotification(ApplicationNotificationConstants.OPEN_FRIENDBOOK_POPUP,param1);
               if(_loc5_ && Boolean(_loc3_))
               {
               }
               break;
            case 2:
               _loc2_ = facade.retrieveProxy(LayoutProxy.NAME) as LayoutProxy;
               if(!(_loc5_ && Boolean(param1)))
               {
                  if(_loc2_.inFullScreenBeforeOpenFriendBook)
                  {
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        if(_loc2_.displayState != StageDisplayState.FULL_SCREEN)
                        {
                           if(_loc6_)
                           {
                           }
                        }
                     }
                     _loc2_.changeDisplayState();
                  }
               }
               _loc3_ = facade.retrieveMediator(MainMenuMediator.NAME) as MainMenuMediator;
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§push(_loc3_.component);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop().friends);
                     if(!_loc5_)
                     {
                        if(§§pop().selected)
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        addr113:
                        break;
                     }
                     addr111:
                     §§pop().selected = false;
                     §§goto(addr113);
                  }
                  addr110:
                  §§goto(addr111);
                  §§push(§§pop().friends);
               }
               §§goto(addr110);
               §§push(_loc3_.component);
         }
      }
      
      public function openMessagingPHP() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(ExternalInterface.available)
            {
               if(_loc2_)
               {
                  ExternalInterface.call("showPms");
               }
            }
         }
      }
      
      public function updateInbox() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(ExternalInterface.available)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr29);
         }
         ExternalInterface.call("updateInbox");
         addr29:
      }
      
      public function updateMarket() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(ExternalInterface.available)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  ExternalInterface.call("updateShop");
               }
            }
         }
      }
      
      private function allMessagesRead() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this._friendProxy.newMessages = false;
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr42);
         }
         sendNotification(ApplicationNotificationConstants.ALL_MESSAGES_READ);
         addr42:
      }
      
      public function cinemaVideoAvailable() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(ExternalInterface.available)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  return ExternalInterface.call("cinemaCheck");
               }
            }
         }
         return false;
      }
      
      public function openExternalCinema() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(ExternalInterface.available)
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            §§goto(addr28);
         }
         ExternalInterface.call("cinemaShow");
         addr28:
      }
      
      public function closeExternalCinema() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(ExternalInterface.available)
            {
               if(!_loc1_)
               {
                  ExternalInterface.call("cinemaHide");
               }
            }
         }
      }
   }
}

