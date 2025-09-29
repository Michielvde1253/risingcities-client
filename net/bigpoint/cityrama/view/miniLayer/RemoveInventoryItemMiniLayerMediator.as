package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryListItemVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RemoveInventoryItemMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "RemoveInventoryItemMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "RemoveInventoryItemMiniLayerMediator";
      }
      
      private var _data:PlayfieldItemInventoryListItemVo;
      
      public function RemoveInventoryItemMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRegister();
            if(!(_loc1_ && _loc2_))
            {
               this.setLayerData();
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr48);
         }
         this.addListener();
         addr48:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               §§goto(addr75);
            }
            addr72:
            §§pop().addEventListener(QueryMiniLayer.DENY_CLICKED,this.handleClose);
            §§goto(addr75);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§push(QueryMiniLayer.CONFIRM_CLICKED);
            if(_loc1_ || _loc2_)
            {
               §§pop().addEventListener(§§pop(),this.onConfirm);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
               }
               addr75:
               return;
            }
         }
         §§goto(addr72);
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.inventory","rcl.miniLayer.inventory.title.capital");
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr74);
         }
         _loc1_.layerText = LocaUtils.getString("rcl.miniLayer.inventory","rcl.miniLayer.inventory.flavour.specifics");
         if(!_loc3_)
         {
            _loc1_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.inventory","rcl.miniLayer.inventory.buttonOk");
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr74);
            }
            addr74:
            _loc1_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.inventory","rcl.miniLayer.inventory.buttonAbort");
            if(_loc2_)
            {
               addr82:
               this.component.data = _loc1_;
            }
            return;
         }
         §§goto(addr82);
      }
      
      private function onConfirm(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc2_ || _loc3_)
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(!_loc3_)
               {
                  §§push(this._data);
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this._data);
                        }
                     }
                  }
                  if(§§pop().item.itemId != -1)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_REMOVE_ITEM_FROM_INVENTORY,{
               "itemId":this._data.item.itemId,
               "bagId":this._data.configBagId
            });
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr97);
         }
         this.handleClose();
         addr97:
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(param1)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         param1.stopPropagation();
         if(!(_loc2_ && Boolean(this)))
         {
            if(param1.type == QueryMiniLayer.DENY_CLICKED)
            {
               if(!(_loc2_ && _loc3_))
               {
                  StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         addr66:
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.removeListener();
            if(_loc2_)
            {
               super.onRemove();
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
            if(!(_loc1_ && _loc2_))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr68:
                  §§pop().removeEventListener(QueryMiniLayer.DENY_CLICKED,this.handleClose);
               }
               §§goto(addr71);
            }
            §§push(QueryMiniLayer.CONFIRM_CLICKED);
            if(_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.onConfirm);
               if(_loc2_)
               {
               }
               addr71:
               return;
            }
         }
         §§goto(addr68);
         §§push(this.component);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 is PlayfieldItemInventoryListItemVo)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr39);
         }
         this._data = param1 as PlayfieldItemInventoryListItemVo;
         addr39:
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
   }
}

