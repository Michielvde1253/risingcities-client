package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.miniLayer.EmergencyMiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyRehireProfessionalMiniLayerVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.EmergencyRehireProfessionalMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyRehireProfessionalMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "EmergencyRehireProfessionalMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "EmergencyRehireProfessionalMiniLayerMediator";
      }
      
      private var _rehireVo:EmergencyRehireProfessionalMiniLayerVo;
      
      public function EmergencyRehireProfessionalMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super(param1,param2);
         }
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.onRegister();
            if(!_loc1_)
            {
               this.setupListeners();
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr47);
            }
         }
         sendNotification(ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE,ServerResConst.RESOURCE_EDUCATIONPOINTS);
         addr47:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_)
               {
               }
               addr68:
               this.component.addEventListener(EmergencyRehireProfessionalMiniLayer.DEXTRO,this.handleDextroClick);
               addr71:
               return;
               addr64:
               addr66:
            }
            addr55:
            §§push(EmergencyRehireProfessionalMiniLayer.EP);
            if(!_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleOkClick);
               if(_loc2_)
               {
                  §§goto(addr64);
               }
               §§goto(addr71);
            }
            §§goto(addr68);
         }
         §§push(this.component);
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr55);
         }
         §§goto(addr66);
      }
      
      private function handleOkClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(_loc2_ || _loc2_)
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PROFESSIONAL_RENEW,{
                  "pid":this._rehireVo.profId,
                  "dextro":false
               });
               if(_loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         this.handleClose();
         addr53:
      }
      
      private function handleDextroClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!this._rehireVo.hasEnoughDextro)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"cat":ServerTagConstants.GOOD_DEXTRO});
                  if(_loc2_ && _loc2_)
                  {
                     addr73:
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PROFESSIONAL_RENEW,{
                        "pid":this._rehireVo.profId,
                        "dextro":true
                     });
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
            else
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.DEXTRO_SPEND);
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr73);
               }
            }
            §§goto(addr86);
         }
         addr86:
         this.handleClose();
         addr88:
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 is EmergencyRehireProfessionalMiniLayerVo)
            {
               if(!_loc2_)
               {
                  this._rehireVo = param1 as EmergencyRehireProfessionalMiniLayerVo;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr42);
         }
         this.component.setData(param1 as EmergencyRehireProfessionalMiniLayerVo);
         addr42:
      }
      
      public function get component() : EmergencyRehireProfessionalMiniLayer
      {
         return super.viewComponent as EmergencyRehireProfessionalMiniLayer;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc1_ || _loc2_)
            {
            }
            addr81:
            this.component.removeEventListener(EmergencyRehireProfessionalMiniLayer.DEXTRO,this.handleDextroClick);
            return;
            addr77:
            addr79:
         }
         §§push(this.component);
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().removeEventListener(Event.CLOSE,this.handleClose);
            if(_loc1_ || _loc2_)
            {
               §§push(this.component);
               if(!_loc2_)
               {
                  §§push(EmergencyRehireProfessionalMiniLayer.EP);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().removeEventListener(§§pop(),this.handleOkClick);
                     if(!_loc2_)
                     {
                        §§goto(addr77);
                     }
                  }
                  §§goto(addr81);
               }
            }
            §§goto(addr81);
         }
         §§goto(addr79);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
            if(_loc3_)
            {
               §§goto(addr63);
            }
            addr63:
            §§push(_loc2_);
            if(_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(0);
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr72);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr72:
            switch(§§pop())
            {
               case 0:
               case 1:
                  this.setLayerData();
                  if(!_loc4_)
                  {
                     break;
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_)
         {
         }
         §§goto(addr72);
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:EmergencyMiniLayerProxy = facade.retrieveProxy(EmergencyMiniLayerProxy.NAME) as EmergencyMiniLayerProxy;
         if(_loc3_)
         {
            this.setData(_loc1_.getEmergencyRehireProfessionalVo(this._rehireVo.profId));
         }
      }
   }
}

