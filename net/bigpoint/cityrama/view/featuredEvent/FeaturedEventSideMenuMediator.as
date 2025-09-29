package net.bigpoint.cityrama.view.featuredEvent
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedLayerTabProxy;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedEventSideMenuVo;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedRunningEventVo;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventSideMenu;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventTooltip;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FeaturedEventSideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FeaturedEventSideMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "FeaturedEventSideMenuMediator";
      }
      
      private var _data:FeaturedEventSideMenuVo;
      
      private var _fEP:FeaturedEventProxy;
      
      private var _tiP:TimerProxy;
      
      private var _lSP:LocalStorageProxy;
      
      public function FeaturedEventSideMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.onRegister();
            if(!(_loc1_ && _loc1_))
            {
               this.setupListener();
               if(_loc2_ || Boolean(this))
               {
               }
            }
            this.updateComponent();
         }
      }
      
      private function updateComponent() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.getData();
            if(_loc1_)
            {
            }
            §§goto(addr21);
         }
         this.setVisibility();
         addr21:
      }
      
      private function getData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._data = this.featuredEventProxy.featuredEventSideMenuVo;
         }
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               addr74:
               §§push(FeaturedEventSideMenu.CLICK_INFO);
               if(_loc1_ || _loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.handleClick);
                  if(!_loc2_)
                  {
                     §§push(this.component);
                     if(_loc1_ || _loc2_)
                     {
                     }
                     addr72:
                     §§push(FeaturedEventSideMenu.HIDE_INFO);
                  }
               }
               §§pop().addEventListener(§§pop(),this.handleHide);
            }
            §§push(FeaturedEventSideMenu.SHOW_INFO);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleShow);
               if(_loc1_)
               {
                  §§goto(addr72);
                  §§push(this.component);
               }
            }
            §§goto(addr74);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.TIMESTAMP_SET,ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED,ApplicationNotificationConstants.USERLEVEL_CHANGED,ApplicationNotificationConstants.CITY_WHEEL_DATA_CHANGED,ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(ApplicationNotificationConstants.TIMESTAMP_SET);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(!_loc3_)
                        {
                           addr205:
                        }
                     }
                     else
                     {
                        addr110:
                        §§push(1);
                        if(_loc4_)
                        {
                           addr166:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§goto(addr110);
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.USERLEVEL_CHANGED);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(_loc2_);
                                 if(!_loc4_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(ApplicationNotificationConstants.CITY_WHEEL_DATA_CHANGED);
                                       if(_loc3_ || Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                                 addr196:
                                 if(§§pop() !== §§pop())
                                 {
                                    §§push(6);
                                 }
                              }
                           }
                           addr197:
                           §§push(5);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§goto(addr205);
                           }
                        }
                     }
                     addr176:
                     §§push(_loc2_);
                     if(!_loc4_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(4);
                              if(_loc3_)
                              {
                                 addr192:
                              }
                           }
                        }
                        else
                        {
                           addr195:
                           §§push(ApplicationNotificationConstants.SHOW_GUI);
                           §§push(_loc2_);
                        }
                        §§goto(addr197);
                     }
                     §§goto(addr196);
                  }
                  §§goto(addr210);
               }
               addr150:
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && _loc2_))
                  {
                     §§push(3);
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr166);
                     }
                     else
                     {
                        §§goto(addr192);
                     }
                  }
                  §§goto(addr210);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr176);
                  }
                  §§goto(addr195);
               }
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               §§goto(addr150);
            }
            §§goto(addr196);
         }
         §§push(2);
         if(_loc4_ && _loc2_)
         {
         }
         addr210:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
               this.updateComponent();
               if(!_loc4_)
               {
                  break;
               }
               addr32:
               this.setVisibility();
               if(_loc4_)
               {
               }
               break;
            case 5:
               if(param1.getBody() != true)
               {
                  this.component.includeInLayout = _loc2_ = false;
                  this.component.visible = _loc2_;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  break;
               }
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr32);
               }
               §§goto(addr32);
         }
      }
      
      private function setVisibility() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§push(this.component.visible = this._data.showSideMenu());
               if(_loc3_)
               {
                  §§pop().includeInLayout = §§pop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr53);
               }
               §§goto(addr52);
            }
            addr49:
            addr52:
            §§pop().showNewIcon = §§pop();
            addr53:
            return;
            §§push(this._data.showNew);
         }
         §§goto(addr49);
         §§push(this.component);
      }
      
      private function handleHide(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1)
            {
               if(_loc3_ || _loc2_)
               {
                  param1.stopPropagation();
                  if(_loc3_)
                  {
                  }
               }
            }
            this.component.menuContainer.removeAllElements();
         }
      }
      
      private function handleShow(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            param1.stopPropagation();
         }
         var _loc2_:FeaturedEventTooltip = new FeaturedEventTooltip();
         if(_loc3_)
         {
            this._data.currentTimeStamp = this.timerProxy.currentTimeStamp;
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.data = this._data;
               if(_loc3_)
               {
               }
            }
            this.component.menuContainer.addElement(_loc2_);
         }
      }
      
      private function handleClick(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            this.handleHide();
            if(!_loc3_)
            {
               §§push(this._data);
               if(!_loc3_)
               {
                  if(§§pop().showNew)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(this._data);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§pop().showNew = false;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           addr59:
                           §§push(this.localStorageProxy);
                           if(!(_loc3_ && Boolean(_loc2_)))
                           {
                              §§pop().userdata.seenFeaturedEvents.push(this._data.currentRunningEventType + this._data.timerVo.startTime);
                              if(_loc4_)
                              {
                              }
                           }
                           addr90:
                           §§pop().flush();
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     addr88:
                     §§goto(addr90);
                     §§push(this.localStorageProxy);
                  }
                  §§push(this._data);
               }
               if(!§§pop())
               {
               }
               §§goto(addr175);
            }
            var _loc2_:* = this._data.currentRunningEventType;
            if(!_loc3_)
            {
               §§push(FeaturedRunningEventVo.FEATURED_WHEEL);
               if(_loc4_)
               {
                  §§push(_loc2_);
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr173);
                     }
                     else
                     {
                        §§push(FeaturedRunningEventVo.FEATURED_MYSTERY);
                     }
                     §§goto(addr160);
                  }
                  §§goto(addr159);
               }
               addr159:
               if(§§pop() === §§pop())
               {
                  addr160:
                  §§push(1);
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  §§goto(addr173);
               }
               else
               {
                  §§push(2);
               }
               addr173:
               switch(§§pop())
               {
                  case 0:
                     sendNotification(ApplicationNotificationConstants.OPEN_FEATURED_LAYER,FeaturedLayerTabProxy.CITYWHEEL_TAB_INDEX);
                     if(_loc4_)
                     {
                        break;
                     }
                     addr116:
                     break;
                  case 1:
                     sendNotification(ApplicationNotificationConstants.OPEN_FEATURED_LAYER,FeaturedLayerTabProxy.MYSTERY_TAB_INDEX);
                     if(!_loc3_)
                     {
                        §§goto(addr116);
                     }
               }
               addr175:
               return;
               §§push(_loc2_);
            }
            §§push(0);
            if(_loc4_ || Boolean(param1))
            {
            }
            §§goto(addr173);
         }
         this.component.showNewIcon = this._data.showNew;
         if(!_loc3_)
         {
            §§goto(addr59);
         }
         §§goto(addr88);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.removeListener();
            if(_loc2_ || _loc1_)
            {
               super.onRemove();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§push(FeaturedEventSideMenu.CLICK_INFO);
               if(!_loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleClick);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this.component);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     addr85:
                     §§pop().removeEventListener(FeaturedEventSideMenu.SHOW_INFO,this.handleShow);
                     addr88:
                     return;
                     addr83:
                  }
               }
               addr71:
               §§pop().removeEventListener(§§pop(),this.handleHide);
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr88);
            }
            §§push(FeaturedEventSideMenu.HIDE_INFO);
            if(_loc2_)
            {
               §§goto(addr71);
            }
            §§goto(addr85);
         }
         §§goto(addr83);
         §§push(this.component);
      }
      
      public function get component() : FeaturedEventSideMenu
      {
         return super.viewComponent as FeaturedEventSideMenu;
      }
      
      private function get featuredEventProxy() : FeaturedEventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._fEP);
            if(!(_loc1_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._fEP);
            }
            return §§pop();
         }
         this._fEP = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
         §§goto(addr43);
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._tiP);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr42:
               §§push(this._tiP);
            }
            return §§pop();
         }
         this._tiP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§goto(addr42);
      }
      
      private function get localStorageProxy() : LocalStorageProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._lSP);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._lSP = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._lSP;
         return §§pop();
      }
   }
}

