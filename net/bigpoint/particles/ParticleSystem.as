package net.bigpoint.particles
{
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   
   public class ParticleSystem
   {
      private var particlePool:Vector.<Particle>;
      
      private var emitter:Vector.<ParticleEmitter>;
      
      private var oldTime:int;
      
      private var currentTime:int;
      
      private var elapsedSeconds:Number;
      
      private var currentEmitterIndex:uint;
      
      private var numberOfEmitters:uint;
      
      private var currentEmitter:ParticleEmitter;
      
      private var numberOfNewParticles:Number = 0;
      
      private var numberOfWholeNewParticles:uint = 0;
      
      private var inactiveParticles:int = 0;
      
      private var currentParticle:Particle;
      
      private var _cleanPoolDelay:int = 90;
      
      private var _potentialCleanUpdates:int = 0;
      
      private var _timerId:uint = 0;
      
      public function ParticleSystem()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.particlePool = new Vector.<Particle>();
            if(!_loc1_)
            {
               this.emitter = new Vector.<ParticleEmitter>();
               if(_loc1_ && _loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         this.oldTime = getTimer();
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
         addr69:
      }
      
      public function purge() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:* = 0;
         var _loc1_:uint = this.particlePool.length;
         var _loc2_:Vector.<Particle> = new Vector.<Particle>(_loc1_);
         var _loc4_:* = 0;
         if(!(_loc6_ && Boolean(_loc1_)))
         {
            _loc3_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc3_);
            while(true)
            {
               if(§§pop() >= _loc1_)
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     addr124:
                     _loc2_.length = _loc4_;
                     if(!_loc6_)
                     {
                        break;
                     }
                  }
                  this.inactiveParticles = 0;
                  addr134:
                  if(_loc6_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr166);
               }
               if(this.particlePool[_loc3_].active)
               {
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     _loc2_[_loc4_] = this.particlePool[_loc3_];
                     if(_loc5_)
                     {
                        §§push(_loc4_);
                        if(_loc5_)
                        {
                           §§push(§§pop() + 1);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(§§pop());
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc6_ && Boolean(_loc2_))
                                 {
                                 }
                              }
                              addr102:
                              §§push(§§pop() + 1);
                           }
                           §§push(§§pop());
                           if(_loc6_ && Boolean(_loc2_))
                           {
                              continue;
                           }
                        }
                        _loc3_ = §§pop();
                        if(!_loc5_)
                        {
                           break;
                        }
                        continue loop0;
                     }
                     §§goto(addr124);
                  }
               }
               §§push(_loc3_);
               if(!_loc6_)
               {
                  §§goto(addr102);
                  if(this.particlePool.length == 0)
                  {
                     if(_loc5_ || Boolean(this))
                     {
                        addr163:
                        this._timerId = 0;
                     }
                  }
                  addr166:
               }
               continue;
               return;
            }
            this.particlePool = _loc2_;
            if(_loc5_)
            {
               §§goto(addr134);
            }
            §§goto(addr163);
         }
      }
      
      private function update() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            this.currentTime = getTimer();
            if(_loc6_ || _loc1_)
            {
               this.elapsedSeconds = Number(this.currentTime - this.oldTime) / 1000;
               if(!(_loc7_ && _loc2_))
               {
                  this.currentEmitterIndex = 0;
                  if(_loc6_)
                  {
                     this.numberOfEmitters = this.emitter.length;
                     addr133:
                     if(!_loc7_)
                     {
                        §§push(this);
                        if(!_loc7_)
                        {
                           addr73:
                           if(this.numberOfEmitters != 0)
                           {
                              §§push(this.emitter[this.currentEmitterIndex]);
                           }
                           §§pop().currentEmitter = §§pop();
                           if(_loc6_ || _loc1_)
                           {
                              this.numberOfNewParticles = 0;
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 this.numberOfWholeNewParticles = 0;
                                 if(_loc7_)
                                 {
                                 }
                                 addr146:
                                 §§push(this.currentEmitter);
                                 §§push(this.numberOfNewParticles);
                                 if(_loc6_ || _loc3_)
                                 {
                                    §§push(§§pop() - this.numberOfWholeNewParticles);
                                 }
                                 §§pop().rest = §§pop();
                              }
                           }
                        }
                        §§goto(addr73);
                        §§push(null);
                     }
                     this.numberOfWholeNewParticles = uint(this.numberOfNewParticles);
                     if(_loc6_ || _loc3_)
                     {
                        §§goto(addr146);
                     }
                  }
               }
               addr161:
               var _loc1_:uint = this.particlePool.length;
               var _loc2_:* = 0;
               loop0:
               while(true)
               {
                  §§push(_loc2_);
                  if(!_loc7_)
                  {
                     loop1:
                     while(true)
                     {
                        if(§§pop() >= _loc1_)
                        {
                           if(_loc6_)
                           {
                              while(true)
                              {
                                 §§push(this.numberOfWholeNewParticles);
                                 if(!(_loc7_ && Boolean(_loc1_)))
                                 {
                                    §§push(0);
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       while(true)
                                       {
                                          if(§§pop() > §§pop())
                                          {
                                             if(!(_loc7_ && _loc3_))
                                             {
                                                while(true)
                                                {
                                                   this.initializeParticle(true);
                                                   if(_loc7_ && _loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push(this.numberOfWholeNewParticles);
                                             }
                                          }
                                          while(true)
                                          {
                                             §§push(this.numberOfWholeNewParticles);
                                             if(_loc6_)
                                             {
                                                break loop0;
                                             }
                                          }
                                       }
                                    }
                                    loop3:
                                    while(true)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(!_loc7_)
                                          {
                                             while(true)
                                             {
                                                this.gotoNextEmitter();
                                                if(_loc6_ || Boolean(_loc1_))
                                                {
                                                }
                                                break loop3;
                                             }
                                             addr497:
                                          }
                                       }
                                       §§goto(addr506);
                                    }
                                    addr494:
                                 }
                                 while(true)
                                 {
                                    break loop1;
                                 }
                              }
                              addr452:
                           }
                           addr510:
                           §§push(Number(this.inactiveParticles) / Number(this.particlePool.length));
                           if(_loc7_ && Boolean(this))
                           {
                           }
                           addr528:
                           var _loc3_:* = §§pop();
                           if(!_loc7_)
                           {
                              if(_loc3_ > 0.3)
                              {
                                 if(_loc6_ || Boolean(_loc1_))
                                 {
                                    var _loc4_:* = this;
                                    §§push(_loc4_._potentialCleanUpdates);
                                    if(!(_loc7_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop() + 1);
                                    }
                                    var _loc5_:* = §§pop();
                                    if(_loc6_)
                                    {
                                       _loc4_._potentialCleanUpdates = _loc5_;
                                    }
                                    if(_loc6_)
                                    {
                                       if(this._potentialCleanUpdates >= this._cleanPoolDelay)
                                       {
                                          if(_loc6_ || Boolean(_loc2_))
                                          {
                                             this.purge();
                                             if(_loc6_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 this._potentialCleanUpdates = 0;
                                 if(_loc6_ || Boolean(_loc1_))
                                 {
                                    addr597:
                                    this.oldTime = this.currentTime;
                                 }
                              }
                              return;
                           }
                           §§goto(addr597);
                        }
                        else
                        {
                           this.currentParticle = this.particlePool[_loc2_];
                           if(_loc6_)
                           {
                              §§push(this.currentParticle);
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop().active);
                                 if(!_loc7_)
                                 {
                                    if(§§pop())
                                    {
                                       addr416:
                                       if(_loc6_ || Boolean(this))
                                       {
                                          §§push(this.currentParticle);
                                          if(_loc6_)
                                          {
                                             §§push(§§pop().birthTime + this.currentParticle.lifeTime);
                                             if(!_loc7_)
                                             {
                                                if(§§pop() < this.currentTime)
                                                {
                                                   if(!_loc7_)
                                                   {
                                                      §§push(this.currentParticle);
                                                      if(_loc6_ || Boolean(_loc1_))
                                                      {
                                                         §§pop().active = false;
                                                         if(!(_loc7_ && _loc3_))
                                                         {
                                                            §§push(this.currentParticle);
                                                            if(!(_loc7_ && _loc3_))
                                                            {
                                                               §§push(null);
                                                               if(_loc6_ || Boolean(_loc2_))
                                                               {
                                                                  §§pop().emitter = §§pop();
                                                                  if(_loc6_ || Boolean(_loc2_))
                                                                  {
                                                                     §§push(this.currentParticle);
                                                                     if(!(_loc7_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§push(null);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr320:
                                                                        §§pop().emitter.updateParticle(this.currentParticle,this.elapsedSeconds,this.currentTime);
                                                                        if(_loc6_)
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr477);
                                                                  }
                                                                  addr276:
                                                                  §§push(this.currentParticle);
                                                                  if(_loc7_)
                                                                  {
                                                                  }
                                                               }
                                                               §§pop().bitmapData = §§pop();
                                                               if(_loc6_ || Boolean(_loc2_))
                                                               {
                                                                  §§goto(addr276);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr510);
                                                      }
                                                   }
                                                   addr286:
                                                   _loc4_ = this;
                                                   §§push(_loc4_.inactiveParticles);
                                                   if(_loc6_ || Boolean(_loc1_))
                                                   {
                                                      §§push(§§pop() + 1);
                                                   }
                                                   _loc5_ = §§pop();
                                                   if(_loc6_)
                                                   {
                                                      _loc4_.inactiveParticles = _loc5_;
                                                   }
                                                   if(_loc7_)
                                                   {
                                                   }
                                                   this.initializeParticle();
                                                   if(_loc7_)
                                                   {
                                                      continue loop0;
                                                   }
                                                   _loc4_ = this;
                                                   §§push(_loc4_.inactiveParticles);
                                                   if(!(_loc7_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop() - 1);
                                                   }
                                                   _loc5_ = §§pop();
                                                   if(_loc6_)
                                                   {
                                                      _loc4_.inactiveParticles = _loc5_;
                                                   }
                                                   if(!_loc7_)
                                                   {
                                                      addr392:
                                                      §§push(this.numberOfWholeNewParticles);
                                                      if(_loc6_)
                                                      {
                                                         addr396:
                                                         §§push(0);
                                                         if(!(_loc7_ && _loc3_))
                                                         {
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(_loc6_)
                                                               {
                                                                  this.gotoNextEmitter();
                                                                  if(_loc7_ && Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr477);
                                                            }
                                                         }
                                                         break;
                                                      }
                                                      addr424:
                                                      §§push(§§pop() + 1);
                                                      if(_loc6_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!(_loc6_ || Boolean(_loc2_)))
                                                         {
                                                            continue;
                                                         }
                                                         _loc2_ = §§pop();
                                                         if(_loc6_ || _loc3_)
                                                         {
                                                            continue loop0;
                                                         }
                                                         §§goto(addr510);
                                                      }
                                                   }
                                                   §§goto(addr497);
                                                }
                                                else
                                                {
                                                   §§push(this.currentParticle);
                                                   if(_loc6_)
                                                   {
                                                      §§goto(addr320);
                                                   }
                                                }
                                                addr332:
                                                §§push(§§pop().active);
                                             }
                                          }
                                       }
                                       §§push(_loc2_);
                                       if(_loc7_ && Boolean(_loc2_))
                                       {
                                          break loop0;
                                       }
                                       §§goto(addr424);
                                    }
                                    §§goto(addr332);
                                    §§push(this.currentParticle);
                                 }
                                 if(!§§pop())
                                 {
                                    if(_loc7_ && Boolean(_loc1_))
                                    {
                                    }
                                 }
                                 §§goto(addr416);
                              }
                              §§pop().parent.removeChild(this.currentParticle);
                              if(!_loc7_)
                              {
                                 §§goto(addr286);
                              }
                              §§goto(addr487);
                           }
                           §§push(this.numberOfWholeNewParticles);
                           if(_loc6_ || Boolean(_loc1_))
                           {
                              §§push(0);
                              if(!(_loc7_ && _loc3_))
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(!(_loc7_ && _loc3_))
                                    {
                                       §§goto(addr286);
                                    }
                                 }
                                 §§goto(addr392);
                              }
                              §§goto(addr487);
                           }
                           §§goto(addr396);
                        }
                     }
                     while(true)
                     {
                        if(§§pop() > §§pop())
                        {
                           §§goto(addr452);
                        }
                        §§goto(addr510);
                     }
                     §§goto(addr487);
                     addr509:
                  }
                  break;
               }
               while(true)
               {
                  §§push(0);
                  if(_loc6_)
                  {
                     §§goto(addr494);
                  }
                  §§goto(addr509);
               }
            }
            addr103:
            §§push(this);
            §§push(this.currentEmitter.newParticlesPerSecond);
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(this.elapsedSeconds);
               if(!_loc7_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc7_ && _loc3_)
                  {
                  }
                  addr130:
                  §§pop().numberOfNewParticles = §§pop();
                  if(!_loc7_)
                  {
                     §§goto(addr133);
                  }
                  §§goto(addr146);
               }
               addr129:
               §§goto(addr130);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr129);
            §§push(this.currentEmitter.rest);
         }
         §§push(this.currentEmitter);
         if(!_loc7_)
         {
            if(§§pop())
            {
               if(_loc6_)
               {
                  §§goto(addr103);
               }
               §§goto(addr133);
            }
            §§goto(addr161);
         }
         §§goto(addr146);
      }
      
      public function addEmitter(param1:ParticleEmitter) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = int(this.emitter.indexOf(param1));
         if(_loc3_)
         {
            if(_loc2_ != -1)
            {
               if(_loc3_)
               {
                  return;
               }
               addr47:
               this.oldTime = getTimer();
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               this._timerId = 1;
               if(!_loc4_)
               {
                  setInterval(this.update,1);
               }
            }
            else
            {
               this.emitter.push(param1);
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr47);
               }
            }
            if(this._timerId == 0)
            {
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr47);
               }
            }
         }
      }
      
      public function removeEmitter(param1:ParticleEmitter) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = int(this.emitter.indexOf(param1));
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ == -1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  return;
               }
            }
         }
         this.emitter.splice(_loc2_,1);
      }
      
      private function gotoNextEmitter() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            var _loc1_:* = this;
            var _loc2_:* = _loc1_.currentEmitterIndex + 1;
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc1_.currentEmitterIndex = _loc2_;
            }
            addr123:
            if(!_loc3_)
            {
               §§push(this);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§goto(addr59);
               }
               addr59:
               if(this.currentEmitterIndex >= this.numberOfEmitters)
               {
                  §§push(null);
               }
               §§pop().currentEmitter = §§pop();
               if(_loc4_)
               {
                  this.numberOfNewParticles = 0;
                  if(_loc4_)
                  {
                     this.numberOfWholeNewParticles = 0;
                     if(_loc4_)
                     {
                        §§push(this.currentEmitter);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        addr133:
                        §§push(this.numberOfNewParticles);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(§§pop() - this.numberOfWholeNewParticles);
                        }
                        §§pop().rest = §§pop();
                     }
                  }
                  addr131:
                  §§goto(addr133);
                  §§push(this.currentEmitter);
               }
               return;
               §§push(this.emitter[this.currentEmitterIndex]);
            }
            this.numberOfWholeNewParticles = uint(this.numberOfNewParticles);
            if(_loc4_)
            {
               §§goto(addr131);
            }
            §§goto(addr59);
         }
         §§push(this);
         §§push(this.currentEmitter.newParticlesPerSecond);
         if(_loc4_ || _loc3_)
         {
            §§push(this.elapsedSeconds);
            if(_loc4_)
            {
               §§push(§§pop() * §§pop());
               if(_loc3_)
               {
               }
               addr113:
               §§pop().numberOfNewParticles = §§pop();
               if(_loc4_)
               {
                  §§goto(addr123);
               }
               §§goto(addr131);
            }
            addr112:
            §§goto(addr113);
            §§push(§§pop() + §§pop());
         }
         §§goto(addr112);
         §§push(this.currentEmitter.rest);
      }
      
      private function initializeParticle(param1:Boolean = false) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && param1))
         {
            if(param1)
            {
               if(_loc5_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr56);
         }
         this.currentParticle = new Particle();
         if(!(_loc5_ && param1))
         {
            this.particlePool.push(this.currentParticle);
            if(_loc4_)
            {
            }
            §§goto(addr65);
         }
         addr56:
         this.currentEmitter.initializeParticle(this.currentParticle,this.currentTime);
         if(_loc4_)
         {
            addr65:
            var _loc2_:* = this;
            var _loc3_:* = _loc2_.numberOfWholeNewParticles - 1;
            if(!_loc5_)
            {
               _loc2_.numberOfWholeNewParticles = _loc3_;
            }
         }
         addr78:
      }
   }
}

