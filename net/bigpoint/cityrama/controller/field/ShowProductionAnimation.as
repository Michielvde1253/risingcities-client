package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlot;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowProductionAnimation extends SimpleCommand
   {
      public function ShowProductionAnimation()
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
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:IAnimationSlot = null;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc4_:ProductionFieldObject = _loc2_.getBillboardById(param1.getBody().buildingId as Number) as ProductionFieldObject;
         §§push(_loc4_.productionFieldObjectVo);
         if(_loc7_ || Boolean(this))
         {
            §§pop().playProductionAinimation = true;
            addr75:
            if(_loc7_)
            {
               §§push(_loc4_.productionFieldObjectVo);
            }
            _loc5_ = _loc4_ as IAnimationSlot;
            if(_loc7_)
            {
               if(!_loc4_.productionFieldObjectVo.produceAbleGoods[0].groupType)
               {
               }
               §§goto(addr154);
            }
            var _loc6_:* = _loc4_.productionFieldObjectVo.produceAbleGoods[0].groupType;
            if(!_loc8_)
            {
               §§push(ServerTagConstants.GOOD_CONSTRUCTION);
               if(!_loc8_)
               {
                  if(§§pop() === _loc6_)
                  {
                     if(!_loc8_)
                     {
                        §§push(0);
                        if(!_loc7_)
                        {
                           addr140:
                        }
                     }
                     §§goto(addr145);
                  }
                  else
                  {
                     §§push(ServerTagConstants.GOOD_NORMAL);
                  }
               }
               if(§§pop() !== _loc6_)
               {
                  §§push(2);
               }
               §§goto(addr145);
            }
            §§push(1);
            if(_loc7_)
            {
               §§goto(addr140);
            }
            addr145:
            switch(§§pop())
            {
               case 0:
                  break;
               case 1:
                  _loc3_.playProductionBox();
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     break;
                  }
            }
            §§goto(addr154);
         }
         §§pop().playEventAnimation = param1.getBody().isEvent;
         if(_loc7_)
         {
            if(_loc4_ is IAnimationSlot)
            {
            }
            addr154:
            _loc5_.invalidateAnimationSlotManager();
            return;
         }
         §§goto(addr75);
      }
   }
}

