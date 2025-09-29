package net.bigpoint.particles.particle
{
   import net.bigpoint.particles.Particle;
   import net.bigpoint.particles.ParticleEmitter;
   
   public class ParticleScale implements IParticleInitializer
   {
      private var _scaleXYMin:Number;
      
      private var _scaleXYRange:Number;
      
      public function ParticleScale(param1:Number, param2:Number)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super();
            if(!(_loc3_ && Boolean(this)))
            {
               this._scaleXYMin = param1;
               if(_loc3_)
               {
               }
               §§goto(addr49);
            }
         }
         §§push(this);
         §§push(param2);
         if(!_loc3_)
         {
            §§push(§§pop() - param1);
         }
         §§pop()._scaleXYRange = §§pop();
         addr49:
      }
      
      public function initializeParticle(param1:ParticleEmitter, param2:Particle, param3:int) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || Boolean(param2))
         {
            if(this._scaleXYRange == 0)
            {
               if(!_loc6_)
               {
                  param2.scaleX = param2.scaleY = this._scaleXYMin;
                  if(_loc6_ && Boolean(this))
                  {
                  }
               }
            }
            else
            {
               §§push(param2);
               §§push(param2);
               §§push(Math.random() * this._scaleXYRange);
               if(_loc5_)
               {
                  addr78:
                  §§push(this._scaleXYMin);
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(§§pop() + §§pop());
                  }
                  var _loc4_:* = §§pop();
                  §§pop().scaleY = §§pop();
                  §§pop().scaleX = _loc4_;
               }
               §§goto(addr78);
               §§push(§§pop());
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

