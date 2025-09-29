package net.bigpoint.cityrama.view.miniLayer.components
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProductionCancelMinilayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ProductionCancelMinilayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "ProductionCancelMinilayerMediator";
      }
      
      private var _pfoVo:ProductionFieldObjectVo;
      
      public function ProductionCancelMinilayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.onRegister();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr47);
         }
         this.setLayerData();
         if(!(_loc2_ && Boolean(this)))
         {
            this.addListener();
         }
         addr47:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  addr63:
                  §§pop().addEventListener(QueryMiniLayer.DENY_CLICKED,this.handleClose);
                  addr61:
               }
               addr59:
               §§goto(addr61);
               §§push(this.component);
            }
            §§push(QueryMiniLayer.CONFIRM_CLICKED);
            if(!_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.onConfirm);
               if(!_loc1_)
               {
                  §§goto(addr59);
               }
            }
            §§goto(addr63);
         }
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.productioncancel","rcl.miniLayer.productioncancel.title");
            if(!_loc3_)
            {
               _loc1_.layerText = LocaUtils.getString("rcl.miniLayer.productioncancel","rcl.miniLayer.productioncancel.flavour");
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.productioncancel","rcl.miniLayer.productioncancel.buttonOk");
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr91);
         }
         _loc1_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.productioncancel","rcl.miniLayer.productioncancel.buttonAbort");
         if(!(_loc3_ && Boolean(this)))
         {
            this.component.data = _loc1_;
         }
         addr91:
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
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr41);
               }
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         addr41:
      }
      
      private function onConfirm(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && _loc3_))
            {
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_CANCEL_PRODUCTION,this._pfoVo);
               if(_loc3_)
               {
               }
            }
            this.handleClose();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.removeListener();
            if(_loc1_)
            {
            }
            §§goto(addr27);
         }
         super.onRemove();
         addr27:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr85);
            }
            §§goto(addr64);
         }
         §§push(this.component);
         if(!(_loc2_ && _loc2_))
         {
            addr64:
            §§push(QueryMiniLayer.CONFIRM_CLICKED);
            if(_loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.onConfirm);
               if(_loc1_ || Boolean(this))
               {
                  addr80:
                  §§push(this.component);
                  §§push(QueryMiniLayer.DENY_CLICKED);
               }
               §§goto(addr85);
            }
            §§pop().removeEventListener(§§pop(),this.handleClose);
            addr85:
            return;
         }
         §§goto(addr80);
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 is ProductionFieldObjectVo)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr27);
         }
         this._pfoVo = ProductionFieldObjectVo(param1);
         addr27:
      }
   }
}

