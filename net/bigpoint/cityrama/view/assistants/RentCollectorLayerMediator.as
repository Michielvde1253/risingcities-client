package net.bigpoint.cityrama.view.assistants
{
   import flash.events.Event;
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.assistants.AssistViewProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorLayer;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorOffersItemRenderer;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RentCollectorLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "RentCollectorLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "RentCollectorLayerMediator";
      }
      
      private var _viewProxy:AssistViewProxy;
      
      public function RentCollectorLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
               this._viewProxy = facade.retrieveProxy(AssistViewProxy.NAME) as AssistViewProxy;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.addListener();
               }
            }
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc1_ || _loc2_)
                  {
                     addr95:
                     §§push(RentCollectorOffersItemRenderer.EVENT_PAYMENT);
                     if(_loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleOpenPayment);
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(_loc2_)
                           {
                           }
                        }
                        addr91:
                        §§push(this.component);
                     }
                     §§pop().addEventListener(§§pop(),this.handlePurchase);
                  }
                  §§push(RentCollectorOffersItemRenderer.EVENT_TREASURY);
                  if(!_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleOpenTreasury);
                     if(_loc1_ || Boolean(this))
                     {
                        §§goto(addr91);
                     }
                  }
                  §§goto(addr95);
               }
            }
            §§goto(addr95);
            §§push(RentCollectorOffersItemRenderer.EVENT_PURCHASE);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.removeListener();
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr27);
         }
         super.onRemove();
         addr27:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc1_ && _loc1_))
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  addr76:
                  §§push(RentCollectorOffersItemRenderer.EVENT_TREASURY);
                  if(_loc2_ || _loc2_)
                  {
                     §§pop().removeEventListener(§§pop(),this.handleOpenTreasury);
                     §§goto(addr109);
                  }
                  §§goto(addr106);
               }
            }
            §§push(RentCollectorOffersItemRenderer.EVENT_PAYMENT);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().removeEventListener(§§pop(),this.handleOpenPayment);
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr102);
            }
            addr106:
            §§pop().removeEventListener(§§pop(),this.handlePurchase);
            addr109:
            if(_loc2_ || _loc2_)
            {
               addr102:
               §§push(this.component);
               §§push(RentCollectorOffersItemRenderer.EVENT_PURCHASE);
            }
            return;
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§goto(addr76);
         }
         §§goto(addr102);
      }
      
      private function handleOpenPayment(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            param1.stopPropagation();
            if(_loc5_ || Boolean(param1))
            {
            }
            §§goto(addr29);
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
         addr29:
         var _loc2_:Boolean = false;
         var _loc3_:* = "";
         if(_loc5_)
         {
            §§goto(addr105);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,{
            "category":CityTreasuryProxy.PAYMENT_CATEGORY_EXTERNAL,
            "itemKey":_loc3_,
            "deeplink":_loc2_
         });
         addr105:
         if(param1.target is RentCollectorOffersItemRenderer)
         {
            if(_loc5_ || _loc2_)
            {
               §§push(RentCollectorOffersItemRenderer(param1.target).externalPackKey);
               if(_loc5_ || _loc2_)
               {
                  if(§§pop() != "")
                  {
                     if(_loc5_)
                     {
                        §§push(RentCollectorOffersItemRenderer(param1.target).externalPackKey);
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr90:
                        _loc3_ = §§pop();
                        if(_loc5_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr90);
               §§push(§§pop());
            }
         }
      }
      
      private function handleOpenTreasury(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         }
         addr39:
      }
      
      private function handlePurchase(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
               if(param1.target is RentCollectorOffersItemRenderer)
               {
                  if(_loc3_)
                  {
                  }
                  StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
                  addr42:
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr73);
               }
               §§goto(addr71);
            }
            §§goto(addr60);
         }
         if(RentCollectorOffersItemRenderer(param1.target).assistConfigId != -1)
         {
            if(_loc2_)
            {
               §§goto(addr42);
            }
            addr60:
            facade.sendNotification(ApplicationNotificationConstants.BUY_ASSIST,RentCollectorOffersItemRenderer(param1.target).assistConfigId);
            if(_loc2_)
            {
               addr71:
               this.handleClose();
               §§goto(addr73);
            }
            addr73:
            return;
         }
         §§goto(addr71);
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr72);
         }
         §§push(0);
         if(_loc4_ || Boolean(this))
         {
         }
         addr72:
         if(ApplicationNotificationConstants.REALCURRENCY_CHANGED !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.setData(this._viewProxy.rentCollectorOffers);
               if(_loc4_ || Boolean(param1))
               {
                  break;
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(param1 is ArrayCollection)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.component.data = param1 as ArrayCollection;
               }
            }
         }
      }
      
      public function get component() : RentCollectorLayer
      {
         return super.viewComponent as RentCollectorLayer;
      }
   }
}

