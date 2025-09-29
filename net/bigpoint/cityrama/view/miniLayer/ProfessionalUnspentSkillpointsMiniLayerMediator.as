package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ProfessionalUnspentSkillpointsMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProfessionalUnspentSkillpointsMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ProfessionalUnspentSkillpointsMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "ProfessionalUnspentSkillpointsMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      public function ProfessionalUnspentSkillpointsMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr42);
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         addr42:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || _loc2_)
            {
               §§pop().acceptButton.addEventListener(MouseEvent.CLICK,this.handleButtonClick);
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr52);
            }
            §§goto(addr47);
         }
         addr47:
         §§pop().addEventListener(Event.CLOSE,this.finalCall);
         addr52:
         this.component;
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(this.component);
               }
            }
            §§pop().acceptButton.removeEventListener(MouseEvent.CLICK,this.handleButtonClick);
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr72);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         addr72:
      }
      
      private function handleButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(_loc3_ || Boolean(this))
            {
               this.finalCall();
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.onRemove();
            if(_loc1_)
            {
            }
            §§goto(addr39);
         }
         this.component.acceptButton.removeEventListener(MouseEvent.CLICK,this.handleButtonClick);
         addr39:
      }
      
      public function get component() : ProfessionalUnspentSkillpointsMiniLayer
      {
         return super.viewComponent as ProfessionalUnspentSkillpointsMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
      }
   }
}

