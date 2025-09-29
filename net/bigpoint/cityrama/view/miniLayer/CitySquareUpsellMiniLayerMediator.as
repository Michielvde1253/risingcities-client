package net.bigpoint.cityrama.view.miniLayer
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.CitySquareRewardMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitySquareUpsellMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CitySquareUpsellMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         NAME = "CitySquareUpsellMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      public function CitySquareUpsellMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
            if(!_loc3_)
            {
               §§push(this.component);
               if(_loc4_ || Boolean(param2))
               {
                  §§pop().addEventListener(Event.CLOSE,this.handleClose);
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr59:
               §§pop().okButton.addEventListener(MouseEvent.CLICK,this.handleOkClicked);
            }
            return;
         }
         §§goto(addr59);
         §§push(this.component);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.onRemove();
            if(!_loc1_)
            {
               if(!isNaN(this.component.currentChallengeId))
               {
                  if(_loc2_ || Boolean(this))
                  {
                     sendNotification(ApplicationNotificationConstants.QUEST_CHALLENGE_COLLECTREWARD,this.component.currentChallengeId);
                  }
               }
            }
         }
      }
      
      private function handleOkClicked(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._soundProxy.playButtonClick();
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr28);
         }
         this.triggerDrop();
         addr28:
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this.component);
            if(_loc3_ || Boolean(param1))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!_loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().okButton.addEventListener(MouseEvent.CLICK,this.handleClose);
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         addr67:
      }
      
      private function triggerDrop() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:DropIconVO = null;
         var _loc5_:DropInfoVo = null;
         var _loc1_:Vector.<DropInfoVo> = this.component.drops;
         var _loc2_:Point = new Point(this.component.width / 2,this.component.height / 2);
         _loc2_ = this.component.localToGlobal(_loc2_);
         var _loc3_:* = 0;
         if(!_loc9_)
         {
            §§push(Boolean(_loc1_));
            if(!_loc9_)
            {
               if(§§pop())
               {
                  if(_loc9_ && Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr69);
            }
            §§pop();
            if(_loc8_)
            {
               addr69:
               if(!§§pop())
               {
               }
               addr243:
               TweenMax.delayedCall(_loc3_,this.handleClose);
               return;
               §§push(_loc1_.length > 0);
            }
         }
         for each(_loc5_ in _loc1_)
         {
            §§push(_loc5_.type);
            if(_loc8_)
            {
               §§push(ServerOutputConstants.GOOD);
               if(_loc8_ || Boolean(_loc2_))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        _loc4_ = new DropIconVO(_loc5_.gfxId.toString(),_loc2_);
                        if(!_loc9_)
                        {
                           TweenMax.delayedCall(_loc3_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc4_]);
                           if(_loc8_)
                           {
                              §§push(_loc3_);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() + 0.1);
                                 if(_loc9_)
                                 {
                                 }
                                 addr144:
                                 _loc3_ = §§pop();
                              }
                              §§goto(addr144);
                              §§push(§§pop());
                           }
                        }
                        continue;
                     }
                  }
                  else
                  {
                     §§push(_loc5_.type);
                  }
                  addr151:
                  _loc4_ = new DropIconVO(_loc5_.type,_loc2_);
                  if(_loc8_)
                  {
                     TweenMax.delayedCall(_loc3_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc4_]);
                     if(_loc9_ && Boolean(_loc1_))
                     {
                     }
                     addr185:
                     continue;
                  }
                  §§push(_loc3_);
                  if(_loc8_)
                  {
                     §§push(§§pop() + 0.1);
                     if(_loc8_)
                     {
                        §§push(§§pop());
                     }
                  }
                  _loc3_ = §§pop();
                  §§goto(addr185);
               }
               addr150:
               if(§§pop() != §§pop())
               {
                  _loc4_ = new DropIconVO(_loc5_.type,_loc2_);
                  if(!_loc9_)
                  {
                     TweenMax.delayedCall(_loc3_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc4_]);
                     if(_loc8_ || Boolean(this))
                     {
                        §§push(_loc3_);
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop() + 0.1);
                           if(_loc8_ || Boolean(_loc1_))
                           {
                              §§push(§§pop());
                           }
                        }
                        _loc3_ = §§pop();
                     }
                  }
                  continue;
               }
               §§goto(addr151);
            }
            §§goto(addr150);
            §§push(ServerTagConstants.GOOD_KEY);
         }
         if(!_loc9_)
         {
            §§goto(addr243);
         }
         §§goto(addr69);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§push(true);
               if(!_loc2_)
               {
                  §§pop().successState = §§pop();
                  addr43:
                  if(_loc1_)
                  {
                     §§push(this.component);
                  }
                  this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               }
               addr40:
               §§pop().upsellState = §§pop();
               if(_loc1_)
               {
                  §§goto(addr43);
               }
            }
            §§goto(addr40);
            §§push(true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param1.getName());
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Object = param1.getBody();
         var _loc4_:* = _loc2_;
         switch(0)
         {
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.component.data = param1 as CitySquareDetailViewVo;
         }
      }
      
      public function get component() : CitySquareRewardMiniLayer
      {
         return super.viewComponent as CitySquareRewardMiniLayer;
      }
   }
}

