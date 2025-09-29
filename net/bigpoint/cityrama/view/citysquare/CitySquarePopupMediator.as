package net.bigpoint.cityrama.view.citysquare
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.quest.ClickTaskNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareRewardPreviewVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquarePopup;
   import net.bigpoint.cityrama.view.citysquare.ui.components.events.CitysquareRewardPreviewButtonPressedEvent;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitySquarePopupMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CitySquarePopupMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "CitySquarePopupMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      private var _data:CitySquareDetailViewVo;
      
      public function CitySquarePopupMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
            if(!_loc4_)
            {
               §§push(this.component);
               if(!_loc4_)
               {
                  §§pop().addEventListener(Event.CLOSE,this.handleClose);
                  if(_loc3_)
                  {
                  }
                  addr67:
                  §§push(this.component);
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr97);
               }
               addr85:
               §§pop().addEventListener(PaperPopupWindow.BACK,this.handleBack);
               if(_loc3_ || Boolean(this))
               {
                  addr97:
                  §§pop().eventList.addEventListener(CitysquareRewardPreviewButtonPressedEvent.PREVIEW_BUTTON_PRESSED,this.handleShowRewardPreview,false,0,true);
                  return;
                  §§push(this.component);
               }
               §§goto(addr97);
            }
         }
         §§push(this.component);
         if(_loc3_ || _loc3_)
         {
            §§push(CitySquarePopup.START_EVENT);
            if(_loc3_ || Boolean(param1))
            {
               §§pop().addEventListener(§§pop(),this.handleStartEvent);
               if(_loc4_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr85);
         }
         §§goto(addr67);
      }
      
      private function handleBack(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_CITYSQUARE_EVENT_SELECTION);
         }
      }
      
      private function handleShowRewardPreview(param1:CitysquareRewardPreviewButtonPressedEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:CitySquareRewardPreviewVo = new CitySquareRewardPreviewVo();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.challengeNumber = param1.challengeNumber;
            if(!_loc3_)
            {
               _loc2_.totalChallenges = this.component.data.eventList[0].listOfChallenges.length;
               if(_loc4_)
               {
                  _loc2_.rewardCollection = this.component.data.eventList[0].listOfChallenges[param1.challengeNumber - 1].rewards;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr93);
         }
         facade.sendNotification(MiniLayerConstants.OPEN_MINI_CITYSQUARE_REWARD_PREVIEW,_loc2_);
         addr93:
      }
      
      private function handleStartEvent(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc3_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         if(!_loc5_)
         {
            if(_loc2_.runningEventQuest != null)
            {
               if(_loc4_)
               {
               }
               §§goto(addr58);
            }
            §§goto(addr59);
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_REQUEST_START_NEW_EVENT,this._data.eventList[0].questUId);
         if(_loc4_)
         {
            addr58:
            return;
         }
         addr59:
         var _loc3_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            _loc3_.eventTimer = 0;
            if(!(_loc5_ && Boolean(param1)))
            {
               facade.sendNotification(ClickTaskNotificationConstants.CITYSQUARE_EVENT_STARTED);
               if(_loc5_)
               {
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.QUEST_CHANGE_STATE,{
               "id":this._data.eventList[0].questUId,
               "state":QuestSystemStateConst.ACTIVE
            });
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr122);
         }
         this.handleClose(null);
         addr122:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(!(_loc1_ && Boolean(this)))
            {
               sendNotification(VirtualTaskNotificationInterest.CITYSQUARELAYER_DETAIL_OPENED);
               if(_loc2_)
               {
                  facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr105);
            }
            §§push(this.component);
            if(_loc2_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!(_loc1_ && _loc2_))
               {
                  §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr105);
               }
               §§goto(addr102);
            }
            addr100:
            addr102:
            §§pop().addEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
            addr105:
            return;
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
         }
         §§goto(addr100);
         §§push(this.component);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            sendNotification(VirtualTaskNotificationInterest.CITYSQUARELAYER_DETAIL_CLOSED);
            if(_loc2_)
            {
               §§push(this.component);
               if(_loc2_)
               {
                  addr63:
                  §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                  if(!_loc1_)
                  {
                     §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(this.component);
                     }
                  }
                  §§pop().removeEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
                  if(_loc2_)
                  {
                     super.onRemove();
                  }
               }
               §§goto(addr63);
               §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
            }
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.component.removeEventListener(Event.CLOSE,this.handleClose);
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr48);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         addr48:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.cid);
         if(!(_loc4_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!_loc4_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_)
            {
               sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":0,
                  "pt":_loc3_,
                  "type":param1.callerType
               },NAME);
            }
         }
      }
      
      private function component_HIDE_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      public function get component() : CitySquarePopup
      {
         return super.viewComponent as CitySquarePopup;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._data = param1 as CitySquareDetailViewVo;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr44);
         }
         this.component.data = this._data;
         addr44:
      }
   }
}

