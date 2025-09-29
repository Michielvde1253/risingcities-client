package net.bigpoint.cityrama.controller.applicationModes.move.playfieldItemInventory
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.controller.applicationModes.move.FieldClickToSelectFieldMoveItemCommand;
   import net.bigpoint.cityrama.controller.applicationModes.move.PlayfieldInteractiveRollOutForMoveCommand;
   import net.bigpoint.cityrama.controller.applicationModes.move.PlayfieldInteractiveRollOverForMoveCommand;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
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
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ResetSelectedFieldItemForMoveCommand extends SimpleCommand implements ICommand
   {
      public function ResetSelectedFieldItemForMoveCommand()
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
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc9_:BillboardObject = null;
         var _loc10_:ClientFieldObject = null;
         var _loc11_:BillboardObject = null;
         var _loc12_:Cuboid = null;
         var _loc2_:GridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         var _loc3_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         var _loc4_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc5_:FieldMoveProxy = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
         var _loc6_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         var _loc7_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         var _loc8_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         if(_loc16_)
         {
            if(_loc5_.objectToMove != null)
            {
               if(!_loc15_)
               {
                  _loc2_.tileGridVisiblity = false;
                  if(_loc15_)
                  {
                  }
               }
               _loc2_.itemGridVisiblity = false;
               if(_loc16_)
               {
               }
               addr110:
               var _loc13_:int = 0;
               var _loc14_:* = _loc4_.billboardList;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc14_,_loc13_));
                  if(_loc16_)
                  {
                     if(§§pop())
                     {
                        continue;
                     }
                     if(!_loc15_)
                     {
                        if(_loc16_ || Boolean(_loc2_))
                        {
                           if(_loc16_)
                           {
                              _loc13_ = 0;
                              if(_loc15_)
                              {
                              }
                              addr164:
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER,PlayfieldInteractiveRollOverForMoveCommand);
                                 if(_loc16_)
                                 {
                                    facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT,PlayfieldInteractiveRollOutForMoveCommand);
                                    if(_loc15_ && Boolean(this))
                                    {
                                    }
                                    addr203:
                                    §§push(_loc5_.objectToMove);
                                    if(_loc16_ || Boolean(param1))
                                    {
                                       §§push(§§pop() is BillboardObject);
                                       if(_loc16_ || Boolean(_loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc15_)
                                             {
                                             }
                                             addr569:
                                             sendNotification(ApplicationNotificationConstants.GROUND_MOVE_GROUND,_loc5_.objectToMove);
                                             if(_loc16_ || Boolean(_loc2_))
                                             {
                                                TweenMax.to((_loc5_.objectToMove as IPlaneObject).container,0,{"colorTransform":{
                                                   "tint":255,
                                                   "tintAmount":0
                                                }});
                                                if(_loc16_ || Boolean(_loc2_))
                                                {
                                                }
                                                addr620:
                                                _loc5_.objectToMove.invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL,false);
                                                if(!_loc15_)
                                                {
                                                   _loc5_.objectToMove = null;
                                                   if(_loc15_)
                                                   {
                                                   }
                                                }
                                                sendNotification(ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE);
                                             }
                                             _loc4_.reAddGameObjVoToMatrix((_loc5_.objectToMove as IPlaneObject).objectVo,_loc5_.objectToMove);
                                             §§goto(addr620);
                                          }
                                          else
                                          {
                                             §§push(_loc5_.objectToMove);
                                             if(!_loc15_)
                                             {
                                                §§push(§§pop() is IPlaneObject);
                                                if(_loc15_ && Boolean(_loc2_))
                                                {
                                                }
                                                addr539:
                                                if(§§pop())
                                                {
                                                   if(_loc15_ && Boolean(_loc3_))
                                                   {
                                                   }
                                                   addr556:
                                                   §§goto(addr569);
                                                }
                                                else
                                                {
                                                   §§push(_loc5_.objectToMove);
                                                }
                                                (§§pop() as PierObject).restEventListener();
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                }
                                                §§goto(addr569);
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc16_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc5_.objectToMove);
                                             if(!_loc15_)
                                             {
                                                (§§pop() as IPlaneObject).objectVo.matrix3dCoordinates = _loc5_.originalPosition;
                                                if(!_loc15_)
                                                {
                                                   §§push(_loc5_.objectToMove);
                                                   if(_loc16_)
                                                   {
                                                   }
                                                   addr551:
                                                   (§§pop() as PlaneObject).restEventListener();
                                                   if(_loc16_)
                                                   {
                                                      §§goto(addr556);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       §§goto(addr620);
                                    }
                                    addr537:
                                    §§goto(addr539);
                                    §§push(§§pop() is PlaneObject);
                                 }
                                 §§push(_loc5_.objectToMove);
                                 if(!(_loc15_ && Boolean(_loc2_)))
                                 {
                                    _loc11_ = §§pop() as BillboardObject;
                                    §§push(_loc11_.billboardObjectVo);
                                    if(_loc16_)
                                    {
                                       §§pop().matrix3dCoordinates = _loc5_.originalPosition;
                                       if(!(_loc15_ && Boolean(_loc2_)))
                                       {
                                          _loc11_.shrinkHitzone();
                                          if(_loc16_)
                                          {
                                             §§push(_loc11_.billboardObjectVo);
                                             if(!_loc15_)
                                             {
                                                §§push(false);
                                                if(!_loc15_)
                                                {
                                                   §§pop().isRestrictedByGround = §§pop();
                                                   if(_loc16_)
                                                   {
                                                      §§push(_loc11_.billboardObjectVo);
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                   addr273:
                                                   sendNotification(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM,_loc11_);
                                                   if(_loc16_ || Boolean(_loc2_))
                                                   {
                                                      _loc5_.objectToMove.invalidateHighlightManager(HighlightManager.COLOR_RESET);
                                                      if(_loc15_ && Boolean(this))
                                                      {
                                                      }
                                                      addr436:
                                                      §§push(_loc11_.billboardObjectVo);
                                                      addr372:
                                                   }
                                                   facade.sendNotification(ApplicationNotificationConstants.HIDE_HEATMAP);
                                                   if(_loc16_ || Boolean(this))
                                                   {
                                                      addr429:
                                                      PlayFieldHighlightedObjectsProxy(facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME)).resetHighlight();
                                                   }
                                                   §§goto(addr436);
                                                }
                                                addr270:
                                                §§pop().isBlockedByObject = §§pop();
                                                if(!_loc15_)
                                                {
                                                   §§goto(addr273);
                                                }
                                                addr365:
                                                facade.sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                                                if(_loc16_)
                                                {
                                                   §§goto(addr372);
                                                }
                                                §§goto(addr436);
                                             }
                                             _loc12_ = §§pop().matrix3dCoordinates.clone() as Cuboid;
                                             _loc12_.width += 2;
                                             if(!_loc15_)
                                             {
                                                _loc12_.height += 2;
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                   --_loc12_.x;
                                                   if(_loc16_ || Boolean(_loc2_))
                                                   {
                                                      --_loc12_.y;
                                                      if(_loc16_)
                                                      {
                                                         _loc11_.billboardObjectVo.isConnectedToStreet = _loc4_.iPlaneObjectVosByCuboid(_loc12_).length > 1;
                                                         if(_loc16_)
                                                         {
                                                         }
                                                         §§goto(addr620);
                                                      }
                                                   }
                                                }
                                             }
                                             _loc11_.invalidateIconStateManager();
                                             if(_loc15_)
                                             {
                                             }
                                          }
                                          _loc4_.reAddGameObjVoToMatrix(_loc11_.billboardObjectVo);
                                          if(_loc16_)
                                          {
                                             §§push(_loc6_.isBaseViewEnabled);
                                             if(_loc16_ || Boolean(_loc3_))
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc15_ && Boolean(_loc2_)))
                                                   {
                                                      _loc6_.changeBaseViewForSingleBillboard(_loc11_);
                                                      if(_loc16_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      §§goto(addr429);
                                                   }
                                                   §§goto(addr273);
                                                }
                                                §§push(_loc11_ is ShopFieldObject);
                                                if(_loc15_)
                                                {
                                                }
                                                addr402:
                                                if(§§pop())
                                                {
                                                   if(_loc15_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                                §§goto(addr436);
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc16_ || Boolean(_loc2_))
                                                {
                                                   _loc7_.addShop(_loc11_ as ShopFieldObject);
                                                   if(!_loc15_)
                                                   {
                                                      (_loc11_ as ShopFieldObject).shopFieldObjectVo.formerPosition = null;
                                                      if(_loc16_)
                                                      {
                                                         §§goto(addr365);
                                                      }
                                                   }
                                                }
                                                §§goto(addr273);
                                             }
                                             else
                                             {
                                                §§push(_loc11_ is ResidentialFieldObject);
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc16_ || Boolean(param1))
                                                      {
                                                         facade.sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                                                         if(_loc15_)
                                                         {
                                                            §§goto(addr273);
                                                         }
                                                      }
                                                      §§goto(addr429);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc11_ is IEmergencyInfrastructure);
                                                   }
                                                }
                                                §§goto(addr402);
                                             }
                                          }
                                          _loc8_.addObject((_loc11_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                          if(!_loc15_)
                                          {
                                             §§goto(addr273);
                                          }
                                       }
                                       §§goto(addr436);
                                    }
                                    §§goto(addr270);
                                    §§push(false);
                                 }
                                 else
                                 {
                                    §§goto(addr537);
                                 }
                                 §§goto(addr620);
                              }
                              facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK,FieldClickToSelectFieldMoveItemCommand);
                              if(_loc16_ || Boolean(this))
                              {
                                 §§goto(addr203);
                              }
                              §§goto(addr620);
                           }
                           §§push(_loc5_.objectToMove);
                           if(_loc16_)
                           {
                              §§goto(addr551);
                           }
                           else
                           {
                              §§goto(addr539);
                           }
                        }
                        _loc14_ = _loc4_.clientFieldObjectsList;
                        while(true)
                        {
                           §§push(§§hasnext(_loc14_,_loc13_));
                           break loop0;
                        }
                     }
                     §§goto(addr164);
                  }
                  break;
                  _loc9_ = §§nextvalue(_loc13_,_loc14_);
                  _loc9_.changeInteractionstate(true);
               }
               while(true)
               {
                  if(§§pop())
                  {
                     _loc10_ = §§nextvalue(_loc13_,_loc14_);
                     _loc10_.changeInteractionstate(true);
                     continue;
                  }
                  §§goto(addr163);
               }
            }
            return;
         }
         sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
         if(_loc16_)
         {
            _loc3_.restrictionGridVisibility = false;
         }
         §§goto(addr110);
      }
   }
}

