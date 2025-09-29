package net.bigpoint.cityrama.controller.applicationModes.move
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayFieldHighlightedObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldClickToPlaceInventoryMoveItemCommand extends SimpleCommand implements ICommand
   {
      public function FieldClickToPlaceInventoryMoveItemCommand()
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
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc9_:BillboardObject = null;
         var _loc10_:BillboardObject = null;
         var _loc11_:BillboardObject = null;
         var _loc12_:ClientFieldObject = null;
         var _loc2_:FieldMoveProxy = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
         var _loc3_:GridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         var _loc4_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         var _loc5_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc6_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         var _loc7_:PlayFieldHighlightedObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
         var _loc8_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(!(_loc15_ && Boolean(this)))
         {
            §§push(_loc2_.objectToMove);
            if(!_loc15_)
            {
               §§push(§§pop() == null);
               if(!_loc15_)
               {
                  §§push(!§§pop());
                  if(_loc15_ && Boolean(_loc3_))
                  {
                  }
                  addr114:
                  §§pop();
                  if(_loc16_ || Boolean(this))
                  {
                     §§push(_loc3_.selectedRectangleIsFree);
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(!(_loc15_ && Boolean(_loc2_)))
                        {
                           §§goto(addr446);
                        }
                     }
                     addr151:
                     if(!§§pop())
                     {
                     }
                     §§goto(addr446);
                  }
               }
               if(§§pop())
               {
                  if(_loc16_ || Boolean(_loc2_))
                  {
                     §§goto(addr114);
                  }
               }
               §§goto(addr446);
            }
            §§goto(addr151);
            §§push(§§pop() is BillboardObject);
         }
         _loc9_ = BillboardObject(_loc2_.objectToMove);
         if(_loc16_)
         {
            if(_loc4_.positionPossible(_loc9_.billboardObjectVo.configPlayfieldItemVo))
            {
               if(_loc16_ || Boolean(this))
               {
                  _loc5_.playBuildingClick();
                  if(_loc16_ || Boolean(param1))
                  {
                  }
                  addr198:
                  _loc8_.addGameObjectByData(_loc9_.billboardObjectVo);
                  addr202:
                  _loc10_ = BillboardObject(_loc8_.getObjectByVo(_loc9_.billboardObjectVo));
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     §§push(_loc6_.isBaseViewEnabled);
                     if(_loc16_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc16_)
                           {
                              _loc6_.changeBaseViewForSingleBillboard(_loc10_);
                              if(_loc15_)
                              {
                              }
                              addr360:
                              facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER,PlayfieldInteractiveRollOverForMoveCommand);
                              if(_loc16_)
                              {
                              }
                              var _loc13_:int = 0;
                              var _loc14_:* = _loc8_.billboardList;
                              loop0:
                              while(true)
                              {
                                 §§push(§§hasnext(_loc14_,_loc13_));
                                 if(!_loc15_)
                                 {
                                    if(§§pop())
                                    {
                                       continue;
                                    }
                                    if(_loc16_)
                                    {
                                       if(_loc16_)
                                       {
                                          if(_loc16_ || Boolean(_loc2_))
                                          {
                                             _loc13_ = 0;
                                             if(_loc15_)
                                             {
                                             }
                                             addr445:
                                          }
                                       }
                                       _loc14_ = _loc8_.clientFieldObjectsList;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc14_,_loc13_));
                                          break loop0;
                                       }
                                    }
                                    §§goto(addr445);
                                 }
                                 break;
                                 _loc11_ = §§nextvalue(_loc13_,_loc14_);
                                 _loc11_.changeInteractionstate(true);
                              }
                              while(true)
                              {
                                 if(§§pop())
                                 {
                                    _loc12_ = §§nextvalue(_loc13_,_loc14_);
                                    _loc12_.changeInteractionstate(true);
                                    continue;
                                 }
                                 §§goto(addr444);
                              }
                           }
                           addr342:
                           _loc7_.resetHighlightedShops();
                           if(!(_loc15_ && Boolean(this)))
                           {
                              addr351:
                              _loc7_.resetHighlight();
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§goto(addr360);
                              }
                           }
                        }
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_MOVE_INVENTORYITEM_TO_PLAYFIELD,_loc9_);
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           facade.sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,_loc9_);
                           if(!_loc15_)
                           {
                              sendNotification(ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE);
                              if(_loc16_)
                              {
                              }
                              §§goto(addr351);
                           }
                           addr279:
                           sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                           if(_loc16_)
                           {
                              addr300:
                              _loc4_.restrictionGridVisibility = false;
                              if(!_loc15_)
                              {
                                 _loc2_.objectToMove = null;
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    _loc3_.tileGridVisiblity = false;
                                    if(!(_loc15_ && Boolean(param1)))
                                    {
                                       _loc3_.itemGridVisiblity = false;
                                       if(_loc16_)
                                       {
                                          sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                          if(_loc16_ || Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr351);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr342);
                           }
                           §§goto(addr360);
                        }
                        §§push(_loc10_ is ShopFieldObject);
                        if(!(_loc15_ && Boolean(_loc3_)))
                        {
                           if(§§pop())
                           {
                              if(_loc16_)
                              {
                                 §§goto(addr279);
                              }
                              §§goto(addr342);
                           }
                           else
                           {
                              §§push(_loc10_ is ResidentialFieldObject);
                           }
                           §§goto(addr300);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc16_)
                        {
                           sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                           if(_loc15_)
                           {
                           }
                           §§goto(addr342);
                        }
                     }
                     §§goto(addr300);
                  }
                  facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT,PlayfieldInteractiveRollOutForMoveCommand);
                  if(_loc16_ || Boolean(param1))
                  {
                     facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK,FieldClickToSelectFieldMoveItemCommand);
                  }
                  §§goto(addr360);
               }
               _loc9_.billboardObjectVo.matrix3dCoordinates = _loc3_.selectedCuboid;
               if(_loc16_ || Boolean(_loc2_))
               {
               }
               §§goto(addr202);
            }
            addr446:
            if(§§pop())
            {
               if(_loc16_ || Boolean(param1))
               {
                  §§push(_loc2_.objectToMove);
               }
            }
            return;
         }
         _loc9_.shrinkHitzone();
         if(_loc15_)
         {
         }
         §§goto(addr198);
      }
   }
}

