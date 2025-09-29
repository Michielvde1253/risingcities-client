package net.bigpoint.cityrama.controller.applicationModes.move
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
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
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.cityrama.view.hud.HUDMediator;
   import net.bigpoint.cityrama.view.playfieldItemInventory.PlayfieldItemInventoryMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ApplicationModeMoveDeinitialize extends SimpleCommand
   {
      public function ApplicationModeMoveDeinitialize()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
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
         var _loc2_:FieldMoveProxy = FieldMoveProxy(facade.retrieveProxy(FieldMoveProxy.NAME));
         var _loc3_:PlayfieldObjectsProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
         var _loc4_:GridProxy = GridProxy(facade.retrieveProxy(GridProxy.NAME));
         var _loc5_:BasementViewProxy = BasementViewProxy(facade.retrieveProxy(BasementViewProxy.NAME));
         var _loc6_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         var _loc7_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         var _loc8_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         if(!(_loc15_ && Boolean(this)))
         {
            _loc4_.tileGridVisiblity = false;
            if(_loc16_ || Boolean(_loc3_))
            {
               _loc4_.itemGridVisiblity = false;
               if(_loc15_ && Boolean(this))
               {
               }
            }
            addr112:
            var _loc13_:int = 0;
            var _loc14_:* = _loc3_.billboardList;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc14_,_loc13_));
               if(!(_loc15_ && Boolean(_loc2_)))
               {
                  if(§§pop())
                  {
                     continue;
                  }
                  if(!_loc15_)
                  {
                     if(_loc16_ || Boolean(_loc2_))
                     {
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           _loc13_ = 0;
                           if(_loc16_ || Boolean(param1))
                           {
                              _loc14_ = _loc3_.clientFieldObjectsList;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc14_,_loc13_));
                                 break loop0;
                              }
                           }
                        }
                        sendNotification(ApplicationNotificationConstants.SHOW_ALL_ICONS);
                        §§goto(addr732);
                     }
                     addr181:
                     if(_loc16_)
                     {
                        §§push(_loc2_.objectToMove);
                        if(_loc16_)
                        {
                           if(§§pop() != null)
                           {
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 §§push(_loc2_.objectToMove);
                                 if(_loc16_)
                                 {
                                    §§push(§§pop() is BillboardObject);
                                    if(_loc16_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc15_)
                                          {
                                             §§push(_loc2_.objectToMove);
                                             if(!_loc15_)
                                             {
                                                _loc11_ = §§pop() as BillboardObject;
                                                §§push(_loc11_.billboardObjectVo);
                                                if(!_loc15_)
                                                {
                                                   §§pop().matrix3dCoordinates = _loc2_.originalPosition;
                                                   if(_loc16_)
                                                   {
                                                      _loc11_.shrinkHitzone();
                                                      if(!_loc15_)
                                                      {
                                                         §§push(_loc11_.billboardObjectVo);
                                                         if(_loc16_ || Boolean(_loc2_))
                                                         {
                                                            addr259:
                                                            §§push(false);
                                                            if(_loc16_ || Boolean(this))
                                                            {
                                                               §§pop().isRestrictedByGround = §§pop();
                                                               if(_loc16_)
                                                               {
                                                                  §§push(_loc11_.billboardObjectVo);
                                                                  if(_loc15_ && Boolean(param1))
                                                                  {
                                                                  }
                                                               }
                                                               addr403:
                                                               facade.sendNotification(ApplicationNotificationConstants.HIDE_HEATMAP);
                                                               if(_loc16_ || Boolean(_loc2_))
                                                               {
                                                                  addr414:
                                                                  PlayFieldHighlightedObjectsProxy(facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME)).resetHighlight();
                                                               }
                                                               §§push(_loc11_.billboardObjectVo);
                                                            }
                                                            §§pop().isBlockedByObject = §§pop();
                                                            if(_loc16_)
                                                            {
                                                               sendNotification(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM,_loc2_.objectToMove);
                                                               if(_loc16_ || Boolean(_loc2_))
                                                               {
                                                                  _loc2_.objectToMove.invalidateHighlightManager(HighlightManager.COLOR_RESET);
                                                                  if(_loc16_)
                                                                  {
                                                                     _loc3_.reAddGameObjVoToMatrix(_loc11_.billboardObjectVo);
                                                                     if(!_loc15_)
                                                                     {
                                                                        §§push(_loc5_.isBaseViewEnabled);
                                                                        if(!(_loc15_ && Boolean(this)))
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(!(_loc15_ && Boolean(_loc2_)))
                                                                              {
                                                                                 _loc5_.changeBaseViewForSingleBillboard(_loc11_);
                                                                                 if(_loc16_ || Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        addr320:
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc15_)
                                                                           {
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(_loc11_ is ResidentialFieldObject);
                                                                           if(_loc16_ || Boolean(this))
                                                                           {
                                                                              addr361:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc15_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(_loc11_ is IEmergencyInfrastructure);
                                                                              }
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(!(_loc15_ && Boolean(this)))
                                                                              {
                                                                                 addr390:
                                                                                 _loc8_.addObject((_loc11_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                                                                 if(_loc16_ || Boolean(_loc3_))
                                                                                 {
                                                                                    §§goto(addr403);
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr403);
                                                                     }
                                                                     addr364:
                                                                     facade.sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                                                                     if(_loc15_)
                                                                     {
                                                                     }
                                                                     §§goto(addr403);
                                                                  }
                                                               }
                                                               §§goto(addr403);
                                                            }
                                                            §§goto(addr414);
                                                         }
                                                         §§goto(addr259);
                                                         §§push(false);
                                                      }
                                                      _loc7_.addShop(_loc11_ as ShopFieldObject);
                                                      if(!(_loc15_ && Boolean(this)))
                                                      {
                                                         (_loc11_ as ShopFieldObject).shopFieldObjectVo.formerPosition = null;
                                                         if(_loc16_)
                                                         {
                                                            facade.sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                                                            if(_loc16_)
                                                            {
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr364);
                                                         }
                                                         §§goto(addr403);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr390);
                                                      }
                                                   }
                                                   §§push(_loc11_ is ShopFieldObject);
                                                   if(_loc16_)
                                                   {
                                                      §§goto(addr320);
                                                   }
                                                   §§goto(addr361);
                                                }
                                                _loc12_ = §§pop().matrix3dCoordinates.clone() as Cuboid;
                                                _loc12_.width += 2;
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                   _loc12_.height += 2;
                                                   if(!(_loc15_ && Boolean(_loc2_)))
                                                   {
                                                      --_loc12_.x;
                                                      if(!_loc15_)
                                                      {
                                                         --_loc12_.y;
                                                         if(!(_loc15_ && Boolean(_loc2_)))
                                                         {
                                                            _loc11_.billboardObjectVo.isConnectedToStreet = _loc3_.iPlaneObjectVosByCuboid(_loc12_).length > 1;
                                                            if(_loc15_)
                                                            {
                                                            }
                                                            addr628:
                                                            _loc2_.objectToMove = null;
                                                         }
                                                      }
                                                   }
                                                   _loc11_.invalidateIconStateManager();
                                                   if(_loc16_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                                addr620:
                                                _loc2_.objectToMove.invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL,false);
                                                if(_loc16_)
                                                {
                                                   §§goto(addr628);
                                                }
                                             }
                                             else
                                             {
                                                addr539:
                                                if(§§pop() is PlaneObject)
                                                {
                                                   if(_loc16_ || Boolean(_loc2_))
                                                   {
                                                      §§push(_loc2_.objectToMove);
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(_loc2_.objectToMove);
                                                }
                                             }
                                             addr720:
                                             sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                             if(!(_loc15_ && Boolean(this)))
                                             {
                                                addr732:
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   addr750:
                                                   sendNotification(VirtualTaskNotificationInterest.APPLICATIONMODES_MOVE_DEINIT);
                                                   if(_loc15_ && Boolean(param1))
                                                   {
                                                   }
                                                   §§goto(addr765);
                                                }
                                                sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE_PLAYFIELD_RESOURCES);
                                             }
                                             §§goto(addr765);
                                          }
                                          §§goto(addr686);
                                       }
                                       else
                                       {
                                          §§push(_loc2_.objectToMove);
                                          if(_loc16_ || Boolean(param1))
                                          {
                                             §§push(§§pop() is IPlaneObject);
                                             if(_loc15_)
                                             {
                                             }
                                             §§goto(addr539);
                                          }
                                       }
                                       addr551:
                                       (§§pop() as PlaneObject).restEventListener();
                                       if(!_loc15_)
                                       {
                                          addr569:
                                          sendNotification(ApplicationNotificationConstants.GROUND_MOVE_GROUND,_loc2_.objectToMove);
                                          if(_loc16_ || Boolean(param1))
                                          {
                                             TweenMax.to((_loc2_.objectToMove as IPlaneObject).container,0,{"colorTransform":{
                                                "tint":255,
                                                "tintAmount":0
                                             }});
                                             if(_loc16_ || Boolean(_loc3_))
                                             {
                                                _loc3_.reAddGameObjVoToMatrix((_loc2_.objectToMove as IPlaneObject).objectVo,_loc2_.objectToMove);
                                                if(_loc16_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr620);
                                                }
                                                §§goto(addr732);
                                             }
                                             §§goto(addr720);
                                          }
                                          addr637:
                                          (facade.retrieveMediator(HUDMediator.NAME) as HUDMediator).visible(true);
                                          if(_loc16_ || Boolean(this))
                                          {
                                             facade.removeMediator(PlayfieldItemInventoryMediator.NAME);
                                             if(_loc16_)
                                             {
                                                facade.removeCommand(ApplicationNotificationConstants.FIELD_MOUSE_MOVE);
                                                if(_loc16_)
                                                {
                                                   facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER);
                                                   if(_loc16_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                   §§goto(addr720);
                                                }
                                             }
                                             addr675:
                                             facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT);
                                             if(_loc16_ || Boolean(param1))
                                             {
                                                addr686:
                                                facade.removeCommand(ApplicationNotificationConstants.INVENTORY_ITEM_SELECTED_FOR_MOVE);
                                                if(_loc15_ && Boolean(this))
                                                {
                                                }
                                                §§goto(addr765);
                                             }
                                             §§goto(addr720);
                                          }
                                       }
                                       §§goto(addr732);
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc15_ && Boolean(this)))
                                       {
                                          §§push(_loc2_.objectToMove);
                                          if(_loc16_)
                                          {
                                             (§§pop() as IPlaneObject).objectVo.matrix3dCoordinates = _loc2_.originalPosition;
                                             if(_loc15_)
                                             {
                                             }
                                             addr703:
                                             facade.removeCommand(ApplicationNotificationConstants.FIELD_ITEM_DESELECTED_FOR_MOVE);
                                             if(!(_loc15_ && Boolean(_loc2_)))
                                             {
                                                sendNotification(ApplicationNotificationConstants.MENU_SELECTED_DEFAULT_SUB_NAVIGATION_POINT);
                                                if(_loc15_)
                                                {
                                                }
                                                addr765:
                                                return;
                                             }
                                             §§goto(addr720);
                                          }
                                          §§goto(addr539);
                                       }
                                       §§goto(addr750);
                                    }
                                    §§goto(addr620);
                                 }
                              }
                              §§push(_loc2_.objectToMove);
                              if(_loc16_ || Boolean(_loc3_))
                              {
                                 §§goto(addr539);
                              }
                              §§goto(addr551);
                           }
                           facade.removeProxy(FieldMoveProxy.NAME);
                           if(!_loc15_)
                           {
                              §§goto(addr637);
                           }
                           §§goto(addr675);
                        }
                        (§§pop() as PierObject).restEventListener();
                        if(!(_loc15_ && Boolean(_loc3_)))
                        {
                           §§goto(addr569);
                        }
                        §§goto(addr720);
                     }
                     facade.removeCommand(ApplicationNotificationConstants.INVENTORY_ITEM_DESELECTED_FOR_MOVE);
                     if(_loc16_)
                     {
                        §§goto(addr703);
                     }
                     §§goto(addr750);
                  }
                  §§goto(addr181);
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
               §§goto(addr180);
            }
         }
         _loc6_.restrictionGridVisibility = false;
         §§goto(addr112);
      }
   }
}

