package net.bigpoint.cityrama.controller.applicationModes.move.playfieldItemInventory
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.controller.applicationModes.move.FieldClickToSelectFieldMoveItemCommand;
   import net.bigpoint.cityrama.controller.applicationModes.move.PlayfieldInteractiveRollOutForMoveCommand;
   import net.bigpoint.cityrama.controller.applicationModes.move.PlayfieldInteractiveRollOverForMoveCommand;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayFieldHighlightedObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RemoveSelectedInventoryMoveItemCommand extends SimpleCommand implements ICommand
   {
      public function RemoveSelectedInventoryMoveItemCommand()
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
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc4_:RestrictionProxy = null;
         var _loc5_:GridProxy = null;
         var _loc6_:PlayFieldHighlightedObjectsProxy = null;
         var _loc7_:PlayfieldObjectsProxy = null;
         var _loc8_:BillboardObject = null;
         var _loc9_:* = false;
         var _loc10_:BillboardObject = null;
         var _loc11_:ClientFieldObject = null;
         var _loc2_:FieldMoveProxy = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
         var _loc3_:PlayfieldItemInventoryViewProxy = facade.retrieveProxy(PlayfieldItemInventoryViewProxy.NAME) as PlayfieldItemInventoryViewProxy;
         if(_loc14_)
         {
            §§push(Boolean(_loc2_.objectToMove));
            if(_loc14_)
            {
               if(§§pop())
               {
                  if(_loc14_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr79);
            }
            §§pop();
            if(_loc14_ || Boolean(_loc3_))
            {
               addr79:
               if(!§§pop())
               {
               }
               return;
               §§push(Boolean(_loc3_.currentSelectedInventoryItem));
            }
         }
         _loc4_ = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         _loc5_ = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
         _loc6_ = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
         _loc7_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         _loc8_ = _loc2_.objectToMove as BillboardObject;
         if(_loc14_ || Boolean(_loc3_))
         {
            sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,_loc8_);
            if(!_loc15_)
            {
               §§push(param1.getBody() as Boolean);
               if(!(_loc15_ && Boolean(param1)))
               {
                  _loc9_ = §§pop();
                  §§push(_loc9_);
                  if(_loc14_)
                  {
                     if(§§pop())
                     {
                        if(_loc14_ || Boolean(_loc3_))
                        {
                           sendNotification(ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE);
                           if(_loc14_ || Boolean(param1))
                           {
                           }
                           addr213:
                           _loc4_.restrictionGridVisibility = false;
                           if(_loc14_ || Boolean(_loc3_))
                           {
                           }
                           addr292:
                           facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_CLICK,FieldClickToSelectFieldMoveItemCommand);
                           addr297:
                           var _loc12_:int = 0;
                           var _loc13_:* = _loc7_.billboardList;
                           loop0:
                           while(true)
                           {
                              §§push(§§hasnext(_loc13_,_loc12_));
                              if(_loc14_ || Boolean(this))
                              {
                                 if(§§pop())
                                 {
                                    continue;
                                 }
                                 if(!_loc15_)
                                 {
                                    if(!_loc15_)
                                    {
                                       if(_loc14_ || Boolean(this))
                                       {
                                          _loc12_ = 0;
                                          if(_loc14_)
                                          {
                                             _loc13_ = _loc7_.clientFieldObjectsList;
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc13_,_loc12_));
                                                break loop0;
                                             }
                                          }
                                       }
                                       §§goto(addr79);
                                    }
                                    addr363:
                                    §§goto(addr79);
                                 }
                                 §§goto(addr363);
                              }
                              break;
                              _loc10_ = §§nextvalue(_loc12_,_loc13_);
                              _loc10_.changeInteractionstate(true);
                           }
                           while(true)
                           {
                              if(§§pop())
                              {
                                 _loc11_ = §§nextvalue(_loc12_,_loc13_);
                                 _loc11_.changeInteractionstate(true);
                                 continue;
                              }
                              §§goto(addr362);
                           }
                           addr194:
                        }
                        addr260:
                        _loc6_.resetHighlightedShops();
                        if(_loc14_ || Boolean(_loc2_))
                        {
                           addr269:
                           _loc6_.resetHighlight();
                           if(_loc14_)
                           {
                              addr273:
                              facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OVER,PlayfieldInteractiveRollOverForMoveCommand);
                              if(_loc15_ && Boolean(param1))
                              {
                              }
                              §§goto(addr297);
                           }
                           §§goto(addr292);
                        }
                        facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_INTERACTIVE_ROLL_OUT,PlayfieldInteractiveRollOutForMoveCommand);
                        if(_loc14_)
                        {
                        }
                        §§goto(addr292);
                     }
                     §§push(_loc8_ is ShopFieldObject);
                     if(_loc14_)
                     {
                     }
                     addr198:
                     if(§§pop())
                     {
                        if(!_loc15_)
                        {
                           sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                           if(_loc15_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr273);
                        }
                        addr243:
                        _loc5_.itemGridVisiblity = false;
                        if(!(_loc15_ && Boolean(this)))
                        {
                           sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                           if(_loc14_)
                           {
                              §§goto(addr260);
                           }
                           §§goto(addr269);
                        }
                        §§goto(addr292);
                     }
                     §§goto(addr213);
                  }
               }
               if(§§pop())
               {
                  if(_loc14_)
                  {
                     sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                     if(!(_loc15_ && Boolean(param1)))
                     {
                        §§goto(addr194);
                     }
                  }
                  §§goto(addr260);
               }
               else
               {
                  §§goto(addr198);
                  §§push(_loc8_ is ResidentialFieldObject);
               }
               §§goto(addr213);
            }
            addr228:
            _loc3_.currentSelectedInventoryItem = null;
            if(_loc14_)
            {
               _loc5_.tileGridVisiblity = false;
               if(_loc15_ && Boolean(this))
               {
               }
               §§goto(addr260);
            }
            §§goto(addr243);
         }
         _loc2_.objectToMove = null;
         if(!_loc15_)
         {
            §§goto(addr228);
         }
         §§goto(addr260);
      }
   }
}

