package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaRewardMiniLayerVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.CinemaRewardMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CinemaRewardMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CinemaRewardMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "CinemaRewardMiniLayerMediator";
      }
      
      public function CinemaRewardMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(NAME,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.onRegister();
            if(!(_loc1_ && Boolean(this)))
            {
               this.addListener();
            }
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!_loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(CinemaRewardMiniLayer.EVENT_WATCH_MORE,this.handleWatchMore);
         }
      }
      
      private function handleWatchMore(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc3_ || Boolean(param1))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CINEMA_LAYER);
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr50);
            }
         }
         this.handleClose();
         addr50:
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(!_loc1_)
            {
               this.removeListener();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.component.removeEventListener(Event.CLOSE,this.handleClose);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 is CinemaRewardMiniLayerVo)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr27);
         }
         this.component.data = CinemaRewardMiniLayerVo(param1);
         addr27:
      }
      
      private function get component() : CinemaRewardMiniLayer
      {
         return super.viewComponent as CinemaRewardMiniLayer;
      }
   }
}

