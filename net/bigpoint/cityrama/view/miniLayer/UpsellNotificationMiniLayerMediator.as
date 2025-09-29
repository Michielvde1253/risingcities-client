package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackUpsellingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentUpsellDTO;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.upselling.ui.UpsellNotificationMinilayer;
   import net.bigpoint.cityrama.view.upselling.vo.UpsellingNotificationLayerVo;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UpsellNotificationMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "UpsellNotificationMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "UpsellNotificationMiniLayerMediator";
      }
      
      private var _data:UpsellingNotificationLayerVo;
      
      public function UpsellNotificationMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.component.data = this._data = param1 as UpsellingNotificationLayerVo;
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.addListeners();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.removeListeners();
         }
      }
      
      private function addListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().addEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_ || _loc1_)
               {
                  §§push(this.component);
                  if(_loc1_ && _loc1_)
                  {
                  }
                  addr74:
                  §§pop().addEventListener(Event.CANCEL,this.cancelHandler);
                  §§goto(addr79);
               }
            }
            §§pop().addEventListener(Event.OPEN,this.openHandler);
            if(_loc1_)
            {
            }
            addr79:
            return;
         }
         §§goto(addr74);
         §§push(this.component);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            addr63:
            §§pop().removeEventListener(Event.CANCEL,this.cancelHandler);
            §§goto(addr68);
         }
         §§push(this.component);
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().removeEventListener(Event.OPEN,this.openHandler);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this.component);
            }
            addr68:
            return;
         }
         §§goto(addr63);
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      public function get component() : UpsellNotificationMinilayer
      {
         return super.viewComponent as UpsellNotificationMinilayer;
      }
      
      private function openHandler(param1:Event) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:ConfigPaymentPackUpsellingDTO = null;
         var _loc2_:Object = new Object();
         var _loc3_:PlayerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         var _loc4_:PlayerPaymentUpsellDTO = _loc3_.player.playerPaymentPackInfo.upsellPaymentPack;
         for each(_loc5_ in this._data.packConfig.upsellPackages)
         {
            if(_loc5_.category == _loc4_.type)
            {
               if(!_loc8_)
               {
                  _loc2_.itemKey = _loc5_.key;
               }
            }
         }
         if(_loc9_ || Boolean(this))
         {
            _loc2_.category = this._data.oldPaymentCall.category;
            if(!_loc8_)
            {
               _loc2_.deeplink = true;
               if(_loc9_ || Boolean(_loc3_))
               {
                  _loc2_.ignoreUpsell = true;
                  if(_loc9_ || Boolean(param1))
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,_loc2_);
                     if(_loc9_ || Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr128);
               }
            }
         }
         this.finalCall();
         addr128:
      }
      
      private function cancelHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._data.oldPaymentCall.ignoreUpsell = true;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr51);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,this._data.oldPaymentCall);
         if(!_loc2_)
         {
            this.finalCall();
         }
         addr51:
      }
   }
}

