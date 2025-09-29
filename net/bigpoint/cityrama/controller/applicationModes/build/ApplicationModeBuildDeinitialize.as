package net.bigpoint.cityrama.controller.applicationModes.build
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.streetBuilding.StreetBuildProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.miniLayer.NoPermissionsLeftMiniLayerMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ApplicationModeBuildDeinitialize extends SimpleCommand
   {
      public function ApplicationModeBuildDeinitialize()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:FieldBuildProxy = FieldBuildProxy(facade.retrieveProxy(FieldBuildProxy.NAME));
         var _loc3_:RestrictionProxy = RestrictionProxy(facade.retrieveProxy(RestrictionProxy.NAME));
         var _loc4_:GridProxy = GridProxy(facade.retrieveProxy(GridProxy.NAME));
         var _loc5_:StreetBuildProxy = facade.retrieveProxy(StreetBuildProxy.NAME) as StreetBuildProxy;
         if(_loc5_ != null)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               _loc5_.endBuildMode();
               if(_loc6_ && Boolean(this))
               {
               }
               addr173:
               sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
               if(!_loc6_)
               {
                  addr207:
                  §§push(Boolean(_loc2_));
                  if(_loc7_)
                  {
                     addr211:
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           §§pop();
                           if(_loc7_ || Boolean(this))
                           {
                              §§push(_loc2_.planeObjectToAdd == null);
                              if(_loc7_ || Boolean(param1))
                              {
                              }
                           }
                        }
                        addr234:
                        §§push(!§§pop());
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                     }
                     addr347:
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,NoPermissionsLeftMiniLayerMediator.NAME);
                     §§goto(addr353);
                  }
                  addr256:
                  facade.removeCommand(ApplicationNotificationConstants.FIELD_CLICK);
                  if(!_loc6_)
                  {
                     addr262:
                     facade.removeCommand(ApplicationNotificationConstants.FIELD_MOUSE_MOVE);
                     if(!_loc6_)
                     {
                        facade.removeCommand(ApplicationNotificationConstants.FIELD_DRAG_STOP);
                        if(!_loc6_)
                        {
                           addr274:
                           facade.removeCommand(ApplicationNotificationConstants.FIELD_DRAG_START);
                           if(_loc7_)
                           {
                              facade.removeProxy(FieldBuildProxy.NAME);
                              if(_loc7_)
                              {
                                 facade.sendNotification(ApplicationNotificationConstants.SHOW_ALL_ICONS);
                                 if(!_loc6_)
                                 {
                                    facade.sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                    if(_loc6_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              facade.sendNotification(ApplicationNotificationConstants.HIDE_HEATMAP);
                              addr322:
                              if(_loc7_ || Boolean(_loc3_))
                              {
                              }
                           }
                        }
                        addr353:
                        return;
                     }
                  }
                  if(facade.hasMediator(NoPermissionsLeftMiniLayerMediator.NAME))
                  {
                     if(!_loc6_)
                     {
                        §§goto(addr347);
                     }
                  }
                  §§goto(addr347);
                  addr180:
               }
               facade.sendNotification(VirtualTaskNotificationInterest.APPMODE_BUILD_DEINITIALZE,false);
               if(!_loc6_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE_PLAYFIELD_RESOURCES);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     §§goto(addr322);
                  }
               }
               §§goto(addr347);
            }
            sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,_loc2_.planeObjectToAdd);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§goto(addr256);
            }
            §§goto(addr262);
         }
         _loc3_.restrictionGridVisibility = false;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            _loc4_.overrideStreets = false;
            if(!_loc6_)
            {
               §§push(Boolean(_loc2_));
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(_loc7_)
                  {
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(_loc2_.billboardObjectToAdd);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 §§push(§§pop() == null);
                                 if(_loc7_ || Boolean(this))
                                 {
                                    §§push(!§§pop());
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr158:
                                    if(§§pop())
                                    {
                                       if(_loc7_ || Boolean(param1))
                                       {
                                          §§goto(addr173);
                                       }
                                       §§goto(addr274);
                                    }
                                    else
                                    {
                                       addr183:
                                       §§push(_loc2_.billboardObjectToAdd is ResidentialFieldObject);
                                       if(_loc7_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc7_ || Boolean(_loc2_))
                                             {
                                                sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                                                if(_loc6_ && Boolean(_loc2_))
                                                {
                                                }
                                                §§goto(addr256);
                                             }
                                             §§goto(addr262);
                                          }
                                          §§goto(addr207);
                                       }
                                    }
                                 }
                                 §§goto(addr211);
                              }
                              addr154:
                              §§push(§§pop() is ShopFieldObject);
                              if(_loc7_)
                              {
                                 §§goto(addr158);
                              }
                           }
                           §§goto(addr173);
                        }
                        §§goto(addr234);
                     }
                  }
                  §§goto(addr211);
               }
               if(§§pop())
               {
                  if(!_loc6_)
                  {
                     sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,_loc2_.billboardObjectToAdd);
                     if(_loc7_ || Boolean(this))
                     {
                        §§push(_loc2_.billboardObjectToAdd);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§goto(addr154);
                        }
                        §§goto(addr183);
                     }
                  }
                  §§goto(addr180);
               }
            }
            §§goto(addr207);
         }
         §§goto(addr322);
      }
   }
}

