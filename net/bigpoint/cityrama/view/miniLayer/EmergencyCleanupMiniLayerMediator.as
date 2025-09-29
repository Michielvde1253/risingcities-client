package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyCleanupMiniLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.EmergencyCleanupMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyCleanupMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "EmergencyCleanupMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "EmergencyCleanupMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      private var _playerResourceProxy:PlayerResourceProxy;
      
      private var _cleanupVo:EmergencyCleanupMiniLayerVo;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      public function EmergencyCleanupMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         this.component.addEventListener(Event.CLOSE,this.handleClose);
         addr41:
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRegister();
            if(_loc2_ || _loc1_)
            {
               this.setupListeners();
               if(!(_loc1_ && _loc1_))
               {
                  this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                  if(_loc1_ && _loc2_)
                  {
                  }
                  §§goto(addr93);
               }
            }
         }
         this._playerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(!_loc1_)
         {
            this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr93);
            }
         }
         addr93:
         sendNotification(VirtualTaskNotificationInterest.BUILDING_REPAIR_LAYER_OPENED);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§push(EmergencyCleanupMiniLayer.OK);
               if(!_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.handleOkClick);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr47);
               }
               §§goto(addr44);
            }
            addr42:
            addr44:
            §§pop().addEventListener(§§pop(),this.handleRcClick);
            addr47:
            return;
            §§push(EmergencyCleanupMiniLayer.RC);
         }
         §§goto(addr42);
         §§push(this.component);
      }
      
      private function handleOkClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._playfieldObjectsProxy.getBillboardById(this._cleanupVo.damagedBuildingId).billboardObjectVo.userInteractionLocked = true;
            if(!(_loc2_ && _loc2_))
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REPAIR_BUILDING,{
                  "bid":this._cleanupVo.damagedBuildingId,
                  "rc":false
               });
               if(_loc2_)
               {
               }
            }
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(_loc2_)
            {
            }
            §§goto(addr70);
         }
         this.handleClose(new Event("CLOSE"));
         addr70:
      }
      
      private function handleRcClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(this._playerResourceProxy.realCurrency < this._cleanupVo.instantRCCosts)
            {
               if(_loc2_)
               {
               }
               §§goto(addr97);
            }
            else
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(!_loc3_)
               {
                  addr56:
                  this._playfieldObjectsProxy.getBillboardById(this._cleanupVo.damagedBuildingId).billboardObjectVo.userInteractionLocked = true;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr97);
               }
            }
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REPAIR_BUILDING,{
               "bid":this._cleanupVo.damagedBuildingId,
               "rc":true
            });
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr97);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         if(_loc3_ && _loc3_)
         {
            §§goto(addr56);
         }
         addr97:
         this.handleClose(new Event("CLOSE"));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(param1 is EmergencyCleanupMiniLayerVo)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._cleanupVo = param1 as EmergencyCleanupMiniLayerVo;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               this.component.setData(param1 as EmergencyCleanupMiniLayerVo);
            }
         }
      }
      
      public function get component() : EmergencyCleanupMiniLayer
      {
         return super.viewComponent as EmergencyCleanupMiniLayer;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(_loc2_)
            {
               sendNotification(VirtualTaskNotificationInterest.BUILDING_REPAIR_LAYER_CLOSED);
               if(_loc1_)
               {
               }
            }
            §§goto(addr40);
         }
         this.component.removeEventListener(Event.CLOSE,this.handleClose);
         addr40:
      }
   }
}

