package net.bigpoint.cityrama.view.citysquare
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquareSideMenu;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquareSideMenuTooltip;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitySquareSideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "CitySquareSideMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         NAME = "CitySquareSideMenuMediator";
      }
      
      private var _sideMenuTooltip:CitySquareSideMenuTooltip;
      
      private var _evP:EventProxy;
      
      public function CitySquareSideMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.onRegister();
            if(!(_loc1_ && Boolean(this)))
            {
               this.setupListener();
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr48);
         }
         this.setVisibility();
         addr48:
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               addr65:
               §§push(CitySquareSideMenu.CLICK_INFO);
               if(!_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleClick);
                  if(_loc1_)
                  {
                  }
                  addr61:
                  §§push(this.component);
                  §§push(CitySquareSideMenu.HIDE_INFO);
               }
               §§pop().addEventListener(§§pop(),this.handleHide);
               §§goto(addr68);
            }
            addr47:
            §§push(CitySquareSideMenu.SHOW_INFO);
            if(!_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleShow);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr61);
               }
               addr68:
               return;
            }
            §§goto(addr65);
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§goto(addr47);
         }
         §§goto(addr61);
      }
      
      private function handleHide(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopPropagation();
            if(!_loc2_)
            {
               this.component.menuContainer.removeAllElements();
            }
         }
      }
      
      private function handleShow(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               if(!this._sideMenuTooltip)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr42:
               this.component.menuContainer.addElement(this._sideMenuTooltip);
            }
            this._sideMenuTooltip = new CitySquareSideMenuTooltip();
            if(_loc2_)
            {
               §§goto(addr42);
            }
         }
      }
      
      private function handleClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc3_)
            {
               this.component.menuContainer.removeAllElements();
               if(_loc3_)
               {
               }
            }
            sendNotification(ApplicationNotificationConstants.CITYSQUARE_CLICKED);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.EVENTS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(_loc4_)
         {
            §§goto(addr47);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr47:
         if(ApplicationNotificationConstants.EVENTS_CHANGED !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.setVisibility();
               if(_loc4_)
               {
               }
         }
      }
      
      private function setVisibility() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.component.includeInLayout = this.component.visible = this.showSideMenu();
         }
      }
      
      private function showSideMenu() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.eventProxy.currentRunningEventID != 0)
            {
               if(_loc1_ || Boolean(this))
               {
                  §§push(true);
                  if(_loc1_ || _loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr44);
            }
         }
         addr44:
         false;
         return §§pop();
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.removeListener();
            if(_loc1_ || _loc2_)
            {
               super.onRemove();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               addr74:
               §§push(CitySquareSideMenu.CLICK_INFO);
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().removeEventListener(§§pop(),this.handleClick);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr70:
                  §§push(this.component);
                  §§push(CitySquareSideMenu.HIDE_INFO);
               }
               §§pop().removeEventListener(§§pop(),this.handleHide);
               §§goto(addr77);
            }
            addr56:
            §§push(CitySquareSideMenu.SHOW_INFO);
            if(_loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.handleShow);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr70);
               }
               addr77:
               return;
            }
            §§goto(addr74);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§goto(addr56);
         }
         §§goto(addr70);
      }
      
      public function get component() : CitySquareSideMenu
      {
         return super.viewComponent as CitySquareSideMenu;
      }
      
      private function get eventProxy() : EventProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._evP);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr47:
               §§push(this._evP);
            }
            return §§pop();
         }
         this._evP = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         §§goto(addr47);
      }
   }
}

