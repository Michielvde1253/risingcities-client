package net.bigpoint.cityrama.view.boosterpackstore
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackAnimationLayerVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackSublevelAnimationLayer;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoosterpackSublevelAnimationMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "BoosterpackSublevelAnimationMediator";
      
      private static const ANIMATION_DELAY:Number = 500;
      
      private static const ANIMATION_STOP_DELAY:Number = 1000;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "BoosterpackSublevelAnimationMediator";
         if(_loc2_)
         {
         }
         §§goto(addr68);
      }
      
      private static const ANIMATION_IDLE_DURATION:Number = 1;
      
      if(_loc2_ || _loc2_)
      {
         ANIMATION_DELAY = 500;
         if(!_loc1_)
         {
            ANIMATION_STOP_DELAY = 1000;
            if(_loc1_ && _loc2_)
            {
            }
         }
         §§goto(addr68);
      }
      
      private static const ANIMATION_BOOSTERSWITCH_DELAY:Number = 0.5;
      
      addr68:
      
      private var _data:BoosterpackAnimationLayerVo;
      
      private var _component:BoosterpackSublevelAnimationLayer;
      
      private var _rewardItemIndex:uint;
      
      private var _soundProxy:SoundProxy;
      
      private var _nextAnimationStep:uint = 0;
      
      private var _boosterAnimationDelay:TweenLite;
      
      private var _itemIntervalId:uint;
      
      private var _finishIntervalId:uint;
      
      private const ANIMATION_IDLE:String = "ANIMATION_IDLE";
      
      private const ANIMATION_PARTICLE_START:String = "ANIMATION_PARTICLE_START";
      
      private const ANIMATION_ITEMLIST:String = "ANIMATION_ITEMLIST";
      
      private const ANIMATION_FINISHED:String = "ANIMATION_FINISHED";
      
      private const BACK_TO_DETAILLAYER:String = "BACK_TO_DETAILLAYER";
      
      private const ANIMATIONSTEPS:Array;
      
      public function BoosterpackSublevelAnimationMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.ANIMATIONSTEPS = [this.ANIMATION_IDLE,this.ANIMATION_PARTICLE_START,this.ANIMATION_ITEMLIST,this.ANIMATION_FINISHED,this.BACK_TO_DETAILLAYER];
            if(!(_loc2_ && Boolean(param1)))
            {
               super(NAME,param1);
            }
         }
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(param1 is BoosterpackAnimationLayerVo)
            {
               if(_loc3_)
               {
                  this._data = param1 as BoosterpackAnimationLayerVo;
                  if(_loc3_)
                  {
                     this.prepareProxies();
                     if(_loc2_)
                     {
                     }
                  }
                  addr61:
                  this.setupListeners();
               }
            }
            §§goto(addr63);
         }
         this.setInitialValues();
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr61);
         }
         addr63:
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         }
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._component);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     this._component = new BoosterpackSublevelAnimationLayer();
                     if(_loc2_ || _loc1_)
                     {
                     }
                     addr110:
                     this.firstAnimationStep();
                  }
                  addr102:
                  this.container.contentGroup.addElement(this._component);
                  if(_loc2_)
                  {
                     §§goto(addr110);
                  }
               }
               §§push(this._component);
            }
            §§pop().data = this._data;
            if(!_loc1_)
            {
               if(facade.hasMediator(UserInterfaceInfoLayerMediator.NAME + NAME))
               {
                  if(_loc2_ || _loc1_)
                  {
                     facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + NAME);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr102);
               }
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.uiInfolayerAlignmentLine,this._component.uiInfolayerAlignmentLine2],this));
               if(!_loc1_)
               {
                  §§goto(addr102);
               }
               §§goto(addr110);
            }
         }
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._component);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  §§push(this._component);
                  if(_loc2_)
                  {
                  }
               }
               addr105:
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  §§goto(addr126);
               }
               addr123:
               §§pop().addEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
               §§goto(addr126);
            }
            §§push(BoosterpackSublevelAnimationLayer.BUY_BOOSTER_GOOD);
            if(_loc1_ || Boolean(this))
            {
               §§pop().addEventListener(§§pop(),this.handleBuy);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this._component);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(BoosterpackSublevelAnimationLayer.SKIP);
                     if(_loc1_ || _loc2_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleSkipAnimationClick);
                        if(_loc1_ || _loc2_)
                        {
                        }
                        addr126:
                        if(_loc1_)
                        {
                           addr121:
                           §§push(this._component);
                           §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                        }
                        return;
                     }
                  }
               }
               §§goto(addr121);
            }
            §§goto(addr123);
         }
         §§push(this._component);
         if(_loc1_)
         {
            §§goto(addr105);
         }
         §§goto(addr121);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.removeListeners();
         }
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.cid);
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!_loc4_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_ || Boolean(this))
            {
               sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
                  "pt":_loc3_,
                  "type":param1.callerType
               },NAME);
            }
         }
      }
      
      private function component_HIDE_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._component);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     return;
                  }
               }
               else
               {
                  §§push(this._component);
                  if(_loc1_)
                  {
                  }
                  addr114:
                  §§push(BoosterpackSublevelAnimationLayer.BUY_BOOSTER_GOOD);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().removeEventListener(§§pop(),this.handleBuy);
                     if(_loc2_)
                     {
                        addr112:
                        §§push(this._component);
                        §§push(BoosterpackSublevelAnimationLayer.SKIP);
                     }
                  }
                  §§pop().removeEventListener(§§pop(),this.handleSkipAnimationClick);
               }
            }
            §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
            if(_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               if(_loc2_)
               {
                  §§push(this._component);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                     if(_loc1_ && _loc2_)
                     {
                     }
                     §§goto(addr114);
                  }
                  §§goto(addr112);
               }
            }
            §§pop().removeEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
            if(!(_loc1_ && _loc1_))
            {
               §§push(this._component);
               if(_loc2_)
               {
                  §§goto(addr114);
               }
            }
            §§goto(addr112);
         }
      }
      
      private function startItemAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            clearInterval(this._itemIntervalId);
            if(_loc1_)
            {
               this._component.adjustLayoutBasedOnRewardAmount(this._data.rewards.length);
               if(_loc1_)
               {
               }
               §§goto(addr54);
            }
            this._rewardItemIndex = 0;
            if(!_loc2_)
            {
               §§goto(addr54);
            }
         }
         this._itemIntervalId = setInterval(this.fillItemToList,ANIMATION_DELAY);
         addr54:
         this.fillItemToList();
         if(_loc2_ && Boolean(this))
         {
         }
      }
      
      private function fillItemToList() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:RewardItemComponentVo = null;
         if(_loc5_)
         {
            if(this._rewardItemIndex >= this._data.rewards.length)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr51:
               this._finishIntervalId = setInterval(this.finishAnimationStep,ANIMATION_STOP_DELAY);
            }
            else
            {
               _loc1_ = this._data.rewards[this._rewardItemIndex];
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  this._component.addRewardData(_loc1_);
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               var _loc2_:* = this;
               var _loc3_:* = _loc2_._rewardItemIndex + 1;
               if(!_loc4_)
               {
                  _loc2_._rewardItemIndex = _loc3_;
               }
            }
            return;
         }
         clearInterval(this._itemIntervalId);
         if(_loc5_ || Boolean(_loc3_))
         {
         }
         §§goto(addr51);
      }
      
      private function firstAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._nextAnimationStep = 0;
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         this.nextAnimationStep();
         addr28:
      }
      
      private function finishAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._nextAnimationStep = this.ANIMATIONSTEPS.indexOf(this.ANIMATION_FINISHED);
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr44);
         }
         this.nextAnimationStep();
         addr44:
      }
      
      private function lastAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._nextAnimationStep = this.ANIMATIONSTEPS.length - 1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr43);
         }
         this.nextAnimationStep();
         addr43:
      }
      
      private function nextAnimationStep() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:String = this.ANIMATIONSTEPS[this._nextAnimationStep];
         if(_loc4_ || Boolean(_loc2_))
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_._nextAnimationStep + 1;
            if(!_loc5_)
            {
               _loc2_._nextAnimationStep = _loc3_;
            }
         }
         _loc2_ = _loc1_;
         if(!_loc5_)
         {
            §§push(this.ANIMATION_IDLE);
            if(!_loc5_)
            {
               §§push(_loc2_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           addr213:
                        }
                     }
                     else
                     {
                        addr205:
                        §§push(1);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§goto(addr213);
                        }
                     }
                  }
                  else
                  {
                     §§push(this.ANIMATION_PARTICLE_START);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr223:
                     §§push(_loc2_);
                     if(!_loc5_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ || Boolean(_loc2_)))
                           {
                              addr270:
                              §§push(3);
                              if(!_loc5_)
                              {
                                 addr273:
                              }
                           }
                        }
                        else
                        {
                           §§push(this.ANIMATION_FINISHED);
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(_loc1_))
                              {
                              }
                              addr277:
                              if(§§pop() === §§pop())
                              {
                                 addr278:
                                 §§push(4);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(5);
                              }
                           }
                           addr276:
                           §§goto(addr277);
                           §§push(_loc2_);
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_)
                        {
                           §§goto(addr270);
                        }
                     }
                     else
                     {
                        §§goto(addr276);
                        §§push(this.BACK_TO_DETAILLAYER);
                     }
                     §§goto(addr278);
                  }
                  §§goto(addr286);
               }
               §§goto(addr202);
            }
            §§push(_loc2_);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               addr202:
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§goto(addr205);
                  }
                  else
                  {
                     §§goto(addr270);
                  }
               }
               else
               {
                  §§push(this.ANIMATION_ITEMLIST);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§goto(addr223);
                  }
                  §§goto(addr276);
               }
               §§goto(addr286);
            }
            §§goto(addr223);
         }
         §§push(2);
         if(!(_loc4_ || Boolean(_loc2_)))
         {
            §§goto(addr273);
         }
         addr286:
         switch(§§pop())
         {
            case 0:
               TweenMax.delayedCall(ANIMATION_IDLE_DURATION,this.nextAnimationStep);
               if(!_loc5_)
               {
                  break;
               }
               addr63:
               §§push(this._component);
               if(_loc4_ || Boolean(this))
               {
                  §§pop().playStarsAnimation();
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     TweenMax.delayedCall(ANIMATION_BOOSTERSWITCH_DELAY,this.switchItemPackImage);
                     if(!_loc5_)
                     {
                        addr87:
                        TweenMax.delayedCall(ANIMATION_IDLE_DURATION,this.nextAnimationStep);
                        if(_loc5_ && Boolean(_loc3_))
                        {
                           facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
                              "container":this.container,
                              "content":this._data.boosterpackVo.slotId,
                              "type":this._data.boosterpackVo.type
                           });
                           addr132:
                           if(_loc5_)
                           {
                           }
                           break;
                        }
                     }
                     break;
                  }
                  addr106:
                  this.startItemAnimation();
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     break;
                  }
               }
               else
               {
                  addr123:
                  §§pop().showFinishState();
                  if(_loc4_)
                  {
                     break;
                  }
               }
               break;
            case 1:
               §§push(this._soundProxy);
               if(_loc5_)
               {
                  addr103:
                  §§pop().playBossterFanfare();
                  if(_loc5_)
                  {
                  }
                  break;
               }
               §§pop().playBoosterSparkle();
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr63);
               }
               §§goto(addr87);
               §§goto(addr106);
            case 2:
               §§goto(addr103);
               §§push(this._soundProxy);
            case 3:
               this.resetAnimationParams();
               if(_loc4_)
               {
                  §§goto(addr123);
                  §§push(this._component);
               }
               else
               {
                  §§goto(addr132);
               }
               §§goto(addr63);
            case 4:
               this.resetAnimationParams();
               if(_loc4_)
               {
                  §§goto(addr132);
               }
         }
      }
      
      private function switchItemPackImage() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._component.switchItemPackImage();
         }
      }
      
      private function handleBuy(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._data.boosterpackVo);
            §§push(this._data.boosterpackVo.defaultCostUserStock);
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop() - this._data.boosterpackVo.defaultCostAmount);
            }
            §§pop().defaultCostUserStock = §§pop();
            if(_loc2_)
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_BOOSTERPACK_BUY,{
                  "booster":this._data.boosterpackVo,
                  "rc":false
               });
            }
         }
      }
      
      private function handleSkipAnimationClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(this.ANIMATIONSTEPS[this._nextAnimationStep] != this.BACK_TO_DETAILLAYER)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.finishAnimationStep();
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            else
            {
               this.lastAnimationStep();
            }
         }
      }
      
      private function resetAnimationParams() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            clearInterval(this._itemIntervalId);
            if(_loc2_ || Boolean(this))
            {
               TweenMax.killDelayedCallsTo(this.nextAnimationStep);
               if(!(_loc1_ && Boolean(this)))
               {
                  TweenMax.killDelayedCallsTo(this.switchItemPackImage);
                  if(_loc2_)
                  {
                     this.switchItemPackImage();
                     if(!_loc1_)
                     {
                        clearInterval(this._finishIntervalId);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr78);
               }
            }
            addr77:
            this._boosterAnimationDelay.kill();
            §§goto(addr75);
         }
         §§push(this._boosterAnimationDelay);
         if(!_loc1_)
         {
            if(§§pop())
            {
               if(!_loc1_)
               {
                  addr75:
                  §§goto(addr78);
               }
            }
            addr78:
            return;
         }
         §§goto(addr77);
      }
   }
}

