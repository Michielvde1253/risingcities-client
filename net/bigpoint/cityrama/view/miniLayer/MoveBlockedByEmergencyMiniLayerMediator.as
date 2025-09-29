package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MoveBlockedByEmergencyMiniLayerMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "MoveBlockedByEmergencyMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "MoveBlockedByEmergencyMiniLayerMediator";
      }
      
      public function MoveBlockedByEmergencyMiniLayerMediator(param1:String, param2:Object)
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
         if(_loc2_)
         {
            super.onRegister();
            if(_loc2_)
            {
               this.setLayerData();
               if(!(_loc1_ && _loc2_))
               {
                  this.addListener();
               }
            }
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(_loc2_ || _loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_)
               {
               }
               §§goto(addr51);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().addEventListener(QueryMiniLayer.ACCEPT_CLICKED,this.handleClose);
         addr51:
         this.component;
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1)
            {
               if(!_loc3_)
               {
                  param1.stopPropagation();
                  if(_loc2_)
                  {
                  }
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_ACCEPT);
         if(_loc3_)
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.moveBlockedByEmergency","rcl.miniLayer.moveBlockedByEmergency.title.capital");
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         _loc1_.layerText = LocaUtils.getString("rcl.miniLayer.moveBlockedByEmergency","rcl.miniLayer.moveBlockedByEmergency.flavourText");
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.acceptBtnLabel = LocaUtils.getString("rcl.miniLayer.moveBlockedByEmergency","rcl.miniLayer.moveBlockedByEmergency.button.capital");
            if(!_loc2_)
            {
               §§goto(addr65);
            }
         }
         addr65:
         this.component.data = _loc1_;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!_loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(QueryMiniLayer.ACCEPT_CLICKED,this.handleClose);
         }
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
   }
}

