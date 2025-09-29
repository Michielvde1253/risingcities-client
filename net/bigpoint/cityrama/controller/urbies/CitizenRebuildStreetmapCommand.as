package net.bigpoint.cityrama.controller.urbies
{
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.SquareObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CitizenRebuildStreetmapCommand extends SimpleCommand implements ICommand
   {
      public function CitizenRebuildStreetmapCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc3_:StreetObject = null;
         var _loc4_:SquareObject = null;
         var _loc5_:PierObject = null;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(_loc9_)
         {
            §§push(PathWalkManager.instance);
            if(_loc9_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc9_)
               {
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     if(§§pop())
                     {
                        if(_loc9_ || Boolean(this))
                        {
                           §§pop();
                           if(_loc8_ && Boolean(_loc3_))
                           {
                           }
                           addr122:
                           var _loc6_:* = 0;
                           var _loc7_:* = _loc2_.streetObjectList;
                           loop0:
                           while(true)
                           {
                              §§push(§§hasnext(_loc7_,_loc6_));
                              if(_loc9_ || Boolean(_loc2_))
                              {
                                 if(!§§pop())
                                 {
                                    if(!_loc8_)
                                    {
                                       if(_loc9_)
                                       {
                                          if(!(_loc8_ && Boolean(_loc2_)))
                                          {
                                             §§push(0);
                                             if(_loc9_)
                                             {
                                                _loc6_ = §§pop();
                                                if(_loc9_ || Boolean(_loc2_))
                                                {
                                                }
                                                addr379:
                                                _loc7_ = _loc2_.pierObjectList;
                                                loop1:
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc7_,_loc6_));
                                                   addr454:
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         break loop1;
                                                      }
                                                      _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                                      if(!(_loc9_ || Boolean(this)))
                                                      {
                                                         continue;
                                                      }
                                                      §§push(PathWalkManager.instance);
                                                      if(!_loc8_)
                                                      {
                                                         addr441:
                                                         §§push(§§pop().terrain);
                                                         if(_loc9_)
                                                         {
                                                            §§push(§§pop().map);
                                                            if(_loc9_ || Boolean(_loc3_))
                                                            {
                                                               §§push(_loc5_.pierObjectVo);
                                                               if(!_loc8_)
                                                               {
                                                                  §§pop().setUseable(§§pop().matrixCoordinates.x,_loc5_.pierObjectVo.matrixCoordinates.y,"walkable");
                                                                  if(!(_loc9_ || Boolean(this)))
                                                                  {
                                                                     continue;
                                                                  }
                                                                  §§push(PathWalkManager.instance);
                                                               }
                                                               addr444:
                                                               §§pop().setUseable(§§pop().matrixCoordinates.x,_loc5_.pierObjectVo.matrixCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                                                               continue;
                                                            }
                                                            addr442:
                                                            §§goto(addr444);
                                                            §§push(_loc5_.pierObjectVo);
                                                         }
                                                         §§goto(addr442);
                                                         §§push(§§pop().map);
                                                      }
                                                      §§goto(addr441);
                                                      §§push(§§pop().terrain);
                                                      continue loop1;
                                                   }
                                                }
                                                addr455:
                                             }
                                             addr371:
                                             _loc6_ = §§pop();
                                             if(_loc8_ && Boolean(param1))
                                             {
                                             }
                                             §§goto(addr379);
                                          }
                                          §§goto(addr457);
                                       }
                                       _loc7_ = _loc2_.squareObjectList;
                                       addr353:
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc7_,_loc6_));
                                          if(!_loc8_)
                                          {
                                             break loop0;
                                          }
                                          break;
                                       }
                                       §§goto(addr454);
                                       addr353:
                                    }
                                    addr359:
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       if(!_loc8_)
                                       {
                                          §§goto(addr371);
                                          §§push(0);
                                       }
                                       §§goto(addr457);
                                    }
                                    §§goto(addr379);
                                 }
                                 else
                                 {
                                    _loc3_ = §§nextvalue(_loc6_,_loc7_);
                                    if(!(_loc8_ && Boolean(_loc3_)))
                                    {
                                       addr192:
                                       §§push(_loc3_.streetObjectVo);
                                       if(!_loc8_)
                                       {
                                          if(§§pop().configPlayfieldItemVo.driveable)
                                          {
                                             addr238:
                                             if(_loc9_ || Boolean(_loc3_))
                                             {
                                                addr240:
                                                §§push(PathWalkManager.instance);
                                                if(!_loc8_)
                                                {
                                                   §§push(§§pop().terrain);
                                                   if(_loc9_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop().map);
                                                      if(!(_loc8_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(_loc3_.streetObjectVo);
                                                         if(!_loc8_)
                                                         {
                                                            §§pop().setUseable(§§pop().matrixCoordinates.x,_loc3_.streetObjectVo.matrixCoordinates.y,"driveable");
                                                            if(!_loc9_)
                                                            {
                                                               continue;
                                                            }
                                                         }
                                                         §§pop().setUseable(§§pop().matrixCoordinates.x,_loc3_.streetObjectVo.matrixCoordinates.y,"walkable");
                                                         addr216:
                                                         if(_loc8_ && Boolean(_loc3_))
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      addr212:
                                                      §§push(_loc3_.streetObjectVo);
                                                      if(_loc9_)
                                                      {
                                                         §§goto(addr216);
                                                      }
                                                      addr244:
                                                      §§pop().setUseable(§§pop().matrixCoordinates.x,_loc3_.streetObjectVo.matrixCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                                                      continue;
                                                   }
                                                   addr241:
                                                   §§goto(addr244);
                                                   §§push(§§pop().map);
                                                   §§push(_loc3_.streetObjectVo);
                                                }
                                                §§goto(addr241);
                                                §§push(§§pop().terrain);
                                             }
                                             §§goto(addr240);
                                             §§push(PathWalkManager.instance);
                                          }
                                       }
                                       if(§§pop().configPlayfieldItemVo.walkable)
                                       {
                                          if(!_loc9_)
                                          {
                                             continue;
                                          }
                                          §§push(PathWalkManager.instance);
                                          if(!_loc8_)
                                          {
                                             §§push(§§pop().terrain);
                                             if(!_loc8_)
                                             {
                                                §§push(§§pop().map);
                                                if(!(_loc8_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr212);
                                                }
                                             }
                                             §§goto(addr241);
                                          }
                                          §§goto(addr240);
                                       }
                                       §§goto(addr238);
                                    }
                                    §§goto(addr192);
                                    §§push(_loc3_.streetObjectVo);
                                 }
                              }
                              break;
                           }
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 if(_loc9_)
                                 {
                                    §§goto(addr359);
                                 }
                                 §§goto(addr455);
                              }
                              else
                              {
                                 _loc4_ = §§nextvalue(_loc6_,_loc7_);
                                 if(_loc9_)
                                 {
                                    addr340:
                                    §§push(PathWalkManager.instance);
                                    if(_loc9_)
                                    {
                                       addr341:
                                       §§push(§§pop().terrain);
                                       if(_loc9_)
                                       {
                                          §§push(§§pop().map);
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc4_.squareObjectVo);
                                             if(!(_loc8_ && Boolean(_loc2_)))
                                             {
                                                §§pop().setUseable(§§pop().matrixCoordinates.x,_loc4_.squareObjectVo.matrixCoordinates.y,"walkable");
                                                if(_loc9_ || Boolean(_loc3_))
                                                {
                                                }
                                                §§goto(addr353);
                                             }
                                             addr344:
                                             §§pop().setUseable(§§pop().matrixCoordinates.x,_loc4_.squareObjectVo.matrixCoordinates.y,Terrain.TYPE_ALL_TERRAINS);
                                             §§goto(addr353);
                                          }
                                          addr342:
                                          §§goto(addr344);
                                          §§push(_loc4_.squareObjectVo);
                                       }
                                       §§goto(addr342);
                                       §§push(§§pop().map);
                                    }
                                    §§goto(addr341);
                                    §§push(§§pop().terrain);
                                 }
                                 §§goto(addr340);
                                 §§push(PathWalkManager.instance);
                              }
                              §§goto(addr454);
                           }
                        }
                     }
                     addr81:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr114);
               }
               addr90:
               §§pop();
               if(!_loc8_)
               {
                  §§push(PathWalkManager.instance);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     §§push(§§pop().terrain);
                     if(!_loc8_)
                     {
                        addr121:
                        §§push(§§pop().map);
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           addr114:
                           if(§§pop())
                           {
                              if(_loc9_)
                              {
                                 §§push(PathWalkManager.instance);
                              }
                              §§goto(addr122);
                           }
                           addr457:
                           return;
                           §§push(§§pop());
                        }
                        §§pop().setAllTilesUnusable();
                     }
                     addr120:
                     §§goto(addr121);
                     §§push(§§pop().map);
                  }
               }
               §§goto(addr122);
            }
            addr119:
            §§goto(addr120);
            §§push(§§pop().terrain);
         }
         §§push(PathWalkManager.instance);
         if(!_loc8_)
         {
            §§push(§§pop().terrain);
            if(_loc9_ || Boolean(param1))
            {
               §§push(§§pop());
               if(_loc9_)
               {
                  §§goto(addr81);
               }
               §§goto(addr90);
            }
            §§goto(addr120);
         }
         §§goto(addr119);
      }
   }
}

