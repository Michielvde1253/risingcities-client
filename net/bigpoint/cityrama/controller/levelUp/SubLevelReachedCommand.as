package net.bigpoint.cityrama.controller.levelUp
{
   import com.greensock.TweenMax;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.UserLevelProxy;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUserLevelDTO;
   import net.bigpoint.cityrama.view.field.strategys.DropIcon2DAnimationStrategyHQ;
   import net.bigpoint.cityrama.view.hud.HUDMediator;
   import net.bigpoint.particles.particle.ParticleEmitterDecorator;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SubLevelReachedCommand extends SimpleCommand implements ICommand
   {
      private var _hudParticleEmitter:ParticleEmitterDecorator;
      
      public function SubLevelReachedCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:HUDMediator = null;
         var _loc2_:UserLevelProxy = facade.retrieveProxy(UserLevelProxy.NAME) as UserLevelProxy;
         var _loc3_:ConfigUserLevelDTO = _loc2_.getConfigByLevelId(Number(param1.getBody()));
         _loc4_ = facade.retrieveMediator(HUDMediator.NAME) as HUDMediator;
         var _loc5_:Rectangle = _loc4_.levelBarRectangle;
         var _loc6_:Point = new Point(_loc5_.right,_loc5_.y + _loc5_.height * 0.5);
         if(_loc8_ || Boolean(_loc3_))
         {
            this._hudParticleEmitter = DropIcon2DAnimationStrategyHQ.getStandardHUDReachEmitter();
            if(_loc8_ || Boolean(this))
            {
            }
            TweenMax.delayedCall(1,this.removeParticles);
            addr137:
            var _loc7_:DropIconVO = new DropIconVO("60041",_loc6_);
            _loc7_.isSubLevelDrop = true;
            if(!(_loc9_ && Boolean(param1)))
            {
               sendNotification(ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc7_);
            }
            return;
            addr125:
         }
         §§push(this._hudParticleEmitter);
         if(!_loc9_)
         {
            §§push(36);
            if(!_loc9_)
            {
               §§pop().startX = §§pop();
               if(!_loc9_)
               {
                  §§push(this._hudParticleEmitter);
                  if(_loc8_)
                  {
                     §§push(30);
                  }
               }
               §§goto(addr137);
            }
            §§pop().startY = §§pop();
            addr112:
            if(!_loc9_)
            {
               §§push(this._hudParticleEmitter);
            }
            sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE,this._hudParticleEmitter);
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               §§goto(addr125);
            }
            §§goto(addr137);
         }
         §§pop().container = _loc4_.xpElementSparkleSprite;
         if(_loc8_ || Boolean(this))
         {
            §§goto(addr112);
         }
         §§goto(addr137);
      }
      
      private function removeParticles() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            sendNotification(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,this._hudParticleEmitter);
         }
      }
   }
}

