package net.bigpoint.cityrama.controller.residentialBook
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEventDrop;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HarvestBuildingCommand extends SimpleCommand implements ICommand
   {
      public function HarvestBuildingCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc3_:PlayfieldObjectsProxy = null;
         var _loc4_:BillboardObject = null;
         var _loc5_:EventProxy = null;
         var _loc6_:PhaseDTO = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc2_:Number = param1.getBody() as Number;
         if(!_loc13_)
         {
            if(!_loc2_)
            {
            }
            §§goto(addr327);
         }
         _loc3_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         _loc4_ = _loc3_.getBillboardById(_loc2_);
         §§push(Boolean(_loc4_));
         if(!_loc13_)
         {
            if(§§pop())
            {
               if(_loc12_ || Boolean(param1))
               {
                  §§pop();
                  if(_loc12_ || Boolean(_loc2_))
                  {
                     §§push(_loc4_.billboardObjectVo.isHarvestReady);
                     if(_loc13_ && Boolean(_loc3_))
                     {
                     }
                  }
                  addr84:
                  _loc5_ = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                  if(_loc12_)
                  {
                     sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{"vo":_loc4_.billboardObjectVo});
                     if(_loc13_)
                     {
                     }
                     addr118:
                     §§push(_loc4_ is ProductionFieldObject);
                     if(!_loc13_)
                     {
                        if(§§pop())
                        {
                           if(_loc13_)
                           {
                           }
                        }
                        §§goto(addr137);
                     }
                     §§pop();
                     if(!_loc13_)
                     {
                        §§push(_loc5_.currentRunningEventQuestLocaleId == "");
                        if(_loc12_)
                        {
                           §§push(!§§pop());
                        }
                        addr137:
                        if(§§pop())
                        {
                           addr138:
                           for each(_loc6_ in _loc4_.billboardObjectVo.activePhases)
                           {
                              if(_loc12_ || Boolean(this))
                              {
                                 var _loc10_:int = 0;
                                 if(_loc12_)
                                 {
                                    for each(_loc7_ in _loc6_.config.listEntryOutputs)
                                    {
                                       §§push(_loc7_.goodConfig);
                                       if(_loc12_)
                                       {
                                          addr216:
                                          §§push(§§pop() == null);
                                          if(_loc12_)
                                          {
                                             §§push(!§§pop());
                                             if(_loc12_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc13_)
                                                   {
                                                      §§pop();
                                                      if(!(_loc12_ || Boolean(param1)))
                                                      {
                                                         continue;
                                                      }
                                                      §§push(_loc7_.goodConfig);
                                                   }
                                                }
                                             }
                                             addr215:
                                             §§push(§§pop());
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc13_)
                                             {
                                                (_loc4_.billboardObjectVo as IEventDrop).currentEventLocaleId = _loc5_.currentRunningEventQuestLocaleId;
                                             }
                                          }
                                          continue;
                                       }
                                       §§push(§§pop().isEventGood);
                                       if(!(_loc13_ && Boolean(this)))
                                       {
                                          §§goto(addr215);
                                       }
                                       §§goto(addr216);
                                    }
                                 }
                              }
                           }
                           if(_loc12_ || Boolean(this))
                           {
                              addr290:
                              sendNotification(ApplicationNotificationConstants.PREPARE_BILLBOARDOBJECT_FLOATERMANAGER,_loc4_);
                              if(_loc12_ || Boolean(this))
                              {
                                 _loc4_.invalidateInformationFloaterManager();
                                 if(!_loc13_)
                                 {
                                    _loc4_.invalidateIconStateManager(true);
                                    if(_loc13_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              addr325:
                              _loc4_.billboardObjectVo.userInteractionLocked = true;
                           }
                        }
                        else
                        {
                           §§push(_loc4_ is ResidentialFieldObject);
                           if(!(_loc13_ && Boolean(param1)))
                           {
                              addr266:
                              if(§§pop())
                              {
                                 if(_loc13_)
                                 {
                                 }
                                 addr265:
                                 §§push(!§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc12_)
                                 {
                                    §§push(_loc4_.billboardObjectVo);
                                    if(_loc12_ || Boolean(param1))
                                    {
                                       (§§pop() as IEventDrop).currentEventLocaleId = _loc5_.currentRunningEventQuestLocaleId;
                                       if(_loc13_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr325);
                              }
                              §§goto(addr290);
                           }
                           §§pop();
                           if(_loc12_)
                           {
                              §§push(_loc5_.currentRunningEventQuestLocaleId == "");
                              if(!_loc13_)
                              {
                                 §§goto(addr265);
                              }
                              §§goto(addr266);
                           }
                        }
                        §§goto(addr327);
                     }
                     §§goto(addr138);
                  }
                  §§push(_loc4_.billboardObjectVo is IEventDrop);
                  if(_loc12_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc13_ && Boolean(param1)))
                        {
                           §§goto(addr118);
                        }
                        §§goto(addr138);
                     }
                     §§goto(addr290);
                  }
                  §§goto(addr118);
               }
            }
            §§goto(addr83);
         }
         addr83:
         if(§§pop())
         {
            §§goto(addr84);
         }
         addr327:
         §§pop();
      }
   }
}

