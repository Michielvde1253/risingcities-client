package net.bigpoint.cityrama.view.assistants
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.assistants.AssistViewProxy;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorActivatedVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorActivatedLayer;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RentCollectorActivatedLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "RentCollectorActivatedLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "RentCollectorActivatedLayerMediator";
      }
      
      private var _assiViewProxy:AssistViewProxy;
      
      public function RentCollectorActivatedLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRegister();
            if(_loc1_)
            {
            }
            §§goto(addr43);
         }
         this._assiViewProxy = facade.retrieveProxy(AssistViewProxy.NAME) as AssistViewProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            this.addListener();
         }
         addr43:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr51);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().addEventListener(RentCollectorActivatedLayer.EVENT_MORE_OFFER,this.handleMoreOffer);
         addr51:
         this.component;
      }
      
      private function handleMoreOffer(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            param1.stopPropagation();
            if(!(_loc2_ && _loc2_))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(_loc3_)
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_LAYER);
               }
            }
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
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr51);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().removeEventListener(RentCollectorActivatedLayer.EVENT_MORE_OFFER,this.handleMoreOffer);
         addr51:
         this.component;
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 is RentCollectorActivatedVo)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr28);
         }
         this.component.data = param1 as RentCollectorActivatedVo;
         addr28:
      }
      
      public function get component() : RentCollectorActivatedLayer
      {
         return super.viewComponent as RentCollectorActivatedLayer;
      }
   }
}

