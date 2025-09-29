package net.bigpoint.cityrama.controller.server.messages.move
{
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayfieldBuildingMoveSuccessCommand extends SimpleCommand
   {
      public function ServerMessagePlayfieldBuildingMoveSuccessCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc8_:IEmergencyInfrastructure = null;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         var _loc4_:MessageVo = MessageVo(param1.getBody());
         var _loc5_:BillboardObject = _loc2_.getBillboardById(_loc4_.json.bid);
         var _loc6_:Cuboid = _loc5_.billboardObjectVo.matrix3dCoordinates.clone() as Cuboid;
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            §§push(_loc5_.billboardObjectVo);
            if(!(_loc11_ && Boolean(param1)))
            {
               §§pop().matrix3dCoordinates = _loc5_.billboardObjectVo.lastPositonHistoryPoint;
               if(_loc10_ || Boolean(param1))
               {
                  _loc2_.removeGameObjectVofromMatrix(_loc5_.billboardObjectVo);
                  if(!(_loc11_ && Boolean(this)))
                  {
                     §§push(_loc5_ is ResidentialFieldObject);
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc10_ || Boolean(_loc3_))
                           {
                           }
                           var _loc7_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                           §§goto(addr290);
                        }
                        else
                        {
                           §§push(_loc5_ is ShopFieldObject);
                           if(_loc10_)
                           {
                              if(§§pop())
                              {
                                 if(_loc10_)
                                 {
                                    _loc3_.removeShop(_loc5_ as ShopFieldObject);
                                    if(_loc10_ || Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr151);
                              }
                              addr143:
                              §§push(_loc5_.billboardObjectVo);
                              if(!_loc11_)
                              {
                                 §§pop().matrix3dCoordinates = _loc6_;
                                 if(_loc10_)
                                 {
                                    addr151:
                                    §§push(_loc5_.billboardObjectVo);
                                    if(_loc11_)
                                    {
                                    }
                                    addr198:
                                    §§pop().buildingDTO.posY = _loc5_.billboardObjectVo.matrix3dCoordinates.y = _loc5_.billboardObjectVo.matrixCoordinates.y = _loc6_.y;
                                    §§goto(addr195);
                                 }
                              }
                              addr195:
                              addr196:
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 _loc2_.reAddGameObjVoToMatrix(_loc5_.billboardObjectVo);
                                 if(_loc10_)
                                 {
                                 }
                                 addr244:
                                 §§goto(addr290);
                              }
                              §§goto(addr251);
                           }
                        }
                        addr233:
                        if(§§pop())
                        {
                           if(_loc10_)
                           {
                              addr236:
                              _loc3_.addResidential((_loc5_ as ResidentialFieldObject).residentialFieldObjectVo);
                              if(!_loc11_)
                              {
                                 §§goto(addr244);
                              }
                           }
                           else
                           {
                              addr251:
                              _loc3_.addShop(_loc5_ as ShopFieldObject);
                              if(_loc10_ || Boolean(this))
                              {
                                 _loc3_.updateShopsOldResidentials((_loc5_ as ShopFieldObject).shopFieldObjectVo);
                                 if(_loc10_ || Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr290);
                              }
                              _loc3_.updateShop((_loc5_ as ShopFieldObject).shopFieldObjectVo);
                              if(_loc10_)
                              {
                                 addr284:
                                 (_loc5_ as ShopFieldObject).shopFieldObjectVo.formerPosition = null;
                              }
                              §§goto(addr290);
                           }
                           §§goto(addr151);
                        }
                        else
                        {
                           §§push(_loc5_ is ShopFieldObject);
                        }
                        §§goto(addr290);
                     }
                     §§goto(addr248);
                  }
                  addr193:
                  §§goto(addr151);
                  §§push(_loc5_.billboardObjectVo);
               }
               §§push(_loc5_ is ResidentialFieldObject);
               if(_loc10_)
               {
                  §§goto(addr233);
               }
               addr248:
               if(§§pop())
               {
                  if(!_loc11_)
                  {
                     §§goto(addr151);
                  }
                  §§goto(addr284);
               }
               addr290:
               if(!(_loc11_ && Boolean(param1)))
               {
                  if(_loc5_ is IEmergencyInfrastructure)
                  {
                  }
                  §§goto(addr327);
               }
               _loc8_ = _loc5_ as IEmergencyInfrastructure;
               if(!_loc11_)
               {
                  _loc7_.addObject(_loc8_.emergencyFieldObjectVo);
               }
               addr327:
               return;
            }
            §§push(§§pop().buildingDTO);
            if(_loc10_ || Boolean(_loc2_))
            {
               §§push(_loc5_.billboardObjectVo);
               if(_loc10_)
               {
                  §§pop().posX = §§pop().matrix3dCoordinates.x = _loc5_.billboardObjectVo.matrixCoordinates.x = _loc6_.x;
                  if(_loc10_)
                  {
                     §§goto(addr193);
                  }
                  §§goto(addr151);
               }
               §§goto(addr198);
            }
            §§goto(addr196);
         }
         _loc3_.removeResidential((_loc5_ as ResidentialFieldObject).residentialFieldObjectVo);
         if(!(_loc11_ && Boolean(_loc2_)))
         {
            §§goto(addr143);
         }
         §§goto(addr236);
      }
   }
}

