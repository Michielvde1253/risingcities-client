package net.bigpoint.cityrama.view.field.ui.components.factory
{
   import flash.errors.IllegalOperationError;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.factorys.InfrastructureDecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.PierObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.SquareObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.StreetObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IBillboardObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.AcademyFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CinemaFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PowerplantFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ScheduledDropFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.SpecialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ground.ui.components.SquareObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ActivatorFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.MysteryBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.PowerplantFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ScheduledDropFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   
   public class ServerTagToClassSelector
   {
      public function ServerTagToClassSelector()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public static function getFieldObjectClassByTags(param1:ConfigPlayfieldItemDTO, param2:Dictionary) : Class
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc9_:Number = NaN;
         var _loc3_:* = false;
         var _loc4_:* = false;
         var _loc5_:* = false;
         var _loc6_:* = false;
         var _loc7_:* = false;
         var _loc8_:Vector.<String> = new Vector.<String>(0);
         for each(_loc9_ in param1.tagIds)
         {
            if(!_loc13_)
            {
               _loc8_.push(ConfigTagDTO(param2[_loc9_]).tagName);
               if(_loc14_ || Boolean(param2))
               {
                  var _loc12_:* = ConfigTagDTO(param2[_loc9_]).tagName;
                  if(!_loc13_)
                  {
                     §§push(ServerTagConstants.BUILDING);
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        §§push(_loc12_);
                        if(_loc14_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc14_)
                              {
                                 §§push(0);
                                 if(_loc13_ && Boolean(param2))
                                 {
                                 }
                              }
                              else
                              {
                                 addr197:
                                 §§push(2);
                                 if(_loc13_ && ServerTagToClassSelector)
                                 {
                                    addr229:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.DECORATION);
                              if(_loc14_)
                              {
                                 §§push(_loc12_);
                                 if(_loc14_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc14_)
                                       {
                                          §§push(1);
                                          if(_loc14_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr226:
                                          §§push(3);
                                          if(!_loc13_)
                                          {
                                             §§goto(addr229);
                                          }
                                          else
                                          {
                                             addr242:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.GROUND);
                                       if(_loc14_)
                                       {
                                       }
                                    }
                                 }
                                 addr194:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc13_)
                                    {
                                       §§goto(addr197);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.SPECIAL);
                                    if(_loc14_ || Boolean(param1))
                                    {
                                       §§push(_loc12_);
                                       if(!_loc13_)
                                       {
                                          addr218:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc13_ && _loc3_))
                                             {
                                                §§goto(addr226);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.BOULDER);
                                          }
                                       }
                                    }
                                 }
                              }
                              §§push(_loc12_);
                              if(!(_loc13_ && Boolean(param1)))
                              {
                                 §§goto(addr194);
                              }
                              §§goto(addr218);
                           }
                           addr247:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(true);
                                 if(!_loc13_)
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc14_ || ServerTagToClassSelector)
                                    {
                                       continue;
                                    }
                                 }
                                 else
                                 {
                                    addr82:
                                    _loc4_ = §§pop();
                                    if(!(_loc14_ || ServerTagToClassSelector))
                                    {
                                       break;
                                    }
                                 }
                                 break;
                              case 1:
                                 §§push(true);
                                 if(_loc14_)
                                 {
                                    §§goto(addr82);
                                    break;
                                 }
                                 addr129:
                                 _loc7_ = §§pop();
                                 if(_loc14_)
                                 {
                                    break;
                                 }
                                 continue;
                              case 2:
                                 §§push(true);
                                 if(!(_loc14_ || Boolean(param2)))
                                 {
                                    §§goto(addr129);
                                    break;
                                 }
                                 _loc5_ = §§pop();
                                 if(!(_loc14_ || ServerTagToClassSelector))
                                 {
                                    addr126:
                                 }
                                 continue;
                              case 3:
                                 §§push(true);
                                 if(_loc14_ || Boolean(param1))
                                 {
                                    _loc6_ = §§pop();
                                    if(!(_loc14_ || _loc3_))
                                    {
                                       break;
                                    }
                                    §§goto(addr126);
                                 }
                                 else
                                 {
                                    §§goto(addr129);
                                 }
                              case 4:
                                 §§goto(addr129);
                                 §§push(true);
                              default:
                                 continue;
                           }
                        }
                        addr233:
                        if(§§pop() !== §§pop())
                        {
                           §§push(5);
                        }
                        §§goto(addr247);
                     }
                     §§goto(addr233);
                     §§push(_loc12_);
                  }
                  §§push(4);
                  if(_loc14_ || Boolean(param2))
                  {
                     §§goto(addr242);
                  }
                  §§goto(addr247);
               }
            }
         }
         if(_loc14_)
         {
            §§push(_loc3_);
            if(_loc14_ || _loc3_)
            {
               §§push(§§pop());
               if(_loc14_ || _loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc13_ && ServerTagToClassSelector))
                  {
                     if(§§pop())
                     {
                        if(_loc14_ || Boolean(param2))
                        {
                           §§pop();
                           if(_loc14_)
                           {
                              §§push(_loc6_);
                              if(!_loc13_)
                              {
                                 §§push(!§§pop());
                                 if(_loc13_)
                                 {
                                 }
                                 addr731:
                                 if(§§pop())
                                 {
                                    if(_loc14_ || _loc3_)
                                    {
                                       return BoulderFieldObject;
                                    }
                                 }
                                 §§goto(addr750);
                              }
                           }
                           §§goto(addr502);
                        }
                        addr387:
                        §§pop();
                        if(_loc14_ || _loc3_)
                        {
                           §§push(_loc6_);
                           if(_loc14_ || Boolean(param1))
                           {
                              §§push(§§pop());
                              if(!_loc13_)
                              {
                                 addr406:
                                 if(§§pop())
                                 {
                                    if(_loc14_)
                                    {
                                    }
                                    §§goto(addr725);
                                 }
                                 else
                                 {
                                    §§push(_loc4_);
                                    if(_loc14_)
                                    {
                                       §§push(§§pop());
                                       if(_loc14_)
                                       {
                                          §§push(§§pop());
                                          if(_loc14_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc14_ || _loc3_)
                                                {
                                                   §§pop();
                                                   if(!(_loc13_ && Boolean(param1)))
                                                   {
                                                      addr571:
                                                      §§push(_loc3_);
                                                      if(!_loc13_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc14_)
                                                         {
                                                         }
                                                         addr669:
                                                         if(§§pop())
                                                         {
                                                            if(!_loc13_)
                                                            {
                                                               §§goto(addr672);
                                                            }
                                                            else
                                                            {
                                                               addr729:
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(param1.walkable);
                                                            if(_loc13_ && Boolean(param1))
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr750);
                                                      }
                                                      §§goto(addr714);
                                                   }
                                                   addr657:
                                                   §§push(param1.driveable);
                                                   if(_loc14_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                                §§goto(addr731);
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc13_ && Boolean(param1)))
                                                {
                                                   if(_loc8_.indexOf(ServerTagConstants.SECURITY_DEVICE) == -1)
                                                   {
                                                      if(!(_loc13_ && Boolean(param1)))
                                                      {
                                                         return DecorationFieldObject;
                                                      }
                                                      §§goto(addr657);
                                                   }
                                                   else if(_loc8_.indexOf(ServerTagConstants.SECURITY_DEVICE) != -1)
                                                   {
                                                      if(_loc14_)
                                                      {
                                                         return InfrastructureDecorationFieldObject;
                                                      }
                                                      addr705:
                                                      §§push(param1.driveable);
                                                      if(_loc14_ || ServerTagToClassSelector)
                                                      {
                                                         §§goto(addr714);
                                                      }
                                                      §§goto(addr731);
                                                   }
                                                   §§goto(addr731);
                                                }
                                                §§goto(addr729);
                                             }
                                             else
                                             {
                                                §§push(_loc5_);
                                                if(_loc14_)
                                                {
                                                }
                                             }
                                             §§goto(addr669);
                                          }
                                          addr694:
                                          if(§§pop())
                                          {
                                             if(_loc14_ || Boolean(param2))
                                             {
                                             }
                                             §§goto(addr714);
                                          }
                                          §§goto(addr717);
                                       }
                                    }
                                 }
                                 §§pop();
                                 if(_loc14_)
                                 {
                                    §§goto(addr705);
                                 }
                                 §§goto(addr725);
                              }
                              addr654:
                              §§pop();
                              if(_loc14_)
                              {
                                 §§goto(addr657);
                              }
                              §§goto(addr731);
                           }
                           if(§§pop())
                           {
                              if(_loc14_ || Boolean(param2))
                              {
                                 §§push(param1.walkable);
                                 if(_loc14_ || Boolean(param1))
                                 {
                                    addr640:
                                    §§push(§§pop());
                                    if(_loc14_ || Boolean(param1))
                                    {
                                       §§push(§§pop());
                                       if(_loc14_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc14_)
                                             {
                                                §§goto(addr654);
                                             }
                                             addr693:
                                             §§push(§§pop());
                                          }
                                       }
                                       §§goto(addr694);
                                    }
                                    §§goto(addr669);
                                 }
                                 addr714:
                                 §§push(!§§pop());
                                 if(_loc14_)
                                 {
                                    addr717:
                                    if(§§pop())
                                    {
                                       if(!(_loc13_ && ServerTagToClassSelector))
                                       {
                                          §§goto(addr725);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr729);
                                    }
                                    §§goto(addr762);
                                 }
                                 addr750:
                                 if(param1.virtualObjectOverride == ServerTagConstants.VIRTUAL_EXPANSION)
                                 {
                                    if(_loc14_ || Boolean(param1))
                                    {
                                       addr762:
                                       return ExpansionFieldObject;
                                    }
                                 }
                                 throw new IllegalOperationError("Class cannot be created, unknown config item");
                              }
                              addr672:
                              return StreetObject;
                           }
                           §§push(_loc7_);
                           §§goto(addr731);
                        }
                        if(_loc8_.indexOf(ServerTagConstants.BUILDING_TOWNHALL) != -1)
                        {
                           if(!(_loc13_ && Boolean(param1)))
                           {
                              return TownHallFieldObject;
                           }
                           §§goto(addr705);
                        }
                        else if(_loc8_.indexOf(ServerTagConstants.BUILDING_EVENTSQUARE) != -1)
                        {
                           if(_loc14_)
                           {
                              §§goto(addr434);
                           }
                           else
                           {
                              §§goto(addr657);
                           }
                        }
                        else
                        {
                           addr438:
                           if(_loc8_.indexOf(ServerTagConstants.SCHOOL) != -1)
                           {
                              if(_loc14_ || Boolean(param1))
                              {
                                 return AcademyFieldObject;
                              }
                           }
                           else if(_loc8_.indexOf(ServerTagConstants.SECURITY_DEVICE) != -1)
                           {
                              if(_loc14_)
                              {
                                 return InfrastructureBuildingFieldObject;
                              }
                           }
                           else
                           {
                              if(_loc8_.indexOf(ServerTagConstants.MYSTERY) != -1)
                              {
                                 if(!(_loc13_ && Boolean(param1)))
                                 {
                                    §§goto(addr480);
                                 }
                              }
                              §§goto(addr511);
                           }
                           if(_loc8_.indexOf(ServerTagConstants.BUILDING_ACTIVATOR) == -1)
                           {
                              addr511:
                              if(_loc8_.indexOf(ServerTagConstants.CINEMA) != -1)
                              {
                                 if(!_loc13_)
                                 {
                                    return CinemaFieldObject;
                                 }
                              }
                              else if(_loc8_.indexOf(ServerTagConstants.CLIENT_SCHEDULED_DROP) != -1)
                              {
                                 if(!(_loc13_ && Boolean(param1)))
                                 {
                                    return ScheduledDropFieldObject;
                                 }
                                 §§goto(addr571);
                              }
                              addr725:
                              return SquareObject;
                           }
                           if(!(_loc13_ && Boolean(param1)))
                           {
                              §§goto(addr502);
                           }
                           else
                           {
                              §§goto(addr571);
                           }
                        }
                        §§goto(addr731);
                     }
                     if(§§pop())
                     {
                        if(!_loc13_)
                        {
                           if(_loc8_.indexOf(ServerTagConstants.RESIDENTIAL) == -1)
                           {
                              if(_loc8_.indexOf(ServerTagConstants.SHOP) != -1)
                              {
                                 if(_loc14_)
                                 {
                                    return ShopFieldObject;
                                 }
                              }
                              else if(_loc8_.indexOf(ServerTagConstants.POWERPLANT) != -1)
                              {
                                 if(_loc14_)
                                 {
                                    return PowerplantFieldObject;
                                 }
                              }
                              else if(_loc8_.indexOf(ServerTagConstants.PRODUCTION) != -1)
                              {
                                 if(_loc14_)
                                 {
                                    return ProductionFieldObject;
                                 }
                                 addr434:
                                 return CitySquareFieldObject;
                              }
                              addr480:
                              return MysteryBuildingFieldObject;
                           }
                           if(_loc14_ || _loc3_)
                           {
                              return ResidentialFieldObject;
                           }
                           §§goto(addr438);
                           §§goto(addr731);
                        }
                        addr502:
                        return ActivatorFieldObject;
                     }
                     §§push(_loc3_);
                     if(!(_loc13_ && Boolean(param2)))
                     {
                        §§push(§§pop());
                        if(!_loc13_)
                        {
                           §§push(§§pop());
                           if(_loc13_)
                           {
                           }
                           §§goto(addr694);
                        }
                     }
                     §§goto(addr571);
                  }
                  if(§§pop())
                  {
                     if(_loc14_ || _loc3_)
                     {
                        §§goto(addr387);
                     }
                     §§goto(addr640);
                  }
                  §§goto(addr406);
               }
               §§push(§§pop());
               if(!_loc13_)
               {
                  §§goto(addr669);
               }
               §§goto(addr717);
            }
            §§push(§§pop());
            if(_loc14_)
            {
               §§goto(addr693);
            }
         }
         §§goto(addr731);
      }
      
      public static function getFieldObjectVoClassByTags(param1:ConfigPlayfieldItemDTO, param2:Cuboid, param3:TimerProxy, param4:GameConfigProxy, param5:PlayfieldProxy) : IGameObjectVo
      {
         var _loc19_:Boolean = true;
         var _loc20_:Boolean = false;
         var _loc14_:Number = NaN;
         var _loc15_:IGameObjectVo = null;
         var _loc6_:Dictionary = param4.config.tags;
         var _loc7_:* = false;
         var _loc8_:* = false;
         var _loc9_:* = false;
         var _loc10_:* = false;
         var _loc11_:* = false;
         var _loc12_:* = false;
         var _loc13_:Vector.<String> = new Vector.<String>(0);
         for each(_loc14_ in param1.tagIds)
         {
            if(_loc19_ || Boolean(param2))
            {
               _loc13_.push(ConfigTagDTO(_loc6_[_loc14_]).tagName);
               if(!_loc20_)
               {
                  var _loc18_:* = ConfigTagDTO(_loc6_[_loc14_]).tagName;
                  if(_loc19_ || Boolean(param1))
                  {
                     §§push(ServerTagConstants.BUILDING);
                     if(!_loc20_)
                     {
                        §§push(_loc18_);
                        if(_loc19_ || Boolean(param1))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc19_ || Boolean(param2))
                              {
                                 §§push(0);
                                 if(_loc20_ && ServerTagToClassSelector)
                                 {
                                    addr233:
                                 }
                              }
                              else
                              {
                                 addr259:
                                 §§push(2);
                                 if(_loc20_)
                                 {
                                    addr328:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.DECORATION);
                              if(_loc19_ || Boolean(param2))
                              {
                                 §§push(_loc18_);
                                 if(_loc19_ || Boolean(param2))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc19_)
                                       {
                                          §§push(1);
                                          if(!(_loc20_ && ServerTagToClassSelector))
                                          {
                                             §§goto(addr233);
                                          }
                                       }
                                       else
                                       {
                                          addr283:
                                          §§push(3);
                                          if(_loc20_ && Boolean(param2))
                                          {
                                             addr320:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.GROUND);
                                       if(_loc19_ || ServerTagToClassSelector)
                                       {
                                       }
                                       addr323:
                                       §§push(_loc18_);
                                    }
                                 }
                                 addr304:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc20_ && ServerTagToClassSelector)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr323);
                                    §§push(ServerTagConstants.DOCK);
                                 }
                                 §§push(5);
                                 if(!_loc20_)
                                 {
                                    §§goto(addr328);
                                 }
                              }
                              addr267:
                              §§push(_loc18_);
                              if(_loc19_ || Boolean(param2))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc20_ && Boolean(param2)))
                                    {
                                       §§goto(addr283);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.BOULDER);
                                    if(!(_loc20_ && Boolean(param3)))
                                    {
                                       addr301:
                                       §§push(_loc18_);
                                       if(_loc19_)
                                       {
                                       }
                                    }
                                    §§goto(addr323);
                                 }
                              }
                              §§goto(addr304);
                           }
                           addr333:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(true);
                                 if(_loc20_)
                                 {
                                    addr109:
                                    _loc9_ = §§pop();
                                    if(!(_loc19_ || Boolean(param1)))
                                    {
                                       addr130:
                                       continue;
                                    }
                                 }
                                 _loc7_ = §§pop();
                                 if(_loc20_ && ServerTagToClassSelector)
                                 {
                                 }
                                 continue;
                              case 1:
                                 §§push(true);
                                 if(_loc19_ || Boolean(param2))
                                 {
                                    _loc8_ = §§pop();
                                    if(_loc20_ && Boolean(param2))
                                    {
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    addr151:
                                    _loc12_ = §§pop();
                                    if(_loc19_ || Boolean(param1))
                                    {
                                       break;
                                    }
                                 }
                                 continue;
                              case 2:
                                 §§push(true);
                                 if(_loc19_)
                                 {
                                    §§goto(addr109);
                                 }
                                 else
                                 {
                                    addr122:
                                    _loc10_ = §§pop();
                                    if(_loc20_ && Boolean(param3))
                                    {
                                       break;
                                    }
                                 }
                                 §§goto(addr130);
                              case 3:
                                 §§push(true);
                                 if(!_loc20_)
                                 {
                                    §§goto(addr122);
                                 }
                                 else
                                 {
                                    addr140:
                                    _loc11_ = §§pop();
                                    if(_loc20_ && Boolean(param3))
                                    {
                                       continue;
                                    }
                                 }
                                 break;
                              case 4:
                                 §§push(true);
                                 if(!(_loc20_ && Boolean(param2)))
                                 {
                                    §§goto(addr140);
                                 }
                                 else
                                 {
                                    §§goto(addr151);
                                 }
                              case 5:
                                 §§goto(addr151);
                                 §§push(true);
                              default:
                                 continue;
                           }
                           continue;
                        }
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr304);
                        }
                        else
                        {
                           §§push(6);
                        }
                        §§goto(addr333);
                     }
                     §§push(_loc18_);
                     if(!(_loc20_ && Boolean(param3)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc20_ && Boolean(param1)))
                           {
                              §§goto(addr259);
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.SPECIAL);
                           if(!_loc20_)
                           {
                              §§goto(addr267);
                           }
                           §§goto(addr301);
                        }
                        §§goto(addr333);
                     }
                     §§goto(addr304);
                  }
                  §§push(4);
                  if(!(_loc20_ && ServerTagToClassSelector))
                  {
                     §§goto(addr320);
                  }
                  §§goto(addr333);
               }
            }
         }
         if(!_loc20_)
         {
            §§push(_loc7_);
            if(_loc19_ || Boolean(param1))
            {
               §§push(§§pop());
               if(_loc19_ || Boolean(param3))
               {
                  §§push(§§pop());
                  if(_loc19_ || ServerTagToClassSelector)
                  {
                     if(§§pop())
                     {
                        if(_loc19_ || ServerTagToClassSelector)
                        {
                           §§pop();
                           if(!_loc20_)
                           {
                              §§push(_loc10_);
                              if(!_loc20_)
                              {
                                 §§push(!§§pop());
                                 if(_loc20_)
                                 {
                                 }
                                 addr516:
                                 if(§§pop())
                                 {
                                    if(!(_loc20_ && Boolean(param2)))
                                    {
                                       addr524:
                                       if(_loc13_.indexOf(ServerTagConstants.BUILDING_TOWNHALL) != -1)
                                       {
                                          if(_loc19_ || Boolean(param3))
                                          {
                                             _loc15_ = new TownHallFieldObjectVo(param1);
                                          }
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.BUILDING_EVENTSQUARE) != -1)
                                       {
                                          if(!_loc20_)
                                          {
                                             _loc15_ = new CitySquareFieldObjectVo(param1);
                                             _loc15_.matrix3dCoordinates = param2;
                                             _loc15_ = ConfigFactory.buildCitySquareFieldObjectVo(_loc15_ as CitySquareFieldObjectVo);
                                          }
                                          §§goto(addr837);
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.SCHOOL) != -1)
                                       {
                                          if(!_loc19_)
                                          {
                                             addr713:
                                             if(_loc13_.indexOf(ServerTagConstants.SECURITY_DEVICE) == -1)
                                             {
                                                if(!(_loc19_ || Boolean(param3)))
                                                {
                                                   addr778:
                                                   _loc15_ = new PierObjectVo(param1,param5.tileSize);
                                                   addr819:
                                                }
                                             }
                                             else if(_loc13_.indexOf(ServerTagConstants.SECURITY_DEVICE) != -1)
                                             {
                                                if(!_loc19_)
                                                {
                                                   addr812:
                                                   _loc15_ = new StreetObjectVo(param1,param5.tileSize);
                                                   §§goto(addr819);
                                                }
                                             }
                                          }
                                          §§goto(addr837);
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.SECURITY_DEVICE) != -1)
                                       {
                                          if(_loc20_ && ServerTagToClassSelector)
                                          {
                                             addr608:
                                             _loc15_ = new MysteryBuildingObjectVo(param1);
                                          }
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.MYSTERY) != -1)
                                       {
                                          if(_loc19_)
                                          {
                                             §§goto(addr608);
                                          }
                                          else
                                          {
                                             addr822:
                                             _loc15_ = new BoulderObjectVo(param1);
                                             _loc15_.matrix3dCoordinates = param2;
                                             _loc15_ = ConfigFactory.buildBoulderObjectVo(_loc15_ as BoulderObjectVo);
                                          }
                                          §§goto(addr837);
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.BUILDING_ACTIVATOR) != -1)
                                       {
                                          if(!(_loc20_ && Boolean(param1)))
                                          {
                                             _loc15_ = new SpecialFieldObjectVo(param1);
                                          }
                                          §§goto(addr837);
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.CINEMA) != -1)
                                       {
                                          if(_loc19_ || Boolean(param1))
                                          {
                                             addr646:
                                             _loc15_ = new CinemaFieldObjectVo(param1);
                                          }
                                          else
                                          {
                                             addr689:
                                             §§push(_loc7_);
                                             if(_loc19_ || Boolean(param1))
                                             {
                                                addr697:
                                                §§push(!§§pop());
                                                if(_loc20_ && Boolean(param3))
                                                {
                                                }
                                                addr754:
                                                if(§§pop())
                                                {
                                                   if(!(_loc20_ && Boolean(param3)))
                                                   {
                                                      addr762:
                                                      §§push(_loc12_);
                                                      if(!(_loc20_ && ServerTagToClassSelector))
                                                      {
                                                         addr770:
                                                         if(§§pop())
                                                         {
                                                            if(_loc19_ || Boolean(param3))
                                                            {
                                                               §§goto(addr778);
                                                            }
                                                         }
                                                         else if(param1.tags.indexOf(ServerTagConstants.SQUARE) != -1)
                                                         {
                                                            if(_loc20_)
                                                            {
                                                               §§goto(addr822);
                                                            }
                                                         }
                                                         else if(param1.tags.indexOf(ServerTagConstants.STREET) != -1)
                                                         {
                                                            if(!_loc20_)
                                                            {
                                                               §§goto(addr812);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr822);
                                                            }
                                                         }
                                                         §§goto(addr778);
                                                      }
                                                   }
                                                   addr795:
                                                   _loc15_ = new SquareObjectVo(param1,param5.tileSize);
                                                   §§goto(addr778);
                                                }
                                                else
                                                {
                                                   §§push(_loc11_);
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc20_ && ServerTagToClassSelector))
                                                {
                                                   §§goto(addr713);
                                                }
                                                else
                                                {
                                                   §§goto(addr795);
                                                }
                                             }
                                             else
                                             {
                                                §§push(_loc9_);
                                                if(_loc19_ || Boolean(param2))
                                                {
                                                   §§goto(addr754);
                                                }
                                             }
                                          }
                                          §§goto(addr837);
                                       }
                                       else if(_loc13_.indexOf(ServerTagConstants.CLIENT_SCHEDULED_DROP) != -1)
                                       {
                                          if(!_loc20_)
                                          {
                                             _loc15_ = new ScheduledDropFieldObjectVo(param1);
                                          }
                                          else
                                          {
                                             §§goto(addr812);
                                          }
                                          §§goto(addr837);
                                       }
                                       §§goto(addr665);
                                    }
                                    _loc15_ = new DecorationFieldObjectVo(param1);
                                    §§goto(addr713);
                                 }
                                 else
                                 {
                                    §§push(_loc8_);
                                    if(!_loc20_)
                                    {
                                       addr669:
                                       §§push(§§pop());
                                       if(_loc20_ && Boolean(param2))
                                       {
                                       }
                                       §§goto(addr754);
                                    }
                                    addr681:
                                    §§pop();
                                    if(_loc19_ || ServerTagToClassSelector)
                                    {
                                       §§goto(addr689);
                                    }
                                 }
                                 _loc15_ = new InfrastructureDecorationFieldObjectVo(param1);
                                 §§goto(addr713);
                              }
                              addr678:
                              if(§§pop())
                              {
                                 if(_loc19_)
                                 {
                                    §§goto(addr681);
                                 }
                                 §§goto(addr770);
                              }
                              §§goto(addr689);
                           }
                           _loc15_ = new InfrastructureBuildingFieldObjectVo(param1);
                           addr665:
                           §§goto(addr837);
                        }
                        if(§§pop())
                        {
                           §§goto(addr822);
                        }
                        §§goto(addr837);
                     }
                  }
                  addr499:
                  if(§§pop())
                  {
                     if(_loc19_)
                     {
                     }
                     §§goto(addr669);
                  }
                  §§goto(addr516);
               }
               if(§§pop())
               {
                  if(_loc19_ || Boolean(param2))
                  {
                     if(_loc13_.indexOf(ServerTagConstants.RESIDENTIAL) != -1)
                     {
                        if(!(_loc20_ && Boolean(param3)))
                        {
                           _loc15_ = new ResidentialFieldObjectVo(param1);
                           _loc15_.matrix3dCoordinates = param2;
                           _loc15_ = ConfigFactory.buildResidentialFieldObjectVo(_loc15_ as ResidentialFieldObjectVo);
                           if(_loc19_)
                           {
                           }
                           §§goto(addr849);
                        }
                        else
                        {
                           §§goto(addr812);
                        }
                     }
                     else if(_loc13_.indexOf(ServerTagConstants.SHOP) != -1)
                     {
                        if(_loc19_)
                        {
                           _loc15_ = new ShopFieldObjectVo(param1);
                           _loc15_.matrix3dCoordinates = param2;
                           _loc15_ = ConfigFactory.buildShopFieldObjectVo(_loc15_ as ShopFieldObjectVo);
                        }
                        else
                        {
                           §§goto(addr778);
                        }
                        §§goto(addr837);
                     }
                     else if(_loc13_.indexOf(ServerTagConstants.POWERPLANT) != -1)
                     {
                        if(!_loc20_)
                        {
                           _loc15_ = new PowerplantFieldObjectVo(param1);
                        }
                        else
                        {
                           §§goto(addr762);
                        }
                        §§goto(addr837);
                     }
                     else if(_loc13_.indexOf(ServerTagConstants.PRODUCTION) != -1)
                     {
                        if(!_loc20_)
                        {
                           _loc15_ = new ProductionFieldObjectVo(param1);
                           _loc15_.matrix3dCoordinates = param2;
                           _loc15_ = ConfigFactory.buildProductionFieldObjectVo(_loc15_ as ProductionFieldObjectVo);
                        }
                        else
                        {
                           §§goto(addr646);
                        }
                        §§goto(addr837);
                     }
                     addr837:
                     if(param1.virtualObjectOverride == ServerTagConstants.VIRTUAL_EXPANSION)
                     {
                        if(_loc19_ || ServerTagToClassSelector)
                        {
                           addr849:
                           _loc15_ = new ExpansionFieldObjectVo(param1);
                        }
                        §§goto(addr890);
                     }
                     if(_loc15_ is IBillboardObjectVo)
                     {
                        if(!(_loc20_ && Boolean(param2)))
                        {
                           IBillboardObjectVo(_loc15_).currentTimeStamp = param3.currentTimeStamp;
                           if(_loc19_ || Boolean(param3))
                           {
                           }
                           §§goto(addr899);
                        }
                        §§goto(addr890);
                     }
                     if(_loc15_ == null)
                     {
                        if(_loc19_)
                        {
                           addr890:
                           throw new IllegalOperationError("Class cannot be created, unknown config item");
                        }
                     }
                     _loc15_.matrix3dCoordinates = param2;
                     addr899:
                     return _loc15_;
                  }
                  §§goto(addr524);
                  §§goto(addr524);
               }
               else
               {
                  §§push(_loc7_);
                  if(_loc19_)
                  {
                     §§push(§§pop());
                     if(_loc19_)
                     {
                        §§push(§§pop());
                        if(_loc19_)
                        {
                           §§goto(addr499);
                        }
                        §§goto(addr678);
                     }
                     §§goto(addr681);
                  }
                  §§goto(addr678);
               }
            }
            §§pop();
            if(!_loc20_)
            {
               §§push(_loc10_);
               if(!(_loc20_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc19_)
                  {
                     §§goto(addr516);
                  }
               }
               §§goto(addr697);
            }
            §§goto(addr516);
         }
         _loc15_ = new AcademyFieldObjectVo(param1);
         §§goto(addr524);
      }
   }
}

