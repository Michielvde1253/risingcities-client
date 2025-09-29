package net.bigpoint.cityrama.controller.applicationModes.destroy
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFloaterObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class InteractiveClickForDestroyCommand extends SimpleCommand
   {
      public function InteractiveClickForDestroyCommand()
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
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc5_:BillboardObject = null;
         var _loc6_:IPlaneObject = null;
         var _loc7_:* = 0;
         var _loc8_:* = 0;
         var _loc9_:Array = null;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc12_:IGameObjectVo = null;
         var _loc2_:PlayfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
         var _loc3_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         var _loc4_:PlayfieldObjectsProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
         if(_loc13_ || Boolean(param1))
         {
            §§push(_loc3_.clickObject);
            if(_loc13_ || Boolean(_loc2_))
            {
               if(§§pop() != null)
               {
                  if(_loc14_ && Boolean(param1))
                  {
                  }
                  addr418:
                  §§push(Boolean(_loc5_));
                  if(_loc13_)
                  {
                     §§push(§§pop());
                     if(_loc13_)
                     {
                        if(§§pop())
                        {
                           if(_loc13_)
                           {
                              §§pop();
                              if(!_loc14_)
                              {
                                 §§push(_loc5_.billboardObjectVo);
                                 if(_loc13_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop().interactionBlockedByEmergency());
                                    if(_loc13_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc14_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    addr531:
                                    if(§§pop())
                                    {
                                       if(!_loc14_)
                                       {
                                          addr534:
                                          sendNotification(MiniLayerConstants.OPEN_MINI_MOVE_BLOCKED);
                                          if(!_loc14_)
                                          {
                                             addr542:
                                             _loc5_.billboardObjectVo.userInteractionLocked = false;
                                             if(_loc14_)
                                             {
                                             }
                                             addr591:
                                             (_loc6_.objectVo as IFloaterObjectVo).informationFloaterPhase = (_loc6_.objectVo as PlaneObjectVo).getDestructionPhase();
                                             §§goto(addr589);
                                          }
                                          addr562:
                                          §§push(_loc6_.objectVo);
                                          if(!(_loc14_ && Boolean(_loc2_)))
                                          {
                                             §§goto(addr574);
                                          }
                                          §§goto(addr591);
                                       }
                                       sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_DESTROY_GROUND,_loc6_);
                                       if(_loc13_)
                                       {
                                       }
                                       §§goto(addr591);
                                    }
                                    addr546:
                                    §§push(Boolean(_loc6_));
                                    if(!(_loc14_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr555);
                                    }
                                    §§pop();
                                    if(_loc13_)
                                    {
                                       §§goto(addr562);
                                    }
                                    §§goto(addr591);
                                 }
                                 addr525:
                                 §§push(§§pop().interactionBlockedByEmergency());
                                 if(_loc13_)
                                 {
                                 }
                                 §§goto(addr555);
                              }
                              addr492:
                              §§goto(addr546);
                              addr479:
                           }
                           §§goto(addr528);
                        }
                        if(§§pop())
                        {
                           if(_loc13_)
                           {
                              §§push(_loc5_ is BoulderFieldObject);
                              if(!(_loc14_ && Boolean(_loc2_)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc13_)
                                    {
                                    }
                                    §§goto(addr562);
                                 }
                                 else
                                 {
                                    sendNotification(MiniLayerConstants.OPEN_MINI_DEMOLITION,_loc5_);
                                    if(!(_loc13_ || Boolean(_loc2_)))
                                    {
                                       addr516:
                                       §§push(_loc5_.billboardObjectVo);
                                       if(!(_loc14_ && Boolean(param1)))
                                       {
                                          §§goto(addr525);
                                       }
                                    }
                                    §§goto(addr542);
                                 }
                              }
                              else
                              {
                                 addr508:
                                 §§pop();
                                 if(_loc13_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr516);
                                 }
                              }
                              §§goto(addr534);
                           }
                           sendNotification(ApplicationNotificationConstants.BOULDER_CLICKED,_loc5_);
                           if(!(_loc14_ && Boolean(_loc2_)))
                           {
                              §§goto(addr479);
                           }
                           §§goto(addr542);
                        }
                        else
                        {
                           §§push(Boolean(_loc5_));
                           if(_loc13_)
                           {
                           }
                        }
                        addr528:
                        §§push(§§pop());
                        if(_loc13_)
                        {
                           §§goto(addr531);
                        }
                        addr555:
                        if(§§pop())
                        {
                           if(_loc14_)
                           {
                           }
                        }
                        §§goto(addr574);
                     }
                     addr505:
                     if(§§pop())
                     {
                        if(_loc13_)
                        {
                           §§goto(addr508);
                        }
                        addr574:
                        if(Boolean(§§pop().configPlayfieldItemVo.destroyable))
                        {
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              addr589:
                              if(_loc14_)
                              {
                              }
                              §§goto(addr608);
                           }
                        }
                        addr608:
                        _loc3_.reset();
                        return;
                     }
                     §§goto(addr531);
                  }
                  §§push(§§pop());
                  if(_loc13_ || Boolean(_loc3_))
                  {
                     §§goto(addr505);
                  }
                  §§goto(addr555);
                  addr195:
               }
               else
               {
                  §§push(int(Math.floor(_loc2_.mouse2dPoint.x / _loc2_.tileSize)));
                  if(_loc13_ || Boolean(this))
                  {
                     _loc7_ = §§pop();
                     addr230:
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        addr220:
                        §§push(int(Math.floor(_loc2_.mouse2dPoint.y / _loc2_.tileSize)));
                     }
                     if(_loc9_ = _loc4_.getColBy2DCoordinates(_loc7_,_loc8_))
                     {
                        if(!_loc14_)
                        {
                           §§push(int(_loc9_.length - 1));
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              _loc10_ = §§pop();
                              §§push(_loc10_);
                              if(!(_loc14_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop());
                              }
                           }
                           _loc11_ = §§pop();
                        }
                        loop0:
                        while(true)
                        {
                           §§push(_loc11_);
                           while(§§pop() >= 0)
                           {
                              §§push(_loc9_[_loc11_] == null);
                              if(!(_loc14_ && Boolean(this)))
                              {
                                 §§push(!§§pop());
                                 if(_loc13_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc13_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    addr303:
                                    if(§§pop())
                                    {
                                       if(!(_loc14_ && Boolean(_loc2_)))
                                       {
                                          addr311:
                                          _loc12_ = _loc9_[_loc11_] as IGameObjectVo;
                                          §§push(_loc12_.configPlayfieldItemVo.destroyable);
                                          if(!(_loc14_ && Boolean(param1)))
                                          {
                                             §§push(§§pop());
                                             if(_loc13_ || Boolean(this))
                                             {
                                             }
                                             addr374:
                                             if(§§pop())
                                             {
                                                if(_loc13_)
                                                {
                                                   _loc5_ = _loc4_.getObjectByVo(_loc12_) as BillboardObject;
                                                }
                                                else
                                                {
                                                   addr389:
                                                   _loc6_ = _loc4_.getPlaneObjectByVo(_loc12_) as IPlaneObject;
                                                }
                                             }
                                             else
                                             {
                                                addr388:
                                                if(_loc12_ is PlaneObjectVo)
                                                {
                                                   §§goto(addr389);
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc13_)
                                             {
                                                §§pop();
                                                if(_loc13_ || Boolean(_loc3_))
                                                {
                                                   §§push(!_loc12_);
                                                   if(!(_loc14_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(§§pop() is IInteraction);
                                                      if(_loc13_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr389);
                                             }
                                             §§goto(addr374);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc13_)
                                             {
                                                §§push(_loc12_ is BillboardObjectVo);
                                                if(_loc13_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr374);
                                                }
                                                §§goto(addr388);
                                             }
                                             §§goto(addr389);
                                          }
                                       }
                                       break;
                                    }
                                    §§push(_loc11_);
                                    if(!_loc14_)
                                    {
                                       §§push(§§pop() - 1);
                                       if(!(_loc13_ || Boolean(_loc3_)))
                                       {
                                          continue;
                                       }
                                    }
                                    _loc11_ = §§pop();
                                    if(!(_loc13_ || Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    continue loop0;
                                 }
                              }
                              §§pop();
                              if(_loc13_)
                              {
                                 §§goto(addr303);
                                 §§push(_loc9_[_loc11_] is IGameObjectVo);
                              }
                              §§goto(addr311);
                           }
                        }
                     }
                     §§goto(addr418);
                  }
               }
               _loc8_ = §§pop();
               §§goto(addr230);
            }
            addr130:
            §§push(§§pop() is ExpansionFieldObject);
            if(!_loc14_)
            {
               addr134:
               if(!§§pop())
               {
                  if(!(_loc14_ && Boolean(_loc3_)))
                  {
                     §§push(_loc3_.clickObject);
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        _loc5_ = §§pop() as BillboardObject;
                        _loc5_.billboardObjectVo.userInteractionLocked = true;
                     }
                     else
                     {
                        addr169:
                        §§push(§§pop() is IPlaneObject);
                     }
                     addr185:
                     _loc3_.clickObject = null;
                     if(_loc14_ && Boolean(this))
                     {
                        §§goto(addr230);
                     }
                     §§goto(addr418);
                  }
                  §§goto(addr195);
               }
               §§goto(addr185);
            }
            if(§§pop())
            {
               if(_loc13_ || Boolean(_loc3_))
               {
                  addr181:
                  _loc6_ = _loc3_.clickObject as IPlaneObject;
               }
               else
               {
                  §§goto(addr220);
               }
               §§goto(addr230);
            }
            §§goto(addr185);
         }
         §§push(_loc3_.clickObject);
         if(_loc13_ || Boolean(this))
         {
            §§push(§§pop() is BillboardObject);
            if(_loc13_)
            {
               if(§§pop())
               {
                  if(!(_loc14_ && Boolean(param1)))
                  {
                     §§push(_loc3_.clickObject);
                     if(!_loc14_)
                     {
                        §§push((§§pop() as BillboardObject).billboardObjectVo.isExpansionObject);
                        if(_loc14_ && Boolean(param1))
                        {
                        }
                        §§goto(addr134);
                     }
                     §§goto(addr169);
                  }
                  §§goto(addr220);
               }
               else
               {
                  §§push(_loc3_.clickObject);
                  if(!(_loc14_ && Boolean(param1)))
                  {
                     §§goto(addr169);
                  }
               }
               §§goto(addr181);
            }
            if(!§§pop())
            {
               if(_loc13_ || Boolean(this))
               {
                  §§push(_loc3_.clickObject);
                  if(_loc14_)
                  {
                  }
                  §§goto(addr169);
               }
               §§goto(addr220);
            }
            §§goto(addr134);
         }
         §§goto(addr130);
      }
   }
}

