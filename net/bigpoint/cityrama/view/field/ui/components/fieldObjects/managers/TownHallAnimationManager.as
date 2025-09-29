package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlotManager;
   
   public class TownHallAnimationManager extends AnimationSlotManager implements IAnimationSlotManager
   {
      private var _townhallFieldObjectVo:TownHallFieldObjectVo;
      
      public function TownHallAnimationManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function prepareAnimationSlotManager(param1:BillboardObjectVo, param2:SmartObjectContainer, param3:*) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            this._townhallFieldObjectVo = TownHallFieldObjectVo(param1);
            if(!_loc4_)
            {
               super.prepareAnimationSlotManager(param1,param2,param3);
            }
         }
      }
      
      override protected function assetsLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            _assetsLoaded = true;
            if(!_loc2_)
            {
               this.invalidateAnimationSlotManager();
            }
         }
      }
      
      override public function invalidateAnimationSlotManager() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(_assetsLoaded)
            {
            }
            §§goto(addr139);
         }
         var _loc1_:* = this._townhallFieldObjectVo.fakeAnimationForQuest;
         if(_loc3_ || Boolean(this))
         {
            §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
            if(_loc3_ || Boolean(this))
            {
               §§push(_loc1_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc2_)
                        {
                        }
                     }
                     else
                     {
                        addr116:
                        §§push(1);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     addr132:
                  }
                  else
                  {
                     §§push(EmergencyConstants.EMERGENCY_INPROGRESS);
                     if(_loc2_)
                     {
                     }
                     addr127:
                     §§push(_loc1_);
                  }
                  §§goto(addr137);
               }
               addr128:
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               §§goto(addr137);
            }
            §§push(_loc1_);
            if(_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr116);
                  }
                  §§goto(addr137);
               }
               else
               {
                  §§goto(addr127);
                  §§push(EmergencyConstants.EMERGENCY_STATUS_SUCCESS);
               }
            }
            §§goto(addr128);
         }
         §§push(2);
         if(!_loc2_)
         {
            §§goto(addr132);
         }
         addr137:
         switch(§§pop())
         {
            case 0:
               addAnimation(animationForEmergencyStarted);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  break;
               }
               addr42:
               break;
            case 1:
               addAnimation(animationForEmergencyInProgress);
               if(_loc3_)
               {
                  §§goto(addr42);
               }
               break;
            case 2:
               addAnimation(animationForEmergencyReward);
               if(_loc2_)
               {
               }
               break;
            default:
               removeCurrentAnimation();
               if(_loc3_ || Boolean(_loc1_))
               {
                  break;
               }
         }
         addr139:
      }
   }
}

