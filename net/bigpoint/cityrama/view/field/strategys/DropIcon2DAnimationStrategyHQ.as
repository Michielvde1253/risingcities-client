package net.bigpoint.cityrama.view.field.strategys
{
   import com.greensock.TimelineMax;
   import com.greensock.TweenMax;
   import com.greensock.easing.Sine;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.DisplayObject;
   import flash.display.GradientType;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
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
   
   public class DropIcon2DAnimationStrategyHQ extends EventDispatcher implements IDropIconAnimationStrategy
   {
      private var _applicationFacade:IFacade;
      
      private var _soundProxy:SoundProxy;
      
      private var _particleDotEmitter:ParticleEmitterDecorator;
      
      private var _subLevelAnimationLoader:BriskMCDynaLib;
      
      private var _subLevelAnimation:BitmapClip;
      
      public function DropIcon2DAnimationStrategyHQ()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!_loc2_)
            {
               this.loadSubLevelAnimation();
               if(!_loc2_)
               {
                  this._particleDotEmitter = getStandardHUDReachEmitter();
               }
            }
         }
      }
      
      private static function getStandardBoosterEmiter(param1:BitmapData, param2:Number = 0, param3:Number = 0) : ParticleEmitterDecorator
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ParticleStartVelocity = null;
         var _loc5_:ParticleEmitterDecorator = null;
         _loc5_ = new ParticleEmitterDecorator();
         _loc5_.bitmapData = param1.clone();
         if(!(_loc7_ && Boolean(param1)))
         {
            _loc5_.lifeTime = 300;
            if(!_loc7_)
            {
               _loc5_.newParticlesPerSecond = 12;
               if(_loc8_)
               {
               }
            }
            _loc5_.addUpdater(new ParticleAcceleration(140,140));
            addr70:
            _loc4_ = new ParticleStartVelocity(200,1,360,0);
            _loc4_.offsetX = param2;
            if(_loc8_ || Boolean(param3))
            {
               _loc4_.offsetY = param3;
               if(_loc8_)
               {
                  _loc5_.addInitializer(_loc4_);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     _loc5_.addInitializer(new ParticleScale(0.6,2));
                     if(_loc7_)
                     {
                     }
                  }
               }
               §§goto(addr124);
            }
            _loc5_.addUpdater(new ParticleAlphaFade(0,400));
            addr124:
            var _loc6_:ParticleRotation = new ParticleRotation(180);
            if(_loc8_ || Boolean(param1))
            {
               _loc5_.addInitializer(_loc6_);
               if(_loc7_)
               {
               }
               §§goto(addr144);
            }
            _loc5_.addUpdater(_loc6_);
            addr144:
            return _loc5_;
            addr57:
         }
         _loc5_.blendMode = BlendMode.NORMAL;
         if(!_loc7_)
         {
            _loc5_.addUpdater(new ParticleUseVelocity());
            if(_loc8_)
            {
            }
            §§goto(addr70);
         }
         §§goto(addr57);
      }
      
      public static function getStandardHUDReachEmitter() : ParticleEmitterDecorator
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ParticleStartVelocity = null;
         var _loc1_:BitmapData = getCircle();
         var _loc3_:ParticleEmitterDecorator = new ParticleEmitterDecorator();
         if(_loc5_)
         {
            _loc3_.bitmapData = _loc1_.clone();
            if(!_loc4_)
            {
               _loc3_.lifeTime = 800;
               if(!_loc4_)
               {
                  _loc3_.newParticlesPerSecond = 100;
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     _loc3_.blendMode = BlendMode.NORMAL;
                     if(_loc5_ || DropIcon2DAnimationStrategyHQ)
                     {
                     }
                     §§goto(addr88);
                  }
               }
            }
            _loc3_.startVariationWidth = 150;
            if(_loc4_ && Boolean(_loc2_))
            {
            }
            §§goto(addr82);
         }
         _loc3_.addUpdater(new ParticleUseVelocity());
         if(_loc5_)
         {
            addr82:
            _loc3_.addUpdater(new ParticleAcceleration(100,1000));
            §§goto(addr88);
         }
         addr88:
         _loc2_ = new ParticleStartVelocity(50,180,360,1);
         if(_loc5_ || Boolean(_loc2_))
         {
            _loc2_.offsetX = 0;
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               _loc2_.offsetY = 0;
               if(!_loc4_)
               {
                  _loc3_.addInitializer(_loc2_);
                  if(_loc4_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr149);
            }
            _loc3_.addInitializer(new ParticleScale(0.5,1));
            if(_loc5_)
            {
            }
            §§goto(addr149);
         }
         _loc3_.addUpdater(new ParticleAlphaFade(0,800));
         addr149:
         return _loc3_;
      }
      
      private static function getCircle() : BitmapData
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:Sprite = new Sprite();
         var _loc2_:int = 20;
         if(!_loc5_)
         {
            _loc1_.graphics.beginGradientFill(GradientType.RADIAL,[16776960,16777096],[0.8,0],[0,_loc2_]);
            if(!_loc5_)
            {
               _loc1_.graphics.drawCircle(0,0,_loc2_);
               if(_loc5_)
               {
               }
               §§goto(addr56);
            }
         }
         _loc1_.graphics.endFill();
         addr56:
         var _loc3_:BitmapData = new BitmapData(_loc1_.width,_loc1_.height,true,0);
         var _loc4_:Matrix = new Matrix();
         _loc4_.translate(_loc1_.width / 2,_loc1_.height / 2);
         if(!(_loc5_ && DropIcon2DAnimationStrategyHQ))
         {
            _loc3_.lock();
            if(!_loc5_)
            {
               _loc3_.draw(_loc1_,_loc4_);
               if(!_loc5_)
               {
                  _loc3_.unlock();
               }
            }
         }
         return _loc3_;
      }
      
      private function loadSubLevelAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._subLevelAnimationLoader = new BriskMCDynaLib();
            if(_loc1_)
            {
               §§push(this._subLevelAnimationLoader);
               if(_loc1_)
               {
                  §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initSubLevelAnimation);
                  if(!_loc2_)
                  {
                     §§push(this._subLevelAnimationLoader);
                     if(_loc1_)
                     {
                     }
                     addr56:
                     §§pop().bitmapClipFramerate = 40;
                     if(_loc1_ || _loc1_)
                     {
                        addr65:
                        §§push(this._subLevelAnimationLoader);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push("sublevel_dropAnimation");
                           if(!(_loc2_ && _loc1_))
                           {
                              §§pop().dynaMCSourceName = §§pop();
                              if(_loc1_)
                              {
                              }
                           }
                           addr97:
                           §§pop().dynaLibName = §§pop();
                           if(_loc2_)
                           {
                           }
                        }
                        addr102:
                        §§pop().forceExternalCreation();
                     }
                  }
                  §§goto(addr102);
                  §§push(this._subLevelAnimationLoader);
               }
               §§pop().createBitmapClip = true;
               if(!_loc2_)
               {
                  §§push(this._subLevelAnimationLoader);
                  if(!_loc2_)
                  {
                     §§goto(addr56);
                  }
                  §§goto(addr102);
               }
               §§goto(addr65);
            }
            §§push(this._subLevelAnimationLoader);
            if(_loc1_)
            {
               §§goto(addr97);
               §§push("gui_infield_dropIcons");
            }
            §§goto(addr65);
         }
      }
      
      private function initSubLevelAnimation(param1:BriskMCDynaLibEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this._subLevelAnimationLoader);
            if(_loc3_)
            {
               §§pop().removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initSubLevelAnimation);
               if(_loc2_)
               {
               }
               §§goto(addr40);
            }
            §§goto(addr36);
         }
         addr36:
         if(§§pop().bitmapClip)
         {
            if(!_loc2_)
            {
               §§goto(addr40);
            }
         }
         addr40:
         this._subLevelAnimation = this._subLevelAnimationLoader.bitmapClip;
         this._subLevelAnimationLoader;
      }
      
      public function prepare(param1:IFacade) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._applicationFacade = param1;
            if(!_loc3_)
            {
               this._soundProxy = this._applicationFacade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            }
         }
      }
      
      public function drop(param1:DisplayObject, param2:DropIconVO) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:TweenMax = null;
         if(_loc6_ || Boolean(param1))
         {
            param1.cacheAsBitmap = true;
            if(_loc6_)
            {
               §§push(param1 is Sprite);
               if(_loc6_)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        if((param1 as Sprite).numChildren)
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        addr71:
                        §§push(param2.isSubLevelDrop);
                     }
                     §§push((param1 as Sprite).getChildAt(0) is Bitmap);
                     if(_loc6_)
                     {
                        if(§§pop())
                        {
                           if(_loc6_)
                           {
                              ((param1 as Sprite).getChildAt(0) as Bitmap).smoothing = true;
                              if(_loc7_)
                              {
                              }
                              addr103:
                              Sprite(param1).addChild(this._subLevelAnimation);
                              if(!(_loc7_ && Boolean(param2)))
                              {
                                 addr123:
                                 §§push(this._subLevelAnimation);
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    addr133:
                                    §§pop().frame = 1;
                                    addr132:
                                    if(_loc6_)
                                    {
                                    }
                                 }
                                 §§pop().play();
                              }
                           }
                        }
                        §§goto(addr71);
                     }
                  }
                  §§goto(addr139);
               }
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§push(this._subLevelAnimation);
                     if(!_loc7_)
                     {
                        if(§§pop())
                        {
                           if(_loc7_ && Boolean(param1))
                           {
                           }
                           §§goto(addr123);
                        }
                     }
                     §§goto(addr132);
                  }
               }
               addr139:
               var _loc3_:Point = param2.destinationElement.localToGlobal(new Point());
               if(_loc6_)
               {
                  §§goto(addr225);
               }
               §§push(TweenMax.to(param1,1.2,{
                  "delay":0,
                  "bezier":[{
                     "x":_loc3_.x,
                     "y":_loc3_.y / 10
                  },{
                     "x":_loc3_.x,
                     "y":_loc3_.y
                  }]
               }));
               if(!(_loc7_ && Boolean(param1)))
               {
                  _loc4_ = §§pop();
               }
               else
               {
                  addr225:
                  if(!param2.isSubLevelDrop)
                  {
                     §§push(TweenMax.to(param1,1,{
                        "delay":0,
                        "ease":Sine.easeOut,
                        "bezierThrough":[{
                           "x":(param1 as Sprite).x + 20,
                           "y":(param1 as Sprite).y
                        },{
                           "x":_loc3_.x,
                           "y":_loc3_.y
                        }]
                     }));
                  }
                  _loc4_ = §§pop();
                  §§goto(addr227);
               }
               addr227:
               var _loc5_:TimelineMax = new TimelineMax({
                  "onComplete":this.collectComplete,
                  "onCompleteParams":[param1,param2]
               });
               _loc5_.append(_loc4_);
               if(!_loc7_)
               {
                  _loc5_.play();
               }
               return;
            }
            §§goto(addr123);
            §§push(this._subLevelAnimation);
         }
         §§push(this._subLevelAnimation);
         if(_loc6_ || Boolean(_loc3_))
         {
            §§push(60);
            if(_loc6_)
            {
               §§pop().x = §§pop();
               if(!_loc7_)
               {
                  §§goto(addr103);
               }
               §§goto(addr123);
            }
         }
         §§goto(addr133);
      }
      
      private function collectComplete(param1:DisplayObject, param2:DropIconVO) : void
      {
         var $icon:DisplayObject;
         var $data:DropIconVO;
         var remove:Function;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(§§newactivation());
         if(_loc5_ || Boolean(this))
         {
            §§pop().§§slot[3] = null;
            if(_loc5_ || Boolean(param2))
            {
               §§push(§§newactivation());
               if(_loc5_)
               {
                  §§pop().§§slot[1] = param1;
                  addr124:
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(§§newactivation());
                     if(_loc5_)
                     {
                     }
                     addr86:
                     §§push(§§pop().§§slot[2]);
                     if(_loc5_)
                     {
                        addr134:
                        §§push(§§pop().isSubLevelDrop);
                        if(!_loc4_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 if(Sprite($icon).numChildren > 1)
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    addr247:
                                    return;
                                    addr243:
                                 }
                              }
                              addr131:
                              §§push(§§newactivation());
                           }
                        }
                        if(!§§pop())
                        {
                           addr226:
                           if(_loc5_ || Boolean(param1))
                           {
                              §§push(this._particleDotEmitter);
                              if(!_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop().§§slot[1].width / 2);
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§pop().startX = §§pop();
                                       addr187:
                                       if(_loc5_)
                                       {
                                          §§push(this._particleDotEmitter);
                                          if(!_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc5_ || Boolean(this))
                                             {
                                                §§push(§§pop().§§slot[1].height / 2);
                                             }
                                          }
                                       }
                                       §§push(this._particleDotEmitter);
                                    }
                                    §§pop().startY = §§pop();
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr187);
                                    }
                                    §§goto(addr247);
                                 }
                                 addr190:
                                 §§pop().container = §§pop().§§slot[2].destinationElement as Sprite;
                                 if(_loc5_)
                                 {
                                    this._applicationFacade.sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE,this._particleDotEmitter);
                                    if(_loc4_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr247);
                                 }
                              }
                              §§goto(addr190);
                              §§push(§§newactivation());
                           }
                           §§push(this._soundProxy);
                           if(_loc5_ || Boolean(param2))
                           {
                              §§pop().playCollectXP();
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 §§goto(addr243);
                              }
                           }
                           else
                           {
                              addr246:
                              §§pop().playCollect();
                           }
                           §§goto(addr247);
                        }
                        if(ServerResConst.RESOURCE_EXPERIENCE == $data.type)
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr226);
                           }
                           §§goto(addr247);
                        }
                        else
                        {
                           §§push(this._soundProxy);
                        }
                        §§goto(addr246);
                     }
                     §§goto(addr134);
                     §§push(§§pop().isSubLevelDrop);
                  }
                  TweenMax.delayedCall(1,remove);
                  if(_loc5_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr247);
               }
               §§pop().§§slot[2] = param2;
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§pop().§§slot[3] = function():void
                     {
                        if(!$data.isSubLevelDrop)
                        {
                           _applicationFacade.sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,_particleDotEmitter);
                        }
                        RandomUtilities.cleanRemoveChild($icon);
                        if(_subLevelAnimation)
                        {
                           _subLevelAnimation.stop();
                        }
                     };
                     if(!(_loc4_ && _loc3_))
                     {
                        Sprite($icon).getChildAt(0).visible = false;
                        if(_loc5_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§goto(addr86);
                           }
                        }
                        §§goto(addr124);
                     }
                     §§goto(addr131);
                  }
               }
               §§goto(addr226);
            }
            Sprite($icon).removeChildAt(1);
            if(!_loc4_)
            {
               §§goto(addr124);
            }
            §§goto(addr247);
         }
         §§goto(addr86);
         §§push(§§pop().§§slot[2]);
      }
      
      public function get finishEvent() : DropIconAnimationEvent
      {
         return null;
      }
   }
}

