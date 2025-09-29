package net.bigpoint.cityrama.controller.urbies
{
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.SimpleWalker;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.UrbieObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HandleEnterFrameCommand extends SimpleCommand
   {
      public function HandleEnterFrameCommand()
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
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc6_:SimpleWalker = null;
         var _loc7_:UrbieObject = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc2_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc3_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(_loc12_)
         {
            if(!_loc3_)
            {
            }
            §§goto(addr481);
         }
         for each(_loc6_ in _loc3_.pathwalkManager.walkerContainer.walkers)
         {
            §§push(_loc6_.paused);
            if(!_loc13_)
            {
               if(!§§pop())
               {
                  addr86:
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     §§push(_loc3_.allPaused);
                  }
                  _loc6_.pausePath();
               }
               continue;
            }
            if(§§pop())
            {
               if(_loc12_ || Boolean(param1))
               {
               }
               §§goto(addr86);
            }
            else
            {
               _loc7_ = _loc2_.urbieObjectDictionary[_loc6_.id];
               if(!_loc7_)
               {
                  continue;
               }
               if(!(_loc13_ && Boolean(param1)))
               {
                  §§push(_loc7_.width / 2);
                  if(!(_loc13_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc12_)
                     {
                        _loc8_ = §§pop();
                        if(!_loc13_)
                        {
                           §§push(_loc7_.length / 2);
                           if(_loc12_ || Boolean(this))
                           {
                              §§push(§§pop());
                              if(_loc12_ || Boolean(_loc2_))
                              {
                                 _loc9_ = §§pop();
                                 if(!(_loc12_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                                 §§push(_loc7_.urbieLifeVo);
                                 if(!_loc13_)
                                 {
                                    addr297:
                                    §§push(§§pop().config);
                                    if(!(_loc13_ && Boolean(param1)))
                                    {
                                       §§push(§§pop().id);
                                       if(_loc12_ || Boolean(this))
                                       {
                                          §§push("_bottom");
                                          if(!_loc13_)
                                          {
                                             if(§§pop().split(§§pop()).length >= 2)
                                             {
                                                if(!_loc12_)
                                                {
                                                   continue;
                                                }
                                                addr313:
                                                §§push(-2);
                                                if(!_loc13_)
                                                {
                                                   addr257:
                                                   §§push(_loc3_.pathwalkManager);
                                                   if(!(_loc13_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(§§pop().terrain);
                                                      if(_loc12_ || Boolean(this))
                                                      {
                                                         §§push(§§pop().tileSize);
                                                         if(!_loc13_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc12_ || Boolean(this))
                                                            {
                                                            }
                                                            addr348:
                                                            §§push(§§pop());
                                                            if(_loc12_ || Boolean(_loc3_))
                                                            {
                                                               _loc5_ = §§pop();
                                                               if(_loc12_)
                                                               {
                                                                  addr359:
                                                               }
                                                               addr475:
                                                               _loc7_.invalidatePosition();
                                                               continue;
                                                            }
                                                            addr429:
                                                            §§push(_loc7_);
                                                            §§push(_loc6_.x);
                                                            if(_loc12_ || Boolean(param1))
                                                            {
                                                               addr464:
                                                               §§push(_loc4_);
                                                               if(_loc12_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                               }
                                                               §§pop().moveTo(§§pop(),§§pop() + _loc5_,0);
                                                               if(!(_loc12_ || Boolean(this)))
                                                               {
                                                                  continue;
                                                               }
                                                               §§goto(addr475);
                                                            }
                                                            §§push(_loc6_.y);
                                                            if(_loc13_ && Boolean(this))
                                                            {
                                                            }
                                                            §§goto(addr464);
                                                         }
                                                         addr259:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc12_)
                                                         {
                                                            addr262:
                                                            §§push(_loc7_.isoBounds.length / 2);
                                                            if(!_loc13_)
                                                            {
                                                               addr269:
                                                               §§push(§§pop() - §§pop());
                                                               if(_loc12_ || Boolean(param1))
                                                               {
                                                                  addr418:
                                                                  §§push(§§pop());
                                                                  if(!(_loc12_ || Boolean(_loc3_)))
                                                                  {
                                                                     addr363:
                                                                     §§push(_loc3_.pathwalkManager);
                                                                     if(!(_loc13_ && Boolean(this)))
                                                                     {
                                                                        addr419:
                                                                        §§push(§§pop().terrain);
                                                                        if(_loc12_ || Boolean(param1))
                                                                        {
                                                                           addr420:
                                                                           §§push(§§pop().tileSize);
                                                                           if(_loc12_ || Boolean(_loc2_))
                                                                           {
                                                                              addr421:
                                                                              §§push(2);
                                                                              if(!(_loc13_ && Boolean(this)))
                                                                              {
                                                                                 §§push(§§pop() / §§pop());
                                                                                 if(_loc12_ || Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                                 addr422:
                                                                                 §§push(§§pop() - §§pop());
                                                                                 if(_loc12_)
                                                                                 {
                                                                                    addr425:
                                                                                    §§push(§§pop());
                                                                                 }
                                                                              }
                                                                              §§goto(addr422);
                                                                              §§push(§§pop() / §§pop());
                                                                           }
                                                                           §§goto(addr421);
                                                                           §§push(2);
                                                                        }
                                                                        §§goto(addr420);
                                                                        §§push(§§pop().tileSize);
                                                                     }
                                                                  }
                                                                  §§goto(addr419);
                                                                  §§push(§§pop().terrain);
                                                               }
                                                               _loc5_ = §§pop();
                                                               if(!(_loc13_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr429);
                                                               }
                                                               else
                                                               {
                                                                  addr345:
                                                                  §§push(2 - _loc7_.isoBounds.length / 2);
                                                                  if(!_loc13_)
                                                                  {
                                                                     §§goto(addr348);
                                                                  }
                                                               }
                                                               §§goto(addr475);
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                            if(_loc12_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc12_)
                                                               {
                                                               }
                                                            }
                                                            addr416:
                                                            §§goto(addr418);
                                                            §§push(_loc3_.pathwalkManager);
                                                         }
                                                         else
                                                         {
                                                            addr328:
                                                            §§push(§§pop());
                                                            if(_loc13_ && Boolean(_loc3_))
                                                            {
                                                            }
                                                         }
                                                         _loc5_ = §§pop();
                                                         if(!_loc13_)
                                                         {
                                                            §§goto(addr348);
                                                         }
                                                         §§goto(addr475);
                                                      }
                                                      addr258:
                                                      §§goto(addr259);
                                                      §§push(§§pop().tileSize);
                                                   }
                                                   §§goto(addr258);
                                                   §§push(§§pop().terrain);
                                                }
                                                §§push(_loc7_.isoBounds.width / 2);
                                                if(_loc12_)
                                                {
                                                   §§push(§§pop() - §§pop());
                                                   if(!(_loc13_ && Boolean(_loc2_)))
                                                   {
                                                      §§goto(addr328);
                                                   }
                                                   §§goto(addr259);
                                                }
                                                §§goto(addr345);
                                             }
                                             else
                                             {
                                                §§push(_loc7_.urbieLifeVo);
                                             }
                                          }
                                          addr299:
                                          if(§§pop().split(§§pop()).length >= 2)
                                          {
                                             if(!(_loc13_ && Boolean(_loc3_)))
                                             {
                                                §§push(2);
                                                if(!_loc13_)
                                                {
                                                   §§goto(addr313);
                                                }
                                                §§goto(addr345);
                                             }
                                             addr413:
                                             §§push(_loc9_);
                                             if(!_loc13_)
                                             {
                                                §§goto(addr416);
                                             }
                                             §§goto(addr425);
                                          }
                                          else
                                          {
                                             §§push(_loc8_);
                                             if(_loc12_)
                                             {
                                                §§goto(addr363);
                                             }
                                          }
                                       }
                                       addr298:
                                       §§goto(addr299);
                                       §§push("_top");
                                    }
                                    §§goto(addr298);
                                    §§push(§§pop().id);
                                 }
                                 §§goto(addr297);
                                 §§push(§§pop().config);
                              }
                              _loc4_ = §§pop();
                              if(_loc12_)
                              {
                                 §§goto(addr413);
                              }
                              §§goto(addr348);
                           }
                           _loc4_ = §§pop();
                           if(!_loc13_)
                           {
                              §§goto(addr345);
                           }
                           §§goto(addr475);
                        }
                     }
                     addr239:
                     _loc4_ = §§pop();
                     if(_loc12_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr359);
                  }
                  §§push(_loc7_.isoBounds.width / 2);
                  if(!_loc13_)
                  {
                     §§push(§§pop() - §§pop());
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(!(_loc13_ && Boolean(this)))
                        {
                           §§goto(addr239);
                        }
                        §§goto(addr262);
                     }
                     §§goto(addr363);
                  }
                  §§goto(addr269);
               }
               §§push(-2);
               if(!(_loc13_ && Boolean(_loc3_)))
               {
                  §§goto(addr257);
                  §§push(_loc3_.pathwalkManager);
               }
               else
               {
                  §§goto(addr313);
               }
               §§goto(addr345);
            }
         }
         addr481:
      }
   }
}

