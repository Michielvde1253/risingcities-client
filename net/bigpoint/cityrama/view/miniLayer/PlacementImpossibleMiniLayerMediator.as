package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flashx.textLayout.conversion.TextConverter;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.PlacementImpossibleMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PlacementImpossibleMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "PlacementImpossibleMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "PlacementImpossibleMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      private var _hasEnoughPermissions:Boolean;
      
      public function PlacementImpossibleMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         if(!(_loc3_ && Boolean(this)))
         {
            addr49:
            §§push(this.component);
            if(_loc4_ || Boolean(param1))
            {
               §§pop().acceptNoPlacement.addEventListener(MouseEvent.CLICK,this.handleButtonClick);
               §§goto(addr80);
            }
            §§pop().addEventListener(Event.CLOSE,this.finalCall);
            §§goto(addr80);
         }
         addr80:
         if(!_loc3_)
         {
            §§push(this.component);
         }
      }
      
      private function finalCall(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleButtonClick(null);
         }
      }
      
      private function setFlavourText() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._hasEnoughPermissions)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     §§push(§§pop().flavourText);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop().textFlow = TextConverter.importToFlow(ResourceManager.getInstance().getString(String("rcl.miniLayer.placement"),String("rcl.miniLayer.placement.flavour.money")),TextConverter.TEXT_FIELD_HTML_FORMAT);
                        if(_loc1_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr91);
                  }
                  §§goto(addr77);
               }
            }
            else
            {
               §§push(this.component);
            }
            addr77:
            §§pop().textFlow = TextConverter.importToFlow(ResourceManager.getInstance().getString(String("rcl.miniLayer.placement"),String("rcl.miniLayer.placement.flavour.permission")),TextConverter.TEXT_FIELD_HTML_FORMAT);
            addr91:
            return;
            §§push(§§pop().flavourText);
         }
         §§goto(addr91);
      }
      
      private function handleButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(_loc2_ || _loc2_)
            {
               §§push(this.component);
               if(!_loc3_)
               {
                  §§pop().removeEventListener(Event.CLOSE,this.finalCall);
                  if(_loc2_)
                  {
                     §§push(this.component);
                  }
               }
               §§pop().acceptNoPlacement.removeEventListener(MouseEvent.CLICK,this.handleButtonClick);
               if(!(_loc3_ && Boolean(this)))
               {
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         this.resetMode();
         addr80:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr42);
         }
         this.component.acceptNoPlacement.removeEventListener(MouseEvent.CLICK,this.handleButtonClick);
         if(_loc2_)
         {
            §§goto(addr42);
         }
         addr42:
         this.resetMode();
      }
      
      private function resetMode() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mode = ApplicationModeProxy.MODE_NORMAL;
         }
      }
      
      public function get component() : PlacementImpossibleMiniLayer
      {
         return super.viewComponent as PlacementImpossibleMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._hasEnoughPermissions = param1 as Boolean;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr29);
         }
         this.setFlavourText();
         addr29:
      }
   }
}

