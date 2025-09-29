package net.bigpoint.cityrama.model.vo
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentVo;
   import net.bigpoint.cityrama.model.server.vo.server.BoulderVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEffectDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventSaleDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryBonusDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryBonusGroupDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedRequireDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedStackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalSpecializationDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUserLevelDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EducationPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.GoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryBonusDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MysteryBuildingPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalTraitDTO;
   import net.bigpoint.cityrama.model.server.vo.server.RandomHarvestPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ResourceDTO;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class ConfigFactory
   {
      public function ConfigFactory()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function buildRewardDTO(param1:Object) : ConfigRewardDTO
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConfigPlayfieldItemDTO = null;
         var _loc2_:ConfigRewardDTO = new ConfigRewardDTO();
         if(!_loc7_)
         {
            _loc2_.configId = param1.cid;
            if(_loc8_)
            {
            }
            addr46:
            _loc2_.type = param1.t;
            §§goto(addr50);
         }
         _loc2_.outputAmount = param1.o;
         if(_loc8_)
         {
            _loc2_.doubled = param1.db;
            if(_loc8_ || Boolean(_loc3_))
            {
            }
            addr50:
            var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            var _loc5_:* = _loc2_.type;
            if(_loc8_)
            {
               §§push(ServerOutputConstants.GOOD);
               if(_loc8_ || Boolean(param1))
               {
                  §§push(_loc5_);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc7_)
                        {
                           §§push(0);
                           if(_loc8_ || Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           addr266:
                           §§push(3);
                           if(_loc7_)
                           {
                           }
                        }
                        addr289:
                     }
                     else
                     {
                        §§push(ServerOutputConstants.RESOURCE);
                        if(_loc7_)
                        {
                        }
                        addr279:
                        if(§§pop() === _loc5_)
                        {
                           addr281:
                           §§push(4);
                           if(!(_loc7_ && ConfigFactory))
                           {
                              §§goto(addr289);
                           }
                        }
                        else
                        {
                           §§push(5);
                        }
                     }
                     §§goto(addr294);
                  }
                  §§goto(addr205);
               }
               §§push(_loc5_);
               if(_loc8_ || Boolean(_loc3_))
               {
                  addr205:
                  if(§§pop() === §§pop())
                  {
                     if(_loc8_)
                     {
                        §§push(1);
                        if(_loc7_ && Boolean(param1))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerOutputConstants.PERMISSION);
                     if(!_loc7_)
                     {
                        §§push(_loc5_);
                        if(_loc8_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc8_ || Boolean(_loc2_)))
                              {
                                 §§goto(addr266);
                              }
                           }
                           else
                           {
                              §§push(ServerOutputConstants.IMPROVEMENT);
                              if(_loc7_ && Boolean(param1))
                              {
                              }
                              §§goto(addr279);
                           }
                        }
                        addr258:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§goto(addr266);
                           }
                        }
                        else
                        {
                           §§goto(addr279);
                           §§push(ServerOutputConstants.ASSIST);
                        }
                        §§goto(addr281);
                     }
                     §§push(_loc5_);
                     if(!(_loc7_ && Boolean(_loc2_)))
                     {
                        §§goto(addr258);
                     }
                     §§goto(addr279);
                  }
                  §§goto(addr294);
               }
               §§goto(addr279);
            }
            §§push(2);
            if(_loc8_ || Boolean(_loc2_))
            {
            }
            addr294:
            loop0:
            while(true)
            {
               switch(§§pop())
               {
                  case 0:
                     _loc2_.goodConfig = _loc3_.config.goods[_loc2_.configId];
                     if(!_loc7_)
                     {
                        break loop0;
                     }
                     break;
                  case 1:
                     _loc2_.resourceConfig = _loc3_.config.resources[_loc2_.configId];
                     if(!_loc7_)
                     {
                        break;
                     }
                     break loop0;
                  case 2:
                     §§push(0);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        for each(_loc4_ in _loc3_.getConfigPlayfieldItemsByPermissionId(_loc2_.configId))
                        {
                           if(!_loc4_.isUpgrade)
                           {
                              if(!_loc7_)
                              {
                                 _loc2_.configPlayfieldItem = _loc4_;
                              }
                              break;
                           }
                        }
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           break loop0;
                        }
                        addr146:
                        break loop0;
                     }
                     continue;
                  case 3:
                     _loc2_.improvementConfig = _loc3_.config.improvements[_loc2_.configId];
                     if(_loc7_)
                     {
                        addr156:
                        break loop0;
                     }
                     §§goto(addr146);
                     break;
                  case 4:
                     _loc2_.assistConfig = _loc3_.config.assists[_loc2_.configId];
                     §§goto(addr156);
               }
               break;
            }
            return _loc2_;
         }
         §§goto(addr46);
      }
      
      public static function buildResourceDTO(param1:Object) : ResourceDTO
      {
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:ConfigResourceDTO = _loc2_.config.resources[param1.c];
         return new ResourceDTO(param1,_loc3_);
      }
      
      public static function buildConfigPLayfieldItemDTO(param1:Object) : ConfigPlayfieldItemDTO
      {
         return new ConfigPlayfieldItemDTO(param1);
      }
      
      public static function buildGoodDTO(param1:Object) : GoodDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:GoodDTO = new GoodDTO(param1);
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(_loc4_ || Boolean(_loc2_))
         {
            _loc2_.config = _loc3_.goods[_loc2_.configId];
         }
         return _loc2_;
      }
      
      public static function buildConfigGoodDTO(param1:Object, param2:Dictionary, param3:Dictionary) : ConfigGoodDTO
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:Number = NaN;
         var _loc4_:ConfigGoodDTO = new ConfigGoodDTO(param1);
         var _loc5_:Vector.<ConfigTagDTO> = new Vector.<ConfigTagDTO>();
         for each(_loc6_ in _loc4_.tagIds)
         {
            if(_loc10_)
            {
               _loc5_.push(param2[_loc6_]);
            }
         }
         if(!(_loc9_ && Boolean(param3)))
         {
            _loc4_.tagConfigs = _loc5_;
            if(!_loc9_)
            {
               _loc4_.userLevelRequired = param3[_loc4_.levelId].level;
            }
         }
         return _loc4_;
      }
      
      public static function buildPermissionDTO(param1:Object) : PlayfieldItemPermissionDTO
      {
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:ConfigPlayfieldItemPermissionDTO = _loc2_.config.permissions[param1.cid];
         return new PlayfieldItemPermissionDTO(param1,_loc3_);
      }
      
      public static function buildPhaseDTOForConfigPlayfieldItem(param1:Object, param2:ConfigPlayfieldItemDTO) : PhaseDTO
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc4_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc5_:* = 0;
         var _loc6_:* = param2.activePhases;
         while(true)
         {
            §§push(§§hasnext(_loc6_,_loc5_));
            if(_loc7_)
            {
               if(§§pop())
               {
                  _loc3_ = §§nextvalue(_loc5_,_loc6_);
                  if(_loc8_)
                  {
                     break;
                  }
                  if(_loc3_.phaseId == param1.pid)
                  {
                     if(!_loc8_)
                     {
                        §§push(_loc3_.phaseType);
                        if(_loc7_ || ConfigFactory)
                        {
                           §§push(ServerPhaseTypes.EDUCATION);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    return new EducationPhaseDTO(param1,_loc3_);
                                 }
                                 break;
                              }
                              §§push(_loc3_.phaseType);
                           }
                           addr84:
                           if(§§pop() != §§pop())
                           {
                              break;
                           }
                           if(_loc8_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                        §§goto(addr84);
                        §§push(ServerPhaseTypes.RANDOM_REWARD_HARVEST);
                     }
                     return new RandomHarvestPhaseDTO(param1,_loc3_);
                  }
                  continue;
               }
               if(!_loc8_)
               {
                  if(_loc7_)
                  {
                     if(!_loc8_)
                     {
                        §§push(0);
                        if(_loc7_ || Boolean(param1))
                        {
                           _loc5_ = §§pop();
                           if(_loc8_)
                           {
                           }
                           addr260:
                        }
                        addr212:
                        _loc5_ = §§pop();
                        if(!(_loc8_ && ConfigFactory))
                        {
                           addr220:
                           _loc6_ = param2.destructionPhases;
                           while(true)
                           {
                              §§push(§§hasnext(_loc6_,_loc5_));
                           }
                           addr259:
                        }
                        §§goto(addr260);
                     }
                     §§goto(addr261);
                  }
                  _loc6_ = param2.constructionPhases;
                  while(true)
                  {
                     §§push(§§hasnext(_loc6_,_loc5_));
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        if(§§pop())
                        {
                           _loc3_ = §§nextvalue(_loc5_,_loc6_);
                           if(_loc8_)
                           {
                              break;
                           }
                           if(_loc3_.phaseType == ServerPhaseTypes.MYSTERY_CONSTRUCTION)
                           {
                              if(_loc7_ || Boolean(param2))
                              {
                                 return new MysteryBuildingPhaseDTO(param1,_loc3_,_loc4_);
                              }
                           }
                           if(_loc3_.phaseId == param1.pid)
                           {
                              if(!(_loc8_ && Boolean(param2)))
                              {
                                 break;
                              }
                           }
                           continue;
                        }
                        if(_loc8_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr259);
                     }
                  }
                  return new PhaseDTO(param1,_loc3_);
               }
               if(_loc7_)
               {
                  if(_loc7_)
                  {
                     §§goto(addr212);
                     §§push(0);
                  }
                  addr261:
                  return null;
               }
               §§goto(addr220);
            }
            while(true)
            {
               if(§§pop())
               {
                  _loc3_ = §§nextvalue(_loc5_,_loc6_);
                  if(_loc7_ || Boolean(param2))
                  {
                     if(_loc3_.phaseId == param1.pid)
                     {
                        if(_loc7_)
                        {
                           return new PhaseDTO(param1,_loc3_);
                        }
                     }
                  }
                  continue;
               }
               §§goto(addr220);
            }
         }
         return new PhaseDTO(param1,_loc3_);
      }
      
      public static function buildProductionFieldObjectVo(param1:ProductionFieldObjectVo) : ProductionFieldObjectVo
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:ProductionGoodObjectVo = null;
         var _loc2_:Vector.<ProductionGoodObjectVo> = new Vector.<ProductionGoodObjectVo>();
         var _loc3_:PlayerGoodsStockProxy = Facade.getInstance().retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         for each(_loc4_ in param1.configPlayfieldItemVo.activePhases)
         {
            if(_loc4_.phaseType == ServerPhaseTypes.PRODUCTION)
            {
               if(_loc11_)
               {
                  var _loc9_:int = 0;
                  if(_loc11_ || Boolean(param1))
                  {
                     for each(_loc5_ in _loc4_.listEntryOutputs)
                     {
                        if(_loc5_.goodConfig)
                        {
                           _loc6_ = _loc3_.getProductionGoodByGoodConfigIdAndPlayfieldItemConfigId(_loc5_.goodConfig.id,param1.configPlayfieldItemVo.id);
                           if(!_loc12_)
                           {
                              _loc2_.push(_loc6_);
                           }
                        }
                     }
                  }
                  if(_loc12_)
                  {
                     continue;
                  }
               }
               _loc6_.productionTime = _loc4_.durationConfig.duration;
            }
         }
         if(_loc11_ || Boolean(_loc2_))
         {
            param1.produceAbleGoods = _loc2_;
            if(_loc11_)
            {
               param1.productionBuild = true;
            }
         }
         return param1;
      }
      
      public static function buildGoodObjectVo(param1:ConfigGoodDTO) : GoodObjectVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:GoodObjectVo = new GoodObjectVo(param1);
         if(!_loc3_)
         {
            _loc2_.consumer = getConsumerOfGood(param1.id);
            if(_loc4_)
            {
               _loc2_.producer = getProducerOfGood(param1.id);
            }
         }
         return _loc2_;
      }
      
      public static function getProducerOfGood(param1:Number) : Vector.<ConfigPlayfieldItemDTO>
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc4_:ConfigPlayfieldItemDTO = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:ConfigOutputDTO = null;
         var _loc2_:Vector.<ConfigPlayfieldItemDTO> = new Vector.<ConfigPlayfieldItemDTO>();
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc4_ in _loc3_.config.items)
         {
            if(!(_loc14_ && ConfigFactory))
            {
               var _loc9_:int = 0;
               if(!(_loc14_ && Boolean(_loc3_)))
               {
                  for each(_loc5_ in _loc4_.activePhases)
                  {
                     if(_loc5_.phaseType == ServerPhaseTypes.PRODUCTION)
                     {
                        if(_loc13_)
                        {
                           var _loc11_:int = 0;
                           if(!_loc14_)
                           {
                              for each(_loc6_ in _loc5_.listEntryOutputs)
                              {
                                 §§push(_loc6_.goodConfig);
                                 if(_loc13_)
                                 {
                                    if(§§pop())
                                    {
                                       addr155:
                                       if(_loc13_)
                                       {
                                          §§push(_loc6_.goodConfig);
                                       }
                                       _loc2_.push(_loc4_);
                                    }
                                    continue;
                                 }
                                 §§push(§§pop().id == param1);
                                 if(_loc13_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc14_)
                                       {
                                          §§pop();
                                          if(_loc14_)
                                          {
                                             continue;
                                          }
                                          §§push(isDuplicate(_loc4_,_loc2_));
                                          if(_loc13_)
                                          {
                                          }
                                       }
                                       §§push(!§§pop());
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(!(_loc13_ || Boolean(_loc2_)))
                                 {
                                    continue;
                                 }
                                 §§goto(addr155);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      private static function isDuplicate(param1:ConfigPlayfieldItemDTO, param2:Vector.<ConfigPlayfieldItemDTO>) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         var _loc4_:int = 0;
         var _loc5_:* = param2;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(!(_loc7_ && ConfigFactory))
               {
                  §§push(RandomUtilities.isEqual(_loc3_,param1));
                  if(_loc7_)
                  {
                     break;
                  }
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§push(true);
                        break;
                     }
                  }
               }
            }
            return false;
         }
         return §§pop();
      }
      
      public static function getConsumerOfGood(param1:Number) : Vector.<ConfigPlayfieldItemDTO>
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc4_:ConfigPlayfieldItemDTO = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:ConfigNeedDTO = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc8_:ConfigNeedStackDTO = null;
         var _loc2_:Vector.<ConfigPlayfieldItemDTO> = new Vector.<ConfigPlayfieldItemDTO>();
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         loop0:
         for each(_loc4_ in _loc3_.config.items)
         {
            if(_loc15_)
            {
               continue;
            }
            §§push(0);
            if(_loc16_)
            {
               var _loc11_:* = §§pop();
               if(!_loc15_)
               {
                  var _loc12_:* = _loc4_.activePhases;
                  loop1:
                  while(true)
                  {
                     §§push(§§hasnext(_loc12_,_loc11_));
                     if(_loc15_ && ConfigFactory)
                     {
                        break;
                     }
                     if(!§§pop())
                     {
                        if(!(_loc15_ && ConfigFactory))
                        {
                           if(_loc16_ || Boolean(_loc3_))
                           {
                           }
                           addr200:
                           _loc12_ = _loc4_.needShopConfigs;
                           while(true)
                           {
                              §§push(§§hasnext(_loc12_,_loc11_));
                              break loop1;
                           }
                        }
                        addr294:
                        continue loop0;
                        addr293:
                     }
                     _loc5_ = §§nextvalue(_loc11_,_loc12_);
                     if(_loc5_.phaseType == ServerPhaseTypes.PRODUCTION_START)
                     {
                        if(_loc16_)
                        {
                           var _loc13_:int = 0;
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              for each(_loc7_ in _loc5_.listEntryOutputs)
                              {
                                 §§push(_loc7_.goodConfig);
                                 if(_loc16_)
                                 {
                                    if(§§pop())
                                    {
                                       addr135:
                                       if(_loc16_ || ConfigFactory)
                                       {
                                          §§push(_loc7_.goodConfig);
                                       }
                                       §§push(isDuplicate(_loc4_,_loc2_));
                                       if(_loc16_ || Boolean(_loc2_))
                                       {
                                          addr153:
                                          §§push(!§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc16_)
                                          {
                                             _loc2_.push(_loc4_);
                                          }
                                       }
                                    }
                                    continue;
                                 }
                                 §§push(§§pop().id == param1);
                                 if(_loc16_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc15_ && Boolean(_loc3_)))
                                       {
                                          §§pop();
                                          if(!_loc16_)
                                          {
                                             continue;
                                          }
                                          §§goto(addr135);
                                       }
                                    }
                                    §§goto(addr135);
                                 }
                                 §§goto(addr153);
                              }
                           }
                        }
                     }
                  }
                  while(true)
                  {
                     if(§§pop())
                     {
                        _loc6_ = §§nextvalue(_loc11_,_loc12_);
                        if(_loc16_ || ConfigFactory)
                        {
                           _loc13_ = 0;
                           if(_loc16_ || ConfigFactory)
                           {
                              for each(_loc8_ in _loc6_.requiredGoods)
                              {
                                 §§push(_loc8_.configOutout.configId == param1);
                                 if(_loc16_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc16_ || Boolean(param1))
                                       {
                                          §§pop();
                                          addr284:
                                          if(!_loc15_)
                                          {
                                             §§push(isDuplicate(_loc4_,_loc2_));
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                §§push(!§§pop());
                                             }
                                          }
                                          _loc2_.push(_loc4_);
                                          continue;
                                       }
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc15_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr284);
                              }
                           }
                        }
                        continue;
                     }
                     §§goto(addr293);
                  }
               }
               if(_loc15_ && Boolean(_loc2_))
               {
                  continue;
               }
               §§push(0);
            }
            _loc11_ = §§pop();
            if(!_loc15_)
            {
               §§goto(addr200);
            }
            §§goto(addr294);
         }
         return _loc2_;
      }
      
      public static function buildShopFieldObjectVo(param1:ShopFieldObjectVo) : ShopFieldObjectVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:GlobalBalanceProxy = Facade.getInstance().retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
         if(!_loc3_)
         {
            param1.globalMoodModifier = _loc2_.happinessOutputModifier;
         }
         return param1;
      }
      
      public static function buildResidentialFieldObjectVo(param1:ResidentialFieldObjectVo) : ResidentialFieldObjectVo
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc3_:ConfigNeedRequireDTO = null;
         var _loc4_:Vector.<ImprovementVo> = null;
         var _loc5_:ImprovementVo = null;
         var _loc6_:NeedVo = null;
         var _loc7_:Boolean = false;
         var _loc8_:NeedVo = null;
         var _loc9_:ConfigImprovementDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc3_ in param1.configPlayfieldItemVo.needRequireConfigs)
         {
            if(_loc14_ || Boolean(_loc3_))
            {
               if(param1.residentialNeeds == null)
               {
                  if(_loc15_)
                  {
                  }
               }
               addr75:
               _loc6_ = buildNeedVo(_loc3_,_loc2_) as NeedVo;
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  _loc7_ = false;
               }
               for each(_loc8_ in param1.residentialNeeds)
               {
                  if(_loc8_.shopGfxId == _loc6_.shopGfxId)
                  {
                     if(_loc14_ || Boolean(param1))
                     {
                        _loc7_ = true;
                     }
                     break;
                  }
               }
               if(_loc14_ || Boolean(_loc2_))
               {
                  if(_loc7_)
                  {
                     continue;
                  }
                  if(_loc15_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
               param1.residentialNeeds.push(_loc6_);
               continue;
            }
            param1.residentialNeeds = new Vector.<NeedVo>();
            §§goto(addr75);
         }
         _loc4_ = new Vector.<ImprovementVo>();
         if(!_loc15_)
         {
            var _loc10_:int = 0;
            if(!_loc15_)
            {
               for each(_loc5_ in param1.currentImprovements)
               {
                  _loc9_ = _loc2_.config.improvements[_loc5_.dto.configId];
                  if(_loc14_)
                  {
                     _loc4_.push(new ImprovementVo(_loc5_.dto,_loc9_));
                  }
               }
            }
            if(_loc14_ || ConfigFactory)
            {
            }
            §§goto(addr217);
         }
         param1.currentImprovements = _loc4_;
         addr217:
         return param1;
      }
      
      public static function buildNeedVo(param1:ConfigNeedRequireDTO, param2:GameConfigProxy) : NeedVo
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc4_:Number = NaN;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:ConfigOutputDTO = null;
         var _loc3_:Vector.<ConfigPlayfieldItemDTO> = new Vector.<ConfigPlayfieldItemDTO>();
         var _loc10_:* = 0;
         var _loc11_:* = param1.requiredConfigBuildingIds;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc11_,_loc10_));
            if(!_loc12_)
            {
               if(!§§pop())
               {
                  if(_loc13_ || Boolean(param1))
                  {
                     if(_loc13_)
                     {
                        if(_loc13_)
                        {
                           §§push(0);
                           if(_loc13_)
                           {
                              §§push(§§pop());
                              if(_loc13_)
                              {
                                 _loc5_ = §§pop();
                                 addr105:
                                 if(!(_loc12_ && Boolean(param2)))
                                 {
                                    §§push(0);
                                    if(_loc13_)
                                    {
                                       §§push(§§pop());
                                       if(_loc12_ && ConfigFactory)
                                       {
                                       }
                                       addr138:
                                       _loc8_ = §§pop();
                                       if(!_loc12_)
                                       {
                                          §§push(0);
                                       }
                                    }
                                 }
                                 §§push(0);
                                 if(_loc13_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop());
                                    if(_loc13_ || Boolean(param2))
                                    {
                                       _loc7_ = §§pop();
                                       if(!(_loc12_ && Boolean(param1)))
                                       {
                                          §§push(0);
                                          if(_loc12_ && Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr138);
                                 §§push(§§pop());
                              }
                              _loc6_ = §§pop();
                              if(!_loc12_)
                              {
                                 §§goto(addr105);
                              }
                           }
                           _loc10_ = §§pop();
                           if(_loc13_ || Boolean(param1))
                           {
                              _loc11_ = param1.configOutputList;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc11_,_loc10_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr293);
                     }
                     §§goto(addr292);
                  }
                  addr292:
                  addr293:
               }
               _loc4_ = §§nextvalue(_loc10_,_loc11_);
               if(!(_loc12_ && ConfigFactory))
               {
                  _loc3_.push(param2.config.items[_loc4_]);
               }
               continue;
               return new NeedVo(_loc3_,_loc6_,_loc7_,_loc5_,_loc8_);
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               §§goto(addr291);
            }
            else
            {
               _loc9_ = §§nextvalue(_loc10_,_loc11_);
               §§push(_loc9_.type);
               if(!_loc12_)
               {
                  §§push(ServerResConst.RESOURCE_EXPERIENCE);
                  if(_loc13_ || Boolean(param1))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc13_)
                        {
                           §§push(_loc9_.outputAmount);
                           if(_loc13_)
                           {
                              §§push(§§pop());
                              if(!(_loc12_ && Boolean(_loc3_)))
                              {
                                 _loc5_ = §§pop();
                                 if(!(_loc13_ || Boolean(param2)))
                                 {
                                    addr253:
                                    §§push(_loc9_.outputAmount);
                                    if(_loc12_ && ConfigFactory)
                                    {
                                    }
                                    addr288:
                                    _loc8_ = §§pop();
                                    continue;
                                 }
                              }
                              §§push(§§pop());
                              if(_loc13_)
                              {
                                 _loc7_ = §§pop();
                                 if(!_loc12_)
                                 {
                                    continue;
                                 }
                              }
                           }
                           addr287:
                           §§goto(addr288);
                           §§push(§§pop());
                        }
                        continue;
                     }
                     §§push(_loc9_.type);
                     if(!_loc12_)
                     {
                        §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                        if(_loc13_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc13_)
                              {
                                 §§push(_loc9_.outputAmount);
                                 if(_loc13_ || ConfigFactory)
                                 {
                                    §§push(§§pop());
                                    if(_loc13_)
                                    {
                                    }
                                 }
                                 _loc6_ = §§pop();
                                 if(!_loc12_)
                                 {
                                    continue;
                                 }
                              }
                              else
                              {
                                 §§goto(addr253);
                              }
                              §§goto(addr253);
                           }
                           else
                           {
                              §§push(_loc9_.type);
                              if(_loc12_ && Boolean(_loc3_))
                              {
                              }
                           }
                        }
                     }
                     addr278:
                     if(§§pop() != ServerResConst.RESOURCE_EDUCATIONPOINTS)
                     {
                        continue;
                     }
                     if(!_loc13_)
                     {
                        continue;
                     }
                     addr283:
                     §§push(_loc9_.outputAmount);
                     if(_loc13_)
                     {
                        §§goto(addr287);
                     }
                     §§goto(addr253);
                  }
                  addr245:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc13_ || Boolean(param2)))
                     {
                        continue;
                     }
                     §§goto(addr253);
                  }
                  else
                  {
                     §§goto(addr278);
                     §§push(_loc9_.type);
                  }
                  §§goto(addr283);
               }
               §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
               if(_loc13_)
               {
                  §§goto(addr245);
               }
               §§goto(addr278);
            }
         }
      }
      
      public static function buildBoulderVo(param1:Object) : BoulderVo
      {
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:ConfigPlayfieldItemDTO = _loc2_.getConfigPlayfieldItemById(param1.c);
         return new BoulderVo(param1,_loc3_);
      }
      
      public static function buildConfigDTO(param1:ConfigDTO) : ConfigDTO
      {
         var _loc50_:Boolean = false;
         var _loc51_:Boolean = true;
         var _loc3_:ConfigOutputDTO = null;
         var _loc4_:ConfigEventDTO = null;
         var _loc5_:ConfigProfessionalSpecializationDTO = null;
         var _loc6_:Vector.<ConfigTagDTO> = null;
         var _loc7_:ConfigPaymentPackDTO = null;
         var _loc8_:ConfigMasteryBonusDTO = null;
         var _loc9_:ConfigPlayfieldItemDTO = null;
         var _loc10_:ConfigImprovementDTO = null;
         var _loc11_:ConfigImprovementDTO = null;
         var _loc12_:ConfigCityWheelBuffDTO = null;
         var _loc13_:ConfigUserLevelDTO = null;
         var _loc14_:ConfigEventSaleDTO = null;
         var _loc15_:ConfigOutputDTO = null;
         var _loc16_:ConfigTagDTO = null;
         var _loc17_:ConfigOutputDTO = null;
         var _loc18_:ConfigOutputDTO = null;
         var _loc19_:Vector.<ConfigPlayfieldItemDTO> = null;
         var _loc20_:ConfigOutputDTO = null;
         var _loc21_:ConfigOutputDTO = null;
         var _loc22_:ConfigOutputDTO = null;
         var _loc23_:Number = NaN;
         var _loc24_:ConfigPlayfieldItemDTO = null;
         var _loc25_:ConfigMasteryBonusGroupDTO = null;
         var _loc26_:ConfigOutputDTO = null;
         var _loc27_:ConfigPhaseDTO = null;
         var _loc28_:ConfigPhaseDTO = null;
         var _loc29_:ConfigPhaseDTO = null;
         var _loc30_:ConfigNeedRequireDTO = null;
         var _loc31_:ConfigNeedDTO = null;
         var _loc32_:Number = NaN;
         var _loc33_:* = null;
         var _loc34_:* = 0;
         var _loc35_:ConfigOutputDTO = null;
         var _loc36_:ConfigOutputDTO = null;
         var _loc37_:ConfigNeedStackDTO = null;
         var _loc38_:ConfigEffectDTO = null;
         var _loc39_:ConfigOutputDTO = null;
         var _loc40_:ConfigEffectDTO = null;
         var _loc41_:ConfigOutputDTO = null;
         var _loc42_:ConfigOutputDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc43_:* = 0;
         var _loc44_:* = param1.runningEvents;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc44_,_loc43_));
            if(_loc51_)
            {
               if(§§pop())
               {
                  _loc4_ = §§nextvalue(_loc43_,_loc44_);
                  if(_loc4_ is ConfigEventSaleDTO)
                  {
                     _loc14_ = _loc4_ as ConfigEventSaleDTO;
                     if(!_loc50_)
                     {
                        var _loc45_:* = 0;
                        if(_loc51_ || Boolean(param1))
                        {
                           for each(_loc15_ in _loc14_.listOfAffectedResources)
                           {
                              if(_loc51_)
                              {
                                 buildConfigOutputDTO(_loc15_);
                              }
                           }
                        }
                     }
                  }
                  continue;
               }
               if(!_loc50_)
               {
                  if(!(_loc50_ && ConfigFactory))
                  {
                     if(!_loc50_)
                     {
                        §§push(0);
                        if(_loc51_ || Boolean(_loc2_))
                        {
                           _loc43_ = §§pop();
                           if(!(_loc50_ && Boolean(_loc3_)))
                           {
                              §§push(_loc2_.config);
                              if(!(_loc50_ && Boolean(_loc2_)))
                              {
                                 _loc44_ = §§pop().professionalSpecializations;
                                 loop2:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc44_,_loc43_));
                                    if(!_loc50_)
                                    {
                                       if(§§pop())
                                       {
                                          _loc5_ = §§nextvalue(_loc43_,_loc44_);
                                          for each(_loc16_ in _loc2_.config.tags)
                                          {
                                             if(_loc16_.tagId == _loc5_.departmentTagId)
                                             {
                                                if(_loc51_ || Boolean(param1))
                                                {
                                                   _loc5_.department = _loc16_.tagName;
                                                }
                                                break;
                                             }
                                          }
                                          continue;
                                       }
                                       if(_loc51_ || Boolean(_loc3_))
                                       {
                                          if(_loc51_ || Boolean(_loc3_))
                                          {
                                             if(_loc51_)
                                             {
                                                addr2854:
                                                §§push(0);
                                                if(_loc51_ || Boolean(_loc3_))
                                                {
                                                   _loc43_ = §§pop();
                                                   if(_loc51_ || Boolean(_loc2_))
                                                   {
                                                      §§push(_loc2_.config);
                                                   }
                                                }
                                                _loc43_ = §§pop();
                                                if(!(_loc50_ && ConfigFactory))
                                                {
                                                   addr2862:
                                                   _loc44_ = param1.configCityWheelDTO.wheelBuffs;
                                                   loop4:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc44_,_loc43_));
                                                      if(!_loc50_)
                                                      {
                                                         addr2891:
                                                         while(true)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               _loc12_ = §§nextvalue(_loc43_,_loc44_);
                                                               if(_loc12_.specialOutput)
                                                               {
                                                                  if(!(_loc50_ && Boolean(_loc2_)))
                                                                  {
                                                                     buildConfigOutputDTO(_loc12_.specialOutput);
                                                                  }
                                                               }
                                                               continue loop4;
                                                            }
                                                            if(_loc50_)
                                                            {
                                                            }
                                                         }
                                                         addr2891:
                                                      }
                                                      break;
                                                   }
                                                   loop5:
                                                   while(§§pop())
                                                   {
                                                      _loc13_ = §§nextvalue(_loc43_,_loc44_);
                                                      if(_loc51_ || Boolean(param1))
                                                      {
                                                         _loc45_ = 0;
                                                         if(!_loc50_)
                                                         {
                                                            for each(_loc42_ in _loc13_.levelOutputs)
                                                            {
                                                               if(!_loc50_)
                                                               {
                                                                  buildConfigOutputDTO(_loc42_);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         continue loop5;
                                                      }
                                                   }
                                                   §§goto(addr2965);
                                                   addr2964:
                                                }
                                                addr2967:
                                                return fillResidents(_loc2_,param1);
                                                addr2966:
                                             }
                                             addr796:
                                             §§push(0);
                                             if(!_loc50_)
                                             {
                                                _loc43_ = §§pop();
                                                if(!(_loc50_ && ConfigFactory))
                                                {
                                                   _loc44_ = param1.items;
                                                   addr2396:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc44_,_loc43_));
                                                      if(!(_loc50_ && Boolean(_loc2_)))
                                                      {
                                                         break loop2;
                                                      }
                                                      break;
                                                   }
                                                   §§goto(addr2891);
                                                   addr2396:
                                                }
                                                addr2420:
                                                if(_loc51_ || Boolean(_loc3_))
                                                {
                                                   §§push(0);
                                                   if(!(_loc50_ && Boolean(param1)))
                                                   {
                                                      _loc43_ = §§pop();
                                                      if(_loc50_)
                                                      {
                                                      }
                                                      addr2902:
                                                      if(_loc51_)
                                                      {
                                                         addr2905:
                                                         §§push(0);
                                                      }
                                                      §§goto(addr2967);
                                                   }
                                                }
                                             }
                                             §§goto(addr2854);
                                          }
                                          addr2648:
                                          _loc44_ = param1.cityImprovements;
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc44_,_loc43_));
                                             if(!(_loc50_ && ConfigFactory))
                                             {
                                                break loop0;
                                             }
                                             §§goto(addr2891);
                                          }
                                          addr2819:
                                       }
                                       if(!(_loc50_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr2902);
                                       }
                                       §§goto(addr2966);
                                    }
                                    break;
                                 }
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc50_ && Boolean(param1))
                                       {
                                       }
                                       addr2626:
                                       if(_loc50_ && ConfigFactory)
                                       {
                                       }
                                       §§goto(addr2902);
                                    }
                                    else
                                    {
                                       _loc9_ = §§nextvalue(_loc43_,_loc44_);
                                       _loc9_.unlockLevel = _loc2_.config.levels[_loc9_.levelId].level;
                                       if(_loc51_)
                                       {
                                          §§push(0);
                                          if(_loc51_)
                                          {
                                             _loc45_ = §§pop();
                                             if(!(_loc50_ && Boolean(_loc2_)))
                                             {
                                                var _loc46_:* = _loc9_.constructionPhases;
                                                loop8:
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc46_,_loc45_));
                                                   if(!(_loc50_ && Boolean(_loc3_)))
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(!_loc50_)
                                                         {
                                                            if(!_loc50_)
                                                            {
                                                               if(_loc51_ || Boolean(param1))
                                                               {
                                                                  §§push(0);
                                                                  if(_loc51_)
                                                                  {
                                                                     _loc45_ = §§pop();
                                                                     if(!_loc50_)
                                                                     {
                                                                        _loc46_ = _loc9_.destructionPhases;
                                                                        addr1464:
                                                                        §§push(§§hasnext(_loc46_,_loc45_));
                                                                        if(!_loc50_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              _loc28_ = §§nextvalue(_loc45_,_loc46_);
                                                                              if(_loc51_ || Boolean(param1))
                                                                              {
                                                                                 §§push(0);
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    var _loc47_:* = §§pop();
                                                                                    if(!_loc50_)
                                                                                    {
                                                                                       var _loc48_:* = _loc28_.listEntryOutputs;
                                                                                       addr1271:
                                                                                       §§push(§§hasnext(_loc48_,_loc47_));
                                                                                       if(!_loc50_)
                                                                                       {
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(!(_loc50_ && Boolean(_loc3_)))
                                                                                             {
                                                                                                if(_loc50_)
                                                                                                {
                                                                                                }
                                                                                                addr1294:
                                                                                                _loc48_ = _loc28_.listTriggerOutput;
                                                                                                addr1369:
                                                                                                §§push(§§hasnext(_loc48_,_loc47_));
                                                                                                if(!_loc50_)
                                                                                                {
                                                                                                   if(!§§pop())
                                                                                                   {
                                                                                                      if(_loc51_)
                                                                                                      {
                                                                                                         if(!_loc50_)
                                                                                                         {
                                                                                                            if(_loc51_ || Boolean(_loc3_))
                                                                                                            {
                                                                                                            }
                                                                                                            §§goto(addr1464);
                                                                                                         }
                                                                                                         addr1395:
                                                                                                         _loc48_ = _loc28_.instantFinshOutput;
                                                                                                         addr1460:
                                                                                                         §§push(§§hasnext(_loc48_,_loc47_));
                                                                                                      }
                                                                                                   }
                                                                                                   _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                                                   if(_loc51_ || Boolean(_loc3_))
                                                                                                   {
                                                                                                      §§push(_loc3_.type);
                                                                                                      if(_loc51_ || Boolean(_loc3_))
                                                                                                      {
                                                                                                         addr1353:
                                                                                                         §§push(ServerOutputConstants.GOOD);
                                                                                                         if(_loc51_ || ConfigFactory)
                                                                                                         {
                                                                                                            if(§§pop() == §§pop())
                                                                                                            {
                                                                                                               if(_loc51_ || Boolean(param1))
                                                                                                               {
                                                                                                                  _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                                                  if(_loc51_)
                                                                                                                  {
                                                                                                                  }
                                                                                                               }
                                                                                                               §§goto(addr1369);
                                                                                                            }
                                                                                                            §§push(_loc3_.type);
                                                                                                         }
                                                                                                         if(§§pop() == §§pop())
                                                                                                         {
                                                                                                            if(_loc51_ || Boolean(_loc3_))
                                                                                                            {
                                                                                                               _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1369);
                                                                                                      }
                                                                                                      §§goto(addr1353);
                                                                                                      §§push(ServerOutputConstants.RESOURCE);
                                                                                                   }
                                                                                                   §§goto(addr1369);
                                                                                                }
                                                                                             }
                                                                                             addr1463:
                                                                                             §§goto(addr1464);
                                                                                             addr1462:
                                                                                          }
                                                                                          _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                                          if(_loc51_)
                                                                                          {
                                                                                             §§push(_loc3_.type);
                                                                                             if(!_loc50_)
                                                                                             {
                                                                                                addr1260:
                                                                                                §§push(ServerOutputConstants.GOOD);
                                                                                                if(!(_loc50_ && Boolean(_loc2_)))
                                                                                                {
                                                                                                   if(§§pop() == §§pop())
                                                                                                   {
                                                                                                      if(_loc51_ || ConfigFactory)
                                                                                                      {
                                                                                                         _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                                         if(_loc51_)
                                                                                                         {
                                                                                                         }
                                                                                                         addr1263:
                                                                                                         _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                                      }
                                                                                                      §§goto(addr1271);
                                                                                                   }
                                                                                                   §§push(_loc3_.type);
                                                                                                }
                                                                                                if(§§pop() == §§pop())
                                                                                                {
                                                                                                   if(_loc51_)
                                                                                                   {
                                                                                                      §§goto(addr1263);
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr1271);
                                                                                             }
                                                                                             §§goto(addr1260);
                                                                                             §§push(ServerOutputConstants.RESOURCE);
                                                                                          }
                                                                                          §§goto(addr1271);
                                                                                       }
                                                                                       if(!§§pop())
                                                                                       {
                                                                                          §§goto(addr1462);
                                                                                       }
                                                                                       _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                                       if(_loc51_ || Boolean(_loc3_))
                                                                                       {
                                                                                          §§push(_loc3_.type);
                                                                                          if(_loc51_)
                                                                                          {
                                                                                             addr1449:
                                                                                             §§push(ServerOutputConstants.GOOD);
                                                                                             if(!_loc50_)
                                                                                             {
                                                                                                if(§§pop() == §§pop())
                                                                                                {
                                                                                                   if(_loc51_ || Boolean(param1))
                                                                                                   {
                                                                                                      _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                                      if(_loc50_ && Boolean(_loc3_))
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr1460);
                                                                                                   }
                                                                                                }
                                                                                                §§push(_loc3_.type);
                                                                                             }
                                                                                             if(§§pop() == §§pop())
                                                                                             {
                                                                                                if(!_loc50_)
                                                                                                {
                                                                                                   _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1460);
                                                                                          }
                                                                                          §§goto(addr1449);
                                                                                          §§push(ServerOutputConstants.RESOURCE);
                                                                                       }
                                                                                       §§goto(addr1460);
                                                                                    }
                                                                                    if(_loc51_)
                                                                                    {
                                                                                       §§push(0);
                                                                                       if(_loc50_)
                                                                                       {
                                                                                       }
                                                                                       addr1387:
                                                                                       _loc47_ = §§pop();
                                                                                       if(_loc51_ || Boolean(_loc3_))
                                                                                       {
                                                                                          §§goto(addr1395);
                                                                                       }
                                                                                       §§goto(addr1463);
                                                                                    }
                                                                                    §§goto(addr1464);
                                                                                 }
                                                                                 _loc47_ = §§pop();
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    §§goto(addr1294);
                                                                                 }
                                                                                 §§goto(addr1463);
                                                                              }
                                                                              §§goto(addr1387);
                                                                              §§push(0);
                                                                           }
                                                                           if(_loc51_ || Boolean(param1))
                                                                           {
                                                                              if(!(_loc50_ && ConfigFactory))
                                                                              {
                                                                                 if(!(_loc50_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    §§push(0);
                                                                                    if(_loc51_)
                                                                                    {
                                                                                    }
                                                                                    addr2348:
                                                                                    addr2349:
                                                                                    if(§§pop() > 0)
                                                                                    {
                                                                                       if(_loc51_ || Boolean(_loc3_))
                                                                                       {
                                                                                          addr2357:
                                                                                          _loc9_.isUpgrade = true;
                                                                                          if(_loc51_ || Boolean(param1))
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    _loc9_.upgradeLevel = _loc34_;
                                                                                    if(_loc50_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr2396);
                                                                                 }
                                                                                 addr2148:
                                                                                 _loc9_.permissionConfig = _loc2_.config.permissions[_loc9_.permissionConfigId];
                                                                                 if(_loc51_)
                                                                                 {
                                                                                    §§push(0);
                                                                                    if(_loc51_ || Boolean(_loc3_))
                                                                                    {
                                                                                       addr2166:
                                                                                       _loc45_ = §§pop();
                                                                                       if(_loc51_ || Boolean(_loc2_))
                                                                                       {
                                                                                       }
                                                                                       addr2236:
                                                                                       _loc46_ = _loc9_.tags;
                                                                                       addr2290:
                                                                                       if(!_loc50_)
                                                                                       {
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(§§hasnext(_loc46_,_loc45_));
                                                                                             if(_loc50_ && Boolean(_loc2_))
                                                                                             {
                                                                                             }
                                                                                             loop19:
                                                                                             while(true)
                                                                                             {
                                                                                                if(§§pop())
                                                                                                {
                                                                                                   _loc35_ = §§nextvalue(_loc45_,_loc46_);
                                                                                                   _loc35_ = buildConfigOutputDTO(_loc35_);
                                                                                                   while(true)
                                                                                                   {
                                                                                                      continue loop19;
                                                                                                   }
                                                                                                   addr2392:
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr2294:
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          _loc9_.isPremium = true;
                                                                                          addr2293:
                                                                                          while(true)
                                                                                          {
                                                                                             §§goto(addr2294);
                                                                                          }
                                                                                       }
                                                                                       addr2290:
                                                                                    }
                                                                                    addr2337:
                                                                                    §§push(§§pop());
                                                                                    if(!_loc50_)
                                                                                    {
                                                                                       _loc34_ = §§pop();
                                                                                       if(!(_loc50_ && ConfigFactory))
                                                                                       {
                                                                                          §§goto(addr2348);
                                                                                       }
                                                                                       addr2373:
                                                                                       _loc45_ = §§pop();
                                                                                       if(_loc51_)
                                                                                       {
                                                                                       }
                                                                                       addr2395:
                                                                                       §§goto(addr2396);
                                                                                    }
                                                                                    §§goto(addr2349);
                                                                                 }
                                                                              }
                                                                              addr2376:
                                                                              _loc46_ = _loc9_.mysteryOutputPossiblities;
                                                                              §§goto(addr2392);
                                                                           }
                                                                           §§goto(addr2395);
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           if(!§§pop())
                                                                           {
                                                                              if(!(_loc50_ && Boolean(_loc2_)))
                                                                              {
                                                                                 addr2310:
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    addr2313:
                                                                                    if(_loc51_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr2393);
                                                                                 }
                                                                                 §§goto(addr2376);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(§§nextvalue(_loc45_,_loc46_));
                                                                              if(!_loc50_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(!(_loc50_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    _loc33_ = §§pop();
                                                                                    if(_loc51_)
                                                                                    {
                                                                                       §§push(ServerTagConstants.PLAYFIELDITEM_HIGHLIGHT);
                                                                                       if(_loc50_)
                                                                                       {
                                                                                       }
                                                                                       addr2282:
                                                                                       if(§§pop() == §§pop())
                                                                                       {
                                                                                          if(_loc51_ || ConfigFactory)
                                                                                          {
                                                                                             §§goto(addr2290);
                                                                                          }
                                                                                          §§goto(addr2293);
                                                                                       }
                                                                                       §§goto(addr2294);
                                                                                    }
                                                                                 }
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    if(_loc51_)
                                                                                    {
                                                                                       _loc9_.specialHighlighting = true;
                                                                                       if(_loc50_ && Boolean(_loc3_))
                                                                                       {
                                                                                          §§goto(addr2290);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr2293);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(_loc33_);
                                                                                 }
                                                                                 §§goto(addr2294);
                                                                              }
                                                                              §§goto(addr2282);
                                                                              §§push(ServerTagConstants.CLIENT_PLAYFIELDITEM_PREMIUM);
                                                                           }
                                                                           §§goto(addr2393);
                                                                           addr2294:
                                                                        }
                                                                        addr2302:
                                                                     }
                                                                     addr2217:
                                                                     if(_loc51_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc51_)
                                                                        {
                                                                           _loc45_ = §§pop();
                                                                           if(_loc51_ || Boolean(_loc2_))
                                                                           {
                                                                              §§goto(addr2236);
                                                                           }
                                                                           §§goto(addr2376);
                                                                        }
                                                                        §§goto(addr2373);
                                                                     }
                                                                     §§goto(addr2393);
                                                                  }
                                                               }
                                                               §§push(levelOfConfigPlayfieldItem(_loc9_.id,0,param1));
                                                               if(_loc51_ || Boolean(param1))
                                                               {
                                                                  addr2329:
                                                                  §§push(§§pop());
                                                                  if(_loc51_ || Boolean(param1))
                                                                  {
                                                                     §§goto(addr2337);
                                                                  }
                                                               }
                                                               §§goto(addr2373);
                                                            }
                                                            addr2174:
                                                            _loc46_ = _loc9_.tagIds;
                                                            if(_loc51_)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(§§hasnext(_loc46_,_loc45_));
                                                                  if(!_loc50_)
                                                                  {
                                                                     if(!§§pop())
                                                                     {
                                                                        if(!(_loc50_ && Boolean(param1)))
                                                                        {
                                                                           addr2214:
                                                                           if(!_loc50_)
                                                                           {
                                                                              §§goto(addr2217);
                                                                           }
                                                                           §§goto(addr2313);
                                                                        }
                                                                        §§goto(addr2310);
                                                                     }
                                                                     else
                                                                     {
                                                                        _loc32_ = §§nextvalue(_loc45_,_loc46_);
                                                                        if(!(_loc51_ || Boolean(_loc2_)))
                                                                        {
                                                                           continue;
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr2302);
                                                               }
                                                               addr2203:
                                                            }
                                                            while(true)
                                                            {
                                                               _loc9_.tags.push(_loc2_.config.tags[_loc32_].tagName);
                                                               §§goto(addr2203);
                                                            }
                                                         }
                                                         addr2132:
                                                         if(_loc51_ || ConfigFactory)
                                                         {
                                                         }
                                                         §§goto(addr2217);
                                                      }
                                                      else
                                                      {
                                                         _loc27_ = §§nextvalue(_loc45_,_loc46_);
                                                         if(!(_loc51_ || Boolean(_loc3_)))
                                                         {
                                                            continue;
                                                         }
                                                         §§push(0);
                                                         if(_loc51_)
                                                         {
                                                            _loc47_ = §§pop();
                                                            if(!(_loc50_ && Boolean(_loc2_)))
                                                            {
                                                               _loc48_ = _loc27_.listEntryOutputs;
                                                               while(true)
                                                               {
                                                                  §§push(§§hasnext(_loc48_,_loc47_));
                                                                  if(!(_loc50_ && Boolean(_loc2_)))
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                        if(!(_loc50_ && Boolean(param1)))
                                                                        {
                                                                           §§push(_loc3_.type);
                                                                           if(!_loc50_)
                                                                           {
                                                                              §§push(ServerOutputConstants.GOOD);
                                                                              if(!(_loc50_ && ConfigFactory))
                                                                              {
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    if(_loc50_)
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                    if(_loc50_ && Boolean(param1))
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(_loc3_.type);
                                                                                    if(!_loc50_)
                                                                                    {
                                                                                       §§push(ServerOutputConstants.RESOURCE);
                                                                                       if(!_loc50_)
                                                                                       {
                                                                                          if(§§pop() == §§pop())
                                                                                          {
                                                                                             if(!(_loc50_ && Boolean(param1)))
                                                                                             {
                                                                                                _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                                if(_loc51_)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             continue;
                                                                                          }
                                                                                          §§push(_loc3_.type);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr950:
                                                                              if(§§pop() == §§pop())
                                                                              {
                                                                                 if(_loc51_ || Boolean(_loc2_))
                                                                                 {
                                                                                    _loc3_.tagConfig = _loc2_.config.tags[_loc3_.configId];
                                                                                 }
                                                                              }
                                                                              continue;
                                                                           }
                                                                           §§goto(addr950);
                                                                           §§push(ServerOutputConstants.TAG);
                                                                        }
                                                                        continue;
                                                                     }
                                                                     if(!(_loc50_ && ConfigFactory))
                                                                     {
                                                                        if(_loc51_)
                                                                        {
                                                                           if(!(_loc51_ || Boolean(_loc2_)))
                                                                           {
                                                                              continue loop8;
                                                                           }
                                                                           §§push(0);
                                                                           if(!(_loc50_ && Boolean(_loc3_)))
                                                                           {
                                                                              _loc47_ = §§pop();
                                                                              if(_loc51_)
                                                                              {
                                                                              }
                                                                              addr1078:
                                                                              if(_loc50_ && Boolean(param1))
                                                                              {
                                                                                 continue loop8;
                                                                              }
                                                                              §§push(0);
                                                                           }
                                                                        }
                                                                        addr1158:
                                                                        continue loop8;
                                                                     }
                                                                     §§goto(addr1158);
                                                                  }
                                                                  break;
                                                               }
                                                               loop10:
                                                               while(§§pop())
                                                               {
                                                                  _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                  if(!(_loc50_ && Boolean(param1)))
                                                                  {
                                                                     §§push(_loc3_.type);
                                                                     if(!_loc50_)
                                                                     {
                                                                        §§push(ServerOutputConstants.GOOD);
                                                                        if(_loc51_)
                                                                        {
                                                                           addr1155:
                                                                           if(§§pop() == §§pop())
                                                                           {
                                                                              if(_loc50_)
                                                                              {
                                                                              }
                                                                              addr1147:
                                                                              _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc3_.type);
                                                                           }
                                                                           while(true)
                                                                           {
                                                                              continue loop10;
                                                                           }
                                                                           addr1155:
                                                                        }
                                                                        addr1144:
                                                                        if(§§pop() == §§pop())
                                                                        {
                                                                           if(_loc51_)
                                                                           {
                                                                              §§goto(addr1147);
                                                                           }
                                                                        }
                                                                        §§goto(addr1155);
                                                                     }
                                                                     §§goto(addr1144);
                                                                     §§push(ServerOutputConstants.RESOURCE);
                                                                  }
                                                                  _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                  if(_loc50_ && Boolean(_loc2_))
                                                                  {
                                                                     §§goto(addr1147);
                                                                  }
                                                                  §§goto(addr1155);
                                                               }
                                                               §§goto(addr1157);
                                                               addr1156:
                                                            }
                                                            _loc48_ = _loc27_.listTriggerOutput;
                                                            while(true)
                                                            {
                                                               §§push(§§hasnext(_loc48_,_loc47_));
                                                               if(!(_loc50_ && Boolean(param1)))
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     if(_loc51_)
                                                                     {
                                                                        if(_loc51_)
                                                                        {
                                                                           §§goto(addr1078);
                                                                        }
                                                                        addr1095:
                                                                        _loc48_ = _loc27_.instantFinshOutput;
                                                                        §§goto(addr1155);
                                                                     }
                                                                     §§goto(addr1157);
                                                                  }
                                                                  else
                                                                  {
                                                                     _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                     if(_loc50_ && Boolean(_loc2_))
                                                                     {
                                                                        continue;
                                                                     }
                                                                     §§push(_loc3_.type);
                                                                     if(!_loc50_)
                                                                     {
                                                                        §§push(ServerOutputConstants.GOOD);
                                                                        if(_loc51_)
                                                                        {
                                                                           if(§§pop() == §§pop())
                                                                           {
                                                                              if(!_loc50_)
                                                                              {
                                                                                 _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                 if(_loc51_ || Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              continue;
                                                                           }
                                                                           §§push(_loc3_.type);
                                                                        }
                                                                        addr1053:
                                                                        if(§§pop() == §§pop())
                                                                        {
                                                                           if(!_loc50_)
                                                                           {
                                                                              _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                           }
                                                                        }
                                                                        continue;
                                                                     }
                                                                     §§goto(addr1053);
                                                                     §§push(ServerOutputConstants.RESOURCE);
                                                                  }
                                                               }
                                                               §§goto(addr1156);
                                                            }
                                                         }
                                                         _loc47_ = §§pop();
                                                         if(!(_loc50_ && Boolean(param1)))
                                                         {
                                                            §§goto(addr1095);
                                                         }
                                                         §§goto(addr1158);
                                                      }
                                                   }
                                                   break;
                                                }
                                                loop13:
                                                while(true)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc51_)
                                                      {
                                                         if(_loc51_ || Boolean(_loc2_))
                                                         {
                                                            if(_loc51_)
                                                            {
                                                               addr2048:
                                                               §§push(0);
                                                               if(!_loc50_)
                                                               {
                                                                  addr2051:
                                                                  _loc45_ = §§pop();
                                                                  if(_loc51_)
                                                                  {
                                                                     addr2054:
                                                                     _loc46_ = _loc9_.needShopConfigs;
                                                                     loop15:
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc46_,_loc45_));
                                                                        if(_loc51_)
                                                                        {
                                                                           addr2124:
                                                                           while(true)
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 _loc31_ = §§nextvalue(_loc45_,_loc46_);
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    _loc47_ = 0;
                                                                                    if(_loc51_ || ConfigFactory)
                                                                                    {
                                                                                       for each(_loc37_ in _loc31_.requiredGoods)
                                                                                       {
                                                                                          §§push(_loc37_.configOutout);
                                                                                          if(_loc51_ || ConfigFactory)
                                                                                          {
                                                                                             if(§§pop().type != ServerOutputConstants.GOOD)
                                                                                             {
                                                                                                continue;
                                                                                             }
                                                                                             if(_loc50_ && Boolean(_loc3_))
                                                                                             {
                                                                                                continue;
                                                                                             }
                                                                                             §§push(_loc37_.configOutout);
                                                                                          }
                                                                                          §§pop().goodConfig = _loc2_.config.goods[_loc37_.configOutout.configId];
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 continue loop15;
                                                                              }
                                                                              if(!(_loc50_ && ConfigFactory))
                                                                              {
                                                                                 §§goto(addr2132);
                                                                              }
                                                                              §§goto(addr2310);
                                                                           }
                                                                           addr2124:
                                                                        }
                                                                        break;
                                                                     }
                                                                     §§goto(addr1464);
                                                                  }
                                                                  §§goto(addr2217);
                                                               }
                                                               §§goto(addr2329);
                                                            }
                                                            §§goto(addr2348);
                                                         }
                                                         §§goto(addr2393);
                                                      }
                                                      §§goto(addr2214);
                                                   }
                                                   else
                                                   {
                                                      _loc30_ = §§nextvalue(_loc45_,_loc46_);
                                                      if(!_loc50_)
                                                      {
                                                         _loc47_ = 0;
                                                         if(!_loc50_)
                                                         {
                                                            for each(_loc36_ in _loc30_.configOutputList)
                                                            {
                                                               if(_loc36_.type == ServerOutputConstants.RESOURCE)
                                                               {
                                                                  if(!_loc50_)
                                                                  {
                                                                     _loc36_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§hasnext(_loc46_,_loc45_));
                                                         if(_loc50_ && Boolean(_loc2_))
                                                         {
                                                            break loop13;
                                                         }
                                                         continue loop13;
                                                      }
                                                      addr2026:
                                                   }
                                                }
                                                §§goto(addr2393);
                                             }
                                             if(!(_loc50_ && ConfigFactory))
                                             {
                                                §§goto(addr2148);
                                             }
                                             §§goto(addr2357);
                                          }
                                          _loc45_ = §§pop();
                                          if(_loc51_ || Boolean(param1))
                                          {
                                             _loc46_ = _loc9_.activePhases;
                                             loop25:
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc46_,_loc45_));
                                                if(_loc51_ || Boolean(_loc2_))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!_loc50_)
                                                      {
                                                         if(!(_loc50_ && Boolean(_loc3_)))
                                                         {
                                                            if(_loc51_ || Boolean(_loc3_))
                                                            {
                                                               §§push(0);
                                                               if(_loc51_ || ConfigFactory)
                                                               {
                                                                  _loc45_ = §§pop();
                                                                  if(!(_loc50_ && Boolean(_loc2_)))
                                                                  {
                                                                     _loc46_ = _loc9_.globalBuffs;
                                                                     §§push(§§hasnext(_loc46_,_loc45_));
                                                                     if(!_loc50_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     §§goto(addr2124);
                                                                  }
                                                                  §§goto(addr2174);
                                                               }
                                                               §§goto(addr2166);
                                                            }
                                                            addr1968:
                                                            §§push(0);
                                                            if(_loc51_ || ConfigFactory)
                                                            {
                                                               _loc45_ = §§pop();
                                                               if(_loc51_)
                                                               {
                                                                  _loc46_ = _loc9_.needRequireConfigs;
                                                                  §§goto(addr2026);
                                                               }
                                                            }
                                                            §§goto(addr2051);
                                                         }
                                                      }
                                                      addr1952:
                                                      if(!(_loc50_ && Boolean(_loc2_)))
                                                      {
                                                         if(_loc51_ || Boolean(_loc3_))
                                                         {
                                                            §§goto(addr1968);
                                                         }
                                                         §§goto(addr2048);
                                                      }
                                                      §§goto(addr2054);
                                                   }
                                                   else
                                                   {
                                                      _loc29_ = §§nextvalue(_loc45_,_loc46_);
                                                      if(!(_loc51_ || Boolean(param1)))
                                                      {
                                                         continue;
                                                      }
                                                      §§push(0);
                                                      if(_loc51_)
                                                      {
                                                         _loc47_ = §§pop();
                                                         if(!(_loc50_ && Boolean(_loc3_)))
                                                         {
                                                            _loc48_ = _loc29_.listEntryOutputs;
                                                            loop26:
                                                            while(true)
                                                            {
                                                               §§push(§§hasnext(_loc48_,_loc47_));
                                                               if(!(_loc50_ && Boolean(_loc2_)))
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                     if(_loc51_)
                                                                     {
                                                                        §§push(_loc3_.type);
                                                                        if(_loc51_)
                                                                        {
                                                                           §§push(ServerOutputConstants.GOOD);
                                                                           if(!_loc50_)
                                                                           {
                                                                              if(§§pop() != §§pop())
                                                                              {
                                                                                 §§push(_loc3_.type);
                                                                                 if(_loc50_ && Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                                 addr1612:
                                                                                 if(§§pop() == ServerOutputConstants.TAG)
                                                                                 {
                                                                                    if(!(_loc50_ && ConfigFactory))
                                                                                    {
                                                                                       _loc3_.tagConfig = _loc2_.config.tags[_loc3_.configId];
                                                                                    }
                                                                                 }
                                                                                 continue;
                                                                              }
                                                                              if(!(_loc50_ && Boolean(_loc2_)))
                                                                              {
                                                                                 _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                 if(!(_loc51_ || ConfigFactory))
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                              }
                                                                              addr1609:
                                                                              continue;
                                                                           }
                                                                           addr1596:
                                                                           if(§§pop() == §§pop())
                                                                           {
                                                                              if(_loc51_)
                                                                              {
                                                                                 _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                 if(!_loc51_)
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                              }
                                                                              §§goto(addr1609);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr1612);
                                                                              §§push(_loc3_.type);
                                                                           }
                                                                        }
                                                                        §§push(ServerOutputConstants.RESOURCE);
                                                                        if(!_loc50_)
                                                                        {
                                                                           §§goto(addr1596);
                                                                        }
                                                                        §§goto(addr1612);
                                                                     }
                                                                     continue;
                                                                  }
                                                                  if(!(_loc50_ && Boolean(_loc3_)))
                                                                  {
                                                                     if(!_loc50_)
                                                                     {
                                                                        if(_loc50_)
                                                                        {
                                                                           continue loop25;
                                                                        }
                                                                        §§push(0);
                                                                        if(!(_loc50_ && Boolean(_loc3_)))
                                                                        {
                                                                           _loc47_ = §§pop();
                                                                           if(!_loc50_)
                                                                           {
                                                                              _loc48_ = _loc29_.listTriggerOutput;
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§hasnext(_loc48_,_loc47_));
                                                                                 if(!(_loc50_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                                                       if(!(_loc50_ && Boolean(param1)))
                                                                                       {
                                                                                          §§push(_loc3_.type);
                                                                                          if(!(_loc50_ && Boolean(_loc3_)))
                                                                                          {
                                                                                             §§push(ServerOutputConstants.GOOD);
                                                                                             if(!_loc50_)
                                                                                             {
                                                                                                if(§§pop() == §§pop())
                                                                                                {
                                                                                                   if(!(_loc50_ && Boolean(param1)))
                                                                                                   {
                                                                                                      _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                                                      if(_loc51_ || Boolean(_loc3_))
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                   continue;
                                                                                                }
                                                                                                §§push(_loc3_.type);
                                                                                             }
                                                                                             addr1722:
                                                                                             if(§§pop() != §§pop())
                                                                                             {
                                                                                                continue;
                                                                                             }
                                                                                             if(_loc50_ && Boolean(_loc2_))
                                                                                             {
                                                                                                continue;
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1722);
                                                                                          §§push(ServerOutputConstants.RESOURCE);
                                                                                       }
                                                                                       _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                                       continue;
                                                                                    }
                                                                                    if(_loc51_ || ConfigFactory)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 break loop26;
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     addr1769:
                                                                     _loc48_ = _loc29_.instantFinshOutput;
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc48_,_loc47_));
                                                                        break loop26;
                                                                     }
                                                                  }
                                                                  if(!(_loc50_ && Boolean(param1)))
                                                                  {
                                                                     if(_loc50_)
                                                                     {
                                                                        continue loop25;
                                                                     }
                                                                     §§push(0);
                                                                  }
                                                                  §§goto(addr1769);
                                                               }
                                                               break;
                                                            }
                                                            while(§§pop())
                                                            {
                                                               _loc3_ = §§nextvalue(_loc47_,_loc48_);
                                                               if(_loc51_ || Boolean(_loc2_))
                                                               {
                                                                  §§push(_loc3_.type);
                                                                  if(!(_loc50_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(ServerOutputConstants.GOOD);
                                                                     if(_loc51_)
                                                                     {
                                                                        if(§§pop() == §§pop())
                                                                        {
                                                                           if(_loc50_)
                                                                           {
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(_loc3_.type);
                                                                        }
                                                                        addr1826:
                                                                        _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                                        continue;
                                                                     }
                                                                     addr1818:
                                                                     if(§§pop() != §§pop())
                                                                     {
                                                                        continue;
                                                                     }
                                                                     if(!(_loc51_ || Boolean(_loc2_)))
                                                                     {
                                                                        continue;
                                                                     }
                                                                     §§goto(addr1826);
                                                                  }
                                                                  §§goto(addr1818);
                                                                  §§push(ServerOutputConstants.RESOURCE);
                                                               }
                                                               _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                               if(_loc51_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr1836);
                                                         }
                                                         addr1837:
                                                         continue;
                                                      }
                                                      _loc47_ = §§pop();
                                                      if(_loc51_)
                                                      {
                                                         §§goto(addr1769);
                                                      }
                                                      §§goto(addr1837);
                                                   }
                                                }
                                                break;
                                             }
                                             do
                                             {
                                                if(§§pop())
                                                {
                                                   _loc3_ = §§nextvalue(_loc45_,_loc46_);
                                                   if(!(_loc50_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc3_.type);
                                                      if(!_loc50_)
                                                      {
                                                         §§push(ServerOutputConstants.GOOD);
                                                         if(_loc51_ || Boolean(_loc2_))
                                                         {
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(_loc51_)
                                                               {
                                                                  _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
                                                                  if(!_loc51_)
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc3_.type);
                                                            }
                                                            addr1933:
                                                            _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                                                            continue;
                                                         }
                                                         addr1930:
                                                         if(§§pop() != §§pop())
                                                         {
                                                            continue;
                                                         }
                                                         if(_loc50_)
                                                         {
                                                            continue;
                                                         }
                                                         §§goto(addr1933);
                                                      }
                                                      §§goto(addr1930);
                                                      §§push(ServerOutputConstants.RESOURCE);
                                                   }
                                                   continue;
                                                }
                                                if(!(_loc50_ && Boolean(param1)))
                                                {
                                                   §§goto(addr1952);
                                                }
                                                §§goto(addr2310);
                                             }
                                             while(§§push(§§hasnext(_loc46_,_loc45_)), !_loc50_);
                                             
                                             §§goto(addr2124);
                                          }
                                          §§goto(addr2313);
                                       }
                                       §§goto(addr2373);
                                       §§push(0);
                                    }
                                    §§goto(addr2891);
                                 }
                              }
                              _loc44_ = §§pop().paymentPacks;
                              loop38:
                              while(true)
                              {
                                 §§push(§§hasnext(_loc44_,_loc43_));
                                 if(!_loc50_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc51_ || Boolean(_loc3_))
                                       {
                                          if(_loc51_)
                                          {
                                             if(_loc51_)
                                             {
                                                §§push(0);
                                                if(!(_loc50_ && Boolean(_loc2_)))
                                                {
                                                   _loc43_ = §§pop();
                                                   if(_loc51_)
                                                   {
                                                      _loc44_ = param1.masteryBoni;
                                                      addr769:
                                                      §§push(§§hasnext(_loc44_,_loc43_));
                                                      if(!(_loc50_ && ConfigFactory))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            _loc8_ = §§nextvalue(_loc43_,_loc44_);
                                                            if(_loc51_ || Boolean(_loc2_))
                                                            {
                                                               _loc45_ = 0;
                                                               if(!(_loc50_ && Boolean(_loc2_)))
                                                               {
                                                                  _loc46_ = _loc8_.buffs;
                                                                  addr765:
                                                                  for each(_loc25_ in _loc46_)
                                                                  {
                                                                     if(_loc51_ || Boolean(param1))
                                                                     {
                                                                        _loc47_ = 0;
                                                                        if(!(_loc50_ && Boolean(_loc2_)))
                                                                        {
                                                                           _loc48_ = _loc25_.configOutputs;
                                                                           addr761:
                                                                           for each(_loc26_ in _loc48_)
                                                                           {
                                                                              _loc26_ = buildConfigOutputDTO(_loc26_);
                                                                              §§goto(addr761);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr765);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr769);
                                                         }
                                                         if(_loc51_)
                                                         {
                                                         }
                                                         addr2835:
                                                         if(!_loc50_)
                                                         {
                                                            addr2838:
                                                            if(_loc50_ && Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr2905);
                                                         }
                                                      }
                                                      §§goto(addr2964);
                                                   }
                                                   §§goto(addr2902);
                                                }
                                                §§goto(addr2854);
                                             }
                                             §§goto(addr796);
                                          }
                                          §§goto(addr2862);
                                       }
                                       if(_loc51_ || Boolean(_loc3_))
                                       {
                                          if(!(_loc50_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr796);
                                          }
                                       }
                                       §§goto(addr2854);
                                    }
                                    else
                                    {
                                       _loc7_ = §§nextvalue(_loc43_,_loc44_);
                                       if(_loc51_ || Boolean(_loc2_))
                                       {
                                          §§push(0);
                                          if(!(_loc50_ && Boolean(param1)))
                                          {
                                             _loc45_ = §§pop();
                                             if(_loc51_)
                                             {
                                                _loc46_ = _loc7_.resources;
                                                loop39:
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc46_,_loc45_));
                                                   if(_loc51_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         continue;
                                                      }
                                                      if(_loc51_ || Boolean(param1))
                                                      {
                                                         if(!_loc50_)
                                                         {
                                                            if(!(_loc50_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(0);
                                                               if(_loc51_)
                                                               {
                                                                  _loc45_ = §§pop();
                                                                  if(!(_loc50_ && Boolean(param1)))
                                                                  {
                                                                     _loc46_ = _loc7_.goods;
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc46_,_loc45_));
                                                                        if(_loc51_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              continue;
                                                                           }
                                                                           if(_loc51_ || Boolean(param1))
                                                                           {
                                                                              if(!(_loc50_ && Boolean(param1)))
                                                                              {
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    §§push(0);
                                                                                    if(_loc51_ || Boolean(param1))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr587:
                                                                              _loc46_ = _loc7_.improvements;
                                                                              loop41:
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§hasnext(_loc46_,_loc45_));
                                                                                 addr607:
                                                                                 while(true)
                                                                                 {
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       break loop41;
                                                                                    }
                                                                                    _loc22_ = §§nextvalue(_loc45_,_loc46_);
                                                                                    _loc22_.improvementConfig = _loc2_.config.improvements[_loc22_.configId];
                                                                                    continue loop41;
                                                                                 }
                                                                              }
                                                                              addr610:
                                                                              _loc6_ = new Vector.<ConfigTagDTO>();
                                                                              if(!_loc50_)
                                                                              {
                                                                                 _loc45_ = 0;
                                                                                 if(!_loc50_)
                                                                                 {
                                                                                    _loc46_ = _loc7_.tagIds;
                                                                                    if(_loc51_)
                                                                                    {
                                                                                       for each(_loc23_ in _loc46_)
                                                                                       {
                                                                                          if(_loc50_ && Boolean(_loc2_))
                                                                                          {
                                                                                             continue;
                                                                                          }
                                                                                       }
                                                                                       addr649:
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       _loc6_.push(_loc2_.config.tags[_loc23_]);
                                                                                       §§goto(addr649);
                                                                                    }
                                                                                 }
                                                                                 if(!(_loc51_ || Boolean(_loc2_)))
                                                                                 {
                                                                                    continue loop38;
                                                                                 }
                                                                              }
                                                                              _loc7_.configTags = _loc6_;
                                                                              continue loop38;
                                                                              addr608:
                                                                              addr609:
                                                                           }
                                                                        }
                                                                        break loop39;
                                                                        _loc18_ = §§nextvalue(_loc45_,_loc46_);
                                                                        _loc18_.goodConfig = _loc2_.config.goods[_loc18_.configId];
                                                                     }
                                                                  }
                                                               }
                                                               addr519:
                                                               _loc45_ = §§pop();
                                                               if(!(_loc50_ && Boolean(_loc2_)))
                                                               {
                                                                  addr527:
                                                                  _loc46_ = _loc7_.assists;
                                                                  while(true)
                                                                  {
                                                                     §§push(§§hasnext(_loc46_,_loc45_));
                                                                     if(!(_loc50_ && Boolean(_loc2_)))
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           continue;
                                                                        }
                                                                        if(_loc51_ || Boolean(_loc2_))
                                                                        {
                                                                           if(_loc51_ || Boolean(param1))
                                                                           {
                                                                           }
                                                                           §§goto(addr587);
                                                                        }
                                                                        §§goto(addr608);
                                                                     }
                                                                     §§goto(addr607);
                                                                     _loc21_ = §§nextvalue(_loc45_,_loc46_);
                                                                     _loc21_.assistConfig = _loc2_.config.assists[_loc21_.configId];
                                                                  }
                                                               }
                                                               §§goto(addr609);
                                                            }
                                                            addr579:
                                                            _loc45_ = 0;
                                                            addr578:
                                                            if(_loc50_ && Boolean(_loc2_))
                                                            {
                                                            }
                                                            §§goto(addr587);
                                                         }
                                                         if(_loc51_ || ConfigFactory)
                                                         {
                                                            §§goto(addr578);
                                                         }
                                                         §§goto(addr610);
                                                      }
                                                      if(_loc51_ || Boolean(_loc2_))
                                                      {
                                                         if(_loc50_)
                                                         {
                                                         }
                                                         §§goto(addr587);
                                                      }
                                                      §§goto(addr527);
                                                   }
                                                   break;
                                                   _loc17_ = §§nextvalue(_loc45_,_loc46_);
                                                   _loc17_.resourceConfig = _loc2_.config.resources[_loc17_.configId];
                                                }
                                                loop44:
                                                while(true)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!_loc50_)
                                                      {
                                                         §§goto(addr500);
                                                      }
                                                      §§goto(addr587);
                                                   }
                                                   else
                                                   {
                                                      _loc20_ = §§nextvalue(_loc45_,_loc46_);
                                                      _loc19_ = _loc2_.getConfigPlayfieldItemsByPermissionId(_loc20_.configId);
                                                      for each(_loc24_ in _loc19_)
                                                      {
                                                         if(!_loc24_.isUpgrade)
                                                         {
                                                            if(_loc51_)
                                                            {
                                                               _loc20_.playfieldItemConfig = _loc24_;
                                                            }
                                                            break;
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§hasnext(_loc46_,_loc45_));
                                                         if(!_loc51_)
                                                         {
                                                            break loop44;
                                                         }
                                                         continue loop44;
                                                      }
                                                      addr494:
                                                   }
                                                }
                                                §§goto(addr607);
                                             }
                                             addr452:
                                             _loc46_ = _loc7_.permissions;
                                             §§goto(addr494);
                                          }
                                          _loc45_ = §§pop();
                                          if(_loc51_)
                                          {
                                             §§goto(addr452);
                                          }
                                          §§goto(addr587);
                                       }
                                       §§push(0);
                                       if(!(_loc50_ && Boolean(_loc3_)))
                                       {
                                          §§goto(addr519);
                                       }
                                       §§goto(addr579);
                                    }
                                 }
                                 break;
                              }
                              loop49:
                              while(true)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc51_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr2626);
                                    }
                                    §§goto(addr2965);
                                 }
                                 else
                                 {
                                    _loc10_ = §§nextvalue(_loc43_,_loc44_);
                                    if(!_loc50_)
                                    {
                                       _loc45_ = 0;
                                       if(!(_loc50_ && ConfigFactory))
                                       {
                                          for each(_loc38_ in _loc10_.effects)
                                          {
                                             if(_loc51_)
                                             {
                                                _loc47_ = 0;
                                                if(_loc51_)
                                                {
                                                   for each(_loc39_ in _loc38_.targetOutputList)
                                                   {
                                                      if(_loc50_)
                                                      {
                                                         continue;
                                                      }
                                                      var _loc49_:* = _loc39_.type;
                                                      if(!_loc50_)
                                                      {
                                                         §§push(ServerOutputConstants.GOOD);
                                                         if(_loc51_ || Boolean(param1))
                                                         {
                                                            §§push(_loc49_);
                                                            if(_loc51_)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(_loc51_ || Boolean(param1))
                                                                  {
                                                                     §§push(0);
                                                                     if(_loc50_)
                                                                     {
                                                                        addr2600:
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(ServerOutputConstants.RESOURCE);
                                                                  if(_loc51_)
                                                                  {
                                                                     §§push(_loc49_);
                                                                     if(_loc51_ || Boolean(_loc2_))
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc51_)
                                                                           {
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerOutputConstants.TAG);
                                                                        }
                                                                        addr2592:
                                                                        §§push(2);
                                                                        if(_loc51_ || Boolean(param1))
                                                                        {
                                                                           §§goto(addr2600);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               addr2605:
                                                               switch(§§pop())
                                                               {
                                                                  case 0:
                                                                     _loc39_.goodConfig = _loc2_.config.goods[_loc39_.configId];
                                                                     if(_loc51_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                     continue;
                                                                  case 1:
                                                                     _loc39_.resourceConfig = _loc2_.config.resources[_loc39_.configId];
                                                                     if(!_loc51_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     continue;
                                                                  case 2:
                                                                     _loc39_.tagConfig = _loc2_.config.tags[_loc39_.configId];
                                                                     if(!(_loc50_ && ConfigFactory))
                                                                     {
                                                                        break;
                                                                     }
                                                                     continue;
                                                                  default:
                                                                     continue;
                                                               }
                                                               continue;
                                                            }
                                                            addr2591:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               §§goto(addr2592);
                                                            }
                                                            else
                                                            {
                                                               §§push(3);
                                                            }
                                                            §§goto(addr2605);
                                                         }
                                                         §§goto(addr2591);
                                                         §§push(_loc49_);
                                                      }
                                                      §§push(1);
                                                      if(_loc50_)
                                                      {
                                                      }
                                                      §§goto(addr2605);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc44_,_loc43_));
                                       if(!_loc50_)
                                       {
                                          continue loop49;
                                       }
                                    }
                                    addr2615:
                                 }
                                 §§goto(addr2862);
                              }
                           }
                           if(_loc51_)
                           {
                              §§push(0);
                              if(!_loc50_)
                              {
                                 _loc43_ = §§pop();
                                 if(!(_loc50_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr2648);
                                 }
                              }
                           }
                           §§goto(addr2854);
                        }
                        addr2906:
                        _loc43_ = §§pop();
                        if(_loc51_ || Boolean(param1))
                        {
                           _loc44_ = param1.levels;
                           §§goto(addr2963);
                        }
                        §§goto(addr2854);
                     }
                     §§push(0);
                     if(!(_loc50_ && ConfigFactory))
                     {
                        §§goto(addr2854);
                     }
                     §§goto(addr2906);
                  }
                  _loc44_ = param1.improvements;
                  §§goto(addr2615);
               }
               if(_loc51_ || Boolean(_loc3_))
               {
                  §§goto(addr2420);
               }
               §§goto(addr2838);
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(!(_loc50_ && Boolean(param1)))
               {
                  §§goto(addr2835);
               }
               §§goto(addr2965);
            }
            else
            {
               _loc11_ = §§nextvalue(_loc43_,_loc44_);
               if(!_loc50_)
               {
                  _loc45_ = 0;
                  if(!_loc50_)
                  {
                     for each(_loc40_ in _loc11_.effects)
                     {
                        if(_loc51_ || ConfigFactory)
                        {
                           _loc47_ = 0;
                           if(!(_loc50_ && ConfigFactory))
                           {
                              for each(_loc41_ in _loc40_.targetOutputList)
                              {
                                 if(!(_loc50_ && Boolean(_loc3_)))
                                 {
                                    _loc49_ = _loc41_.type;
                                    if(_loc51_)
                                    {
                                       §§push(ServerOutputConstants.GOOD);
                                       if(!_loc50_)
                                       {
                                          §§push(_loc49_);
                                          if(!_loc50_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc50_)
                                                {
                                                }
                                                addr2809:
                                                switch(§§pop())
                                                {
                                                   case 0:
                                                      _loc41_.goodConfig = _loc2_.config.goods[_loc41_.configId];
                                                      if(_loc51_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      break;
                                                   case 1:
                                                      _loc41_.resourceConfig = _loc2_.config.resources[_loc41_.configId];
                                                      if(_loc50_)
                                                      {
                                                      }
                                                      break;
                                                   case 2:
                                                      _loc41_.tagConfig = _loc2_.config.tags[_loc41_.configId];
                                                      if(_loc51_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      break;
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerOutputConstants.RESOURCE);
                                                if(_loc51_)
                                                {
                                                }
                                                addr2799:
                                                if(§§pop() !== _loc49_)
                                                {
                                                   §§push(3);
                                                }
                                                §§goto(addr2809);
                                             }
                                             addr2801:
                                             §§push(2);
                                             if(_loc50_)
                                             {
                                             }
                                             §§goto(addr2809);
                                          }
                                          addr2785:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc51_ || ConfigFactory)
                                             {
                                                §§push(1);
                                                if(_loc51_)
                                                {
                                                   addr2796:
                                                }
                                             }
                                             §§goto(addr2809);
                                          }
                                          else
                                          {
                                             §§goto(addr2799);
                                             §§push(ServerOutputConstants.TAG);
                                          }
                                          §§goto(addr2801);
                                       }
                                       §§push(_loc49_);
                                       if(!_loc50_)
                                       {
                                          §§goto(addr2785);
                                       }
                                       §§goto(addr2799);
                                    }
                                    §§push(0);
                                    if(!_loc51_)
                                    {
                                       §§goto(addr2796);
                                    }
                                    §§goto(addr2809);
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr2819);
            }
         }
      }
      
      private static function levelOfConfigPlayfieldItem(param1:int, param2:int, param3:ConfigDTO) : int
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConfigPlayfieldItemDTO = null;
         var _loc5_:int = 0;
         var _loc6_:* = param3.items;
         while(true)
         {
            for each(_loc4_ in _loc6_)
            {
               if(_loc8_)
               {
                  §§push(param1);
                  if(_loc8_ || ConfigFactory)
                  {
                     if(§§pop() != _loc4_.nextConfigId)
                     {
                        continue;
                     }
                     if(_loc8_ || ConfigFactory)
                     {
                        §§push(_loc4_.upgradeLevel);
                        if(_loc7_ && Boolean(param3))
                        {
                        }
                        §§goto(addr120);
                     }
                     addr112:
                     addr120:
                     return §§pop();
                     §§push(levelOfConfigPlayfieldItem(_loc4_.id,param2 + 1,param3));
                  }
                  §§push(-1);
                  if(_loc8_ || Boolean(param1))
                  {
                     if(§§pop() != §§pop())
                     {
                        if(_loc8_ || Boolean(param3))
                        {
                           break;
                        }
                        continue;
                     }
                     §§goto(addr112);
                  }
                  §§goto(addr92);
               }
               break;
            }
            return param2;
         }
         §§push(param2);
         if(!(_loc7_ && Boolean(param1)))
         {
            addr92:
            §§push(§§pop() + §§pop());
            if(_loc8_)
            {
               §§push(§§pop() + 1);
            }
            return §§pop();
            §§push(_loc4_.upgradeLevel);
         }
         else
         {
            §§goto(addr120);
         }
      }
      
      private static function fillResidents(param1:GameConfigProxy, param2:ConfigDTO) : ConfigDTO
      {
         var _loc22_:Boolean = false;
         var _loc23_:Boolean = true;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         var _loc4_:Vector.<ResidentVo> = null;
         var _loc5_:Vector.<ConfigPlayfieldItemDTO> = null;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:ConfigResourceDTO = null;
         var _loc10_:ResidentVo = null;
         var _loc11_:ConfigPlayfieldItemDTO = null;
         var _loc12_:ConfigPhaseDTO = null;
         var _loc13_:ConfigPhaseDTO = null;
         var _loc14_:ResidentVo = null;
         var _loc15_:ConfigPlayfieldItemDTO = null;
         loop0:
         for each(_loc11_ in param2.items)
         {
            if(_loc11_.maxResidents <= 0)
            {
               continue;
            }
            if(_loc23_ || Boolean(_loc3_))
            {
               if(_loc11_.isUpgrade)
               {
                  continue;
               }
               if(_loc23_ || ConfigFactory)
               {
               }
               addr89:
               _loc4_ = new Vector.<ResidentVo>();
               _loc5_ = new Vector.<ConfigPlayfieldItemDTO>();
               _loc5_.push(_loc11_);
               if(_loc23_ || Boolean(param1))
               {
                  §§push(1);
                  if(!(_loc22_ && ConfigFactory))
                  {
                     _loc6_ = §§pop();
                     if(_loc22_ && ConfigFactory)
                     {
                     }
                     addr210:
                     _loc3_ = param1.getConfigPlayfieldItemById(_loc11_.nextConfigId);
                     if(!_loc22_)
                     {
                        loop1:
                        while(true)
                        {
                           if(!_loc3_)
                           {
                              if(_loc23_)
                              {
                              }
                              addr363:
                              if(_loc4_.length <= 0)
                              {
                                 continue loop0;
                              }
                           }
                           addr369:
                           _loc5_.push(_loc3_);
                           if(_loc23_)
                           {
                              _loc6_++;
                              if(_loc22_)
                              {
                                 §§goto(addr363);
                              }
                           }
                           §§push(0);
                           if(!(_loc23_ || Boolean(param1)))
                           {
                              addr396:
                              break;
                           }
                           var _loc18_:* = §§pop();
                           if(!_loc22_)
                           {
                              var _loc19_:* = _loc3_.getAllPhasesByType(ServerPhaseTypes.RESIDENT);
                              while(true)
                              {
                                 §§push(§§hasnext(_loc19_,_loc18_));
                                 if(_loc23_)
                                 {
                                    if(§§pop())
                                    {
                                       _loc13_ = §§nextvalue(_loc18_,_loc19_);
                                       _loc8_ = _loc13_.listEntryOutputs[0].resourceConfig.type;
                                       _loc9_ = param1.config.resources[param1.config.resourceIds[_loc8_]];
                                       if(_loc23_ || ConfigFactory)
                                       {
                                          _loc7_ = param1.getLevelById(_loc9_.levelId).level;
                                       }
                                       _loc10_ = new ResidentVo(_loc8_,_loc6_,_loc7_);
                                       for each(_loc14_ in _loc4_)
                                       {
                                          if(_loc14_.type == _loc8_)
                                          {
                                             _loc10_ = null;
                                             break;
                                          }
                                       }
                                       if(_loc23_)
                                       {
                                          if(!_loc10_)
                                          {
                                             continue;
                                          }
                                          if(!_loc23_)
                                          {
                                             continue;
                                          }
                                       }
                                       _loc4_.push(_loc10_);
                                       continue;
                                    }
                                    if(!(_loc22_ && ConfigFactory))
                                    {
                                       if(!(_loc22_ && ConfigFactory))
                                       {
                                          if(!_loc22_)
                                          {
                                             continue loop1;
                                          }
                                       }
                                    }
                                 }
                                 break;
                              }
                              loop4:
                              while(§§pop())
                              {
                                 _loc15_ = §§nextvalue(_loc18_,_loc19_);
                                 _loc15_.residents = _loc4_;
                                 while(true)
                                 {
                                    continue loop4;
                                 }
                              }
                              §§goto(addr395);
                           }
                           continue loop0;
                           if(_loc23_)
                           {
                              break;
                           }
                           continue loop0;
                           _loc3_ = param1.getConfigPlayfieldItemById(_loc3_.nextConfigId);
                        }
                        _loc18_ = §§pop();
                        if(!_loc22_)
                        {
                           _loc19_ = _loc5_;
                           §§goto(addr393);
                        }
                        §§goto(addr396);
                     }
                     if(_loc5_.length <= 0)
                     {
                        continue;
                     }
                     if(!_loc22_)
                     {
                        §§goto(addr363);
                     }
                     §§goto(addr369);
                  }
                  addr128:
                  _loc18_ = §§pop();
                  if(!(_loc22_ && Boolean(_loc3_)))
                  {
                     for each(_loc12_ in _loc11_.getAllPhasesByType(ServerPhaseTypes.RESIDENT))
                     {
                        _loc8_ = _loc12_.listEntryOutputs[0].resourceConfig.type;
                        _loc9_ = param1.config.resources[param1.config.resourceIds[_loc8_]];
                        if(_loc23_ || Boolean(param2))
                        {
                           _loc7_ = param1.getLevelById(_loc9_.levelId).level;
                        }
                        _loc10_ = new ResidentVo(_loc8_,_loc6_,_loc7_);
                        if(!(_loc22_ && Boolean(_loc3_)))
                        {
                           _loc4_.push(_loc10_);
                        }
                     }
                  }
                  §§goto(addr210);
               }
               §§goto(addr128);
               §§push(0);
            }
            if(_loc11_.residents != null)
            {
               continue;
            }
            §§goto(addr89);
         }
         return param2;
      }
      
      public static function buildCitySquareFieldObjectVo(param1:CitySquareFieldObjectVo) : IGameObjectVo
      {
         return param1;
      }
      
      public static function updatePlayerPayment(param1:PlayerPaymentDTO) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:PlayerPaymentPackDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc3_ in param1.purchasedPaymentPacks)
         {
            if(!_loc6_)
            {
               _loc3_.config = _loc2_.config.paymentPacks[_loc3_.id];
            }
         }
      }
      
      public static function buildBoulderObjectVo(param1:BoulderObjectVo) : BoulderObjectVo
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.matrix3dCoordinates.z += 1;
         }
         return param1;
      }
      
      public static function buildEmergencyDTO(param1:Object) : EmergencyDTO
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ConfigOutputDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:EmergencyDTO = new EmergencyDTO(param1);
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(!_loc3_.rewardOrCosts)
            {
            }
            §§goto(addr113);
         }
         for each(_loc4_ in _loc3_.rewardOrCosts)
         {
            §§push(_loc4_.type);
            if(!_loc8_)
            {
               §§push(ServerOutputConstants.RESOURCE);
               if(!_loc8_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc7_)
                     {
                        _loc4_.resourceConfig = _loc2_.config.resources[_loc4_.configId];
                        if(!_loc8_)
                        {
                           continue;
                        }
                     }
                  }
                  else
                  {
                     §§push(_loc4_.type);
                  }
                  addr101:
                  _loc4_.goodConfig = _loc2_.config.goods[_loc4_.configId];
                  continue;
               }
               addr93:
               if(§§pop() != §§pop())
               {
                  continue;
               }
               if(!(_loc7_ || Boolean(_loc3_)))
               {
                  continue;
               }
               §§goto(addr101);
            }
            §§goto(addr93);
            §§push(ServerOutputConstants.GOOD);
         }
         addr113:
         return _loc3_;
      }
      
      public static function buildProfessionalDTO(param1:Object) : ProfessionalDTO
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:ProfessionalAttributeDTO = null;
         var _loc6_:ProfessionalTraitDTO = null;
         var _loc7_:ConfigProfessionalAttributeDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:ConfigProfessionalSpecializationDTO = _loc2_.config.professionalSpecializations[param1.csi];
         var _loc4_:ProfessionalDTO = new ProfessionalDTO(param1,_loc3_);
         var _loc8_:int = 0;
         var _loc9_:* = _loc4_.attributes;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  _loc5_ = §§nextvalue(_loc8_,_loc9_);
                  for each(_loc7_ in _loc2_.config.professionalAttributes)
                  {
                     if(!_loc12_)
                     {
                        if(_loc5_.configId != _loc7_.id)
                        {
                           continue;
                        }
                        if(!_loc12_)
                        {
                           _loc5_.config = _loc7_;
                        }
                     }
                     break;
                  }
                  continue;
               }
               if(_loc13_ || ConfigFactory)
               {
                  if(!_loc12_)
                  {
                     if(!_loc12_)
                     {
                        _loc8_ = 0;
                        if(_loc12_)
                        {
                        }
                        addr152:
                     }
                     return _loc4_;
                  }
                  _loc9_ = _loc4_.traits;
                  while(true)
                  {
                     §§push(§§hasnext(_loc9_,_loc8_));
                     break loop0;
                  }
               }
               §§goto(addr152);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc6_ = §§nextvalue(_loc8_,_loc9_);
               _loc6_.config = _loc2_.config.professionalTraits[_loc6_.configId];
               continue;
            }
            §§goto(addr151);
         }
      }
      
      public static function buildEmergencyRequirementDTO(param1:Object) : EmergencyRequirementDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:EmergencyRequirementDTO = new EmergencyRequirementDTO(param1);
         if(_loc5_ || Boolean(_loc3_))
         {
            _loc3_.configSpecialization = _loc2_.config.professionalSpecializations[_loc3_.configProfSpecializationId];
         }
         return _loc3_;
      }
      
      public static function buildRandomHarvestPhaseDTO(param1:RandomHarvestPhaseDTO) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigOutputDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc3_ in param1.rewards)
         {
            if(_loc6_)
            {
               §§push(_loc3_.type);
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§push(ServerOutputConstants.GOOD);
                  if(!_loc7_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc7_)
                        {
                        }
                        addr78:
                        continue;
                     }
                     §§push(_loc3_.type);
                  }
                  addr90:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        _loc3_.resourceConfig = _loc2_.config.resources[_loc3_.configId];
                     }
                  }
                  continue;
               }
               §§goto(addr90);
               §§push(ServerOutputConstants.RESOURCE);
            }
            _loc3_.goodConfig = _loc2_.config.goods[_loc3_.configId];
            if(!(_loc6_ || ConfigFactory))
            {
               continue;
            }
            §§goto(addr78);
         }
      }
      
      public static function buildConfigOutputDTO(param1:ConfigOutputDTO) : ConfigOutputDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:* = param1.type;
         if(!_loc5_)
         {
            §§push(ServerOutputConstants.ASSIST);
            if(_loc4_)
            {
               §§push(_loc3_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(_loc5_)
                        {
                        }
                     }
                     else
                     {
                        addr249:
                        §§push(4);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           addr257:
                        }
                     }
                     addr307:
                  }
                  else
                  {
                     §§push(ServerOutputConstants.GOOD);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(_loc3_);
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                        addr275:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              addr278:
                              §§push(5);
                              if(_loc4_)
                              {
                              }
                           }
                           else
                           {
                              addr297:
                              §§push(6);
                              if(_loc4_)
                              {
                                 §§goto(addr307);
                              }
                              else
                              {
                                 addr320:
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerOutputConstants.PLAYFIELD_ITEM);
                           if(_loc4_)
                           {
                              addr286:
                              §§push(_loc3_);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 addr294:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       §§goto(addr297);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerOutputConstants.BEHAVIOUR_TYPE);
                                 }
                                 addr312:
                                 §§push(7);
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr320);
                                 }
                              }
                              addr311:
                              if(§§pop() === §§pop())
                              {
                                 §§goto(addr312);
                              }
                              else
                              {
                                 §§push(8);
                              }
                           }
                           addr310:
                           §§goto(addr311);
                           §§push(_loc3_);
                        }
                     }
                     addr209:
                     §§push(_loc3_);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr297);
                           }
                           §§goto(addr307);
                        }
                        else
                        {
                           §§push(ServerOutputConstants.RESOURCE);
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              §§push(_loc3_);
                              if(_loc5_ && Boolean(_loc2_))
                              {
                              }
                              §§goto(addr275);
                           }
                           §§goto(addr286);
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           §§goto(addr249);
                        }
                     }
                     else
                     {
                        §§push(ServerOutputConstants.TAG);
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                        §§goto(addr286);
                     }
                     §§goto(addr312);
                  }
                  §§goto(addr325);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc5_)
                  {
                     §§push(1);
                     if(!_loc4_)
                     {
                        §§goto(addr257);
                     }
                  }
                  §§goto(addr325);
               }
               else
               {
                  §§push(ServerOutputConstants.IMPROVEMENT);
                  if(_loc4_)
                  {
                     §§push(_loc3_);
                     if(_loc4_ || Boolean(param1))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(2);
                              if(_loc4_ || Boolean(_loc3_))
                              {
                              }
                           }
                           else
                           {
                              §§goto(addr278);
                           }
                        }
                        else
                        {
                           §§push(ServerOutputConstants.PERMISSION);
                           if(!_loc5_)
                           {
                              §§goto(addr209);
                           }
                           §§goto(addr310);
                        }
                        §§goto(addr325);
                     }
                     §§goto(addr209);
                  }
                  §§goto(addr286);
               }
            }
            §§push(_loc3_);
            if(_loc4_ || ConfigFactory)
            {
               §§goto(addr275);
            }
            §§goto(addr294);
         }
         §§push(3);
         if(!_loc4_)
         {
            §§goto(addr307);
         }
         addr325:
         switch(§§pop())
         {
            case 0:
               param1.assistConfig = _loc2_.config.assists[param1.configId];
               if(_loc4_)
               {
                  break;
               }
               addr108:
               break;
            case 1:
               param1.goodConfig = _loc2_.config.goods[param1.configId];
               if(_loc4_)
               {
                  break;
               }
               addr91:
               break;
            case 2:
               param1.improvementConfig = _loc2_.config.tags[param1.configId];
               if(_loc4_ || ConfigFactory)
               {
                  break;
               }
               §§goto(addr108);
               break;
            case 3:
               param1.playfieldItemConfig = getConfigPlayfieldItemByPermissionId(param1.configId,_loc2_);
               if(_loc4_ || Boolean(_loc3_))
               {
                  break;
               }
               addr120:
               break;
            case 4:
               param1.resourceConfig = _loc2_.config.resources[param1.configId];
               if(_loc4_)
               {
                  §§goto(addr91);
               }
               break;
            case 5:
               param1.tagConfig = _loc2_.config.tags[param1.configId];
               if(_loc4_ || Boolean(param1))
               {
                  §§goto(addr108);
               }
               else
               {
                  §§goto(addr120);
               }
            case 6:
               param1.playfieldItemConfig = _loc2_.config.items[param1.configId];
               if(!_loc5_)
               {
                  §§goto(addr120);
               }
               break;
            case 7:
         }
         return param1;
      }
      
      private static function getConfigPlayfieldItemByPermissionId(param1:Number, param2:GameConfigProxy) : ConfigPlayfieldItemDTO
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         if(_loc6_ || Boolean(param2))
         {
            if(!param2)
            {
            }
            §§goto(addr102);
         }
         var _loc4_:int = 0;
         var _loc5_:* = param2.config.items;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(_loc7_ && Boolean(_loc3_))
               {
                  break;
               }
               §§push(_loc3_.permissionConfigId == param1);
               if(_loc6_)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && ConfigFactory))
                     {
                        §§pop();
                        if(_loc6_)
                        {
                           §§push(_loc3_.isUpgrade);
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§push(!§§pop());
                           }
                        }
                        break;
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     break;
                  }
               }
               continue;
            }
            addr102:
            return null;
         }
         return _loc3_;
      }
      
      public static function buildInventoryItemDTO(param1:Object) : InventoryItemDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:InventoryItemDTO = null;
         var _loc4_:ConfigPlayfieldItemDTO = null;
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§push(Boolean(param1.d));
            if(!_loc5_)
            {
               if(!§§pop())
               {
                  if(_loc6_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr63);
            }
            §§pop();
            if(_loc6_)
            {
               addr63:
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     if(param1.d)
                     {
                        if(_loc6_ || Boolean(_loc3_))
                        {
                        }
                        addr106:
                        _loc4_ = §§pop();
                     }
                     else if(!param1.b)
                     {
                     }
                     addr108:
                     _loc3_ = new InventoryItemDTO(param1,_loc4_);
                  }
                  §§goto(addr106);
                  §§push(_loc2_.getConfigPlayfieldItemById(param1.b.c));
               }
               else
               {
                  _loc3_ = new InventoryItemDTO(param1);
               }
               return _loc3_;
               §§push(Boolean(param1.b));
            }
         }
         §§push(_loc2_.getConfigPlayfieldItemById(param1.d.c));
         if(!(_loc5_ && Boolean(param1)))
         {
            _loc4_ = §§pop();
         }
         else
         {
            §§goto(addr106);
         }
         §§goto(addr108);
      }
      
      public static function getMasteryBonusVosFromConfigMasteryBonusGroupDTO(param1:ConfigMasteryBonusGroupDTO, param2:String, param3:String) : Vector.<MasteryBonusVo>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:* = null;
         var _loc7_:Vector.<ConfigOutputDTO> = null;
         var _loc4_:Vector.<MasteryBonusVo> = new Vector.<MasteryBonusVo>();
         if(!(_loc12_ && Boolean(param2)))
         {
            if(!param1)
            {
            }
            §§goto(addr333);
         }
         for each(_loc5_ in param1.configOutputs)
         {
            §§push(_loc5_.type);
            if(!_loc12_)
            {
               if(§§pop() != ServerOutputConstants.TAG)
               {
                  continue;
               }
               addr68:
               if(!_loc12_)
               {
                  §§push(_loc5_.tagConfig.tagName);
                  if(_loc11_)
                  {
                     §§push(§§pop());
                  }
               }
               if(MasteryBonusVo.clientTags.indexOf(_loc6_) == -1)
               {
                  continue;
               }
               addr74:
               _loc7_ = new Vector.<ConfigOutputDTO>();
               _loc7_.push(_loc5_);
               if(!(_loc12_ && ConfigFactory))
               {
                  var _loc10_:* = _loc6_;
                  if(!_loc12_)
                  {
                     §§push(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
                     if(_loc11_ || Boolean(param1))
                     {
                        §§push(_loc10_);
                        if(!_loc12_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc12_ && Boolean(param2)))
                              {
                                 §§push(0);
                                 if(_loc12_ && Boolean(param2))
                                 {
                                 }
                              }
                              else
                              {
                                 addr266:
                                 §§push(3);
                                 if(_loc11_ || ConfigFactory)
                                 {
                                 }
                              }
                              addr313:
                           }
                           else
                           {
                              §§push(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY);
                              if(!(_loc12_ && Boolean(param1)))
                              {
                                 §§push(_loc10_);
                                 if(!_loc12_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc12_ && Boolean(param2))
                                       {
                                          addr242:
                                          §§push(2);
                                          if(_loc11_)
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY);
                                       if(_loc11_ || Boolean(param3))
                                       {
                                       }
                                       addr296:
                                       if(§§pop() === _loc10_)
                                       {
                                          addr298:
                                          §§push(5);
                                          if(!(_loc12_ && Boolean(param3)))
                                          {
                                             §§goto(addr313);
                                          }
                                       }
                                       else
                                       {
                                          §§push(6);
                                       }
                                    }
                                 }
                                 addr287:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc12_)
                                    {
                                       §§push(4);
                                       if(_loc11_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr296);
                                    §§push(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY);
                                 }
                                 §§goto(addr298);
                              }
                              §§push(_loc10_);
                              if(_loc11_ || Boolean(param2))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc12_ && Boolean(param3)))
                                    {
                                       §§goto(addr242);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                                    if(_loc11_)
                                    {
                                    }
                                    addr284:
                                    §§push(_loc10_);
                                    if(!_loc12_)
                                    {
                                       §§goto(addr287);
                                    }
                                 }
                                 §§goto(addr298);
                              }
                              §§goto(addr296);
                           }
                           addr318:
                           switch(§§pop())
                           {
                              case 0:
                                 addXPOutputToVector(param1.configOutputs,_loc7_);
                                 if(!_loc12_)
                                 {
                                    break;
                                 }
                                 addr108:
                                 break;
                              case 1:
                              case 2:
                                 addCC_PP_EP_OutputToVector(param1.configOutputs,_loc7_);
                                 if(!_loc12_)
                                 {
                                    §§goto(addr108);
                                 }
                                 break;
                              case 3:
                                 addEnergyOutputToVector(param1.configOutputs,_loc7_);
                                 if(_loc12_ && Boolean(param1))
                                 {
                                 }
                                 break;
                              case 4:
                                 addMoodOutputToVector(param1.configOutputs,_loc7_);
                                 if(_loc11_ || Boolean(param2))
                                 {
                                 }
                                 break;
                              case 5:
                                 addTimeOutputToVector(param1.configOutputs,_loc7_);
                                 if(_loc12_)
                                 {
                                    continue;
                                 }
                           }
                           _loc4_.push(new MasteryBonusVo(_loc7_,param2,param3));
                           continue;
                        }
                        addr258:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc12_ && Boolean(param2)))
                           {
                              §§goto(addr266);
                           }
                           §§goto(addr318);
                        }
                        else
                        {
                           §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                           if(!(_loc12_ && Boolean(param3)))
                           {
                              §§goto(addr284);
                           }
                           §§goto(addr296);
                        }
                     }
                     §§push(_loc10_);
                     if(!(_loc12_ && ConfigFactory))
                     {
                        §§goto(addr258);
                     }
                     §§goto(addr296);
                  }
                  §§push(1);
                  if(_loc12_ && Boolean(param2))
                  {
                  }
               }
               §§goto(addr318);
            }
            _loc6_ = §§pop();
            if(_loc11_)
            {
               §§goto(addr68);
            }
            §§goto(addr74);
         }
         addr333:
         return _loc4_;
      }
      
      private static function addXPOutputToVector(param1:Vector.<ConfigOutputDTO>, param2:Vector.<ConfigOutputDTO>) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigOutputDTO = null;
         for each(_loc3_ in param1)
         {
            if(!_loc6_)
            {
               §§push(_loc3_.type);
               if(!(_loc6_ && ConfigFactory))
               {
                  §§push(ServerOutputConstants.RESOURCE);
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     addr89:
                     §§push(§§pop() == §§pop());
                     if(_loc7_)
                     {
                        if(§§pop())
                        {
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              §§pop();
                              if(!(_loc6_ && Boolean(param2)))
                              {
                                 §§push(_loc3_.resourceConfig.type);
                              }
                           }
                        }
                     }
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc6_)
                     {
                        continue;
                     }
                  }
                  addr88:
                  §§goto(addr89);
                  §§push(§§pop() == §§pop());
               }
               §§goto(addr88);
               §§push(ServerResConst.RESOURCE_EXPERIENCE);
            }
            param2.push(_loc3_);
         }
      }
      
      private static function addCC_PP_EP_OutputToVector(param1:Vector.<ConfigOutputDTO>, param2:Vector.<ConfigOutputDTO>) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigOutputDTO = null;
         for each(_loc3_ in param1)
         {
            if(_loc6_ || Boolean(param2))
            {
               §§push(_loc3_.type);
               if(_loc6_ || Boolean(_loc3_))
               {
                  addr108:
                  §§push(ServerOutputConstants.RESOURCE);
                  if(!(_loc7_ && Boolean(param2)))
                  {
                     §§push(§§pop() == §§pop());
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§push(§§pop());
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§pop();
                                 if(_loc7_ && ConfigFactory)
                                 {
                                 }
                                 addr187:
                                 param2.push(_loc3_);
                                 continue;
                              }
                           }
                           addr184:
                           if(!§§pop())
                           {
                              continue;
                           }
                           if(_loc7_)
                           {
                              continue;
                           }
                           §§goto(addr187);
                        }
                        addr160:
                        if(!§§pop())
                        {
                           if(_loc6_)
                           {
                              addr163:
                              §§pop();
                              if(_loc7_ && ConfigFactory)
                              {
                                 continue;
                              }
                              addr183:
                              §§push(_loc3_.resourceConfig.type == ServerResConst.RESOURCE_EDUCATIONPOINTS);
                           }
                        }
                        §§goto(addr184);
                     }
                     addr159:
                     §§goto(addr160);
                     §§push(§§pop());
                  }
                  §§push(§§pop() == §§pop());
                  if(_loc6_)
                  {
                     §§push(§§pop());
                     if(_loc6_)
                     {
                        if(!§§pop())
                        {
                           if(_loc6_ || Boolean(param2))
                           {
                              §§pop();
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 §§push(_loc3_.resourceConfig);
                                 if(_loc6_ || ConfigFactory)
                                 {
                                    addr139:
                                    §§push(§§pop().type);
                                    if(_loc6_)
                                    {
                                       addr142:
                                       §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                       if(!(_loc7_ && ConfigFactory))
                                       {
                                          addr151:
                                          §§push(§§pop() == §§pop());
                                          if(_loc6_ || Boolean(param2))
                                          {
                                          }
                                          §§goto(addr184);
                                       }
                                    }
                                 }
                                 §§goto(addr183);
                              }
                              §§goto(addr187);
                           }
                           §§goto(addr163);
                        }
                     }
                     §§goto(addr160);
                  }
                  §§goto(addr159);
               }
               addr99:
               §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
               if(_loc6_ || ConfigFactory)
               {
                  §§goto(addr108);
               }
               §§goto(addr151);
            }
            §§push(_loc3_.resourceConfig);
            if(!_loc7_)
            {
               §§push(§§pop().type);
               if(!(_loc7_ && Boolean(param2)))
               {
                  §§goto(addr99);
               }
               §§goto(addr142);
            }
            §§goto(addr139);
         }
      }
      
      private static function addEnergyOutputToVector(param1:Vector.<ConfigOutputDTO>, param2:Vector.<ConfigOutputDTO>) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConfigOutputDTO = null;
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc4_ in param1)
         {
            §§push(_loc4_.type == ServerOutputConstants.RESOURCE);
            if(_loc8_ || Boolean(param2))
            {
               §§push(§§pop());
               if(_loc8_ || ConfigFactory)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§pop();
                        addr128:
                        if(_loc8_)
                        {
                           §§push(_loc4_.configId);
                           if(_loc8_ || Boolean(param1))
                           {
                              §§push(§§pop() == _loc3_.resourcesIds[ServerResConst.RESOURCE_ENERGY_NEGATIVE]);
                              if(_loc7_)
                              {
                              }
                           }
                           addr119:
                           §§push(§§pop() == _loc3_.resourcesIds[ServerResConst.RESOURCE_ENERGY_POSITIVE]);
                        }
                        param2.push(_loc4_);
                        continue;
                     }
                     addr102:
                     §§pop();
                     if(_loc7_ && Boolean(param1))
                     {
                        continue;
                     }
                     §§goto(addr119);
                     §§push(_loc4_.configId);
                  }
                  addr125:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!_loc8_)
                  {
                     continue;
                  }
                  §§goto(addr128);
               }
               addr94:
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(param2))
                  {
                     §§goto(addr102);
                  }
               }
               §§goto(addr125);
            }
            §§goto(addr94);
            §§push(§§pop());
         }
      }
      
      private static function addMoodOutputToVector(param1:Vector.<ConfigOutputDTO>, param2:Vector.<ConfigOutputDTO>) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConfigOutputDTO = null;
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc4_ in param1)
         {
            §§push(_loc4_.type == ServerOutputConstants.RESOURCE);
            if(_loc8_ || Boolean(param1))
            {
               §§push(§§pop());
               if(!_loc7_)
               {
                  addr120:
                  if(§§pop())
                  {
                     if(_loc8_ || ConfigFactory)
                     {
                        §§pop();
                        addr112:
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(_loc4_.configId);
                           if(_loc8_)
                           {
                              §§push(§§pop() == _loc3_.resourcesIds[ServerResConst.RESOURCE_HAPPINESS_NEGATIVE]);
                              if(_loc7_ && Boolean(_loc3_))
                              {
                              }
                           }
                           addr114:
                           §§push(§§pop() == _loc3_.resourcesIds[ServerResConst.RESOURCE_HAPPINESS_POSITIVE]);
                        }
                        §§goto(addr114);
                        §§push(_loc4_.configId);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        addr123:
                        param2.push(_loc4_);
                     }
                  }
                  continue;
               }
               addr94:
               if(!§§pop())
               {
                  if(!_loc7_)
                  {
                     §§pop();
                     if(_loc8_ || Boolean(param2))
                     {
                        §§goto(addr112);
                     }
                     §§goto(addr123);
                  }
               }
               §§goto(addr120);
            }
            §§goto(addr94);
            §§push(§§pop());
         }
      }
      
      private static function addTimeOutputToVector(param1:Vector.<ConfigOutputDTO>, param2:Vector.<ConfigOutputDTO>) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ConfigOutputDTO = null;
         var _loc3_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc4_ in param1)
         {
            §§push(_loc4_.type);
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               §§push(ServerOutputConstants.TAG);
               if(!_loc8_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc7_)
                  {
                     if(§§pop())
                     {
                        if(!_loc8_)
                        {
                           §§pop();
                           addr89:
                           if(!_loc8_)
                           {
                              §§push((_loc3_.config.tags[_loc4_.configId] as ConfigTagDTO).tagName);
                           }
                           param2.push(_loc4_);
                           continue;
                        }
                     }
                  }
                  addr86:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!_loc7_)
                  {
                     continue;
                  }
                  §§goto(addr89);
               }
               addr85:
               §§goto(addr86);
               §§push(§§pop() == §§pop());
            }
            §§goto(addr85);
            §§push(ServerTagConstants.TIME);
         }
      }
      
      public static function getResidentialBaseOutcomeResourceType(param1:ConfigPlayfieldItemDTO) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigOutputDTO = null;
         var _loc2_:* = "";
         for each(_loc3_ in param1.getAllPhasesByType(ServerPhaseTypes.RESIDENTIAL)[0].listEntryOutputs)
         {
            if(_loc7_ || Boolean(_loc2_))
            {
               §§push(_loc3_.type);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(ServerOutputConstants.RESOURCE);
                  if(!_loc6_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc7_)
                        {
                        }
                        addr91:
                        §§push(_loc3_.resourceConfig.type);
                        if(!(_loc6_ && ConfigFactory))
                        {
                           addr101:
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                     }
                     continue;
                  }
                  addr88:
                  if(§§pop() == §§pop())
                  {
                     continue;
                  }
                  if(_loc6_)
                  {
                     continue;
                  }
                  §§goto(addr91);
               }
               addr86:
               §§goto(addr88);
               §§push(ServerResConst.RESOURCE_EXPERIENCE);
            }
            §§push(_loc3_.resourceConfig);
            if(!_loc6_)
            {
               §§push(§§pop().type);
               if(_loc7_ || ConfigFactory)
               {
                  §§goto(addr86);
               }
               §§goto(addr101);
            }
            §§goto(addr91);
         }
         return _loc2_;
      }
      
      public static function getResidentialNeedOutcomeResourceType(param1:ResidentialFieldObjectVo) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1.currentResidentType);
         loop0:
         while(true)
         {
            var _loc2_:* = §§pop();
            if(!_loc3_)
            {
               §§push(ServerResConst.RESOURCE_RICHMEN);
               if(!_loc3_)
               {
                  §§push(_loc2_);
                  if(!(_loc3_ && ConfigFactory))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                              addr125:
                           }
                        }
                        else
                        {
                           addr97:
                           §§push(1);
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(ServerResConst.RESOURCE_WORKERS);
                        if(_loc4_)
                        {
                           §§push(_loc2_);
                           if(!_loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_ || ConfigFactory)
                                 {
                                    §§goto(addr97);
                                 }
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_ACADEMICS);
                              }
                           }
                        }
                     }
                     §§goto(addr130);
                  }
                  §§goto(addr116);
               }
               addr116:
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               addr130:
               switch(§§pop())
               {
                  case 0:
                     §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     break loop0;
                  case 1:
                     §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                     if(!_loc3_)
                     {
                        break loop0;
                     }
                     break;
                  case 2:
                     §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                     if(!_loc3_)
                     {
                        break;
                     }
                     continue;
                  default:
                     return "";
               }
               return §§pop();
               §§push(_loc2_);
            }
            §§push(2);
            if(_loc4_ || _loc3_)
            {
               §§goto(addr125);
            }
            §§goto(addr130);
         }
         return §§pop();
      }
      
      public static function getMasterBonusDTO(param1:Object) : MasteryBonusDTO
      {
         var _loc2_:GameConfigProxy = Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         return new MasteryBonusDTO(param1,_loc2_.config.masteryBoni[param1.bid]);
      }
      
      public static function getConfigMasteryChallenge(param1:MasteryChallengeDTO, param2:ConfigPlayfieldItemDTO) : ConfigMasteryChallengeDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(param1 == null);
            if(!(_loc5_ && _loc3_))
            {
               if(!§§pop())
               {
                  if(_loc5_ && ConfigFactory)
                  {
                  }
               }
               §§goto(addr52);
            }
            §§pop();
            if(_loc4_ || ConfigFactory)
            {
               addr52:
               if(§§pop())
               {
                  if(_loc5_ && ConfigFactory)
                  {
                  }
               }
               addr62:
               var _loc3_:ConfigMasteryChallengeDTO = param2.configMasteryChallengeDTO;
               while(_loc3_ != null)
               {
                  if(_loc3_.id == param1.id)
                  {
                     if(!_loc5_)
                     {
                        return _loc3_;
                     }
                  }
                  _loc3_ = _loc3_.nextChallenge;
               }
               return null;
               §§push(param2 == null);
            }
            §§goto(addr62);
         }
         return null;
      }
      
      public static function setPlayfieldSwitchFieldObjectVoState(param1:PlayfieldSwitchFieldObjectVo) : String
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FeatureProxy = Facade.getInstance().retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         var _loc3_:QuestProxy = Facade.getInstance().retrieveProxy(QuestProxy.NAME) as QuestProxy;
         if(!_loc4_)
         {
            §§push(param1.enabledFeatureType);
            if(!(_loc4_ && ConfigFactory))
            {
               §§push(§§pop() == "");
               if(!(_loc4_ && Boolean(param1)))
               {
                  addr80:
                  if(!§§pop())
                  {
                     if(_loc5_)
                     {
                     }
                     addr111:
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           addr114:
                           §§push(PlayfieldSwitchFieldObjectVo.STATE_IN_PROGRESS);
                           if(_loc5_)
                           {
                              return §§pop();
                           }
                        }
                     }
                     §§push(PlayfieldSwitchFieldObjectVo.STATE_BLOCKED);
                  }
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(PlayfieldSwitchFieldObjectVo.STATE_DONE);
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                     }
                  }
               }
               §§pop();
               if(_loc5_)
               {
                  §§push(_loc2_.isFeatureEnabled(param1.enabledFeatureType));
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc5_ || Boolean(param1))
                     {
                        §§goto(addr80);
                     }
                  }
                  §§goto(addr111);
               }
               §§goto(addr114);
            }
            return §§pop();
         }
         §§goto(addr111);
         §§push(_loc3_.getActiveQuestByLocaleIdentifier(param1.questIdentifier));
      }
   }
}

