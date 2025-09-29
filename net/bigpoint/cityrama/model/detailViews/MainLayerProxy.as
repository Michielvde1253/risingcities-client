package net.bigpoint.cityrama.model.detailViews
{
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.departmentBook.vo.ProfessionalDepartmentSlotVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DepartmentDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.GoodRequireVo;
   import net.bigpoint.cityrama.model.detailViews.vo.OptionsDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentSelectionVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentialDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ShopDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.SimpleItemVo;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyInfoProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IBillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   import net.bigpoint.cityrama.model.improvement.ImprovementProxy;
   import net.bigpoint.cityrama.model.mastery.BuildingMasteryProxy;
   import net.bigpoint.cityrama.model.needsSystem.vo.ResidentialNeedPopupVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.optionsMenu.vo.OptionsListItemVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentDetailVo;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedRequireDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedStackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.NeedStackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MainLayerProxy extends Proxy
   {
      public static const NAME:String = "MainLayerProxy";
      
      public static const ENERGY:String = "ENERGY";
      
      public static const MOOD:String = "MOOD";
      
      private static const RENT_OUT:String = "RENT_OUT";
      
      private static const NEED_OUT:String = "NEED_OUT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "MainLayerProxy";
         if(!(_loc1_ && _loc1_))
         {
            ENERGY = "ENERGY";
            if(!(_loc1_ && _loc1_))
            {
               MOOD = "MOOD";
               if(_loc2_ || _loc1_)
               {
               }
            }
            RENT_OUT = "RENT_OUT";
            if(!_loc1_)
            {
               NEED_OUT = "NEED_OUT";
            }
         }
      }
      
      private var _playerResourceProxy:PlayerResourceProxy;
      
      private var _goStP:PlayerGoodsStockProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _globalStatProxy:GlobalBalanceProxy;
      
      private var _coP:GameConfigProxy;
      
      private var _needMatrixProxy:NeedMatrixProxy;
      
      private var _storage:SharedObject;
      
      private var _eventProxy:EventProxy;
      
      private var _professionalProxy:ProfessionalProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _featureProxy:FeatureProxy;
      
      private var _buildingMasteryProxy:BuildingMasteryProxy;
      
      public function MainLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super(param1,param2);
            if(_loc4_ || _loc3_)
            {
               this._storage = SharedObject.getLocal(OptionsMenuProxy.NAME);
            }
         }
      }
      
      public static function sortSecurityGradesOnOrderId(param1:ConfigSecurityGradeDTO, param2:ConfigSecurityGradeDTO) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1.orderId);
            if(_loc4_ || MainLayerProxy)
            {
               §§push(param2.orderId);
               if(_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc4_)
                     {
                        addr69:
                        §§push(-1);
                        if(!(_loc3_ && MainLayerProxy))
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     §§push(param1.orderId);
                  }
                  §§goto(addr79);
               }
               addr61:
               if(§§pop() < §§pop())
               {
                  if(_loc4_ || Boolean(param2))
                  {
                     §§goto(addr69);
                  }
                  §§goto(addr79);
               }
               addr79:
               return §§pop();
               §§push(0);
            }
            §§goto(addr61);
            §§push(param2.orderId);
         }
         §§push(1);
         if(_loc4_ || MainLayerProxy)
         {
            return §§pop();
         }
         §§goto(addr79);
      }
      
      private static function getBillboardEffects(param1:BillboardObjectVo, param2:String, param3:BillboardObjectVo = null) : SimpleItemVo
      {
         var _loc18_:Boolean = true;
         var _loc19_:Boolean = false;
         var _loc4_:SimpleItemVo = null;
         var _loc7_:ConfigPhaseDTO = null;
         var _loc8_:ConfigPhaseDTO = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc10_:ConfigOutputDTO = null;
         var _loc11_:* = null;
         var _loc12_:* = null;
         var _loc13_:* = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc14_:* = 0;
         var _loc15_:* = param1.configPlayfieldItemVo.constructionPhases;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc15_,_loc14_));
            if(!_loc19_)
            {
               if(§§pop())
               {
                  _loc7_ = §§nextvalue(_loc14_,_loc15_);
                  if(_loc7_.phaseType == ServerPhaseTypes.CREATE_ACTIVATE)
                  {
                     if(!_loc19_)
                     {
                        var _loc16_:int = 0;
                        if(_loc18_)
                        {
                           for each(_loc9_ in _loc7_.listEntryOutputs)
                           {
                              §§push(_loc9_.type);
                              if(_loc18_ || Boolean(param2))
                              {
                                 §§push(ServerOutputConstants.RESOURCE);
                                 if(_loc18_ || Boolean(param2))
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc19_ && Boolean(param1)))
                                       {
                                          §§push(param2);
                                          if(!_loc19_)
                                          {
                                             §§push(ENERGY);
                                             if(!(_loc19_ && Boolean(param1)))
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   addr254:
                                                   if(!_loc19_)
                                                   {
                                                      §§push(_loc9_.resourceConfig);
                                                      if(_loc18_ || Boolean(param2))
                                                      {
                                                         §§push(§§pop().type);
                                                         if(_loc19_)
                                                         {
                                                         }
                                                      }
                                                      addr287:
                                                      §§push(§§pop().type);
                                                      §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                                   }
                                                   §§push(-1);
                                                   if(!(_loc19_ && Boolean(param2)))
                                                   {
                                                      addr262:
                                                      _loc6_ = §§pop();
                                                      if(!_loc19_)
                                                      {
                                                         §§push(_loc9_.outputAmount);
                                                         if(_loc18_)
                                                         {
                                                            addr270:
                                                            addr269:
                                                            §§push(§§pop() * -1);
                                                            if(_loc18_ || Boolean(param3))
                                                            {
                                                            }
                                                            addr281:
                                                            _loc5_ = §§pop();
                                                            if(_loc18_)
                                                            {
                                                               continue;
                                                            }
                                                            addr298:
                                                            §§push(1);
                                                         }
                                                         addr278:
                                                         §§push(§§pop());
                                                         if(_loc18_)
                                                         {
                                                            §§goto(addr281);
                                                         }
                                                         addr307:
                                                         _loc5_ = §§pop();
                                                      }
                                                      continue;
                                                   }
                                                   _loc6_ = §§pop();
                                                   if(!_loc18_)
                                                   {
                                                      continue;
                                                   }
                                                   addr302:
                                                   §§push(_loc9_.outputAmount);
                                                   if(!_loc19_)
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr307);
                                                }
                                                else
                                                {
                                                   §§push(param2);
                                                   if(_loc18_)
                                                   {
                                                   }
                                                }
                                                addr242:
                                                §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                                if(!(_loc19_ && Boolean(param3)))
                                                {
                                                   addr251:
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(!_loc19_)
                                                      {
                                                         §§goto(addr254);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr287);
                                                      §§push(_loc9_.resourceConfig);
                                                   }
                                                   §§goto(addr302);
                                                }
                                             }
                                          }
                                          §§push(MOOD);
                                          if(_loc18_ || Boolean(param1))
                                          {
                                             if(§§pop() != §§pop())
                                             {
                                                continue;
                                             }
                                             if(!_loc19_)
                                             {
                                                addr235:
                                                §§push(_loc9_.resourceConfig);
                                                if(!_loc19_)
                                                {
                                                   §§push(§§pop().type);
                                                   if(_loc18_)
                                                   {
                                                      §§goto(addr242);
                                                   }
                                                }
                                                §§goto(addr287);
                                             }
                                             §§goto(addr298);
                                          }
                                       }
                                       addr164:
                                    }
                                    continue;
                                 }
                                 addr290:
                                 if(§§pop() != §§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc18_ || Boolean(param2))
                                 {
                                    §§goto(addr298);
                                 }
                                 §§goto(addr302);
                              }
                              §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                              if(!_loc19_)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc18_)
                                    {
                                       §§push(-1);
                                       if(_loc18_ || Boolean(param3))
                                       {
                                          _loc6_ = §§pop();
                                          if(!_loc19_)
                                          {
                                             §§push(_loc9_.outputAmount);
                                             if(_loc18_)
                                             {
                                                §§push(-1);
                                                if(_loc18_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc18_)
                                                   {
                                                   }
                                                   addr161:
                                                   _loc5_ = §§pop();
                                                   if(_loc18_)
                                                   {
                                                      §§goto(addr164);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr302);
                                                   }
                                                }
                                                §§goto(addr270);
                                             }
                                             §§push(§§pop());
                                             if(_loc18_)
                                             {
                                                §§goto(addr161);
                                             }
                                             else
                                             {
                                                addr214:
                                                §§push(§§pop());
                                                if(_loc18_)
                                                {
                                                   _loc5_ = §§pop();
                                                   if(_loc18_)
                                                   {
                                                      §§goto(addr164);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr235);
                                                   }
                                                }
                                                §§goto(addr278);
                                             }
                                          }
                                          §§goto(addr254);
                                       }
                                       §§goto(addr262);
                                    }
                                    §§goto(addr298);
                                 }
                                 else
                                 {
                                    §§push(_loc9_.resourceConfig);
                                    if(_loc18_)
                                    {
                                       §§push(§§pop().type);
                                       if(!(_loc19_ && Boolean(param1)))
                                       {
                                          §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                          if(!_loc19_)
                                          {
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc18_ || Boolean(param3))
                                                {
                                                   §§push(1);
                                                   if(!(_loc19_ && Boolean(param2)))
                                                   {
                                                      _loc6_ = §§pop();
                                                      if(!(_loc18_ || Boolean(param1)))
                                                      {
                                                         continue;
                                                      }
                                                      §§push(_loc9_.outputAmount);
                                                      if(_loc18_ || Boolean(param3))
                                                      {
                                                         §§goto(addr214);
                                                      }
                                                      §§goto(addr269);
                                                   }
                                                   §§goto(addr254);
                                                }
                                             }
                                             §§goto(addr164);
                                          }
                                          §§goto(addr251);
                                       }
                                       §§goto(addr287);
                                    }
                                 }
                                 §§goto(addr287);
                              }
                              §§goto(addr290);
                           }
                        }
                     }
                  }
                  continue;
               }
               if(!(_loc19_ && Boolean(param1)))
               {
                  if(!_loc19_)
                  {
                     if(!(_loc19_ && Boolean(param2)))
                     {
                        §§push(0);
                        if(_loc18_ || Boolean(param2))
                        {
                           _loc14_ = §§pop();
                           if(_loc18_)
                           {
                              _loc15_ = param1.configPlayfieldItemVo.activePhases;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc15_,_loc14_));
                                 break loop0;
                              }
                           }
                        }
                        loop4:
                        while(true)
                        {
                           loop11:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(_loc5_);
                                 if(!(_loc19_ && Boolean(param3)))
                                 {
                                    §§push(_loc5_);
                                    if(_loc18_)
                                    {
                                       §§push(§§pop() * ImprovementProxy.getCompletePercentValueForTag(param1,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY));
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(_loc18_)
                                    {
                                       §§push(§§pop());
                                       if(_loc19_ && MainLayerProxy)
                                       {
                                       }
                                       addr780:
                                       _loc5_ = §§pop();
                                       if(!(_loc19_ && MainLayerProxy))
                                       {
                                          addr788:
                                          while(true)
                                          {
                                             §§push(Math.ceil(_loc5_));
                                             addr792:
                                             while(true)
                                             {
                                                _loc5_ = §§pop();
                                                if(!(_loc19_ && Boolean(param3)))
                                                {
                                                   while(true)
                                                   {
                                                      §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy"));
                                                      if(_loc18_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc19_)
                                                         {
                                                            break;
                                                         }
                                                         addr1009:
                                                         while(true)
                                                         {
                                                            _loc14_ = §§pop();
                                                            if(!_loc19_)
                                                            {
                                                               §§push(ENERGY);
                                                               if(_loc18_ || Boolean(param3))
                                                               {
                                                                  §§push(_loc14_);
                                                                  if(!(_loc19_ && Boolean(param3)))
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(_loc19_ && Boolean(param1))
                                                                        {
                                                                        }
                                                                        addr1063:
                                                                        continue loop4;
                                                                     }
                                                                     §§push(MOOD);
                                                                     addr1055:
                                                                     §§push(1);
                                                                     if(_loc19_ && MainLayerProxy)
                                                                     {
                                                                        continue loop4;
                                                                     }
                                                                     §§goto(addr1063);
                                                                  }
                                                                  addr1054:
                                                                  if(§§pop() !== §§pop())
                                                                  {
                                                                     continue loop4;
                                                                  }
                                                                  §§goto(addr1055);
                                                               }
                                                               §§goto(addr1054);
                                                               §§push(_loc14_);
                                                            }
                                                            §§push(0);
                                                            if(_loc18_ || MainLayerProxy)
                                                            {
                                                               continue loop4;
                                                            }
                                                            §§goto(addr1063);
                                                         }
                                                      }
                                                      break;
                                                   }
                                                   _loc11_ = §§pop();
                                                   if(_loc18_ || Boolean(param2))
                                                   {
                                                      break;
                                                   }
                                                   break loop4;
                                                   addr800:
                                                }
                                                break;
                                             }
                                             _loc4_ = new SimpleItemVo(null,_loc5_,0,"energy_icon","gui_resources_icons",_loc11_,null,_loc6_);
                                             if(_loc18_ || Boolean(param2))
                                             {
                                                break loop4;
                                             }
                                             break loop11;
                                          }
                                          addr788:
                                       }
                                       break loop4;
                                    }
                                    addr760:
                                    §§push(§§pop() + Math.ceil(_loc5_ * BuildingMasteryProxy.getCompletePercentValueForTag(param3 as BillboardObjectVo,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY)));
                                    if(!(_loc19_ && Boolean(param1)))
                                    {
                                       §§goto(addr780);
                                    }
                                    §§goto(addr792);
                                 }
                                 _loc5_ = §§pop();
                                 if(_loc18_ || Boolean(param2))
                                 {
                                    if(param1.buildingDTO != null)
                                    {
                                       if(!(_loc19_ && Boolean(param3)))
                                       {
                                          §§push(_loc5_);
                                          if(_loc18_)
                                          {
                                             §§push(§§pop() + Math.ceil(_loc5_ * BuildingMasteryProxy.getCompletePercentValueForTag(param1 as BillboardObjectVo,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY)));
                                             if(!(_loc19_ && Boolean(param1)))
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc18_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr780);
                                             }
                                          }
                                          §§goto(addr792);
                                       }
                                    }
                                    else if(param3 != null)
                                    {
                                       if(_loc18_)
                                       {
                                          §§push(_loc5_);
                                          if(!(_loc19_ && MainLayerProxy))
                                          {
                                             §§goto(addr760);
                                          }
                                          §§goto(addr780);
                                       }
                                       break loop4;
                                    }
                                    §§goto(addr788);
                                 }
                                 §§goto(addr800);
                              case 1:
                                 if(param1.buildingDTO != null)
                                 {
                                    if(!(_loc19_ && Boolean(param1)))
                                    {
                                       §§push(_loc5_);
                                       if(!_loc18_)
                                       {
                                          addr914:
                                          _loc5_ = §§pop();
                                          if(_loc18_)
                                          {
                                          }
                                          break;
                                       }
                                       §§push(§§pop() + Math.ceil(_loc5_ * BuildingMasteryProxy.getCompletePercentValueForTag(param1 as BillboardObjectVo,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY)));
                                       if(!(_loc19_ && Boolean(param3)))
                                       {
                                          _loc5_ = §§pop();
                                          if(_loc18_)
                                          {
                                          }
                                       }
                                       addr925:
                                       §§push(_loc5_);
                                       if(_loc18_)
                                       {
                                          §§push(§§pop() * ImprovementProxy.getCompletePercentValueForTag(param1,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY));
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc18_ || Boolean(param2))
                                       {
                                          §§push(§§pop());
                                          if(_loc18_)
                                          {
                                             _loc5_ = §§pop();
                                             if(!_loc19_)
                                             {
                                                break;
                                             }
                                          }
                                       }
                                       addr952:
                                       _loc5_ = §§pop();
                                       if(!(_loc19_ && MainLayerProxy))
                                       {
                                          §§push("layer_sad_icon");
                                          if(_loc18_)
                                          {
                                             _loc12_ = §§pop();
                                             if(_loc18_)
                                             {
                                                §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood"));
                                                if(!(_loc19_ && Boolean(param1)))
                                                {
                                                   §§push(§§pop());
                                                }
                                                _loc13_ = §§pop();
                                                if(_loc19_ && Boolean(param1))
                                                {
                                                }
                                             }
                                             if(_loc6_ > 0)
                                             {
                                                if(_loc19_)
                                                {
                                                }
                                             }
                                          }
                                          addr992:
                                          _loc12_ = §§pop();
                                       }
                                       §§goto(addr992);
                                       §§push("layer_happyness_icon");
                                    }
                                    addr993:
                                    _loc4_ = new SimpleItemVo(null,_loc5_,0,_loc12_,"gui_resources_icons",_loc13_,null,_loc6_);
                                    break loop4;
                                 }
                                 if(param3 != null)
                                 {
                                    if(_loc18_ || Boolean(param3))
                                    {
                                       §§push(_loc5_);
                                       if(!(_loc19_ && MainLayerProxy))
                                       {
                                          §§push(§§pop() + Math.ceil(_loc5_ * BuildingMasteryProxy.getCompletePercentValueForTag(param3 as BillboardObjectVo,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY)));
                                          if(!(_loc19_ && Boolean(param2)))
                                          {
                                             §§goto(addr914);
                                          }
                                          §§goto(addr952);
                                       }
                                       §§goto(addr925);
                                    }
                                    §§goto(addr993);
                                 }
                                 §§push(_loc5_);
                                 if(_loc18_ || Boolean(param1))
                                 {
                                 }
                                 §§goto(addr925);
                           }
                           §§goto(addr925);
                        }
                        return _loc4_;
                     }
                     while(true)
                     {
                        §§goto(addr788);
                     }
                  }
                  addr668:
                  if(_loc18_)
                  {
                     §§goto(addr1009);
                     §§push(param2);
                  }
                  §§goto(addr788);
               }
               §§goto(addr668);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc8_ = §§nextvalue(_loc14_,_loc15_);
               if(_loc8_.phaseType == ServerPhaseTypes.ACTIVATION)
               {
                  if(!(_loc19_ && Boolean(param3)))
                  {
                     _loc16_ = 0;
                     if(!(_loc19_ && Boolean(param1)))
                     {
                        for each(_loc10_ in _loc8_.listEntryOutputs)
                        {
                           §§push(_loc10_.type);
                           if(!_loc19_)
                           {
                              §§push(ServerOutputConstants.RESOURCE);
                              if(!(_loc19_ && MainLayerProxy))
                              {
                                 if(§§pop() != §§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc18_)
                                 {
                                    §§push(param2);
                                    if(_loc18_ || Boolean(param3))
                                    {
                                       §§push(ENERGY);
                                       if(_loc18_ || Boolean(param3))
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc18_ || MainLayerProxy)
                                             {
                                                §§push(_loc10_.resourceConfig);
                                                if(_loc18_ || Boolean(param1))
                                                {
                                                   §§push(§§pop().type);
                                                   if(_loc18_ || MainLayerProxy)
                                                   {
                                                   }
                                                   addr589:
                                                   if(§§pop() == §§pop())
                                                   {
                                                      addr632:
                                                      if(_loc18_ || Boolean(param1))
                                                      {
                                                         §§push(-1);
                                                         if(!_loc19_)
                                                         {
                                                            addr600:
                                                            _loc6_ = §§pop();
                                                            if(!(_loc19_ && MainLayerProxy))
                                                            {
                                                               §§push(_loc10_.outputAmount);
                                                               if(_loc18_ || Boolean(param3))
                                                               {
                                                                  addr618:
                                                                  §§push(§§pop() * -1);
                                                                  if(_loc18_ || Boolean(param3))
                                                                  {
                                                                     addr626:
                                                                     §§push(§§pop());
                                                                     if(!_loc19_)
                                                                     {
                                                                        addr629:
                                                                        _loc5_ = §§pop();
                                                                        if(_loc18_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr660:
                                                                  _loc5_ = §§pop();
                                                                  continue;
                                                               }
                                                               addr659:
                                                               §§goto(addr660);
                                                               §§push(§§pop());
                                                            }
                                                         }
                                                      }
                                                      continue;
                                                   }
                                                   §§push(_loc10_.resourceConfig);
                                                   addr647:
                                                   _loc6_ = §§pop();
                                                   if(_loc19_ && MainLayerProxy)
                                                   {
                                                      continue;
                                                   }
                                                }
                                                addr638:
                                                if(§§pop().type != ServerResConst.RESOURCE_HAPPINESS_POSITIVE)
                                                {
                                                   continue;
                                                }
                                                if(!(_loc18_ || Boolean(param2)))
                                                {
                                                   continue;
                                                }
                                             }
                                             addr646:
                                             §§goto(addr647);
                                             §§push(1);
                                          }
                                          else
                                          {
                                             §§push(param2);
                                             if(_loc19_ && Boolean(param2))
                                             {
                                             }
                                          }
                                          addr585:
                                          §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                          if(_loc18_)
                                          {
                                             §§goto(addr589);
                                          }
                                          §§goto(addr638);
                                       }
                                       addr450:
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc18_ || Boolean(param3))
                                          {
                                             §§push(-1);
                                             if(!_loc19_)
                                             {
                                                _loc6_ = §§pop();
                                                if(_loc18_ || Boolean(param2))
                                                {
                                                   §§push(_loc10_.outputAmount);
                                                   if(!_loc19_)
                                                   {
                                                      §§push(-1);
                                                      if(_loc18_ || Boolean(param3))
                                                      {
                                                         §§push(§§pop() * §§pop());
                                                         if(_loc18_ || Boolean(param3))
                                                         {
                                                         }
                                                         §§goto(addr629);
                                                      }
                                                      §§goto(addr618);
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc18_ || Boolean(param1))
                                                   {
                                                      _loc5_ = §§pop();
                                                      if(_loc19_)
                                                      {
                                                         addr532:
                                                         §§push(1);
                                                         if(!_loc19_)
                                                         {
                                                            _loc6_ = §§pop();
                                                            if(_loc18_)
                                                            {
                                                               §§push(_loc10_.outputAmount);
                                                               if(_loc18_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc18_ || Boolean(param3))
                                                                  {
                                                                  }
                                                                  §§goto(addr626);
                                                               }
                                                               _loc5_ = §§pop();
                                                               if(_loc19_ && MainLayerProxy)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr632);
                                                         }
                                                         §§goto(addr589);
                                                      }
                                                   }
                                                   §§goto(addr659);
                                                }
                                                addr558:
                                                continue;
                                             }
                                             §§goto(addr600);
                                          }
                                          addr573:
                                          §§push(_loc10_.resourceConfig);
                                          if(_loc18_ || Boolean(param2))
                                          {
                                             §§push(§§pop().type);
                                             if(_loc18_)
                                             {
                                                §§goto(addr585);
                                             }
                                             §§goto(addr638);
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc10_.resourceConfig);
                                          if(_loc18_)
                                          {
                                             §§push(§§pop().type);
                                             if(_loc18_ || Boolean(param3))
                                             {
                                                §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                                if(_loc18_)
                                                {
                                                }
                                                §§goto(addr638);
                                             }
                                             §§goto(addr585);
                                          }
                                       }
                                       §§goto(addr638);
                                    }
                                    §§push(MOOD);
                                    if(!_loc19_)
                                    {
                                       if(§§pop() != §§pop())
                                       {
                                          continue;
                                       }
                                       if(_loc18_)
                                       {
                                          §§goto(addr573);
                                       }
                                       §§goto(addr646);
                                    }
                                    §§goto(addr589);
                                 }
                                 §§push(_loc10_.outputAmount);
                                 if(_loc18_)
                                 {
                                    §§goto(addr659);
                                 }
                                 §§goto(addr618);
                              }
                              addr517:
                              if(§§pop() == §§pop())
                              {
                                 if(_loc18_ || MainLayerProxy)
                                 {
                                    §§goto(addr532);
                                 }
                                 §§goto(addr632);
                              }
                              §§goto(addr558);
                           }
                           §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                           if(!_loc19_)
                           {
                              §§goto(addr450);
                           }
                           §§goto(addr517);
                        }
                     }
                  }
               }
               continue;
            }
            §§goto(addr667);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.onRegister();
            if(_loc1_)
            {
               this._playerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr133);
            }
            this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
            if(_loc1_ || _loc1_)
            {
               this._globalStatProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
               if(_loc1_)
               {
                  this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  if(_loc1_)
                  {
                     this._needMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr133);
            }
            §§goto(addr148);
         }
         this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr133);
         }
         addr133:
         this._professionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
         if(!(_loc2_ && _loc1_))
         {
            addr148:
            this._buildingMasteryProxy = facade.retrieveProxy(BuildingMasteryProxy.NAME) as BuildingMasteryProxy;
         }
      }
      
      public function getResidentialDetailViewVo(param1:ResidentialFieldObjectVo) : ResidentialDetailViewVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:* = NaN;
         var _loc2_:Object = new Object();
         if(!(_loc6_ && Boolean(param1)))
         {
            _loc2_.gfxId = param1.buildingDTO.config.gfxId;
            if(_loc5_)
            {
               _loc2_.libName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(param1.buildingDTO.config);
               if(_loc5_)
               {
                  _loc2_.localeId = param1.configPlayfieldItemVo.localeId;
                  if(_loc5_ || _loc3_)
                  {
                     _loc2_.upgradePrice = param1.getUpgradeInstantFinishCost() + this.getNextUpgradeInstantFinishCost(param1.configPlayfieldItemVo.nextConfigId);
                     if(!_loc6_)
                     {
                        _loc2_.hasEnoughDD = this._playerResourceProxy.realCurrency >= _loc2_.upgradePrice;
                        if(_loc5_)
                        {
                           _loc2_.upgradeCurrentLevel = param1.currentLevel;
                           if(!(_loc6_ && _loc3_))
                           {
                              if(param1.maxLevel > param1.currentLevel)
                              {
                                 if(_loc5_)
                                 {
                                 }
                                 addr354:
                                 _loc2_.needIncome = this.getActualResidentialOutcome(param1.configPlayfieldItemVo,param1,NEED_OUT);
                                 if(!_loc6_)
                                 {
                                    addr364:
                                    _loc2_.ep = this.goodStockProxy.hasEnoughPermits();
                                    if(_loc5_ || Boolean(this))
                                    {
                                    }
                                    addr402:
                                    _loc2_.masteryChallenge = this._buildingMasteryProxy.getMasteryComponentVo(param1.buildingDTO);
                                 }
                                 addr389:
                                 _loc2_.energy = getBillboardEffects(param1,ENERGY);
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    §§goto(addr402);
                                 }
                              }
                              else
                              {
                                 _loc2_.upgradeNextLevel = param1.currentLevel;
                                 if(_loc5_ || _loc3_)
                                 {
                                    addr120:
                                    _loc2_.upgradeMaxLevel = param1.maxLevel;
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr297:
                                    _loc2_.currentTime = this._timerProxy.currentTimeStamp;
                                    if(!_loc6_)
                                    {
                                       addr304:
                                       _loc2_.needs = this.getNeeds(param1);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          addr316:
                                          _loc2_.residents = this.getCurrentResidentInfos(param1.configPlayfieldItemVo,param1);
                                          if(_loc5_)
                                          {
                                             addr325:
                                             _loc2_.residentChange = this._featureProxy.residentChangeUnlocked;
                                             if(_loc6_ && _loc3_)
                                             {
                                             }
                                          }
                                          §§goto(addr389);
                                       }
                                       _loc2_.rentIncome = this.getActualResidentialOutcome(param1.configPlayfieldItemVo,param1,RENT_OUT);
                                       if(_loc6_)
                                       {
                                       }
                                       §§goto(addr354);
                                    }
                                    §§goto(addr402);
                                 }
                              }
                              addr178:
                              §§push(param1.residentialPhase);
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 addr188:
                                 if(§§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       addr191:
                                       §§push(param1.residentialPhase);
                                    }
                                    §§goto(addr364);
                                 }
                                 §§goto(addr304);
                              }
                              §§push(§§pop().config.durationConfig.duration);
                              if(_loc5_)
                              {
                                 §§push(§§pop());
                                 if(_loc6_)
                                 {
                                 }
                                 addr270:
                                 _loc4_ = §§pop();
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    addr282:
                                    _loc4_ = Math.ceil(_loc4_);
                                    if(!_loc6_)
                                    {
                                       _loc2_.cycleLength = _loc4_;
                                       if(_loc5_)
                                       {
                                          _loc2_.endTime = param1.residentialPhase.expirationTime;
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr354);
                                       }
                                       §§goto(addr316);
                                    }
                                    §§goto(addr297);
                                 }
                                 §§goto(addr325);
                              }
                              §§push(§§pop());
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 _loc4_ = §§pop();
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    §§push(§§pop() + Math.ceil(_loc4_ * BuildingMasteryProxy.getCompletePercentValueForTag(param1,ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY,ServerTagConstants.TIME)));
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop());
                                       if(_loc5_)
                                       {
                                       }
                                       addr258:
                                       §§push(§§pop() + §§pop() * ImprovementProxy.getCompletePercentValueForTag(param1,ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY));
                                       if(!_loc6_)
                                       {
                                          §§push(§§pop());
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                       §§goto(addr270);
                                    }
                                 }
                                 §§goto(addr282);
                              }
                              §§push(§§pop());
                              if(!(_loc6_ && _loc3_))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                 }
                              }
                              §§goto(addr258);
                           }
                           _loc2_.mood = getBillboardEffects(param1,MOOD);
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              §§goto(addr354);
                           }
                        }
                        _loc2_.upgradeNextLevel = param1.currentLevel + 1;
                        if(_loc5_ || _loc3_)
                        {
                           §§goto(addr120);
                        }
                        §§goto(addr304);
                     }
                  }
               }
               _loc2_.residentChangeLevel = this._featureProxy.residentChangeUnlockLevel;
               if(!_loc6_)
               {
                  §§goto(addr304);
               }
               §§goto(addr364);
            }
            §§goto(addr409);
         }
         _loc2_.upgradeCountTotal = param1.maxHarvestUpgradeCount;
         if(!(_loc6_ && Boolean(this)))
         {
            _loc2_.harvestCount = param1.harvestUpgradeCount > param1.maxHarvestUpgradeCount ? param1.maxHarvestUpgradeCount : param1.harvestUpgradeCount;
            if(_loc5_ || Boolean(param1))
            {
               §§push(param1.isInBuildMode);
               if(!_loc6_)
               {
                  §§push(!§§pop());
                  if(!_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                        }
                     }
                     §§goto(addr188);
                  }
               }
               §§pop();
               if(!_loc6_)
               {
                  §§goto(addr178);
               }
               §§goto(addr354);
            }
            addr409:
            var _loc3_:ResidentialDetailViewVo = new ResidentialDetailViewVo(_loc2_,param1);
            if(_loc5_ || Boolean(_loc2_))
            {
               if(param1.configPlayfieldItemVo.nextConfigId != 0)
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     _loc3_.nextResidentialDetail = this.createNextResidential(param1);
                  }
               }
            }
            return _loc3_;
         }
         §§goto(addr191);
      }
      
      public function getProductionDetailViewVo(param1:ProductionFieldObjectVo) : ProductionDetailViewVo
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc3_:ProductionGoodObjectVo = null;
         var _loc4_:ProductionGoodObjectVo = null;
         var _loc5_:ProductionDetailViewVo = null;
         var _loc6_:ProductionGoodObjectVo = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc8_:* = false;
         var _loc9_:ProductionGoodObjectVo = null;
         var _loc10_:* = 0;
         var _loc11_:GoodRequireVo = null;
         if(_loc17_)
         {
            ConfigFactory.buildProductionFieldObjectVo(param1);
         }
         var _loc2_:Object = new Object();
         if(_loc17_ || Boolean(this))
         {
            _loc2_.globalUserLevel = this._playerResourceProxy.userLevel;
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               _loc2_.pfoVo = param1;
               if(_loc17_)
               {
                  _loc2_.gfxId = param1.buildingDTO.config.gfxId;
                  if(_loc16_)
                  {
                  }
                  addr87:
                  _loc2_.upgradePrice = param1.getUpgradeInstantFinishCost() + this.getNextUpgradeInstantFinishCost(param1.configPlayfieldItemVo.nextConfigId);
                  if(_loc17_ || Boolean(_loc3_))
                  {
                  }
                  addr208:
                  _loc2_.currentTime = this._timerProxy.currentTimeStamp;
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     addr220:
                     _loc2_.productionOptions = this.getProductionOptions(param1);
                  }
                  var _loc12_:* = 0;
                  var _loc13_:* = _loc2_.productionOptions;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc13_,_loc12_));
                     if(!_loc16_)
                     {
                        if(§§pop())
                        {
                           _loc3_ = §§nextvalue(_loc12_,_loc13_);
                           if(!(_loc16_ && Boolean(_loc3_)))
                           {
                              _loc3_.productionIncome = this.getActualProductionOutcome(_loc3_);
                           }
                           continue;
                        }
                        if(!_loc16_)
                        {
                           if(_loc17_ || Boolean(_loc2_))
                           {
                              if(!(_loc16_ && Boolean(_loc3_)))
                              {
                                 §§push(param1.isIdle);
                                 if(!_loc16_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc16_)
                                       {
                                          _loc2_.endTime = param1.currentProductionPhase.expirationTime;
                                          if(!_loc16_)
                                          {
                                             addr535:
                                             §§push(0);
                                             if(!(_loc16_ && Boolean(this)))
                                             {
                                                _loc12_ = §§pop();
                                                if(_loc17_)
                                                {
                                                   _loc13_ = _loc2_.productionOptions;
                                                   addr585:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc13_,_loc12_));
                                                      if(!(_loc16_ && Boolean(_loc2_)))
                                                      {
                                                         break loop0;
                                                      }
                                                      break;
                                                   }
                                                   loop3:
                                                   while(§§pop())
                                                   {
                                                      _loc4_ = §§nextvalue(_loc12_,_loc13_);
                                                      if(!_loc16_)
                                                      {
                                                         var _loc14_:int = 0;
                                                         if(_loc17_)
                                                         {
                                                            for each(_loc11_ in _loc4_.requiredGoods)
                                                            {
                                                               if(_loc17_ || Boolean(this))
                                                               {
                                                                  this.goodStockProxy.setCurrentStockForGoodObjectVo(_loc11_.goodObjectVo);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         continue loop3;
                                                      }
                                                   }
                                                   addr585:
                                                   addr386:
                                                }
                                                addr400:
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   addr534:
                                                   §§push(0);
                                                }
                                             }
                                             _loc12_ = §§pop();
                                             if(_loc16_)
                                             {
                                             }
                                             addr587:
                                             if(_loc16_ && Boolean(_loc2_))
                                             {
                                             }
                                             addr616:
                                             _loc2_.cpp = this._playerResourceProxy.productionPoints;
                                             if(!_loc16_)
                                             {
                                                _loc2_.eventGfxId = this._eventProxy.currentRunningEventQuestGfxId;
                                                if(_loc16_)
                                                {
                                                }
                                                _loc5_ = new ProductionDetailViewVo(_loc2_);
                                                §§goto(addr635);
                                             }
                                          }
                                       }
                                       _loc2_.mood = getBillboardEffects(param1,MOOD);
                                       if(_loc16_)
                                       {
                                       }
                                       §§goto(addr616);
                                    }
                                    else
                                    {
                                       §§push(false);
                                    }
                                    §§goto(addr630);
                                 }
                                 _loc8_ = §§pop();
                                 if(!(_loc16_ && Boolean(this)))
                                 {
                                    §§push(0);
                                    if(!(_loc16_ && Boolean(_loc3_)))
                                    {
                                       _loc12_ = §§pop();
                                       if(_loc17_)
                                       {
                                          _loc13_ = _loc2_.productionOptions;
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc13_,_loc12_));
                                             if(_loc17_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc16_)
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   _loc9_ = §§nextvalue(_loc12_,_loc13_);
                                                   §§push(_loc9_.config.isEventGood);
                                                   if(!(_loc16_ && Boolean(_loc2_)))
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         continue;
                                                      }
                                                      addr455:
                                                      if(_loc17_)
                                                      {
                                                         §§push(true);
                                                      }
                                                   }
                                                   _loc8_ = §§pop();
                                                   §§goto(addr455);
                                                }
                                                addr462:
                                                if(_loc17_ || Boolean(param1))
                                                {
                                                   _loc2_.endTime = 0;
                                                   if(_loc17_ || Boolean(param1))
                                                   {
                                                      §§push(int(this._storage.data[param1.buildingDTO.id]));
                                                      if(_loc17_ || Boolean(_loc2_))
                                                      {
                                                         _loc10_ = §§pop();
                                                         §§push(_loc10_);
                                                      }
                                                      §§push(§§pop());
                                                      if(!_loc16_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc16_ && Boolean(_loc2_)))
                                                            {
                                                               §§pop();
                                                               if(!_loc16_)
                                                               {
                                                                  §§push(_loc8_);
                                                                  if(_loc17_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr517:
                                                         if(§§pop())
                                                         {
                                                            if(_loc17_)
                                                            {
                                                            }
                                                            addr530:
                                                         }
                                                         else
                                                         {
                                                            _loc2_.cpi = -1;
                                                         }
                                                      }
                                                      §§goto(addr517);
                                                      §§push(!§§pop());
                                                   }
                                                   _loc2_.cpi = _loc10_;
                                                   if(_loc17_ || Boolean(param1))
                                                   {
                                                      §§goto(addr530);
                                                   }
                                                }
                                                §§goto(addr534);
                                             }
                                             §§goto(addr585);
                                          }
                                       }
                                    }
                                    §§goto(addr535);
                                 }
                                 addr630:
                                 _loc2_.eventLocaleId = this._eventProxy.currentRunningEventQuestLocaleId;
                                 §§goto(addr635);
                              }
                              _loc2_.energy = getBillboardEffects(param1,ENERGY);
                              if(!(_loc16_ && Boolean(param1)))
                              {
                                 §§goto(addr535);
                              }
                              addr635:
                              if(!_loc16_)
                              {
                                 if(param1.configPlayfieldItemVo.nextConfigId != 0)
                                 {
                                    if(!(_loc16_ && Boolean(param1)))
                                    {
                                       _loc5_.nextProductionDetail = this.createNextProduction(param1);
                                    }
                                 }
                              }
                              return _loc5_;
                           }
                           addr538:
                           _loc13_ = ProductionFieldObjectVo(param1).produceAbleGoods;
                           §§goto(addr584);
                        }
                        §§goto(addr587);
                     }
                     break;
                  }
                  while(true)
                  {
                     if(!§§pop())
                     {
                        if(!_loc16_)
                        {
                           if(!_loc16_)
                           {
                              §§goto(addr400);
                           }
                           §§goto(addr538);
                        }
                        else
                        {
                           §§goto(addr462);
                        }
                     }
                     else
                     {
                        _loc6_ = §§nextvalue(_loc12_,_loc13_);
                        if(!_loc16_)
                        {
                           _loc14_ = 0;
                           if(!(_loc16_ && Boolean(_loc3_)))
                           {
                              for each(_loc7_ in param1.currentProductionPhase.config.listEntryOutputs)
                              {
                                 §§push(_loc7_.goodConfig);
                                 if(!(_loc16_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(!_loc16_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc16_ && Boolean(_loc2_)))
                                          {
                                             §§pop();
                                             if(!_loc17_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc7_.goodConfig);
                                          }
                                       }
                                    }
                                    addr368:
                                    if(§§pop())
                                    {
                                       if(!(_loc16_ && Boolean(_loc3_)))
                                       {
                                          _loc2_.cpi = _loc2_.productionOptions.indexOf(_loc6_);
                                       }
                                    }
                                    continue;
                                 }
                                 §§goto(addr368);
                                 §§push(§§pop() == _loc6_.config);
                              }
                           }
                        }
                        §§goto(addr386);
                     }
                     §§goto(addr585);
                  }
               }
               _loc2_.hasEnoughDD = this._playerResourceProxy.realCurrency >= _loc2_.upgradePrice;
               if(_loc16_ && Boolean(_loc2_))
               {
               }
               addr169:
               _loc2_.upgradeMaxLevel = param1.maxLevel;
               if(!(_loc16_ && Boolean(_loc3_)))
               {
                  _loc2_.upgradeCountTotal = param1.maxHarvestUpgradeCount;
                  if(_loc17_)
                  {
                  }
                  §§goto(addr220);
               }
               _loc2_.harvestCount = param1.harvestUpgradeCount > param1.maxHarvestUpgradeCount ? param1.maxHarvestUpgradeCount : param1.harvestUpgradeCount;
               if(_loc16_ && Boolean(param1))
               {
               }
               §§goto(addr208);
               addr157:
            }
            _loc2_.upgradeCurrentLevel = param1.currentLevel;
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               §§push(param1.maxLevel);
               if(_loc17_ || Boolean(this))
               {
                  if(§§pop() > param1.currentLevel)
                  {
                     if(_loc17_ || Boolean(_loc3_))
                     {
                        _loc2_.upgradeNextLevel = param1.currentLevel + 1;
                        if(_loc17_)
                        {
                        }
                     }
                  }
                  else
                  {
                     _loc2_.upgradeNextLevel = param1.currentLevel;
                     if(_loc17_ || Boolean(param1))
                     {
                        §§goto(addr169);
                     }
                  }
               }
               §§goto(addr208);
            }
            §§goto(addr157);
         }
         _loc2_.localeId = param1.configPlayfieldItemVo.localeId;
         if(_loc17_)
         {
            §§goto(addr87);
         }
         §§goto(addr169);
      }
      
      public function getShopDetailViewVo(param1:ShopFieldObjectVo, param2:Boolean = true) : ShopDetailViewVo
      {
         var _loc22_:Boolean = false;
         var _loc23_:Boolean = true;
         var _loc7_:ConfigNeedDTO = null;
         var _loc8_:ConfigOutputDTO = null;
         var _loc9_:ConfigNeedStackDTO = null;
         var _loc10_:ConfigGoodDTO = null;
         var _loc11_:GoodObjectVo = null;
         var _loc12_:NeedStackDTO = null;
         var _loc13_:ConfigPlayfieldItemDTO = null;
         var _loc3_:ShopDetailViewVo = new ShopDetailViewVo();
         if(_loc23_)
         {
            if(param1.buildingDTO != null)
            {
               if(_loc23_ || Boolean(this))
               {
                  _loc3_.buildingID = param1.buildingDTO.id;
                  if(_loc22_ && Boolean(param1))
                  {
                  }
               }
               addr71:
               _loc3_.localeId = param1.configPlayfieldItemVo.localeId;
               if(!_loc22_)
               {
                  addr78:
                  _loc3_.currentLevel = param1.currentLevel;
               }
            }
            _loc3_.gfxID = param1.configPlayfieldItemVo.gfxId;
            if(!_loc22_)
            {
               §§goto(addr71);
            }
            §§goto(addr78);
         }
         var _loc4_:Vector.<GoodObjectVo> = new Vector.<GoodObjectVo>();
         var _loc5_:Vector.<ShopStockGoodVo> = new Vector.<ShopStockGoodVo>();
         var _loc6_:* = false;
         var _loc14_:* = 0;
         var _loc15_:* = param1.configPlayfieldItemVo.needShopConfigs;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc15_,_loc14_));
            if(_loc23_)
            {
               if(!§§pop())
               {
                  if(_loc23_ || param2)
                  {
                     if(_loc23_ || Boolean(param1))
                     {
                        if(_loc23_)
                        {
                           §§push(0);
                           if(_loc23_)
                           {
                              _loc14_ = §§pop();
                              if(_loc23_)
                              {
                              }
                              §§goto(addr637);
                           }
                           if(§§pop() > param1.currentLevel)
                           {
                              if(_loc23_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr637);
                           }
                           else
                           {
                              _loc3_.nextLevel = param1.currentLevel;
                              if(!_loc22_)
                              {
                                 addr608:
                                 _loc3_.radiusX = param1.satisfyRange.width;
                                 if(!_loc22_)
                                 {
                                    _loc3_.radiusY = param1.satisfyRange.height;
                                    if(_loc23_)
                                    {
                                       §§goto(addr622);
                                    }
                                 }
                                 §§goto(addr706);
                              }
                           }
                           §§goto(addr643);
                        }
                        _loc3_.nextLevel = param1.currentLevel + 1;
                        if(!(_loc22_ && Boolean(_loc3_)))
                        {
                           §§goto(addr608);
                        }
                        addr622:
                        _loc3_.storageInterests = _loc4_;
                        if(!_loc22_)
                        {
                           _loc3_.storeStock = _loc5_;
                           if(_loc23_ || Boolean(this))
                           {
                              §§goto(addr637);
                           }
                        }
                        addr637:
                        §§goto(addr573);
                     }
                     _loc15_ = param1.configPlayfieldItemVo.globalBuffs;
                     while(true)
                     {
                        §§push(§§hasnext(_loc15_,_loc14_));
                        break loop0;
                     }
                  }
                  addr573:
                  if(_loc23_)
                  {
                     §§push(param1.maxLevel);
                  }
                  _loc3_.upgradeMaxLevel = param1.maxLevel;
               }
               _loc7_ = §§nextvalue(_loc14_,_loc15_);
               if(_loc23_ || Boolean(_loc3_))
               {
                  var _loc16_:int = 0;
                  if(!(_loc22_ && Boolean(_loc3_)))
                  {
                     for each(_loc9_ in _loc7_.requiredGoods)
                     {
                        if(_loc23_ || Boolean(param1))
                        {
                           _loc3_.maxStock = _loc9_.maxStack;
                           if(_loc22_)
                           {
                              continue;
                           }
                        }
                        var _loc18_:int = 0;
                        if(_loc23_ || param2)
                        {
                           for each(_loc10_ in this.configProxy.config.goods)
                           {
                              if(_loc23_)
                              {
                                 §§push(_loc9_.configOutout.goodConfig == null);
                                 if(!_loc22_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc23_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc23_ || Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                    addr203:
                                    if(!§§pop())
                                    {
                                       continue;
                                    }
                                    addr204:
                                    _loc11_ = this.goodStockProxy.getGoodByConfigId(_loc10_.id);
                                    if(!_loc22_)
                                    {
                                       _loc4_.push(_loc11_);
                                       if(!(_loc22_ && Boolean(_loc3_)))
                                       {
                                          §§push(false);
                                          if(!_loc22_)
                                          {
                                             _loc6_ = §§pop();
                                             if(!(_loc23_ || Boolean(this)))
                                             {
                                                continue;
                                             }
                                          }
                                          addr288:
                                          if(!§§pop())
                                          {
                                             if(_loc23_)
                                             {
                                                _loc5_.push(new ShopStockGoodVo(_loc11_,0,_loc9_.maxStack,_loc9_.configOutout.outputAmount * this._globalStatProxy.happinessOutputModifier));
                                             }
                                          }
                                          continue;
                                       }
                                       addr287:
                                       §§goto(addr288);
                                       §§push(_loc6_);
                                    }
                                    var _loc20_:int = 0;
                                    if(!_loc22_)
                                    {
                                       for each(_loc12_ in param1.sellableNeedStack)
                                       {
                                          if(_loc12_.configId == _loc9_.id)
                                          {
                                             if(!_loc22_)
                                             {
                                                _loc5_.push(new ShopStockGoodVo(_loc11_,_loc12_.amount,_loc9_.maxStack,_loc9_.configOutout.outputAmount * this._globalStatProxy.happinessOutputModifier));
                                                if(_loc23_)
                                                {
                                                   _loc6_ = true;
                                                }
                                             }
                                          }
                                       }
                                    }
                                    if(_loc22_ && Boolean(_loc3_))
                                    {
                                       continue;
                                    }
                                    §§goto(addr287);
                                 }
                                 §§pop();
                                 if(_loc23_)
                                 {
                                 }
                                 §§goto(addr204);
                              }
                              §§goto(addr203);
                              §§push(_loc10_.id == _loc9_.configOutout.goodConfig.id);
                           }
                        }
                     }
                  }
               }
               continue;
               if(!_loc22_)
               {
                  addr643:
                  if(param2)
                  {
                     if(!(_loc22_ && param2))
                     {
                        _loc13_ = this.configProxy.config.items[param1.configPlayfieldItemVo.nextConfigId];
                        if(_loc13_)
                        {
                           if(!(_loc22_ && param2))
                           {
                              _loc3_.nextLevelData = this.getShopDetailViewVo(new ShopFieldObjectVo(_loc13_),false);
                              if(_loc22_)
                              {
                              }
                           }
                        }
                        else
                        {
                           _loc3_.nextLevelData = null;
                        }
                     }
                     addr706:
                     _loc3_.hasEnoughDD = this._playerResourceProxy.realCurrency >= _loc3_.upgradeMMPrice;
                  }
                  _loc3_.upgradeMMPrice = Math.ceil(param1.instantUpgradeStartCosts + this.getNextUpgradeInstantFinishCost(param1.configPlayfieldItemVo.nextConfigId));
                  if(_loc23_)
                  {
                     §§goto(addr706);
                  }
               }
               return _loc3_;
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               §§goto(addr572);
            }
            else
            {
               _loc8_ = §§nextvalue(_loc14_,_loc15_);
               §§push(_loc8_.type);
               if(_loc23_)
               {
                  §§push(ServerOutputConstants.RESOURCE);
                  if(_loc23_ || Boolean(this))
                  {
                     if(§§pop() != §§pop())
                     {
                        continue;
                     }
                     if(_loc23_ || Boolean(_loc3_))
                     {
                        §§push(_loc8_.resourceConfig);
                        if(_loc23_)
                        {
                           §§push(§§pop().type);
                           if(_loc23_ || Boolean(_loc3_))
                           {
                              addr446:
                              §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                              if(!(_loc22_ && Boolean(this)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc23_ || Boolean(this))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc22_ && Boolean(this)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc22_ && Boolean(this)))
                                          {
                                             §§pop();
                                             if(_loc22_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc8_.resourceConfig);
                                             if(_loc22_)
                                             {
                                             }
                                             addr525:
                                             if(§§pop().type != ServerResConst.RESOURCE_HAPPINESS_POSITIVE)
                                             {
                                                continue;
                                             }
                                             if(_loc22_ && param2)
                                             {
                                                continue;
                                             }
                                             addr537:
                                             §§push(_loc3_);
                                             §§push(_loc8_.outputAmount);
                                             if(!(_loc22_ && Boolean(param1)))
                                             {
                                                if(_loc8_.resourceConfig.type == ServerResConst.RESOURCE_HAPPINESS_NEGATIVE)
                                                {
                                                   if(_loc23_ || Boolean(this))
                                                   {
                                                   }
                                                   addr569:
                                                   §§pop().currentMood = §§pop();
                                                   continue;
                                                }
                                                §§push(1);
                                                addr567:
                                                §§goto(addr569);
                                                §§push(§§pop() * §§pop());
                                             }
                                             §§push(-1);
                                             if(!_loc22_)
                                             {
                                                §§push(§§pop());
                                             }
                                             else
                                             {
                                                §§goto(addr567);
                                             }
                                             §§goto(addr567);
                                          }
                                          addr520:
                                          §§pop();
                                          if(_loc23_)
                                          {
                                             addr523:
                                             §§goto(addr525);
                                             §§push(_loc8_.resourceConfig);
                                          }
                                          §§goto(addr537);
                                       }
                                       addr449:
                                       if(§§pop())
                                       {
                                          if(!(_loc22_ && Boolean(this)))
                                          {
                                             §§push(_loc3_);
                                             §§push(_loc8_.outputAmount);
                                             if(!(_loc22_ && param2))
                                             {
                                                if(_loc8_.resourceConfig.type == ServerResConst.RESOURCE_ENERGY_NEGATIVE)
                                                {
                                                   if(_loc23_)
                                                   {
                                                      addr483:
                                                      §§push(-1);
                                                      if(_loc23_)
                                                      {
                                                         §§push(§§pop());
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(1);
                                                }
                                                §§goto(addr483);
                                                §§push(§§pop());
                                             }
                                             §§pop().currentEnergy = §§pop();
                                             if(!(_loc23_ || Boolean(_loc3_)))
                                             {
                                                continue;
                                             }
                                          }
                                          §§goto(addr523);
                                       }
                                    }
                                    addr517:
                                    if(!§§pop())
                                    {
                                       if(_loc23_)
                                       {
                                          §§goto(addr520);
                                       }
                                    }
                                    §§goto(addr525);
                                 }
                                 addr516:
                                 §§goto(addr517);
                                 §§push(§§pop());
                              }
                              §§push(§§pop() == §§pop());
                              if(_loc23_)
                              {
                                 §§goto(addr449);
                              }
                              §§goto(addr516);
                           }
                        }
                        §§push(§§pop().type);
                        if(!(_loc22_ && Boolean(param1)))
                        {
                           §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                           if(_loc23_)
                           {
                              §§goto(addr446);
                           }
                        }
                        §§goto(addr525);
                     }
                     §§push(_loc8_.resourceConfig);
                     if(!(_loc22_ && Boolean(this)))
                     {
                        §§push(§§pop().type);
                        if(_loc23_)
                        {
                        }
                     }
                     §§goto(addr525);
                  }
                  addr508:
                  §§push(§§pop() == §§pop());
                  if(_loc23_ || Boolean(this))
                  {
                     §§goto(addr516);
                  }
                  §§goto(addr525);
               }
               §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
               if(!_loc22_)
               {
                  §§goto(addr508);
               }
               §§goto(addr525);
            }
         }
      }
      
      public function getDepartmentDetailViewVo(param1:String) : DepartmentDetailViewVo
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc6_:* = null;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:Object = new Object();
         var _loc4_:Vector.<InfrastructureBuildingFieldObject> = _loc2_.getInfrastructureBuildingByDepartmentTag(param1);
         §§push(_loc4_ == null);
         if(!_loc12_)
         {
            if(!§§pop())
            {
               if(_loc12_)
               {
               }
            }
            addr54:
            if(§§pop())
            {
               if(_loc11_ || Boolean(param1))
               {
                  §§goto(addr62);
               }
            }
            var _loc5_:InfrastructureBuildingFieldObjectVo = _loc4_[0].emergencyFieldObjectVo as InfrastructureBuildingFieldObjectVo;
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               _loc3_.id = _loc5_.id;
               if(!(_loc12_ && Boolean(this)))
               {
                  _loc3_.type = param1;
                  if(_loc11_ || Boolean(_loc3_))
                  {
                     _loc3_.gfxId = _loc5_.configPlayfieldItemVo.gfxId;
                     if(_loc12_)
                     {
                     }
                     addr178:
                     if(_loc5_.maxUpgradeLevel > _loc5_.currentLevel)
                     {
                        if(!_loc12_)
                        {
                           addr185:
                           _loc3_.upgradeNextLevel = _loc5_.currentLevel + 1;
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              addr198:
                           }
                        }
                     }
                     else
                     {
                        _loc3_.upgradeNextLevel = _loc5_.currentLevel;
                     }
                     var _loc10_:* = param1;
                     addr203:
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§push(ServerTagConstants.FIRE_DEPARTMENT);
                        if(_loc11_)
                        {
                           §§push(_loc10_);
                           if(!_loc12_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc12_)
                                 {
                                    §§push(0);
                                    if(_loc11_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                 if(!_loc12_)
                                 {
                                    §§push(_loc10_);
                                    if(_loc12_ && Boolean(param1))
                                    {
                                    }
                                    addr300:
                                    if(§§pop() === §§pop())
                                    {
                                       addr301:
                                       §§push(2);
                                       if(!(_loc12_ && Boolean(_loc3_)))
                                       {
                                          addr309:
                                       }
                                    }
                                    else
                                    {
                                       §§push(3);
                                    }
                                 }
                              }
                              §§goto(addr314);
                           }
                           if(§§pop() === §§pop())
                           {
                              if(_loc12_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr314);
                           }
                           else
                           {
                              §§push(ServerTagConstants.HOSPITAL);
                           }
                           §§goto(addr301);
                        }
                        §§goto(addr300);
                        §§push(_loc10_);
                     }
                     §§push(1);
                     if(!_loc11_)
                     {
                        §§goto(addr309);
                     }
                     addr314:
                     switch(§§pop())
                     {
                        case 0:
                           §§push("icon_fire");
                           if(!_loc12_)
                           {
                              _loc6_ = §§pop();
                              if(_loc11_ || Boolean(param1))
                              {
                              }
                              addr318:
                              _loc3_.headerIcon = _loc6_;
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 _loc3_.maxSlots = _loc5_.configPlayfieldItemVo.maxProfessionalAmount;
                                 if(_loc11_ || Boolean(_loc2_))
                                 {
                                 }
                                 break;
                              }
                              _loc3_.slotList = this.getDepartmentProfessionals(_loc5_,_loc3_.maxSlots);
                              break;
                           }
                           addr226:
                           _loc6_ = §§pop();
                           if(_loc12_)
                           {
                           }
                           §§goto(addr318);
                           addr240:
                           §§goto(addr318);
                        case 1:
                           §§push("icon_police");
                           if(_loc12_ && Boolean(this))
                           {
                              addr232:
                              _loc6_ = §§pop();
                              if(_loc12_ && Boolean(_loc2_))
                              {
                              }
                              break;
                           }
                           §§goto(addr226);
                           §§goto(addr240);
                        case 2:
                           §§goto(addr232);
                           §§push("icon_hospital");
                        default:
                           §§goto(addr318);
                     }
                     var _loc7_:Vector.<ProfessionalDTO> = this._professionalProxy.getProfessionalsByDepartment(param1);
                     if(!(_loc12_ && Boolean(_loc2_)))
                     {
                        _loc3_.currentSlots = _loc7_.length;
                        if(_loc11_ || Boolean(this))
                        {
                        }
                        §§goto(addr380);
                     }
                     _loc3_.configSecurityGrades = _loc5_.configPlayfieldItemVo.configSecurityGrades.sort(sortSecurityGradesOnOrderId);
                     if(_loc11_)
                     {
                        addr380:
                        _loc3_.attributePoints = this.getAttributePoints(_loc7_,ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
                        if(!_loc12_)
                        {
                           _loc3_.maxAttributePoints = this.getMaxAttributePoints(ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
                           if(!(_loc12_ && Boolean(_loc3_)))
                           {
                              _loc3_.buildingSizeX = _loc5_.objectSize.x;
                              if(_loc12_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr419);
                        }
                        _loc3_.buildingSizeY = _loc5_.objectSize.y;
                        §§goto(addr419);
                     }
                     addr419:
                     var _loc8_:Vector.<String> = new Vector.<String>();
                     _loc8_.push(ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
                     if(_loc11_)
                     {
                        _loc3_.thresholds = this.getThresholds(_loc8_);
                        if(!(_loc12_ && Boolean(_loc2_)))
                        {
                           if(_loc5_.maxUpgradeLevel > _loc5_.currentLevel)
                           {
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 _loc3_.upgradeNextLevel = _loc5_.currentLevel + 1;
                                 if(_loc12_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              _loc3_.upgradeNextLevel = _loc5_.currentLevel;
                           }
                        }
                     }
                     var _loc9_:DepartmentDetailViewVo = new DepartmentDetailViewVo(_loc3_);
                     _loc9_.userRcStock = this._playerResourceProxy.realCurrency;
                     if(!_loc12_)
                     {
                        _loc9_.upgradeInstaFinishRCCost = _loc5_.getUpgradeInstantFinishCost();
                        if(_loc12_ && Boolean(param1))
                        {
                        }
                        §§goto(addr515);
                     }
                     if(_loc5_.configPlayfieldItemVo.nextConfigId != 0)
                     {
                        if(_loc11_)
                        {
                           _loc9_.nextDepartmentDetail = this.createNextDepartment(_loc5_);
                        }
                     }
                     addr515:
                     return _loc9_;
                     addr203:
                  }
                  _loc3_.libName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc5_.configPlayfieldItemVo);
                  if(_loc12_)
                  {
                  }
                  _loc3_.emergencyCount = _loc5_.emergenciesUpgradeCount > _loc5_.maxEmergenciesUpgradeCount ? _loc5_.maxEmergenciesUpgradeCount : _loc5_.emergenciesUpgradeCount;
                  addr144:
                  if(!_loc12_)
                  {
                     addr161:
                     _loc3_.upgradeCountTotal = _loc5_.maxEmergenciesUpgradeCount;
                     if(_loc12_)
                     {
                     }
                     §§goto(addr198);
                  }
                  §§goto(addr203);
               }
               _loc3_.departmentGfxId = EmergencyLayerProxy.getGfxIdByDepartment(param1);
               if(_loc11_)
               {
                  _loc3_.localeId = _loc5_.configPlayfieldItemVo.localeId;
                  if(!(_loc12_ && Boolean(this)))
                  {
                     _loc3_.upgradeCurrentLevel = _loc5_.currentLevel;
                     if(!_loc12_)
                     {
                        §§goto(addr144);
                     }
                     §§goto(addr185);
                  }
                  §§goto(addr161);
               }
               §§goto(addr203);
            }
            _loc3_.upgradeMaxLevel = _loc5_.maxUpgradeLevel;
            if(_loc11_ || Boolean(_loc2_))
            {
               §§goto(addr178);
            }
            §§goto(addr198);
         }
         §§pop();
         if(!(_loc12_ && Boolean(_loc2_)))
         {
            §§goto(addr54);
            §§push(_loc4_.length == 0);
         }
         addr62:
         throw new ArgumentError("invalid department: " + param1);
      }
      
      public function getOptionsDetails() : OptionsDetailViewVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:Object = {};
         var _loc2_:Array = [];
         var _loc3_:ServerStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         if(!_loc5_)
         {
            _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_SPARSE_TRAFFIC,_loc3_.uiDataDTO.lowTraffic));
            if(!_loc5_)
            {
               _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_LOW_QUALITY_GRAPHICS,_loc3_.uiDataDTO.lowGraphicsQuality));
               if(_loc4_ || Boolean(_loc2_))
               {
                  _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_TIPS,_loc3_.uiDataDTO.increasingTips));
                  if(_loc5_ && Boolean(_loc2_))
                  {
                  }
                  addr155:
                  _loc1_.sso = this._flashVarsProxy.isSsoUser;
               }
               addr95:
               _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_RC_VERIFICATION,_loc3_.uiDataDTO.rcVerification));
               if(!(_loc5_ && Boolean(this)))
               {
                  _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_DELAY_NOTIFICATION,_loc3_.uiDataDTO.fasterNotification));
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_FULLSCREEN_ACTIVE,_loc3_.uiDataDTO.fullscreenActive));
                     if(_loc4_)
                     {
                     }
                     §§goto(addr155);
                  }
               }
               _loc1_.list = _loc2_;
               if(_loc4_ || Boolean(_loc1_))
               {
                  §§goto(addr155);
               }
            }
            _loc2_.push(new OptionsListItemVo(OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_SIMBOLS,_loc3_.uiDataDTO.increasingSimbols));
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr95);
         }
         return new OptionsDetailViewVo(_loc1_);
      }
      
      public function getResidentSelectionVo(param1:ResidentialFieldObject, param2:Boolean = false) : ResidentSelectionVo
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:ResidentDetailVo = null;
         var _loc7_:ResidentVo = null;
         var _loc8_:ResidentVo = null;
         var _loc9_:ResidentDetailVo = null;
         var _loc3_:ResidentSelectionVo = new ResidentSelectionVo(param2);
         if(_loc13_ || Boolean(_loc3_))
         {
            if(param2)
            {
               if(_loc12_)
               {
               }
               §§goto(addr75);
            }
            §§goto(addr54);
         }
         _loc3_.currentResidents = param1.residentialFieldObjectVo.currentResidentType;
         if(_loc13_ || Boolean(this))
         {
            addr54:
            if(param1.billboardObjectVo.configPlayfieldItemVo.residents.length > 1)
            {
               if(!(_loc12_ && Boolean(this)))
               {
                  param1.billboardObjectVo.configPlayfieldItemVo.residents.sort(ArchitecturalBookProxy.sortResidents);
               }
            }
            §§goto(addr75);
         }
         addr75:
         var _loc4_:Vector.<ResidentDetailVo> = new Vector.<ResidentDetailVo>();
         var _loc6_:* = 0;
         for each(_loc7_ in param1.billboardObjectVo.configPlayfieldItemVo.residents)
         {
            if(!_loc12_)
            {
               if(this._playerResourceProxy.userLevel < _loc7_.minUserLevel)
               {
                  §§push(_loc6_);
                  if(_loc13_ || Boolean(this))
                  {
                     §§push(uint(§§pop() + 1));
                  }
                  _loc6_ = §§pop();
                  continue;
               }
               if(_loc12_ && Boolean(this))
               {
                  continue;
               }
            }
            _loc5_ = new ResidentDetailVo(_loc7_);
            _loc5_.movePossible = _loc7_.buildingLevel <= param1.billboardObjectVo.currentLevel;
            if(!_loc12_)
            {
               _loc4_.push(_loc5_);
            }
         }
         if(!_loc12_)
         {
            if(_loc6_ > 0)
            {
               if(_loc13_)
               {
               }
               §§goto(addr226);
            }
            §§goto(addr221);
         }
         _loc8_ = new ResidentVo("",int.MAX_VALUE,int.MAX_VALUE);
         if(!(_loc12_ && Boolean(param1)))
         {
            while(_loc6_ > 0)
            {
               _loc9_ = new ResidentDetailVo(_loc8_);
               _loc9_.locked = true;
               if(!_loc12_)
               {
                  _loc9_.movePossible = false;
                  if(!_loc13_)
                  {
                     continue;
                  }
                  _loc4_.push(_loc9_);
                  if(!_loc13_)
                  {
                     continue;
                  }
               }
               §§push(_loc6_);
               if(_loc13_ || Boolean(_loc3_))
               {
                  §§push(uint(§§pop() - 1));
               }
               _loc6_ = §§pop();
            }
         }
         addr221:
         _loc3_.residential = param1;
         if(_loc13_)
         {
            §§goto(addr226);
         }
         addr226:
         _loc3_.residents = _loc4_;
         return _loc3_;
      }
      
      public function getProductionOptions(param1:ProductionFieldObjectVo) : Vector.<ProductionGoodObjectVo>
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:ProductionGoodObjectVo = null;
         var _loc6_:Object = null;
         var _loc7_:* = NaN;
         var _loc2_:Vector.<ProductionGoodObjectVo> = ProductionFieldObjectVo(param1).produceAbleGoods;
         var _loc3_:Vector.<ProductionGoodObjectVo> = new Vector.<ProductionGoodObjectVo>();
         var _loc4_:Array = [];
         var _loc8_:int = 0;
         var _loc9_:* = _loc2_;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!_loc12_)
            {
               if(!§§pop())
               {
                  if(_loc13_ || Boolean(_loc2_))
                  {
                     if(_loc13_ || Boolean(param1))
                     {
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           _loc4_.sortOn("level",Array.NUMERIC);
                           if(!_loc12_)
                           {
                              _loc8_ = 0;
                              if(_loc13_)
                              {
                                 _loc9_ = _loc4_;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc9_,_loc8_));
                                    break loop0;
                                 }
                              }
                           }
                        }
                        §§goto(addr265);
                     }
                     §§goto(addr264);
                  }
                  §§goto(addr263);
               }
               else
               {
                  _loc5_ = §§nextvalue(_loc8_,_loc9_);
                  §§push(_loc5_.config.isEventGood);
                  if(!(_loc12_ && Boolean(param1)))
                  {
                     if(!§§pop())
                     {
                        _loc4_.push({
                           "obj":_loc5_,
                           "level":_loc5_.config.userLevelRequired
                        });
                        continue;
                     }
                     if(!(_loc12_ && Boolean(this)))
                     {
                        addr97:
                        §§push(param1.currentGoodInProduction);
                        if(_loc13_ || Boolean(_loc2_))
                        {
                           §§push(§§pop() == null);
                           if(_loc12_)
                           {
                           }
                           addr87:
                           §§pop();
                           if(_loc13_)
                           {
                              §§push(param1.currentGoodInProduction);
                           }
                        }
                        if(§§pop().id == _loc5_.config.id)
                        {
                           if(!(_loc12_ && Boolean(this)))
                           {
                              _loc4_.push({
                                 "obj":_loc5_,
                                 "level":_loc5_.config.userLevelRequired
                              });
                              if(!(_loc13_ || Boolean(_loc2_)))
                              {
                                 continue;
                              }
                           }
                        }
                        else
                        {
                           var _loc10_:int = 0;
                           if(!(_loc12_ && Boolean(param1)))
                           {
                              var _loc11_:* = this._eventProxy.currentListOfAvailableEventQuestGoodIds;
                              if(_loc13_)
                              {
                                 for each(_loc10_ in _loc11_)
                                 {
                                    §§push(_loc10_);
                                    if(!_loc12_)
                                    {
                                       §§push(§§pop());
                                       if(_loc13_)
                                       {
                                          _loc7_ = §§pop();
                                       }
                                       addr160:
                                       if(§§pop() != §§pop())
                                       {
                                          continue;
                                       }
                                       if(_loc13_)
                                       {
                                          _loc4_.push({
                                             "obj":_loc5_,
                                             "level":_loc5_.config.userLevelRequired
                                          });
                                       }
                                    }
                                    §§goto(addr160);
                                    §§push(_loc5_.config.id);
                                 }
                                 addr175:
                              }
                              §§goto(addr175);
                           }
                           if(!(_loc13_ || Boolean(_loc2_)))
                           {
                              continue;
                           }
                        }
                        addr184:
                        continue;
                     }
                     §§goto(addr184);
                  }
                  §§push(!§§pop());
                  if(_loc13_)
                  {
                     if(§§pop())
                     {
                        if(_loc13_)
                        {
                           §§goto(addr87);
                        }
                     }
                  }
                  §§goto(addr97);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               addr263:
               addr264:
               addr265:
            }
            _loc6_ = §§nextvalue(_loc8_,_loc9_);
            if(_loc13_ || Boolean(this))
            {
               _loc3_.push(_loc6_["obj"]);
            }
            continue;
            return _loc3_;
         }
      }
      
      private function getDepartmentProfessionals(param1:InfrastructureBuildingFieldObjectVo, param2:int) : Vector.<ProfessionalDepartmentSlotVo>
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc9_:Object = null;
         var _loc10_:ProfessionalDepartmentSlotVo = null;
         var _loc11_:ProfessionalDTO = null;
         var _loc12_:* = null;
         var _loc13_:* = null;
         var _loc14_:* = null;
         var _loc15_:String = null;
         var _loc3_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc4_:Vector.<ProfessionalDTO> = this._professionalProxy.getProfessionalsByDepartment(param1.department[0]);
         var _loc5_:Vector.<ProfessionalDepartmentSlotVo> = new Vector.<ProfessionalDepartmentSlotVo>();
         var _loc6_:* = false;
         var _loc7_:* = _loc3_.getAcademyList().length > 0;
         §§push(_loc7_);
         if(!(_loc16_ && Boolean(this)))
         {
            addr85:
            if(§§pop())
            {
               if(_loc17_)
               {
                  §§push(!_loc3_.getAcademyList()[0].academyFieldObjectVo.isUnderConstruction());
               }
            }
            var _loc8_:int = 0;
            loop0:
            while(true)
            {
               §§push(_loc8_);
               while(§§pop() < param2)
               {
                  §§push(_loc8_);
                  if(_loc16_)
                  {
                     continue;
                  }
                  _loc6_ = §§pop() >= _loc4_.length;
                  if(_loc16_)
                  {
                     break;
                  }
                  _loc9_ = new Object();
                  _loc9_.slotNr = _loc8_;
                  if(!_loc16_)
                  {
                     _loc9_.departmentGfx = EmergencyLayerProxy.getGfxIdByDepartment(param1.department[0]);
                     if(_loc17_)
                     {
                        _loc9_.activeAcademy = _loc7_;
                        if(_loc17_)
                        {
                        }
                     }
                     if(_loc6_)
                     {
                     }
                     addr391:
                     _loc10_ = new ProfessionalDepartmentSlotVo(_loc9_,_loc6_);
                     if(_loc17_ || Boolean(param2))
                     {
                        _loc5_.push(_loc10_);
                        if(!_loc16_)
                        {
                           _loc8_++;
                        }
                     }
                     continue loop0;
                  }
                  _loc11_ = _loc4_[_loc8_];
                  if(_loc11_.configSpecialisation != null)
                  {
                     if(_loc17_ || Boolean(param1))
                     {
                        _loc9_.profDep = _loc11_.configSpecialisation.department;
                        if(_loc17_ || Boolean(_loc3_))
                        {
                           _loc9_.profSpec = _loc11_.configSpecialisation.rank;
                           if(_loc17_ || Boolean(param2))
                           {
                           }
                           addr176:
                           _loc9_.profSpecLoca = _loc11_.configSpecialisation.locaId;
                           if(_loc17_ || Boolean(param1))
                           {
                           }
                           _loc9_.name = StringUtil.substitute(_loc13_,_loc14_,_loc15_);
                           if(!_loc16_)
                           {
                              addr374:
                              _loc9_.id = _loc11_.id;
                              if(_loc17_)
                              {
                              }
                              §§goto(addr391);
                           }
                        }
                        _loc9_.profSpecGfx = _loc11_.configSpecialisation.gfxId;
                        if(!(_loc16_ && Boolean(param1)))
                        {
                           §§goto(addr176);
                        }
                        addr269:
                        §§push(LocaUtils);
                        §§push("rcl.professions.firstnames.");
                        if(_loc17_)
                        {
                           §§push(§§pop() + _loc12_);
                        }
                        §§push("rcl.professions.firstnames.");
                        if(_loc17_ || Boolean(this))
                        {
                           §§push(§§pop() + _loc12_);
                           if(_loc17_ || Boolean(_loc3_))
                           {
                           }
                           addr301:
                           addr304:
                           §§push(§§pop().getString(§§pop(),§§pop() + _loc11_.name));
                           if(!(_loc16_ && Boolean(param2)))
                           {
                              §§push(§§pop());
                              if(_loc17_ || Boolean(this))
                              {
                              }
                              addr362:
                              _loc15_ = §§pop();
                              addr361:
                              if(!_loc16_)
                              {
                                 §§goto(addr176);
                              }
                              §§goto(addr391);
                           }
                           _loc14_ = §§pop();
                           if(_loc17_ || Boolean(param2))
                           {
                              §§push(LocaUtils);
                              §§push("rcl.professions.surnames.");
                              if(_loc17_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop() + _loc12_);
                              }
                              §§push("rcl.professions.surnames.");
                              if(!_loc16_)
                              {
                                 §§push(§§pop() + _loc12_);
                                 if(!(_loc16_ && Boolean(param2)))
                                 {
                                    §§push(§§pop() + ".");
                                    if(_loc17_)
                                    {
                                    }
                                 }
                                 addr358:
                                 §§push(§§pop().getString(§§pop(),§§pop()));
                                 if(!_loc16_)
                                 {
                                    §§goto(addr361);
                                 }
                                 §§goto(addr362);
                              }
                              §§goto(addr358);
                              §§push(§§pop() + _loc11_.surname);
                           }
                           §§goto(addr374);
                        }
                        §§push(§§pop() + ".");
                        if(_loc17_ || Boolean(_loc3_))
                        {
                           §§goto(addr301);
                        }
                        §§goto(addr304);
                     }
                     _loc9_.canLevelUp = _loc11_.canLevelUp;
                     §§goto(addr391);
                  }
                  _loc9_.operationsLeft = _loc11_.lifetime;
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     if(_loc11_.gender)
                     {
                        if(!(_loc16_ && Boolean(param2)))
                        {
                           §§push("male");
                           if(_loc17_)
                           {
                           }
                        }
                        §§goto(addr374);
                     }
                     else
                     {
                        §§push("female");
                     }
                     §§push(§§pop());
                     if(_loc17_)
                     {
                        _loc12_ = §§pop();
                        if(_loc17_ || Boolean(this))
                        {
                           _loc9_.lib = "gui_professionals_" + _loc12_;
                           if(_loc17_ || Boolean(param2))
                           {
                           }
                           §§goto(addr391);
                        }
                        _loc9_.img = "small_" + _loc11_.gfxId;
                        if(!_loc16_)
                        {
                           §§push(LocaUtils.getString("rcl.professions.nameconvention","rcl.professions.nameconvention.fistnamelastname"));
                           if(_loc17_)
                           {
                              §§push(§§pop());
                              if(!(_loc16_ && Boolean(_loc3_)))
                              {
                                 _loc13_ = §§pop();
                                 if(!_loc16_)
                                 {
                                    §§goto(addr269);
                                 }
                              }
                           }
                           §§goto(addr301);
                        }
                        §§goto(addr391);
                     }
                     §§goto(addr362);
                  }
                  §§goto(addr176);
               }
               return _loc5_;
            }
         }
         _loc7_ = §§pop();
         §§goto(addr85);
      }
      
      private function getAttributePoints(param1:Vector.<ProfessionalDTO>, param2:String) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ProfessionalDTO = null;
         var _loc3_:* = 0;
         for each(_loc4_ in param1)
         {
            if(_loc7_ || Boolean(param2))
            {
               §§push(_loc3_);
               if(!(_loc8_ && Boolean(param2)))
               {
                  §§push(§§pop() + this._professionalProxy.getAttributePointsByType(_loc4_,param2));
                  if(!_loc8_)
                  {
                     §§push(§§pop());
                  }
               }
               _loc3_ = §§pop();
            }
         }
         return _loc3_;
      }
      
      private function getMaxAttributePoints(param1:String) : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigProfessionalAttributeDTO = null;
         var _loc2_:* = 0;
         for each(_loc3_ in this.configProxy.config.professionalAttributes)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               if(_loc3_.attributeType == param1)
               {
                  if(_loc7_)
                  {
                  }
                  addr71:
                  break;
               }
               continue;
            }
            §§push(_loc3_.attributeThresholds.length * _loc3_.maxCap);
            if(!_loc7_)
            {
               §§push(§§pop());
            }
            _loc2_ = §§pop();
            §§goto(addr71);
         }
         return _loc2_;
      }
      
      private function getThresholds(param1:Vector.<String>) : Dictionary
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc4_:* = null;
         var _loc5_:ConfigProfessionalAttributeDTO = null;
         var _loc6_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:EmergencyInfoProxy = facade.retrieveProxy(EmergencyInfoProxy.NAME) as EmergencyInfoProxy;
         var _loc7_:int = 0;
         var _loc8_:* = this.configProxy.config.professionalAttributes;
         while(true)
         {
            §§push(§§hasnext(_loc8_,_loc7_));
            if(_loc14_)
            {
               if(!§§pop())
               {
                  if(_loc14_)
                  {
                     if(_loc14_ || Boolean(_loc3_))
                     {
                        §§goto(addr218);
                     }
                     §§goto(addr217);
                  }
                  addr217:
                  addr218:
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     _loc7_ = 0;
                     if(_loc14_)
                     {
                        _loc8_ = _loc2_;
                        if(_loc14_)
                        {
                        }
                        §§push(§§hasnext(_loc8_,_loc7_));
                        break;
                     }
                  }
               }
               _loc5_ = §§nextvalue(_loc7_,_loc8_);
               if(!(_loc13_ && Boolean(_loc3_)))
               {
                  var _loc9_:int = 0;
                  if(!_loc13_)
                  {
                     var _loc10_:* = param1;
                     if(_loc14_)
                     {
                        for each(_loc9_ in _loc10_)
                        {
                           §§push(_loc9_);
                           if(!_loc13_)
                           {
                              _loc4_ = §§pop();
                              if(_loc14_)
                              {
                                 §§push(_loc5_.attributeType);
                              }
                           }
                           if(§§pop() != _loc4_)
                           {
                              continue;
                           }
                           if(_loc13_ && Boolean(_loc3_))
                           {
                              continue;
                           }
                        }
                        addr157:
                     }
                     while(true)
                     {
                        var _loc11_:int = 0;
                        if(_loc14_ || Boolean(_loc2_))
                        {
                           for each(_loc6_ in _loc5_.attributeThresholds)
                           {
                              if(_loc14_ || Boolean(this))
                              {
                                 if(_loc2_[_loc4_] == null)
                                 {
                                    if(!(_loc14_ || Boolean(_loc2_)))
                                    {
                                       continue;
                                    }
                                    _loc2_[_loc4_] = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
                                    if(_loc13_ && Boolean(this))
                                    {
                                       continue;
                                    }
                                 }
                              }
                              _loc2_[_loc4_].push(_loc6_);
                           }
                        }
                        §§goto(addr157);
                     }
                  }
               }
               continue;
               return _loc2_;
            }
            break;
         }
         while(§§pop())
         {
            _loc4_ = §§nextname(_loc7_,_loc8_);
            if(!_loc13_)
            {
               _loc2_[_loc4_].sort(_loc3_.sortThresholds);
            }
         }
         §§goto(addr216);
      }
      
      private function createNextResidential(param1:ResidentialFieldObjectVo) : ResidentialDetailViewVo
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc5_:Object = null;
         var _loc6_:ConfigPhaseDTO = null;
         var _loc7_:ConfigPhaseDTO = null;
         var _loc8_:* = NaN;
         var _loc2_:ConfigPlayfieldItemDTO = this.configProxy.getConfigPlayfieldItemById(param1.configPlayfieldItemVo.nextConfigId);
         var _loc3_:ResidentialFieldObjectVo = new ResidentialFieldObjectVo(_loc2_);
         if(_loc11_ || Boolean(_loc3_))
         {
            IBillboardObjectVo(_loc3_).currentTimeStamp = this._timerProxy.currentTimeStamp;
            if(_loc11_)
            {
               _loc3_.configPlayfieldItemVo = _loc2_;
            }
         }
         var _loc4_:ResidentialFieldObjectVo = ConfigFactory.buildResidentialFieldObjectVo(_loc3_);
         _loc4_.matrixCoordinates = param1.matrixCoordinates;
         if(_loc11_)
         {
            _loc4_.currentResidents = param1.currentResidentType;
            if(!_loc12_)
            {
               _loc4_.currentImprovements = param1.currentImprovements;
               if(!_loc12_)
               {
                  this.needMatrixProxy.updateNeedsForSingleResidential(_loc4_);
                  if(_loc11_ || Boolean(this))
                  {
                  }
               }
               addr115:
               addr126:
               §§push(_loc4_ == null);
               if(_loc11_ || Boolean(param1))
               {
                  addr125:
                  §§push(!§§pop());
               }
               if(!§§pop())
               {
               }
               §§goto(addr337);
            }
            addr127:
            _loc5_ = new Object();
            _loc5_.gfxId = _loc2_.gfxId;
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               _loc5_.libName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc2_);
               if(_loc11_ || Boolean(this))
               {
                  _loc5_.localeId = _loc2_.localeId;
                  if(!_loc12_)
                  {
                     _loc5_.needs = this.getNeeds(_loc4_);
                     if(!_loc12_)
                     {
                        _loc5_.residents = this.getCurrentResidentInfos(_loc2_,_loc4_);
                        if(!_loc12_)
                        {
                           _loc5_.rentIncome = this.getActualResidentialOutcome(_loc2_,_loc4_,RENT_OUT,param1);
                           if(_loc12_ && Boolean(param1))
                           {
                           }
                        }
                        §§goto(addr221);
                     }
                  }
               }
               §§goto(addr207);
            }
            _loc5_.needIncome = this.getActualResidentialOutcome(_loc2_,_loc4_,NEED_OUT,param1);
            if(_loc11_)
            {
               addr207:
               _loc5_.mood = getBillboardEffects(_loc4_,MOOD,param1);
               if(_loc11_ || Boolean(_loc3_))
               {
                  addr221:
                  _loc5_.energy = getBillboardEffects(_loc4_,ENERGY,param1);
                  §§goto(addr228);
               }
               addr228:
               for each(_loc7_ in _loc4_.configPlayfieldItemVo.activePhases)
               {
                  if(_loc7_.phaseType == ServerPhaseTypes.RESIDENTIAL)
                  {
                     _loc6_ = _loc7_;
                     break;
                  }
               }
               if(!(_loc12_ && Boolean(_loc3_)))
               {
                  if(!_loc6_)
                  {
                     if(_loc11_)
                     {
                     }
                     addr322:
                     _loc5_.cycleLength = _loc8_;
                     if(_loc11_ || Boolean(param1))
                     {
                        §§goto(addr332);
                     }
                     else
                     {
                        addr337:
                        return null;
                     }
                  }
                  §§goto(addr271);
               }
               _loc6_ = param1.residentialPhase.config;
               addr271:
               §§push(_loc6_.durationConfig.duration);
               if(_loc11_)
               {
                  §§push(§§pop());
                  if(!_loc12_)
                  {
                     §§push(§§pop());
                     if(_loc11_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(_loc11_)
                        {
                           _loc8_ = §§pop();
                           if(_loc11_)
                           {
                              §§push(ImprovementProxy.getCompletePercentValueForTag(_loc4_,ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY));
                           }
                        }
                        §§push(§§pop() * §§pop());
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc12_)
                     {
                     }
                     addr305:
                     _loc8_ = §§pop();
                     if(_loc11_)
                     {
                        §§goto(addr319);
                     }
                     §§goto(addr322);
                  }
               }
               §§push(§§pop());
               if(!_loc12_)
               {
                  §§goto(addr305);
               }
               addr319:
               _loc8_ = Math.ceil(_loc8_);
               if(_loc12_)
               {
               }
               addr332:
               return new ResidentialDetailViewVo(_loc5_,null);
            }
            §§goto(addr221);
         }
         §§push(_loc2_ == null);
         if(!_loc12_)
         {
            §§push(!§§pop());
            if(!(_loc12_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  if(!_loc12_)
                  {
                     §§pop();
                     if(!(_loc12_ && Boolean(param1)))
                     {
                        §§goto(addr115);
                     }
                     §§goto(addr127);
                  }
               }
               §§goto(addr126);
            }
         }
         §§goto(addr125);
      }
      
      private function createNextProduction(param1:ProductionFieldObjectVo) : ProductionDetailViewVo
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc5_:Object = null;
         var _loc6_:ProductionGoodObjectVo = null;
         var _loc2_:ConfigPlayfieldItemDTO = this.configProxy.getConfigPlayfieldItemById(param1.configPlayfieldItemVo.nextConfigId);
         var _loc3_:ProductionFieldObjectVo = new ProductionFieldObjectVo(_loc2_);
         if(!_loc9_)
         {
            IBillboardObjectVo(_loc3_).currentTimeStamp = this._timerProxy.currentTimeStamp;
            if(_loc10_ || Boolean(param1))
            {
               _loc3_.configPlayfieldItemVo = _loc2_;
            }
         }
         var _loc4_:ProductionFieldObjectVo = ConfigFactory.buildProductionFieldObjectVo(_loc3_);
         _loc4_.matrixCoordinates = param1.matrixCoordinates;
         if(_loc10_)
         {
            §§push(_loc2_ == null);
            if(_loc10_ || Boolean(_loc3_))
            {
               §§push(!§§pop());
               if(_loc10_)
               {
               }
               §§goto(addr106);
            }
            if(§§pop())
            {
               if(!_loc9_)
               {
                  §§pop();
                  if(_loc10_ || Boolean(param1))
                  {
                     §§push(_loc4_ == null);
                     if(_loc9_ && Boolean(_loc3_))
                     {
                     }
                  }
               }
               §§push(!§§pop());
            }
            §§goto(addr106);
         }
         _loc5_ = new Object();
         _loc5_.gfxId = _loc2_.gfxId;
         if(!_loc9_)
         {
            _loc5_.localeId = _loc2_.localeId;
            if(_loc10_)
            {
               _loc5_.productionOptions = this.getProductionOptions(_loc4_);
            }
         }
         for each(_loc6_ in _loc5_.productionOptions)
         {
            _loc6_.productionIncome = this.getActualProductionOutcome(_loc6_);
         }
         if(!_loc9_)
         {
            _loc5_.mood = getBillboardEffects(_loc4_,MOOD);
            if(_loc9_ && Boolean(_loc2_))
            {
            }
            §§goto(addr185);
         }
         _loc5_.energy = getBillboardEffects(_loc4_,ENERGY);
         if(_loc10_ || Boolean(_loc2_))
         {
            addr185:
            return new ProductionDetailViewVo(_loc5_);
         }
         addr106:
         if(!§§pop())
         {
         }
         return null;
      }
      
      private function createNextDepartment(param1:InfrastructureBuildingFieldObjectVo) : DepartmentDetailViewVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Object = null;
         var _loc4_:Vector.<ProfessionalDTO> = null;
         var _loc5_:Vector.<String> = null;
         var _loc2_:ConfigPlayfieldItemDTO = this.configProxy.getConfigPlayfieldItemById(param1.configPlayfieldItemVo.nextConfigId);
         if(_loc6_)
         {
            if(_loc2_ != null)
            {
            }
            §§goto(addr197);
         }
         _loc3_ = new Object();
         if(!_loc7_)
         {
            _loc3_.type = param1.department[0];
            if(_loc7_)
            {
            }
            addr70:
            _loc3_.maxSlots = _loc2_.maxProfessionalAmount;
            if(_loc6_ || Boolean(_loc2_))
            {
               addr81:
               _loc3_.slotList = this.getDepartmentProfessionals(param1,_loc3_.maxSlots);
            }
            _loc4_ = this._professionalProxy.getProfessionalsByDepartment(param1.department[0]);
            if(!(_loc7_ && Boolean(this)))
            {
               _loc3_.currentSlots = _loc4_.length;
               if(!_loc7_)
               {
                  _loc3_.configSecurityGrades = _loc2_.configSecurityGrades.sort(sortSecurityGradesOnOrderId);
                  if(_loc7_)
                  {
                  }
                  §§goto(addr139);
               }
               _loc3_.attributePoints = this.getAttributePoints(_loc4_,ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§goto(addr139);
               }
               addr139:
               _loc3_.maxAttributePoints = this.getMaxAttributePoints(ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
               if(_loc7_)
               {
               }
               §§goto(addr158);
            }
            _loc3_.buildingSizeX = _loc2_.sizeX;
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               addr158:
               _loc3_.buildingSizeY = _loc2_.sizeY;
               _loc5_ = new Vector.<String>();
               _loc5_.push(ServerProfessionalConstants.ATTRIBUTE_PERCEPTION);
               if(!(_loc7_ && Boolean(param1)))
               {
                  _loc3_.thresholds = this.getThresholds(_loc5_);
                  if(_loc6_)
                  {
                     return new DepartmentDetailViewVo(_loc3_);
                  }
               }
               addr197:
               return null;
            }
            §§goto(addr139);
         }
         _loc3_.gfxId = _loc2_.gfxId;
         if(!_loc7_)
         {
            _loc3_.departmentGfxId = EmergencyLayerProxy.getGfxIdByDepartment(param1.department[0]);
            if(_loc6_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         §§goto(addr81);
      }
      
      private function getCurrentResidentInfos(param1:ConfigPlayfieldItemDTO, param2:ResidentialFieldObjectVo) : SimpleItemVo
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc3_:SimpleItemVo = null;
         var _loc4_:* = null;
         var _loc5_:Number = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = null;
         var _loc8_:* = null;
         var _loc9_:* = null;
         var _loc10_:* = null;
         §§push(param2.currentResidentType);
         if(_loc13_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc11_:* = §§pop();
         §§push(_loc11_);
         if(_loc13_ || Boolean(param2))
         {
            loop0:
            while(true)
            {
               var _loc12_:* = §§pop();
               if(!_loc14_)
               {
                  §§push(ServerResConst.RESOURCE_WORKERS);
                  if(!(_loc14_ && Boolean(_loc3_)))
                  {
                     §§push(_loc12_);
                     if(!(_loc14_ && Boolean(_loc3_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc14_ && Boolean(this)))
                           {
                              §§push(0);
                              if(_loc13_)
                              {
                              }
                           }
                           addr294:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.worker"));
                                 if(_loc13_)
                                 {
                                    §§push(§§pop());
                                    if(_loc14_)
                                    {
                                    }
                                    addr207:
                                    _loc9_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       break;
                                    }
                                    addr313:
                                    §§push(param1.maxResidents);
                                    if(_loc13_)
                                    {
                                       §§push(§§pop());
                                       if(_loc13_)
                                       {
                                          §§push(§§pop());
                                          if(_loc13_ || Boolean(param1))
                                          {
                                             _loc6_ = §§pop();
                                             if(_loc14_ && Boolean(param1))
                                             {
                                             }
                                             addr350:
                                             _loc5_ = §§pop();
                                             addr349:
                                             break loop0;
                                          }
                                          addr346:
                                          §§push(§§pop() * §§pop());
                                          if(_loc13_)
                                          {
                                             §§goto(addr349);
                                          }
                                          §§goto(addr350);
                                       }
                                    }
                                    §§goto(addr346);
                                    §§push(this._globalStatProxy.happinessOutputModifier);
                                 }
                                 _loc4_ = §§pop();
                                 if(_loc13_ || Boolean(this))
                                 {
                                    §§push("postit_icon_worker");
                                    if(!_loc14_)
                                    {
                                       _loc7_ = §§pop();
                                       if(_loc14_ && Boolean(param1))
                                       {
                                       }
                                       addr188:
                                       §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.residents.icon.richmen"));
                                       if(_loc13_ || Boolean(param2))
                                       {
                                          §§push(§§pop());
                                          if(_loc14_ && Boolean(param2))
                                          {
                                             continue;
                                          }
                                       }
                                       §§goto(addr207);
                                    }
                                    addr116:
                                    _loc7_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       §§push("gui_popups_residentialPopupNEW");
                                       if(!_loc14_)
                                       {
                                          addr122:
                                          _loc8_ = §§pop();
                                          if(_loc13_ || Boolean(this))
                                          {
                                          }
                                          addr185:
                                          _loc8_ = "gui_popups_residentialPopupNEW";
                                          addr184:
                                          if(!_loc14_)
                                          {
                                             §§goto(addr188);
                                          }
                                          §§goto(addr313);
                                       }
                                       addr181:
                                       _loc7_ = §§pop();
                                       if(_loc13_)
                                       {
                                          §§goto(addr184);
                                       }
                                       §§goto(addr207);
                                    }
                                    §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.residents.icon.academics"));
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       addr141:
                                       §§push(§§pop());
                                       if(!_loc13_)
                                       {
                                          addr160:
                                          §§push(§§pop());
                                          if(_loc13_)
                                          {
                                             addr163:
                                             _loc4_ = §§pop();
                                             if(!_loc14_)
                                             {
                                                §§push("resident_icon_richman");
                                                if(_loc13_ || Boolean(param1))
                                                {
                                                   §§goto(addr181);
                                                }
                                                §§goto(addr185);
                                             }
                                             break;
                                          }
                                          §§push(§§pop());
                                       }
                                    }
                                    _loc9_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       break;
                                    }
                                    break loop0;
                                 }
                                 §§push("gui_popups_residentialPopupNEW");
                                 if(_loc13_)
                                 {
                                    _loc8_ = §§pop();
                                    if(_loc13_)
                                    {
                                       §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.residents.icon.worker"));
                                       if(_loc13_)
                                       {
                                          §§push(§§pop());
                                          if(_loc13_)
                                          {
                                             _loc9_ = §§pop();
                                             if(!_loc14_)
                                             {
                                                break;
                                             }
                                          }
                                          §§goto(addr207);
                                       }
                                       §§goto(addr163);
                                    }
                                    §§goto(addr188);
                                 }
                                 else
                                 {
                                    §§goto(addr116);
                                 }
                              case 1:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.academics"));
                                 if(!(_loc14_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(_loc13_)
                                    {
                                       _loc4_ = §§pop();
                                       if(!_loc14_)
                                       {
                                          §§push("resident_icon_prof");
                                          if(!_loc14_)
                                          {
                                             §§goto(addr116);
                                          }
                                          §§goto(addr122);
                                       }
                                       §§goto(addr188);
                                    }
                                    §§goto(addr141);
                                 }
                                 §§goto(addr160);
                              case 2:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.richmen"));
                                 if(!(_loc13_ || Boolean(_loc3_)))
                                 {
                                    continue;
                                 }
                                 §§goto(addr160);
                           }
                           §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.residents.numbers"));
                           if(_loc13_)
                           {
                              §§goto(addr160);
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_ACADEMICS);
                           if(_loc14_ && Boolean(this))
                           {
                           }
                           addr279:
                           if(§§pop() !== _loc12_)
                           {
                              §§push(3);
                           }
                           §§goto(addr294);
                        }
                     }
                     addr270:
                     if(§§pop() === §§pop())
                     {
                        if(_loc13_)
                        {
                           §§push(1);
                           if(_loc14_)
                           {
                           }
                        }
                        §§goto(addr294);
                     }
                     else
                     {
                        §§goto(addr279);
                        §§push(ServerResConst.RESOURCE_RICHMEN);
                     }
                  }
                  §§push(_loc12_);
                  if(_loc13_ || Boolean(this))
                  {
                     §§goto(addr270);
                  }
                  §§goto(addr279);
               }
               §§push(2);
               if(_loc14_ && Boolean(param1))
               {
               }
               §§goto(addr294);
            }
            §§goto(addr351);
         }
         _loc10_ = §§pop();
         if(_loc13_ || Boolean(param2))
         {
            §§goto(addr207);
         }
         addr351:
         return new SimpleItemVo(_loc4_,_loc5_,_loc6_,_loc7_,_loc8_,_loc9_,_loc10_);
      }
      
      private function getActualResidentialOutcome(param1:ConfigPlayfieldItemDTO, param2:ResidentialFieldObjectVo, param3:String, param4:ResidentialFieldObjectVo = null) : SimpleItemVo
      {
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = true;
         var _loc5_:SimpleItemVo = null;
         var _loc6_:* = null;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = null;
         var _loc10_:* = null;
         var _loc11_:* = null;
         var _loc12_:* = null;
         var _loc13_:ConfigOutputDTO = null;
         var _loc14_:ResidentialNeedPopupVo = null;
         §§push(param3);
         loop0:
         while(true)
         {
            var _loc15_:* = §§pop();
            if(_loc19_)
            {
               loop1:
               while(true)
               {
                  §§push(RENT_OUT);
                  if(!(_loc18_ && Boolean(param1)))
                  {
                     §§push(_loc15_);
                     if(_loc19_)
                     {
                        loop2:
                        while(true)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc18_ && Boolean(this))
                              {
                              }
                              loop3:
                              while(true)
                              {
                                 §§push(1);
                                 if(_loc19_)
                                 {
                                    while(true)
                                    {
                                    }
                                    addr1437:
                                 }
                                 addr1442:
                                 while(true)
                                 {
                                    loop6:
                                    while(true)
                                    {
                                       loop37:
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.income.rent"));
                                             if(!(_loc18_ && Boolean(param1)))
                                             {
                                                §§push(§§pop());
                                                if(_loc19_ || Boolean(param3))
                                                {
                                                   _loc6_ = §§pop();
                                                   if(!_loc18_)
                                                   {
                                                      §§push(0);
                                                      if(!_loc18_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc18_)
                                                         {
                                                            _loc8_ = §§pop();
                                                            if(_loc19_)
                                                            {
                                                               §§push(0);
                                                               if(!_loc18_)
                                                               {
                                                                  _loc15_ = §§pop();
                                                                  if(_loc19_ || Boolean(param3))
                                                                  {
                                                                     var _loc16_:* = param1.getAllPhasesByType(ServerPhaseTypes.RESIDENTIAL)[0].listEntryOutputs;
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc16_,_loc15_));
                                                                        if(_loc19_ || Boolean(param3))
                                                                        {
                                                                           if(!§§pop())
                                                                           {
                                                                              if(_loc19_ || Boolean(param2))
                                                                              {
                                                                                 if(!(_loc18_ && Boolean(param2)))
                                                                                 {
                                                                                    if(!_loc18_)
                                                                                    {
                                                                                       §§push(Math.ceil(_loc8_ * this._globalStatProxy.happinessOutputModifier));
                                                                                       if(_loc19_ || Boolean(param1))
                                                                                       {
                                                                                          _loc7_ = §§pop();
                                                                                          if(!_loc18_)
                                                                                          {
                                                                                             if(param2.buildingDTO != null)
                                                                                             {
                                                                                                if(!(_loc18_ && Boolean(param1)))
                                                                                                {
                                                                                                   §§push(_loc7_);
                                                                                                   if(!(_loc18_ && Boolean(param2)))
                                                                                                   {
                                                                                                      §§push(§§pop() + Math.ceil(_loc7_ * BuildingMasteryProxy.getCompletePercentValueForTag(param2,ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY,_loc12_)));
                                                                                                      if(_loc19_)
                                                                                                      {
                                                                                                         _loc7_ = §§pop();
                                                                                                         if(_loc18_)
                                                                                                         {
                                                                                                         }
                                                                                                         addr1250:
                                                                                                         §§push("gui_main_hud");
                                                                                                         if(!_loc18_)
                                                                                                         {
                                                                                                            _loc10_ = §§pop();
                                                                                                            if(!(_loc18_ && Boolean(param3)))
                                                                                                            {
                                                                                                               addr1261:
                                                                                                            }
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            addr1276:
                                                                                                            _loc10_ = §§pop();
                                                                                                            if(_loc19_)
                                                                                                            {
                                                                                                               addr1279:
                                                                                                            }
                                                                                                         }
                                                                                                         addr1372:
                                                                                                         §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.income.needs"));
                                                                                                         if(_loc18_ && Boolean(this))
                                                                                                         {
                                                                                                            continue loop0;
                                                                                                         }
                                                                                                      }
                                                                                                      addr301:
                                                                                                      §§push(§§pop());
                                                                                                      if(_loc19_ || Boolean(param3))
                                                                                                      {
                                                                                                         _loc7_ = §§pop();
                                                                                                         if(_loc18_ && Boolean(this))
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   addr1193:
                                                                                                   _loc7_ = §§pop();
                                                                                                   if(_loc19_ || Boolean(param1))
                                                                                                   {
                                                                                                      addr1205:
                                                                                                      _loc7_ = Math.ceil(_loc7_);
                                                                                                      addr1201:
                                                                                                      if(_loc19_)
                                                                                                      {
                                                                                                      }
                                                                                                      addr1275:
                                                                                                      §§goto(addr1276);
                                                                                                      §§push("gui_popups_residentialPopupNEW");
                                                                                                   }
                                                                                                   §§push(param2.currentResidentType);
                                                                                                   if(_loc19_ || Boolean(this))
                                                                                                   {
                                                                                                      _loc15_ = §§pop();
                                                                                                      if(!_loc18_)
                                                                                                      {
                                                                                                         §§push(ServerResConst.RESOURCE_RICHMEN);
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            §§push(_loc15_);
                                                                                                            if(_loc19_ || Boolean(param3))
                                                                                                            {
                                                                                                               if(§§pop() === §§pop())
                                                                                                               {
                                                                                                                  if(_loc18_)
                                                                                                                  {
                                                                                                                     addr1337:
                                                                                                                     §§push(1);
                                                                                                                     if(!_loc19_)
                                                                                                                     {
                                                                                                                        §§goto(addr1437);
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               else
                                                                                                               {
                                                                                                                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                                                                                  if(_loc19_ || Boolean(param1))
                                                                                                                  {
                                                                                                                  }
                                                                                                                  addr1350:
                                                                                                                  §§push(_loc15_);
                                                                                                                  if(!_loc19_)
                                                                                                                  {
                                                                                                                     continue loop2;
                                                                                                                  }
                                                                                                               }
                                                                                                               addr1366:
                                                                                                               if(_loc18_)
                                                                                                               {
                                                                                                                  continue loop6;
                                                                                                               }
                                                                                                               switch(§§pop())
                                                                                                               {
                                                                                                                  case 0:
                                                                                                                     §§push("layer_cc_icon");
                                                                                                                     if(!_loc18_)
                                                                                                                     {
                                                                                                                        _loc9_ = §§pop();
                                                                                                                        if(!_loc18_)
                                                                                                                        {
                                                                                                                           §§push("gui_resources_icons");
                                                                                                                           if(!(_loc19_ || Boolean(param3)))
                                                                                                                           {
                                                                                                                              break;
                                                                                                                           }
                                                                                                                           _loc10_ = §§pop();
                                                                                                                           if(_loc18_ && Boolean(param1))
                                                                                                                           {
                                                                                                                              §§goto(addr1275);
                                                                                                                           }
                                                                                                                           else
                                                                                                                           {
                                                                                                                              addr1232:
                                                                                                                           }
                                                                                                                           §§goto(addr1372);
                                                                                                                        }
                                                                                                                        break loop37;
                                                                                                                     }
                                                                                                                     break;
                                                                                                                  case 1:
                                                                                                                     §§push("ui_mainbar_educationpoint_icon_small");
                                                                                                                     if(!(_loc19_ || Boolean(this)))
                                                                                                                     {
                                                                                                                        break;
                                                                                                                     }
                                                                                                                     _loc9_ = §§pop();
                                                                                                                     if(_loc19_ || Boolean(param3))
                                                                                                                     {
                                                                                                                        §§goto(addr1250);
                                                                                                                     }
                                                                                                                     §§goto(addr1279);
                                                                                                                     break;
                                                                                                                  case 2:
                                                                                                                  default:
                                                                                                                     §§push("postit_icon_productionpoints");
                                                                                                                     if(_loc19_ || Boolean(param2))
                                                                                                                     {
                                                                                                                        break;
                                                                                                                     }
                                                                                                                     §§goto(addr1276);
                                                                                                               }
                                                                                                               _loc9_ = §§pop();
                                                                                                               if(!_loc18_)
                                                                                                               {
                                                                                                                  §§goto(addr1275);
                                                                                                               }
                                                                                                               §§goto(addr1250);
                                                                                                            }
                                                                                                            if(§§pop() === §§pop())
                                                                                                            {
                                                                                                               if(!_loc19_)
                                                                                                               {
                                                                                                                  continue loop3;
                                                                                                               }
                                                                                                               §§push(2);
                                                                                                               if(_loc18_)
                                                                                                               {
                                                                                                                  break loop6;
                                                                                                               }
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               §§push(3);
                                                                                                               if(!_loc19_)
                                                                                                               {
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     break loop6;
                                                                                                                  }
                                                                                                                  addr1423:
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr1366);
                                                                                                         }
                                                                                                         §§push(_loc15_);
                                                                                                         if(_loc19_ || Boolean(this))
                                                                                                         {
                                                                                                            if(§§pop() === §§pop())
                                                                                                            {
                                                                                                               if(_loc19_)
                                                                                                               {
                                                                                                                  §§goto(addr1337);
                                                                                                               }
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               §§push(ServerResConst.RESOURCE_WORKERS);
                                                                                                               if(!(_loc18_ && Boolean(param2)))
                                                                                                               {
                                                                                                                  §§goto(addr1350);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr1423);
                                                                                                         }
                                                                                                      }
                                                                                                      §§push(0);
                                                                                                      if(!(_loc19_ || Boolean(param1)))
                                                                                                      {
                                                                                                         break loop6;
                                                                                                      }
                                                                                                      §§goto(addr1366);
                                                                                                   }
                                                                                                }
                                                                                                addr403:
                                                                                             }
                                                                                             else if(param4 != null)
                                                                                             {
                                                                                                if(!_loc18_)
                                                                                                {
                                                                                                   §§push(_loc7_);
                                                                                                   if(_loc19_ || Boolean(param2))
                                                                                                   {
                                                                                                      §§push(§§pop() + Math.ceil(_loc7_ * BuildingMasteryProxy.getCompletePercentValueForTag(param4,ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY,_loc12_)));
                                                                                                      if(_loc19_)
                                                                                                      {
                                                                                                         _loc7_ = §§pop();
                                                                                                         if(_loc19_ || Boolean(param3))
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr1232);
                                                                                                      }
                                                                                                   }
                                                                                                   addr577:
                                                                                                   _loc7_ = §§pop();
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      §§push(0);
                                                                                                      if(!(_loc19_ || Boolean(param1)))
                                                                                                      {
                                                                                                         continue loop6;
                                                                                                      }
                                                                                                      _loc15_ = §§pop();
                                                                                                      if(_loc19_ || Boolean(param3))
                                                                                                      {
                                                                                                      }
                                                                                                      addr1043:
                                                                                                      if(_loc19_ || Boolean(this))
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr1201);
                                                                                                   }
                                                                                                   §§push(Math.ceil(_loc8_));
                                                                                                   if(!(_loc18_ && Boolean(this)))
                                                                                                   {
                                                                                                      _loc8_ = §§pop();
                                                                                                      if(_loc19_ || Boolean(param2))
                                                                                                      {
                                                                                                         §§push(Math.ceil(_loc7_ * this._globalStatProxy.happinessOutputModifier));
                                                                                                         if(_loc19_ || Boolean(param2))
                                                                                                         {
                                                                                                         }
                                                                                                         addr1173:
                                                                                                         §§push(_loc7_);
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            addr1176:
                                                                                                            §§push(§§pop() * ImprovementProxy.getCompletePercentValueForTag(param2,ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY));
                                                                                                         }
                                                                                                         §§push(§§pop() + §§pop());
                                                                                                         if(_loc19_ || Boolean(param3))
                                                                                                         {
                                                                                                            addr1190:
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc19_)
                                                                                                            {
                                                                                                               §§goto(addr1193);
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1205);
                                                                                                      }
                                                                                                      §§goto(addr1193);
                                                                                                   }
                                                                                                   addr1085:
                                                                                                   _loc7_ = §§pop();
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      if(param2.buildingDTO != null)
                                                                                                      {
                                                                                                         if(!_loc18_)
                                                                                                         {
                                                                                                            §§push(_loc7_);
                                                                                                            if(_loc18_ && Boolean(this))
                                                                                                            {
                                                                                                               addr1157:
                                                                                                               _loc7_ = §§pop();
                                                                                                               if(_loc19_ || Boolean(param2))
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr1205);
                                                                                                         }
                                                                                                         §§goto(addr1261);
                                                                                                      }
                                                                                                      else if(param4 != null)
                                                                                                      {
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr1205);
                                                                                                      }
                                                                                                      §§push(_loc7_);
                                                                                                      if(!(_loc18_ && Boolean(param3)))
                                                                                                      {
                                                                                                         §§goto(addr1173);
                                                                                                      }
                                                                                                      §§goto(addr1190);
                                                                                                   }
                                                                                                   §§push(_loc7_);
                                                                                                   if(_loc19_ || Boolean(param2))
                                                                                                   {
                                                                                                      §§push(§§pop() + Math.ceil(_loc7_ * BuildingMasteryProxy.getCompletePercentValueForTag(param4,ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY,_loc12_)));
                                                                                                      if(_loc19_ || Boolean(param2))
                                                                                                      {
                                                                                                         §§goto(addr1157);
                                                                                                      }
                                                                                                      §§goto(addr1190);
                                                                                                   }
                                                                                                   §§goto(addr1193);
                                                                                                }
                                                                                                addr1394:
                                                                                                break loop37;
                                                                                             }
                                                                                             §§push(_loc7_);
                                                                                             if(!(_loc18_ && Boolean(this)))
                                                                                             {
                                                                                                §§push(_loc7_);
                                                                                                if(!_loc18_)
                                                                                                {
                                                                                                   §§push(ImprovementProxy.getCompletePercentValueForTag(param2,ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY));
                                                                                                   if(!(_loc18_ && Boolean(param3)))
                                                                                                   {
                                                                                                      §§push(§§pop() * §§pop());
                                                                                                      if(_loc19_ || Boolean(param3))
                                                                                                      {
                                                                                                         §§push(§§pop() + §§pop());
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            §§goto(addr301);
                                                                                                         }
                                                                                                         §§goto(addr1173);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr1176);
                                                                                                }
                                                                                                §§goto(addr1173);
                                                                                             }
                                                                                             §§goto(addr1085);
                                                                                          }
                                                                                       }
                                                                                       §§push(§§pop() + Math.ceil(_loc7_ * BuildingMasteryProxy.getCompletePercentValueForTag(param2,ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY,_loc12_)));
                                                                                       if(_loc18_ && Boolean(param2))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr1173);
                                                                                    }
                                                                                    §§push(_loc12_);
                                                                                    if(_loc18_ && Boolean(param2))
                                                                                    {
                                                                                    }
                                                                                    addr1391:
                                                                                    _loc11_ = §§pop();
                                                                                    if(!_loc18_)
                                                                                    {
                                                                                       §§goto(addr1394);
                                                                                    }
                                                                                    break loop37;
                                                                                    addr336:
                                                                                 }
                                                                              }
                                                                              §§goto(addr1043);
                                                                           }
                                                                           else
                                                                           {
                                                                              _loc13_ = §§nextvalue(_loc15_,_loc16_);
                                                                              §§push(_loc13_.type);
                                                                              if(_loc19_)
                                                                              {
                                                                                 §§push(ServerOutputConstants.RESOURCE);
                                                                                 if(!_loc18_)
                                                                                 {
                                                                                    if(§§pop() != §§pop())
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    if(!_loc19_)
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    §§push(_loc13_.resourceConfig);
                                                                                    if(!(_loc18_ && Boolean(param1)))
                                                                                    {
                                                                                       §§push(§§pop().type);
                                                                                       if(_loc18_ && Boolean(param3))
                                                                                       {
                                                                                       }
                                                                                       addr149:
                                                                                       _loc12_ = §§pop();
                                                                                       addr148:
                                                                                       continue;
                                                                                    }
                                                                                    addr145:
                                                                                    §§push(§§pop().type);
                                                                                    if(!_loc18_)
                                                                                    {
                                                                                       §§goto(addr148);
                                                                                    }
                                                                                    §§goto(addr149);
                                                                                 }
                                                                                 addr132:
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                                 if(!_loc18_)
                                                                                 {
                                                                                    _loc8_ = Math.abs(_loc13_.outputAmount);
                                                                                    if(_loc18_)
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr145);
                                                                                 §§push(_loc13_.resourceConfig);
                                                                              }
                                                                              §§goto(addr132);
                                                                              §§push(ServerResConst.RESOURCE_EXPERIENCE);
                                                                           }
                                                                        }
                                                                        break;
                                                                     }
                                                                     loop32:
                                                                     while(true)
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           _loc14_ = §§nextvalue(_loc15_,_loc16_);
                                                                           §§push(_loc14_.locked);
                                                                           if(!_loc18_)
                                                                           {
                                                                              if(!§§pop())
                                                                              {
                                                                                 if(!_loc18_)
                                                                                 {
                                                                                    §§push(param2.currentResidentType);
                                                                                    if(!_loc18_)
                                                                                    {
                                                                                       var _loc17_:* = §§pop();
                                                                                       if(!_loc18_)
                                                                                       {
                                                                                          §§push(ServerResConst.RESOURCE_RICHMEN);
                                                                                          if(_loc19_ || Boolean(param1))
                                                                                          {
                                                                                             §§push(_loc17_);
                                                                                             if(!_loc18_)
                                                                                             {
                                                                                                if(§§pop() === §§pop())
                                                                                                {
                                                                                                   if(_loc19_ || Boolean(param3))
                                                                                                   {
                                                                                                      addr1038:
                                                                                                      §§push(0);
                                                                                                      if(_loc19_ || Boolean(param1))
                                                                                                      {
                                                                                                         addr804:
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            loop40:
                                                                                                            switch(§§pop())
                                                                                                            {
                                                                                                               case 0:
                                                                                                                  §§push(_loc8_);
                                                                                                                  if(_loc19_)
                                                                                                                  {
                                                                                                                     §§push(_loc14_.vcBonus);
                                                                                                                     if(!(_loc18_ && Boolean(param3)))
                                                                                                                     {
                                                                                                                        addr842:
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(!(_loc18_ && Boolean(param2)))
                                                                                                                        {
                                                                                                                           addr946:
                                                                                                                           §§push(§§pop());
                                                                                                                           if(_loc19_ || Boolean(this))
                                                                                                                           {
                                                                                                                           }
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(§§pop());
                                                                                                                              addr947:
                                                                                                                              while(true)
                                                                                                                              {
                                                                                                                                 _loc7_ = §§pop();
                                                                                                                                 if(_loc18_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 addr965:
                                                                                                                                 break loop40;
                                                                                                                              }
                                                                                                                           }
                                                                                                                           addr946:
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           addr665:
                                                                                                                           §§push(§§pop());
                                                                                                                           if(_loc19_)
                                                                                                                           {
                                                                                                                              _loc8_ = §§pop();
                                                                                                                              if(_loc18_)
                                                                                                                              {
                                                                                                                              }
                                                                                                                              addr878:
                                                                                                                              break;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           §§push(§§pop());
                                                                                                                           if(_loc19_ || Boolean(param1))
                                                                                                                           {
                                                                                                                              _loc7_ = §§pop();
                                                                                                                              if(!_loc18_)
                                                                                                                              {
                                                                                                                                 §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                                                                                                 if(!(_loc19_ || Boolean(this)))
                                                                                                                                 {
                                                                                                                                    addr970:
                                                                                                                                    while(true)
                                                                                                                                    {
                                                                                                                                       _loc17_ = §§pop();
                                                                                                                                       if(!_loc18_)
                                                                                                                                       {
                                                                                                                                          §§push(ServerResConst.RESOURCE_RICHMEN);
                                                                                                                                          if(_loc19_ || Boolean(this))
                                                                                                                                          {
                                                                                                                                             §§push(_loc17_);
                                                                                                                                             if(_loc19_)
                                                                                                                                             {
                                                                                                                                             }
                                                                                                                                             while(true)
                                                                                                                                             {
                                                                                                                                                if(§§pop() === §§pop())
                                                                                                                                                {
                                                                                                                                                   if(_loc19_ || Boolean(this))
                                                                                                                                                   {
                                                                                                                                                      while(true)
                                                                                                                                                      {
                                                                                                                                                         §§push(1);
                                                                                                                                                         if(!(_loc18_ && Boolean(param1)))
                                                                                                                                                         {
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                            }
                                                                                                                                                            addr1020:
                                                                                                                                                         }
                                                                                                                                                         else
                                                                                                                                                         {
                                                                                                                                                            addr1033:
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                            }
                                                                                                                                                            addr1033:
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      addr1012:
                                                                                                                                                   }
                                                                                                                                                }
                                                                                                                                                else
                                                                                                                                                {
                                                                                                                                                   §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                                                                                                                }
                                                                                                                                             }
                                                                                                                                             addr1004:
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                       addr993:
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          §§push(0);
                                                                                                                                          if(!_loc19_)
                                                                                                                                          {
                                                                                                                                             §§goto(addr1020);
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    addr970:
                                                                                                                                 }
                                                                                                                                 addr962:
                                                                                                                                 _loc12_ = §§pop();
                                                                                                                                 if(_loc19_)
                                                                                                                                 {
                                                                                                                                    §§goto(addr965);
                                                                                                                                 }
                                                                                                                                 break loop40;
                                                                                                                              }
                                                                                                                           }
                                                                                                                           addr888:
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(_loc14_.ppBonus);
                                                                                                                              if(!(_loc18_ && Boolean(param1)))
                                                                                                                              {
                                                                                                                                 while(true)
                                                                                                                                 {
                                                                                                                                    §§push(§§pop() + §§pop());
                                                                                                                                    if(!(_loc18_ && Boolean(param1)))
                                                                                                                                    {
                                                                                                                                       addr941:
                                                                                                                                       §§push(§§pop());
                                                                                                                                       if(!(_loc18_ && Boolean(this)))
                                                                                                                                       {
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             _loc7_ = §§pop();
                                                                                                                                             if(_loc19_)
                                                                                                                                             {
                                                                                                                                                §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                                                                                                                if(_loc19_)
                                                                                                                                                {
                                                                                                                                                   §§push(§§pop());
                                                                                                                                                   if(_loc18_ && Boolean(param3))
                                                                                                                                                   {
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr962);
                                                                                                                                                }
                                                                                                                                                _loc12_ = §§pop();
                                                                                                                                                if(!_loc18_)
                                                                                                                                                {
                                                                                                                                                   break loop40;
                                                                                                                                                }
                                                                                                                                             }
                                                                                                                                             break loop40;
                                                                                                                                          }
                                                                                                                                          break loop40;
                                                                                                                                          addr913:
                                                                                                                                       }
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          §§push(_loc14_.epBonus);
                                                                                                                                       }
                                                                                                                                       addr941:
                                                                                                                                    }
                                                                                                                                    §§goto(addr946);
                                                                                                                                 }
                                                                                                                                 addr897:
                                                                                                                              }
                                                                                                                           }
                                                                                                                        }
                                                                                                                        addr842:
                                                                                                                     }
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(!_loc18_)
                                                                                                                        {
                                                                                                                           §§goto(addr946);
                                                                                                                        }
                                                                                                                        §§goto(addr947);
                                                                                                                     }
                                                                                                                     addr943:
                                                                                                                  }
                                                                                                                  _loc8_ = §§pop();
                                                                                                                  if(_loc19_)
                                                                                                                  {
                                                                                                                  }
                                                                                                                  break;
                                                                                                               case 1:
                                                                                                                  §§push(_loc8_);
                                                                                                                  if(!(_loc18_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§push(_loc14_.ppBonus);
                                                                                                                     if(!_loc18_)
                                                                                                                     {
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(_loc19_)
                                                                                                                        {
                                                                                                                           §§goto(addr665);
                                                                                                                        }
                                                                                                                        §§goto(addr888);
                                                                                                                     }
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(_loc19_)
                                                                                                                        {
                                                                                                                           §§goto(addr842);
                                                                                                                        }
                                                                                                                        §§goto(addr947);
                                                                                                                     }
                                                                                                                     addr839:
                                                                                                                  }
                                                                                                                  §§goto(addr941);
                                                                                                               case 2:
                                                                                                                  §§push(_loc8_);
                                                                                                                  if(!(_loc18_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§push(_loc14_.epBonus);
                                                                                                                     if(!_loc18_)
                                                                                                                     {
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                        if(_loc19_ || Boolean(param2))
                                                                                                                        {
                                                                                                                           §§push(§§pop());
                                                                                                                           if(_loc19_)
                                                                                                                           {
                                                                                                                              _loc8_ = §§pop();
                                                                                                                              if(_loc18_ && Boolean(param1))
                                                                                                                              {
                                                                                                                              }
                                                                                                                              §§goto(addr965);
                                                                                                                           }
                                                                                                                           §§goto(addr946);
                                                                                                                        }
                                                                                                                        §§goto(addr842);
                                                                                                                     }
                                                                                                                     §§goto(addr897);
                                                                                                                  }
                                                                                                                  §§goto(addr947);
                                                                                                            }
                                                                                                            continue loop7;
                                                                                                         }
                                                                                                         while(true)
                                                                                                         {
                                                                                                            switch(§§pop())
                                                                                                            {
                                                                                                               case 0:
                                                                                                                  §§push(_loc7_);
                                                                                                                  if(_loc19_ || Boolean(param2))
                                                                                                                  {
                                                                                                                     §§push(_loc14_.vcBonus);
                                                                                                                     if(_loc19_ || Boolean(param2))
                                                                                                                     {
                                                                                                                        §§goto(addr839);
                                                                                                                     }
                                                                                                                     §§goto(addr943);
                                                                                                                  }
                                                                                                                  §§goto(addr913);
                                                                                                               case 1:
                                                                                                                  §§push(_loc7_);
                                                                                                                  if(!(_loc18_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§goto(addr888);
                                                                                                                  }
                                                                                                                  §§goto(addr947);
                                                                                                               case 2:
                                                                                                                  §§push(_loc7_);
                                                                                                                  if(!(_loc18_ && Boolean(param2)))
                                                                                                                  {
                                                                                                                     §§goto(addr941);
                                                                                                                  }
                                                                                                                  §§goto(addr946);
                                                                                                               default:
                                                                                                                  addr1040:
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     continue loop32;
                                                                                                                  }
                                                                                                                  addr1040:
                                                                                                            }
                                                                                                            §§goto(addr1437);
                                                                                                         }
                                                                                                         addr1039:
                                                                                                      }
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§goto(addr1039);
                                                                                                      }
                                                                                                      §§goto(addr965);
                                                                                                      addr1038:
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§push(ServerResConst.RESOURCE_WORKERS);
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                      §§push(_loc17_);
                                                                                                      if(!(_loc18_ && Boolean(param3)))
                                                                                                      {
                                                                                                         if(§§pop() === §§pop())
                                                                                                         {
                                                                                                            if(_loc19_)
                                                                                                            {
                                                                                                               §§push(1);
                                                                                                               if(_loc19_)
                                                                                                               {
                                                                                                                  §§goto(addr804);
                                                                                                               }
                                                                                                               §§goto(addr1033);
                                                                                                            }
                                                                                                            §§goto(addr993);
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                                                                            if(_loc19_)
                                                                                                            {
                                                                                                               addr1024:
                                                                                                               §§push(_loc17_);
                                                                                                               if(_loc18_ && Boolean(param3))
                                                                                                               {
                                                                                                               }
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  if(§§pop() !== §§pop())
                                                                                                                  {
                                                                                                                     §§goto(addr1038);
                                                                                                                     §§push(3);
                                                                                                                  }
                                                                                                               }
                                                                                                               addr1024:
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      if(§§pop() === §§pop())
                                                                                                      {
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            §§push(2);
                                                                                                            if(!(_loc18_ && Boolean(param2)))
                                                                                                            {
                                                                                                               §§goto(addr804);
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§push(3);
                                                                                                         if(_loc19_ || Boolean(param1))
                                                                                                         {
                                                                                                            §§goto(addr804);
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr1033);
                                                                                                   }
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   §§goto(addr1024);
                                                                                                }
                                                                                                addr1023:
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                if(§§pop() === §§pop())
                                                                                                {
                                                                                                   if(_loc19_ || Boolean(param2))
                                                                                                   {
                                                                                                      §§goto(addr993);
                                                                                                   }
                                                                                                   §§goto(addr1012);
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§push(ServerResConst.RESOURCE_WORKERS);
                                                                                                   if(_loc19_)
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr1023);
                                                                                             }
                                                                                          }
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(_loc17_);
                                                                                             if(_loc19_)
                                                                                             {
                                                                                                §§goto(addr1004);
                                                                                             }
                                                                                             §§goto(addr1024);
                                                                                          }
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(2);
                                                                                          if(!(_loc18_ && Boolean(param3)))
                                                                                          {
                                                                                             §§goto(addr1033);
                                                                                          }
                                                                                          §§goto(addr1038);
                                                                                       }
                                                                                    }
                                                                                    §§push(§§pop());
                                                                                    if(!(_loc18_ && Boolean(this)))
                                                                                    {
                                                                                       _loc12_ = §§pop();
                                                                                       if(!(_loc18_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr878);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr962);
                                                                                    }
                                                                                    §§goto(addr1040);
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                                                    if(!_loc18_)
                                                                                    {
                                                                                       §§push(§§pop());
                                                                                       if(_loc18_ && Boolean(this))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr962);
                                                                                    }
                                                                                    §§goto(addr970);
                                                                                 }
                                                                              }
                                                                              §§push(_loc14_.fulfilled);
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(!(_loc18_ && Boolean(this)))
                                                                              {
                                                                                 §§goto(addr970);
                                                                                 §§push(param2.currentResidentType);
                                                                              }
                                                                              §§goto(addr965);
                                                                           }
                                                                           §§goto(addr1040);
                                                                        }
                                                                        §§goto(addr1042);
                                                                        addr1042:
                                                                     }
                                                                  }
                                                                  _loc16_ = this.getNeeds(param2);
                                                                  §§goto(addr1040);
                                                               }
                                                            }
                                                            §§push(Math.ceil(_loc7_));
                                                            if(!(_loc18_ && Boolean(param3)))
                                                            {
                                                               _loc7_ = §§pop();
                                                               if(_loc19_ || Boolean(param1))
                                                               {
                                                                  §§goto(addr336);
                                                               }
                                                               break;
                                                            }
                                                            addr558:
                                                            _loc8_ = §§pop();
                                                            if(_loc19_ || Boolean(param3))
                                                            {
                                                               §§push(0);
                                                               if(_loc19_)
                                                               {
                                                                  addr569:
                                                                  §§push(§§pop());
                                                                  if(_loc19_ || Boolean(param3))
                                                                  {
                                                                     §§goto(addr577);
                                                                  }
                                                                  §§goto(addr1173);
                                                               }
                                                               §§goto(addr1369);
                                                            }
                                                            §§goto(addr1130);
                                                         }
                                                         addr1121:
                                                         _loc7_ = §§pop();
                                                         if(!_loc18_)
                                                         {
                                                            §§goto(addr1165);
                                                         }
                                                         §§goto(addr1208);
                                                      }
                                                      addr555:
                                                      §§push(§§pop());
                                                      if(_loc19_)
                                                      {
                                                         §§goto(addr558);
                                                      }
                                                      §§goto(addr1121);
                                                   }
                                                   addr521:
                                                   §§push(LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.income.rent"));
                                                   if(!(_loc18_ && Boolean(param3)))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc18_)
                                                      {
                                                      }
                                                      §§goto(addr1391);
                                                   }
                                                   _loc11_ = §§pop();
                                                   if(_loc19_)
                                                   {
                                                      break;
                                                   }
                                                   §§goto(addr1094);
                                                }
                                                else
                                                {
                                                   addr546:
                                                   §§push(§§pop());
                                                   if(_loc19_)
                                                   {
                                                      _loc6_ = §§pop();
                                                      if(_loc19_)
                                                      {
                                                         §§push(0);
                                                         if(_loc19_)
                                                         {
                                                            §§goto(addr555);
                                                         }
                                                         §§goto(addr569);
                                                      }
                                                      §§goto(addr1173);
                                                   }
                                                }
                                                addr1383:
                                                §§push(§§pop());
                                                if(_loc18_ && Boolean(this))
                                                {
                                                   continue loop0;
                                                }
                                                §§goto(addr1391);
                                             }
                                             _loc15_ = §§pop();
                                             if(!(_loc18_ && Boolean(param2)))
                                             {
                                                §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                if(!(_loc18_ && Boolean(param1)))
                                                {
                                                   §§push(_loc15_);
                                                   if(!(_loc18_ && Boolean(param3)))
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc19_ || Boolean(param3))
                                                         {
                                                            §§push(0);
                                                            if(_loc18_)
                                                            {
                                                            }
                                                            addr510:
                                                            if(_loc19_)
                                                            {
                                                               switch(§§pop())
                                                               {
                                                                  case 0:
                                                                     §§push("postit_icon_productionpoints");
                                                                     if(_loc19_ || Boolean(param1))
                                                                     {
                                                                        _loc9_ = §§pop();
                                                                        if(_loc19_ || Boolean(param3))
                                                                        {
                                                                           §§push("gui_popups_residentialPopupNEW");
                                                                           if(_loc19_)
                                                                           {
                                                                              _loc10_ = §§pop();
                                                                              if(_loc19_)
                                                                              {
                                                                                 §§goto(addr521);
                                                                              }
                                                                              §§goto(addr1208);
                                                                           }
                                                                        }
                                                                        §§goto(addr1279);
                                                                     }
                                                                     §§goto(addr1253);
                                                                  case 1:
                                                                     §§push("ui_mainbar_educationpoint_icon_small");
                                                                     if(!(_loc18_ && Boolean(this)))
                                                                     {
                                                                        _loc9_ = §§pop();
                                                                        if(!(_loc18_ && Boolean(this)))
                                                                        {
                                                                           §§push("gui_main_hud");
                                                                           if(_loc19_)
                                                                           {
                                                                              _loc10_ = §§pop();
                                                                              if(!_loc18_)
                                                                              {
                                                                                 §§goto(addr521);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1130);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr389:
                                                                              _loc9_ = §§pop();
                                                                              if(_loc19_ || Boolean(this))
                                                                              {
                                                                                 §§push("gui_resources_icons");
                                                                                 if(_loc19_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1224);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1070);
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr1051);
                                                                        }
                                                                        §§goto(addr1085);
                                                                     }
                                                                     _loc10_ = §§pop();
                                                                     if(!_loc18_)
                                                                     {
                                                                        §§goto(addr403);
                                                                     }
                                                                     §§goto(addr1261);
                                                                  case 2:
                                                                     §§push("layer_cc_icon");
                                                                     if(!_loc18_)
                                                                     {
                                                                        §§goto(addr389);
                                                                     }
                                                                     §§goto(addr1070);
                                                                  default:
                                                                     §§goto(addr521);
                                                               }
                                                               §§goto(addr1437);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr569);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                         if(_loc19_ || Boolean(param2))
                                                         {
                                                            §§push(_loc15_);
                                                            if(_loc18_ && Boolean(param1))
                                                            {
                                                               continue loop2;
                                                            }
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(_loc19_ || Boolean(param1))
                                                               {
                                                                  §§push(1);
                                                                  if(_loc19_ || Boolean(param2))
                                                                  {
                                                                  }
                                                                  §§goto(addr510);
                                                               }
                                                               §§goto(addr1308);
                                                            }
                                                            else
                                                            {
                                                               §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                               if(!_loc18_)
                                                               {
                                                                  §§push(_loc15_);
                                                                  if(!_loc18_)
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(!_loc19_)
                                                                        {
                                                                           continue loop1;
                                                                        }
                                                                        §§push(2);
                                                                        if(!_loc19_)
                                                                        {
                                                                           break loop6;
                                                                        }
                                                                        §§goto(addr510);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(3);
                                                                        if(!(_loc18_ && Boolean(param2)))
                                                                        {
                                                                           §§goto(addr510);
                                                                        }
                                                                     }
                                                                     §§goto(addr1366);
                                                                  }
                                                                  §§goto(addr1334);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr1326);
                                                   }
                                                   §§goto(addr1353);
                                                }
                                                §§goto(addr1297);
                                             }
                                             §§goto(addr1356);
                                          case 1:
                                             §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.income.needs"));
                                             if(_loc19_)
                                             {
                                                §§goto(addr546);
                                             }
                                             §§goto(addr1383);
                                       }
                                       return new SimpleItemVo(_loc6_,_loc7_,_loc8_,_loc9_,_loc10_,_loc11_);
                                    }
                                 }
                              }
                              addr1434:
                           }
                           else
                           {
                              §§push(NEED_OUT);
                           }
                        }
                     }
                     while(true)
                     {
                        if(§§pop() !== §§pop())
                        {
                           §§goto(addr1442);
                           §§push(2);
                        }
                        §§goto(addr1434);
                     }
                     addr1433:
                  }
                  while(true)
                  {
                     §§goto(addr1433);
                  }
               }
            }
            while(true)
            {
               §§push(0);
               if(!_loc18_)
               {
                  §§goto(addr1423);
               }
               §§goto(addr1442);
            }
         }
      }
      
      private function getActualProductionOutcome(param1:ProductionGoodObjectVo) : SimpleItemVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         §§push(LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.units"));
         if(!_loc9_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         §§push(param1.productionYeld * this._globalStatProxy.energyOutputModifier);
         if(_loc8_ || Boolean(this))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         var _loc4_:* = param1.productionYeld;
         var _loc5_:String = "icon_product";
         var _loc6_:String = "gui_popups_productionPopup_new";
         §§push(LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.income.base"));
         if(_loc8_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc7_:* = §§pop();
         if(_loc8_)
         {
            §§push(Math.ceil(_loc4_));
            if(_loc8_)
            {
               _loc4_ = §§pop();
               if(_loc8_)
               {
                  §§push(Math.ceil(_loc3_));
               }
            }
            _loc3_ = §§pop();
         }
         return new SimpleItemVo(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
      }
      
      private function getNeeds(param1:ResidentialFieldObjectVo) : Vector.<ResidentialNeedPopupVo>
      {
         var _loc16_:Boolean = true;
         var _loc17_:Boolean = false;
         var _loc6_:NeedVo = null;
         var _loc7_:ResidentialNeedPopupVo = null;
         var _loc8_:NeedVo = null;
         var _loc9_:* = false;
         var _loc10_:ConfigNeedRequireDTO = null;
         var _loc11_:ResidentialNeedPopupVo = null;
         var _loc2_:Vector.<ResidentialNeedPopupVo> = new Vector.<ResidentialNeedPopupVo>();
         var _loc3_:ConfigPlayfieldItemDTO = this.configProxy.getFirstLevelConfigOfBuilding(param1.configPlayfieldItemVo.id);
         var _loc4_:int = 1;
         var _loc5_:Boolean = false;
         var _loc12_:int = 0;
         var _loc13_:* = param1.residentialNeeds;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc13_,_loc12_));
            if(!_loc17_)
            {
               if(§§pop())
               {
                  _loc6_ = §§nextvalue(_loc12_,_loc13_);
                  §§push(§§findproperty(ResidentialNeedPopupVo));
                  §§push(LocaUtils);
                  §§push("rcl.playfielditems.name");
                  §§push("rcl.playfielditems.name.");
                  if(_loc16_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() + _loc6_.shopLocaleId);
                  }
                  §§push(§§pop().getString(§§pop(),§§pop()));
                  §§push(true);
                  §§push(_loc6_.shopGfxId);
                  §§push(_loc6_.shopLocaleId);
                  §§push(_loc6_.isSatisfied);
                  §§push("FieldItem_");
                  if(_loc16_ || Boolean(_loc3_))
                  {
                     §§push(§§pop() + _loc6_.shopGfxId);
                     if(_loc16_)
                     {
                        §§push(§§pop() + "_small");
                     }
                  }
                  _loc7_ = new §§pop().ResidentialNeedPopupVo(§§pop(),§§pop(),§§pop(),§§pop(),§§pop(),§§pop(),ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc6_.levelOneConfig),false,0,_loc6_.vcBoost,_loc6_.ppBoost,_loc6_.epBoost);
                  if(_loc16_)
                  {
                     _loc2_.push(_loc7_);
                  }
                  continue;
               }
               if(!_loc17_)
               {
                  if(!_loc17_)
                  {
                     if(!_loc17_)
                     {
                        while(true)
                        {
                           if(_loc3_.nextConfigId == 0)
                           {
                              if(_loc16_)
                              {
                                 _loc5_ = true;
                                 if(_loc17_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           _loc12_ = 0;
                           if(_loc17_)
                           {
                           }
                           addr279:
                           while(true)
                           {
                           }
                        }
                        addr132:
                     }
                     while(true)
                     {
                        _loc3_ = this.configProxy.config.items[_loc3_.nextConfigId];
                        if(!(_loc17_ && Boolean(param1)))
                        {
                           _loc4_++;
                           if(_loc17_ && Boolean(_loc2_))
                           {
                           }
                           break;
                        }
                        §§push(_loc5_);
                        if(_loc16_)
                        {
                           §§push(!§§pop());
                        }
                        if(!§§pop())
                        {
                           break;
                        }
                        §§goto(addr132);
                     }
                     return _loc2_;
                  }
                  while(true)
                  {
                     _loc13_ = _loc3_.needRequireConfigs;
                     while(true)
                     {
                        §§push(§§hasnext(_loc13_,_loc12_));
                        break loop0;
                     }
                  }
               }
               while(true)
               {
                  §§goto(addr279);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               §§goto(addr278);
            }
            else
            {
               _loc10_ = §§nextvalue(_loc12_,_loc13_);
               _loc8_ = ConfigFactory.buildNeedVo(_loc10_,this.configProxy);
               if(_loc16_ || Boolean(this))
               {
                  §§push(false);
                  if(_loc16_ || Boolean(param1))
                  {
                     _loc9_ = §§pop();
                     if(_loc16_ || Boolean(this))
                     {
                        var _loc14_:int = 0;
                        if(_loc16_ || Boolean(_loc3_))
                        {
                           for each(_loc11_ in _loc2_)
                           {
                              if(_loc11_.parentBuildingGfxId == _loc8_.shopGfxId)
                              {
                                 if(_loc16_)
                                 {
                                    _loc9_ = true;
                                 }
                              }
                           }
                        }
                        if(_loc17_ && Boolean(param1))
                        {
                        }
                     }
                     addr242:
                     _loc2_.push(new ResidentialNeedPopupVo(LocaUtils.getString("rcl.playfielditems.name","rcl.playfielditems.name." + _loc8_.shopLocaleId),true,_loc8_.shopGfxId,_loc8_.shopLocaleId,false,"FieldItem_" + _loc8_.shopGfxId + "_small",ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc3_),true,_loc4_,_loc8_.vcBoost,_loc8_.ppBoost,_loc8_.epBoost));
                     continue;
                  }
                  addr239:
                  if(§§pop())
                  {
                     continue;
                  }
                  if(_loc17_)
                  {
                     continue;
                  }
                  §§goto(addr242);
               }
               §§goto(addr239);
               §§push(_loc9_);
            }
         }
      }
      
      private function getNextUpgradeInstantFinishCost(param1:Number) : Number
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc2_:* = 0;
         var _loc3_:ConfigPlayfieldItemDTO = this.configProxy.getConfigPlayfieldItemById(param1);
         if(_loc11_ || Boolean(this))
         {
            if(!_loc3_)
            {
            }
            §§goto(addr262);
         }
         for each(_loc4_ in _loc3_.constructionPhases)
         {
            §§push(_loc4_.phaseType);
            if(!(_loc10_ && Boolean(param1)))
            {
               §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
               if(_loc11_)
               {
                  §§push(§§pop() == §§pop());
                  if(!_loc10_)
                  {
                     §§push(!§§pop());
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc11_ || Boolean(this))
                        {
                           if(§§pop())
                           {
                              addr187:
                              if(!(_loc10_ && Boolean(_loc3_)))
                              {
                                 §§pop();
                                 addr180:
                                 if(!_loc10_)
                                 {
                                    §§push(_loc4_.phaseType);
                                    if(_loc11_)
                                    {
                                    }
                                    addr182:
                                    §§push(ServerPhaseTypes.INSTANT_CONSTRUCTION);
                                 }
                                 §§goto(addr182);
                                 §§push(_loc4_.phaseType);
                              }
                              if(!§§pop())
                              {
                                 if(!_loc10_)
                                 {
                                    addr191:
                                    var _loc8_:int = 0;
                                    if(_loc11_)
                                    {
                                       for each(_loc5_ in _loc4_.instantFinshOutput)
                                       {
                                          §§push(_loc5_.resourceConfig);
                                          if(!(_loc10_ && Boolean(_loc2_)))
                                          {
                                             if(§§pop() == null)
                                             {
                                                continue;
                                             }
                                             if(_loc10_ && Boolean(_loc3_))
                                             {
                                                continue;
                                             }
                                             §§push(_loc5_.resourceConfig);
                                          }
                                          if(§§pop().type != ServerResConst.RESOURCE_REALCURRENCY)
                                          {
                                             continue;
                                          }
                                          if(_loc10_ && Boolean(_loc3_))
                                          {
                                             continue;
                                          }
                                          §§push(_loc2_);
                                          if(_loc11_)
                                          {
                                             §§push(§§pop() + _loc5_.outputAmount);
                                             if(_loc10_)
                                             {
                                             }
                                             addr253:
                                             _loc2_ = §§pop();
                                             continue;
                                          }
                                          §§goto(addr253);
                                          §§push(§§pop());
                                       }
                                    }
                                 }
                              }
                              continue;
                           }
                           addr113:
                           §§push(§§pop());
                           if(_loc10_ && Boolean(_loc3_))
                           {
                           }
                           addr164:
                           if(§§pop())
                           {
                              if(_loc11_ || Boolean(this))
                              {
                              }
                           }
                           §§goto(addr187);
                        }
                        if(§§pop())
                        {
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              addr136:
                              §§pop();
                              if(!_loc10_)
                              {
                                 §§push(_loc4_.phaseType);
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                                    if(_loc11_ || Boolean(param1))
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc10_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr182);
                              }
                              §§goto(addr180);
                           }
                        }
                        addr163:
                        §§goto(addr164);
                        §§push(§§pop());
                     }
                     §§push(!§§pop());
                     if(!_loc10_)
                     {
                        §§goto(addr163);
                     }
                     §§goto(addr187);
                  }
                  §§pop();
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     §§goto(addr180);
                  }
                  §§goto(addr191);
               }
               addr184:
               §§push(§§pop() == §§pop());
               if(_loc11_)
               {
               }
               §§goto(addr187);
            }
            §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
            if(_loc11_)
            {
               §§push(§§pop() == §§pop());
               if(!(_loc10_ && Boolean(param1)))
               {
                  §§push(!§§pop());
                  if(_loc11_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr187);
               }
               §§goto(addr136);
            }
            §§goto(addr184);
         }
         addr262:
         return Math.floor(Math.abs(_loc2_ * 2));
      }
      
      private function get goodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._goStP);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     this._goStP = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._goStP;
         return §§pop();
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._coP);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._coP);
            }
            return §§pop();
         }
         this._coP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr43);
      }
      
      private function get needMatrixProxy() : NeedMatrixProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._needMatrixProxy);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._needMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._needMatrixProxy;
         return §§pop();
      }
   }
}

