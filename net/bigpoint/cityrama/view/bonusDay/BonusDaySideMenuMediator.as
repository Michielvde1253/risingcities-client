package net.bigpoint.cityrama.view.bonusDay
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.bonusDay.vo.BonusDaySideMenuVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.ServerEventTypeConst;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.CityImprovementProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDayInfoComponent;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDaySideMenu;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BonusDaySideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "BonusDaySideMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "BonusDaySideMenuMediator";
      }
      
      private var _data:BonusDaySideMenuVo;
      
      private var _tiP:TimerProxy;
      
      public function BonusDaySideMenuMediator(param1:Object)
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
               this.setupListener();
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr42);
         }
         this.updateComponent();
         addr42:
      }
      
      private function updateComponent() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.getData();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr27);
         }
         this.setVisibility();
         addr27:
      }
      
      private function getData() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:ImprovementVo = null;
         var _loc4_:ConfigEventDTO = null;
         var _loc1_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc2_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
         if(_loc8_)
         {
            this._data = null;
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               if(_loc2_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY))
               {
                  if(_loc7_ && Boolean(_loc2_))
                  {
                  }
               }
               else
               {
                  for each(_loc4_ in _loc1_.listOfRunningGlobalEvents)
                  {
                     if(_loc4_.eventType != ServerEventTypeConst.BONUSDAY)
                     {
                        continue;
                     }
                     if(_loc8_ || Boolean(_loc1_))
                     {
                        this._data = new BonusDaySideMenuVo();
                        if(_loc8_)
                        {
                           §§push(this._data);
                           if(_loc8_)
                           {
                              §§push(_loc4_.availabilityTimeStart);
                              if(!_loc7_)
                              {
                                 §§pop().startTime = §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(this._data);
                                    if(!(_loc7_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc4_.totalAvailabilityTime);
                                    }
                                 }
                              }
                              §§pop().duration = §§pop();
                              if(_loc7_ && Boolean(this))
                              {
                              }
                           }
                           addr194:
                           §§pop().bonusDayActivated = false;
                        }
                        break;
                     }
                     §§goto(addr194);
                     §§push(this._data);
                  }
               }
               §§goto(addr201);
            }
            this._data = new BonusDaySideMenuVo();
         }
         _loc3_ = _loc2_.getImprovement(ServerTagConstants.CLIENT_BONUS_DAY);
         if(!_loc7_)
         {
            §§push(this._data);
            if(_loc8_)
            {
               §§push(_loc3_.startTime);
               if(_loc8_ || Boolean(_loc2_))
               {
                  §§pop().startTime = §§pop();
                  if(_loc8_)
                  {
                     §§push(this._data);
                     if(_loc7_ && Boolean(_loc2_))
                     {
                     }
                     addr121:
                     §§pop().bonusDayActivated = true;
                  }
               }
               addr111:
               §§pop().duration = §§pop();
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§goto(addr121);
                  §§push(this._data);
               }
            }
            §§push(_loc3_.expirationTime);
            if(_loc8_)
            {
               §§push(§§pop() - _loc3_.startTime);
            }
            §§goto(addr111);
         }
         addr201:
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§push(BonusDaySideMenu.CLICK_INFO);
               if(!_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.handleClick);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr72);
               }
               §§goto(addr69);
            }
            addr67:
            addr69:
            §§pop().addEventListener(§§pop(),this.handleHide);
            addr72:
            return;
            §§push(BonusDaySideMenu.HIDE_INFO);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§push(BonusDaySideMenu.SHOW_INFO);
            if(_loc1_ || Boolean(this))
            {
               §§pop().addEventListener(§§pop(),this.handleShow);
               if(_loc1_ || _loc1_)
               {
                  §§push(this.component);
               }
               §§goto(addr72);
            }
            §§goto(addr69);
         }
         §§goto(addr67);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.TIMESTAMP_SET,ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED,ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.CITY_IMPROVEMENTS_UPDATED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.TIMESTAMP_SET);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr167);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
               }
               §§goto(addr102);
            }
            §§push(_loc2_);
            if(_loc3_ || _loc2_)
            {
               addr102:
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(1);
                     if(_loc4_ && Boolean(param1))
                     {
                        addr162:
                     }
                  }
                  else
                  {
                     addr151:
                     §§push(2);
                     if(_loc3_)
                     {
                     }
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.CITY_IMPROVEMENTS_UPDATED);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(_loc2_);
                     if(_loc3_ || _loc3_)
                     {
                        addr136:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr151);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.SHOW_GUI);
                        }
                     }
                     §§goto(addr158);
                  }
                  addr158:
                  if(§§pop() !== _loc2_)
                  {
                     §§push(4);
                  }
                  §§goto(addr167);
               }
               §§goto(addr167);
            }
            §§goto(addr136);
         }
         §§push(3);
         if(!_loc4_)
         {
            §§goto(addr162);
         }
         addr167:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
               this.updateComponent();
               if(_loc3_)
               {
                  break;
               }
               addr50:
               break;
               addr36:
               break;
            case 3:
               if(param1.getBody() != true)
               {
                  this.component.visible = this.component.includeInLayout = false;
                  if(_loc4_)
                  {
                  }
                  break;
               }
               if(_loc3_ || Boolean(this))
               {
                  this.setVisibility();
                  if(_loc4_)
                  {
                  }
                  break;
               }
               §§goto(addr36);
               §§goto(addr50);
         }
      }
      
      private function setVisibility() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this._data)
            {
               addr101:
               if(!(_loc2_ && _loc3_))
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     addr106:
                     §§push(this.component);
                     if(_loc3_)
                     {
                        §§push(true);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                              var _loc1_:* = §§pop();
                              addr109:
                              if(!_loc2_)
                              {
                                 §§pop().visible = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc3_)
                                    {
                                       if(_loc3_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr113);
                                       }
                                       §§goto(addr112);
                                    }
                                    §§goto(addr111);
                                 }
                                 addr110:
                                 addr111:
                                 addr112:
                                 §§pop().includeInLayout = §§pop();
                                 addr113:
                                 return;
                                 §§push(_loc1_);
                              }
                              §§pop().visible = §§pop();
                              §§goto(addr110);
                           }
                           addr108:
                           _loc1_ = §§pop();
                           §§goto(addr109);
                        }
                        addr107:
                        §§goto(addr108);
                        §§push(§§pop());
                     }
                     §§goto(addr107);
                     §§push(false);
                  }
               }
               §§goto(addr113);
            }
            else
            {
               §§push(this.component);
            }
            addr104:
            §§goto(addr106);
            §§push(this.component);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§push(this._data.bonusDayActivated);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().setData(§§pop());
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr101);
               }
            }
            §§goto(addr113);
         }
         else
         {
            §§goto(addr104);
         }
      }
      
      private function handleHide(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1)
            {
               if(!_loc2_)
               {
                  param1.stopPropagation();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr28);
               }
            }
         }
         this.component.menuContainer.removeAllElements();
         addr28:
      }
      
      private function handleShow(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            param1.stopPropagation();
         }
         var _loc2_:BonusDayInfoComponent = new BonusDayInfoComponent();
         if(_loc3_ || Boolean(_loc2_))
         {
            this._data.currentTimeStamp = this.timerProxy.currentTimeStamp;
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.data = this._data;
               if(_loc3_ || _loc3_)
               {
                  this.component.menuContainer.addElement(_loc2_);
               }
            }
         }
      }
      
      private function handleClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleHide();
            if(_loc2_)
            {
            }
            addr69:
            return;
            addr64:
         }
         §§push(this._data);
         if(_loc3_)
         {
            if(§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
                  §§push(this._data);
               }
            }
            §§goto(addr69);
         }
         if(§§pop().bonusDayActivated)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_BONUS_DAY_ACTIVATED_LAYER,true);
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         else
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY);
         }
         §§goto(addr69);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.removeListener();
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         super.onRemove();
         addr27:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               addr74:
               §§push(BonusDaySideMenu.CLICK_INFO);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleClick);
                  addr70:
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(this.component);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr72:
                     §§push(BonusDaySideMenu.SHOW_INFO);
                  }
                  §§goto(addr72);
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.handleShow);
            }
            §§push(BonusDaySideMenu.HIDE_INFO);
            if(!_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.handleHide);
               if(_loc1_)
               {
                  §§goto(addr70);
               }
            }
            §§goto(addr74);
         }
      }
      
      public function get component() : BonusDaySideMenu
      {
         return super.viewComponent as BonusDaySideMenu;
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._tiP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc1_)
                  {
                     this._tiP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  }
               }
            }
            §§goto(addr40);
         }
         addr40:
         this._tiP;
         return §§pop();
      }
   }
}

