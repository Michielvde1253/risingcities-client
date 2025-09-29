package net.bigpoint.cityrama.controller.server.messages
{
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayfieldBuildingConstructionFinishedCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessagePlayfieldBuildingConstructionFinishedCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:ResidentialFieldObject = null;
         var _loc6_:ResidentialFieldObjectVo = null;
         var _loc7_:SecurityMatrixProxy = null;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc4_:BillboardObject = _loc3_.getBillboardById(_loc2_.json.bid);
         if(_loc4_ != null)
         {
            if(_loc8_)
            {
               §§push(_loc4_ is ResidentialFieldObject);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  if(§§pop())
                  {
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        _loc5_ = _loc4_ as ResidentialFieldObject;
                        _loc6_ = ConfigFactory.buildResidentialFieldObjectVo(_loc5_.residentialFieldObjectVo);
                        if(_loc8_ || Boolean(this))
                        {
                           _loc5_.residentialFieldObjectVo.residentialNeeds = _loc6_.residentialNeeds;
                        }
                     }
                     addr198:
                     _loc4_.invalidateEstablishedManager();
                     if(!_loc9_)
                     {
                        §§push(_loc4_ is IBuildUpManagerImplementation);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           addr212:
                           addr233:
                           if(§§pop())
                           {
                              if(_loc8_ || Boolean(param1))
                              {
                                 addr220:
                                 (_loc4_ as IBuildUpManagerImplementation).invalidateBuildUpManager();
                                 if(_loc9_ && Boolean(_loc2_))
                                 {
                                 }
                              }
                              addr251:
                              §§push(_loc4_ is IEmergencyInfrastructure);
                           }
                           _loc4_.billboardObjectVo.userInteractionLocked = false;
                           if(_loc8_ || Boolean(_loc3_))
                           {
                           }
                           addr264:
                           _loc7_ = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                           _loc7_.addObject((_loc4_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                        }
                        if(§§pop())
                        {
                           if(!_loc9_)
                           {
                              §§goto(addr264);
                           }
                        }
                     }
                     _loc4_.invalidateIconStateManager();
                     if(_loc8_ || Boolean(param1))
                     {
                        §§goto(addr251);
                     }
                     §§goto(addr264);
                  }
                  §§push(_loc4_.billboardObjectVo);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§pop().informationFloaterPhase = _loc4_.billboardObjectVo.activePhases[0].config;
                     if(_loc8_ || Boolean(this))
                     {
                        §§push(_loc4_ is ShopFieldObject);
                        if(_loc9_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr212);
                     }
                     addr130:
                     §§push(_loc4_.billboardObjectVo);
                     if(_loc8_)
                     {
                     }
                     addr159:
                     §§push(ResourceManager.getInstance());
                     §§push("rcl.misc.infieldfloaterCustomText");
                     if(!_loc9_)
                     {
                        addr178:
                        §§push("");
                        if(_loc8_)
                        {
                           §§push(§§pop() + §§pop());
                        }
                        §§pop().informationFloaterCustomText = §§pop().getString(§§pop(),§§pop());
                        if(_loc8_)
                        {
                           addr182:
                           §§push(_loc4_.billboardObjectVo);
                           if(!(_loc9_ && Boolean(_loc2_)))
                           {
                              addr191:
                              §§pop().activePhases = new Vector.<PhaseDTO>();
                              if(!_loc9_)
                              {
                                 §§goto(addr198);
                              }
                              §§goto(addr220);
                           }
                           §§goto(addr233);
                        }
                        §§goto(addr212);
                     }
                     §§push("rcl.misc.infieldfloaterCustomText.needBuildingOperation");
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(§§pop() + "");
                     }
                     §§goto(addr178);
                  }
                  §§pop().informationFloaterPhase = null;
                  if(_loc8_ || Boolean(param1))
                  {
                     §§push(_loc4_.billboardObjectVo);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§goto(addr159);
                     }
                     §§goto(addr191);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     §§goto(addr130);
                  }
               }
               §§goto(addr182);
            }
            §§goto(addr282);
         }
         sendNotification(ApplicationNotificationConstants.BUILDING_CONSTRUCTION_STATE_CHANGED);
         addr282:
      }
   }
}

