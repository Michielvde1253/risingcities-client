package net.bigpoint.cityrama.model.miniLayer
{
   import mx.collections.ArrayList;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageVO;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.ExpansionSaleEventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ExpansionMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.InfraUpgradeMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.UpgradeMiniLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MiniLayerProxy extends Proxy
   {
      public static const NAME:String = "MiniLayerProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "MiniLayerProxy";
      }
      
      private var _timerProxy:TimerProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _userResourceProxy:PlayerResourceProxy;
      
      private var _expansionsProxy:PlayfieldExpansionsProxy;
      
      private var _eventProxy:EventProxy;
      
      public function MiniLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(_loc3_)
            {
               this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
               if(!_loc4_)
               {
                  this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  if(_loc3_ || Boolean(this))
                  {
                     this._goodStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                     if(_loc4_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
               §§goto(addr85);
            }
         }
         this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(_loc3_)
         {
            addr85:
            this._expansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
            if(_loc4_ && Boolean(param2))
            {
            }
            §§goto(addr100);
         }
         addr100:
         this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
      }
      
      public function getExpansionVo(param1:ExpansionFieldObjectVo) : ExpansionMiniLayerVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ExpansionMiniLayerVo = new ExpansionMiniLayerVo();
         if(_loc4_ || Boolean(param1))
         {
            _loc2_.costs = this._expansionsProxy.getVCExpansionCosts(param1.configOrigin);
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr53);
         }
         _loc2_.affordable = _loc2_.costs <= this._resourceProxy.ingameCurrency;
         addr53:
         var _loc3_:ExpansionSaleEventProxy = facade.retrieveProxy(ExpansionSaleEventProxy.NAME) as ExpansionSaleEventProxy;
         if(_loc4_)
         {
            _loc2_.onSale = _loc3_.getIsExpansionOnSale(param1.configOrigin);
            if(!_loc5_)
            {
               _loc2_.realCurrencyCosts = _loc3_.getRCExpansionCosts(param1.configOrigin);
               if(!_loc5_)
               {
                  _loc2_.currentRealCurrency = this._resourceProxy.realCurrency;
               }
            }
         }
         return _loc2_;
      }
      
      public function getUpgradeVo(param1:BillboardObjectVo) : UpgradeMiniLayerVo
      {
         var _loc19_:Boolean = true;
         var _loc20_:Boolean = false;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc7_:ConfigPhaseDTO = null;
         var _loc8_:ConfigPhaseDTO = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc10_:BlueprintImageVO = null;
         var _loc11_:ConfigOutputDTO = null;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc14_:* = null;
         var _loc2_:UpgradeMiniLayerVo = new UpgradeMiniLayerVo();
         var _loc3_:ConfigPlayfieldItemDTO = this._gameConfigProxy.getConfigPlayfieldItemById(param1.buildingDTO.config.nextConfigId);
         if(_loc19_ || Boolean(param1))
         {
            if(_loc3_ == null)
            {
               throw new RamaCityError("UpgradeBuilding has no nextConfig!!");
            }
         }
         var _loc15_:int = 0;
         for each(_loc8_ in _loc3_.constructionPhases)
         {
            if(_loc8_.phaseOrderId == 0)
            {
               _loc4_ = _loc8_;
               break;
            }
         }
         if(!_loc20_)
         {
            if(_loc19_ || Boolean(_loc2_))
            {
               if(_loc4_)
               {
                  if(_loc19_ || Boolean(param1))
                  {
                     _loc15_ = 0;
                     if(_loc19_)
                     {
                     }
                     addr163:
                     if(_loc20_ && Boolean(_loc3_))
                     {
                     }
                     addr177:
                     _loc2_.typeOfBuilding = UpgradeMiniLayerVo.BUILDING_COMMERCIAL;
                     if(_loc20_)
                     {
                     }
                  }
                  §§goto(addr195);
               }
               if(param1 is ShopFieldObjectVo)
               {
                  if(_loc19_)
                  {
                     §§goto(addr177);
                  }
               }
               else
               {
                  _loc2_.typeOfBuilding = UpgradeMiniLayerVo.BUILDING_NORMAL;
               }
               §§goto(addr195);
            }
            addr195:
            var _loc5_:ArrayList = new ArrayList();
            var _loc6_:int = 0;
            if(_loc19_ || Boolean(_loc2_))
            {
               _loc15_ = 0;
               if(_loc19_)
               {
                  for each(_loc7_ in _loc3_.constructionPhases)
                  {
                     if(_loc7_.phaseType == ServerPhaseTypes.CREATE_CONSTRUCTION)
                     {
                        _loc10_ = new BlueprintImageVO();
                        _loc10_.visualLibName = "gui_popups_smallGoodIcons";
                        if(_loc19_ || Boolean(_loc3_))
                        {
                           var _loc17_:int = 0;
                           if(!_loc20_)
                           {
                              for each(_loc11_ in _loc7_.listEntryOutputs)
                              {
                                 if(!_loc11_.goodConfig)
                                 {
                                    continue;
                                 }
                                 if(!_loc20_)
                                 {
                                    §§push(_loc10_);
                                    §§push("small_");
                                    if(!_loc20_)
                                    {
                                       §§push(§§pop() + _loc11_.goodConfig.gfxId);
                                    }
                                    §§pop().visualName = §§pop();
                                    if(_loc19_ || Boolean(_loc3_))
                                    {
                                       _loc6_++;
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr363:
                                       _loc5_.addItem(_loc10_);
                                       continue;
                                    }
                                    addr339:
                                    _loc10_.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.needs",[_loc12_,_loc13_,_loc14_]);
                                    if(!(_loc19_ || Boolean(_loc2_)))
                                    {
                                       continue;
                                    }
                                    §§goto(addr363);
                                 }
                                 §§push(_loc6_);
                                 if(!_loc20_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc20_)
                                    {
                                       _loc12_ = §§pop();
                                       if(!(_loc19_ || Boolean(_loc3_)))
                                       {
                                          continue;
                                       }
                                       §§push(int(Math.abs(_loc11_.outputAmount)));
                                    }
                                 }
                                 _loc13_ = §§pop();
                                 if(_loc19_ || Boolean(_loc2_))
                                 {
                                    §§push(LocaUtils);
                                    §§push("rcl.goods.goodname");
                                    §§push("rcl.goods.goodname.");
                                    if(_loc19_)
                                    {
                                       §§push(§§pop() + _loc11_.goodConfig.gfxId);
                                    }
                                    §§push(§§pop().getString(§§pop(),§§pop()));
                                    if(!(_loc20_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop());
                                    }
                                    _loc14_ = §§pop();
                                    if(_loc19_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr363);
                                 }
                                 §§goto(addr339);
                              }
                           }
                        }
                     }
                  }
               }
               if(_loc19_ || Boolean(_loc3_))
               {
                  _loc2_.materialList = _loc5_;
               }
            }
            return _loc2_;
         }
         for each(_loc9_ in _loc4_.listEntryOutputs)
         {
            §§push(_loc9_.resourceConfig);
            if(!_loc20_)
            {
               if(§§pop())
               {
                  addr152:
                  if(_loc19_ || Boolean(param1))
                  {
                     §§push(_loc9_.resourceConfig);
                  }
                  _loc2_.affordable = _loc2_.costs <= this._resourceProxy.ingameCurrency;
               }
               continue;
            }
            if(§§pop().type != ServerResConst.RESOURCE_VIRTUALCURRENCY)
            {
               continue;
            }
            if(!_loc20_)
            {
               _loc2_.costs = Math.abs(_loc9_.outputAmount);
               if(!_loc19_)
               {
                  continue;
               }
            }
            §§goto(addr152);
         }
         §§goto(addr163);
      }
      
      public function getConstructionVo(param1:BillboardObject) : ConstructionMiniLayerVo
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:PhaseDTO = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc2_:ConfigPlayfieldItemDTO = param1.billboardObjectVo.configPlayfieldItemVo;
         var _loc3_:ConstructionMiniLayerVo = new ConstructionMiniLayerVo();
         if(!(_loc13_ && Boolean(param1)))
         {
            _loc3_.assetLibName = "gui_popups_smallGoodIcons";
         }
         var _loc8_:int = 0;
         var _loc9_:* = param1.billboardObjectVo.activePhases;
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!(_loc13_ && Boolean(param1)))
            {
               if(!§§pop())
               {
                  addr554:
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     if(_loc12_)
                     {
                        if(_loc12_)
                        {
                           if(_loc4_)
                           {
                              if(_loc12_ || Boolean(param1))
                              {
                                 _loc8_ = 0;
                                 if(_loc12_)
                                 {
                                 }
                                 addr555:
                                 if(_loc13_)
                                 {
                                 }
                                 addr610:
                                 _loc3_.realCurrencyCosts = param1.billboardObjectVo.getConstructionInstantFinishCost();
                                 if(_loc12_)
                                 {
                                    _loc3_.hasEnoughRC = this.playerResourceProxy.realCurrency >= _loc3_.realCurrencyCosts;
                                 }
                                 §§goto(addr625);
                              }
                              addr582:
                              if(!_loc3_.constructionStepEndTime)
                              {
                                 if(!_loc13_)
                                 {
                                    §§goto(addr587);
                                 }
                              }
                              §§goto(addr610);
                           }
                           §§goto(addr570);
                        }
                        _loc3_.constructionStepLength = _loc4_.durationConfig.duration;
                        if(!(_loc13_ && Boolean(_loc3_)))
                        {
                           addr570:
                           _loc3_.constructionCurrentTime = this._timerProxy.currentTimeStamp;
                           if(_loc12_ || Boolean(this))
                           {
                              §§goto(addr582);
                           }
                           §§goto(addr587);
                        }
                        addr587:
                        §§push(_loc3_);
                        §§push(_loc3_.constructionCurrentTime);
                        if(!(_loc13_ && Boolean(param1)))
                        {
                           §§push(§§pop() + _loc3_.constructionStepLength);
                        }
                        §§pop().constructionStepEndTime = §§pop();
                        if(_loc13_)
                        {
                        }
                        addr625:
                        return _loc3_;
                     }
                     _loc9_ = _loc4_.listEntryOutputs;
                     §§push(§§hasnext(_loc9_,_loc8_));
                     break;
                  }
                  §§goto(addr555);
               }
               else
               {
                  _loc6_ = §§nextvalue(_loc8_,_loc9_);
                  §§push(_loc6_.config);
                  if(!_loc13_)
                  {
                     §§push(§§pop().phaseType);
                     if(!(_loc13_ && Boolean(this)))
                     {
                        §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                        if(_loc12_ || Boolean(_loc3_))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc12_)
                              {
                                 _loc3_.hasStarted = true;
                                 if(_loc12_)
                                 {
                                    _loc3_.showStartButton = false;
                                    if(_loc13_ && Boolean(_loc3_))
                                    {
                                       addr171:
                                       §§push(_loc6_.config);
                                       if(_loc12_)
                                       {
                                          _loc4_ = §§pop();
                                          addr225:
                                       }
                                    }
                                    addr266:
                                    §§push(§§pop().phaseType);
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                       §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                       if(!(_loc13_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc13_ && Boolean(param1)))
                                          {
                                             if(!§§pop())
                                             {
                                                if(!_loc13_)
                                                {
                                                   §§pop();
                                                   addr319:
                                                   addr322:
                                                   addr324:
                                                   addr323:
                                                   if(_loc12_ || Boolean(_loc3_))
                                                   {
                                                      addr310:
                                                      §§push(_loc6_.config.phaseType);
                                                   }
                                                   _loc3_.hasStarted = false;
                                                   var _loc10_:* = 0;
                                                   var _loc11_:* = _loc2_.constructionPhases;
                                                   loop1:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc11_,_loc10_));
                                                      addr348:
                                                      while(true)
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            break loop1;
                                                         }
                                                         _loc5_ = §§nextvalue(_loc10_,_loc11_);
                                                         if(_loc5_.phaseOrderId == _loc6_.config.phaseOrderId + 1)
                                                         {
                                                            _loc4_ = _loc5_;
                                                            break loop1;
                                                         }
                                                         continue loop1;
                                                      }
                                                   }
                                                   continue;
                                                   addr347:
                                                }
                                             }
                                          }
                                          addr316:
                                          if(!§§pop())
                                          {
                                             continue;
                                          }
                                          if(_loc12_)
                                          {
                                             §§goto(addr319);
                                          }
                                          §§goto(addr322);
                                       }
                                       addr315:
                                       §§goto(addr316);
                                       §§push(§§pop() == §§pop());
                                    }
                                 }
                                 _loc3_.constructionStepEndTime = _loc6_.expirationTime;
                                 if(_loc13_ && Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr319);
                              }
                              §§push(_loc6_.config);
                              if(!(_loc13_ && Boolean(_loc2_)))
                              {
                                 _loc4_ = §§pop();
                                 continue;
                              }
                              §§goto(addr266);
                           }
                           else
                           {
                              §§push(_loc6_.config);
                              if(_loc12_)
                              {
                                 §§push(§§pop().phaseType);
                                 if(_loc12_)
                                 {
                                    §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                    if(_loc13_)
                                    {
                                    }
                                    §§goto(addr315);
                                 }
                              }
                           }
                           addr261:
                           continue;
                        }
                        if(§§pop() == §§pop())
                        {
                           if(_loc12_)
                           {
                              §§push(_loc6_.expirationTime);
                              if(_loc12_)
                              {
                                 §§push(this._timerProxy);
                                 if(!(_loc13_ && Boolean(this)))
                                 {
                                    addr231:
                                    §§push(§§pop().currentTimeStamp);
                                    if(_loc12_)
                                    {
                                       if(§§pop() <= §§pop())
                                       {
                                          if(_loc12_)
                                          {
                                             _loc3_.hasStarted = false;
                                             if(_loc12_)
                                             {
                                                §§push(_loc6_.expirationTime);
                                                if(_loc12_)
                                                {
                                                }
                                                §§goto(addr261);
                                             }
                                          }
                                          addr234:
                                          _loc3_.hasStarted = true;
                                          if(_loc12_ || Boolean(_loc2_))
                                          {
                                             _loc3_.constructionStepEndTime = _loc6_.expirationTime;
                                             if(_loc12_)
                                             {
                                                §§push(_loc6_.config);
                                                if(_loc12_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr310);
                                             }
                                          }
                                          §§goto(addr319);
                                       }
                                       else
                                       {
                                          §§push(_loc6_.expirationTime);
                                       }
                                       §§push(this._timerProxy);
                                    }
                                    if(§§pop() > §§pop())
                                    {
                                       if(!_loc13_)
                                       {
                                          §§goto(addr234);
                                       }
                                       §§goto(addr310);
                                    }
                                    §§goto(addr261);
                                 }
                                 §§goto(addr231);
                                 §§push(§§pop().currentTimeStamp);
                              }
                              if(§§pop() == 0)
                              {
                                 if(_loc12_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr171);
                                 }
                                 §§goto(addr310);
                              }
                              else
                              {
                                 §§push(0);
                                 if(_loc12_ || Boolean(_loc3_))
                                 {
                                    _loc10_ = §§pop();
                                    if(!_loc13_)
                                    {
                                       _loc11_ = _loc2_.constructionPhases;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc11_,_loc10_));
                                          if(!_loc13_)
                                          {
                                             if(§§pop())
                                             {
                                                _loc5_ = §§nextvalue(_loc10_,_loc11_);
                                                if(_loc5_.phaseOrderId == _loc6_.config.phaseOrderId + 1)
                                                {
                                                   _loc4_ = _loc5_;
                                                   break;
                                                }
                                                continue;
                                             }
                                             if(!(_loc13_ && Boolean(this)))
                                             {
                                                break;
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr348);
                                          }
                                          §§goto(addr319);
                                       }
                                       §§goto(addr225);
                                    }
                                    §§goto(addr347);
                                 }
                                 §§goto(addr324);
                              }
                           }
                           §§goto(addr319);
                        }
                        else
                        {
                           §§push(_loc6_.config);
                           if(!_loc13_)
                           {
                              §§goto(addr266);
                           }
                        }
                        §§goto(addr310);
                     }
                     §§goto(addr315);
                     §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                  }
                  _loc4_ = §§pop();
                  §§goto(addr261);
               }
            }
            break;
         }
         while(§§pop())
         {
            _loc7_ = §§nextvalue(_loc8_,_loc9_);
            §§push(_loc7_.goodConfig);
            if(_loc12_ || Boolean(this))
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!(_loc13_ && Boolean(this)))
               {
                  _loc3_.amountNeeded = Math.abs(_loc7_.outputAmount);
                  if(_loc13_ && Boolean(_loc2_))
                  {
                     continue;
                  }
                  §§push(_loc3_);
                  §§push("small_");
                  if(!(_loc13_ && Boolean(this)))
                  {
                     §§push(§§pop() + _loc7_.goodConfig.gfxId);
                  }
                  §§pop().assetImageName = §§pop();
                  if(!_loc13_)
                  {
                     _loc3_.assetGfxId = _loc7_.goodConfig.gfxId;
                     if(!_loc12_)
                     {
                        continue;
                     }
                  }
               }
               §§push(_loc7_.goodConfig);
            }
            if(§§pop().isEventGood)
            {
               if(_loc13_)
               {
                  continue;
               }
               §§push(_loc3_);
               §§push(LocaUtils);
               §§push("rcl.citysquarequests.");
               if(_loc12_)
               {
                  §§push(§§pop() + this._eventProxy.currentRunningEventQuestLocaleId);
               }
               §§push("rcl.citysquarequests.");
               if(!(_loc13_ && Boolean(this)))
               {
                  §§push(this._eventProxy.currentRunningEventQuestLocaleId);
                  if(!(_loc13_ && Boolean(this)))
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc13_ && Boolean(this)))
                     {
                        §§push(§§pop() + ".goods.goodname.");
                        if(_loc12_ || Boolean(_loc2_))
                        {
                        }
                        addr504:
                        §§pop().assetLocaleName = §§pop().getString(§§pop(),§§pop());
                        if(_loc12_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  addr503:
                  §§goto(addr504);
                  §§push(§§pop() + §§pop());
               }
               §§goto(addr503);
               §§push(_loc7_.goodConfig.localeId);
            }
            else
            {
               §§push(_loc3_);
               §§push(LocaUtils);
               §§push("rcl.goods.goodname");
               §§push("rcl.goods.goodname.");
               if(_loc12_)
               {
                  §§push(§§pop() + _loc7_.goodConfig.localeId);
               }
               §§pop().assetLocaleName = §§pop().getString(§§pop(),§§pop());
               if(_loc13_ && Boolean(_loc3_))
               {
                  continue;
               }
            }
            _loc3_.amountOwned = this._goodStockProxy.getCurrentStockOfGood(_loc7_.goodConfig.id);
            if(!_loc13_)
            {
               _loc3_.materialAvailable = _loc3_.amountOwned >= Math.abs(_loc7_.outputAmount);
            }
         }
         §§goto(addr554);
      }
      
      public function getInfraUpgradeVo(param1:BillboardObjectVo) : InfraUpgradeMiniLayerVo
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:ConfigOutputDTO = null;
         var _loc2_:InfraUpgradeMiniLayerVo = new InfraUpgradeMiniLayerVo();
         if(_loc10_ || Boolean(this))
         {
            _loc2_.billboardObjVo = param1;
            if(_loc10_)
            {
               _loc2_.title = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.title.capital");
               if(!(_loc9_ && Boolean(param1)))
               {
                  _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.flavour");
                  if(_loc10_)
                  {
                     _loc2_.headerText = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.cost.capital");
                     if(_loc10_ || Boolean(param1))
                     {
                        _loc2_.abortBtnLabel = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.cancelButton.capital");
                        if(_loc9_ && _loc3_)
                        {
                        }
                     }
                     addr118:
                     var _loc3_:ConfigPlayfieldItemDTO = this._gameConfigProxy.getConfigPlayfieldItemById(param1.buildingDTO.config.nextConfigId);
                     if(_loc10_)
                     {
                        if(_loc3_ == null)
                        {
                           throw new RamaCityError("UpgradeBuilding has no nextConfig!!");
                        }
                     }
                     var _loc7_:int = 0;
                     for each(_loc5_ in _loc3_.constructionPhases)
                     {
                        if(_loc5_.phaseOrderId == 0)
                        {
                           _loc4_ = _loc5_;
                           break;
                        }
                     }
                     if(!_loc9_)
                     {
                        if(!_loc9_)
                        {
                           if(_loc4_)
                           {
                              if(_loc10_ || Boolean(param1))
                              {
                                 _loc7_ = 0;
                                 if(_loc9_ && Boolean(param1))
                                 {
                                 }
                                 addr304:
                                 if(_loc10_ || Boolean(this))
                                 {
                                 }
                                 addr332:
                                 _loc2_.userRCStock = this._resourceProxy.realCurrency;
                              }
                           }
                           _loc2_.instantRCCost = InfrastructureBuildingFieldObjectVo(param1).getUpgradeInstantFinishCost();
                           if(_loc10_ || Boolean(param1))
                           {
                              §§goto(addr332);
                           }
                        }
                        return _loc2_;
                     }
                     for each(_loc6_ in _loc4_.listEntryOutputs)
                     {
                        if(_loc6_.outputAmount < 0)
                        {
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              _loc2_.upgradeCosts.push(_loc6_);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 if(_loc6_.goodConfig)
                                 {
                                    if(!_loc9_)
                                    {
                                       _loc2_.upgradeCostsAffordable.push(this._goodStockProxy.getGoodByConfigId(_loc6_.goodConfig.id).playerStock >= Math.abs(_loc6_.outputAmount));
                                       if(_loc10_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc6_.resourceConfig);
                                    if(!(_loc9_ && Boolean(param1)))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc9_ && Boolean(_loc2_)))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc9_ && Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          addr287:
                                          if(!§§pop())
                                          {
                                             continue;
                                          }
                                          if(_loc9_)
                                          {
                                             continue;
                                          }
                                       }
                                       §§pop();
                                       if(!_loc10_)
                                       {
                                          continue;
                                       }
                                       §§push(_loc6_.resourceConfig);
                                    }
                                    §§goto(addr287);
                                    §§push(§§pop().type == ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                 }
                                 _loc2_.upgradeCostsAffordable.push(this._resourceProxy.ingameCurrency >= Math.abs(_loc6_.outputAmount));
                              }
                              continue;
                           }
                        }
                     }
                     §§goto(addr304);
                  }
               }
            }
            _loc2_.startBtnLabel = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.startButton.capital");
            if(_loc9_ && Boolean(_loc2_))
            {
            }
            addr112:
            _loc2_.startBtnTooltip = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.startButton.tooltip");
            §§goto(addr118);
         }
         _loc2_.abortBtnTooltip = LocaUtils.getString("rcl.miniLayer.infraUpgrade","rcl.miniLayer.infraUpgrade.cancelButton.tooltip");
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            §§goto(addr112);
         }
         §§goto(addr118);
      }
      
      private function get playerResourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._userResourceProxy);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     this._userResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._userResourceProxy;
         return §§pop();
      }
   }
}

