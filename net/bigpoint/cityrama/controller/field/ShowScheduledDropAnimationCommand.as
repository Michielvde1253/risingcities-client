package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ScheduledDropFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlot;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowScheduledDropAnimationCommand extends SimpleCommand
   {
      public function ShowScheduledDropAnimationCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc4_:ScheduledDropFieldObject = _loc2_.getBillboardById(param1.getBody().buildingId as Number) as ScheduledDropFieldObject;
         §§push(Boolean(_loc4_));
         if(!_loc6_)
         {
            if(§§pop())
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§pop();
                  addr73:
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(_loc4_ is IAnimationSlot);
                  }
                  _loc4_.scheduledDropFieldObjectVo.playAnimation = true;
                  if(_loc7_)
                  {
                     _loc4_.invalidateIconStateManager();
                     if(_loc6_)
                     {
                     }
                     var _loc5_:* = _loc4_.scheduledDropFieldObjectVo.tagType;
                     if(_loc7_ || Boolean(this))
                     {
                        §§push(ServerTagConstants.CHRISTMAS_TREE);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§goto(addr172);
                        }
                        addr172:
                        §§push(_loc5_);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§push(0);
                                 if(_loc7_)
                                 {
                                 }
                              }
                              §§goto(addr186);
                           }
                           else
                           {
                              §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
                           }
                        }
                        if(§§pop() !== §§pop())
                        {
                           §§push(2);
                        }
                        addr186:
                        switch(§§pop())
                        {
                           case 0:
                              _loc3_.playChristmasTreeUnwrap();
                              if(_loc7_)
                              {
                                 break;
                              }
                              addr109:
                              break;
                           case 1:
                              _loc3_.playOlympicTorchDrop();
                              if(!(_loc7_ || Boolean(param1)))
                              {
                                 addr120:
                                 break;
                              }
                              §§goto(addr109);
                              break;
                           default:
                              _loc3_.playChristmasTreeUnwrap();
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr120);
                              }
                        }
                        return;
                        §§push(_loc5_);
                     }
                     §§push(1);
                     if(_loc6_ && Boolean(param1))
                     {
                     }
                     §§goto(addr186);
                     addr92:
                  }
                  _loc4_.invalidateAnimationSlotManager();
                  §§goto(addr92);
               }
            }
         }
         if(§§pop())
         {
            if(_loc7_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         §§goto(addr186);
      }
   }
}

