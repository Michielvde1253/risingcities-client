package net.bigpoint.cityrama.controller.applicationModes.move
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayFieldHighlightedObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldClickToPlaceFieldMoveItemCommand extends SimpleCommand implements ICommand
   {
      public function FieldClickToPlaceFieldMoveItemCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      private static function checkForIdenticalPosition(param1:Cuboid, param2:Cuboid) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            §§push(param1.y == param2.y);
            if(!_loc4_)
            {
               §§push(§§pop());
               if(!(_loc4_ && FieldClickToPlaceFieldMoveItemCommand))
               {
                  addr67:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(_loc3_ || FieldClickToPlaceFieldMoveItemCommand)
                        {
                        }
                        addr77:
                        §§push(param1.z == param2.z);
                     }
                  }
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§pop();
                     §§goto(addr77);
                  }
               }
            }
            §§goto(addr82);
         }
         §§push(param1.x == param2.x);
         if(_loc3_)
         {
            §§goto(addr67);
         }
         addr82:
         return §§pop();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc21_:Boolean = true;
         var _loc22_:Boolean = false;
         var _loc11_:IInteraction = null;
         var _loc12_:ConfigPlayfieldItemDTO = null;
         var _loc13_:BillboardObject = null;
         var _loc14_:ClientFieldObject = null;
         var _loc15_:BillboardObject = null;
         var _loc16_:SecurityGradeHeatMapMediator = null;
         var _loc17_:SecurityGradeHeatMapMediator = null;
         var _loc18_:IPlaneObject = null;
         var _loc2_:FieldMoveProxy = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
         var _loc3_:GridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         var _loc4_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         var _loc5_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc6_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc7_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         var _loc8_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         var _loc9_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         var _loc10_:PlayFieldHighlightedObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
         if(!(_loc22_ && Boolean(param1)))
         {
            §§push(_loc2_.objectToMove);
            if(!(_loc22_ && Boolean(this)))
            {
               addr159:
               §§push(§§pop() == null);
               if(!(_loc22_ && Boolean(this)))
               {
                  §§push(!§§pop());
                  if(_loc21_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc21_)
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc21_ || Boolean(param1))
                  {
                  }
                  addr160:
                  §§push(_loc2_.objectToMove);
               }
               if(§§pop())
               {
                  §§goto(addr160);
               }
               §§goto(addr716);
            }
            _loc11_ = §§pop();
            §§push(_loc11_ is BillboardObject);
            if(_loc21_)
            {
               if(§§pop())
               {
                  if(_loc21_ || Boolean(this))
                  {
                     _loc12_ = (_loc11_ as BillboardObject).billboardObjectVo.configPlayfieldItemVo;
                     if(_loc21_ || Boolean(_loc2_))
                     {
                     }
                     addr212:
                     §§push(_loc11_ is BillboardObject);
                     if(!(_loc22_ && Boolean(_loc3_)))
                     {
                        addr222:
                        if(§§pop())
                        {
                           if(!(_loc22_ && Boolean(_loc2_)))
                           {
                              _loc15_ = _loc11_ as BillboardObject;
                              if(_loc21_ || Boolean(param1))
                              {
                                 _loc5_.playBuildingClick();
                                 if(_loc21_)
                                 {
                                    _loc15_.billboardObjectVo.matrix3dCoordinates = _loc3_.selectedCuboid;
                                    if(_loc21_)
                                    {
                                       _loc15_.shrinkHitzone();
                                       if(!(_loc22_ && Boolean(_loc3_)))
                                       {
                                          §§push(checkForIdenticalPosition(_loc3_.selectedCuboid,_loc2_.originalPosition));
                                          if(_loc21_ || Boolean(this))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc21_ || Boolean(this))
                                                {
                                                   §§push(_loc15_ is DecorationFieldObject);
                                                   if(!(_loc22_ && Boolean(this)))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc22_)
                                                         {
                                                            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_DECORATION_MOVE,_loc15_.billboardObjectVo);
                                                            if(_loc21_)
                                                            {
                                                               addr313:
                                                               §§push(_loc15_ is IEmergencyInfrastructure);
                                                               if(_loc21_ || Boolean(this))
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc21_)
                                                                     {
                                                                        _loc16_ = facade.retrieveMediator(SecurityGradeHeatMapMediator.NAME) as SecurityGradeHeatMapMediator;
                                                                        _loc16_.hideRangeRect();
                                                                     }
                                                                     addr612:
                                                                     _loc10_.resetHighlightedShops();
                                                                     if(!(_loc22_ && Boolean(this)))
                                                                     {
                                                                        addr621:
                                                                        _loc10_.resetHighlight();
                                                                        if(_loc21_ || Boolean(this))
                                                                        {
                                                                        }
                                                                        addr642:
                                                                        facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT,PlayfieldInteractiveRollOutForMoveCommand);
                                                                        if(_loc22_)
                                                                        {
                                                                        }
                                                                        addr654:
                                                                        var _loc19_:int = 0;
                                                                        var _loc20_:* = _loc6_.billboardList;
                                                                        loop0:
                                                                        while(true)
                                                                        {
                                                                           §§push(§§hasnext(_loc20_,_loc19_));
                                                                           if(!_loc22_)
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 continue;
                                                                              }
                                                                              if(_loc21_)
                                                                              {
                                                                                 if(_loc21_ || Boolean(param1))
                                                                                 {
                                                                                    if(!_loc22_)
                                                                                    {
                                                                                       _loc19_ = 0;
                                                                                       if(_loc22_)
                                                                                       {
                                                                                       }
                                                                                       addr715:
                                                                                    }
                                                                                    §§goto(addr716);
                                                                                 }
                                                                                 _loc20_ = _loc6_.clientFieldObjectsList;
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§hasnext(_loc20_,_loc19_));
                                                                                    break loop0;
                                                                                 }
                                                                              }
                                                                              §§goto(addr715);
                                                                           }
                                                                           break;
                                                                           _loc13_ = §§nextvalue(_loc19_,_loc20_);
                                                                           _loc13_.changeInteractionstate(true);
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              _loc14_ = §§nextvalue(_loc19_,_loc20_);
                                                                              _loc14_.changeInteractionstate(true);
                                                                              continue;
                                                                           }
                                                                           §§goto(addr714);
                                                                        }
                                                                     }
                                                                     addr649:
                                                                     facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK,FieldClickToSelectFieldMoveItemCommand);
                                                                     §§goto(addr654);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr395:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc22_)
                                                                     {
                                                                        _loc8_.addObject((_loc15_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                                                        if(_loc21_ || Boolean(_loc2_))
                                                                        {
                                                                           _loc17_ = facade.retrieveMediator(SecurityGradeHeatMapMediator.NAME) as SecurityGradeHeatMapMediator;
                                                                           _loc17_.hideRangeRect();
                                                                        }
                                                                        addr440:
                                                                        §§push(_loc15_ is ShopFieldObject);
                                                                        if(_loc21_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc22_ && Boolean(_loc2_))
                                                                              {
                                                                              }
                                                                              addr486:
                                                                              _loc9_.changeBaseViewForSingleBillboard(_loc15_);
                                                                              if(_loc21_ || Boolean(param1))
                                                                              {
                                                                                 addr496:
                                                                              }
                                                                              §§goto(addr649);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc15_ is ResidentialFieldObject);
                                                                              if(_loc21_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     addr481:
                                                                     §§push(_loc9_.isBaseViewEnabled);
                                                                     addr460:
                                                                  }
                                                               }
                                                               TweenMax.to(_loc15_.presentation,0,{"colorTransform":{
                                                                  "tint":0,
                                                                  "tintAmount":0
                                                               }});
                                                               if(_loc21_ || Boolean(_loc2_))
                                                               {
                                                                  §§goto(addr440);
                                                               }
                                                               _loc3_.itemGridVisiblity = false;
                                                               if(_loc21_ || Boolean(this))
                                                               {
                                                                  addr605:
                                                                  sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                                                  if(_loc21_)
                                                                  {
                                                                     §§goto(addr612);
                                                                  }
                                                                  §§goto(addr621);
                                                               }
                                                               §§goto(addr612);
                                                            }
                                                         }
                                                         addr469:
                                                         sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                                                         if(_loc21_ || Boolean(_loc3_))
                                                         {
                                                            §§goto(addr481);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_MOVE_BUILDING,_loc15_.billboardObjectVo);
                                                         if(_loc21_)
                                                         {
                                                            §§goto(addr313);
                                                         }
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!_loc22_)
                                                      {
                                                         §§goto(addr486);
                                                      }
                                                      §§goto(addr621);
                                                   }
                                                   §§goto(addr496);
                                                }
                                                else
                                                {
                                                   addr358:
                                                   _loc7_.addShop(_loc15_ as ShopFieldObject);
                                                   if(_loc21_)
                                                   {
                                                      (_loc15_ as ShopFieldObject).shopFieldObjectVo.formerPosition = null;
                                                      if(_loc22_ && Boolean(this))
                                                      {
                                                      }
                                                      §§goto(addr486);
                                                   }
                                                   sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                                   if(!_loc22_)
                                                   {
                                                      addr385:
                                                      §§push(_loc15_ is IEmergencyInfrastructure);
                                                      if(!(_loc22_ && Boolean(_loc2_)))
                                                      {
                                                         §§goto(addr395);
                                                      }
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                _loc6_.reAddGameObjVoToMatrix(_loc15_.billboardObjectVo);
                                                if(_loc21_)
                                                {
                                                }
                                             }
                                             addr630:
                                             facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER,PlayfieldInteractiveRollOverForMoveCommand);
                                             if(!(_loc22_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr642);
                                             }
                                             §§goto(addr621);
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc22_)
                                             {
                                                §§goto(addr469);
                                             }
                                             §§goto(addr630);
                                          }
                                          §§goto(addr481);
                                       }
                                       addr570:
                                       _loc4_.restrictionGridVisibility = false;
                                       if(_loc21_ || Boolean(_loc3_))
                                       {
                                       }
                                       §§goto(addr605);
                                    }
                                    sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                                    if(!_loc22_)
                                    {
                                       §§goto(addr460);
                                    }
                                    §§goto(addr621);
                                 }
                                 §§push(_loc15_ is ShopFieldObject);
                                 if(_loc21_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc22_)
                                       {
                                       }
                                       §§goto(addr358);
                                    }
                                    §§goto(addr385);
                                 }
                                 §§goto(addr395);
                              }
                              _loc2_.objectToMove = null;
                              if(_loc21_)
                              {
                                 _loc3_.tileGridVisiblity = false;
                                 if(!(_loc22_ && Boolean(this)))
                                 {
                                    §§goto(addr313);
                                 }
                              }
                              §§goto(addr621);
                           }
                           else
                           {
                              addr501:
                              _loc18_ = _loc11_ as IPlaneObject;
                              _loc18_.objectVo.matrix3dCoordinates = _loc3_.selectedCuboid;
                              if(_loc21_)
                              {
                                 _loc5_.playStreetBuild();
                                 if(_loc21_ || Boolean(param1))
                                 {
                                    if(!checkForIdenticalPosition(_loc3_.selectedCuboid,_loc2_.originalPosition))
                                    {
                                       if(_loc21_)
                                       {
                                          sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_MOVE_GROUND,_loc18_.objectVo);
                                          if(_loc21_)
                                          {
                                          }
                                          addr552:
                                          TweenMax.to(_loc18_.container,0,{"colorTransform":{
                                             "tint":0,
                                             "tintAmount":0
                                          }});
                                       }
                                    }
                                    else
                                    {
                                       _loc6_.reAddGameObjVoToMatrix(_loc18_.objectVo,_loc11_);
                                       if(!(_loc22_ && Boolean(this)))
                                       {
                                          §§goto(addr552);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr552);
                           }
                        }
                        else
                        {
                           §§push(_loc11_ is IPlaneObject);
                        }
                        addr564:
                        sendNotification(ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE);
                        if(!_loc22_)
                        {
                           §§goto(addr570);
                        }
                        §§goto(addr621);
                     }
                     if(§§pop())
                     {
                        §§goto(addr501);
                     }
                     §§goto(addr564);
                  }
                  else
                  {
                     addr197:
                     _loc12_ = (_loc11_ as IPlaneObject).objectVo.configPlayfieldItemVo;
                  }
               }
               else
               {
                  §§push(_loc2_.objectToMove is IPlaneObject);
               }
               addr204:
               §§push(_loc4_.positionPossible(_loc12_));
               if(!_loc22_)
               {
                  if(§§pop())
                  {
                     if(!_loc22_)
                     {
                        §§goto(addr212);
                     }
                     §§goto(addr501);
                  }
                  addr716:
                  return;
               }
               §§goto(addr222);
            }
            if(§§pop())
            {
               §§goto(addr197);
            }
            §§goto(addr204);
         }
         §§push(_loc3_.selectedRectangleIsFree);
         if(!_loc22_)
         {
            §§push(§§pop());
         }
         §§goto(addr159);
      }
   }
}

