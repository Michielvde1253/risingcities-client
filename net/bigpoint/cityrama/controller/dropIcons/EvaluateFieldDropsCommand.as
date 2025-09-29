package net.bigpoint.cityrama.controller.dropIcons
{
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EvaluateFieldDropsCommand extends SimpleCommand
   {
      private var _startPoint:Point;
      
      public function EvaluateFieldDropsCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:FieldInfoLayerProxy = null;
         var _loc5_:Pt = null;
         var _loc2_:IObject3D = param1.getBody().tO;
         var _loc3_:ConfigPhaseDTO = param1.getBody().cP;
         if(_loc7_)
         {
            §§push(Boolean(_loc3_));
            if(_loc7_)
            {
               if(§§pop())
               {
                  if(_loc7_)
                  {
                  }
               }
               §§goto(addr57);
            }
            §§pop();
            if(_loc7_ || Boolean(_loc2_))
            {
            }
            §§goto(addr58);
         }
         addr57:
         if(§§pop())
         {
            addr58:
            _loc4_ = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
            _loc5_ = IsoMath.isoToScreen(new Pt(_loc2_.x + _loc2_.width / 2,_loc2_.y + _loc2_.length / 2,_loc4_.isoView.currentZoom));
            if(_loc7_ || Boolean(this))
            {
               this._startPoint = new Point(_loc5_.x,_loc5_.y);
               if(_loc6_)
               {
               }
            }
            this.prepareDropIcon(_loc3_);
         }
         Boolean(_loc2_);
      }
      
      private function prepareDropIcon(param1:ConfigPhaseDTO) : void
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc4_:ConfigOutputDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:DropIconVO = null;
         var _loc7_:* = false;
         var _loc8_:* = 0;
         var _loc2_:Vector.<ConfigOutputDTO> = new Vector.<ConfigOutputDTO>();
         var _loc9_:int = 0;
         var _loc10_:* = param1.listEntryOutputs;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc10_,_loc9_));
            if(_loc13_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(!_loc12_)
                  {
                     if(!(_loc12_ && Boolean(_loc2_)))
                     {
                        if(_loc13_)
                        {
                           _loc9_ = 0;
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              _loc10_ = _loc2_;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc10_,_loc9_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr591);
                     }
                     §§goto(addr590);
                  }
                  addr590:
                  addr591:
               }
               _loc4_ = §§nextvalue(_loc9_,_loc10_);
               if(_loc4_.outputAmount > 0)
               {
                  if(_loc13_)
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               continue;
               return;
            }
            break;
         }
         loop5:
         while(true)
         {
            if(!§§pop())
            {
               §§goto(addr589);
            }
            else
            {
               _loc5_ = §§nextvalue(_loc9_,_loc10_);
               _loc6_ = null;
               if(_loc13_)
               {
                  §§push(0);
                  if(!(_loc12_ && Boolean(_loc3_)))
                  {
                     _loc3_ = §§pop();
                     if(_loc12_ && Boolean(_loc2_))
                     {
                     }
                     addr422:
                     §§push(_loc5_.goodConfig);
                     if(_loc13_ || Boolean(param1))
                     {
                        §§push(§§pop().isTaggedGoodByTagName(ServerTagConstants.GOOD_EVENT));
                        if(!(_loc12_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop());
                           if(_loc12_ && Boolean(_loc3_))
                           {
                           }
                           addr455:
                           if(§§pop())
                           {
                              if(_loc13_)
                              {
                                 §§push(_loc5_.outputAmount);
                                 if(_loc13_)
                                 {
                                    §§push(§§pop());
                                 }
                              }
                              else
                              {
                                 addr502:
                                 if(_loc5_.assistConfig.type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
                                 {
                                    addr508:
                                    _loc6_ = new DropIconVO(_loc5_.assistConfig.type,this._startPoint);
                                 }
                              }
                              addr517:
                              if(_loc6_)
                              {
                                 if(_loc13_)
                                 {
                                    addr523:
                                    if(_loc6_.type == "")
                                    {
                                       continue;
                                    }
                                    if(_loc13_ || Boolean(param1))
                                    {
                                       if(!_loc3_)
                                       {
                                          facade.sendNotification(ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP,_loc6_);
                                          continue;
                                       }
                                       if(_loc12_ && Boolean(_loc2_))
                                       {
                                          continue;
                                       }
                                       §§push(0);
                                       if(!(_loc12_ && Boolean(this)))
                                       {
                                          _loc8_ = §§pop();
                                          if(_loc13_)
                                          {
                                          }
                                          addr581:
                                          continue;
                                       }
                                       while(§§pop() < _loc3_)
                                       {
                                          facade.sendNotification(ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP,_loc6_);
                                          if(_loc12_)
                                          {
                                             continue loop5;
                                          }
                                       }
                                       addr577:
                                       if(!_loc13_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr581);
                                       addr577:
                                    }
                                    addr576:
                                    while(true)
                                    {
                                       §§goto(addr577);
                                    }
                                    addr576:
                                 }
                                 while(true)
                                 {
                                    _loc8_++;
                                    if(!(_loc13_ || Boolean(_loc2_)))
                                    {
                                       continue loop5;
                                    }
                                    §§goto(addr576);
                                 }
                              }
                              continue;
                           }
                           _loc6_ = new DropIconVO(String(_loc5_.goodConfig.gfxId),this._startPoint,_loc7_);
                           §§goto(addr517);
                        }
                        _loc7_ = §§pop();
                        if(!_loc12_)
                        {
                           §§push(_loc5_.goodConfig);
                        }
                        §§goto(addr508);
                     }
                     §§goto(addr455);
                     §§push(§§pop().isMedal);
                  }
                  _loc3_ = §§pop();
                  if(!(_loc12_ && Boolean(_loc3_)))
                  {
                     §§goto(addr455);
                  }
                  else
                  {
                     §§goto(addr508);
                  }
               }
               if(_loc5_.resourceConfig != null)
               {
                  if(!(_loc12_ && Boolean(_loc3_)))
                  {
                     _loc6_ = new DropIconVO("",this._startPoint);
                     if(!_loc12_)
                     {
                        §§push(_loc5_.resourceConfig.type);
                        if(_loc13_)
                        {
                           var _loc11_:* = §§pop();
                           if(_loc13_ || Boolean(param1))
                           {
                              §§push(ServerResConst.RESOURCE_EXPERIENCE);
                              if(_loc13_)
                              {
                                 §§push(_loc11_);
                                 if(!_loc12_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc13_)
                                       {
                                          §§push(0);
                                          if(_loc12_ && Boolean(_loc2_))
                                          {
                                             addr389:
                                          }
                                       }
                                       else
                                       {
                                          addr211:
                                          §§push(1);
                                          if(!(_loc13_ || Boolean(this)))
                                          {
                                             addr360:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                       if(_loc13_ || Boolean(param1))
                                       {
                                          §§push(_loc11_);
                                          if(!_loc12_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   §§goto(addr211);
                                                }
                                                else
                                                {
                                                   addr240:
                                                   §§push(2);
                                                   if(!_loc13_)
                                                   {
                                                      addr272:
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                if(!_loc12_)
                                                {
                                                   §§push(_loc11_);
                                                   if(_loc13_ || Boolean(this))
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc13_ || Boolean(param1))
                                                         {
                                                            §§goto(addr240);
                                                         }
                                                         else
                                                         {
                                                            addr283:
                                                            §§push(4);
                                                            if(!_loc13_)
                                                            {
                                                               §§goto(addr389);
                                                            }
                                                            else
                                                            {
                                                               addr293:
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                         if(_loc13_ || Boolean(_loc3_))
                                                         {
                                                            §§push(_loc11_);
                                                            if(_loc13_)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(_loc12_ && Boolean(this))
                                                                  {
                                                                     addr304:
                                                                     §§push(5);
                                                                     if(!_loc13_)
                                                                     {
                                                                        addr397:
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(ServerResConst.RESOURCE_REALCURRENCY);
                                                                  if(_loc13_)
                                                                  {
                                                                     §§push(_loc11_);
                                                                     if(!_loc12_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(!_loc12_)
                                                                           {
                                                                              §§goto(addr283);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr333:
                                                                              §§push(6);
                                                                              if(_loc12_)
                                                                              {
                                                                                 §§goto(addr360);
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                                                           if(!_loc12_)
                                                                           {
                                                                              §§push(_loc11_);
                                                                              if(_loc12_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  addr370:
                                                                  §§push(_loc11_);
                                                                  if(_loc13_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr393:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               addr394:
                                                               §§push(9);
                                                               if(!_loc12_)
                                                               {
                                                                  §§goto(addr397);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(10);
                                                            }
                                                         }
                                                         addr341:
                                                         §§push(_loc11_);
                                                         if(_loc13_)
                                                         {
                                                         }
                                                         §§goto(addr393);
                                                      }
                                                   }
                                                   addr378:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc12_)
                                                      {
                                                         §§push(8);
                                                         if(_loc13_ || Boolean(param1))
                                                         {
                                                            §§goto(addr389);
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerResConst.RESOURCE_POPULATION);
                                                   }
                                                   §§goto(addr394);
                                                }
                                                addr317:
                                                §§push(_loc11_);
                                                if(!(_loc12_ && Boolean(_loc2_)))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc13_ || Boolean(_loc2_))
                                                      {
                                                         §§goto(addr333);
                                                      }
                                                      else
                                                      {
                                                         addr352:
                                                         §§push(7);
                                                         if(!(_loc13_ || Boolean(_loc2_)))
                                                         {
                                                            §§goto(addr389);
                                                         }
                                                      }
                                                      §§goto(addr360);
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                                      if(!_loc12_)
                                                      {
                                                         §§goto(addr341);
                                                      }
                                                      §§goto(addr370);
                                                   }
                                                }
                                                §§goto(addr378);
                                             }
                                          }
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc13_)
                                             {
                                                §§goto(addr304);
                                             }
                                             else
                                             {
                                                §§goto(addr333);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                             if(!(_loc12_ && Boolean(param1)))
                                             {
                                                §§goto(addr317);
                                             }
                                             §§goto(addr341);
                                          }
                                       }
                                    }
                                    addr402:
                                    if(_loc13_)
                                    {
                                       switch(§§pop())
                                       {
                                          case 0:
                                          case 1:
                                          case 2:
                                          case 3:
                                          case 4:
                                             _loc6_.type = _loc5_.resourceConfig.type;
                                             if(_loc13_ || Boolean(_loc2_))
                                             {
                                             }
                                             break;
                                          case 5:
                                          case 6:
                                          case 7:
                                          case 8:
                                          case 9:
                                       }
                                    }
                                    §§goto(addr577);
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc12_ && Boolean(param1)))
                                    {
                                       §§goto(addr352);
                                    }
                                    §§goto(addr402);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                                    if(_loc13_ || Boolean(param1))
                                    {
                                       §§goto(addr370);
                                    }
                                 }
                                 §§goto(addr394);
                              }
                              §§goto(addr393);
                              §§push(_loc11_);
                           }
                           §§push(3);
                           if(_loc13_ || Boolean(this))
                           {
                              §§goto(addr272);
                           }
                           else
                           {
                              §§goto(addr293);
                           }
                        }
                        §§goto(addr523);
                     }
                     §§goto(addr576);
                  }
                  §§goto(addr517);
               }
               else
               {
                  §§push(_loc5_.goodConfig);
                  if(!_loc12_)
                  {
                     if(§§pop() != null)
                     {
                        if(!_loc12_)
                        {
                           §§goto(addr422);
                        }
                        §§goto(addr502);
                     }
                     else
                     {
                        §§push(_loc5_.assistConfig);
                        if(_loc13_ || Boolean(_loc3_))
                        {
                           if(§§pop() != null)
                           {
                              if(_loc13_ || Boolean(_loc3_))
                              {
                                 §§goto(addr502);
                              }
                              §§goto(addr508);
                           }
                           §§goto(addr517);
                        }
                     }
                     §§goto(addr502);
                  }
                  §§goto(addr422);
               }
            }
         }
      }
   }
}

