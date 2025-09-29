package net.bigpoint.cityrama.controller.applicationModes.move
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.util.VectorUtilities;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldClickToSelectFieldMoveItemCommand extends SimpleCommand implements ICommand
   {
      public function FieldClickToSelectFieldMoveItemCommand()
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
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = true;
         var _loc11_:Vector.<ConfigGroundRestrictionDTO> = null;
         var _loc12_:BillboardObject = null;
         var _loc13_:BillboardObject = null;
         var _loc14_:ClientFieldObject = null;
         var _loc15_:IPlaneObject = null;
         var _loc2_:PlayfieldInteractiveProxy = facade.retrieveProxy(PlayfieldInteractiveProxy.NAME) as PlayfieldInteractiveProxy;
         var _loc3_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc4_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc5_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         var _loc6_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         var _loc7_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         var _loc8_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         var _loc9_:FieldMoveProxy = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
         var _loc10_:GridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         if(!_loc18_)
         {
            §§push(_loc2_.clickObject);
            if(!_loc18_)
            {
               §§goto(addr778);
            }
            addr147:
            _loc12_ = §§pop() as BillboardObject;
            if(_loc19_ || Boolean(_loc3_))
            {
               _loc2_.clickObject = null;
               if(!_loc18_)
               {
                  §§push(_loc12_);
                  if(!(_loc18_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc19_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc18_ && Boolean(_loc3_)))
                           {
                              §§pop();
                              if(_loc18_)
                              {
                              }
                           }
                        }
                        addr202:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc19_ || Boolean(this))
                        {
                           addr211:
                           §§pop();
                           if(!_loc18_)
                           {
                              addr216:
                              §§push(_loc12_.billboardObjectVo.interactionBlockedByEmergency());
                              if(_loc19_ || Boolean(this))
                              {
                              }
                           }
                           addr233:
                           _loc3_.playBuildingClick();
                           if(!(_loc18_ && Boolean(param1)))
                           {
                              this.removeAndRegisterCommands();
                              if(_loc18_)
                              {
                              }
                           }
                           facade.sendNotification(ApplicationNotificationConstants.FIELD_ITEM_SELECTED_FOR_MOVE,_loc12_);
                        }
                        §§push(!§§pop());
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc18_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr233);
                  }
                  else if(_loc12_.billboardObjectVo.interactionBlockedByEmergency())
                  {
                     if(_loc19_)
                     {
                        addr593:
                        facade.sendNotification(MiniLayerConstants.OPEN_MINI_MOVE_BLOCKED);
                     }
                  }
                  §§goto(addr597);
               }
               var _loc16_:int = 0;
               var _loc17_:* = _loc4_.billboardList;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc17_,_loc16_));
                  if(_loc19_ || Boolean(_loc3_))
                  {
                     if(!§§pop())
                     {
                        if(_loc19_ || Boolean(param1))
                        {
                           if(_loc19_)
                           {
                              if(_loc19_ || Boolean(_loc2_))
                              {
                                 _loc16_ = 0;
                                 if(_loc19_ || Boolean(_loc2_))
                                 {
                                    _loc17_ = _loc4_.clientFieldObjectsList;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc17_,_loc16_));
                                       break loop0;
                                    }
                                 }
                              }
                              §§goto(addr593);
                           }
                           §§goto(addr320);
                        }
                        addr320:
                        if(_loc19_ || Boolean(param1))
                        {
                           _loc12_.expandHitzone();
                           if(_loc19_)
                           {
                              _loc11_ = _loc5_.getAllRestrictionsForItem(_loc12_.billboardObjectVo.configPlayfieldItemVo);
                              if(_loc11_.length > 0)
                              {
                                 if(_loc19_ || Boolean(_loc3_))
                                 {
                                    _loc5_.restrictionItem = _loc12_.billboardObjectVo;
                                    if(!(_loc18_ && Boolean(param1)))
                                    {
                                       _loc5_.restrictionGridSource = _loc11_;
                                       if(!_loc18_)
                                       {
                                          _loc5_.restrictionGridVisibility = true;
                                          if(_loc18_ && Boolean(param1))
                                          {
                                          }
                                          addr400:
                                          _loc6_.changeBaseViewForSingleBillboard(_loc12_);
                                          if(_loc19_)
                                          {
                                             addr405:
                                             §§push(_loc12_ is IInteraction);
                                             if(!(_loc18_ && Boolean(param1)))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc19_)
                                                   {
                                                      IInteraction(_loc12_).invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL);
                                                      if(_loc19_)
                                                      {
                                                      }
                                                      addr583:
                                                      _loc10_.tileGridVisiblity = true;
                                                   }
                                                   addr483:
                                                   _loc9_.originalPosition = _loc12_.billboardObjectVo.matrix3dCoordinates.clone() as Cuboid;
                                                   if(!(_loc18_ && Boolean(_loc2_)))
                                                   {
                                                      addr498:
                                                      _loc12_.billboardObjectVo.lastPositonHistoryPoint = _loc12_.billboardObjectVo.matrix3dCoordinates.clone() as Cuboid;
                                                      if(!(_loc18_ && Boolean(param1)))
                                                      {
                                                         _loc9_.objectToMove = _loc12_;
                                                         if(_loc18_ && Boolean(_loc3_))
                                                         {
                                                         }
                                                      }
                                                      _loc4_.removeGameObjectVofromMatrix(_loc12_.billboardObjectVo);
                                                      if(_loc18_)
                                                      {
                                                      }
                                                      _loc10_.setItemSize(_loc12_.billboardObjectVo.configPlayfieldItemVo.sizeX,_loc12_.billboardObjectVo.configPlayfieldItemVo.sizeY,_loc12_.billboardObjectVo.configPlayfieldItemVo.zLevels.length,VectorUtilities.getMinValue(_loc12_.billboardObjectVo.configPlayfieldItemVo.zLevels));
                                                      if(!_loc18_)
                                                      {
                                                         §§goto(addr583);
                                                      }
                                                   }
                                                   §§goto(addr583);
                                                }
                                             }
                                             addr462:
                                             if(§§pop())
                                             {
                                                if(!(_loc18_ && Boolean(param1)))
                                                {
                                                   _loc8_.removeObject((_loc12_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                                   if(_loc19_)
                                                   {
                                                   }
                                                   §§goto(addr483);
                                                }
                                                §§goto(addr583);
                                             }
                                             this.addNeedIcons(_loc12_);
                                             if(!_loc18_)
                                             {
                                                §§goto(addr483);
                                             }
                                          }
                                          addr441:
                                          (_loc12_ as ShopFieldObject).shopFieldObjectVo.formerPosition = _loc12_.billboardObjectVo.matrix3dCoordinates.clone() as Cuboid;
                                          if(_loc19_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr498);
                                       }
                                       addr459:
                                       §§goto(addr462);
                                       §§push(_loc12_ is IEmergencyInfrastructure);
                                    }
                                    §§push(_loc12_ is ShopFieldObject);
                                    if(!_loc18_)
                                    {
                                       addr431:
                                       if(§§pop())
                                       {
                                          if(_loc19_)
                                          {
                                             _loc7_.removeShop(_loc12_ as ShopFieldObject);
                                             if(_loc19_)
                                             {
                                                §§goto(addr441);
                                             }
                                          }
                                          §§goto(addr583);
                                       }
                                       §§goto(addr459);
                                    }
                                    §§goto(addr462);
                                 }
                                 §§push(_loc10_);
                                 if(_loc19_)
                                 {
                                    §§push(_loc12_.billboardObjectVo);
                                    if(!_loc18_)
                                    {
                                       §§push(Boolean(§§pop().configPlayfieldItemVo.walkable));
                                       if(_loc19_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc19_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          addr557:
                                          §§pop().snapping = §§pop();
                                          if(!_loc18_)
                                          {
                                             §§goto(addr498);
                                          }
                                          §§goto(addr583);
                                       }
                                       §§pop();
                                    }
                                    addr554:
                                    §§goto(addr557);
                                    §§push(Boolean(§§pop().configPlayfieldItemVo.driveable));
                                 }
                                 §§goto(addr554);
                                 §§push(_loc12_.billboardObjectVo);
                              }
                              §§push(_loc6_.isBaseViewEnabled);
                              if(!(_loc18_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc19_ || Boolean(this))
                                    {
                                       §§goto(addr400);
                                    }
                                    §§goto(addr583);
                                 }
                                 §§goto(addr405);
                              }
                              §§goto(addr431);
                           }
                           else
                           {
                              §§goto(addr593);
                           }
                        }
                        addr597:
                        addr778:
                     }
                     continue;
                     if(§§pop() != null)
                     {
                        if(_loc19_ || Boolean(_loc2_))
                        {
                           §§push(this.canBeMoved(_loc2_.clickObject));
                           if(_loc19_ || Boolean(param1))
                           {
                              if(!§§pop())
                              {
                                 if(!(_loc18_ && Boolean(_loc2_)))
                                 {
                                    return;
                                 }
                              }
                           }
                           addr144:
                           if(!§§pop())
                           {
                              §§push(_loc2_.clickObject);
                              if(!(_loc18_ && Boolean(_loc3_)))
                              {
                                 if(§§pop() is IPlaneObject)
                                 {
                                    §§push(_loc2_.clickObject);
                                 }
                              }
                              _loc15_ = §§pop() as IPlaneObject;
                              if(!_loc18_)
                              {
                                 _loc2_.clickObject = null;
                                 if(_loc19_)
                                 {
                                    §§push(Boolean(_loc15_));
                                    if(!_loc18_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc18_)
                                          {
                                             §§pop();
                                             if(_loc19_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                    addr639:
                                    if(§§pop())
                                    {
                                       if(_loc19_)
                                       {
                                          _loc3_.playBuildingClick();
                                          if(!(_loc18_ && Boolean(this)))
                                          {
                                             this.removeAndRegisterCommands();
                                             if(_loc19_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                       }
                                       addr665:
                                       _loc11_ = _loc5_.getAllRestrictionsForItem(_loc15_.objectVo.configPlayfieldItemVo);
                                       if(_loc11_.length > 0)
                                       {
                                          if(_loc19_ || Boolean(_loc3_))
                                          {
                                             _loc5_.restrictionItem = _loc15_.objectVo;
                                             if(!_loc18_)
                                             {
                                                _loc5_.restrictionGridSource = _loc11_;
                                                if(!(_loc18_ && Boolean(_loc3_)))
                                                {
                                                   _loc5_.restrictionGridVisibility = true;
                                                   if(_loc19_)
                                                   {
                                                   }
                                                }
                                                addr714:
                                                (_loc15_.objectVo as PlaneObjectVo).lastPositonHistoryPoint = _loc15_.objectVo.matrix3dCoordinates.clone() as Cuboid;
                                                if(_loc19_)
                                                {
                                                   _loc9_.objectToMove = _loc15_ as IInteraction;
                                                   if(_loc19_)
                                                   {
                                                   }
                                                }
                                             }
                                             _loc4_.removeGameObjectVofromMatrix(_loc15_.objectVo);
                                             if(_loc19_)
                                             {
                                             }
                                          }
                                          _loc10_.setItemSize(_loc15_.objectVo.configPlayfieldItemVo.sizeX,_loc15_.objectVo.configPlayfieldItemVo.sizeY,_loc15_.objectVo.configPlayfieldItemVo.zLevels.length,VectorUtilities.getMinValue(_loc15_.objectVo.configPlayfieldItemVo.zLevels));
                                          if(_loc19_ || Boolean(_loc3_))
                                          {
                                             _loc10_.tileGridVisiblity = true;
                                          }
                                       }
                                       _loc9_.originalPosition = _loc15_.objectVo.matrix3dCoordinates.clone() as Cuboid;
                                       if(_loc19_)
                                       {
                                          §§goto(addr714);
                                       }
                                    }
                                 }
                                 facade.sendNotification(ApplicationNotificationConstants.FIELD_ITEM_SELECTED_FOR_MOVE,_loc15_);
                                 §§goto(addr665);
                              }
                              §§goto(addr639);
                              §§push(Boolean(_loc15_.objectVo.configPlayfieldItemVo.moveable));
                           }
                        }
                        §§push(_loc2_.clickObject);
                     }
                     return;
                  }
                  break;
                  _loc13_ = §§nextvalue(_loc16_,_loc17_);
                  _loc13_.changeInteractionstate(false);
               }
               while(true)
               {
                  if(§§pop())
                  {
                     _loc14_ = §§nextvalue(_loc16_,_loc17_);
                     _loc14_.changeInteractionstate(false);
                     continue;
                  }
                  §§goto(addr319);
               }
            }
            §§push(_loc12_.billboardObjectVo);
            if(!_loc18_)
            {
               §§push(§§pop().configPlayfieldItemVo.moveable);
               if(!(_loc18_ && Boolean(_loc3_)))
               {
                  §§goto(addr202);
               }
               §§goto(addr211);
            }
            §§goto(addr216);
         }
         §§push(_loc2_.clickObject);
         if(!_loc18_)
         {
            §§goto(addr144);
            §§push(§§pop() is BillboardObject);
         }
         §§goto(addr147);
      }
      
      private function removeAndRegisterCommands() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK);
            if(_loc2_ || _loc1_)
            {
               facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK,FieldClickToPlaceFieldMoveItemCommand);
               if(_loc2_)
               {
               }
            }
            §§goto(addr68);
         }
         facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER);
         if(!(_loc1_ && _loc1_))
         {
            facade.removeCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT);
         }
         addr68:
      }
      
      private function addNeedIcons(param1:BillboardObject) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = null;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(param1 is ShopFieldObject);
            if(!_loc4_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr57);
            }
            §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         addr57:
         if(§§pop())
         {
            addr58:
            _loc2_ = new Object();
            if(!_loc4_)
            {
               _loc2_.vo = param1.billboardObjectVo;
               if(!_loc4_)
               {
                  _loc2_.rollOver = false;
                  if(_loc4_)
                  {
                  }
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.SHOW_NEED_ICONS,_loc2_);
         }
         param1 is ResidentialFieldObject;
      }
      
      private function canBeMoved(param1:IInteraction) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:BillboardObject = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(param1 is BillboardObject);
            if(_loc4_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     _loc2_ = param1 as BillboardObject;
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(_loc2_.billboardObjectVo);
                        if(_loc4_)
                        {
                           §§push(§§pop().isExpansionObject);
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§pop());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 if(!§§pop())
                                 {
                                    §§goto(addr123);
                                 }
                                 addr100:
                                 if(§§pop())
                                 {
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(false);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§goto(addr123);
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr136);
                        }
                        §§push(!§§pop().configPlayfieldItemVo.moveable);
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr100);
                        }
                        addr123:
                        if(_loc4_)
                        {
                           §§pop();
                           if(!(_loc3_ && Boolean(this)))
                           {
                              return _loc2_.billboardObjectVo;
                           }
                        }
                     }
                  }
               }
               else
               {
                  §§push(param1 is ClientFieldObject);
                  if(_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           return false;
                        }
                     }
                  }
               }
            }
            return §§pop();
         }
         addr136:
         true;
         return §§pop();
      }
   }
}

