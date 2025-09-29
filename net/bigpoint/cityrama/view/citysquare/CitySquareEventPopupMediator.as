package net.bigpoint.cityrama.view.citysquare
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.detailViews.EventLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareRewardPreviewVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.citysquare.ui.components.ChallengeBarComponent;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquareEventPopup;
   import net.bigpoint.cityrama.view.citysquare.ui.components.events.CitysquareRewardPreviewButtonPressedEvent;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.ChallengeBarVo;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitySquareEventPopupMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CitySquareEventPopupMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "CitySquareEventPopupMediator";
      }
      
      private var _data:CitySquareDetailViewVo;
      
      private var _eventLayerProxy:EventLayerProxy;
      
      private var _soundProxy:SoundProxy;
      
      public function CitySquareEventPopupMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this._eventLayerProxy = facade.retrieveProxy(EventLayerProxy.NAME) as EventLayerProxy;
            if(_loc2_)
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc2_)
               {
               }
               §§goto(addr170);
            }
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || _loc2_)
               {
                  §§push(this.component);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(CitySquareEventPopup.OPEN_DEPOSIT_MINILAYER);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop().addEventListener(§§pop(),this.handleOpenDepositMinilayer);
                        if(_loc1_)
                        {
                        }
                        addr133:
                        §§push(this.component);
                        if(_loc1_)
                        {
                        }
                        §§pop().addEventListener(PaperPopupWindow.BACK,this.handleBack);
                        §§goto(addr170);
                     }
                     addr153:
                     §§pop().addEventListener(§§pop(),this.handleGoodUpsell);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     §§goto(addr170);
                  }
                  addr119:
                  §§push(ChallengeBarComponent.OPEN_PAYMENT);
                  if(_loc2_)
                  {
                     addr123:
                     §§pop().addEventListener(§§pop(),this.handleOpenPayment);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§goto(addr133);
                     }
                     §§goto(addr170);
                  }
                  §§goto(addr153);
               }
               §§push(this.component);
               if(!_loc1_)
               {
                  §§push(CitySquareEventPopup.OPEN_REWARD_PREVIEW);
                  if(_loc2_ || _loc1_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleOpenRewardPreview);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this.component);
                        if(_loc2_ || _loc1_)
                        {
                           §§goto(addr119);
                        }
                        §§goto(addr133);
                     }
                     addr170:
                     return;
                  }
                  §§goto(addr123);
               }
            }
            §§push(ChallengeBarComponent.UPSELL_GOOD);
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr153);
            }
         }
         §§goto(addr133);
         §§push(this.component);
      }
      
      private function handleBack(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CITYSQUARE_EVENT_SELECTION);
         }
      }
      
      private function handleGoodUpsell(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ChallengeBarVo = null;
         if(_loc4_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               if(param1.target is ChallengeBarComponent)
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     _loc2_ = ChallengeBarComponent(param1.target).data;
                  }
                  StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
                  §§goto(addr63);
               }
               if(_loc2_)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr63);
                  }
               }
               §§goto(addr63);
            }
         }
         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_QUEST_ELEMENT_INSTANT_FINISH,{
            "elementId":_loc2_.elementId,
            "questId":_loc2_.questId,
            "questType":_loc2_.questType
         });
         addr63:
         if(_loc4_ || Boolean(this))
         {
         }
      }
      
      private function handleOpenPayment(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc2_)
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleOpenRewardPreview(param1:CitysquareRewardPreviewButtonPressedEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:CitySquareRewardPreviewVo = new CitySquareRewardPreviewVo();
         if(_loc3_)
         {
            _loc2_.challengeNumber = param1.challengeNumber;
            if(!(_loc4_ && _loc3_))
            {
               _loc2_.totalChallenges = this.component.data.eventList[0].listOfChallenges.length;
               if(!(_loc4_ && _loc3_))
               {
                  _loc2_.rewardCollection = this.component.data.eventList[0].listOfChallenges[param1.challengeNumber - 1].rewards;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr82);
               }
            }
         }
         facade.sendNotification(MiniLayerConstants.OPEN_MINI_CITYSQUARE_REWARD_PREVIEW,_loc2_);
         addr82:
      }
      
      private function handleOpenDepositMinilayer(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(_loc4_)
            {
               this._soundProxy.playButtonClick();
            }
         }
         var _loc2_:CitySquareDetailViewVo = this._eventLayerProxy.getCitySquareDetailViewVo(true);
         if(!_loc3_)
         {
            facade.sendNotification(MiniLayerConstants.OPEN_MINI_CITYSQUARE_DEPOSIT,_loc2_);
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            RandomUtilities.removestackCall(this.updateData);
            if(!(_loc1_ && Boolean(this)))
            {
               this.removeListener();
               if(_loc1_)
               {
               }
            }
            §§goto(addr45);
         }
         super.onRemove();
         addr45:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || _loc2_)
               {
                  §§push(this.component);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(CitySquareEventPopup.OPEN_DEPOSIT_MINILAYER);
                     if(_loc2_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleOpenDepositMinilayer);
                        if(!(_loc1_ && _loc1_))
                        {
                           addr137:
                           §§push(this.component);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(CitySquareEventPopup.OPEN_REWARD_PREVIEW);
                              if(_loc2_)
                              {
                                 §§pop().removeEventListener(§§pop(),this.handleOpenRewardPreview);
                                 if(_loc2_)
                                 {
                                    §§push(this.component);
                                    if(_loc2_ || _loc1_)
                                    {
                                    }
                                 }
                              }
                              addr123:
                              §§pop().removeEventListener(§§pop(),this.handleGoodUpsell);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§push(this.component);
                              }
                           }
                           §§pop().removeEventListener(PaperPopupWindow.BACK,this.handleBack);
                        }
                     }
                     addr98:
                     §§pop().removeEventListener(§§pop(),this.handleOpenPayment);
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
                  addr119:
                  §§push(ChallengeBarComponent.UPSELL_GOOD);
                  if(!_loc1_)
                  {
                     §§goto(addr123);
                  }
                  §§goto(addr137);
               }
               return;
            }
            §§push(ChallengeBarComponent.OPEN_PAYMENT);
            if(!_loc1_)
            {
               §§goto(addr98);
            }
            §§goto(addr137);
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§goto(addr119);
         }
         §§goto(addr137);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.EVENT_QUEST_STATE_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!_loc3_)
         {
            §§push(ApplicationNotificationConstants.EVENT_QUEST_STATE_CHANGED);
            if(_loc4_)
            {
               §§push(_loc2_);
               if(!_loc3_)
               {
                  §§goto(addr91);
               }
               §§goto(addr90);
            }
            addr90:
            if(§§pop() === §§pop())
            {
               addr91:
               if(§§pop() === §§pop())
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr104);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
               }
               §§push(1);
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr104);
            }
            else
            {
               §§push(2);
            }
            addr104:
            switch(§§pop())
            {
               case 0:
               case 1:
                  if(this._eventLayerProxy.getCitySquareDetailViewVo(true) != null)
                  {
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        RandomUtilities.addstackCall(this.updateData);
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                     break;
                  }
                  this.handleClose(null);
                  if(_loc4_)
                  {
                  }
                  break;
            }
            return;
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc3_)
         {
         }
         §§goto(addr104);
      }
      
      private function updateData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.component.data = this._eventLayerProxy.getCitySquareDetailViewVo(true);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._data = param1 as CitySquareDetailViewVo;
            if(!_loc3_)
            {
               this.component.data = this._data;
            }
         }
      }
      
      public function get component() : CitySquareEventPopup
      {
         return super.viewComponent as CitySquareEventPopup;
      }
   }
}

