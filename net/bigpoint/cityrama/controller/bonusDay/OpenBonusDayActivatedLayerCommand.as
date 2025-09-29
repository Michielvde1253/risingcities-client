package net.bigpoint.cityrama.controller.bonusDay
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.CityImprovementProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.bonusDay.BonusDayActivatedLayerMediator;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDayActivatedLayer;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenBonusDayActivatedLayerCommand extends SimpleCommand implements ICommand
   {
      public function OpenBonusDayActivatedLayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc7_:TimerBarComponentVo = null;
         var _loc8_:PopupSettingsVo = null;
         var _loc9_:ImprovementVo = null;
         var _loc2_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
         var _loc3_:LocalStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         var _loc4_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§push(1000 * 60);
         if(_loc11_)
         {
            §§push(60);
            if(_loc11_ || Boolean(param1))
            {
               addr77:
               §§push(§§pop() * §§pop());
               if(_loc11_ || Boolean(this))
               {
                  §§push(24);
               }
               §§push(§§pop());
            }
            §§push(§§pop() * §§pop());
            if(_loc11_ || Boolean(param1))
            {
               §§goto(addr77);
            }
         }
         var _loc5_:* = §§pop();
         var _loc6_:Boolean = param1.getBody() as Boolean;
         §§push(_loc6_);
         if(!_loc10_)
         {
            §§push(§§pop());
            if(_loc11_)
            {
               if(!§§pop())
               {
                  if(_loc11_)
                  {
                  }
                  §§goto(addr164);
               }
            }
            addr124:
            if(§§pop())
            {
               if(_loc11_ || Boolean(this))
               {
                  addr141:
                  _loc3_.userdata.lastTimeBonusDayWasShown = _loc4_.currentTimeStamp;
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     _loc3_.flush();
                     if(_loc10_ && Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr165);
               }
               addr160:
               addr164:
               if(§§pop())
               {
                  addr165:
                  _loc7_ = new TimerBarComponentVo();
                  _loc7_.currentTime = _loc4_.currentTimeStamp;
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     if(_loc2_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY))
                     {
                     }
                     addr229:
                     _loc8_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
                     _loc8_.mediatorName = BonusDayActivatedLayerMediator.NAME;
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        _loc8_.mediatorClass = BonusDayActivatedLayerMediator;
                        if(_loc10_)
                        {
                        }
                        addr278:
                        facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc8_);
                     }
                     _loc8_.viewClass = BonusDayActivatedLayer;
                     if(_loc11_)
                     {
                        _loc8_.modal = true;
                        if(_loc11_)
                        {
                        }
                     }
                     _loc8_.data = _loc7_;
                     if(!(_loc10_ && Boolean(this)))
                     {
                        §§goto(addr278);
                     }
                  }
                  _loc9_ = _loc2_.getImprovement(ServerTagConstants.CLIENT_BONUS_DAY);
                  if(!(_loc10_ && Boolean(this)))
                  {
                     _loc7_.startTime = _loc9_.startTime;
                     if(_loc10_)
                     {
                     }
                     §§goto(addr229);
                  }
                  §§push(_loc7_);
                  §§push(_loc9_.expirationTime);
                  if(_loc11_ || Boolean(param1))
                  {
                     §§push(§§pop() - _loc9_.startTime);
                  }
                  §§pop().cycleLength = §§pop();
                  if(_loc11_ || Boolean(param1))
                  {
                     _loc7_.targetTime = _loc9_.expirationTime;
                  }
                  §§goto(addr229);
               }
               return;
               §§push(_loc2_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY));
            }
            §§goto(addr164);
         }
         §§pop();
         if(!(_loc10_ && Boolean(param1)))
         {
            §§push(_loc3_.userdata);
            if(!_loc10_)
            {
               §§push(§§pop().lastTimeBonusDayWasShown);
               if(_loc11_ || Boolean(this))
               {
                  addr121:
                  §§push(_loc5_);
                  if(!_loc10_)
                  {
                     §§push(§§pop() + §§pop());
                  }
                  §§push(§§pop() < §§pop());
                  if(_loc11_)
                  {
                     §§goto(addr124);
                  }
                  §§goto(addr164);
               }
               §§goto(addr121);
               §§push(_loc4_.currentTimeStamp);
            }
            §§goto(addr141);
         }
         §§goto(addr160);
      }
   }
}

