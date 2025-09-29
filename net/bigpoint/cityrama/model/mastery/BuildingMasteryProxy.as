package net.bigpoint.cityrama.model.mastery
{
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryBonusDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryBonusGroupDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class BuildingMasteryProxy extends Proxy
   {
      public static const NAME:String = "BuildingMasteryProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "BuildingMasteryProxy";
      }
      
      private var _config:ConfigDTO;
      
      private var _featureProxy:FeatureProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      public function BuildingMasteryProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      public static function getCompletePercentValueForTag(param1:BillboardObjectVo, param2:String, param3:String = "") : Number
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc6_:Vector.<ConfigOutputDTO> = null;
         var _loc7_:* = false;
         var _loc8_:ConfigMasteryBonusGroupDTO = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc10_:* = false;
         var _loc11_:ConfigOutputDTO = null;
         if(!_loc16_)
         {
            §§push(param1.buildingDTO);
            if(!(_loc16_ && Boolean(param2)))
            {
               §§push(§§pop() == null);
               if(_loc17_ || Boolean(param2))
               {
                  if(!§§pop())
                  {
                     if(_loc16_ && BuildingMasteryProxy)
                     {
                     }
                  }
                  addr72:
                  if(§§pop())
                  {
                     if(_loc17_ || Boolean(param3))
                     {
                        §§push(0);
                        if(!_loc16_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr85);
                  }
                  addr84:
                  addr85:
                  var _loc4_:* = §§pop();
                  var _loc5_:Number = param1.buildingDTO.currentMasteryBonus.highestUnlockedBonusGroup;
                  for each(_loc8_ in param1.buildingDTO.currentMasteryBonus.config.buffs)
                  {
                     if(_loc8_.groupId > _loc5_)
                     {
                        continue;
                     }
                     _loc6_ = new Vector.<ConfigOutputDTO>(0);
                     if(_loc17_ || Boolean(param1))
                     {
                        §§push(false);
                        if(!(_loc16_ && BuildingMasteryProxy))
                        {
                           _loc7_ = §§pop();
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              §§push(_loc8_.selectionId);
                              if(_loc17_)
                              {
                                 §§push(0);
                                 if(_loc17_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc16_)
                                    {
                                    }
                                    addr182:
                                    if(§§pop())
                                    {
                                       if(_loc17_)
                                       {
                                          §§push(0);
                                          if(_loc17_ || Boolean(param1))
                                          {
                                          }
                                          addr424:
                                          var _loc14_:* = §§pop();
                                          addr425:
                                          var _loc15_:* = _loc6_;
                                          loop1:
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc15_,_loc14_));
                                             addr773:
                                             for(; §§pop(); continue loop1)
                                             {
                                                _loc11_ = §§nextvalue(_loc14_,_loc15_);
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   §§push(param2);
                                                   if(_loc17_)
                                                   {
                                                      §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                                                      if(!(_loc16_ && Boolean(param3)))
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(_loc17_ || BuildingMasteryProxy)
                                                            {
                                                               §§push(_loc11_.resourceConfig);
                                                               if(!_loc16_)
                                                               {
                                                                  §§push(§§pop().type);
                                                                  if(_loc17_ || Boolean(param2))
                                                                  {
                                                                  }
                                                                  addr663:
                                                                  addr665:
                                                                  §§push(§§pop() == ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                                                  if(_loc17_)
                                                                  {
                                                                     addr668:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc17_ || Boolean(param1))
                                                                        {
                                                                        }
                                                                        addr707:
                                                                        §§push(true);
                                                                        if(_loc17_)
                                                                        {
                                                                        }
                                                                        addr763:
                                                                        §§pop();
                                                                        if(_loc17_)
                                                                        {
                                                                           addr770:
                                                                           §§push(_loc10_);
                                                                           if(_loc17_)
                                                                           {
                                                                              §§push(§§pop());
                                                                           }
                                                                           if(!§§pop())
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        break loop1;
                                                                     }
                                                                     addr747:
                                                                     §§push(param3 == "");
                                                                     if(!_loc16_)
                                                                     {
                                                                        addr760:
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc17_)
                                                                           {
                                                                              §§goto(addr763);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr770);
                                                                     addr718:
                                                                  }
                                                                  _loc10_ = §§pop();
                                                                  if(_loc17_ || Boolean(param1))
                                                                  {
                                                                     §§goto(addr718);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr741:
                                                                     §§push(true);
                                                                     if(_loc17_)
                                                                     {
                                                                        _loc10_ = §§pop();
                                                                        if(_loc17_)
                                                                        {
                                                                           §§goto(addr747);
                                                                        }
                                                                        §§goto(addr770);
                                                                     }
                                                                  }
                                                                  §§goto(addr763);
                                                               }
                                                               addr614:
                                                               §§push(§§pop().type);
                                                               if(_loc17_ || Boolean(param3))
                                                               {
                                                               }
                                                               §§goto(addr747);
                                                            }
                                                            addr676:
                                                            §§push(_loc4_);
                                                            if(_loc17_)
                                                            {
                                                               §§push(_loc11_.outputAmount);
                                                               if(_loc17_ || Boolean(param3))
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc17_ || Boolean(param1))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc17_ || Boolean(param3))
                                                                     {
                                                                     }
                                                                     §§goto(addr763);
                                                                  }
                                                                  addr704:
                                                                  _loc4_ = §§pop();
                                                                  if(_loc17_)
                                                                  {
                                                                     §§goto(addr707);
                                                                  }
                                                                  §§goto(addr741);
                                                               }
                                                               else
                                                               {
                                                                  addr729:
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!(_loc16_ && BuildingMasteryProxy))
                                                                  {
                                                                     §§push(§§pop());
                                                                  }
                                                               }
                                                            }
                                                            addr738:
                                                            _loc4_ = §§pop();
                                                            if(_loc17_)
                                                            {
                                                               §§goto(addr741);
                                                            }
                                                            §§goto(addr707);
                                                         }
                                                         else
                                                         {
                                                            §§push(param2);
                                                            if(_loc17_)
                                                            {
                                                               §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                                                               if(!(_loc16_ && BuildingMasteryProxy))
                                                               {
                                                                  if(§§pop() == §§pop())
                                                                  {
                                                                     if(!(_loc16_ && Boolean(param3)))
                                                                     {
                                                                        §§push(_loc11_.resourceConfig);
                                                                        if(!(_loc16_ && BuildingMasteryProxy))
                                                                        {
                                                                           §§goto(addr614);
                                                                        }
                                                                        addr655:
                                                                        §§push(§§pop().type);
                                                                        if(_loc17_ || Boolean(param2))
                                                                        {
                                                                           §§goto(addr663);
                                                                        }
                                                                        §§goto(addr747);
                                                                     }
                                                                     addr653:
                                                                     §§goto(addr655);
                                                                     §§push(_loc11_.resourceConfig);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(_loc4_);
                                                                     if(_loc17_ || Boolean(param3))
                                                                     {
                                                                        §§goto(addr729);
                                                                        §§push(_loc11_.outputAmount);
                                                                     }
                                                                  }
                                                                  §§goto(addr738);
                                                               }
                                                               §§goto(addr665);
                                                            }
                                                         }
                                                         §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                                         if(_loc16_ && Boolean(param2))
                                                         {
                                                         }
                                                         §§goto(addr663);
                                                      }
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc17_ || Boolean(param2))
                                                      {
                                                         addr639:
                                                         §§push(§§pop());
                                                         if(_loc17_)
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(!_loc16_)
                                                               {
                                                                  addr645:
                                                                  §§pop();
                                                                  if(_loc17_ || Boolean(param2))
                                                                  {
                                                                     §§goto(addr653);
                                                                  }
                                                                  §§goto(addr741);
                                                               }
                                                               §§goto(addr663);
                                                            }
                                                         }
                                                         §§goto(addr760);
                                                      }
                                                      §§goto(addr668);
                                                   }
                                                   §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                                                   if(_loc17_ || Boolean(param3))
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc17_ || Boolean(param2))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc17_ || Boolean(param1))
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(_loc17_)
                                                               {
                                                                  §§pop();
                                                                  if(!(_loc16_ && Boolean(param3)))
                                                                  {
                                                                     §§push(_loc11_.resourceConfig);
                                                                     if(!(_loc16_ && Boolean(param1)))
                                                                     {
                                                                        §§push(§§pop().type);
                                                                        if(_loc17_ || Boolean(param2))
                                                                        {
                                                                           §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                                                           if(_loc17_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr663);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr614);
                                                                     }
                                                                  }
                                                                  §§goto(addr653);
                                                               }
                                                               §§goto(addr639);
                                                            }
                                                            addr534:
                                                            if(§§pop())
                                                            {
                                                               if(_loc16_ && BuildingMasteryProxy)
                                                               {
                                                               }
                                                               §§goto(addr707);
                                                            }
                                                            §§goto(addr668);
                                                         }
                                                         §§goto(addr760);
                                                      }
                                                      §§goto(addr707);
                                                   }
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc17_)
                                                   {
                                                      §§goto(addr534);
                                                   }
                                                   §§goto(addr760);
                                                }
                                                §§push(_loc4_);
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   §§push(_loc11_.outputAmount);
                                                   if(!_loc16_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc17_ || Boolean(param3))
                                                      {
                                                      }
                                                      §§goto(addr704);
                                                   }
                                                   §§goto(addr729);
                                                }
                                                §§push(§§pop());
                                                if(_loc17_ || BuildingMasteryProxy)
                                                {
                                                   _loc4_ = §§pop();
                                                   if(_loc17_)
                                                   {
                                                      §§push(true);
                                                      if(_loc17_)
                                                      {
                                                         _loc10_ = §§pop();
                                                         if(!(_loc17_ || Boolean(param2)))
                                                         {
                                                            §§goto(addr676);
                                                         }
                                                         §§goto(addr707);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr645);
                                                      }
                                                   }
                                                   §§goto(addr534);
                                                }
                                                §§goto(addr704);
                                             }
                                             break;
                                          }
                                          continue;
                                       }
                                    }
                                    addr410:
                                    §§push(_loc7_);
                                    if(!(_loc16_ && Boolean(param1)))
                                    {
                                       if(!§§pop())
                                       {
                                          continue;
                                       }
                                       if(_loc16_)
                                       {
                                       }
                                       addr423:
                                       §§goto(addr424);
                                       §§push(0);
                                    }
                                    _loc10_ = §§pop();
                                    §§goto(addr423);
                                 }
                                 addr179:
                                 §§push(§§pop() == §§pop());
                                 if(_loc17_)
                                 {
                                 }
                                 §§goto(addr182);
                              }
                              addr193:
                              _loc14_ = §§pop();
                              if(_loc17_ || BuildingMasteryProxy)
                              {
                                 _loc15_ = _loc8_.configOutputs;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc15_,_loc14_));
                                    if(!(_loc16_ && BuildingMasteryProxy))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc16_)
                                          {
                                             if(_loc16_ && Boolean(param1))
                                             {
                                             }
                                             §§goto(addr425);
                                          }
                                          §§goto(addr424);
                                       }
                                       else
                                       {
                                          _loc9_ = §§nextvalue(_loc14_,_loc15_);
                                          §§push(_loc9_.tagConfig);
                                          if(!_loc16_)
                                          {
                                             §§push(§§pop() == null);
                                             if(!_loc16_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc17_ || Boolean(param3))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc17_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc16_)
                                                         {
                                                            §§pop();
                                                            addr353:
                                                            if(_loc17_ || Boolean(param2))
                                                            {
                                                               §§push(_loc9_.tagConfig);
                                                            }
                                                            §§push(param3);
                                                            if(_loc17_)
                                                            {
                                                               addr358:
                                                               if(§§pop() == "")
                                                               {
                                                                  if(_loc17_ || Boolean(param2))
                                                                  {
                                                                     addr366:
                                                                     _loc6_.push(_loc9_);
                                                                     if(!_loc17_)
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  addr371:
                                                                  continue;
                                                               }
                                                               §§push(param3);
                                                            }
                                                            addr375:
                                                            if(§§pop() == ServerTagConstants.TIME)
                                                            {
                                                               if(_loc17_)
                                                               {
                                                                  _loc6_.push(_loc9_);
                                                                  addr378:
                                                               }
                                                            }
                                                            continue;
                                                         }
                                                         addr347:
                                                         if(§§pop())
                                                         {
                                                            if(_loc16_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr358);
                                                      }
                                                      addr263:
                                                      if(§§pop())
                                                      {
                                                         if(_loc17_)
                                                         {
                                                            §§push(true);
                                                            if(_loc17_)
                                                            {
                                                               _loc7_ = §§pop();
                                                               if(!_loc17_)
                                                               {
                                                                  §§goto(addr366);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr296:
                                                               §§push(§§pop());
                                                               if(_loc16_)
                                                               {
                                                               }
                                                               §§goto(addr347);
                                                            }
                                                            §§goto(addr371);
                                                         }
                                                         continue;
                                                      }
                                                      §§push(_loc9_.resourceConfig);
                                                      if(_loc17_)
                                                      {
                                                         §§push(null);
                                                         if(!(_loc16_ && BuildingMasteryProxy))
                                                         {
                                                            §§push(§§pop() == §§pop());
                                                            if(!_loc16_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(_loc17_ || BuildingMasteryProxy)
                                                               {
                                                                  §§goto(addr296);
                                                               }
                                                               addr343:
                                                               §§push(!§§pop());
                                                               if(_loc17_)
                                                               {
                                                                  §§goto(addr347);
                                                               }
                                                            }
                                                         }
                                                         addr340:
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc17_)
                                                         {
                                                            §§goto(addr343);
                                                         }
                                                      }
                                                      addr314:
                                                      §§push(§§pop().type);
                                                      if(!(_loc16_ && Boolean(param3)))
                                                      {
                                                         addr322:
                                                         §§push(param3);
                                                         if(_loc17_)
                                                         {
                                                            addr325:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc16_)
                                                            {
                                                            }
                                                            §§goto(addr358);
                                                         }
                                                         §§goto(addr375);
                                                      }
                                                      §§goto(addr358);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc16_ && BuildingMasteryProxy))
                                                      {
                                                         addr307:
                                                         §§pop();
                                                         if(!_loc17_)
                                                         {
                                                            continue;
                                                         }
                                                         §§push(_loc9_.resourceConfig);
                                                         if(_loc17_)
                                                         {
                                                            §§goto(addr314);
                                                         }
                                                         addr339:
                                                         §§goto(addr340);
                                                         §§push(null);
                                                      }
                                                   }
                                                }
                                                §§pop();
                                                if(_loc17_)
                                                {
                                                   §§goto(addr353);
                                                }
                                                §§goto(addr378);
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc17_)
                                                {
                                                   _loc6_.push(_loc9_);
                                                   if(!_loc16_)
                                                   {
                                                      continue;
                                                   }
                                                   §§goto(addr353);
                                                }
                                                §§goto(addr366);
                                             }
                                             else
                                             {
                                                §§goto(addr339);
                                                §§push(_loc9_.resourceConfig);
                                             }
                                             §§goto(addr378);
                                          }
                                          §§push(§§pop().tagName);
                                          if(!_loc16_)
                                          {
                                             §§push(param2);
                                             if(!(_loc16_ && Boolean(param3)))
                                             {
                                                §§push(§§pop() == §§pop());
                                                if(!(_loc16_ && Boolean(param3)))
                                                {
                                                   §§goto(addr263);
                                                }
                                                §§goto(addr307);
                                             }
                                             §§goto(addr325);
                                          }
                                          §§goto(addr322);
                                       }
                                    }
                                    break;
                                 }
                                 §§goto(addr773);
                              }
                              if(!_loc16_)
                              {
                                 §§goto(addr410);
                              }
                           }
                           addr171:
                           §§push(_loc8_.selectionId);
                           if(_loc17_)
                           {
                              §§goto(addr179);
                              §§push(param1.buildingDTO.currentMasteryBonus.selectedBonus);
                           }
                           §§goto(addr193);
                        }
                        if(!§§pop())
                        {
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              §§pop();
                              if(!(_loc16_ && Boolean(param1)))
                              {
                                 §§goto(addr171);
                              }
                           }
                        }
                     }
                     §§goto(addr182);
                     §§push(false);
                  }
                  return _loc4_;
                  §§push(0);
               }
               §§pop();
               if(_loc16_ && Boolean(param2))
               {
               }
               §§goto(addr84);
            }
            addr69:
            §§goto(addr72);
            §§push(§§pop().currentMasteryBonus == null);
         }
         §§goto(addr69);
         §§push(param1.buildingDTO);
      }
      
      private static function getMasteryInstantFinishPrice(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(param1);
         if(_loc5_)
         {
            §§push(1);
            if(_loc5_ || Boolean(param2))
            {
               addr65:
               §§push(param2);
               if(_loc5_ || Boolean(param3))
               {
                  addr68:
                  §§push(param3);
                  if(!_loc6_)
                  {
                     §§push(§§pop() / §§pop());
                     if(_loc5_ || BuildingMasteryProxy)
                     {
                        §§push(§§pop() - §§pop());
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           addr79:
                           §§push(§§pop() * §§pop());
                           if(_loc5_)
                           {
                              §§push(1);
                           }
                           var _loc4_:* = §§pop();
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§push(Math.ceil(Math.abs(_loc4_)));
                              if(_loc5_)
                              {
                                 _loc4_ = §§pop();
                                 §§push(_loc4_);
                                 if(_loc6_ && Boolean(param3))
                                 {
                                 }
                                 addr124:
                                 return §§pop();
                                 addr125:
                              }
                              if(§§pop() < 1)
                              {
                                 if(_loc6_ && BuildingMasteryProxy)
                                 {
                                 }
                              }
                              §§goto(addr125);
                           }
                           §§push(1);
                           if(_loc5_)
                           {
                           }
                           §§goto(addr124);
                        }
                        addr70:
                        §§push(§§pop() * §§pop());
                        if(_loc5_ || Boolean(param1))
                        {
                        }
                        §§goto(addr79);
                     }
                     addr69:
                     §§goto(addr70);
                     §§push(§§pop() - §§pop());
                  }
                  §§goto(addr69);
                  §§push(§§pop() / §§pop());
               }
               §§goto(addr68);
               §§push(4 * param3);
            }
            §§push(param2);
            if(!_loc6_)
            {
               §§goto(addr65);
            }
            §§goto(addr69);
         }
         §§goto(addr79);
         §§push(§§pop());
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.retrieveProxies();
         }
      }
      
      private function retrieveProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._config = (facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy).config;
            if(_loc2_ || _loc1_)
            {
               this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
               if(_loc2_ || _loc2_)
               {
               }
            }
            this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         }
      }
      
      public function getMasteryComponentVo(param1:BuildingDTO) : MasteryComponentVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:MasteryComponentVo = null;
         var _loc3_:Vector.<MasteryChallengeVo> = null;
         var _loc4_:ConfigMasteryChallengeDTO = null;
         var _loc5_:* = false;
         var _loc6_:int = 0;
         var _loc7_:MasteryChallengeVo = null;
         if(_loc8_)
         {
            §§push(Boolean(param1));
            if(_loc8_ || Boolean(_loc3_))
            {
               if(§§pop())
               {
                  if(_loc8_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr60);
            }
            §§pop();
            if(_loc8_ || Boolean(_loc2_))
            {
            }
            §§goto(addr61);
         }
         addr60:
         if(§§pop())
         {
            addr61:
            _loc2_ = new MasteryComponentVo();
            if(_loc8_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               §§push(this._featureProxy.isFeatureEnabled(ServerFeatureConstants.BUILDING_MASTERY));
               if(_loc8_)
               {
                  §§push(!§§pop());
               }
               §§pop().masteryLocked = §§pop();
               if(_loc9_)
               {
               }
               addr96:
               _loc3_ = new Vector.<MasteryChallengeVo>();
               _loc4_ = param1.config.configMasteryChallengeDTO;
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  _loc5_ = false;
                  if(_loc9_)
                  {
                  }
                  addr120:
                  while(true)
                  {
                     §§push(_loc4_ == null);
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        §§push(!§§pop());
                        if(!_loc9_)
                        {
                           if(§§pop())
                           {
                              if(_loc9_ && Boolean(this))
                              {
                              }
                           }
                           addr301:
                           if(!§§pop())
                           {
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 _loc2_.challenges = _loc3_;
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    return _loc2_;
                                 }
                              }
                              break;
                           }
                           _loc7_ = new MasteryChallengeVo();
                           _loc7_.targetProgress = _loc4_.targetProgress;
                           if(_loc8_ || Boolean(this))
                           {
                              _loc7_.bonusId = _loc4_.bonusID;
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 _loc7_.challengeType = _loc4_.locaID;
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    if(_loc4_.id == param1.currentMasteryChallenge.id)
                                    {
                                       if(_loc8_)
                                       {
                                          §§push(true);
                                          if(_loc8_)
                                          {
                                             _loc5_ = §§pop();
                                             if(_loc9_ && Boolean(param1))
                                             {
                                             }
                                             addr251:
                                             _loc3_.push(_loc7_);
                                             addr219:
                                          }
                                          addr254:
                                          _loc4_ = _loc4_.nextChallenge;
                                          if(!_loc9_)
                                          {
                                             _loc6_++;
                                          }
                                          continue;
                                       }
                                    }
                                    else
                                    {
                                       §§push(_loc5_);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc8_ || Boolean(this))
                                       {
                                          _loc7_.currentProgress = 0;
                                          if(_loc9_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       _loc7_.currentProgress = _loc4_.targetProgress;
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr251);
                                       }
                                    }
                                    §§goto(addr254);
                                 }
                                 §§goto(addr251);
                              }
                              _loc7_.currentProgress = param1.currentMasteryChallenge.currentProgress;
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 _loc2_.instantFinishPrice = getMasteryInstantFinishPrice(_loc4_.challengeValue,_loc7_.currentProgress,_loc7_.targetProgress);
                                 if(_loc9_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr251);
                           }
                           _loc2_.currentMasteryIndex = _loc6_;
                           if(_loc8_)
                           {
                              §§goto(addr219);
                           }
                           §§goto(addr251);
                        }
                     }
                     §§pop();
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§goto(addr301);
                        §§push(_loc6_ < 5);
                     }
                     break;
                  }
               }
               _loc6_ = 0;
               §§goto(addr120);
            }
            _loc2_.masteryUnlockLevel = this._featureProxy.masteryFeatureUnlockLevel;
            if(_loc8_)
            {
               _loc2_.amountRC = this._resourceProxy.realCurrency;
            }
            §§goto(addr96);
         }
         Boolean(param1.currentMasteryChallenge);
         return null;
      }
      
      public function getMasteryBonusForChallenge(param1:ResidentialFieldObjectVo, param2:Number, param3:int) : Vector.<MasteryBonusVo>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:ConfigMasteryBonusGroupDTO = null;
         §§push(ConfigFactory.getResidentialBaseOutcomeResourceType(param1.buildingDTO.config));
         if(!_loc9_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(ConfigFactory.getResidentialNeedOutcomeResourceType(param1));
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         var _loc7_:int = 0;
         var _loc8_:* = (this._config.masteryBoni[param2] as ConfigMasteryBonusDTO).buffs;
         while(true)
         {
            for each(_loc6_ in _loc8_)
            {
               if(_loc9_ && Boolean(param1))
               {
                  break;
               }
               if(param3 == _loc6_.groupId)
               {
                  if(_loc10_ || Boolean(param3))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return ConfigFactory.getMasteryBonusVosFromConfigMasteryBonusGroupDTO(_loc6_,_loc4_,_loc5_);
      }
   }
}

