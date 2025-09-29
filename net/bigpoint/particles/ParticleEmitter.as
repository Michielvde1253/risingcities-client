package net.bigpoint.particles
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   
   public class ParticleEmitter
   {
      public var newParticlesPerSecond:Number;
      
      public var rest:Number = 0;
      
      public var startX:Number = 0;
      
      public var startY:Number = 0;
      
      public var startVariationX:Number = 0;
      
      public var startVariationY:Number = 0;
      
      public var startVariationWidth:Number = 0;
      
      public var startVariationHeight:Number = 0;
      
      public var blendMode:String;
      
      public var container:Sprite;
      
      public var bitmapData:BitmapData;
      
      public var lifeTime:int;
      
      public function ParticleEmitter()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      public function updateParticle(param1:Particle, param2:Number, param3:int) : void
      {
      }
      
      public function initializeParticle(param1:Particle, param2:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            param1.emitter = this;
            §§goto(addr161);
         }
         param1.alpha = 1;
         addr161:
         if(!_loc4_)
         {
            §§push(param1);
            §§push(this.startX);
            if(!_loc4_)
            {
               §§push(this.startVariationX);
               if(_loc3_)
               {
                  §§push(§§pop() + §§pop());
                  if(_loc4_)
                  {
                  }
                  addr38:
                  §§pop().x = §§pop();
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(param1);
                     §§push(this.startY);
                     if(_loc3_)
                     {
                        §§push(this.startVariationY);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc4_)
                           {
                           }
                           addr69:
                           §§pop().y = §§pop();
                           if(!(_loc4_ && Boolean(param2)))
                           {
                              param1.rotation = Math.random() * 360;
                              if(!(_loc4_ && Boolean(param2)))
                              {
                                 param1.bitmapData = this.bitmapData;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           addr113:
                           this.container.addChild(param1);
                           if(_loc3_)
                           {
                              param1.birthTime = param2;
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 param1.lifeTime = this.lifeTime;
                                 addr129:
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                           }
                           param1.blendMode = this.blendMode;
                           if(_loc4_ && Boolean(param1))
                           {
                           }
                        }
                        addr68:
                        §§goto(addr69);
                        §§push(§§pop() + §§pop());
                     }
                     §§goto(addr68);
                     §§push(Math.random() * this.startVariationHeight);
                  }
                  param1.active = true;
                  if(_loc3_ || Boolean(param2))
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr129);
               }
               addr37:
               §§goto(addr38);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr37);
            §§push(Math.random() * this.startVariationWidth);
         }
      }
   }
}

