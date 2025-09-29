package net.bigpoint.cityrama.controller.applicationModes.move
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.MysteryBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.PowerplantFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ScheduledDropFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.interfaces.IMatrixObject3D;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldMoveMouseForMoveCommand extends SimpleCommand
   {
      public function FieldMoveMouseForMoveCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc20_:Boolean = true;
         var _loc21_:Boolean = false;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:BillboardObject = null;
         var _loc9_:* = false;
         var _loc10_:* = false;
         var _loc11_:PlayfieldObjectsProxy = null;
         var _loc12_:Vector.<IGameObjectVo> = null;
         var _loc13_:IGameObjectVo = null;
         var _loc14_:Vector.<ConfigGroundRestrictionDTO> = null;
         var _loc15_:* = false;
         var _loc16_:ConfigGroundRestrictionDTO = null;
         var _loc17_:IPlaneObject = null;
         var _loc2_:GridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         var _loc3_:PlayfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
         var _loc4_:FieldMoveProxy = FieldMoveProxy(facade.retrieveProxy(FieldMoveProxy.NAME));
         var _loc5_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         if(_loc20_ || Boolean(_loc3_))
         {
            §§push(_loc4_.objectToMove);
            if(!_loc21_)
            {
               if(§§pop() != null)
               {
                  if(!_loc21_)
                  {
                     _loc2_.setPositionByMouse(_loc3_.mouseMatrixPoint.x,_loc3_.mouseMatrixPoint.y);
                     if(_loc21_ && Boolean(_loc2_))
                     {
                     }
                  }
                  addr120:
                  _loc8_ = _loc4_.objectToMove as BillboardObject;
                  addr118:
                  if(!_loc21_)
                  {
                     §§push(int(Math.round(_loc3_.mouseMatrixPoint.x - _loc8_.billboardObjectVo.configPlayfieldItemVo.sizeX / 2)));
                     if(_loc20_ || Boolean(_loc2_))
                     {
                        _loc7_ = §§pop();
                        if(_loc20_ || Boolean(_loc3_))
                        {
                           §§push(int(Math.round(_loc3_.mouseMatrixPoint.y - _loc8_.billboardObjectVo.configPlayfieldItemVo.sizeY / 2)));
                           if(_loc21_)
                           {
                           }
                           addr246:
                           addr248:
                           §§push(§§pop() == _loc4_.originalPosition.y);
                           if(!(_loc21_ && Boolean(_loc3_)))
                           {
                              §§push(!§§pop());
                              if(_loc20_ || Boolean(_loc3_))
                              {
                                 addr265:
                                 if(§§pop())
                                 {
                                    if(_loc20_)
                                    {
                                       return;
                                    }
                                    addr366:
                                    §§push(_loc8_.billboardObjectVo);
                                    if(!(_loc21_ && Boolean(this)))
                                    {
                                       §§push(false);
                                       if(_loc20_)
                                       {
                                          addr378:
                                          §§pop().isBlockedByBoulder = §§pop();
                                          addr453:
                                          if(!_loc21_)
                                          {
                                             §§push(_loc8_.billboardObjectVo);
                                          }
                                          _loc12_ = (_loc11_ = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME))).getGameObjectsByCuboid(_loc2_.selectedCuboid);
                                          for each(_loc13_ in _loc12_)
                                          {
                                             if(!(_loc21_ && Boolean(_loc2_)))
                                             {
                                                §§push(_loc8_.billboardObjectVo);
                                                if(_loc20_ || Boolean(_loc3_))
                                                {
                                                   addr515:
                                                   §§push(true);
                                                   if(!_loc21_)
                                                   {
                                                      §§pop().isBlockedByObject = §§pop();
                                                      if(_loc20_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      addr512:
                                                      §§push(_loc8_.billboardObjectVo);
                                                   }
                                                   §§pop().isBlockedByBoulder = §§pop();
                                                   continue;
                                                }
                                                §§goto(addr515);
                                                §§push(false);
                                             }
                                             if(!(_loc13_ is BoulderObjectVo))
                                             {
                                                continue;
                                             }
                                             if(_loc21_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr512);
                                          }
                                          addr520:
                                          §§push(_loc10_);
                                          if(_loc20_ || Boolean(this))
                                          {
                                             if(!§§pop())
                                             {
                                                if(!_loc21_)
                                                {
                                                   _loc8_.billboardObjectVo.isRestrictedByGround = true;
                                                   if(_loc20_ || Boolean(_loc2_))
                                                   {
                                                      _loc14_ = _loc5_.getAllRestrictionsForItem(_loc8_.billboardObjectVo.configPlayfieldItemVo);
                                                      if(_loc20_)
                                                      {
                                                         _loc15_ = false;
                                                      }
                                                      for each(_loc16_ in _loc14_)
                                                      {
                                                         §§push(_loc16_.whiteList);
                                                         if(_loc20_ || Boolean(_loc2_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               addr591:
                                                               if(_loc20_ || Boolean(this))
                                                               {
                                                                  _loc8_.billboardObjectVo.terrainTypeNeeded = _loc16_.groundType;
                                                                  if(_loc20_)
                                                                  {
                                                                     §§push(true);
                                                                  }
                                                               }
                                                               break;
                                                            }
                                                            continue;
                                                         }
                                                         _loc15_ = §§pop();
                                                         §§goto(addr591);
                                                      }
                                                      if(!(_loc21_ && Boolean(this)))
                                                      {
                                                         if(!_loc15_)
                                                         {
                                                            if(_loc21_ && Boolean(param1))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      _loc8_.billboardObjectVo.terrainTypeNeeded = ServerRestrictionConstants.BUILDINGLAND;
                                                   }
                                                   addr782:
                                                   §§push(_loc4_.objectToMove);
                                                   if(!(_loc21_ && Boolean(_loc2_)))
                                                   {
                                                      addr791:
                                                      §§push(§§pop() is PowerplantFieldObject);
                                                      if(_loc20_)
                                                      {
                                                         addr795:
                                                         §§push(§§pop());
                                                         if(!_loc21_)
                                                         {
                                                            addr798:
                                                            if(!§§pop())
                                                            {
                                                               if(_loc20_)
                                                               {
                                                                  §§pop();
                                                                  if(_loc21_)
                                                                  {
                                                                  }
                                                                  addr995:
                                                                  sendNotification(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_ACTIVATED,_loc8_);
                                                                  if(!_loc21_)
                                                                  {
                                                                     addr1004:
                                                                     if(_loc4_.objectToMove is ResidentialFieldObject)
                                                                     {
                                                                        if(!(_loc21_ && Boolean(_loc2_)))
                                                                        {
                                                                           sendNotification(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_SHOPS_FOR_NEEDS,_loc8_.billboardObjectVo);
                                                                           if(_loc20_ || Boolean(this))
                                                                           {
                                                                           }
                                                                           addr1031:
                                                                        }
                                                                     }
                                                                  }
                                                                  addr1027:
                                                                  sendNotification(ApplicationNotificationConstants.MOUSE_MOVE_FOR_CHANGE_HEATMAP);
                                                                  §§goto(addr1031);
                                                               }
                                                               addr823:
                                                               §§pop();
                                                               if(!(_loc21_ && Boolean(_loc3_)))
                                                               {
                                                                  §§push(_loc4_.objectToMove);
                                                                  if(_loc20_)
                                                                  {
                                                                     §§push(§§pop() is ShopFieldObject);
                                                                     if(!(_loc21_ && Boolean(_loc2_)))
                                                                     {
                                                                        addr844:
                                                                        §§push(§§pop());
                                                                        if(_loc20_ || Boolean(this))
                                                                        {
                                                                           if(!§§pop())
                                                                           {
                                                                              if(!(_loc21_ && Boolean(param1)))
                                                                              {
                                                                                 addr860:
                                                                                 §§pop();
                                                                                 if(_loc20_ || Boolean(_loc2_))
                                                                                 {
                                                                                    §§push(_loc4_.objectToMove);
                                                                                    if(!(_loc21_ && Boolean(param1)))
                                                                                    {
                                                                                       §§push(§§pop() is AcademyFieldObject);
                                                                                       if(_loc20_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr926:
                                                                                    §§push(§§pop() is CitySquareFieldObject);
                                                                                    if(!_loc21_)
                                                                                    {
                                                                                       addr930:
                                                                                       §§push(§§pop());
                                                                                       if(!(_loc21_ && Boolean(param1)))
                                                                                       {
                                                                                          addr938:
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(_loc20_)
                                                                                             {
                                                                                             }
                                                                                             addr971:
                                                                                             §§pop();
                                                                                             if(!_loc21_)
                                                                                             {
                                                                                                addr974:
                                                                                                §§push(_loc4_.objectToMove);
                                                                                                if(_loc21_ && Boolean(this))
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr1004);
                                                                                             }
                                                                                          }
                                                                                          addr962:
                                                                                          §§push(§§pop());
                                                                                       }
                                                                                    }
                                                                                    §§pop();
                                                                                    if(!_loc21_)
                                                                                    {
                                                                                       addr944:
                                                                                       §§push(_loc4_.objectToMove);
                                                                                       if(_loc20_ || Boolean(param1))
                                                                                       {
                                                                                          addr953:
                                                                                          §§push(§§pop() is ScheduledDropFieldObject);
                                                                                          if(!(_loc21_ && Boolean(this)))
                                                                                          {
                                                                                             §§goto(addr962);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr1004);
                                                                                 }
                                                                                 §§goto(addr1027);
                                                                              }
                                                                           }
                                                                           addr881:
                                                                           §§push(§§pop());
                                                                           if(!_loc21_)
                                                                           {
                                                                              if(!§§pop())
                                                                              {
                                                                                 if(!(_loc21_ && Boolean(this)))
                                                                                 {
                                                                                    addr892:
                                                                                    §§pop();
                                                                                    if(_loc20_ || Boolean(this))
                                                                                    {
                                                                                       addr900:
                                                                                       §§push(_loc4_.objectToMove);
                                                                                       if(!_loc21_)
                                                                                       {
                                                                                          §§push(§§pop() is CinemaFieldObject);
                                                                                          if(_loc20_ || Boolean(this))
                                                                                          {
                                                                                          }
                                                                                          addr919:
                                                                                          §§pop();
                                                                                          if(!_loc21_)
                                                                                          {
                                                                                             §§push(_loc4_.objectToMove);
                                                                                             if(_loc21_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1004);
                                                                                          }
                                                                                          §§goto(addr1027);
                                                                                       }
                                                                                       §§goto(addr926);
                                                                                    }
                                                                                    §§goto(addr974);
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr916:
                                                                           if(!§§pop())
                                                                           {
                                                                              if(_loc20_)
                                                                              {
                                                                                 §§goto(addr919);
                                                                              }
                                                                              §§goto(addr962);
                                                                           }
                                                                           §§goto(addr930);
                                                                        }
                                                                        if(!§§pop())
                                                                        {
                                                                           if(!(_loc21_ && Boolean(_loc3_)))
                                                                           {
                                                                              §§goto(addr971);
                                                                           }
                                                                           §§goto(addr1004);
                                                                        }
                                                                     }
                                                                     addr992:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc20_)
                                                                        {
                                                                           §§goto(addr995);
                                                                        }
                                                                     }
                                                                     §§goto(addr1004);
                                                                  }
                                                               }
                                                               §§goto(addr1031);
                                                            }
                                                            addr812:
                                                            §§push(§§pop());
                                                            if(_loc20_ || Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr938);
                                                         }
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc21_)
                                                            {
                                                               §§goto(addr823);
                                                            }
                                                            §§goto(addr892);
                                                         }
                                                         §§goto(addr844);
                                                      }
                                                      addr913:
                                                      §§push(§§pop());
                                                      if(!_loc21_)
                                                      {
                                                         §§goto(addr916);
                                                      }
                                                      §§goto(addr844);
                                                   }
                                                   addr983:
                                                   §§push(§§pop() is MysteryBuildingFieldObject);
                                                   if(!(_loc21_ && Boolean(param1)))
                                                   {
                                                      §§goto(addr992);
                                                   }
                                                   §§goto(addr1004);
                                                }
                                                §§push(_loc4_.objectToMove);
                                                if(_loc20_)
                                                {
                                                   §§push(§§pop() is ProductionFieldObject);
                                                   if(_loc20_)
                                                   {
                                                      §§goto(addr812);
                                                   }
                                                   §§goto(addr881);
                                                }
                                                §§goto(addr983);
                                             }
                                             _loc8_.invalidateHighlightManager(HighlightManager.INMOVE_DISALLOW_TINT);
                                             if(_loc20_ || Boolean(_loc2_))
                                             {
                                                addr628:
                                                _loc8_.updateIndex(_loc7_,_loc6_);
                                                if(!_loc21_)
                                                {
                                                   sendNotification(ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION,_loc4_.objectToMove);
                                                   if(!(_loc21_ && Boolean(_loc3_)))
                                                   {
                                                      addr647:
                                                      §§push(_loc4_.objectToMove);
                                                      if(_loc20_ || Boolean(_loc2_))
                                                      {
                                                         §§push(§§pop() is ShopFieldObject);
                                                         if(!_loc21_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc20_ || Boolean(_loc2_))
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(_loc20_)
                                                                  {
                                                                  }
                                                                  §§goto(addr930);
                                                               }
                                                               addr694:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc20_)
                                                                  {
                                                                  }
                                                                  §§goto(addr1031);
                                                               }
                                                               addr713:
                                                               §§push(_loc4_.objectToMove);
                                                               if(_loc20_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop() is ResidentialFieldObject);
                                                                  if(!(_loc21_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc20_)
                                                                     {
                                                                     }
                                                                     §§goto(addr798);
                                                                  }
                                                                  §§goto(addr913);
                                                               }
                                                               §§goto(addr953);
                                                            }
                                                            if(!§§pop())
                                                            {
                                                               if(_loc20_ || Boolean(this))
                                                               {
                                                                  §§pop();
                                                                  if(!(_loc21_ && Boolean(_loc2_)))
                                                                  {
                                                                     addr750:
                                                                     §§push(_loc4_.objectToMove);
                                                                     if(_loc20_ || Boolean(this))
                                                                     {
                                                                        §§push(§§pop() is InfrastructureBuildingFieldObject);
                                                                        if(_loc20_ || Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                        §§goto(addr930);
                                                                     }
                                                                     §§goto(addr791);
                                                                  }
                                                                  §§goto(addr900);
                                                               }
                                                               §§goto(addr860);
                                                            }
                                                            §§push(§§pop());
                                                            if(_loc20_ || Boolean(param1))
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(!_loc21_)
                                                                  {
                                                                     §§pop();
                                                                     if(_loc20_)
                                                                     {
                                                                        §§goto(addr782);
                                                                     }
                                                                     §§goto(addr974);
                                                                  }
                                                                  §§goto(addr798);
                                                               }
                                                            }
                                                            §§goto(addr795);
                                                         }
                                                         §§goto(addr1004);
                                                      }
                                                      §§goto(addr782);
                                                   }
                                                }
                                                §§goto(addr944);
                                             }
                                             sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,(_loc4_.objectToMove as BillboardObject).billboardObjectVo);
                                             if(!(_loc21_ && Boolean(this)))
                                             {
                                                §§goto(addr713);
                                             }
                                             §§goto(addr750);
                                          }
                                          §§pop();
                                          if(_loc20_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc4_.objectToMove);
                                             if(!_loc21_)
                                             {
                                                §§push(§§pop() is IEmergencyInfrastructure);
                                                if(_loc20_)
                                                {
                                                   §§goto(addr694);
                                                }
                                                §§goto(addr795);
                                             }
                                             §§goto(addr782);
                                          }
                                          §§goto(addr995);
                                       }
                                       addr384:
                                       §§pop().isBlockedByObject = §§pop();
                                       if(!(_loc21_ && Boolean(_loc2_)))
                                       {
                                          §§push(_loc9_);
                                          if(!(_loc21_ && Boolean(this)))
                                          {
                                             addr400:
                                             §§push(§§pop());
                                             if(_loc20_ || Boolean(this))
                                             {
                                             }
                                          }
                                          addr417:
                                          §§pop();
                                          if(!(_loc21_ && Boolean(_loc3_)))
                                          {
                                             §§push(_loc10_);
                                             if(_loc20_)
                                             {
                                                addr428:
                                                §§push(§§pop());
                                                if(_loc20_)
                                                {
                                                }
                                             }
                                             addr452:
                                             if(§§pop())
                                             {
                                             }
                                             §§goto(addr520);
                                          }
                                          §§goto(addr453);
                                       }
                                       §§goto(addr628);
                                    }
                                    §§goto(addr384);
                                    §§push(false);
                                 }
                                 else
                                 {
                                    §§push(_loc3_.checkIfRectIsInUsablePlayfieldSize(new Rectangle(_loc7_,_loc6_,_loc8_.billboardObjectVo.configPlayfieldItemVo.sizeX,_loc8_.billboardObjectVo.configPlayfieldItemVo.sizeY)));
                                    if(_loc20_ || Boolean(_loc3_))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc21_ && Boolean(_loc3_)))
                                          {
                                             addr305:
                                             _loc8_.presentation.visible = false;
                                             if(!_loc20_)
                                             {
                                                §§goto(addr366);
                                             }
                                             §§goto(addr944);
                                          }
                                          §§goto(addr647);
                                       }
                                       else
                                       {
                                          _loc8_.presentation.visible = true;
                                          if(_loc21_)
                                          {
                                          }
                                          addr328:
                                          §§push(_loc5_.positionPossible(_loc8_.billboardObjectVo.configPlayfieldItemVo));
                                          if(!_loc21_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc21_)
                                             {
                                                _loc10_ = §§pop();
                                                if(!(_loc21_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc8_.billboardObjectVo);
                                                   if(!(_loc21_ && Boolean(this)))
                                                   {
                                                      §§push(false);
                                                      if(_loc20_)
                                                      {
                                                         §§pop().isRestrictedByGround = §§pop();
                                                         if(!(_loc21_ && Boolean(_loc3_)))
                                                         {
                                                            §§goto(addr366);
                                                         }
                                                         §§goto(addr453);
                                                      }
                                                      §§goto(addr378);
                                                   }
                                                   §§goto(addr366);
                                                }
                                                §§goto(addr384);
                                             }
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc20_ || Boolean(this))
                                    {
                                       §§goto(addr417);
                                    }
                                    §§goto(addr452);
                                 }
                              }
                           }
                           addr431:
                           if(§§pop())
                           {
                              if(_loc20_ || Boolean(this))
                              {
                                 _loc8_.invalidateHighlightManager(HighlightManager.INMOVE_ALLOW_MOVE_TINT);
                                 if(_loc20_ || Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr378);
                              }
                              §§goto(addr384);
                           }
                           else
                           {
                              §§goto(addr452);
                              §§push(_loc9_);
                           }
                           §§goto(addr378);
                        }
                        addr318:
                        §§push(_loc2_.selectedRectangleIsFree);
                        if(!_loc21_)
                        {
                           addr322:
                           §§push(§§pop());
                           if(!_loc21_)
                           {
                              _loc9_ = §§pop();
                              if(!_loc21_)
                              {
                                 §§goto(addr328);
                              }
                              §§goto(addr378);
                           }
                           §§goto(addr452);
                        }
                        §§goto(addr431);
                     }
                     _loc6_ = §§pop();
                     if(_loc20_)
                     {
                        §§push(_loc8_.xIndex == _loc7_);
                        if(_loc20_)
                        {
                           §§push(§§pop());
                           if(_loc20_)
                           {
                              addr198:
                              if(§§pop())
                              {
                                 if(_loc20_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc20_)
                                    {
                                    }
                                    addr245:
                                    §§goto(addr246);
                                    §§push(_loc6_);
                                 }
                              }
                              §§push(§§pop());
                              if(_loc21_)
                              {
                              }
                              addr239:
                              if(§§pop())
                              {
                                 if(_loc20_)
                                 {
                                    addr242:
                                    §§pop();
                                    if(_loc20_)
                                    {
                                       §§goto(addr245);
                                    }
                                    §§goto(addr384);
                                 }
                                 §§goto(addr400);
                              }
                              §§goto(addr265);
                           }
                           if(§§pop())
                           {
                              if(_loc20_)
                              {
                                 §§pop();
                                 if(_loc20_ || Boolean(_loc2_))
                                 {
                                    §§push(_loc7_);
                                    if(!_loc21_)
                                    {
                                       §§push(_loc4_.originalPosition);
                                       if(_loc20_)
                                       {
                                          §§push(§§pop() == §§pop().x);
                                          if(!(_loc21_ && Boolean(param1)))
                                          {
                                             §§push(!§§pop());
                                             if(_loc20_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop());
                                                if(!_loc21_)
                                                {
                                                   §§goto(addr239);
                                                }
                                                §§goto(addr265);
                                             }
                                             §§goto(addr400);
                                          }
                                          §§goto(addr322);
                                       }
                                       §§goto(addr248);
                                    }
                                    §§goto(addr246);
                                 }
                                 §§goto(addr305);
                              }
                              §§goto(addr242);
                           }
                           §§goto(addr265);
                        }
                        §§goto(addr428);
                     }
                     §§goto(addr318);
                  }
                  §§push(_loc8_.yIndex == _loc6_);
                  if(_loc20_)
                  {
                     §§goto(addr198);
                  }
                  §§goto(addr246);
               }
               §§goto(addr1357);
            }
            §§goto(addr115);
         }
         §§push(_loc4_.objectToMove);
         if(_loc20_ || Boolean(_loc3_))
         {
            addr115:
            if(§§pop() is BillboardObject)
            {
               §§goto(addr118);
            }
            else
            {
               §§push(_loc4_.objectToMove);
               if(_loc20_ || Boolean(this))
               {
                  if(§§pop() is IPlaneObject)
                  {
                     §§push(_loc4_.objectToMove);
                  }
               }
               _loc17_ = §§pop() as IPlaneObject;
               if(!(_loc21_ && Boolean(_loc2_)))
               {
                  §§push(int(Math.round(_loc3_.mouseMatrixPoint.x - _loc17_.objectVo.configPlayfieldItemVo.sizeX / 2)));
                  if(_loc20_)
                  {
                     _loc7_ = §§pop();
                     if(_loc20_ || Boolean(_loc3_))
                     {
                        §§push(int(Math.round(_loc3_.mouseMatrixPoint.y - _loc17_.objectVo.configPlayfieldItemVo.sizeY / 2)));
                        if(!_loc21_)
                        {
                           _loc6_ = §§pop();
                           if(_loc20_)
                           {
                              §§push((_loc17_ as IMatrixObject3D).xIndex);
                              if(!_loc21_)
                              {
                                 §§push(_loc7_);
                                 if(!_loc21_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc20_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc21_ && Boolean(_loc3_)))
                                       {
                                          if(§§pop())
                                          {
                                             if(!(_loc21_ && Boolean(param1)))
                                             {
                                                §§pop();
                                                if(_loc20_ || Boolean(_loc2_))
                                                {
                                                   §§push((_loc17_ as IMatrixObject3D).yIndex);
                                                   if(_loc20_)
                                                   {
                                                   }
                                                }
                                                addr1345:
                                                _loc17_.updateIndex(_loc7_,_loc6_);
                                                if(_loc20_)
                                                {
                                                   addr1351:
                                                   sendNotification(ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION,_loc4_.objectToMove);
                                                }
                                                addr1324:
                                             }
                                             addr1307:
                                             if(§§pop())
                                             {
                                                if(_loc20_)
                                                {
                                                   addr1311:
                                                   (_loc17_ as IInteraction).invalidateHighlightManager(HighlightManager.INMOVE_ALLOW_MOVE_TINT);
                                                   if(!(_loc21_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr1324);
                                                   }
                                                   §§goto(addr1351);
                                                }
                                             }
                                             else
                                             {
                                                (_loc17_ as IInteraction).invalidateHighlightManager(HighlightManager.INMOVE_DISALLOW_TINT);
                                                if(!(_loc21_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr1345);
                                                }
                                             }
                                          }
                                          addr1144:
                                          §§push(§§pop());
                                          if(!_loc21_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc21_ && Boolean(param1)))
                                                {
                                                   addr1155:
                                                   §§pop();
                                                   if(_loc20_)
                                                   {
                                                      §§push(_loc7_);
                                                      if(_loc21_)
                                                      {
                                                      }
                                                      addr1202:
                                                      §§push(§§pop() == _loc4_.originalPosition.y);
                                                      if(!(_loc21_ && Boolean(this)))
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc20_ || Boolean(this))
                                                         {
                                                         }
                                                         addr1285:
                                                         §§push(§§pop());
                                                         if(!_loc21_)
                                                         {
                                                            addr1289:
                                                            if(§§pop())
                                                            {
                                                               if(_loc20_ || Boolean(_loc2_))
                                                               {
                                                               }
                                                               §§goto(addr1307);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr1307);
                                                   }
                                                }
                                                addr1297:
                                                §§pop();
                                                if(!_loc21_)
                                                {
                                                   addr1300:
                                                   §§push(_loc5_.positionPossible(_loc17_.objectVo.configPlayfieldItemVo));
                                                   if(_loc21_)
                                                   {
                                                   }
                                                   §§goto(addr1307);
                                                }
                                             }
                                             addr1221:
                                             if(§§pop())
                                             {
                                                if(_loc20_)
                                                {
                                                   return;
                                                }
                                                addr1257:
                                                _loc17_.container.visible = false;
                                                if(!_loc20_)
                                                {
                                                   §§goto(addr1300);
                                                }
                                             }
                                             else
                                             {
                                                §§push(_loc3_.checkIfRectIsInUsablePlayfieldSize(new Rectangle(_loc7_,_loc6_,_loc17_.objectVo.configPlayfieldItemVo.sizeX,_loc17_.objectVo.configPlayfieldItemVo.sizeY)));
                                                if(!_loc21_)
                                                {
                                                   addr1248:
                                                   if(!§§pop())
                                                   {
                                                      if(_loc20_)
                                                      {
                                                      }
                                                      §§goto(addr1351);
                                                   }
                                                   else
                                                   {
                                                      _loc17_.presentation.visible = true;
                                                      if(_loc20_)
                                                      {
                                                         _loc17_.container.visible = true;
                                                         if(_loc21_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr1311);
                                                }
                                                §§goto(addr1297);
                                             }
                                          }
                                       }
                                       addr1190:
                                       if(§§pop())
                                       {
                                          if(_loc20_)
                                          {
                                             addr1193:
                                             §§pop();
                                             if(_loc20_ || Boolean(this))
                                             {
                                                §§goto(addr1202);
                                                §§push(_loc6_);
                                             }
                                             §§goto(addr1257);
                                          }
                                          §§goto(addr1248);
                                       }
                                       §§goto(addr1221);
                                    }
                                    addr1182:
                                    §§push(§§pop());
                                    if(!(_loc21_ && Boolean(this)))
                                    {
                                       §§goto(addr1190);
                                    }
                                    §§goto(addr1289);
                                 }
                                 addr1141:
                                 §§push(§§pop() == §§pop());
                                 if(!_loc21_)
                                 {
                                    §§goto(addr1144);
                                 }
                                 §§goto(addr1155);
                              }
                           }
                           §§push(_loc2_.selectedRectangleIsFree);
                           if(_loc20_ || Boolean(this))
                           {
                              §§goto(addr1285);
                           }
                           §§goto(addr1307);
                        }
                        §§push(_loc4_.originalPosition);
                        if(_loc20_)
                        {
                           §§push(§§pop() == §§pop().x);
                           if(_loc20_ || Boolean(this))
                           {
                              §§push(!§§pop());
                              if(_loc20_ || Boolean(_loc2_))
                              {
                                 §§goto(addr1182);
                              }
                              §§goto(addr1193);
                           }
                           §§goto(addr1221);
                        }
                        §§goto(addr1202);
                     }
                  }
                  §§goto(addr1141);
                  §§push(_loc6_);
               }
               _loc17_.presentation.visible = false;
               if(_loc20_)
               {
                  §§goto(addr1257);
               }
               §§goto(addr1311);
            }
         }
         §§goto(addr120);
      }
   }
}

