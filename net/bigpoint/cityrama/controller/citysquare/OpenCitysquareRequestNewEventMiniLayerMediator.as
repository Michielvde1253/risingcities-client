package net.bigpoint.cityrama.controller.citysquare
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class OpenCitysquareRequestNewEventMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "OpenCitysquareRequestNewEventMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && OpenCitysquareRequestNewEventMiniLayerMediator))
      {
         NAME = "OpenCitysquareRequestNewEventMiniLayerMediator";
      }
      
      private var _requestedNewEventId:Number;
      
      public function OpenCitysquareRequestNewEventMiniLayerMediator(param1:String = "OpenCitysquareRequestNewEventMiniLayerMediator", param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._requestedNewEventId = param1 as Number;
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.onRegister();
            if(_loc2_)
            {
               this.setLayerData();
               if(_loc2_)
               {
                  this.addListener();
               }
            }
         }
      }
      
      private function setLayerData() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QueryMiniLayerVo = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(_loc2_ || _loc3_)
         {
            _loc1_.title = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.title.capital");
            if(_loc3_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.layerText = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.flavour");
         if(_loc2_)
         {
            _loc1_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.acceptButton");
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.denyButton");
         if(_loc2_)
         {
            _loc1_.confirmBtnTooltip = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.acceptButton.tooltip");
            if(_loc2_ || _loc3_)
            {
               §§goto(addr85);
            }
            §§goto(addr93);
         }
         addr85:
         _loc1_.denyBtnTooltip = LocaUtils.getString("rcl.miniLayer.citysquareEventWillBeCanceled","rcl.miniLayer.citysquareEventWillBeCanceled.denyButton.tooltip");
         if(!_loc3_)
         {
            addr93:
            this.component.data = _loc1_;
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§push(QueryMiniLayer.CONFIRM_CLICKED);
               if(_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.onConfirm);
                  §§goto(addr70);
               }
               §§pop().addEventListener(§§pop(),this.handleClose);
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr70);
            }
            §§goto(addr65);
         }
         addr65:
         §§pop().addEventListener(Event.CLOSE,this.handleClose);
         addr70:
         if(_loc1_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§push(QueryMiniLayer.DENY_CLICKED);
            }
         }
         this.component;
      }
      
      private function onConfirm(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            param1.stopPropagation();
         }
         var _loc2_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         if(_loc4_ || Boolean(this))
         {
            facade.sendNotification(ApplicationNotificationConstants.QUEST_CHANGE_STATE,{
               "id":_loc2_.currentRunningEventID,
               "state":QuestSystemStateConst.CANCELLED
            });
            if(_loc4_ || Boolean(this))
            {
               facade.sendNotification(ApplicationNotificationConstants.QUEST_CHANGE_STATE,{
                  "id":this._requestedNewEventId,
                  "state":QuestSystemStateConst.ACTIVE
               });
               if(_loc3_)
               {
               }
            }
            this.handleClose();
         }
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr41);
         }
         param1.stopPropagation();
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr41);
         }
         addr41:
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.removeListener();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr31);
         }
         super.onRemove();
         addr31:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               §§push(QueryMiniLayer.CONFIRM_CLICKED);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.onConfirm);
                  if(_loc1_)
                  {
                     §§push(this.component);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(QueryMiniLayer.DENY_CLICKED);
                     }
                  }
               }
               §§pop().removeEventListener(§§pop(),this.handleClose);
               if(_loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(Event.CLOSE,this.handleClose);
         }
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
   }
}

