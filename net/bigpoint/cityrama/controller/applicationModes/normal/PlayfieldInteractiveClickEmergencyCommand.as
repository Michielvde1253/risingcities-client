package net.bigpoint.cityrama.controller.applicationModes.normal
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.miniLayer.EmergencyMiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveClickEmergencyCommand extends SimpleCommand implements ICommand
   {
      public function PlayfieldInteractiveClickEmergencyCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:BillboardObject = null;
         var _loc4_:EmergencyMiniLayerProxy = null;
         var _loc5_:ConstructionMiniLayerVo = null;
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(_loc7_)
         {
            §§push(_loc2_.clickObject);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               if(§§pop() != null)
               {
                  if(_loc6_)
                  {
                  }
                  addr55:
                  _loc3_ = _loc2_.clickObject as BillboardObject;
                  addr53:
                  if(_loc7_)
                  {
                     §§push(_loc3_.billboardObjectVo);
                     if(!_loc6_)
                     {
                        §§push(§§pop().hasEmergency());
                        if(!_loc6_)
                        {
                           if(§§pop())
                           {
                              if(!_loc6_)
                              {
                                 addr93:
                                 §§push(_loc3_.billboardObjectVo);
                                 if(_loc7_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop().emergencyInProgress);
                                 }
                                 §§push(§§pop().emergencyState);
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                             addr188:
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc3_.billboardObjectVo);
                                          if(_loc6_)
                                          {
                                          }
                                          addr191:
                                          §§push(§§pop().emergencyState);
                                       }
                                    }
                                    addr194:
                                    if(§§pop() == §§pop())
                                    {
                                       addr195:
                                       _loc4_ = facade.retrieveProxy(EmergencyMiniLayerProxy.NAME) as EmergencyMiniLayerProxy;
                                       _loc5_ = _loc4_.getEmergencyDamagedVo(_loc3_.billboardObjectVo);
                                       if(_loc5_.amountNeeded > 0)
                                       {
                                          if(!_loc6_)
                                          {
                                             sendNotification(MiniLayerConstants.OPEN_MINI_EMERGENCY_CLEANUP,_loc3_.billboardObjectVo);
                                             if(_loc6_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _loc3_.billboardObjectVo.userInteractionLocked = true;
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REPAIR_BUILDING,{
                                                "bid":_loc3_.billboardObjectVo.buildingDTO.id,
                                                "rc":false
                                             });
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr194);
                                 §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                              }
                              sendNotification(ApplicationNotificationConstants.OPEN_EMERGENCY_INFOBOOK,_loc3_.billboardObjectVo);
                              if(_loc6_)
                              {
                                 §§goto(addr195);
                              }
                           }
                        }
                        if(!§§pop())
                        {
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§push(_loc3_.billboardObjectVo);
                              if(_loc7_)
                              {
                                 §§goto(addr93);
                              }
                           }
                        }
                     }
                     §§push(§§pop().emergencyState);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(EmergencyConstants.EMERGENCY_STATUS_SUCCESS);
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!_loc6_)
                              {
                                 sendNotification(ApplicationNotificationConstants.COLLECT_EMERGENCY_REWARD,_loc3_);
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc3_.billboardObjectVo);
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       §§pop().userInteractionLocked = true;
                                       if(!(_loc7_ || Boolean(_loc3_)))
                                       {
                                          §§goto(addr195);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr188);
                           }
                           else
                           {
                              §§push(_loc3_.billboardObjectVo);
                           }
                           §§goto(addr191);
                        }
                        §§goto(addr194);
                     }
                     §§goto(addr93);
                  }
               }
               §§goto(addr254);
            }
            §§goto(addr50);
         }
         §§push(_loc2_.clickObject);
         if(_loc7_)
         {
            addr50:
            if(§§pop() is BillboardObject)
            {
               §§goto(addr53);
            }
            addr254:
            return;
         }
         §§goto(addr55);
      }
   }
}

