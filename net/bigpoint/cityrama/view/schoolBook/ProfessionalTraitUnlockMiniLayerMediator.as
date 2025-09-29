package net.bigpoint.cityrama.view.schoolBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.schoolBook.ui.ProfessionalTraitUnlockMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProfessionalTraitUnlockMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ProfessionalLevelUpMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "ProfessionalLevelUpMiniLayerMediator";
      }
      
      private var _data:ProfessionalTraitUnlockMiniLayerVo;
      
      public function ProfessionalTraitUnlockMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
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
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().addEventListener(ProfessionalTraitUnlockMiniLayer.EVENT_ACCEPT,this.handleAccept);
               if(_loc1_)
               {
               }
               §§goto(addr40);
            }
            §§goto(addr35);
         }
         addr35:
         §§pop().addEventListener(Event.CLOSE,this.finalCall);
         addr40:
         this.component;
      }
      
      private function handleAccept(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(!_loc3_)
            {
               this.finalCall();
            }
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.component);
            if(_loc3_ || Boolean(param1))
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr71);
            }
            §§goto(addr53);
         }
         addr53:
         §§pop().removeEventListener(ProfessionalTraitUnlockMiniLayer.EVENT_ACCEPT,this.finalCall);
         if(_loc3_ || _loc3_)
         {
            sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
         addr71:
         this.component;
      }
      
      private function get component() : ProfessionalTraitUnlockMiniLayer
      {
         return super.viewComponent as ProfessionalTraitUnlockMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._data = param1 as ProfessionalTraitUnlockMiniLayerVo;
            if(!_loc2_)
            {
               this.component.data = this._data;
            }
         }
      }
   }
}

