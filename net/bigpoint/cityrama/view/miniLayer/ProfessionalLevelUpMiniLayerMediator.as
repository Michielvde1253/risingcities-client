package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.professionals.ProfessionalLevelUpLayerVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ProfessionalLevelUpMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProfessionalLevelUpMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ProfessionalLevelUpMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         NAME = "ProfessionalLevelUpMiniLayerMediator";
      }
      
      private var _data:ProfessionalLevelUpLayerVo;
      
      public function ProfessionalLevelUpMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests();
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr68:
                  §§pop().addEventListener(ProfessionalLevelUpMiniLayer.EVENT_DECLINE,this.decline);
                  addr66:
               }
               addr64:
               §§goto(addr66);
               §§push(this.component);
            }
            §§push(ProfessionalLevelUpMiniLayer.EVENT_ACCEPT);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.accept);
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr68);
         }
      }
      
      private function accept(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§goto(addr46);
         }
         §§push(false);
         if(!_loc4_)
         {
            §§goto(addr45);
         }
         addr46:
         §§push(this._data.possibleSpecialisations.length == 0);
         if(_loc3_)
         {
            if(!§§pop())
            {
               §§push(true);
               if(_loc3_)
               {
                  addr45:
                  §§push(§§pop());
               }
            }
         }
         var _loc2_:* = §§pop();
         if(_loc3_)
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PROFESSIONAL_LEVEL_UP,{
               "id":this._data.profId,
               "accept":_loc2_
            });
            if(_loc3_)
            {
               this.finalCall(param1);
            }
         }
      }
      
      private function decline(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PROFESSIONAL_LEVEL_UP,{
               "id":this._data.profId,
               "accept":false
            });
            if(_loc2_)
            {
            }
            §§goto(addr39);
         }
         this.finalCall(param1);
         addr39:
      }
      
      private function finalCall(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1)
            {
               if(_loc3_)
               {
                  §§push(param1.type == ProfessionalLevelUpMiniLayer.EVENT_ACCEPT);
                  if(_loc3_)
                  {
                     if(!§§pop())
                     {
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§pop();
                           if(_loc3_ || _loc2_)
                           {
                           }
                           §§goto(addr131);
                        }
                     }
                  }
                  addr54:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
                        if(_loc3_)
                        {
                        }
                        addr120:
                        this.component.removeEventListener(ProfessionalLevelUpMiniLayer.EVENT_DECLINE,this.decline);
                        addr118:
                        if(_loc3_)
                        {
                           facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
                        }
                        §§goto(addr131);
                     }
                  }
               }
               §§goto(addr54);
               §§push(param1.type == ProfessionalLevelUpMiniLayer.EVENT_DECLINE);
            }
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr131);
            }
            §§goto(addr118);
         }
         §§push(this.component);
         if(_loc3_ || Boolean(this))
         {
            §§push(ProfessionalLevelUpMiniLayer.EVENT_ACCEPT);
            if(_loc3_ || _loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.accept);
               if(_loc3_)
               {
                  §§goto(addr118);
               }
               addr131:
               return;
            }
         }
         §§goto(addr120);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.handleNotification(param1);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1 as ProfessionalLevelUpLayerVo;
            if(!(_loc3_ && _loc3_))
            {
               this.component.data = this._data;
            }
         }
      }
      
      private function get component() : ProfessionalLevelUpMiniLayer
      {
         return super.viewComponent as ProfessionalLevelUpMiniLayer;
      }
   }
}

