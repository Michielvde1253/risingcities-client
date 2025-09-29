package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.core.IFlexDisplayObject;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.miniLayer.MiniLayerProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.*;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UpgradeQueryMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "UpgradeQueryMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "UpgradeQueryMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      private var _billboardObjVo:BillboardObjectVo;
      
      private var _parentViewComponent:IFlexDisplayObject;
      
      public function UpgradeQueryMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(!_loc3_)
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            }
         }
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MiniLayerProxy = facade.retrieveProxy(MiniLayerProxy.NAME) as MiniLayerProxy;
         if(_loc3_ || Boolean(_loc1_))
         {
            this.component.setData(_loc1_.getUpgradeVo(this._billboardObjVo));
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().confirmUpgrade.addEventListener(MouseEvent.CLICK,this.handleConfirm);
               if(_loc2_)
               {
               }
               §§goto(addr75);
            }
            addr70:
            §§pop().addEventListener(Event.CLOSE,this.handleClose);
            §§goto(addr75);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§pop().denyUpgrade.addEventListener(MouseEvent.CLICK,this.handleAbort);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this.component);
            }
            addr75:
            return;
         }
         §§goto(addr70);
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.finalCall();
         }
      }
      
      private function handleAbort(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr27);
         }
         this.finalCall();
         addr27:
      }
      
      private function handleConfirm(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(_loc2_)
            {
               if(this._billboardObjVo.isHarvestReady)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr75:
                  sendNotification(ApplicationNotificationConstants.CELEBRATING_CITIZEN,this._billboardObjVo);
                  §§goto(addr81);
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.UPGRADE_BILLBOARD_BUILDING,this._billboardObjVo);
            addr50:
            if(_loc2_ || Boolean(param1))
            {
               this.finalCall(true);
               if(_loc3_)
               {
               }
               addr81:
               return;
            }
            §§goto(addr75);
         }
         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{
            "vo":this._billboardObjVo,
            "silent":true
         });
         if(_loc2_)
         {
            §§goto(addr50);
         }
         §§goto(addr75);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§pop().confirmUpgrade.removeEventListener(MouseEvent.CLICK,this.handleConfirm);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr65:
                  §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr79);
            }
            §§pop().denyUpgrade.removeEventListener(MouseEvent.CLICK,this.handleAbort);
            if(!_loc2_)
            {
               §§goto(addr65);
               §§push(this.component);
            }
            §§goto(addr79);
         }
         super.onRemove();
         addr79:
      }
      
      private function finalCall(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.component);
            if(!(_loc3_ && Boolean(this)))
            {
               §§pop().confirmUpgrade.removeEventListener(MouseEvent.CLICK,this.handleConfirm);
               addr61:
               if(!_loc3_)
               {
                  §§push(this.component);
               }
               if(param1)
               {
                  if(_loc2_ || _loc2_)
                  {
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE_ALL);
                     if(_loc2_)
                     {
                     }
                  }
                  addr76:
               }
               else
               {
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
               }
            }
            §§pop().denyUpgrade.removeEventListener(MouseEvent.CLICK,this.handleAbort);
            if(!_loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr76);
         }
      }
      
      public function get component() : UpgradeQueryMiniLayer
      {
         return super.viewComponent as UpgradeQueryMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(param1.billboardVo is BillboardObjectVo)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._billboardObjVo = BillboardObjectVo(param1.billboardVo);
                  if(_loc2_ || Boolean(param1))
                  {
                  }
                  addr84:
                  this.addListener();
               }
               if(param1.viewComponent)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               addr75:
               this.setLayerData();
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr84);
               }
            }
            return;
         }
         this._parentViewComponent = param1.viewComponent;
         if(!_loc3_)
         {
            §§goto(addr75);
         }
         §§goto(addr84);
      }
   }
}

