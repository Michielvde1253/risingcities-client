package net.bigpoint.cityrama.view.cinema
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cinema.CinemaProxy;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaLayerVo;
   import net.bigpoint.cityrama.model.externalInterface.ExternalInterfaceProxy;
   import net.bigpoint.cityrama.view.cinema.ui.CinemaLayer;
   import net.bigpoint.cityrama.view.cinema.ui.CinemaVideoAvailableComponent;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CinemaLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CinemaLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "CinemaLayerMediator";
      }
      
      private var _cP:CinemaProxy;
      
      public function CinemaLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(NAME,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         this.setupListener();
         addr26:
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.component);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               §§goto(addr50);
            }
            §§goto(addr45);
         }
         addr45:
         §§pop().addEventListener(CinemaVideoAvailableComponent.EVENT_PLAY_CLICKED,this.handlePlayVideo);
         addr50:
         this.component;
      }
      
      private function handlePlayVideo(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            param1.stopPropagation();
         }
         var _loc2_:ExternalInterfaceProxy = facade.retrieveProxy(ExternalInterfaceProxy.NAME) as ExternalInterfaceProxy;
         if(_loc4_)
         {
            _loc2_.openExternalCinema();
            if(!_loc3_)
            {
               this.handleClose();
            }
         }
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.CINEMA_DATA_CHANGED,ApplicationNotificationConstants.CINEMA_MAINTENANCE_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = false;
         var _loc3_:* = param1.getName();
         if(_loc4_ || Boolean(this))
         {
            §§push(ApplicationNotificationConstants.CINEMA_DATA_CHANGED);
            if(!_loc5_)
            {
               §§push(_loc3_);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr107);
               }
               §§goto(addr106);
            }
            addr106:
            if(§§pop() === §§pop())
            {
               addr107:
               if(§§pop() === §§pop())
               {
                  if(_loc5_ && Boolean(this))
                  {
                  }
                  §§goto(addr115);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.CINEMA_MAINTENANCE_CHANGED);
               }
               §§push(1);
               if(!_loc5_)
               {
                  addr110:
               }
               §§goto(addr115);
            }
            else
            {
               §§push(2);
            }
            addr115:
            switch(§§pop())
            {
               case 0:
                  this.setData(this.cinemaProxy.cinemaLayerVo);
                  if(_loc4_)
                  {
                  }
                  break;
               case 1:
                  §§push(Boolean(param1.getBody()));
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(_loc2_);
                     }
                     break;
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        this.handleClose();
                        if(_loc5_)
                        {
                        }
                        break;
                     }
                  }
            }
            return;
            §§push(_loc3_);
         }
         §§push(0);
         if(!_loc4_)
         {
            §§goto(addr110);
         }
         §§goto(addr115);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.onRemove();
            if(!_loc2_)
            {
               this.removeListener();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(CinemaVideoAvailableComponent.EVENT_PLAY_CLICKED,this.handlePlayVideo);
         }
      }
      
      private function get component() : CinemaLayer
      {
         return super.viewComponent as CinemaLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(param1 is CinemaLayerVo)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr40);
         }
         this.component.data = param1 as CinemaLayerVo;
         addr40:
      }
      
      private function get cinemaProxy() : CinemaProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._cP);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc1_)
                  {
                     this._cP = facade.retrieveProxy(CinemaProxy.NAME) as CinemaProxy;
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         this._cP;
         return §§pop();
      }
   }
}

