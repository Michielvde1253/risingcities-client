package net.bigpoint.cityrama.controller.floater
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.improvement.CityImprovementProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementEfficiencyVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PrepareBillboardObjectFloaterManagerCommand extends SimpleCommand implements ICommand
   {
      public function PrepareBillboardObjectFloaterManagerCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:GlobalBalanceProxy = null;
         var _loc4_:CityImprovementProxy = null;
         var _loc5_:* = NaN;
         var _loc6_:ImprovementVo = null;
         var _loc7_:ImprovementEfficiencyVo = null;
         var _loc2_:BillboardObject = param1.getBody() as BillboardObject;
         if(!(_loc9_ && Boolean(param1)))
         {
            if(_loc2_ != null)
            {
            }
            §§goto(addr172);
         }
         _loc3_ = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
         _loc4_ = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(_loc2_.billboardObjectVo);
            if(_loc8_ || Boolean(_loc2_))
            {
               §§goto(addr171);
            }
            addr171:
            §§push(_loc3_.happinessOutputModifier);
            if(_loc8_ || Boolean(param1))
            {
               §§pop().happinessModifier = §§pop();
               if(!_loc9_)
               {
                  §§push(_loc2_.billboardObjectVo);
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     §§push(_loc3_.energyOutputModifier);
                     if(_loc8_)
                     {
                        §§pop().energyModifier = §§pop();
                        if(_loc8_)
                        {
                           _loc5_ = 0;
                           if(_loc9_ && Boolean(_loc3_))
                           {
                           }
                        }
                     }
                  }
               }
               if(_loc4_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY))
               {
                  if(_loc8_ || Boolean(param1))
                  {
                  }
                  §§goto(addr172);
               }
               addr168:
               §§push(_loc2_.billboardObjectVo);
            }
            §§pop().doubleBonusDayModifier = §§pop();
            addr172:
            return;
            §§push(_loc5_);
         }
         if(_loc6_ = _loc4_.getImprovement(ServerTagConstants.CLIENT_BONUS_DAY))
         {
            _loc7_ = _loc6_.getEfficiencyByTag(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
            if(_loc7_)
            {
               if(!_loc9_)
               {
                  §§push(_loc7_.value);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                  }
                  _loc5_ = §§pop();
               }
            }
         }
         §§goto(addr168);
      }
   }
}

