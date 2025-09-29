package net.bigpoint.cityrama.view.bonusDay
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDayActivatedLayer;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BonusDayActivatedLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "BonusDayActivatedLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || BonusDayActivatedLayerMediator)
      {
         NAME = "BonusDayActivatedLayerMediator";
      }
      
      public function BonusDayActivatedLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 is TimerBarComponentVo)
            {
               if(_loc2_)
               {
                  this.component.data = param1 as TimerBarComponentVo;
               }
            }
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
         if(!_loc1_)
         {
            this.removeListeners();
         }
      }
      
      private function addListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.component.addEventListener(Event.CLOSE,this.finalCall);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.component.removeEventListener(Event.CLOSE,this.finalCall);
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      public function get component() : BonusDayActivatedLayer
      {
         return super.viewComponent as BonusDayActivatedLayer;
      }
   }
}

