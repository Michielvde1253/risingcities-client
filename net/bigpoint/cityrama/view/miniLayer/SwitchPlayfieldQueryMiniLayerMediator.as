package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SwitchPlayfieldQueryMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "SwitchPlayfieldQueryMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "SwitchPlayfieldQueryMiniLayerMediator";
      }
      
      private var _targetPlayfieldId:uint;
      
      public function SwitchPlayfieldQueryMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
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
            if(_loc2_ || Boolean(this))
            {
               sendNotification(VirtualTaskNotificationInterest.PLAYFIELDSWITCH_MINILAYER_OPENED);
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr61);
         }
         this.setLayerData();
         if(_loc2_ || _loc1_)
         {
            this.addListener();
         }
         addr61:
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(_loc2_)
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.title.capital");
            if(_loc2_ || _loc3_)
            {
               _loc1_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.acceptButton.capital");
               if(!_loc3_)
               {
                  _loc1_.confirmBtnTooltip = LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.acceptButton.tooltip");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr99);
               }
            }
         }
         _loc1_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.denyButton.capital");
         if(!_loc3_)
         {
            _loc1_.denyBtnTooltip = LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.denyButton.tooltip");
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         _loc1_.layerText = HorizionSettingsVo.getMinilayerText(HorizionSettingsVo.playfieldIdToGfxId(this._targetPlayfieldId));
         if(_loc2_ || _loc2_)
         {
            addr95:
            this.component.data = _loc1_;
            §§goto(addr99);
         }
         addr99:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || _loc2_)
            {
               §§push(QueryMiniLayer.CONFIRM_CLICKED);
               if(_loc2_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.handlePlayfieldSwitch);
                  addr69:
                  if(_loc2_)
                  {
                     §§push(this.component);
                     if(!_loc1_)
                     {
                        §§push(QueryMiniLayer.DENY_CLICKED);
                     }
                  }
                  §§push(this.component);
               }
               §§pop().addEventListener(§§pop(),this.handleClose);
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr69);
               }
            }
            §§pop().addEventListener(Event.CLOSE,this.handleClose);
         }
      }
      
      private function handlePlayfieldSwitch(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr44);
         }
         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SWITCH_PLAYFIELD,this._targetPlayfieldId);
         if(_loc2_)
         {
            §§goto(addr44);
         }
         addr44:
         sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,NAME);
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            §§goto(addr25);
         }
         sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,NAME);
         addr25:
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
               sendNotification(VirtualTaskNotificationInterest.PLAYFIELDSWITCH_MINILAYER_CLOSED);
               if(_loc2_)
               {
                  super.onRemove();
               }
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               addr69:
               §§push(QueryMiniLayer.CONFIRM_CLICKED);
               if(_loc2_ || _loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handlePlayfieldSwitch);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr79:
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.handleClose);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr79);
               }
               §§goto(addr86);
            }
            §§goto(addr81);
         }
         §§push(this.component);
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr69);
            §§push(QueryMiniLayer.DENY_CLICKED);
         }
         addr81:
         §§pop().removeEventListener(Event.CLOSE,this.handleClose);
         addr86:
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(param1 is uint)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr31);
         }
         this._targetPlayfieldId = param1 as uint;
         addr31:
      }
   }
}

