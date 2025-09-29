package net.bigpoint.cityrama.controller.uiInfolayer
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementEfficiencyVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.PlayfieldItemUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SpecificPlayfieldItemModifiedValueVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SpecificPlayfieldItemUiInfolayerContentVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowPlayfieldItemInUiInfolayerCommand extends SimpleCommand
   {
      public function ShowPlayfieldItemInUiInfolayerCommand()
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
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc10_:BuildingDTO = null;
         var _loc11_:DecorationVo = null;
         var _loc12_:PlayfieldItemUiInfolayerContentVo = null;
         var _loc13_:PlayfieldObjectsProxy = null;
         var _loc14_:EmergencyProxy = null;
         var _loc15_:SpecificPlayfieldItemModifiedValueVo = null;
         var _loc2_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         var _loc4_:PlayerGoodsStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         var _loc5_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         var _loc6_:Number = Number(param1.getBody().cid);
         var _loc7_:Point = Point(param1.getBody().pt);
         var _loc8_:uint = uint(param1.getBody().lineId);
         var _loc9_:ConfigPlayfieldItemDTO = ConfigPlayfieldItemDTO(param1.getBody().cpidto);
         if(!_loc9_)
         {
            if(!_loc16_)
            {
               _loc9_ = _loc2_.config.items[_loc6_];
            }
            addr127:
            _loc11_ = DecorationVo(param1.getBody().dVo);
            addr134:
            §§push(Boolean(_loc10_));
            if(_loc17_)
            {
               if(!§§pop())
               {
                  if(_loc17_)
                  {
                     §§pop();
                     §§goto(addr204);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc17_)
               {
                  addr162:
                  if(_loc10_)
                  {
                     if(_loc16_ && Boolean(_loc3_))
                     {
                        addr192:
                        _loc12_ = new SpecificPlayfieldItemUiInfolayerContentVo(_loc8_,_loc7_,_loc9_,null,"",_loc3_.currentTimeStamp,null);
                     }
                  }
                  else if(_loc11_)
                  {
                     §§goto(addr192);
                  }
                  addr204:
                  §§goto(addr171);
               }
               addr171:
               if(!(_loc16_ && Boolean(_loc3_)))
               {
                  §§push(Boolean(_loc11_));
               }
               _loc15_ = this.modifyValues(_loc10_);
               _loc12_ = new SpecificPlayfieldItemUiInfolayerContentVo(_loc8_,_loc7_,_loc9_,_loc10_.currentMasteryChallenge,"",_loc3_.currentTimeStamp,_loc15_);
               if((_loc13_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy).infrastructureBuildingList.length == 0)
               {
                  if(_loc17_)
                  {
                     SpecificPlayfieldItemUiInfolayerContentVo(_loc12_).emergencyFeatureDisabled = true;
                  }
               }
               _loc14_ = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
               if(_loc17_ || Boolean(_loc2_))
               {
                  SpecificPlayfieldItemUiInfolayerContentVo(_loc12_).emergencyRunning = _loc14_.emergencyActivelyRunning;
                  if(_loc17_)
                  {
                     addr259:
                     _loc12_.permission = _loc4_.getPermissionByConfigId(_loc9_.permissionConfigId);
                     if(_loc17_ || Boolean(_loc3_))
                     {
                        _loc12_.userLevel = _loc5_.userLevel;
                        if(!_loc16_)
                        {
                           if(param1.getBody().isReward)
                           {
                              if(_loc16_ && Boolean(param1))
                              {
                              }
                           }
                        }
                     }
                  }
                  _loc12_.isReward = param1.getBody().isReward;
                  if(_loc16_ && Boolean(this))
                  {
                  }
                  §§goto(addr315);
               }
               sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc12_,param1.getType());
               addr315:
               return;
            }
            _loc12_ = new PlayfieldItemUiInfolayerContentVo(_loc8_,_loc7_,_loc9_,null,"",_loc3_.currentTimeStamp);
            §§goto(addr259);
         }
         if(param1.getBody().bDTO)
         {
            if(_loc17_)
            {
               _loc10_ = BuildingDTO(param1.getBody().bDTO);
            }
            §§goto(addr127);
         }
         if(param1.getBody().dVo)
         {
            if(_loc17_ || Boolean(_loc3_))
            {
               §§goto(addr127);
            }
            §§goto(addr162);
         }
         §§goto(addr134);
      }
      
      private function modifyValues(param1:BuildingDTO) : SpecificPlayfieldItemModifiedValueVo
      {
         var _loc19_:Boolean = true;
         var _loc20_:Boolean = false;
         var _loc8_:PhaseDTO = null;
         var _loc9_:* = NaN;
         var _loc10_:PhaseDTO = null;
         var _loc11_:GameConfigProxy = null;
         var _loc12_:Vector.<ImprovementVo> = null;
         var _loc13_:ImprovementVo = null;
         var _loc14_:ImprovementDTO = null;
         var _loc15_:Object = null;
         var _loc16_:ConfigOutputDTO = null;
         var _loc2_:SpecificPlayfieldItemModifiedValueVo = new SpecificPlayfieldItemModifiedValueVo();
         var _loc3_:PlayfieldItemUiInfolayerContentVo = new PlayfieldItemUiInfolayerContentVo(0,new Point(),param1.config,param1.currentMasteryChallenge);
         var _loc4_:GlobalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
         §§push(param1.config.tags.indexOf(ServerTagConstants.RESIDENTIAL) == -1);
         if(!_loc20_)
         {
            §§push(!§§pop());
         }
         var _loc5_:* = §§pop();
         if(_loc5_)
         {
            if(_loc19_ || Boolean(_loc2_))
            {
               §§push(Math.ceil(_loc3_.infoLayerConfigPlayfieldItemVo.baseharvestOutput.outputAmount * _loc4_.happinessOutputModifier));
               if(!_loc20_)
               {
                  _loc9_ = §§pop();
               }
               addr102:
               var _loc6_:* = §§pop();
               §§push(_loc3_.infoLayerConfigPlayfieldItemVo.moodValue);
               if(_loc19_)
               {
                  §§push(§§pop());
               }
               var _loc7_:* = §§pop();
               if(_loc19_ || Boolean(this))
               {
                  if(!param1.activePhases.length)
                  {
                  }
                  addr194:
                  if(_loc8_)
                  {
                     if(!(_loc20_ && Boolean(_loc3_)))
                     {
                        _loc2_.modTimerCycle = Math.max(_loc8_.expirationTime - param1.lastUpdatedTimeStamp,0);
                        if(_loc19_ || Boolean(this))
                        {
                        }
                        addr266:
                        _loc11_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                        _loc12_ = new Vector.<ImprovementVo>();
                        if(!_loc20_)
                        {
                           var _loc17_:int = 0;
                           if(!(_loc20_ && Boolean(param1)))
                           {
                              for each(_loc14_ in param1.improvements)
                              {
                                 _loc13_ = new ImprovementVo(_loc14_,_loc11_.config.improvements[_loc14_.configId]);
                                 §§push(_loc13_.runtime);
                                 if(!(_loc20_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop() == -1);
                                    if(!(_loc20_ && Boolean(_loc3_)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc20_)
                                          {
                                             §§pop();
                                             addr363:
                                             if(!(_loc20_ && Boolean(_loc2_)))
                                             {
                                                §§push(_loc13_.expirationTime);
                                             }
                                             _loc12_.push(_loc13_);
                                             continue;
                                          }
                                       }
                                    }
                                    addr355:
                                    if(!§§pop())
                                    {
                                       continue;
                                    }
                                    if(!(_loc19_ || Boolean(this)))
                                    {
                                       continue;
                                    }
                                    §§goto(addr363);
                                 }
                                 §§goto(addr355);
                                 §§push(§§pop() > param1.lastUpdatedTimeStamp);
                              }
                           }
                           if(!(_loc20_ && Boolean(_loc3_)))
                           {
                              if(_loc12_.length)
                              {
                                 if(!(_loc20_ && Boolean(this)))
                                 {
                                    §§push(_loc5_);
                                    if(_loc19_ || Boolean(param1))
                                    {
                                       §§push(§§pop());
                                       if(!_loc20_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc20_ && Boolean(_loc2_))
                                             {
                                             }
                                          }
                                       }
                                       addr424:
                                       if(§§pop())
                                       {
                                          if(!(_loc20_ && Boolean(_loc2_)))
                                          {
                                             addr432:
                                             §§push(_loc9_);
                                             if(_loc19_ || Boolean(this))
                                             {
                                                §§push(_loc9_);
                                                if(_loc19_)
                                                {
                                                   addr495:
                                                   §§push(this.getImprovementPercentValue(_loc12_,ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY));
                                                   if(!(_loc20_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(!(_loc20_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc19_)
                                                         {
                                                            addr466:
                                                            §§push(§§pop());
                                                            if(_loc19_)
                                                            {
                                                               _loc9_ = §§pop();
                                                               if(_loc19_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            addr501:
                                                            §§push(§§pop());
                                                            if(_loc19_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr525:
                                                            §§push(_loc7_);
                                                            if(_loc20_ && Boolean(this))
                                                            {
                                                            }
                                                            addr539:
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc20_ && Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr548:
                                                            _loc7_ = §§pop();
                                                         }
                                                         addr547:
                                                         §§goto(addr548);
                                                         §§push(§§pop());
                                                      }
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc19_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc19_)
                                                      {
                                                         §§goto(addr501);
                                                      }
                                                      §§goto(addr547);
                                                   }
                                                }
                                                addr538:
                                                §§goto(addr539);
                                                §§push(§§pop() * this.getImprovementPercentValue(_loc12_,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY));
                                             }
                                             _loc6_ = §§pop();
                                             if(_loc20_ && Boolean(_loc3_))
                                             {
                                             }
                                          }
                                       }
                                    }
                                    §§pop();
                                    if(_loc19_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr432);
                                 }
                                 §§push(_loc6_);
                                 if(!_loc20_)
                                 {
                                    §§push(_loc6_);
                                    if(_loc19_)
                                    {
                                       §§push(this.getImprovementPercentValue(_loc12_,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY));
                                       if(!(_loc20_ && Boolean(param1)))
                                       {
                                          §§goto(addr495);
                                       }
                                       §§goto(addr538);
                                    }
                                 }
                                 §§goto(addr501);
                              }
                              addr549:
                              §§push(_loc5_);
                              if(_loc19_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                                 if(!_loc20_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc20_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr574);
                              }
                              §§pop();
                              if(!_loc20_)
                              {
                                 addr572:
                                 addr574:
                                 if(§§pop())
                                 {
                                    if(_loc19_)
                                    {
                                       addr577:
                                       _loc15_ = new Object();
                                       _loc15_.t = _loc3_.infoLayerConfigPlayfieldItemVo.baseharvestOutput.type;
                                       if(!(_loc20_ && Boolean(_loc2_)))
                                       {
                                          _loc15_.cid = _loc3_.infoLayerConfigPlayfieldItemVo.baseharvestOutput.configId;
                                          if(!(_loc20_ && Boolean(_loc3_)))
                                          {
                                             _loc15_.o = Math.ceil(_loc9_);
                                          }
                                       }
                                       _loc16_ = new ConfigOutputDTO(_loc15_);
                                       _loc16_.resourceConfig = _loc3_.infoLayerConfigPlayfieldItemVo.baseharvestOutput.resourceConfig;
                                       if(_loc19_)
                                       {
                                          _loc2_.modBaseHarvestOutput = _loc16_;
                                       }
                                    }
                                    §§goto(addr647);
                                 }
                                 _loc2_.modEnergyValue = Math.ceil(_loc6_);
                                 if(_loc19_ || Boolean(this))
                                 {
                                    §§goto(addr647);
                                 }
                                 addr647:
                                 _loc2_.modMoodValue = Math.ceil(_loc7_);
                                 return _loc2_;
                                 §§push(Boolean(_loc9_));
                              }
                              §§goto(addr577);
                           }
                           §§push(_loc7_);
                           if(_loc19_ || Boolean(param1))
                           {
                              §§goto(addr525);
                           }
                           §§goto(addr501);
                        }
                        §§push(_loc9_);
                        if(_loc19_ || Boolean(_loc2_))
                        {
                           §§goto(addr424);
                           §§push(§§pop());
                        }
                        §§goto(addr466);
                     }
                     §§push(_loc2_.modTimerCycle);
                     if(_loc19_ || Boolean(_loc2_))
                     {
                        if(§§pop() > _loc8_.config.durationConfig.duration)
                        {
                           if(_loc19_ || Boolean(_loc2_))
                           {
                              _loc2_.modTimerCycle = 0;
                              if(_loc19_)
                              {
                              }
                              §§goto(addr572);
                           }
                           §§goto(addr647);
                        }
                        _loc2_.harvestReady = _loc2_.modTimerCycle <= 0;
                        if(_loc19_ || Boolean(_loc3_))
                        {
                        }
                        §§goto(addr647);
                     }
                     §§goto(addr572);
                  }
                  if(param1.improvements.length > 0)
                  {
                     if(!_loc20_)
                     {
                        §§goto(addr266);
                     }
                     §§goto(addr572);
                  }
                  §§goto(addr549);
               }
               for each(_loc10_ in param1.activePhases)
               {
                  if(!_loc10_)
                  {
                     continue;
                  }
                  if(_loc19_ || Boolean(param1))
                  {
                     addr181:
                     §§push(_loc10_.config);
                     if(!_loc20_)
                     {
                        addr182:
                        §§push(§§pop().phaseType);
                        if(_loc19_)
                        {
                           §§push(ServerPhaseTypes.RESIDENTIAL);
                           if(_loc19_ || Boolean(this))
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc20_ && Boolean(param1)))
                              {
                                 if(!§§pop())
                                 {
                                    if(!_loc20_)
                                    {
                                       §§pop();
                                       if(_loc19_ || Boolean(param1))
                                       {
                                       }
                                       addr186:
                                       _loc8_ = _loc10_;
                                       break;
                                    }
                                 }
                              }
                              addr185:
                              if(!§§pop())
                              {
                                 continue;
                              }
                              §§goto(addr186);
                           }
                           addr184:
                           §§goto(addr185);
                           §§push(§§pop() == §§pop());
                        }
                        §§goto(addr184);
                        §§push(ServerPhaseTypes.PRODUCTION);
                     }
                     §§goto(addr182);
                     §§push(§§pop().phaseType);
                  }
                  §§goto(addr181);
                  §§push(_loc10_.config);
               }
               §§goto(addr194);
            }
         }
         §§push(_loc3_.infoLayerConfigPlayfieldItemVo.energyValue);
         if(!_loc20_)
         {
            §§push(§§pop());
         }
         §§goto(addr102);
      }
      
      private function getImprovementPercentValue(param1:Vector.<ImprovementVo>, param2:String) : Number
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:ImprovementEfficiencyVo = null;
         var _loc5_:ImprovementVo = null;
         var _loc3_:* = 0;
         for each(_loc5_ in param1)
         {
            _loc4_ = _loc5_.getEfficiencyByTag(param2);
            if(_loc4_)
            {
               if(_loc9_)
               {
                  §§push(_loc3_);
                  if(!_loc8_)
                  {
                     §§push(§§pop() + _loc4_.value);
                     if(!_loc8_)
                     {
                        §§push(§§pop());
                     }
                  }
                  _loc3_ = §§pop();
               }
            }
         }
         return _loc3_;
      }
   }
}

