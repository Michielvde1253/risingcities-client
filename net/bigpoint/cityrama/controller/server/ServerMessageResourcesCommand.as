package net.bigpoint.cityrama.controller.server
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ResourceDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageResourcesCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessageResourcesCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc6_:Object = null;
         var _loc7_:ResourceDTO = null;
         var _loc2_:Object = param1.getBody();
         var _loc3_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         var _loc4_:PlayfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         var _loc5_:PlayerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         for each(_loc6_ in _loc2_.json.res)
         {
            _loc7_ = ConfigFactory.buildResourceDTO(_loc6_);
            if(_loc12_)
            {
               _loc5_.player.resources[_loc7_.config.id] = _loc7_;
               if(!_loc11_)
               {
                  var _loc10_:* = _loc7_.config.type;
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                     if(_loc12_)
                     {
                        §§push(_loc10_);
                        if(_loc12_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc11_ && Boolean(param1))
                              {
                                 addr463:
                                 §§push(10);
                                 if(_loc12_)
                                 {
                                    addr466:
                                 }
                                 else
                                 {
                                    addr474:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_EXPERIENCE);
                              if(!_loc11_)
                              {
                                 §§push(_loc10_);
                                 if(_loc12_)
                                 {
                                 }
                                 addr319:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§push(4);
                                       if(_loc12_)
                                       {
                                          addr330:
                                       }
                                       else
                                       {
                                          addr411:
                                       }
                                    }
                                    else
                                    {
                                       addr346:
                                       §§push(5);
                                       if(!_loc11_)
                                       {
                                          addr349:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                    if(_loc12_)
                                    {
                                    }
                                    addr378:
                                    §§push(_loc10_);
                                    if(_loc12_ || Boolean(_loc2_))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc11_ && Boolean(this)))
                                          {
                                             §§push(7);
                                             if(_loc11_)
                                             {
                                                addr430:
                                             }
                                          }
                                          else
                                          {
                                             addr408:
                                             §§push(8);
                                             if(_loc12_)
                                             {
                                                §§goto(addr411);
                                             }
                                             else
                                             {
                                                §§goto(addr466);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                          if(_loc12_)
                                          {
                                             addr402:
                                             §§push(_loc10_);
                                             if(!_loc11_)
                                             {
                                                addr405:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc12_)
                                                   {
                                                      §§goto(addr408);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr463);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ServerResConst.RESOURCE_WORKERS);
                                                   if(!_loc11_)
                                                   {
                                                      §§push(_loc10_);
                                                      if(!_loc11_)
                                                      {
                                                         addr419:
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!_loc11_)
                                                            {
                                                               §§push(9);
                                                               if(!(_loc11_ && Boolean(_loc3_)))
                                                               {
                                                                  §§goto(addr430);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr463);
                                                            }
                                                            §§goto(addr474);
                                                         }
                                                         else
                                                         {
                                                            §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                            if(_loc12_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                         }
                                                      }
                                                   }
                                                   §§push(_loc10_);
                                                   if(_loc12_ || Boolean(this))
                                                   {
                                                   }
                                                }
                                             }
                                             addr448:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc12_ || Boolean(this))
                                                {
                                                   §§goto(addr463);
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerResConst.RESOURCE_RICHMEN);
                                             }
                                             addr471:
                                             §§push(11);
                                             if(_loc12_)
                                             {
                                                §§goto(addr474);
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       §§goto(addr471);
                                    }
                                    else
                                    {
                                       §§push(12);
                                    }
                                 }
                              }
                              §§push(_loc10_);
                              if(_loc12_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr346);
                                    }
                                    else
                                    {
                                       §§goto(addr408);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_REALCURRENCY);
                                    if(_loc12_ || Boolean(param1))
                                    {
                                       addr359:
                                       §§push(_loc10_);
                                       if(_loc12_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                §§push(6);
                                                if(_loc12_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr463);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                             if(_loc12_)
                                             {
                                                §§goto(addr378);
                                             }
                                          }
                                       }
                                       §§goto(addr448);
                                    }
                                    §§goto(addr402);
                                 }
                              }
                              §§goto(addr419);
                           }
                           addr479:
                           switch(§§pop())
                           {
                              case 0:
                                 _loc4_.energyConsumed = _loc7_.amount;
                                 if(_loc11_)
                                 {
                                    break;
                                 }
                                 continue;
                              case 1:
                                 _loc3_.experience = _loc7_.amount;
                                 if(_loc12_)
                                 {
                                 }
                                 continue;
                              case 2:
                                 _loc4_.energyProduced = _loc7_.amount;
                                 if(_loc12_)
                                 {
                                 }
                                 break;
                              case 3:
                                 _loc4_.happynessConsumed = _loc7_.amount;
                                 if(!_loc12_)
                                 {
                                    addr153:
                                 }
                                 continue;
                              case 4:
                                 _loc4_.happynessProduced = _loc7_.amount;
                                 if(_loc11_)
                                 {
                                    break;
                                 }
                                 continue;
                              case 5:
                                 _loc3_.ingameCurrency = _loc7_.amount;
                                 if(!(_loc12_ || Boolean(_loc2_)))
                                 {
                                    addr145:
                                 }
                                 continue;
                              case 6:
                                 _loc3_.realCurrency = _loc7_.amount;
                                 if(_loc11_ && Boolean(_loc2_))
                                 {
                                    break;
                                 }
                                 §§goto(addr145);
                                 break;
                              case 7:
                                 _loc3_.productionPoints = _loc7_.amount;
                                 if(!_loc12_)
                                 {
                                    break;
                                 }
                                 §§goto(addr153);
                                 break;
                              case 8:
                                 _loc3_.educationPoints = _loc7_.amount;
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    break;
                                 }
                                 continue;
                              case 9:
                                 _loc3_.worker = _loc7_.amount;
                                 if(!_loc12_)
                                 {
                                    addr190:
                                 }
                                 continue;
                              case 10:
                                 _loc3_.academics = _loc7_.amount;
                                 if(!_loc11_)
                                 {
                                    break;
                                 }
                                 continue;
                              case 11:
                                 _loc3_.richMen = _loc7_.amount;
                                 if(!_loc11_)
                                 {
                                    §§goto(addr190);
                                    break;
                                 }
                                 continue;
                              default:
                                 continue;
                           }
                           continue;
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(1);
                              if(_loc11_ && Boolean(_loc3_))
                              {
                                 §§goto(addr330);
                              }
                           }
                           else
                           {
                              §§goto(addr463);
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(_loc10_);
                              if(_loc12_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc11_)
                                    {
                                       §§push(2);
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr408);
                                    }
                                    §§goto(addr466);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                    if(!(_loc11_ && Boolean(_loc2_)))
                                    {
                                       §§push(_loc10_);
                                       if(!_loc11_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc12_ || Boolean(param1))
                                             {
                                                §§push(3);
                                                if(!(_loc12_ || Boolean(_loc2_)))
                                                {
                                                   §§goto(addr349);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                             if(_loc12_)
                                             {
                                                §§push(_loc10_);
                                                if(_loc11_)
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr402);
                                       }
                                       §§goto(addr319);
                                    }
                                    §§goto(addr359);
                                 }
                              }
                              §§goto(addr405);
                           }
                           §§goto(addr402);
                        }
                        §§goto(addr479);
                     }
                     §§goto(addr378);
                     §§push(_loc10_);
                  }
                  §§push(0);
                  if(_loc11_ && Boolean(_loc3_))
                  {
                     §§goto(addr411);
                  }
                  §§goto(addr479);
               }
            }
         }
      }
   }
}

