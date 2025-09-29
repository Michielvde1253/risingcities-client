package net.bigpoint.particles.particle
{
   import net.bigpoint.particles.Particle;
   import net.bigpoint.particles.ParticleEmitter;
   
   public class ParticleAlphaFade implements IParticleUpdater, IParticleInitializer
   {
      private var _startTime:Number;
      
      private var _endTime:Number;
      
      private var _startAlpha:Number;
      
      private var _endAlpha:Number;
      
      public function ParticleAlphaFade(param1:int, param2:int, param3:Number = 1, param4:Number = 0)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || Boolean(param2))
         {
            super();
            if(!(_loc6_ && Boolean(param2)))
            {
               this._startTime = param1;
               if(!_loc6_)
               {
                  this._endTime = param2;
                  if(_loc5_ || Boolean(this))
                  {
                  }
               }
               this._startAlpha = param3;
               if(!(_loc6_ && Boolean(param1)))
               {
                  this._endAlpha = param4;
               }
            }
         }
      }
      
      public function updateParticle(param1:ParticleEmitter, param2:Particle, param3:Number, param4:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         §§push(Number(param4 - param2.birthTime - this._startTime) / Number(this._endTime - this._startTime));
         if(!(_loc6_ && Boolean(param2)))
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         if(_loc7_)
         {
            §§push(param2);
            §§push(this._startAlpha);
            if(!(_loc6_ && Boolean(param3)))
            {
               §§push(this._startAlpha);
               if(_loc7_ || Boolean(param1))
               {
                  addr93:
                  §§push(this._endAlpha);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc7_ || Boolean(param2))
                     {
                     }
                     addr94:
                     §§push(§§pop() - §§pop());
                  }
                  §§goto(addr94);
                  §§push(§§pop() * §§pop());
               }
               §§goto(addr93);
               §§push(_loc5_);
            }
            §§pop().alpha = §§pop();
         }
      }
      
      public function initializeParticle(param1:ParticleEmitter, param2:Particle, param3:int) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            if(this._startTime == 0)
            {
               if(_loc5_ && Boolean(param1))
               {
               }
            }
            §§goto(addr42);
         }
         param2.alpha = this._startAlpha;
         addr42:
      }
      
      public function destroy() : void
      {
      }
   }
}

