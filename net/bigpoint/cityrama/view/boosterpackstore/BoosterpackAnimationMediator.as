package net.bigpoint.cityrama.view.boosterpackstore
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Back;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackAnimationLayerVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackAnimationLayer;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackBonusLabel;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackRewardItemRenderer;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.particles.particle.ParticleAcceleration;
   import net.bigpoint.particles.particle.ParticleAlphaFade;
   import net.bigpoint.particles.particle.ParticleEmitterDecorator;
   import net.bigpoint.particles.particle.ParticleScale;
   import net.bigpoint.particles.particle.ParticleStartVelocity;
   import net.bigpoint.particles.particle.ParticleUseVelocity;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoosterpackAnimationMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "BoosterpackAnimationMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "BoosterpackAnimationMediator";
      }
      
      private var _component:BoosterpackAnimationLayer;
      
      private var _boosterAnimationDelay:TweenLite;
      
      private var _data:BoosterpackAnimationLayerVo;
      
      private var _particleEmiter:ParticleEmitterDecorator;
      
      private var _imageLoaderParticleStar:BriskMCDynaLib;
      
      private var _itemIntervalId:uint;
      
      private var _removeEmiterIntervalId:uint;
      
      private var _finishIntervalId:uint;
      
      private var _emiterIntervalId:uint;
      
      private var _rewardItemIndex:uint;
      
      private var _rewardItemEmiters:Dictionary;
      
      private var _rewardItemEmiterIntervals:Dictionary;
      
      private var _soundProxy:SoundProxy;
      
      private var _nextAnimationStep:uint = 0;
      
      private const ANIMATION_BOOSTERPACK:String = "ANIMATION_BOOSTERPACK";
      
      private const ANIMATION_PARTICLE_START:String = "ANIMATION_PARTICLE_START";
      
      private const ANIMATION_PARTICLE_END:String = "ANIMATION_PARTICLE_END";
      
      private const ANIMATION_ITEMLIST:String = "ANIMATION_ITEMLIST";
      
      private const ANIMATION_FINISHED:String = "ANIMATION_FINISHED";
      
      private const BACK_TO_DETAILLAYER:String = "BACK_TO_DETAILLAYER";
      
      private const ANIMATIONSTEPS:Array;
      
      public function BoosterpackAnimationMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.ANIMATIONSTEPS = [this.ANIMATION_BOOSTERPACK,this.ANIMATION_PARTICLE_START,this.ANIMATION_PARTICLE_END,this.ANIMATION_ITEMLIST,this.ANIMATION_FINISHED,this.BACK_TO_DETAILLAYER];
            if(!(_loc2_ && _loc3_))
            {
               super(NAME,param1);
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.onRemove();
            if(_loc1_ || _loc2_)
            {
               this.removeListeners();
               if(_loc1_)
               {
                  §§push(this._component);
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(_loc1_)
                        {
                           if(§§pop())
                           {
                              addr85:
                              if(_loc1_)
                              {
                                 §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                                 addr88:
                                 §§push(this._component);
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§push(§§pop().parent == this.container.contentGroup);
                                 }
                              }
                              §§pop();
                              if(_loc1_)
                              {
                                 §§goto(addr88);
                              }
                           }
                           addr69:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr85);
                           }
                        }
                     }
                     addr102:
                     if(§§pop())
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr164);
                     }
                     §§push(this._component);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                        if(!_loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                           §§goto(addr162);
                        }
                        §§goto(addr152);
                     }
                  }
                  addr152:
                  §§pop().removeEventListener(§§pop(),this.component_ITEM_OVERHandler);
                  if(!(_loc2_ && _loc1_))
                  {
                     addr162:
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(this._component);
                     }
                     this.lastAnimationStep();
                     §§goto(addr164);
                  }
                  addr164:
                  return;
                  §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
               }
            }
            §§push(this.container);
            if(_loc1_)
            {
               §§push(§§pop().contentGroup);
               if(!_loc2_)
               {
                  §§goto(addr69);
               }
               §§goto(addr102);
            }
            addr112:
            §§pop().contentGroup.removeElement(this._component);
            if(!_loc2_)
            {
               §§goto(addr102);
            }
            §§goto(addr162);
         }
         §§goto(addr112);
         §§push(this.container);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._component);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     return;
                  }
                  addr80:
                  §§push(this._component);
                  if(_loc1_)
                  {
                  }
                  addr109:
                  §§pop().removeEventListener(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_FACTOR,this.handleStartBonusFactorAnimation);
                  return;
                  addr107:
               }
               else
               {
                  §§push(this._component);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(BoosterpackAnimationLayer.SKIP);
                     if(!_loc1_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleSkipAnimationClick);
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr105:
                        §§goto(addr107);
                        §§push(this._component);
                     }
                     §§goto(addr109);
                  }
               }
            }
            addr91:
            §§push(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_REWARD_ITEM);
            if(!_loc1_)
            {
               addr95:
               §§pop().removeEventListener(§§pop(),this.handleStartRewardItemSparkelAnimation);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr105);
               }
            }
            §§goto(addr109);
         }
         §§push(this._component);
         if(_loc2_)
         {
            §§push(BoosterpackAnimationLayer.START_PACK_SPARKLE);
            if(_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.handleStartPackSparkelAnimation);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr80);
               }
               §§goto(addr105);
            }
            §§goto(addr95);
         }
         §§goto(addr91);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._component);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     return;
                  }
                  addr107:
                  §§push(this._component);
                  if(_loc1_ || _loc1_)
                  {
                     addr116:
                     §§push(BoosterpackAnimationLayer.START_PACK_SPARKLE);
                     if(_loc1_ || _loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleStartPackSparkelAnimation);
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(this._component);
                           if(_loc1_ || _loc1_)
                           {
                           }
                        }
                     }
                     addr164:
                     §§pop().addEventListener(§§pop(),this.handleStartBonusFactorAnimation);
                  }
                  addr151:
                  §§push(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_REWARD_ITEM);
                  if(!_loc2_)
                  {
                     addr155:
                     §§pop().addEventListener(§§pop(),this.handleStartRewardItemSparkelAnimation);
                     if(_loc1_)
                     {
                        addr160:
                        §§push(this._component);
                     }
                  }
                  §§goto(addr164);
               }
               else
               {
                  §§push(this._component);
                  if(!_loc2_)
                  {
                     §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                     if(!_loc2_)
                     {
                        §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                        if(!_loc2_)
                        {
                           §§push(this._component);
                           if(_loc1_ || Boolean(this))
                           {
                           }
                           §§goto(addr151);
                        }
                        §§goto(addr160);
                     }
                     §§goto(addr155);
                  }
               }
               §§goto(addr164);
               §§push(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_FACTOR);
            }
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().addEventListener(§§pop(),this.component_ITEM_OVERHandler);
               if(_loc1_)
               {
                  §§push(this._component);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(BoosterpackAnimationLayer.SKIP);
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr164);
                  }
                  §§goto(addr116);
               }
               §§goto(addr160);
            }
            §§pop().addEventListener(§§pop(),this.handleSkipAnimationClick);
            if(_loc1_ || _loc1_)
            {
               §§goto(addr107);
            }
            §§goto(addr160);
         }
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(_loc4_ || Boolean(this))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_)
            {
               sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":7,
                  "pt":_loc3_,
                  "type":param1.callerType
               },NAME);
            }
         }
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         }
      }
      
      private function handleSkipAnimationClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.ANIMATIONSTEPS[this._nextAnimationStep] != this.BACK_TO_DETAILLAYER)
            {
               if(_loc3_)
               {
                  this.finishAnimationStep();
                  if(_loc3_)
                  {
                  }
               }
            }
            else
            {
               this.lastAnimationStep();
            }
            §§goto(addr40);
         }
         addr40:
      }
      
      private function handleStartPackSparkelAnimation(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.nextAnimationStep();
         }
      }
      
      private function handleStartBonusFactorAnimation(param1:Event) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:BoosterpackRewardItemRenderer = param1.target as BoosterpackRewardItemRenderer;
         if(!_loc7_)
         {
            if(_loc2_ == null)
            {
               if(_loc6_)
               {
                  return;
               }
            }
         }
         var _loc3_:BoosterpackBonusLabel = new BoosterpackBonusLabel();
         if(!_loc7_)
         {
            _loc3_.bonusFactor = _loc2_.bonusFactor;
         }
         §§push(_loc3_.getPosXByIndex(_loc2_.rewardOrderId));
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(_loc3_.getPosYByIndex(_loc2_.rewardOrderId));
         if(!(_loc7_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         if(_loc6_ || Boolean(param1))
         {
            this._component.bonusfactorContainer.addChild(_loc3_);
            if(_loc7_)
            {
            }
            §§goto(addr116);
         }
         TweenMax.fromTo(_loc3_,0.8,{
            "scaleX":8,
            "scaleY":8,
            "x":400,
            "y":200
         },{
            "scaleX":1,
            "scaleY":1,
            "x":_loc4_,
            "y":_loc5_,
            "ease":Back.easeOut
         });
         addr116:
      }
      
      private function stopBonusFactorAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            TweenMax.killChildTweensOf(this._component.bonusfactorContainer,false);
         }
         loop0:
         while(true)
         {
            §§push(this._component);
            while(§§pop().bonusfactorContainer.numChildren > 0)
            {
               §§push(this._component);
               if(!_loc2_)
               {
                  §§pop().bonusfactorContainer.removeChildAt(0);
                  if(_loc2_ && Boolean(this))
                  {
                     break;
                  }
                  continue loop0;
               }
            }
            return;
         }
      }
      
      private function handleStartRewardItemSparkelAnimation(param1:Event) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:BoosterpackRewardItemRenderer = param1.target as BoosterpackRewardItemRenderer;
         if(_loc6_)
         {
            §§push(_loc2_ == null);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               if(!§§pop())
               {
                  if(_loc6_ || Boolean(this))
                  {
                     §§pop();
                     §§goto(addr55);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc6_)
               {
                  addr55:
                  if(_loc6_ || Boolean(param1))
                  {
                     §§push(this._imageLoaderParticleStar == null);
                  }
                  return;
               }
            }
            else if(this._rewardItemEmiters == null)
            {
               if(_loc6_)
               {
                  this._rewardItemEmiters = new Dictionary();
                  if(_loc6_)
                  {
                  }
                  §§goto(addr84);
               }
            }
         }
         if(this._rewardItemEmiters[_loc2_.rewardOrderId] != null)
         {
            if(_loc6_)
            {
               addr84:
               return;
            }
         }
         var _loc3_:ParticleEmitterDecorator = this.getStandardRewardEmiter(this._imageLoaderParticleStar.bitmapClip.currentFrameBitmap.bitmapData);
         var _loc4_:Sprite = new Sprite();
         if(!_loc7_)
         {
            this._component.rewardParticleContainer.addChild(_loc4_);
            if(_loc6_ || Boolean(_loc2_))
            {
               _loc4_.x = 60 + _loc2_.rewardOrderId % 4 * 120;
               if(_loc6_)
               {
                  _loc4_.y = 160 + int(_loc2_.rewardOrderId / 4) * 160;
                  if(_loc6_ || Boolean(this))
                  {
                  }
               }
               addr155:
               this._rewardItemEmiters[_loc2_.rewardOrderId] = _loc3_;
            }
            _loc3_.container = _loc4_;
            if(_loc6_)
            {
               §§goto(addr155);
            }
         }
         var _loc5_:uint = setInterval(this.stopRewardItemSparkel,300,_loc2_.rewardOrderId);
         if(_loc6_ || Boolean(_loc2_))
         {
            if(this._rewardItemEmiterIntervals == null)
            {
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  this._rewardItemEmiterIntervals = new Dictionary();
                  if(_loc6_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr219);
               }
            }
            this._rewardItemEmiterIntervals[_loc2_.rewardOrderId] = _loc5_;
            if(_loc6_)
            {
            }
            §§goto(addr219);
         }
         sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE,_loc3_);
         addr219:
      }
      
      private function stopRewardItemSparkel() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:uint = uint(arguments[0]);
         if(_loc3_)
         {
            clearInterval(this._rewardItemEmiterIntervals[_loc2_]);
            if(!_loc4_)
            {
               sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,this._rewardItemEmiters[_loc2_]);
            }
         }
      }
      
      private function stopAllRewardItemSparkel() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:uint = 0;
         var _loc2_:ParticleEmitterDecorator = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._rewardItemEmiterIntervals;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(_loc6_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  _loc1_ = §§nextvalue(_loc3_,_loc4_);
                  if(_loc6_ || Boolean(_loc1_))
                  {
                     clearInterval(_loc1_);
                  }
                  continue;
               }
               if(!(_loc5_ && Boolean(this)))
               {
                  if(!_loc5_)
                  {
                     if(!_loc5_)
                     {
                        _loc3_ = 0;
                        if(_loc5_ && Boolean(_loc3_))
                        {
                        }
                        addr114:
                     }
                     return;
                  }
                  _loc4_ = this._rewardItemEmiters;
                  while(true)
                  {
                     §§push(§§hasnext(_loc4_,_loc3_));
                     break loop0;
                  }
               }
               §§goto(addr114);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc2_ = §§nextvalue(_loc3_,_loc4_);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,_loc2_);
               }
               continue;
            }
            §§goto(addr113);
         }
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this._component);
            if(!(_loc1_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     this._component = new BoosterpackAnimationLayer();
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr126);
                  }
               }
               §§push(this._component);
            }
            §§pop().data = this._data;
            if(_loc2_)
            {
               this.container.contentGroup.addElement(this._component);
               if(_loc2_)
               {
               }
               addr80:
               facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + NAME);
               if(_loc2_ || _loc2_)
               {
                  facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.uiInfolayerAlignmentLine],this));
                  addr93:
                  if(!(_loc1_ && _loc1_))
                  {
                     this.firstAnimationStep();
                  }
               }
            }
            §§goto(addr126);
         }
         if(facade.hasMediator(UserInterfaceInfoLayerMediator.NAME + NAME))
         {
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr80);
            }
            addr126:
            return;
         }
         §§goto(addr93);
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(param1 is BoosterpackAnimationLayerVo)
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._data = param1 as BoosterpackAnimationLayerVo;
                  if(!_loc2_)
                  {
                     this.prepareProxies();
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        this.setInitialValues();
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.setupListeners();
         addr68:
      }
      
      override public function getMediatorName() : String
      {
         return BoosterpackAnimationMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      private function firstAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._nextAnimationStep = 0;
            if(_loc1_)
            {
            }
            §§goto(addr23);
         }
         this.nextAnimationStep();
         addr23:
      }
      
      private function finishAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this._nextAnimationStep = this.ANIMATIONSTEPS.indexOf(this.ANIMATION_FINISHED);
            if(!_loc1_)
            {
               this.nextAnimationStep();
            }
         }
      }
      
      private function lastAnimationStep() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._nextAnimationStep = this.ANIMATIONSTEPS.length - 1;
            if(_loc1_)
            {
            }
            §§goto(addr31);
         }
         this.nextAnimationStep();
         addr31:
      }
      
      private function nextAnimationStep() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:String = this.ANIMATIONSTEPS[this._nextAnimationStep];
         if(_loc4_ || Boolean(_loc3_))
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_._nextAnimationStep + 1;
            if(_loc4_)
            {
               _loc2_._nextAnimationStep = _loc3_;
            }
         }
         _loc2_ = _loc1_;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            §§push(this.ANIMATION_BOOSTERPACK);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(_loc2_);
               if(_loc4_ || Boolean(_loc1_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        §§push(0);
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           addr311:
                        }
                     }
                  }
                  else
                  {
                     §§push(this.ANIMATION_PARTICLE_START);
                     if(!_loc5_)
                     {
                        §§push(_loc2_);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(1);
                                 if(_loc5_ && Boolean(this))
                                 {
                                    addr287:
                                 }
                              }
                           }
                           else
                           {
                              §§push(this.ANIMATION_PARTICLE_END);
                              if(_loc5_ && Boolean(_loc1_))
                              {
                              }
                           }
                           addr347:
                           §§push(5);
                           if(_loc4_)
                           {
                              addr350:
                           }
                        }
                        addr324:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                           }
                        }
                        else
                        {
                           addr346:
                           if(this.BACK_TO_DETAILLAYER !== _loc2_)
                           {
                              §§push(6);
                           }
                        }
                        §§goto(addr347);
                     }
                     addr292:
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr346);
                  }
                  §§goto(addr355);
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§push(3);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr311);
                     }
                  }
                  §§goto(addr355);
               }
               else
               {
                  §§push(this.ANIMATION_FINISHED);
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     addr321:
                     §§push(_loc2_);
                     if(!_loc5_)
                     {
                        §§goto(addr324);
                     }
                  }
                  §§goto(addr346);
               }
            }
            §§push(_loc2_);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§push(2);
                     if(!_loc5_)
                     {
                        §§goto(addr287);
                     }
                     else
                     {
                        §§goto(addr311);
                     }
                  }
                  §§goto(addr355);
               }
               else
               {
                  §§push(this.ANIMATION_ITEMLIST);
                  if(_loc4_)
                  {
                     §§goto(addr292);
                  }
                  §§goto(addr321);
               }
            }
            §§goto(addr324);
         }
         §§push(4);
         if(!(_loc4_ || Boolean(_loc1_)))
         {
            §§goto(addr350);
         }
         addr355:
         switch(§§pop())
         {
            case 0:
               §§push(this._soundProxy);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§pop().playBoosterUnwrap();
                  if(!_loc5_)
                  {
                     sendNotification(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_OUT);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        this._boosterAnimationDelay = TweenLite.delayedCall(0.8,this.showBoosterpackAnimation);
                        if(_loc4_)
                        {
                           break;
                        }
                        addr120:
                        this.clearParticles();
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        addr153:
                        this._component.showFinishState();
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                     break;
                  }
                  addr103:
                  this.loadStarGraphic();
                  if(!_loc5_)
                  {
                     addr107:
                     break;
                  }
                  addr136:
                  this.startItemAnimation();
                  if(!_loc5_)
                  {
                     addr140:
                     break;
                  }
                  facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
                     "container":this.container,
                     "content":this._data.boosterpackVo.slotId
                  });
                  addr167:
                  if(_loc4_ || Boolean(_loc1_))
                  {
                  }
                  break;
               }
               addr80:
               §§pop().playBoosterSparkle();
               if(!_loc5_)
               {
                  §§push(this._component);
                  if(!_loc5_)
                  {
                     §§pop().removeEventListener(BoosterpackAnimationLayer.START_PACK_SPARKLE,this.handleStartPackSparkelAnimation);
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        this.stopBoosterpackAnimation();
                        if(!_loc5_)
                        {
                           §§goto(addr103);
                        }
                        §§goto(addr107);
                     }
                     §§goto(addr140);
                  }
                  else
                  {
                     §§goto(addr153);
                  }
               }
               addr194:
               break;
            case 1:
               §§push(this._soundProxy);
               if(_loc4_)
               {
                  §§goto(addr80);
               }
               else
               {
                  addr128:
                  §§pop().playBossterFanfare();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr136);
                  }
               }
               §§goto(addr194);
            case 2:
               clearInterval(this._emiterIntervalId);
               if(_loc4_ || Boolean(_loc3_))
               {
                  §§goto(addr120);
               }
               break;
            case 3:
               §§goto(addr128);
               §§push(this._soundProxy);
            case 4:
               this.resetAnimationParams();
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  §§goto(addr153);
               }
               §§goto(addr194);
            case 5:
               this.resetAnimationParams();
               if(!_loc5_)
               {
                  §§goto(addr167);
               }
               §§goto(addr194);
         }
      }
      
      private function resetAnimationParams() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,this._particleEmiter);
            if(!_loc1_)
            {
               §§push(this._component);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(BoosterpackAnimationLayer.START_PACK_SPARKLE);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().removeEventListener(§§pop(),this.handleStartPackSparkelAnimation);
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this._component);
                        if(_loc2_ || _loc1_)
                        {
                           §§push(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_REWARD_ITEM);
                           if(!_loc1_)
                           {
                              §§pop().removeEventListener(§§pop(),this.handleStartRewardItemSparkelAnimation);
                              addr113:
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(this._component);
                              }
                              clearInterval(this._removeEmiterIntervalId);
                              if(_loc2_ || Boolean(this))
                              {
                                 clearInterval(this._finishIntervalId);
                                 if(_loc2_ || _loc1_)
                                 {
                                    addr142:
                                    this._boosterAnimationDelay.kill();
                                    if(_loc1_)
                                    {
                                    }
                                 }
                                 addr156:
                                 this.stopBoosterpackAnimation();
                                 if(_loc2_)
                                 {
                                 }
                              }
                              this.stopBonusFactorAnimation();
                           }
                        }
                     }
                  }
                  addr86:
                  §§pop().removeEventListener(§§pop(),this.handleStartBonusFactorAnimation);
                  if(_loc2_)
                  {
                     clearInterval(this._emiterIntervalId);
                     if(!(_loc1_ && _loc2_))
                     {
                        clearInterval(this._itemIntervalId);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§goto(addr113);
                        }
                     }
                     §§goto(addr142);
                  }
                  §§goto(addr156);
               }
               §§goto(addr86);
               §§push(BoosterpackRewardItemRenderer.PUSH_EMITTER_FOR_FACTOR);
            }
            this.stopAllRewardItemSparkel();
            if(_loc2_ || _loc1_)
            {
               §§goto(addr156);
            }
         }
      }
      
      private function stopBoosterpackAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._component.stopBoosterPackAnim();
         }
      }
      
      private function showBoosterpackAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this._boosterAnimationDelay.kill();
            if(!_loc1_)
            {
               this._component.startBoosterPackAnim();
            }
         }
      }
      
      private function loadStarGraphic() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._imageLoaderParticleStar = new BriskMCDynaLib();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._imageLoaderParticleStar);
               if(_loc1_ || _loc2_)
               {
                  §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initStarParticles);
                  if(_loc1_)
                  {
                     §§push(this._imageLoaderParticleStar);
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop().createBitmapClip = true;
                        if(_loc1_)
                        {
                        }
                        addr153:
                        this._component.particleContainer.addChild(this._imageLoaderParticleStar);
                        addr157:
                        return;
                        addr151:
                     }
                     addr59:
                     §§pop().bitmapClipFramerate = 12;
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(this._imageLoaderParticleStar);
                        if(_loc1_)
                        {
                        }
                        addr93:
                        §§pop().dynaMCSourceName = "particle_one";
                        addr92:
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        §§push(this._component);
                        if(_loc1_ || Boolean(this))
                        {
                           addr136:
                           §§pop().particleContainer.y = this._component.boosterpackImage.y + this._component.boosterpackImage.height / 2;
                           if(_loc1_)
                           {
                              §§goto(addr151);
                           }
                           §§goto(addr157);
                        }
                        §§goto(addr153);
                     }
                  }
                  addr90:
                  §§goto(addr92);
                  §§push(this._imageLoaderParticleStar);
               }
               §§push("gui_popups_boosterpackBook");
               if(_loc1_ || _loc1_)
               {
                  §§pop().dynaLibName = §§pop();
                  if(_loc1_)
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr92);
               }
               §§goto(addr93);
            }
            §§push(this._component);
            if(!_loc2_)
            {
               §§pop().particleContainer.x = this._component.boosterpackImage.x + this._component.boosterpackImage.width / 2;
               if(!_loc2_)
               {
                  §§goto(addr93);
               }
               §§goto(addr153);
            }
            §§goto(addr136);
         }
         §§push(this._imageLoaderParticleStar);
         if(!_loc2_)
         {
            §§goto(addr59);
         }
         §§goto(addr93);
      }
      
      private function initStarParticles(param1:BriskMCDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            addr66:
            §§push(this._imageLoaderParticleStar);
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§pop().bitmapClip);
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     addr69:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           this._particleEmiter = this.getStandardBoosterEmiter(this._imageLoaderParticleStar.bitmapClip.currentFrameBitmap.bitmapData);
                           if(_loc2_)
                           {
                              this._particleEmiter.container = this._component.particleContainer;
                              if(_loc2_)
                              {
                              }
                              addr104:
                              this._emiterIntervalId = setInterval(this.nextAnimationStep,1000);
                              if(_loc2_ || Boolean(this))
                              {
                                 addr118:
                                 sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE,this._particleEmiter);
                              }
                           }
                        }
                        clearInterval(this._emiterIntervalId);
                        if(!_loc3_)
                        {
                           §§goto(addr104);
                        }
                        §§goto(addr118);
                     }
                     §§goto(addr124);
                  }
                  §§pop();
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr124:
                  return;
               }
               addr67:
               §§goto(addr69);
               §§push(Boolean(§§pop().currentFrameBitmap));
            }
            §§goto(addr67);
            §§push(§§pop().bitmapClip);
         }
         §§goto(addr66);
         §§push(this._imageLoaderParticleStar);
      }
      
      private function getStandardBoosterEmiter(param1:BitmapData, param2:Number = 0, param3:Number = 0) : ParticleEmitterDecorator
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:ParticleStartVelocity = null;
         var _loc5_:ParticleEmitterDecorator = new ParticleEmitterDecorator();
         _loc5_.bitmapData = param1.clone();
         if(_loc7_ || Boolean(this))
         {
            _loc5_.lifeTime = 2000;
            if(_loc7_ || Boolean(param1))
            {
            }
            §§goto(addr77);
         }
         _loc5_.newParticlesPerSecond = 30;
         if(_loc7_)
         {
            _loc5_.blendMode = BlendMode.NORMAL;
            if(_loc7_)
            {
               _loc5_.addUpdater(new ParticleUseVelocity());
               if(_loc6_ && Boolean(param1))
               {
               }
               §§goto(addr77);
            }
         }
         _loc5_.addUpdater(new ParticleAcceleration(40,200));
         addr77:
         _loc4_ = new ParticleStartVelocity(350,310,360,0);
         _loc4_.offsetX = param2;
         if(_loc7_ || Boolean(param1))
         {
            _loc4_.offsetY = param3;
            if(_loc7_)
            {
               _loc5_.addInitializer(_loc4_);
               if(_loc7_ || Boolean(this))
               {
               }
               §§goto(addr131);
            }
         }
         _loc5_.addInitializer(new ParticleScale(0.6,1));
         if(_loc7_)
         {
            _loc5_.addUpdater(new ParticleAlphaFade(1600,2000));
         }
         addr131:
         return _loc5_;
      }
      
      private function getStandardRewardEmiter(param1:BitmapData, param2:Number = 0, param3:Number = 0) : ParticleEmitterDecorator
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:ParticleStartVelocity = null;
         var _loc5_:ParticleEmitterDecorator = new ParticleEmitterDecorator();
         _loc5_.bitmapData = param1.clone();
         if(_loc7_ || Boolean(param2))
         {
            _loc5_.lifeTime = 400;
            if(!_loc6_)
            {
               _loc5_.newParticlesPerSecond = 60;
               if(_loc6_ && Boolean(param2))
               {
               }
               addr65:
               _loc5_.addUpdater(new ParticleUseVelocity());
            }
            _loc5_.blendMode = BlendMode.NORMAL;
            if(!(_loc6_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         _loc4_ = new ParticleStartVelocity(350,0,360,0);
         _loc4_.offsetX = param2;
         if(_loc7_)
         {
            _loc4_.offsetY = param3;
            if(_loc7_ || Boolean(param1))
            {
               _loc5_.addInitializer(_loc4_);
            }
         }
         return _loc5_;
      }
      
      private function clearParticles() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._removeEmiterIntervalId = setInterval(this.removeEmiterParticles,1000);
            if(_loc2_)
            {
               this.nextAnimationStep();
            }
         }
      }
      
      private function removeEmiterParticles() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            clearInterval(this._removeEmiterIntervalId);
            if(_loc1_)
            {
            }
            §§goto(addr39);
         }
         sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,this._particleEmiter);
         addr39:
      }
      
      private function startItemAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            clearInterval(this._itemIntervalId);
            if(_loc2_ || _loc1_)
            {
               this._rewardItemIndex = 0;
               if(_loc1_)
               {
               }
            }
            §§goto(addr60);
         }
         this._itemIntervalId = setInterval(this.fillItemToList,1000);
         if(!_loc1_)
         {
            §§goto(addr60);
         }
         addr60:
         this.fillItemToList();
      }
      
      private function fillItemToList() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:RewardItemComponentVo = null;
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            if(this._rewardItemIndex >= this._data.rewards.length)
            {
               if(!_loc4_)
               {
                  clearInterval(this._itemIntervalId);
                  if(!_loc4_)
                  {
                     this._finishIntervalId = setInterval(this.finishAnimationStep,3000);
                  }
               }
            }
            else
            {
               _loc1_ = this._data.rewards[this._rewardItemIndex];
               if(!_loc4_)
               {
                  this._component.addRewardData(_loc1_);
                  if(_loc5_)
                  {
                  }
               }
               var _loc2_:* = this;
               var _loc3_:* = _loc2_._rewardItemIndex + 1;
               if(_loc5_ || Boolean(_loc3_))
               {
                  _loc2_._rewardItemIndex = _loc3_;
               }
            }
            §§goto(addr95);
         }
         addr95:
      }
   }
}

