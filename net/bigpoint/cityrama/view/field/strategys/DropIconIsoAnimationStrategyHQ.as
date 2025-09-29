package net.bigpoint.cityrama.view.field.strategys
{
   import com.greensock.TimelineMax;
   import com.greensock.TweenMax;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Sine;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.particles.particle.ParticleAcceleration;
   import net.bigpoint.particles.particle.ParticleAlphaFade;
   import net.bigpoint.particles.particle.ParticleEmitterDecorator;
   import net.bigpoint.particles.particle.ParticleRotation;
   import net.bigpoint.particles.particle.ParticleScale;
   import net.bigpoint.particles.particle.ParticleStartVelocity;
   import net.bigpoint.particles.particle.ParticleUseVelocity;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IFacade;
   
   public class DropIconIsoAnimationStrategyHQ extends EventDispatcher implements IDropIconAnimationStrategy
   {
      private var _applicationFacade:IFacade;
      
      private var _soundProxy:SoundProxy;
      
      private var _direction:int;
      
      private var _imageLoader:BriskMCDynaLib;
      
      private var _particleStarEmiter:ParticleEmitterDecorator;
      
      private var _finishEvent:DropIconAnimationEvent;
      
      public function DropIconIsoAnimationStrategyHQ()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               this.loadStarEmiterGraphic();
               if(_loc2_)
               {
               }
            }
            this._finishEvent = new DropIconAnimationEvent(DropIconAnimationEvent.DROP_FINISHED);
         }
      }
      
      private static function getStandardBoosterEmiter(param1:BitmapData, param2:Number = 0, param3:Number = 0) : ParticleEmitterDecorator
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ParticleStartVelocity = null;
         var _loc5_:ParticleEmitterDecorator = null;
         _loc5_ = new ParticleEmitterDecorator();
         _loc5_.bitmapData = param1.clone();
         if(_loc7_)
         {
            _loc5_.lifeTime = 300;
            if(_loc7_)
            {
            }
            §§goto(addr39);
         }
         _loc5_.newParticlesPerSecond = 12;
         if(_loc7_)
         {
            addr39:
            _loc5_.blendMode = BlendMode.NORMAL;
            if(_loc7_)
            {
               _loc5_.addUpdater(new ParticleUseVelocity());
               if(_loc7_ || Boolean(param2))
               {
                  _loc5_.addUpdater(new ParticleAcceleration(140,140));
               }
            }
            §§goto(addr69);
         }
         addr69:
         _loc4_ = new ParticleStartVelocity(200,1,360,0);
         _loc4_.offsetX = param2;
         if(!(_loc8_ && DropIconIsoAnimationStrategyHQ))
         {
            _loc4_.offsetY = param3;
            if(_loc7_)
            {
               _loc5_.addInitializer(_loc4_);
               if(_loc8_ && Boolean(param2))
               {
               }
               _loc5_.addUpdater(new ParticleAlphaFade(0,400));
               addr110:
            }
            _loc5_.addInitializer(new ParticleScale(0.6,2));
            if(!_loc8_)
            {
               §§goto(addr110);
            }
         }
         var _loc6_:ParticleRotation = new ParticleRotation(180);
         if(!(_loc8_ && Boolean(param3)))
         {
            _loc5_.addInitializer(_loc6_);
            if(_loc7_)
            {
               _loc5_.addUpdater(_loc6_);
            }
         }
         return _loc5_;
      }
      
      public function prepare(param1:IFacade) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._applicationFacade = param1;
            if(_loc3_ || Boolean(param1))
            {
               this._soundProxy = this._applicationFacade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            }
         }
      }
      
      public function drop(param1:DisplayObject, param2:DropIconVO) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:TimelineMax = null;
         var _loc4_:TweenMax = null;
         var _loc5_:TweenMax = null;
         if(_loc10_ || Boolean(_loc3_))
         {
            param1.cacheAsBitmap = true;
            if(_loc10_)
            {
               §§push(param1 is Sprite);
               if(!(_loc9_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc10_)
                     {
                        if((param1 as Sprite).numChildren)
                        {
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                        }
                     }
                     addr75:
                     ((param1 as Sprite).getChildAt(0) as Bitmap).smoothing = true;
                  }
               }
               addr67:
               if(§§pop())
               {
                  if(!(_loc9_ && Boolean(param2)))
                  {
                     §§goto(addr75);
                  }
               }
            }
            §§goto(addr67);
            §§push((param1 as Sprite).getChildAt(0) is Bitmap);
         }
         §§push(50);
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            §§push(§§pop() + 100 * Math.random());
            if(_loc10_ || Boolean(param2))
            {
               addr119:
               §§push(this._direction);
               if(!_loc9_)
               {
                  if(§§pop() == 0)
                  {
                     if(_loc9_)
                     {
                     }
                     addr121:
                     §§push(§§pop());
                  }
                  else
                  {
                     §§push(-1);
                  }
               }
               §§goto(addr121);
               §§push(§§pop() * §§pop());
            }
            §§push(1);
            if(_loc10_)
            {
               §§push(§§pop());
            }
            else
            {
               §§goto(addr119);
            }
            §§goto(addr119);
         }
         var _loc6_:* = §§pop();
         if(!_loc9_)
         {
            var _loc7_:* = this;
            §§push(_loc7_._direction);
            if(_loc10_)
            {
               §§push(§§pop() + 1);
            }
            var _loc8_:* = §§pop();
            if(!_loc9_)
            {
               _loc7_._direction = _loc8_;
            }
            if(!_loc9_)
            {
               if(this._direction > 1)
               {
                  if(_loc10_)
                  {
                  }
               }
               addr160:
               this._soundProxy.playBounce();
            }
            §§goto(addr163);
         }
         this._direction = 0;
         if(_loc10_)
         {
            §§goto(addr160);
         }
         addr163:
         _loc3_ = new TimelineMax();
         _loc4_ = TweenMax.fromTo(param1,1.5,{"x":param2.startPoint.x - param1.width / 2},{
            "onComplete":this.waitForIt,
            "onCompleteParams":[param1,_loc3_,param2],
            "ease":Sine.easeOut,
            "bezierThrough":[{"x":param2.startPoint.x + _loc6_ * 0.5},{"x":param2.startPoint.x + _loc6_}]
         });
         _loc5_ = TweenMax.fromTo(param1,1.5,{"y":param2.startPoint.y - param1.height / 2},{
            "ease":Bounce.easeOut,
            "bezierThrough":[{"y":param2.startPoint.y - 150},{"y":param2.startPoint.y}]
         });
         if(!(_loc9_ && Boolean(param1)))
         {
            _loc3_.appendMultiple([_loc4_,_loc5_]);
            if(!_loc9_)
            {
               _loc3_.play();
            }
         }
      }
      
      private function waitForIt(param1:DisplayObject, param2:TimelineMax, param3:DropIconVO) : void
      {
         var $icon:DisplayObject;
         var timeline:TimelineMax;
         var $data:DropIconVO;
         var particle:ParticleEmitterDecorator;
         var onDropIconOver:Function;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc5_)
         {
            §§push(null);
            if(_loc6_)
            {
               §§pop().§§slot[4] = §§pop();
               if(_loc6_)
               {
                  §§goto(addr212);
               }
               addr140:
               §§push(§§newactivation());
               if(_loc6_ || Boolean(this))
               {
                  addr148:
                  (§§pop().§§slot[1] as Sprite).addEventListener(MouseEvent.ROLL_OVER,onDropIconOver);
                  if(_loc6_)
                  {
                     addr158:
                     §§push(§§newactivation());
                     if(_loc6_ || Boolean(this))
                     {
                     }
                     addr204:
                     (§§pop().§§slot[1] as Sprite).mouseChildren = true;
                     if(!_loc5_)
                     {
                        addr211:
                        addr212:
                        §§push(§§newactivation());
                        if(!_loc5_)
                        {
                           §§push(null);
                        }
                        §§pop().§§slot[4] = this._particleStarEmiter;
                        return;
                        §§push(§§newactivation());
                     }
                     §§goto(addr212);
                  }
                  §§push(§§newactivation());
                  if(_loc6_)
                  {
                  }
                  §§goto(addr204);
               }
               (§§pop().§§slot[1] as Sprite).parent.mouseChildren = true;
               if(_loc6_ || Boolean(this))
               {
                  addr196:
                  §§push(§§newactivation());
                  if(_loc6_ || Boolean(param2))
                  {
                     §§goto(addr204);
                  }
               }
               §§goto(addr212);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc6_ || Boolean(param2))
            {
               §§push(§§newactivation());
               if(_loc6_ || Boolean(this))
               {
                  §§pop().§§slot[1] = param1;
                  if(_loc6_)
                  {
                     §§push(§§newactivation());
                     if(_loc6_ || Boolean(param2))
                     {
                        §§pop().§§slot[2] = param2;
                        if(_loc6_)
                        {
                           §§push(§§newactivation());
                           if(_loc6_)
                           {
                              §§pop().§§slot[3] = param3;
                              if(_loc5_)
                              {
                              }
                              §§goto(addr212);
                           }
                           §§goto(addr204);
                        }
                        §§goto(addr140);
                     }
                  }
                  §§push(§§newactivation());
                  if(_loc6_ || Boolean(param3))
                  {
                     §§pop().§§slot[5] = function(param1:MouseEvent = null):void
                     {
                        if(param1)
                        {
                           param1.stopPropagation();
                           if(particle != null)
                           {
                              particle.startX = $icon.width / 2;
                              particle.startY = $icon.height / 2;
                              particle.container = $icon as Sprite;
                           }
                           TweenMax.to($icon as Sprite,0.2,{
                              "transformAroundCenter":{
                                 "scaleX":0.8,
                                 "scaleY":0.8
                              },
                              "yoyo":true,
                              "ease":Bounce.easeOut,
                              "onComplete":resumeCollect,
                              "onCompleteParams":[$icon,particle,$data]
                           });
                        }
                        else
                        {
                           resumeCollect($icon as Sprite,null,$data);
                        }
                        ($icon as Sprite).removeEventListener(MouseEvent.ROLL_OVER,onDropIconOver);
                        ($icon as Sprite).mouseEnabled = false;
                        ($icon as Sprite).mouseChildren = false;
                        TweenMax.killDelayedCallsTo(onDropIconOver);
                     };
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§newactivation());
                        if(_loc6_ || Boolean(param3))
                        {
                        }
                        addr129:
                        if(§§pop().§§slot[1] is Sprite)
                        {
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§goto(addr140);
                           }
                        }
                        §§goto(addr211);
                     }
                     addr121:
                     §§push(§§newactivation());
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr129);
                     }
                     §§goto(addr148);
                  }
                  §§goto(addr204);
               }
               §§pop().§§slot[2].pause();
               if(!_loc5_)
               {
                  TweenMax.delayedCall(2,onDropIconOver);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr121);
                  }
                  §§goto(addr148);
               }
               §§goto(addr212);
            }
            §§goto(addr158);
         }
         (§§pop().§§slot[1] as Sprite).mouseEnabled = true;
         if(_loc6_)
         {
            §§goto(addr148);
         }
         §§goto(addr196);
      }
      
      private function resumeCollect(param1:Sprite, param2:ParticleEmitterDecorator, param3:DropIconVO) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_)
         {
            (param1 as Sprite).getChildAt(0).visible = false;
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr51);
         }
         if(param2)
         {
            if(_loc6_)
            {
               TweenMax.delayedCall(0.5,this._applicationFacade.sendNotification,[ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,param2]);
            }
         }
         addr51:
         param2 = null;
         var _loc4_:DropIconAnimationEvent = new DropIconAnimationEvent(DropIconAnimationEvent.DROP_FINISHED);
         _loc4_.data = param3;
         if(!_loc5_)
         {
            _loc4_.data.isoTo2D = true;
            if(!_loc5_)
            {
               param3.startPoint = new Point(param1.x,param1.y);
               if(_loc6_)
               {
                  dispatchEvent(_loc4_);
                  if(_loc6_ || Boolean(this))
                  {
                     RandomUtilities.cleanRemoveChild(param1);
                  }
               }
            }
         }
      }
      
      private function loadStarEmiterGraphic() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._imageLoader = new BriskMCDynaLib();
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this._imageLoader);
               if(!_loc1_)
               {
                  §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initParticles);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this._imageLoader);
                     if(!_loc1_)
                     {
                        §§pop().createBitmapClip = true;
                        if(_loc2_)
                        {
                           §§push(this._imageLoader);
                           if(_loc2_ || Boolean(this))
                           {
                              §§pop().bitmapClipFramerate = 12;
                              if(_loc1_)
                              {
                              }
                           }
                        }
                        §§push(this._imageLoader);
                        if(_loc2_)
                        {
                        }
                     }
                     §§push("particle_dropicon");
                     if(!(_loc1_ && _loc1_))
                     {
                        §§pop().dynaMCSourceName = §§pop();
                        if(!_loc1_)
                        {
                           §§push(this._imageLoader);
                           if(_loc2_)
                           {
                              §§push("gui_infield_dropIcons");
                           }
                        }
                     }
                     §§pop().dynaLibName = §§pop();
                     if(_loc1_)
                     {
                     }
                  }
               }
               addr108:
               §§pop().forceExternalCreation();
            }
            §§goto(addr108);
            §§push(this._imageLoader);
         }
      }
      
      private function initParticles(param1:BriskMCDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this._particleStarEmiter == null)
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr74:
                  §§push(this._imageLoader);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc2_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(_loc2_)
                        {
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§pop();
                                 if(_loc3_)
                                 {
                                 }
                                 addr118:
                                 this._particleStarEmiter = getStandardBoosterEmiter(this._imageLoader.bitmapClip.currentFrameBitmap.bitmapData);
                              }
                              addr110:
                              if(§§pop())
                              {
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    §§goto(addr118);
                                 }
                              }
                           }
                           addr91:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr110);
                     }
                     addr95:
                     §§pop();
                     if(!_loc3_)
                     {
                        addr108:
                        §§goto(addr110);
                        §§push(Boolean(this._imageLoader.bitmapClip.currentFrameBitmap));
                     }
                  }
                  §§push(§§pop().bitmapClip);
                  if(_loc2_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr91);
                     }
                     §§goto(addr95);
                  }
                  §§goto(addr108);
               }
            }
            return;
         }
         §§push(this._imageLoader);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr74);
         }
         §§goto(addr108);
      }
      
      public function get finishEvent() : DropIconAnimationEvent
      {
         return this._finishEvent;
      }
   }
}

