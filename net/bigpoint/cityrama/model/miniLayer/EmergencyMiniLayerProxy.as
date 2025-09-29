package net.bigpoint.cityrama.model.miniLayer
{
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionNeedVo;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyCleanupMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyRehireProfessionalMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyTimeUpMiniLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalLevelUpLayerVo;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.server.ConfigProfessionalTraitDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalSpecializationDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.schoolBook.ProfessionalTraitUnlockMiniLayerVo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EmergencyMiniLayerProxy extends Proxy
   {
      public static const NAME:String = "EmergencyMiniLayerProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && EmergencyMiniLayerProxy))
      {
         NAME = "EmergencyMiniLayerProxy";
      }
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _professionalProxy:ProfessionalProxy;
      
      public function EmergencyMiniLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(param1,param2);
            if(_loc4_ || Boolean(this))
            {
               this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr71);
         }
         this._goodStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         if(!_loc3_)
         {
            addr71:
            this._professionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
            if(_loc4_ || Boolean(param2))
            {
               this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            }
            §§goto(addr94);
         }
         addr94:
      }
      
      public function getEmergencyTimeUpVo(param1:EmergencyDTO) : EmergencyTimeUpMiniLayerVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:EmergencyTimeUpMiniLayerVo = new EmergencyTimeUpMiniLayerVo();
         if(_loc4_)
         {
            _loc2_.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyTimeUp"),String("rcl.miniLayer.emergencyTimeUp.title.capital"));
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               _loc2_.explanationText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyTimeUp"),String("rcl.miniLayer.emergencyTimeUp.explanation"));
               if(!(_loc3_ && _loc3_))
               {
                  _loc2_.emergencySWFName = param1.config.gfxId.toString();
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr98);
         }
         _loc2_.emergencyLibName = param1.config.gfxId.toString() + "_layer_renderings";
         if(!(_loc3_ && _loc3_))
         {
            addr98:
            _loc2_.emergencyBmpName = "emergency_big";
            if(_loc4_ || Boolean(param1))
            {
               addr108:
               _loc2_.buttonLabel = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyTimeUp"),String("rcl.miniLayer.emergencyTimeUp.button.capital"));
            }
            return _loc2_;
         }
         §§goto(addr108);
      }
      
      public function getEmergencyCleanupVo(param1:BillboardObjectVo) : EmergencyCleanupMiniLayerVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:EmergencyCleanupMiniLayerVo = new EmergencyCleanupMiniLayerVo();
         if(!(_loc5_ && Boolean(this)))
         {
            _loc2_.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.title.capital"));
            if(!_loc5_)
            {
               _loc2_.flavourText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.flavourText"));
               if(_loc6_ || Boolean(param1))
               {
                  _loc2_.header = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.header.capital"));
                  if(_loc6_ || Boolean(param1))
                  {
                     _loc2_.buttonText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.button.capital"));
                     if(_loc5_)
                     {
                     }
                  }
               }
               §§goto(addr118);
            }
            _loc2_.instantFinishText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.instant"));
            if(_loc6_)
            {
            }
            §§goto(addr118);
         }
         _loc2_.instantFinishToolTipBad = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyCleanup"),String("rcl.miniLayer.emergencyCleanup.instant.toolTip.bad"));
         addr118:
         var _loc3_:int = param1.buildingDTO.emergencyDTO.config.gfxId;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            _loc2_.swfName = _loc3_.toString();
            if(!_loc5_)
            {
               _loc2_.libName = _loc3_ + "_layer_renderings";
               if(_loc6_ || Boolean(param1))
               {
                  _loc2_.bmpName = "emergency_big";
                  if(_loc5_)
                  {
                  }
               }
            }
            §§goto(addr160);
         }
         _loc2_.damagedBuildingId = param1.buildingDTO.id;
         addr160:
         var _loc4_:ConstructionMiniLayerVo = this.getEmergencyDamagedVo(param1);
         if(_loc6_ || Boolean(_loc3_))
         {
            _loc2_.productionNeedVo = new ProductionNeedVo(_loc4_.assetLibName,_loc4_.assetLibName,_loc4_.assetImageName,_loc4_.amountOwned,_loc4_.amountNeeded,_loc4_.assetLocaleName);
            if(_loc6_)
            {
               _loc2_.instantRCCosts = _loc4_.realCurrencyCosts;
               if(_loc6_ || Boolean(param1))
               {
               }
            }
            _loc2_.hasEnoughRC = _loc4_.realCurrencyCosts <= this._resourceProxy.realCurrency;
         }
         return _loc2_;
      }
      
      public function getEmergencyRehireProfessionalVo(param1:Number) : EmergencyRehireProfessionalMiniLayerVo
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:EmergencyRehireProfessionalMiniLayerVo = new EmergencyRehireProfessionalMiniLayerVo();
         if(!_loc10_)
         {
            _loc2_.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.title.capital"));
            if(!(_loc10_ && Boolean(this)))
            {
               _loc2_.flavourText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.flavourText"));
               if(!(_loc10_ && Boolean(param1)))
               {
                  _loc2_.header = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.header.capital"));
                  if(_loc9_)
                  {
                     _loc2_.buttonText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.button.capital"));
                     if(_loc9_)
                     {
                     }
                  }
               }
               _loc2_.instantFinishText = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.instant"));
               if(_loc10_)
               {
               }
            }
            _loc2_.instantFinishToolTipBad = ResourceManager.getInstance().getString(String("rcl.miniLayer.emergencyRehireProfessional"),String("rcl.miniLayer.emergencyRehireProfessional.instant.toolTip.bad"));
         }
         var _loc3_:ProfessionalDTO = this._professionalProxy.getProfessionalById(param1);
         if(_loc9_)
         {
            _loc2_.profId = _loc3_.id;
            if(!_loc10_)
            {
               _loc2_.luckProgress = this._professionalProxy.getAttributePointsByType(_loc3_,ServerProfessionalConstants.ATTRIBUTE_LUCK);
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  _loc2_.efficencyProgress = this._professionalProxy.getAttributePointsByType(_loc3_,ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
                  if(_loc10_ && Boolean(_loc3_))
                  {
                  }
               }
               _loc2_.perceptionProgress = this._professionalProxy.getAttributePointsByType(_loc3_,ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
            }
         }
         var _loc4_:Object = new Object();
         _loc4_.empty = false;
         if(!(_loc10_ && Boolean(_loc2_)))
         {
            _loc4_.profDep = _loc3_.configSpecialisation.department;
            if(!_loc10_)
            {
               _loc4_.profSpec = _loc3_.configSpecialisation.rank;
               if(_loc9_ || Boolean(_loc3_))
               {
                  _loc4_.profSpecGfx = _loc3_.configSpecialisation.gfxId;
                  if(_loc9_)
                  {
                  }
               }
               addr207:
               §§push("male");
               if(_loc9_)
               {
               }
               addr219:
               var _loc5_:String = §§pop();
               if(!(_loc10_ && Boolean(this)))
               {
                  _loc4_.lib = "gui_professionals_" + _loc5_;
                  if(_loc9_ || Boolean(this))
                  {
                     _loc4_.img = "small_" + _loc3_.gfxId;
                  }
               }
               §§push(ResourceManager.getInstance());
               §§push("rcl.professions.nameconvention");
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  addr268:
                  addr270:
                  §§push("");
                  if(_loc9_)
                  {
                     §§push(§§pop() + §§pop());
                  }
                  §§push(§§pop().getString(§§pop(),§§pop() + ""));
                  if(_loc9_)
                  {
                     §§push(§§pop());
                  }
                  var _loc6_:* = §§pop();
                  §§push(ResourceManager.getInstance());
                  §§push("rcl.professions.firstnames.");
                  if(_loc9_)
                  {
                     §§push(§§pop() + _loc5_);
                  }
                  §§push("rcl.professions.firstnames.");
                  if(_loc9_)
                  {
                     §§push(§§pop() + _loc5_);
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() + ".");
                        if(_loc10_ && Boolean(_loc2_))
                        {
                        }
                     }
                     addr306:
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc9_ || Boolean(this))
                     {
                        §§push(§§pop());
                     }
                     var _loc7_:* = §§pop();
                     §§push(ResourceManager.getInstance());
                     §§push("rcl.professions.surnames.");
                     if(_loc9_)
                     {
                        §§push(§§pop() + _loc5_);
                     }
                     §§push("rcl.professions.surnames.");
                     if(_loc9_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() + _loc5_);
                        if(_loc9_)
                        {
                           §§push(§§pop() + ".");
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              §§push(§§pop() + _loc3_.surname);
                           }
                        }
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        §§push(§§pop());
                     }
                     var _loc8_:* = §§pop();
                     if(_loc9_ || Boolean(this))
                     {
                        _loc4_.name = StringUtil.substitute(_loc6_,_loc7_,_loc8_);
                        if(!_loc10_)
                        {
                           _loc4_.id = _loc3_.id;
                           if(_loc9_ || Boolean(_loc3_))
                           {
                           }
                           addr435:
                           _loc2_.hasEnoughDextro = this._goodStockProxy.dextroStock >= _loc2_.instantDextroCosts;
                           §§goto(addr443);
                        }
                        _loc2_.hasEnoughEp = this._resourceProxy.educationPoints >= _loc2_.epCosts;
                        addr410:
                        if(!_loc10_)
                        {
                           _loc2_.instantDextroCosts = this.getDextroRehirePrice(_loc3_.extendedCount);
                           if(_loc10_)
                           {
                           }
                           addr443:
                           return _loc2_;
                        }
                        §§goto(addr435);
                     }
                     _loc2_.professionalSlotVo = new ProfessionalSlotVo(_loc4_,false);
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        _loc2_.epCosts = this.getEducationPointsRehirePrice(_loc3_.extendedCount);
                        if(_loc9_ || Boolean(this))
                        {
                           §§goto(addr410);
                        }
                     }
                     §§goto(addr435);
                  }
                  §§goto(addr306);
                  §§push(§§pop() + _loc3_.name);
               }
               §§push("rcl.professions.nameconvention.fistnamelastname");
               if(_loc9_ || Boolean(_loc2_))
               {
                  §§goto(addr268);
               }
               §§goto(addr270);
            }
            _loc4_.profSpecLoca = _loc3_.configSpecialisation.locaId;
            if(_loc9_)
            {
            }
            §§goto(addr207);
         }
         if(_loc3_.gender)
         {
            §§goto(addr207);
         }
         else
         {
            §§push("female");
         }
         §§goto(addr219);
      }
      
      public function getEmergencyDamagedVo(param1:BillboardObjectVo) : ConstructionMiniLayerVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:* = false;
         var _loc4_:* = false;
         var _loc5_:ConfigOutputDTO = null;
         var _loc2_:ConstructionMiniLayerVo = new ConstructionMiniLayerVo();
         if(_loc8_)
         {
            _loc2_.amountNeeded = 0;
         }
         var _loc6_:int = 0;
         var _loc7_:* = param1.buildingDTO.emergencyDTO.rewardOrCosts;
         while(true)
         {
            for each(_loc5_ in _loc7_)
            {
               if(_loc5_.goodConfig)
               {
                  if(_loc8_)
                  {
                     _loc2_.amountNeeded = Math.abs(_loc5_.outputAmount);
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        _loc2_.assetLibName = "gui_popups_smallGoodIcons";
                        if(_loc8_)
                        {
                        }
                        addr90:
                        _loc2_.assetLocaleName = ResourceManager.getInstance().getString(String("rcl.goods.goodname"),String("rcl.goods.goodname." + _loc5_.goodConfig.localeId));
                        if(_loc8_)
                        {
                           _loc2_.amountOwned = this._goodStockProxy.getCurrentStockOfGood(_loc5_.goodConfig.id);
                           if(!_loc9_)
                           {
                              _loc2_.materialAvailable = _loc2_.amountOwned >= Math.abs(_loc5_.outputAmount);
                              if(_loc8_ || Boolean(this))
                              {
                              }
                              break;
                           }
                           addr169:
                           §§push(_loc5_.resourceConfig);
                           addr201:
                           §§push(_loc3_);
                           if(_loc8_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(_loc2_))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc9_)
                                    {
                                    }
                                 }
                                 addr230:
                                 if(§§pop())
                                 {
                                    if(!_loc9_)
                                    {
                                       break;
                                    }
                                 }
                                 continue;
                              }
                              addr223:
                              §§pop();
                              if(!_loc8_)
                              {
                                 continue;
                              }
                              addr226:
                              §§push(_loc4_);
                              if(_loc8_)
                              {
                              }
                           }
                           §§goto(addr230);
                           §§push(§§pop());
                        }
                        §§push(true);
                        if(_loc8_ || Boolean(this))
                        {
                           _loc3_ = §§pop();
                           if(_loc8_)
                           {
                              addr151:
                              §§goto(addr201);
                           }
                           else
                           {
                              addr182:
                              _loc2_.realCurrencyCosts = Math.abs(_loc5_.outputAmount);
                              if(!_loc9_)
                              {
                                 §§push(true);
                                 if(!(_loc9_ && _loc3_))
                                 {
                                    _loc4_ = §§pop();
                                    if(_loc9_)
                                    {
                                       continue;
                                    }
                                 }
                                 §§goto(addr201);
                              }
                           }
                           §§goto(addr226);
                        }
                        §§goto(addr223);
                     }
                     §§push(_loc2_);
                     §§push("small_");
                     if(_loc8_)
                     {
                        §§push(§§pop() + _loc5_.goodConfig.gfxId);
                     }
                     §§pop().assetImageName = §§pop();
                     if(_loc8_)
                     {
                     }
                     §§goto(addr169);
                  }
                  _loc2_.assetGfxId = _loc5_.goodConfig.gfxId;
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr151);
               }
               else
               {
                  §§push(_loc5_.resourceConfig);
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        if(_loc8_ || _loc3_)
                        {
                           §§goto(addr169);
                        }
                        §§goto(addr226);
                     }
                     §§goto(addr201);
                  }
               }
               if(§§pop().type == ServerResConst.RESOURCE_REALCURRENCY)
               {
                  if(!(_loc9_ && _loc3_))
                  {
                     §§goto(addr182);
                  }
               }
               §§goto(addr201);
            }
            return _loc2_;
         }
         return _loc2_;
      }
      
      private function getEducationPointsRehirePrice(param1:Number) : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(250);
         if(_loc5_ || Boolean(param1))
         {
            §§push(int(§§pop() * Math.pow(param1 + 1,2.1)));
         }
         var _loc2_:* = §§pop();
         §§push("");
         if(_loc5_)
         {
            §§push(§§pop() + _loc2_);
         }
         var _loc3_:int = §§pop().length - 2;
         if(!_loc4_)
         {
            §§push(_loc3_);
            if(!(_loc4_ && _loc2_))
            {
               if(§§pop() >= 0)
               {
                  if(_loc5_)
                  {
                     §§push(int(Math.ceil(_loc2_ / Math.pow(10,_loc3_)) * Math.pow(10,_loc3_)));
                     if(!(_loc4_ && Boolean(this)))
                     {
                        _loc2_ = §§pop();
                     }
                  }
               }
            }
            §§goto(addr92);
         }
         addr92:
         _loc2_;
         return §§pop();
      }
      
      private function getDextroRehirePrice(param1:int) : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            param1++;
         }
         return 5 * Math.ceil(150 * (1 - Math.pow(2,-0.033 * param1)) - 1.4);
      }
      
      public function getProfessionalLevelUpVO(param1:Number) : ProfessionalLevelUpLayerVo
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:Number = NaN;
         var _loc2_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         var _loc3_:ProfessionalLevelUpLayerVo = new ProfessionalLevelUpLayerVo();
         if(_loc9_ || Boolean(this))
         {
            _loc2_.professionalBuilder(_loc3_,param1);
         }
         var _loc4_:Vector.<ConfigProfessionalSpecializationDTO> = new Vector.<ConfigProfessionalSpecializationDTO>(0);
         for each(_loc5_ in _loc3_.possibleSpecsIds)
         {
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               _loc4_.push(this._configProxy.config.professionalSpecializations[_loc5_]);
            }
         }
         if(_loc9_ || Boolean(param1))
         {
            _loc3_.possibleSpecs = _loc4_;
         }
         return _loc3_;
      }
      
      public function professionalTraitMiniLayerVo(param1:Number, param2:Number) : ProfessionalTraitUnlockMiniLayerVo
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:ProfessionalTraitUnlockMiniLayerVo = new ProfessionalTraitUnlockMiniLayerVo();
         var _loc4_:ProfessionalDTO = this._professionalProxy.getProfessionalById(param1);
         var _loc5_:ConfigProfessionalTraitDTO = this._configProxy.config.professionalTraits[param2];
         var _loc6_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         _loc6_.professionalBuilder(_loc3_,_loc4_.id);
         if(!_loc8_)
         {
            _loc3_.amount = _loc5_.value;
            if(!_loc8_)
            {
               _loc3_.traitGfxId = _loc5_.gfxid;
               if(!(_loc8_ && Boolean(param2)))
               {
                  _loc3_.traitLocaleId = _loc5_.localeid;
               }
            }
         }
         return _loc3_;
      }
   }
}

