package net.bigpoint.cityrama.model.improvement
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityImprovementProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "CityImprovementProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "CityImprovementProxy";
      }
      
      private var _cP:CityProxy;
      
      private var _tP:TimerProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _improvements:Vector.<ImprovementVo>;
      
      public function CityImprovementProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super(NAME);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(!(_loc1_ && _loc2_))
            {
               this.updateData();
            }
         }
      }
      
      private function get cityProxy() : CityProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._cP);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr44:
               §§push(this._cP);
            }
            return §§pop();
         }
         this._cP = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
         §§goto(addr44);
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._tP);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._tP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._tP;
         return §§pop();
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._configProxy);
            if(_loc1_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr48:
               §§push(this._configProxy);
            }
            return §§pop();
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr48);
      }
      
      public function isImprovementActive(param1:String) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc2_:ImprovementVo = this.getImprovement(param1);
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_)
            {
               if(_loc5_ || Boolean(param1))
               {
                  §§push(this.timerProxy.currentTimeStamp);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                     addr102:
                     addr100:
                     §§push(§§pop() > _loc2_.expirationTime);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr110:
                        §§push(!§§pop());
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§goto(addr118);
                        }
                     }
                     §§goto(addr120);
                  }
                  _loc3_ = §§pop();
                  if(_loc4_)
                  {
                  }
               }
               §§push(_loc3_);
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§push(_loc2_.startTime);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(§§pop() < §§pop());
                     if(_loc5_)
                     {
                        if(!§§pop())
                        {
                           if(_loc4_ && Boolean(_loc3_))
                           {
                           }
                           addr118:
                           return §§pop();
                        }
                        §§goto(addr110);
                     }
                     §§pop();
                     if(_loc5_)
                     {
                     }
                     addr120:
                     return §§pop();
                  }
                  §§goto(addr102);
               }
               §§goto(addr100);
            }
            §§goto(addr102);
            §§push(false);
         }
         §§goto(addr102);
         §§push(_loc3_);
      }
      
      public function getImprovement(param1:String) : ImprovementVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ImprovementVo = null;
         var _loc3_:* = null;
         for each(_loc2_ in this._improvements)
         {
            if(!_loc9_)
            {
               var _loc6_:int = 0;
               if(!(_loc9_ && Boolean(this)))
               {
                  var _loc7_:* = _loc2_.tags;
                  if(_loc8_ || Boolean(_loc3_))
                  {
                  }
                  while(true)
                  {
                     if(§§hasnext(_loc7_,_loc6_))
                     {
                        §§push(§§nextvalue(_loc6_,_loc7_));
                        if(_loc8_ || Boolean(param1))
                        {
                           _loc3_ = §§pop();
                           if(_loc8_)
                           {
                              §§push(_loc3_);
                           }
                           break;
                        }
                        if(§§pop() == param1)
                        {
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              break;
                           }
                        }
                        continue;
                     }
                  }
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function updateData() : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc1_:ImprovementVo = null;
         var _loc2_:ConfigImprovementDTO = null;
         var _loc3_:Vector.<String> = null;
         var _loc4_:ImprovementDTO = null;
         var _loc5_:Number = NaN;
         if(_loc10_ || Boolean(_loc2_))
         {
            this._improvements = new Vector.<ImprovementVo>();
         }
         for each(_loc4_ in this.cityProxy.city.improvements)
         {
            _loc2_ = this.configProxy.config.cityImprovements[_loc4_.configId];
            _loc1_ = new ImprovementVo(_loc4_,_loc2_);
            _loc3_ = new Vector.<String>();
            if(_loc10_)
            {
               var _loc8_:int = 0;
               if(!(_loc11_ && Boolean(_loc3_)))
               {
                  var _loc9_:* = _loc2_.tagIds;
                  if(_loc10_ || Boolean(_loc2_))
                  {
                  }
                  for each(_loc5_ in _loc9_)
                  {
                     if(!(_loc11_ && Boolean(_loc2_)))
                     {
                        _loc3_.push((this.configProxy.config.tags[_loc5_] as ConfigTagDTO).tagName);
                     }
                  }
               }
               if(!_loc10_)
               {
                  continue;
               }
            }
            _loc1_.tags = _loc3_;
            if(_loc10_)
            {
               this._improvements.push(_loc1_);
               if(!_loc10_)
               {
                  continue;
               }
            }
            this.activationAction(_loc1_);
         }
      }
      
      private function activationAction(param1:ImprovementVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.tags;
         for each(_loc3_ in _loc4_)
         {
            §§push(_loc3_);
            if(!(_loc6_ && Boolean(param1)))
            {
               _loc2_ = §§pop();
               addr62:
               if(!_loc6_)
               {
                  §§push(_loc2_);
               }
               continue;
            }
            var _loc5_:* = §§pop();
            if(!_loc6_)
            {
               addr93:
               if(ServerTagConstants.CLIENT_BONUS_DAY !== _loc5_)
               {
                  §§push(1);
               }
               switch(§§pop())
               {
                  case 0:
                     TweenMax.delayedCall(1,sendNotification,[ApplicationNotificationConstants.OPEN_BONUS_DAY_ACTIVATED_LAYER]);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§goto(addr62);
                     }
                     break;
               }
            }
            §§push(0);
            if(_loc6_ && Boolean(_loc3_))
            {
            }
            §§goto(addr93);
         }
      }
   }
}

